package com.alamchat.app;

import android.app.Activity;
import android.graphics.drawable.GradientDrawable;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;

/**
 * شكل شاشة الملف الشخصي زي واتساب: شريط فيه رجوع والعنوان وعلامة صح للحفظ،
 * أفاتار دائري بكاميرا صغيرة على حافته، وصفوف بخطوط رفيعة بدل الصناديق الغامقة.
 * بيغيّر الشكل بس: كل حقل وكل زرار هو نفسه اللي كان (نفس الـid ونفس اللي بيحصل عند الضغط).
 */
public final class ProfileFace {

    private ProfileFace() {
    }

    private static int dp(View v, float d) {
        return Math.round(d * v.getResources().getDisplayMetrics().density);
    }

    private static int id(Activity a, String name) {
        return a.getResources().getIdentifier(name, "id", a.getPackageName());
    }

    private static View find(Activity a, String name) {
        int i = id(a, name);
        return i == 0 ? null : a.findViewById(i);
    }

    private static ImageView icon(Activity a, int res, int color, float sizeDp, final Runnable tap) {
        ImageView v = new ImageView(a);
        v.setImageResource(res);
        v.setColorFilter(color);
        v.setScaleType(ImageView.ScaleType.FIT_CENTER);
        int pad = Math.round(sizeDp * 0.25f * a.getResources().getDisplayMetrics().density);
        v.setPadding(pad, pad, pad, pad);
        if (tap != null) {
            v.setOnClickListener(new View.OnClickListener() {
                public void onClick(View x) {
                    tap.run();
                }
            });
        }
        return v;
    }

    public static void apply(final Activity a) {
        try {
            final View pAv = find(a, "pAv");
            final View changePhoto = find(a, "changePhoto");
            final View name = find(a, "pName");
            final View bio = find(a, "pBio");
            final View user = find(a, "pUserIn");
            final View save = find(a, "btnSave");
            final View close = find(a, "btnClose");
            if (pAv == null) {
                return;
            }
            ViewGroup root = (ViewGroup) a.findViewById(android.R.id.content);
            root.setBackgroundColor(0xFF0D1916);

            /* 1. الشريط العلوي */
            ViewGroup top = (ViewGroup) pAv.getRootView();
            FrameLayout bar = new FrameLayout(a);
            bar.setBackgroundColor(0xFF0D1916);
            bar.setLayoutDirection(View.LAYOUT_DIRECTION_RTL);
            FrameLayout.LayoutParams blp = new FrameLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, dp(pAv, 56), Gravity.TOP);
            root.addView(bar, blp);

            ImageView back = icon(a, a.getResources().getIdentifier("ic_back", "drawable", a.getPackageName()),
                    0xFFEDF5F4, 24f, new Runnable() {
                        public void run() {
                            if (close != null) {
                                close.performClick();
                            } else {
                                a.finish();
                            }
                        }
                    });
            FrameLayout.LayoutParams bk = new FrameLayout.LayoutParams(dp(pAv, 48), dp(pAv, 48),
                    Gravity.START | Gravity.CENTER_VERTICAL);
            bk.leftMargin = dp(pAv, 4);
            bar.addView(back, bk);

            TextView title = new TextView(a);
            title.setText("الملف الشخصي");
            title.setTextSize(17f);
            title.setTypeface(Faces.face(a, true));
            title.setTextColor(0xFFEDF5F4);
            title.setGravity(Gravity.CENTER);
            bar.addView(title, new FrameLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, dp(pAv, 56), Gravity.CENTER));

            ImageView check = icon(a, a.getResources().getIdentifier("ic_check", "drawable", a.getPackageName()),
                    0xFF55E99D, 24f, new Runnable() {
                        public void run() {
                            if (save != null) {
                                save.performClick();
                            }
                        }
                    });
            FrameLayout.LayoutParams ck = new FrameLayout.LayoutParams(dp(pAv, 48), dp(pAv, 48),
                    Gravity.END | Gravity.CENTER_VERTICAL);
            ck.rightMargin = dp(pAv, 4);
            bar.addView(check, ck);

            /* 2. الأفاتار الدائري + كاميرا صغيرة على حافته */
            ViewGroup avatarBox = (ViewGroup) pAv.getParent();
            ViewGroup.LayoutParams ablp = avatarBox.getLayoutParams();
            ablp.width = dp(pAv, 120);
            ablp.height = dp(pAv, 120);
            avatarBox.setLayoutParams(ablp);
            ViewGroup.LayoutParams avlp = pAv.getLayoutParams();
            avlp.width = ViewGroup.LayoutParams.MATCH_PARENT;
            avlp.height = ViewGroup.LayoutParams.MATCH_PARENT;
            pAv.setLayoutParams(avlp);
            pAv.setBackground(circle(0xFF16241F, dp(pAv, 60)));
            try {
                pAv.setClipToOutline(true);
            } catch (Throwable t) {
            }

