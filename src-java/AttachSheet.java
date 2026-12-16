package com.alamchat.app;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.RectF;
import android.graphics.SurfaceTexture;
import android.graphics.drawable.GradientDrawable;
import android.text.SpannableStringBuilder;
import android.text.Spanned;
import android.text.style.ForegroundColorSpan;
import android.hardware.camera2.CameraCaptureSession;
import android.hardware.camera2.CameraCharacteristics;
import android.hardware.camera2.CameraDevice;
import android.hardware.camera2.CameraManager;
import android.hardware.camera2.CaptureRequest;
import android.media.Image;
import android.media.ImageReader;
import android.net.Uri;
import android.os.Build;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.Looper;
import android.view.Gravity;
import android.view.MotionEvent;
import android.view.Surface;
import android.view.TextureView;
import android.view.View;
import android.view.ViewGroup;
import android.view.animation.DecelerateInterpolator;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.TextView;

import java.io.File;
import java.io.FileOutputStream;
import java.lang.reflect.Method;
import java.nio.ByteBuffer;
import java.util.ArrayList;
import java.util.List;

/**
 * شيت المرفقات: كاميرا حية فوق، وتحتها شبكة صور المتجر (photo picker) من غير أي صلاحية للمعرض.
 * نفس الشيت بيتفتح من المحادثة (نتيجة برقم 1001) ومن صورة البروفايل (3001)،
 * واللي بيعمل بالصورة هو اللي بيستقبلها في onActivityResult زي ما هو، مافيش مسار تاني.
 */
public final class AttachSheet implements GridSink {

    /** أكواد الطلب اللي المضيفين مستنيينها: ChatActivity 0x3e9 و ProfileActivity 0xbb9 */
    public static final int REQ_CHAT = 1001;
    public static final int REQ_AVATAR = 3001;

    private static final int REQ_CAM = 0x7a11;
    private static final String AUTHORITY = "com.alamchat.app.fileprovider";
    private static final String PICK_IMAGES = "android.provider.action.PICK_IMAGES";
    private static final String EMBED_SERVICE = "com.android.photopicker.core.embedded.EmbeddedService.BIND";

    private static AttachSheet live;

    private final Activity act;
    private final int req;
    private final boolean avatar;

    private FrameLayout scrim;
    private LinearLayout panel;
    private FrameLayout camZone;
    private FrameLayout grid;
    private TextView title;
    private View shutter;
    private TextView camNote;

    private int collapsedH;
    private int expandedH;
    private boolean expanded;
    private boolean dragging;

    /** 1 = شبكة المعرض العادية، 2 = شبكة المتجر المدمجة */
    private int gridKind;
    private boolean embeddedReady;
    private boolean finished;

    private final Handler ui = new Handler(Looper.getMainLooper());

    private HandlerThread camThread;
    private Handler camHandler;
    private CameraDevice device;
    private CameraCaptureSession session;
    private ImageReader still;
    private Surface previewSurface;
    private String camId;
    private int sensorOrientation = 90;
    private boolean cameraUp;
    private int permTries;

    private AttachSheet(Activity a, int request, boolean avatarMode) {
        act = a;
        req = request;
        avatar = avatarMode;
        build();
    }

    // ------------------------------------------------------------------ entry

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

    // ------------------------------------------------------------------ build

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
        int screenH = act.getResources().getDisplayMetrics().heightPixels;
        collapsedH = Math.round(screenH * 0.62f);
        expandedH = screenH - dp(24);
        if (expandedH < collapsedH) {
            expandedH = collapsedH;
        }

        scrim = new FrameLayout(act);
        scrim.setBackgroundColor(0xB3000000);
        scrim.setLayoutDirection(View.LAYOUT_DIRECTION_RTL);
        scrim.setOnClickListener(new View.OnClickListener() {
            public void onClick(View v) {
                dismiss();
            }
        });

