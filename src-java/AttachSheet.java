package com.alamchat.app;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.content.ContentUris;
import android.database.Cursor;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.provider.MediaStore;
import android.content.pm.PackageManager;
import android.provider.MediaStore;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.RectF;
import android.graphics.drawable.GradientDrawable;
import android.net.Uri;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.text.SpannableStringBuilder;
import android.text.Spanned;
import android.text.style.ForegroundColorSpan;
import android.view.Gravity;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.animation.DecelerateInterpolator;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;

import androidx.camera.core.CameraSelector;
import androidx.camera.core.ImageCapture;
import androidx.camera.core.ImageCaptureException;
import androidx.camera.core.Preview;
import androidx.camera.lifecycle.ProcessCameraProvider;
import androidx.camera.view.PreviewView;
import androidx.lifecycle.Lifecycle;
import androidx.lifecycle.LifecycleOwner;
import androidx.lifecycle.LifecycleRegistry;

import com.google.common.util.concurrent.ListenableFuture;

import java.io.File;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.Executor;

/**
 * شيت المرفقات، منسوخ من Google Messages (يونيو 2025): فيو فايندر كامل الشاشة
 * بكاميرا CameraX، وتحته شيت المعرض المفتوح على آخر الصور ٣ في الصف، والسحب لفوق بيكبّره.
 * الشبكة هي معرض النظام المدمج، ومافيش أي intent بيفتح كاميرا النظام.
 */
public final class AttachSheet implements GridSink, LifecycleOwner {

    public static final int REQ_CHAT = 1001;
    public static final int REQ_AVATAR = 3001;

    /* المقاسات من المرجع: 1080x2424، Google Messages (يونيو 2025) */
    public static final float CAMERA_BAND = 0.724f;   /* 1755 / 2424 */
    public static final float SHUTTER_OF_WIDTH = 0.130f; /* 62 / 478 في فيديو جوجل ماسدجز */
    public static final float SHUTTER_AT_BAND = 0.843f;  /* 1480 / 1755 */
    public static final float SIDE_OF_WIDTH = 0.090f;    /* 43 / 478 */
    public static final float SIDE_AT_WIDTH = 0.206f;    /* 222 / 1080 */
    public static final int GRID_COLUMNS = 3;
    public static final int GRID_GAP_DP = 4;
    public static final int GRID_RADIUS_DP = 2;

    private static final int REQ_CAM = 0x7a11;
    private static final String AUTHORITY = "com.alamchat.app.fileprovider";
    private static final String PICK_IMAGES = "android.provider.action.PICK_IMAGES";
    private static final String EMBED_SERVICE = "com.android.photopicker.core.embedded.EmbeddedService.BIND";

    private static AttachSheet live;

    private final Activity act;
    private final int req;
    private final boolean avatar;
    private final LifecycleRegistry life;

    private FrameLayout root;
    private FrameLayout sheet;
    private int sheetH;
    private int panelHpx;
    private FrameLayout camTile;
    private LinearLayout camStrip;
    private View flashButton;
    private boolean torch;
    private static volatile Uri pendingCapture;
    /* نفس رقم الطلب اللي الشيت اتفتح بيه، عشان صورة الكاميرا ترجع لمكانها الصح */
    private static volatile int pendingReq = REQ_CHAT;
    private static volatile boolean delivering;
    private FrameLayout band;
    private boolean camOk;
    private LinearLayout panel;
    private PreviewView previewView;
    private TextView title;
    private FrameLayout grid;
    private LinearLayout strip;
    private Uri picked;
    private final List<Uri> recent = new ArrayList<Uri>();
    private View shutter;
    private TextView camNote;

    private int bandH;
    private int collapsedH;
    private int fullH;
    private boolean expanded;

    private int gridKind;
    private boolean embeddedReady;
    private boolean finished;

    private final Handler ui = new Handler(Looper.getMainLooper());
    private final Executor main = new Executor() {
        public void execute(Runnable r) {
            ui.post(r);
        }
    };

    private ProcessCameraProvider provider;
    private Preview preview;
    private ImageCapture capture;
    private boolean front;
    private boolean cameraUp;
    private int permTries;

    private AttachSheet(Activity a, int request, boolean avatarMode) {
        act = a;
        req = request;
        avatar = avatarMode;
        front = avatarMode;
        life = new LifecycleRegistry(this);
        /* لازم يبقى live قبل build، لأن hasCameraApp بيسأل على الـActivity وقت البناء */
        liveRef = this;
        build();
    }

    public static AttachSheet open(Activity a, int request, boolean avatarMode) {
        AttachSheet s = new AttachSheet(a, request, avatarMode);
        s.attach();
        return s;
    }

    public static AttachSheet openChat(Activity a) {
        return open(a, REQ_CHAT, false);
    }

    public static AttachSheet openAvatar(Activity a) {
        return open(a, REQ_AVATAR, true);
    }

    public static AttachSheet current() {
        return live;
    }

    public Lifecycle getLifecycle() {
        return life;
    }

    private int dp(float v) {
        return Math.round(v * act.getResources().getDisplayMetrics().density);
    }

    private static GradientDrawable round(int color, float r) {
        GradientDrawable g = new GradientDrawable();
        g.setColor(color);
        g.setCornerRadius(r);
        return g;
    }

    private static GradientDrawable circle(int fill, int stroke, int strokeW) {
        GradientDrawable g = new GradientDrawable();
        g.setShape(GradientDrawable.OVAL);
        g.setColor(fill);
        if (strokeW > 0) {
            g.setStroke(strokeW, stroke);
        }
        return g;
    }

