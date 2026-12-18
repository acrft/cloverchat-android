package com.alamchat.app;

import android.app.Activity;
import android.content.Intent;
import android.graphics.drawable.GradientDrawable;
import android.net.Uri;
import android.os.Build;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;

import java.io.File;

/**
 * شاشة صورة الملف الشخصي: الصورة كبيرة في النص، فوقها شريط فيه رجوع والعنوان ومشاركة وقلم،
 * والقلم بيفتح شيت من تحت فيه الكاميرا والمعرض. أخضر غامق وعربي RTL.
 */
public final class ProfilePhoto {

    private static final String AUTHORITY = "com.alamchat.app.fileprovider";
    private static final String PICK_IMAGES = "android.provider.action.PICK_IMAGES";
    public static final int REQ_AVATAR = 3001;

    private static ProfilePhoto live;
    private static volatile Uri pendingCapture;

    private final Activity act;
    private final FrameLayout root;
    private FrameLayout sheet;
    private boolean finished;

    private ProfilePhoto(Activity a) {
        act = a;
        root = new FrameLayout(a);
    }

    public static ProfilePhoto open(Activity a) {
        ProfilePhoto p = new ProfilePhoto(a);
        p.build();
        p.attach();
        live = p;
        return p;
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

    private void build() {
        int w = act.getResources().getDisplayMetrics().widthPixels;
        root.setBackgroundColor(0xFF0D1916);
        root.setLayoutDirection(View.LAYOUT_DIRECTION_RTL);
        root.setClickable(true);

        /* الشريط العلوي */
        FrameLayout bar = new FrameLayout(act);
        FrameLayout.LayoutParams blp = new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, dp(56), Gravity.TOP);
        root.addView(bar, blp);

        TextView back = glyph("‹", 34);
        back.setGravity(Gravity.CENTER);
        back.setOnClickListener(new View.OnClickListener() {
            public void onClick(View v) {
                close();
            }
        });
        bar.addView(back, new FrameLayout.LayoutParams(dp(48), dp(48), Gravity.START | Gravity.CENTER_VERTICAL));

        TextView title = new TextView(act);
        title.setText("صورة الملف الشخصي");
        title.setTextSize(17f);
        title.setTypeface(Faces.face(act, true));
        title.setTextColor(0xFFEDF5F4);
        title.setGravity(Gravity.CENTER);
        bar.addView(title, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, dp(56), Gravity.CENTER));

        /* القلم في شاشة الصورة الكبيرة: بيفتح اختيارين الكاميرا أو المعرض */
        TextView pencil = glyph("\u270E", 22);
        pencil.setGravity(Gravity.CENTER);
        pencil.setTextColor(0xFFFFFFFF);
        pencil.setOnClickListener(new View.OnClickListener() {
            public void onClick(View v) {
                try {
                    BadgeMenu.open(act);
                } catch (Throwable t) {
                }
            }
        });
        FrameLayout.LayoutParams penLp = new FrameLayout.LayoutParams(dp(48), dp(48),
                Gravity.END | Gravity.CENTER_VERTICAL);
        penLp.rightMargin = dp(8);
        bar.addView(pencil, penLp);