            if (changePhoto != null) {
                ImageView cam = icon(a, a.getResources().getIdentifier("ic_camera", "drawable", a.getPackageName()),
                        0xFF0D1916, 18f, null);
                cam.setBackground(circle(0xFF55E99D, dp(pAv, 17)));
                int s = dp(pAv, 34);
                FrameLayout.LayoutParams clp = new FrameLayout.LayoutParams(s, s, Gravity.BOTTOM | Gravity.END);
                clp.bottomMargin = -dp(pAv, 2);
                clp.rightMargin = -dp(pAv, 2);
                avatarBox.addView(cam, clp);
                cam.setOnClickListener(new View.OnClickListener() {
                    public void onClick(View x) {
                        changePhoto.performClick();
                    }
                });
            }

            /* 3. صفوف بخطوط رفيعة بدل الصناديق */
            restyle(a, name, "الاسم", true);
            restyle(a, bio, "نبذة عنك", true);
            restyle(a, user, "اسم المستخدم", true);

            /* 4. زرار الحفظ الكبير بيتشال — الحفظ بقى علامة الصح فوق */
            if (save != null) {
                save.setVisibility(View.GONE);
            }
            if (close != null) {
                close.setVisibility(View.GONE);
            }
        } catch (Throwable t) {
        }
    }

    private static GradientDrawable circle(int color, float r) {
        GradientDrawable g = new GradientDrawable();
        g.setShape(GradientDrawable.OVAL);
        g.setColor(color);
        g.setCornerRadius(r);
        return g;
    }

    private static void restyle(Activity a, View field, String label, boolean pencil) {
        try {
            if (field == null) {
                return;
            }
            ViewGroup parent = (ViewGroup) field.getParent();
            if (parent == null || parent.getParent() == null) {
                return;
            }
            /* الحقل نفسه: من غير خلفية ولا خط تحته */
            field.setBackground(null);
            if (field instanceof EditText) {
                EditText e = (EditText) field;
                e.setTextColor(0xFFEDF5F4);
                e.setHintTextColor(0xFF7E8F8C);
                e.setTextSize(16f);
                e.setTypeface(Faces.face(a, false));
                e.setPadding(0, dp(field, 2), 0, dp(field, 6));
            }
            ViewGroup outer = (ViewGroup) parent.getParent();

            LinearLayout row = new LinearLayout(a);
            row.setOrientation(LinearLayout.VERTICAL);
            row.setLayoutDirection(View.LAYOUT_DIRECTION_RTL);
            row.setPadding(0, dp(field, 10), 0, dp(field, 4));

            LinearLayout line = new LinearLayout(a);
            line.setOrientation(LinearLayout.HORIZONTAL);
            line.setGravity(Gravity.CENTER_VERTICAL);

            LinearLayout col = new LinearLayout(a);
            col.setOrientation(LinearLayout.VERTICAL);
            TextView lab = new TextView(a);
            lab.setText(label);
            lab.setTextSize(12f);
            lab.setTextColor(0xFF7E8F8C);
            lab.setTypeface(Faces.face(a, false));
            col.addView(lab);
            line.addView(col, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));

            if (pencil) {
                final View target = field;
                ImageView pen = new ImageView(a);
                pen.setImageResource(a.getResources().getIdentifier("ic_edit", "drawable", a.getPackageName()));
                pen.setColorFilter(0xFF9FB2AE);
                pen.setPadding(dp(field, 8), dp(field, 8), dp(field, 8), dp(field, 8));
                FrameLayout wrap = new FrameLayout(a);
                FrameLayout.LayoutParams plp = new FrameLayout.LayoutParams(dp(field, 40), dp(field, 40));
                wrap.addView(pen, plp);
                wrap.setOnClickListener(new View.OnClickListener() {
                    public void onClick(View v) {
                        target.requestFocus();
                        if (target instanceof EditText) {
                            ((EditText) target).setSelection(((EditText) target).getText().length());
                        }
                    }
                });
                line.addView(wrap, new LinearLayout.LayoutParams(dp(field, 48), dp(field, 48)));
            }
            row.addView(line, new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

            /* الحقل نفسه جوّه الصف */
            parent.removeView(field);
            row.addView(field, new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

            View divider = new View(a);
            divider.setBackgroundColor(0x1FFFFFFF);
            row.addView(divider, new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, dp(field, 1)));

            /* مكان الحقل القديم: نحط الصف الجديد مكانه */
            int idx = outer.indexOfChild(parent);
            ViewGroup.LayoutParams olp = parent.getLayoutParams();
            outer.removeView(parent);
            LinearLayout.LayoutParams nlp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            if (olp instanceof LinearLayout.LayoutParams) {
                nlp.topMargin = ((LinearLayout.LayoutParams) olp).topMargin;
            }
            outer.addView(row, Math.max(0, idx), nlp);
        } catch (Throwable t) {
        }
    }
}