    private void build() {
        int w = act.getResources().getDisplayMetrics().widthPixels;
        int h = act.getResources().getDisplayMetrics().heightPixels;
        camOk = Build.VERSION.SDK_INT >= 29;
        fullH = h;
        sheetH = h;
        panelHpx = dp(24 + 100 + 8);
        bandH = h;

        root = new FrameLayout(act);
        root.setBackgroundColor(0x99000000);
        root.setLayoutDirection(View.LAYOUT_DIRECTION_RTL);
        root.setClickable(true);

        sheet = new FrameLayout(act);
        GradientDrawable sbg = new GradientDrawable();
        sbg.setColor(0xFF101A1D);
        float sr = dp(20);
        sbg.setCornerRadii(new float[]{sr, sr, sr, sr, 0f, 0f, 0f, 0f});
        sheet.setBackground(sbg);
        root.addView(sheet, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, panelHpx, Gravity.BOTTOM));

        panel = new LinearLayout(act);
        panel.setOrientation(LinearLayout.VERTICAL);
        panel.setClickable(true);
        sheet.addView(panel, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, panelHpx, Gravity.BOTTOM));
        panel.addView(makeHandle());

        /* صف واحد: الroll بيملا، وتايل الكاميرا في أوله — نفس ترتيب جوجل ماسدجز */
        FrameLayout row = new FrameLayout(act);
        row.setLayoutDirection(View.LAYOUT_DIRECTION_RTL);
        LinearLayout.LayoutParams rowlp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, dp(100));
        rowlp.setMargins(dp(4), 0, dp(4), dp(8));
        panel.addView(row, rowlp);

        strip = new LinearLayout(act);
        strip.setOrientation(LinearLayout.HORIZONTAL);
        strip.setGravity(Gravity.CENTER_VERTICAL | Gravity.END);
        strip.setClipToPadding(false);
        strip.setVisibility(View.GONE);
        row.addView(strip, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));

        /* تايل الكاميرا: 4dp حواف، 4dp حشو، 4:3، radius 4dp */
        camTile = new FrameLayout(act);
        GradientDrawable tbg = new GradientDrawable();
        tbg.setColor(0xFF1B2A2F);
        tbg.setCornerRadius(dp(4));
        tbg.setStroke(dp(1), 0x66FFFFFF);
        camTile.setBackground(tbg);
        camTile.setPadding(dp(4), dp(4), dp(4), dp(4));
        int tileW = Math.round(dp(100) * 3f / 4f);
        FrameLayout.LayoutParams tlp = new FrameLayout.LayoutParams(tileW, dp(100), Gravity.START | Gravity.CENTER_VERTICAL);
        tlp.leftMargin = dp(4);
        row.addView(camTile, tlp);
        View camIcon = new GridGlyph(act);
        camTile.addView(camIcon, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));
        camTile.setOnClickListener(new View.OnClickListener() {
            public void onClick(View v) {
                showCamera();
            }
        });
        /* التايل ظاهر دايمًا: الحارس القديم كان بيخفيه على أي جهاز أقل من 29 */
        camTile.setContentDescription("الكاميرا");
        camTile.setVisibility(View.VISIBLE);

        if (camOk) {
            /* شاشة الكاميرا الكاملة، زي camera_fragment.xml بالأرقام */
            band = new FrameLayout(act);
            band.setBackgroundColor(0xFF000000);
            band.setVisibility(View.GONE);
            root.addView(band, new FrameLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));

            previewView = new PreviewView(act);
            previewView.setScaleType(PreviewView.ScaleType.FILL_CENTER);
            previewView.setImplementationMode(PreviewView.ImplementationMode.COMPATIBLE);
            band.addView(previewView, new FrameLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));

            band.addView(scrim(true), new FrameLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, dp(112), Gravity.TOP));
            band.addView(scrim(false), new FrameLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, dp(200), Gravity.BOTTOM));

            camNote = new TextView(act);
            camNote.setTextSize(13f);
            camNote.setTypeface(Faces.face(act, false));
            camNote.setTextColor(0xFFFFD9D9);
            camNote.setGravity(Gravity.CENTER);
            camNote.setVisibility(View.GONE);
            band.addView(camNote, new FrameLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT, Gravity.CENTER));

            View camClose = iconButton("×", 48);
            camClose.setOnClickListener(new View.OnClickListener() {
                public void onClick(View v) {
                    closeCamera();
                }
            });
            band.addView(camClose, corner4(Gravity.TOP | Gravity.START));
            flashButton = iconButton("⚡", 48);
            flashButton.setOnClickListener(new View.OnClickListener() {
                public void onClick(View v) {
                    toggleFlash();
                }
            });
            band.addView(flashButton, corner4(Gravity.TOP | Gravity.END));

            /* شريط الأوضاع: 56dp وعلى 127dp من تحت، وشيب واحد بس لأن مفيش فيديو */
            LinearLayout modes = new LinearLayout(act);
            modes.setGravity(Gravity.CENTER);
            modes.addView(chip("صورة", true));
            FrameLayout.LayoutParams mlp = new FrameLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, dp(56), Gravity.BOTTOM);
            mlp.bottomMargin = dp(127);
            band.addView(modes, mlp);

            /* صف الشاتر: فليب 48dp متسلسل على شمال حلقة 72dp، والصف على 26dp من تحت */
            LinearLayout shotRow = new LinearLayout(act);
            shotRow.setOrientation(LinearLayout.HORIZONTAL);
            shotRow.setGravity(Gravity.CENTER_VERTICAL | Gravity.CENTER_HORIZONTAL);
            shotRow.setLayoutDirection(View.LAYOUT_DIRECTION_LTR);
            FrameLayout.LayoutParams shlp = new FrameLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, dp(72), Gravity.BOTTOM);
            shlp.bottomMargin = dp(26);
            band.addView(shotRow, shlp);

            FrameLayout ring = new FrameLayout(act);
            GradientDrawable rbg = new GradientDrawable();
            rbg.setShape(GradientDrawable.OVAL);
            rbg.setColor(0x00000000);
            rbg.setStroke(dp(3), 0xFFFFFFFF);
            ring.setBackground(rbg);
            LinearLayout.LayoutParams rlp = new LinearLayout.LayoutParams(dp(72), dp(72));
            shotRow.addView(ring, rlp);

            shutter = new View(act);
            GradientDrawable fill = new GradientDrawable();
            fill.setShape(GradientDrawable.OVAL);
            fill.setColor(0xFFCFD7DB);
            shutter.setBackground(fill);
            FrameLayout.LayoutParams flp = new FrameLayout.LayoutParams(dp(62), dp(62), Gravity.CENTER);
            ring.addView(shutter, flp);
            shutter.setOnClickListener(new View.OnClickListener() {
                public void onClick(View v) {
                    shoot();
                }
            });
            ring.setOnClickListener(new View.OnClickListener() {
                public void onClick(View v) {
                    shoot();
                }
            });

            LinearLayout.LayoutParams fl = new LinearLayout.LayoutParams(dp(48), dp(48));
            fl.rightMargin = 0;
            View flip = flipButton(48);
            shotRow.addView(flip, fl);

            /* شريط الصور تحت الشاتر جوه شاشة الكاميرا */
            camStrip = new LinearLayout(act);
            camStrip.setOrientation(LinearLayout.HORIZONTAL);
            camStrip.setGravity(Gravity.CENTER_VERTICAL);
            FrameLayout.LayoutParams cslp = new FrameLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, dp(88), Gravity.BOTTOM);
            cslp.bottomMargin = dp(8);
            band.addView(camStrip, cslp);
        }
        if (camStrip != null) {
            dragOn(camStrip);
        }
        dragOn(panel);

        /* شبكة قديمة: بتفضل موجودة عشان مسار "مفيش منتقي مدمج" يشتغل، ومخفية دايماً */
        grid = new FrameLayout(act);
        grid.setVisibility(View.GONE);
        panel.addView(grid, new LinearLayout.LayoutParams(0, 0));
    }

    /** تدرّج الشاشة العلوي والسفلي زي scrim_top / scrim_bottom */
    private View scrim(boolean top) {
        View v = new View(act);
        GradientDrawable g = new GradientDrawable(
                top ? GradientDrawable.Orientation.TOP_BOTTOM : GradientDrawable.Orientation.BOTTOM_TOP,
                new int[]{0xB3000000, 0x00000000});
        v.setBackground(g);
        return v;
    }

    /** صف "صورة" فوق زرار التصوير. الشيب المختار أبيض، وغيره غامق. */
    private View chip(String text, boolean on) {
        TextView v = new TextView(act);
        v.setText(text);
        v.setTextSize(13f);
        v.setTypeface(Faces.face(act, true));
        v.setTextColor(on ? 0xFF0D1916 : 0xFFEDF5F4);
        v.setGravity(Gravity.CENTER);
        v.setBackground(round(on ? 0xFFFFFFFF : 0x66000000, dp(18)));
        v.setPadding(dp(18), dp(7), dp(18), dp(7));
        return v;
    }

    private FrameLayout.LayoutParams corner4(int gravity) {
        FrameLayout.LayoutParams lp = new FrameLayout.LayoutParams(dp(48), dp(48), gravity);
        lp.topMargin = dp(4);
        if ((gravity & Gravity.START) != 0) {
            lp.leftMargin = dp(4);
        } else {
            lp.rightMargin = dp(4);
        }
        return lp;
    }

    /** كاميرا التلفون نفسها: intent للنظام بمكان حفظ من عندنا، والصورة بترجع بنفس مسار المعرض. */
    private void showCamera() {
        try {
            if (!hasCameraApp()) {
                /* مفيش كاميرا على الجهاز: منتقي الصور بدل زرار ميت */
                openPicker();
                return;
            }
            File dir = act.getCacheDir();
            File f = new File(dir, "capture_" + System.currentTimeMillis() + ".jpg");
            Uri out = androidx.core.content.FileProvider.getUriForFile(act, AUTHORITY, f);
            Intent i = new Intent(android.provider.MediaStore.ACTION_IMAGE_CAPTURE);
            i.putExtra(android.provider.MediaStore.EXTRA_OUTPUT, out);
            i.addFlags(Intent.FLAG_GRANT_WRITE_URI_PERMISSION | Intent.FLAG_GRANT_READ_URI_PERMISSION);
            pendingCapture = out;
            pendingReq = req;
            watchCapture(act);
            dismiss();
            act.startActivityForResult(i, req);
        } catch (Throwable t) {
            pendingCapture = null;
        }
    }

    /** هل في تطبيق كاميرا على الجهاز؟ لو مفيش، التايل بيتشال بدل ما يبقى زر ميت. */
    static boolean hasCameraApp() {
        try {
            Intent i = new Intent(android.provider.MediaStore.ACTION_IMAGE_CAPTURE);
            android.content.pm.PackageManager pm = act().getPackageManager();
            boolean res = i.resolveActivity(pm) != null;
            int n = 0;
            try {
                java.util.List<android.content.pm.ResolveInfo> list = pm.queryIntentActivities(i, 0);
                n = list == null ? 0 : list.size();
            } catch (Throwable t) {
            }
            android.util.Log.i("AttachSheet", "camera check: resolve=" + res + " query=" + n
                    + " sdk=" + android.os.Build.VERSION.SDK_INT);
            /* resolveActivity بيرجع null على أندرويد 11+ لو الكويريز ناقصة، فبنسأل مين بيرد على الإنستنت */
            return res || n > 0;
        } catch (Throwable t) {
            /* لو السؤال نفسه فشل، منخبيش حاجة شغالة: التايل يفضل ظاهر */
            android.util.Log.w("AttachSheet", "camera check failed, showing the tile", t);
            return true;
        }
    }

    private static AttachSheet liveRef;

    private static android.app.Activity act() {
        return liveRef == null ? null : liveRef.act;
    }

    /** أول ما التطبيق يرجع للمقدمة بعد الكاميرا: الصورة تتسلّم زي ما المعرض بيسلّم. */
    private static void watchCapture(final Activity a) {
        try {
            a.getApplication().registerActivityLifecycleCallbacks(new android.app.Application.ActivityLifecycleCallbacks() {
                public void onActivityCreated(Activity x, android.os.Bundle b) { }
                public void onActivityStarted(Activity x) { }
                public void onActivityResumed(Activity x) {
                    if (x != a || pendingCapture == null || delivering) {
                        return;
                    }
                    final Uri u = pendingCapture;
                    delivering = true;
                    a.getApplication().unregisterActivityLifecycleCallbacks(this);
                    a.getWindow().getDecorView().postDelayed(new Runnable() {
                        public void run() {
                            delivering = false;
                            pendingCapture = null;
                            try {
                                /* content:// ملهاش مسار على القرص: بنسأل الريسولفر عن الحجم */
                                long size = -1L;
                                try {
                                    android.content.res.AssetFileDescriptor afd =
                                            a.getContentResolver().openAssetFileDescriptor(u, "r");
                                    if (afd != null) {
                                        size = afd.getLength();
                                        afd.close();
                                    }
                                } catch (Throwable t) {
                                }
                                boolean ok = size > 0L;
                                android.util.Log.i("AttachSheet", "capture back: uri=" + u
                                        + " bytes=" + size);
                                if (ok) {
                                    /* ننسخ لملف عندنا، عشان التسليم ميحتاجش صلاحية URI بتخلص */
                                    Uri local = copyToCache(a, u);
                                    android.util.Log.i("AttachSheet", "capture copied: " + local);
                                    deliverTo(a, local == null ? u : local);
                                } else {
                                    /* الكاميرا رجعت من غير صورة (إلغاء): منتقي الصور بدل زرار ميت */
                                    android.util.Log.i("AttachSheet", "capture cancelled, opening the picker");
                                    pickerFallback(a);
                                }
                            } catch (Throwable t) {
                            }
                        }
                    }, 250);
                }
                public void onActivityPaused(Activity x) { }
                public void onActivityStopped(Activity x) { }
                public void onActivitySaveInstanceState(Activity x, android.os.Bundle b) { }
                public void onActivityDestroyed(Activity x) { }
            });
        } catch (Throwable t) {
        }
    }

    /** نسخة عندنا في الكاش، عشان التسليم يبقى على ملف حقيقي مش صلاحية URI مؤقتة. */
    private static Uri copyToCache(Activity a, Uri src) {
        try {
            java.io.File out = new java.io.File(a.getCacheDir(),
                    "shot_" + System.currentTimeMillis() + ".jpg");
            java.io.InputStream in = a.getContentResolver().openInputStream(src);
            if (in == null) {
                return null;
            }
            java.io.FileOutputStream fos = new java.io.FileOutputStream(out);
            byte[] buf = new byte[8192];
            int n;
            while ((n = in.read(buf)) > 0) {
                fos.write(buf, 0, n);
            }
            fos.close();
            in.close();
            if (out.length() <= 0L) {
                return null;
            }
            return androidx.core.content.FileProvider.getUriForFile(a, AUTHORITY, out);
        } catch (Throwable t) {
            android.util.Log.w("AttachSheet", "copy to cache failed", t);
            return null;
        }
    }

    /** نفس تسليم deliver لكن من غير الشيت (الشيت اتقفل قبل الكاميرا). */
    private static void deliverTo(Activity a, Uri uri) {
        try {
            Intent data = new Intent();
            data.setData(uri);
            Method m = resultMethod(a.getClass());
            android.util.Log.i("AttachSheet", "capture deliver: handler=" + (m != null)
                    + " to=" + a.getClass().getSimpleName() + " uri=" + uri);
            if (m != null) {
                m.setAccessible(true);
                m.invoke(a, Integer.valueOf(pendingReq), Integer.valueOf(Activity.RESULT_OK), data);
            }
        } catch (Throwable t) {
        }
    }

    /** كاميرا النظام من غير الشيت: نفس المسار، ولو مفيش كاميرا بيفتح منتقي الصور. */
    public static void shoot(final Activity a, int request) {
        try {
            Intent probe = new Intent(android.provider.MediaStore.ACTION_IMAGE_CAPTURE);
            boolean cameraApp = probe.resolveActivity(a.getPackageManager()) != null;
            if (!cameraApp) {
                try {
                    java.util.List<android.content.pm.ResolveInfo> list =
                            a.getPackageManager().queryIntentActivities(probe, 0);
                    cameraApp = list != null && list.size() > 0;
                } catch (Throwable t) {
                }
            }
            if (!cameraApp) {
                a.startActivityForResult(classicPicker(a), request);
                return;
            }
            File f = new File(a.getCacheDir(), "capture_" + System.currentTimeMillis() + ".jpg");
            Uri out = androidx.core.content.FileProvider.getUriForFile(a, AUTHORITY, f);
            Intent i = new Intent(android.provider.MediaStore.ACTION_IMAGE_CAPTURE);
            i.putExtra(android.provider.MediaStore.EXTRA_OUTPUT, out);
            i.addFlags(Intent.FLAG_GRANT_WRITE_URI_PERMISSION | Intent.FLAG_GRANT_READ_URI_PERMISSION);
            pendingCapture = out;
            pendingReq = request;
            watchCapture(a);
            a.startActivityForResult(i, request);
        } catch (Throwable t) {
            pendingCapture = null;
        }
    }

    /** الكاميرا اتلغت أو رجعت فاضية: نفتح منتقي النظام بنفس رقم الطلب. */
    private static void pickerFallback(Activity a) {
        try {
            a.startActivityForResult(classicPicker(a), pendingReq);
        } catch (Throwable t) {
        }
    }

    private void closeCamera() {
        band.setVisibility(View.GONE);
        cameraUp = false;
        try {
            if (provider != null) {
                provider.unbindAll();
            }
        } catch (Throwable t) {
        }
    }

    private void toggleFlash() {
        try {
            if (provider == null) {
                return;
            }
            androidx.camera.core.Camera cam = provider.bindToLifecycle(
                    AttachSheet.this, selector(), preview, capture);
            torch = !torch;
            cam.getCameraControl().enableTorch(torch);
        } catch (Throwable t) {
        }
    }

    private FrameLayout.LayoutParams corner(int gravity) {
        FrameLayout.LayoutParams lp = new FrameLayout.LayoutParams(dp(44), dp(44), gravity);
        lp.topMargin = dp(14);
        lp.leftMargin = dp(10);
        lp.rightMargin = dp(10);
        return lp;
    }

    private View iconButton(String glyph, int size) {
        TextView v = new TextView(act);
        v.setText(glyph);
        v.setTextSize(22f);
        v.setTextColor(0xFFFFFFFF);
        v.setGravity(Gravity.CENTER);
        v.setOnClickListener(new View.OnClickListener() {
            public void onClick(View x) {
                dismiss();
            }
        });
        return v;
    }

    private View switchButton() {
        TextView v = new TextView(act);
        v.setText("⟳");
        v.setTextSize(24f);
        v.setTextColor(0xFFFFFFFF);
        v.setGravity(Gravity.CENTER);
        v.setOnClickListener(new View.OnClickListener() {
            public void onClick(View x) {
                front = !front;
                bindCamera();
            }
        });
        return v;
    }

    private View galleryButton(int size) {
        View v = new View(act);
        v.setBackground(circle(0x33FFFFFF, 0xFFFFFFFF, dp(2)));
        FrameLayout inner = new FrameLayout(act);
        GridGlyph g = new GridGlyph(act);
        FrameLayout.LayoutParams glp = new FrameLayout.LayoutParams(size / 2, size / 2, Gravity.CENTER);
        inner.addView(g, glp);
        v.setOnClickListener(new View.OnClickListener() {
            public void onClick(View x) {
                openPicker();
            }
        });
        return v;
    }

    private View flipButton(int size) {
        View v = new View(act);
        v.setBackground(circle(0x33FFFFFF, 0xFFFFFFFF, dp(2)));
        return v;
    }

    private View makeHandle() {
        FrameLayout wrap = new FrameLayout(act);
        View bar = new View(act);
        bar.setBackground(round(0x66C5D8D6, dp(2)));
        FrameLayout.LayoutParams lp = new FrameLayout.LayoutParams(dp(32), dp(4), Gravity.TOP | Gravity.CENTER_HORIZONTAL);
        lp.topMargin = dp(10);
        wrap.addView(bar, lp);
        wrap.setLayoutParams(new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, dp(24)));
        dragOn(wrap);
        return wrap;
    }

    private CharSequence titleFor() {
        if (avatar) {
            return "صورة البروفايل";
        }
        String name = "";
        try {
            int id = act.getResources().getIdentifier("peerName", "id", act.getPackageName());
            View v = id == 0 ? null : act.findViewById(id);
            if (v instanceof TextView) {
                name = String.valueOf(((TextView) v).getText()).trim();
            }
        } catch (Throwable t) {
            name = "";
        }
        String label = "إلى ";
        if (name.length() == 0) {
            return "إلى المحادثة";
        }
        SpannableStringBuilder b = new SpannableStringBuilder(label + name);
        b.setSpan(new ForegroundColorSpan(0xFFA1B4B6), 0, label.length(),
                Spanned.SPAN_EXCLUSIVE_EXCLUSIVE);
        return b;
    }

    private void attach() {
        ViewGroup content = (ViewGroup) act.findViewById(android.R.id.content);
        if (content == null) {
            content = (ViewGroup) act.getWindow().getDecorView();
        }
        content.addView(root, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));
        live = this;
        liveRef = this;
        life.setCurrentState(Lifecycle.State.RESUMED);
        buildGrid();
        loadStrip();
        startMediaFlow();
    }

    /** السحب لفوق على لوحة الشريط بيفتح منتقي النظام على الشاشة كلها، زي الفيديو. */
    private void dragOn(View v) {
        v.setOnTouchListener(new View.OnTouchListener() {
            float startY;

            public boolean onTouch(View view, MotionEvent e) {
                switch (e.getActionMasked()) {
                    case MotionEvent.ACTION_DOWN:
                        startY = e.getRawY();
                        return true;
                    case MotionEvent.ACTION_UP:
                        openPicker();
                        return true;
                    case MotionEvent.ACTION_CANCEL:
                        return true;
                    default:
                        return true;
                }
            }
        });
    }

    private boolean compact() {
        return false;
    }

    private void setPanelHeight(int h) {
        ViewGroup.LayoutParams lp = panel.getLayoutParams();
        if (lp.height != h) {
            lp.height = h;
            panel.setLayoutParams(lp);
        }
    }

    private void snap() {
        if (panel.getLayoutParams().height >= (collapsedH + fullH) / 2) {
            expand();
        } else {
            collapse();
        }
    }

    public void expand() {
        growTo(fullH);
        expanded = true;
    }

    public void collapse() {
        growTo(panel.getLayoutParams().height);
        expanded = false;
    }

    /** نفس منحنى جوجل: الشيت بيكبر والكروت بتخف مع القيمة. */
    private void growTo(final int target) {
        final int from = panel.getLayoutParams().height;
        final long t0 = System.currentTimeMillis();
        ui.post(new Runnable() {
            public void run() {
                if (finished) {
                    return;
                }
                float v = Math.min(1f, (System.currentTimeMillis() - t0) / 220f);
                setPanelHeight(from + Math.round((target - from) * v));
                float fade = 1f - Math.min(1f, v / 0.625f);
                if (shutter != null) {
                    shutter.setAlpha(fade);
                }
                if (grid != null) {
                    grid.setAlpha(fade);
                }
                if (v < 1f) {
                    ui.post(this);
                } else {
                    if (shutter != null) {
                        shutter.setAlpha(1f);
                    }
                    if (grid != null) {
                        grid.setAlpha(1f);
                    }
                }
            }
        });
    }

    public void toggle() {
        if (expanded) {
            collapse();
        } else {
            expand();
        }
    }

    private void animateTo(int target) {
        final int from = panel.getLayoutParams().height;
        final long t0 = System.currentTimeMillis();
        ui.post(new Runnable() {
            public void run() {
                if (finished) {
                    return;
                }
                float p = Math.min(1f, (System.currentTimeMillis() - t0) / 180f);
                float e = new DecelerateInterpolator().getInterpolation(p);
                setPanelHeight(from + Math.round((target - from) * e));
                if (p < 1f) {
                    ui.post(this);
                }
            }
        });
    }

    /** قبل أندرويد 10 مفيش PreviewView، فالشيت بيفتح بالشريط والمنتقي بس من غير شريط كاميرا. */
    private void startMediaFlow() {
        if (Build.VERSION.SDK_INT < 23) {
            loadStrip();
            return;
        }
        /* مفيش طلب إذن صور: الشريط بيظهر بس لو الإذن موجود أصلاً، والمعرض من منتقي النظام */
        try {
            if (!hasMedia()) {
                return;
            }
        } catch (Throwable t) {
            return;
        }
        ui.postDelayed(new Runnable() {
            public void run() {
                if (!finished) {
                    loadStrip();
                }
            }
        }, 700);
    }


    private void startCameraFlow() {
        try {
            if (!hasCamera()) {
                askPermissions();
                return;
            }
            bindCamera();
            camNote.setVisibility(View.GONE);
            requestCamera();
        } catch (Throwable t) {
            camFail("مش قادر أفتح الكاميرا");
        }
    }

    private boolean hasCamera() {
        try {
            return Build.VERSION.SDK_INT < 23
                    || act.checkSelfPermission(android.Manifest.permission.CAMERA) == PackageManager.PERMISSION_GRANTED;
        } catch (Throwable t) {
            return false;
        }
    }

    private void askPermissions() {
        if (Build.VERSION.SDK_INT < 23) {
            bindCamera();
            return;
        }
        /* مفيش إذن كاميرا في المانيفست: الشاشة بتقول مفيش كاميرا بدل ما تطلب إذن مش معلن */
        camFail("no permission");
    }

    private void requestCamera() {
        try {
            if (Build.VERSION.SDK_INT < 23) {
                bindCamera();
                return;
            }
            camFail("no permission");
        } catch (Throwable t) {
            return;
        }
        permTries = 0;
        waitPermission();
    }

    private void waitPermission() {
        ui.postDelayed(new Runnable() {
            public void run() {
                if (finished || cameraUp) {
                    return;
                }
                if (hasCamera()) {
                    camNote.setVisibility(View.GONE);
                    bindCamera();
                }
                if (hasMedia()) {
                    loadStrip();
                }
                if (hasCamera() && hasMedia()) {
                    return;
                }
                permTries++;
                if (permTries < 10) {
                    waitPermission();
                } else if (!hasCamera()) {
                    camFail("no permission");
                }
            }
        }, 400);
    }

    private CameraSelector selector() {
        return front ? CameraSelector.DEFAULT_FRONT_CAMERA : CameraSelector.DEFAULT_BACK_CAMERA;
    }

    private void bindCamera() {
        try {
            ListenableFuture<ProcessCameraProvider> f = ProcessCameraProvider.getInstance(act);
            f.addListener(new Runnable() {
                public void run() {
                    try {
                        provider = f.get();
                        preview = new Preview.Builder().build();
                        preview.setSurfaceProvider(previewView.getSurfaceProvider());
                        capture = new ImageCapture.Builder()
                                .setCaptureMode(ImageCapture.CAPTURE_MODE_MINIMIZE_LATENCY)
                                .build();
                        provider.unbindAll();
                        provider.bindToLifecycle(AttachSheet.this, selector(), preview, capture);
                        cameraUp = true;
                        camNote.setVisibility(View.GONE);
                    } catch (Throwable t) {
                        camFail("مش قادر أفتح الكاميرا");
                    }
                }
            }, main);
        } catch (Throwable t) {
            camFail("مش قادر أفتح الكاميرا");
        }
    }

    private void shoot() {
        try {
            if (capture == null) {
                camFail("مش قادر أفتح الكاميرا");
                return;
            }
            final File f = new File(act.getCacheDir(), "attach_" + System.currentTimeMillis() + ".jpg");
            ImageCapture.OutputFileOptions opts =
                    new ImageCapture.OutputFileOptions.Builder(f).build();
            shutter.animate().scaleX(0.88f).scaleY(0.88f).setDuration(90).withEndAction(new Runnable() {
                public void run() {
                    shutter.animate().scaleX(1f).scaleY(1f).setDuration(90).start();
                }
            }).start();
            capture.takePicture(opts, main,
                    new ImageCapture.OnImageSavedCallback() {
                        public void onImageSaved(ImageCapture.OutputFileResults r) {
                            try {
                                deliver(androidx.core.content.FileProvider.getUriForFile(act, AUTHORITY, f));
                            } catch (Throwable t) {
                                camFail("مش قادر أحفظ الصورة");
                            }
                        }

                        public void onError(ImageCaptureException e) {
                            camFail("مش قادر أصوّر");
                        }
                    });
        } catch (Throwable t) {
            camFail("مش قادر أفتح الكاميرا");
        }
    }

    /** الكاميرا مش شغالة: نخفي الشريط خالص بدل ما نعرض شاشة ميتة. */
    private void camFail(String why) {
        cameraUp = false;
        if (finished) {
            return;
        }
        /* مفيش كاميرا: بنرجع للشيت بالroll والمنتقي، ومفيش شاشة سودة ولا نص خطأ */
        closeCamera();
    }

    private int compactH() {
        int h = panelBaseH();
        if (strip != null && strip.getVisibility() == View.VISIBLE && strip.getChildCount() > 0) {
            h += dp(72) + dp(6);
        }
        return h;
    }

    /** صف الصور الأخيرة من المعرض + صف "المعرض" اللي بيفتح منتقي النظام. */
    private void buildGrid() {
        grid.removeAllViews();
        gridKind = 1;
        LinearLayout tile = new LinearLayout(act);
        tile.setOrientation(LinearLayout.HORIZONTAL);
        tile.setGravity(Gravity.CENTER_VERTICAL);
        tile.setBackground(round(0xFF1B2A2F, dp(14)));
        tile.setClickable(true);
        tile.setPadding(dp(14), dp(12), dp(14), dp(12));
        tile.setOnClickListener(new View.OnClickListener() {
            public void onClick(View v) {
                openPicker();
            }
        });
        View glyph = new GridGlyph(act);
        LinearLayout.LayoutParams glp = new LinearLayout.LayoutParams(dp(30), dp(30));
        glp.setMarginEnd(dp(12));
        tile.addView(glyph, glp);
        LinearLayout col = new LinearLayout(act);
        col.setOrientation(LinearLayout.VERTICAL);
        TextView name = new TextView(act);
        name.setText("المعرض");
        name.setTextSize(15f);
        name.setTypeface(Faces.face(act, true));
        name.setTextColor(0xFFEDF5F4);
        TextView sub = new TextView(act);
        sub.setText("كل الصور والفيديو");
        sub.setTextSize(11f);
        sub.setTypeface(Faces.face(act, false));
        sub.setTextColor(0xFFA1B4B6);
        col.addView(name);
        col.addView(sub);
        tile.addView(col, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        grid.addView(tile, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
        relayout();
    }


    /** مفيش إذن صور في التطبيق: الشريط مش بيتعرض، والمعرض من منتقي النظام */
    private boolean hasMedia() {
        return false;
    }

    /** شريط آخر الصور من مكتبته، الأحدث الأول، مربعات صغيرة بحواف مدوّرة والمختار بإطار. */
    private void loadStrip() {
        strip.removeAllViews();
        recent.clear();
        if (!hasMedia()) {
            return;
        }
        Cursor c = null;
        try {
            c = act.getContentResolver().query(MediaStore.Images.Media.EXTERNAL_CONTENT_URI,
                    new String[]{MediaStore.Images.Media._ID}, null, null,
                    MediaStore.Images.Media.DATE_ADDED + " DESC");
            while (c != null && c.moveToNext() && recent.size() < 8) {
                recent.add(ContentUris.withAppendedId(MediaStore.Images.Media.EXTERNAL_CONTENT_URI, c.getLong(0)));
            }
        } catch (Throwable t) {
            recent.clear();
        } finally {
            if (c != null) {
                try {
                    c.close();
                } catch (Throwable t) {
                }
            }
        }
        for (int i = 0; i < recent.size(); i++) {
            final Uri u = recent.get(i);
            final ImageView iv = new ImageView(act);
            iv.setScaleType(ImageView.ScaleType.CENTER_CROP);
            iv.setBackground(outline(false));
            LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(dp(64), dp(64));
            lp.setMarginEnd(dp(8));
            iv.setOnClickListener(new View.OnClickListener() {
                public void onClick(View v) {
                    picked = u;
                    deliver(u);
                }
            });
            strip.addView(iv, lp);
            thumb(u, iv, dp(64));
        }
        strip.setVisibility(strip.getChildCount() > 0 ? View.VISIBLE : View.GONE);
        if (camStrip != null) {
            camStrip.removeAllViews();
            for (int i = 0; i < recent.size(); i++) {
                final Uri u = recent.get(i);
                ImageView iv = new ImageView(act);
                iv.setScaleType(ImageView.ScaleType.CENTER_CROP);
                iv.setBackground(outline(false));
                LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(dp(72), dp(72));
                lp.setMarginEnd(dp(8));
                iv.setOnClickListener(new View.OnClickListener() {
                    public void onClick(View v) {
                        picked = u;
                        deliver(u);
                    }
                });
                camStrip.addView(iv, lp);
                thumb(u, iv, dp(72));
            }
        }
        relayout();
    }

    private GradientDrawable outline(boolean on) {
        GradientDrawable g = new GradientDrawable();
        g.setColor(0xFF20363C);
        g.setCornerRadius(dp(10));
        if (on) {
            g.setStroke(dp(2), 0xFF55E99D);
        }
        return g;
    }

    private void thumb(final Uri u, final ImageView iv, final int size) {
        new Thread(new Runnable() {
            public void run() {
                Bitmap b = null;
                try {
                    BitmapFactory.Options o = new BitmapFactory.Options();
                    o.inJustDecodeBounds = true;
                    android.content.res.AssetFileDescriptor a1 = act.getContentResolver().openAssetFileDescriptor(u, "r");
                    BitmapFactory.decodeFileDescriptor(a1.getFileDescriptor(), null, o);
                    a1.close();
                    int sample = 1;
                    while (o.outWidth / (sample * 2) >= size) {
                        sample *= 2;
                    }
                    BitmapFactory.Options o2 = new BitmapFactory.Options();
                    o2.inSampleSize = sample;
                    android.content.res.AssetFileDescriptor a2 = act.getContentResolver().openAssetFileDescriptor(u, "r");
                    b = BitmapFactory.decodeFileDescriptor(a2.getFileDescriptor(), null, o2);
                    a2.close();
                } catch (Throwable t) {
                    b = null;
                }
                final Bitmap bmp = b;
                if (bmp == null) {
                    return;
                }
                ui.post(new Runnable() {
                    public void run() {
                        iv.setImageBitmap(bmp);
                    }
                });
            }
        }).start();
    }

    /** لوحة الشريط: المقبض + الشريط. ولو الكاميرا مش شغالة، اللوحة بتملا الشيت كله. */
    private int panelBaseH() {
        return dp(24 + 12);
    }

    private int panelH() {
        return panelHpx;
    }

    private boolean bandHidden() {
        return band == null || band.getVisibility() == View.GONE;
    }

    /** الشيت مقاس واحد: صف الroll وتايل الكاميرا. شاشة الكاميرا بتغطي الشاشة كلها لما تتفتح. */
    private void relayout() {
        if (finished) {
            return;
        }
        setPanelHeight(panelHpx);
        if (camTile != null) {
            camTile.setVisibility(View.VISIBLE);
        }
        if (grid != null) {
            grid.setVisibility(View.GONE);
        }
    }

    public void openPicker() {
        Intent i = classicPicker(act);
        dismiss();
        try {
            act.startActivityForResult(i, req);
        } catch (Throwable t) {
            deliverNothing();
        }
    }

    /**
     * منتقي النظام العادي. مش بنستخدم ACTION_PICK_IMAGES خالص: على سامسونج
     * المنتقي ده بيعرض كاميرا النظام جواه، وده اللي حصل على جهازه في 259.
     */
    public static Intent classicPicker(Activity a) {
        try {
            if (Build.VERSION.SDK_INT >= 33) {
                Intent p = new Intent(PICK_IMAGES);
                p.setType("image/*");
                if (a.getPackageManager().resolveActivity(p, 0) != null) {
                    return p;
                }
            }
        } catch (Throwable t) {
        }
        Intent i = new Intent(Intent.ACTION_GET_CONTENT);
        i.setType("image/*");
        i.addCategory(Intent.CATEGORY_OPENABLE);
        return i;
    }

    public void onReady() {
        embeddedReady = true;
    }

    public void onPicked(Uri uri) {
        if (uri != null) {
            deliver(uri);
        }
    }

    public void onComplete() {
        dismiss();
    }

    public void onError(String why) {
        if (!finished && gridKind == 2) {
            buildGrid();
        }
    }

    private void deliver(Uri uri) {
        if (uri == null) {
            return;
        }
        dismiss();
        try {
            Intent data = new Intent();
            data.setData(uri);
            Method m = resultMethod(act.getClass());
            if (m != null) {
                m.setAccessible(true);
                m.invoke(act, Integer.valueOf(req), Integer.valueOf(Activity.RESULT_OK), data);
            }
        } catch (Throwable t) {
        }
    }

    private void deliverNothing() {
        try {
            Method m = resultMethod(act.getClass());
            if (m != null) {
                m.setAccessible(true);
                m.invoke(act, Integer.valueOf(req), Integer.valueOf(Activity.RESULT_CANCELED), new Intent());
            }
        } catch (Throwable t) {
        }
    }

    private static Method resultMethod(Class<?> k) {
        for (Class<?> c = k; c != null; c = c.getSuperclass()) {
            try {
                return c.getDeclaredMethod("onActivityResult", Integer.TYPE, Integer.TYPE, Intent.class);
            } catch (Throwable t) {
            }
        }
        return null;
    }

    public void dismiss() {
        if (finished) {
            return;
        }
        finished = true;
        if (live == this) {
            live = null;
        }
        try {
            ui.removeCallbacksAndMessages(null);
        } catch (Throwable t) {
        }
        try {
            life.setCurrentState(Lifecycle.State.DESTROYED);
        } catch (Throwable t) {
        }
        try {
            if (provider != null) {
                provider.unbindAll();
            }
        } catch (Throwable t) {
        }
        provider = null;
        capture = null;
        preview = null;
        try {
            ViewGroup parent = (ViewGroup) root.getParent();
            if (parent != null) {
                parent.removeView(root);
            }
        } catch (Throwable t) {
        }
    }

    public View rootView() {
        return root;
    }

    public View cameraBandView() {
        return band;
    }

    public PreviewView previewView() {
        return previewView;
    }

    public TextView titleView() {
        return title;
    }

    public View shutterView() {
        return shutter;
    }

    public LinearLayout stripView() {
        return strip;
    }

    public boolean cameraSupported() {
        return camOk;
    }

    public View cameraTileView() {
        return camTile;
    }

    public LinearLayout camStripView() {
        return camStrip;
    }

    public FrameLayout gridView() {
        return grid;
    }

    public int gridKind() {
        return gridKind;
    }

    public boolean isExpanded() {
        return expanded;
    }

    public int panelHeight() {
        return panel.getLayoutParams().height;
    }

    public int collapsedHeight() {
        return sheetH;
    }

    public int expandedHeight() {
        return sheetH;
    }

    public int sheetHeight() {
        return sheetH;
    }

    public int compactHeight() {
        return compactH();
    }

    public int bandHeight() {
        return bandH;
    }

    public void expandNow() {
        relayout();
    }

    public void collapseNow() {
        relayout();
    }

    public static final class GridGlyph extends View {
        private final Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);

        public GridGlyph(Context c) {
            super(c);
            p.setColor(0xFFFFFFFF);
        }

        protected void onDraw(Canvas canvas) {
            float w = getWidth();
            float gap = w * 0.12f;
            float cell = (w - gap * 2f) / 3f;
            RectF r = new RectF();
            for (int i = 0; i < 3; i++) {
                for (int j = 0; j < 3; j++) {
                    r.set(i * (cell + gap), j * (cell + gap), i * (cell + gap) + cell, j * (cell + gap) + cell);
                    canvas.drawRoundRect(r, cell * 0.28f, cell * 0.28f, p);
                }
            }
        }
    }
}