        /* الصورة: مربع بحواف مدوّرة، مش قص كامل */
        int side = Math.min(w - dp(48), dp(360));
        ImageView photo = new ImageView(act);
        /* الصورة كاملة جوه المربع، من غير قص دايرة */
        photo.setScaleType(ImageView.ScaleType.FIT_CENTER);
        photo.setBackground(round(0xFF16241F, dp(18)));
        GradientDrawable frame = round(0xFF16241F, dp(18));
        photo.setBackground(frame);
        FrameLayout.LayoutParams plp = new FrameLayout.LayoutParams(side, side, Gravity.CENTER);
        root.addView(photo, plp);
        /* نفس مصدر صورة شاشة التعديل: ملف الحساب المحفوظ */
        try {
            String url = "";
            String name = "";
            try {
                Store st = Store.Companion.get(act);
                org.json.JSONObject prof = st == null ? null : st.profile();
                if (prof != null) {
                    url = prof.optString("photo", "");
                    name = Users.INSTANCE.displayName(prof);
                }
            } catch (Throwable t) {
            }
            FullPhoto.load(photo, url);
            /* لو مفيش صورة خالص، بنحط أيقونة شخص بدل مربع فاضي */
            photo.postDelayed(new Runnable() {
                public void run() {
                    try {
                        if (photo.getDrawable() == null) {
                            int glyph = act.getResources().getIdentifier("ic_person_line", "drawable", act.getPackageName());
                            if (glyph != 0) {
                                photo.setImageResource(glyph);
                                photo.setColorFilter(0xFF4C6660);
                                photo.setPadding(dp(80), dp(80), dp(80), dp(80));
                            }
                        }
                    } catch (Throwable t) {
                    }
                }
            }, 1200L);
        } catch (Throwable t) {
        }
    }

    private TextView glyph(String s, float size) {
        TextView v = new TextView(act);
        v.setText(s);
        v.setTextSize(size);
        v.setTextColor(0xFFEDF5F4);
        return v;
    }

    private void attach() {
        ViewGroup content = (ViewGroup) act.findViewById(android.R.id.content);
        if (content == null) {
            content = (ViewGroup) act.getWindow().getDecorView();
        }
        content.addView(root, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));
    }

    /** شيت من تحت بحجم محتواه: مقبض، قفل، الكاميرا، المعرض. */
    private void showSheet() {
        if (sheet != null && sheet.getParent() != null) {
            return;
        }
        sheet = new FrameLayout(act);
        GradientDrawable bg = new GradientDrawable();
        bg.setColor(0xFF16241F);
        float r = dp(20);
        bg.setCornerRadii(new float[]{r, r, r, r, 0f, 0f, 0f, 0f});
        sheet.setBackground(bg);
        sheet.setClickable(true);
        FrameLayout.LayoutParams slp = new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT, Gravity.BOTTOM);
        root.addView(sheet, slp);

        LinearLayout col = new LinearLayout(act);
        col.setOrientation(LinearLayout.VERTICAL);
        col.setPadding(dp(16), dp(8), dp(16), dp(16));
        sheet.addView(col, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

        FrameLayout head = new FrameLayout(act);
        col.addView(head, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, dp(36)));
        View handle = new View(act);
        handle.setBackground(round(0x66C5D8D6, dp(2)));
        head.addView(handle, new FrameLayout.LayoutParams(dp(36), dp(4), Gravity.CENTER));
        TextView x = glyph("×", 24);
        x.setGravity(Gravity.CENTER);
        x.setOnClickListener(new View.OnClickListener() {
            public void onClick(View v) {
                hideSheet();
            }
        });
        head.addView(x, new FrameLayout.LayoutParams(dp(40), dp(36), Gravity.END | Gravity.CENTER_VERTICAL));

        col.addView(row("الكاميرا", true), rowLp());
        col.addView(row("المعرض", false), rowLp());
    }

    private LinearLayout.LayoutParams rowLp() {
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, dp(56));
        lp.topMargin = dp(4);
        return lp;
    }

    private View row(String label, final boolean camera) {
        LinearLayout r = new LinearLayout(act);
        r.setOrientation(LinearLayout.HORIZONTAL);
        r.setGravity(Gravity.CENTER_VERTICAL);
        r.setBackground(round(0xFF1E2E28, dp(14)));
        r.setPadding(dp(16), 0, dp(16), 0);
        r.setClickable(true);
        TextView t = new TextView(act);
        t.setText(label);
        t.setTextSize(16f);
        t.setTypeface(Faces.face(act, true));
        t.setTextColor(0xFFEDF5F4);
        r.addView(t, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        r.setOnClickListener(new View.OnClickListener() {
            public void onClick(View v) {
                if (camera) {
                    takePhoto();
                } else {
                    pickPhoto();
                }
            }
        });
        return r;
    }

    private void hideSheet() {
        if (sheet != null) {
            root.removeView(sheet);
            sheet = null;
        }
    }

    public void close() {
        finished = true;
        if (live == this) {
            live = null;
        }
        try {
            ((ViewGroup) root.getParent()).removeView(root);
        } catch (Throwable t) {
        }
    }

    /** كاميرا النظام من غير أي إذن: ACTION_IMAGE_CAPTURE وملف في الكاش */
    public static boolean capture(Activity a) {
        try {
            Intent i = new Intent(android.provider.MediaStore.ACTION_IMAGE_CAPTURE);
            if (a == null || i.resolveActivity(a.getPackageManager()) == null) {
                return false;
            }
            File f = new File(a.getCacheDir(), "avatar_" + System.currentTimeMillis() + ".jpg");
            Uri out = androidx.core.content.FileProvider.getUriForFile(a, AUTHORITY, f);
            i.putExtra(android.provider.MediaStore.EXTRA_OUTPUT, out);
            i.addFlags(Intent.FLAG_GRANT_WRITE_URI_PERMISSION | Intent.FLAG_GRANT_READ_URI_PERMISSION);
            pendingCapture = out;
            AvatarFlow.cameraStarted();
            a.startActivityForResult(i, REQ_AVATAR);
            return true;
        } catch (Throwable t) {
            pendingCapture = null;
            return false;
        }
    }

    /** كاميرا التلفون نفسها، ونفس رجوع الصورة لمسار البروفايل. */
    private void takePhoto() {
        try {
            Intent i = new Intent(android.provider.MediaStore.ACTION_IMAGE_CAPTURE);
            if (i.resolveActivity(act.getPackageManager()) == null) {
                return;
            }
            File f = new File(act.getCacheDir(), "avatar_" + System.currentTimeMillis() + ".jpg");
            Uri out = androidx.core.content.FileProvider.getUriForFile(act, AUTHORITY, f);
            i.putExtra(android.provider.MediaStore.EXTRA_OUTPUT, out);
            i.addFlags(Intent.FLAG_GRANT_WRITE_URI_PERMISSION | Intent.FLAG_GRANT_READ_URI_PERMISSION);
            pendingCapture = out;
            hideSheet();
            close();
            act.startActivityForResult(i, REQ_AVATAR);
        } catch (Throwable t) {
            pendingCapture = null;
        }
    }

    private void pickPhoto() {
        Intent i;
        if (Build.VERSION.SDK_INT >= 33) {
            i = new Intent(PICK_IMAGES);
            i.setType("image/*");
            if (act.getPackageManager().resolveActivity(i, 0) == null) {
                i = classic();
            }
        } else {
            i = classic();
        }
        hideSheet();
        close();
        try {
            act.startActivityForResult(i, REQ_AVATAR);
        } catch (Throwable t) {
        }
    }

    private Intent classic() {
        Intent i = new Intent(Intent.ACTION_GET_CONTENT);
        i.setType("image/*");
        i.addCategory(Intent.CATEGORY_OPENABLE);
        return i;
    }

    public View rootView() {
        return root;
    }

    public boolean isOpen() {
        return !finished;
    }


    /** زرار الرجوع بتاع النظام: يقفل الشاشة دي وبس، ويرجّع للي فتحها. */
    public static boolean back() {
        try {
            if (live != null && live.isOpen()) {
                live.close();
                return true;
            }
        } catch (Throwable t) {
        }
        return false;
    }

    public static Uri pendingCapture() {
        return pendingCapture;
    }
}