        panel = new LinearLayout(act);
        panel.setOrientation(LinearLayout.VERTICAL);
        GradientDrawable bg = new GradientDrawable();
        bg.setColor(0xFF16262B);
        float r = dp(22);
        bg.setCornerRadii(new float[]{r, r, r, r, 0f, 0f, 0f, 0f});
        panel.setBackground(bg);
        panel.setClickable(true);
        panel.setLayoutParams(new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, collapsedH, Gravity.BOTTOM));
        scrim.addView(panel);

        panel.addView(makeHead());

        camZone = new FrameLayout(act);
        GradientDrawable camBg = round(0xFF0D1916, dp(18));
        camZone.setBackground(camBg);
        LinearLayout.LayoutParams clp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, dp(196));
        clp.setMargins(dp(14), dp(2), dp(14), 0);
        panel.addView(camZone, clp);

        title = new TextView(act);
        title.setTextSize(14f);
        title.setTypeface(Faces.face(act, true));
        title.setTextColor(0xFFEDF5F4);
        title.setGravity(Gravity.START | Gravity.CENTER_VERTICAL);
        title.setSingleLine(true);
        title.setText(titleFor());
        LinearLayout.LayoutParams tlp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, dp(46));
        tlp.setMargins(dp(20), dp(4), dp(20), 0);
        panel.addView(title, tlp);

        grid = new FrameLayout(act);
        LinearLayout.LayoutParams glp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f);
        glp.setMargins(dp(14), 0, dp(14), dp(14));
        panel.addView(grid, glp);
    }

    private View makeHead() {
        FrameLayout head = new FrameLayout(act);
        LinearLayout.LayoutParams hlp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, dp(34));
        head.setLayoutParams(hlp);

        View handle = new View(act);
        handle.setBackground(round(0x66C5D8D6, dp(3)));
        FrameLayout.LayoutParams glp = new FrameLayout.LayoutParams(dp(38), dp(5), Gravity.TOP | Gravity.CENTER_HORIZONTAL);
        glp.topMargin = dp(10);
        head.addView(handle, glp);

        TextView close = new TextView(act);
        close.setText("×");
        close.setTextSize(20f);
        close.setTextColor(0xFFA1B4B6);
        close.setGravity(Gravity.CENTER);
        FrameLayout.LayoutParams xlp = new FrameLayout.LayoutParams(dp(34), dp(30), Gravity.TOP | Gravity.START);
        xlp.leftMargin = dp(10);
        xlp.topMargin = dp(2);
        close.setOnClickListener(new View.OnClickListener() {
            public void onClick(View v) {
                dismiss();
            }
        });
        head.addView(close, xlp);

        dragOn(head);
        return head;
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
        String full = name.length() == 0 ? "إلى المحادثة" : label + name;
        if (name.length() == 0) {
            return full;
        }
        SpannableStringBuilder b = new SpannableStringBuilder(full);
        b.setSpan(new ForegroundColorSpan(0xFFA1B4B6), 0, label.length(),
                Spanned.SPAN_EXCLUSIVE_EXCLUSIVE);
        return b;
    }

    // ------------------------------------------------------------------ attach

    private void attach() {
        ViewGroup content = (ViewGroup) act.findViewById(android.R.id.content);
        if (content == null) {
            content = (ViewGroup) act.getWindow().getDecorView();
        }
        content.addView(scrim, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));
        live = this;
        buildCameraZone();
        buildGrid();
        panel.post(new Runnable() {
            public void run() {
                if (finished) {
                    return;
                }
                startCameraFlow();
            }
        });
    }

    // ------------------------------------------------------------------ drag

    private void dragOn(View v) {
        v.setOnTouchListener(new View.OnTouchListener() {
            float startY;
            int startH;
            boolean moved;

            public boolean onTouch(View view, MotionEvent e) {
                switch (e.getActionMasked()) {
                    case MotionEvent.ACTION_DOWN:
                        startY = e.getRawY();
                        startH = panel.getLayoutParams().height;
                        moved = false;
                        dragging = true;
                        return true;
                    case MotionEvent.ACTION_MOVE: {
                        int h = (int) (startH - (e.getRawY() - startY));
                        if (Math.abs(e.getRawY() - startY) > dp(4)) {
                            moved = true;
                        }
                        setPanelHeight(h < collapsedH ? collapsedH : (h > expandedH ? expandedH : h));
                        return true;
                    }
                    case MotionEvent.ACTION_UP:
                    case MotionEvent.ACTION_CANCEL:
                        dragging = false;
                        if (!moved) {
                            toggle();
                            return true;
                        }
                        snap();
                        return true;
                    default:
                        return false;
                }
            }
        });
    }

    private void setPanelHeight(int h) {
        ViewGroup.LayoutParams lp = panel.getLayoutParams();
        if (lp.height != h) {
            lp.height = h;
            panel.setLayoutParams(lp);
        }
    }

    private void snap() {
        int mid = (collapsedH + expandedH) / 2;
        if (panel.getLayoutParams().height >= mid) {
            expand();
        } else {
            collapse();
        }
    }

    public void expand() {
        animateTo(expandedH);
        expanded = true;
    }

    public void collapse() {
        animateTo(collapsedH);
        expanded = false;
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
        final int to = target;
        final long t0 = System.currentTimeMillis();
        final int dur = 180;
        ui.post(new Runnable() {
            public void run() {
                if (finished) {
                    return;
                }
                float p = Math.min(1f, (System.currentTimeMillis() - t0) / (float) dur);
                float e = new DecelerateInterpolator().getInterpolation(p);
                setPanelHeight(from + Math.round((to - from) * e));
                if (p < 1f) {
                    ui.post(this);
                }
            }
        });
    }

    // ------------------------------------------------------------------ camera

    private void buildCameraZone() {
        TextureView tex = new TextureView(act);
        camZone.addView(tex, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));

        camNote = new TextView(act);
        camNote.setTextSize(12f);
        camNote.setTypeface(Faces.face(act, false));
        camNote.setTextColor(0xFFA1B4B6);
        camNote.setGravity(Gravity.CENTER);
        camNote.setVisibility(View.GONE);
        FrameLayout.LayoutParams nlp = new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT, Gravity.CENTER);
        nlp.leftMargin = dp(18);
        nlp.rightMargin = dp(18);
        camZone.addView(camNote, nlp);

        View fade = new View(act);
        fade.setBackground(new GradientDrawable(GradientDrawable.Orientation.BOTTOM_TOP,
                new int[]{0x99000000, 0x00000000}));
        camZone.addView(fade, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, dp(112), Gravity.BOTTOM));

        shutter = new View(act);
        GradientDrawable ring = new GradientDrawable();
        ring.setShape(GradientDrawable.OVAL);
        ring.setColor(0x33FFFFFF);
        ring.setStroke(dp(3), 0xFFFFFFFF);
        shutter.setBackground(ring);
        FrameLayout.LayoutParams slp = new FrameLayout.LayoutParams(dp(62), dp(62), Gravity.BOTTOM | Gravity.CENTER_HORIZONTAL);
        slp.bottomMargin = dp(10);
        shutter.setOnClickListener(new View.OnClickListener() {
            public void onClick(View v) {
                shoot();
            }
        });
        camZone.addView(shutter, slp);

        tex.setSurfaceTextureListener(new TextureView.SurfaceTextureListener() {
            public void onSurfaceTextureAvailable(SurfaceTexture st, int w, int h) {
                previewSurface = new Surface(st);
                if (device != null) {
                    openSession();
                }
            }

            public void onSurfaceTextureSizeChanged(SurfaceTexture st, int w, int h) {
            }

            public boolean onSurfaceTextureDestroyed(SurfaceTexture st) {
                return true;
            }

            public void onSurfaceTextureUpdated(SurfaceTexture st) {
            }
        });
    }

    private boolean hasCamera() {
        try {
            if (Build.VERSION.SDK_INT >= 23
                    && act.checkSelfPermission(android.Manifest.permission.CAMERA) != PackageManager.PERMISSION_GRANTED) {
                return false;
            }
            return true;
        } catch (Throwable t) {
            return false;
        }
    }

    private void startCameraFlow() {
        try {
            if (hasCamera()) {
                startCamera();
                return;
            }
            askCamera();
        } catch (Throwable t) {
            camFail("مش قادر أفتح الكاميرا");
        }
    }

    private void askCamera() {
        camNote.setText("اسمح بالكاميرا");
        camNote.setVisibility(View.VISIBLE);
        camNote.setClickable(true);
        camNote.setOnClickListener(new View.OnClickListener() {
            public void onClick(View v) {
                requestCamera();
            }
        });
        requestCamera();
    }

    private void requestCamera() {
        try {
            if (Build.VERSION.SDK_INT < 23) {
                startCamera();
                return;
            }
            act.requestPermissions(new String[]{android.Manifest.permission.CAMERA}, REQ_CAM);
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
                    startCamera();
                    return;
                }
                permTries++;
                if (permTries < 40) {
                    waitPermission();
                }
            }
        }, 400);
    }

    private void startCamera() {
        try {
            CameraManager cm = (CameraManager) act.getSystemService(Context.CAMERA_SERVICE);
            if (cm == null) {
                camFail("مفيش كاميرا على الجهاز");
                return;
            }
            String[] ids = cm.getCameraIdList();
            if (ids == null || ids.length == 0) {
                camFail("مفيش كاميرا على الجهاز");
                return;
            }
            int want = avatar ? CameraCharacteristics.LENS_FACING_FRONT : CameraCharacteristics.LENS_FACING_BACK;
            String chosen = null;
            for (int i = 0; i < ids.length; i++) {
                try {
                    CameraCharacteristics ch = cm.getCameraCharacteristics(ids[i]);
                    Integer f = ch.get(CameraCharacteristics.LENS_FACING);
                    if (f != null && f.intValue() == want) {
                        chosen = ids[i];
                        break;
                    }
                } catch (Throwable t) {
                }
            }
            if (chosen == null) {
                chosen = ids[0];
            }
            camId = chosen;
            try {
                CameraCharacteristics ch = cm.getCameraCharacteristics(chosen);
                Integer so = ch.get(CameraCharacteristics.SENSOR_ORIENTATION);
                if (so != null) {
                    sensorOrientation = so.intValue();
                }
            } catch (Throwable t) {
            }
            if (camThread == null) {
                camThread = new HandlerThread("clover-attach-cam");
                camThread.start();
                camHandler = new Handler(camThread.getLooper());
            }
            cm.openCamera(chosen, new CameraDevice.StateCallback() {
                public void onOpened(CameraDevice d) {
                    device = d;
                    cameraUp = true;
                    if (previewSurface != null) {
                        openSession();
                    }
                }

                public void onDisconnected(CameraDevice d) {
                    try {
                        d.close();
                    } catch (Throwable t) {
                    }
                    device = null;
                    cameraUp = false;
                }

                public void onError(CameraDevice d, int code) {
                    try {
                        d.close();
                    } catch (Throwable t) {
                    }
                    device = null;
                    cameraUp = false;
                    camFail("مش قادر أفتح الكاميرا");
                }
            }, camHandler);
        } catch (Throwable t) {
            camFail("مش قادر أفتح الكاميرا");
        }
    }

    private void openSession() {
        try {
            CameraManager cm = (CameraManager) act.getSystemService(Context.CAMERA_SERVICE);
            CameraCharacteristics ch = cm.getCameraCharacteristics(camId);
            android.util.Size[] sizes = ch.get(CameraCharacteristics.SCALER_STREAM_CONFIGURATION_MAP)
                    .getOutputSizes(android.graphics.ImageFormat.JPEG);
            android.util.Size pick = sizes[0];
            long best = 0;
            for (int i = 0; i < sizes.length; i++) {
                android.util.Size s = sizes[i];
                long px = (long) s.getWidth() * s.getHeight();
                if (s.getWidth() <= 1600 && px > best) {
                    best = px;
                    pick = s;
                }
            }
            if (still != null) {
                try {
                    still.close();
                } catch (Throwable t) {
                }
            }
            still = ImageReader.newInstance(pick.getWidth(), pick.getHeight(),
                    android.graphics.ImageFormat.JPEG, 2);
            still.setOnImageAvailableListener(new ImageReader.OnImageAvailableListener() {
                public void onImageAvailable(ImageReader r) {
                    grab(r);
                }
            }, camHandler);

            List<Surface> outs = new ArrayList<Surface>();
            outs.add(previewSurface);
            outs.add(still.getSurface());
            device.createCaptureSession(outs, new CameraCaptureSession.StateCallback() {
                public void onConfigured(CameraCaptureSession s) {
                    session = s;
                    try {
                        CaptureRequest.Builder b = device.createCaptureRequest(CameraDevice.TEMPLATE_PREVIEW);
                        b.addTarget(previewSurface);
                        b.set(CaptureRequest.CONTROL_MODE, CaptureRequest.CONTROL_MODE_AUTO);
                        s.setRepeatingRequest(b.build(), null, camHandler);
                    } catch (Throwable t) {
                        camFail("مش قادر أفتح الكاميرا");
                    }
                }

                public void onConfigureFailed(CameraCaptureSession s) {
                    camFail("مش قادر أفتح الكاميرا");
                }
            }, camHandler);
        } catch (Throwable t) {
            camFail("مش قادر أفتح الكاميرا");
        }
    }

    private int orientation() {
        int deg = 0;
        try {
            int rot = act.getWindowManager().getDefaultDisplay().getRotation();
            if (rot == Surface.ROTATION_90) {
                deg = 90;
            } else if (rot == Surface.ROTATION_180) {
                deg = 180;
            } else if (rot == Surface.ROTATION_270) {
                deg = 270;
            }
        } catch (Throwable t) {
            deg = 0;
        }
        if (avatar) {
            return (sensorOrientation + deg) % 360;
        }
        return (sensorOrientation - deg + 360) % 360;
    }

    private void shoot() {
        try {
            if (device == null || session == null || still == null) {
                camFail("مش قادر أفتح الكاميرا");
                return;
            }
            CaptureRequest.Builder b = device.createCaptureRequest(CameraDevice.TEMPLATE_STILL_CAPTURE);
            b.addTarget(still.getSurface());
            b.set(CaptureRequest.JPEG_ORIENTATION, Integer.valueOf(orientation()));
            b.set(CaptureRequest.CONTROL_MODE, CaptureRequest.CONTROL_MODE_AUTO);
            session.capture(b.build(), null, camHandler);
            shutter.animate().scaleX(0.86f).scaleY(0.86f).setDuration(90).withEndAction(new Runnable() {
                public void run() {
                    shutter.animate().scaleX(1f).scaleY(1f).setDuration(90).start();
                }
            }).start();
        } catch (Throwable t) {
            camFail("مش قادر أفتح الكاميرا");
        }
    }

    private void grab(ImageReader r) {
        Image img = null;
        try {
            img = r.acquireLatestImage();
            if (img == null) {
                return;
            }
            ByteBuffer buf = img.getPlanes()[0].getBuffer();
            byte[] data = new byte[buf.remaining()];
            buf.get(data);
            File f = new File(act.getCacheDir(), "attach_" + System.currentTimeMillis() + ".jpg");
            FileOutputStream out = new FileOutputStream(f);
            try {
                out.write(data);
                out.flush();
            } finally {
                out.close();
            }
            Uri u = androidx.core.content.FileProvider.getUriForFile(act, AUTHORITY, f);
            deliver(u);
        } catch (Throwable t) {
            camFail("مش قادر أحفظ الصورة");
        } finally {
            if (img != null) {
                try {
                    img.close();
                } catch (Throwable t) {
                }
            }
        }
    }

    private void camFail(String why) {
        cameraUp = false;
        if (finished || camNote == null) {
            return;
        }
        camNote.setText(why == null || why.length() == 0 ? "الكاميرا مش متاحة" : why);
        camNote.setVisibility(View.VISIBLE);
        if (shutter != null) {
            shutter.setVisibility(View.GONE);
        }
    }

    // ------------------------------------------------------------------ grid

    private void buildGrid() {
        if (embeddedAvailable()) {
            try {
                Class<?> k = Class.forName("com.alamchat.app.EmbeddedGrid");
                Method m = k.getMethod("make", Context.class, GridSink.class);
                View v = (View) m.invoke(null, act, this);
                grid.removeAllViews();
                grid.addView(v, new FrameLayout.LayoutParams(
                        ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));
                gridKind = 2;
                ui.postDelayed(new Runnable() {
                    public void run() {
                        if (!finished && gridKind == 2 && !embeddedReady) {
                            fallbackGrid();
                        }
                    }
                }, 2500);
                return;
            } catch (Throwable t) {
                // ما ينفعش نكسر الشيت عشان شبكة المتجر
            }
        }
        fallbackGrid();
    }

    private boolean embeddedAvailable() {
        try {
            if (Build.VERSION.SDK_INT < 34) {
                return false;
            }
            int ext = 0;
            try {
                Class<?> se = Class.forName("android.os.ext.SdkExtensions");
                Method g = se.getMethod("getExtensionVersion", Integer.TYPE);
                Object v = g.invoke(null, Integer.valueOf(34));
                if (v instanceof Integer) {
                    ext = ((Integer) v).intValue();
                }
            } catch (Throwable t) {
                ext = 0;
            }
            if (ext < 15) {
                return false;
            }
            Intent i = new Intent(EMBED_SERVICE);
            return act.getPackageManager().queryIntentServices(i, 0).size() > 0;
        } catch (Throwable t) {
            return false;
        }
    }

    private void fallbackGrid() {
        grid.removeAllViews();
        gridKind = 1;
        embeddedReady = false;

        LinearLayout tile = new LinearLayout(act);
        tile.setOrientation(LinearLayout.HORIZONTAL);
        tile.setGravity(Gravity.CENTER_VERTICAL);
        tile.setBackground(round(0xFF20363C, dp(16)));
        tile.setClickable(true);
        tile.setPadding(dp(14), dp(12), dp(14), dp(12));
        tile.setOnClickListener(new View.OnClickListener() {
            public void onClick(View v) {
                openGallery();
            }
        });

        View glyph = new GridGlyph(act);
        LinearLayout.LayoutParams glp = new LinearLayout.LayoutParams(dp(34), dp(34));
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
        sub.setText("كل الصور والفيديو · من غير صلاحية للمعرض");
        sub.setTextSize(11f);
        sub.setTypeface(Faces.face(act, false));
        sub.setTextColor(0xFFA1B4B6);
        col.addView(name);
        col.addView(sub);
        tile.addView(col, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));

        FrameLayout.LayoutParams tlp = new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT, Gravity.TOP);
        grid.addView(tile, tlp);
    }

    public void openGallery() {
        Intent i = classicPicker(act);
        dismiss();
        try {
            act.startActivityForResult(i, req);
        } catch (Throwable t) {
            deliverNothing();
        }
    }

    /** نفس المسار اللي كان موجود قبل الشيت: النظام بيدي Uri والمضيف بيعمل الباقي. */
    public static Intent classicPicker(Activity a) {
        try {
            if (Build.VERSION.SDK_INT >= 33) {
                Intent i = new Intent(PICK_IMAGES);
                i.setType("image/*");
                if (a.getPackageManager().resolveActivity(i, 0) != null) {
                    return i;
                }
            }
        } catch (Throwable t) {
        }
        Intent i = new Intent(Intent.ACTION_GET_CONTENT);
        i.setType("image/*");
        i.addCategory(Intent.CATEGORY_OPENABLE);
        return i;
    }

    // ------------------------------------------------------------------ sink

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
            fallbackGrid();
        }
    }

    // ------------------------------------------------------------------ deliver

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
            // المضيف هو اللي بيعالج، لو رفض مافيش حاجة نعملها هنا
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

    // ------------------------------------------------------------------ close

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
            if (session != null) {
                session.close();
            }
        } catch (Throwable t) {
        }
        session = null;
        try {
            if (device != null) {
                device.close();
            }
        } catch (Throwable t) {
        }
        device = null;
        try {
            if (still != null) {
                still.close();
            }
        } catch (Throwable t) {
        }
        still = null;
        try {
            if (previewSurface != null) {
                previewSurface.release();
            }
        } catch (Throwable t) {
        }
        previewSurface = null;
        try {
            if (camThread != null) {
                camThread.quitSafely();
            }
        } catch (Throwable t) {
        }
        camThread = null;
        camHandler = null;
        try {
            ViewGroup parent = (ViewGroup) scrim.getParent();
            if (parent != null) {
                parent.removeView(scrim);
            }
        } catch (Throwable t) {
        }
    }

    // ------------------------------------------------------------------ test hooks

    public View rootView() {
        return scrim;
    }

    public TextView titleView() {
        return title;
    }

    public View cameraZoneView() {
        return camZone;
    }

    public View shutterView() {
        return shutter;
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
        return collapsedH;
    }

    public int expandedHeight() {
        return expandedH;
    }

    public void expandNow() {
        setPanelHeight(expandedH);
        expanded = true;
    }

    public void collapseNow() {
        setPanelHeight(collapsedH);
        expanded = false;
    }

    /** أيقونة شبكة ٣×٣ بسيطة زي أيقونة المعرض في التطبيقات. */
    public static final class GridGlyph extends View {
        private final Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);

        public GridGlyph(Context c) {
            super(c);
            p.setColor(0xFF55E99D);
        }

        protected void onDraw(Canvas canvas) {
            float w = getWidth();
            float h = getHeight();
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
