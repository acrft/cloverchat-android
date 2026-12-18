package com.alamchat.app;

import android.app.Activity;
import android.graphics.drawable.GradientDrawable;
import android.text.TextUtils;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;

/**
 * شاشة الملف الشخصي بشكل واتساب، مبنية كشاشة كاملة لوحدها فوق الشاشة القديمة:
 * شريط فيه رجوع والعنوان وعلامة صح، أفاتار دائري بكاميرا صغيرة، وصفوف بخطوط رفيعة
 * جوه ScrollView فمفيش حاجة بتتقص. الحقول نفسها (نفس الـEditText) هي اللي بتتحفظ.
 */
public final class ProfileFace {

    private ProfileFace() {
    }

    private static int dp(View v, float d) {
        return Math.round(d * v.getResources().getDisplayMetrics().density);
    }

    private static View find(Activity a, String name) {
        int i = a.getResources().getIdentifier(name, "id", a.getPackageName());
        return i == 0 ? null : a.findViewById(i);
    }

    private static int drawable(Activity a, String name) {
        return a.getResources().getIdentifier(name, "drawable", a.getPackageName());
    }

    private static GradientDrawable oval(int color) {
        GradientDrawable g = new GradientDrawable();
        g.setShape(GradientDrawable.OVAL);
        g.setColor(color);
        return g;
    }

    private static ImageView icon(Activity a, String res, int color, int targetDp) {
        ImageView v = new ImageView(a);
        int r = drawable(a, res);
        if (r != 0) {
            v.setImageResource(r);
        }
        v.setColorFilter(color);
        v.setScaleType(ImageView.ScaleType.FIT_CENTER);
        int pad = dp(v, (targetDp - 24) / 2f);
        v.setPadding(pad, pad, pad, pad);
        return v;
    }

    public static void apply(final Activity a) {
        try {
            final View changePhoto = find(a, "changePhoto");
            final View save = find(a, "btnSave");
            final View close = find(a, "btnClose");
            View name = find(a, "pName");
            View bio = find(a, "pBio");
            View user = find(a, "pUserIn");
            if (name == null) {
                return;
            }
            ViewGroup content = (ViewGroup) a.findViewById(android.R.id.content);

            FrameLayout screen = new FrameLayout(a);
            screen.setBackgroundColor(0xFF0D1916);
            screen.setLayoutDirection(View.LAYOUT_DIRECTION_RTL);
            screen.setClickable(true);
            content.addView(screen, new FrameLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));

            /* الشريط العلوي */
            FrameLayout bar = new FrameLayout(a);
            bar.setLayoutDirection(View.LAYOUT_DIRECTION_RTL);
            screen.addView(bar, new FrameLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, dp(screen, 56), Gravity.TOP));

            ImageView back = icon(a, "ic_back", 0xFFEDF5F4, 48);
            FrameLayout.LayoutParams bk = new FrameLayout.LayoutParams(dp(screen, 48), dp(screen, 48),
                    Gravity.START | Gravity.CENTER_VERTICAL);
            bk.leftMargin = dp(screen, 4);
            bar.addView(back, bk);
            back.setOnClickListener(new View.OnClickListener() {
                public void onClick(View v) {
                    if (close != null) {
                        close.performClick();
                    } else {
                        a.finish();
                    }
                }
            });

            TextView title = new TextView(a);
            title.setText("الملف الشخصي");
            title.setTextSize(17f);
            title.setTypeface(Faces.face(a, true));
            title.setTextColor(0xFFEDF5F4);
            title.setGravity(Gravity.CENTER);
            bar.addView(title, new FrameLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, dp(screen, 56), Gravity.CENTER));

            ImageView check = icon(a, "ic_check", 0xFF55E99D, 48);
            FrameLayout.LayoutParams ck = new FrameLayout.LayoutParams(dp(screen, 48), dp(screen, 48),
                    Gravity.END | Gravity.CENTER_VERTICAL);
            ck.rightMargin = dp(screen, 4);
            bar.addView(check, ck);
            check.setOnClickListener(new View.OnClickListener() {
                public void onClick(View v) {
                    if (save != null) {
                        save.performClick();
                    }
                }
            });

            /* المحتوى جوه ScrollView عشان مفيش حاجة تتقص */
            ScrollView scroll = new ScrollView(a);
            scroll.setFillViewport(true);
            FrameLayout.LayoutParams slp = new FrameLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT);
            slp.topMargin = dp(screen, 56);
            screen.addView(scroll, slp);

            LinearLayout col = new LinearLayout(a);
            col.setOrientation(LinearLayout.VERTICAL);
            col.setLayoutDirection(View.LAYOUT_DIRECTION_RTL);
            col.setPadding(dp(screen, 20), dp(screen, 12), dp(screen, 20), dp(screen, 24));
            scroll.addView(col, new ScrollView.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

            /* الأفاتار: 120dp في النص، بكاميرا صغيرة على حافته */
            FrameLayout avatarBox = new FrameLayout(a);
            avatarBox.setLayoutDirection(View.LAYOUT_DIRECTION_LTR);
            LinearLayout.LayoutParams ablp = new LinearLayout.LayoutParams(dp(screen, 120), dp(screen, 120));
            ablp.gravity = Gravity.CENTER_HORIZONTAL;
            ablp.bottomMargin = dp(screen, 12);
            col.addView(avatarBox, ablp);

            final ImageView photo = new ImageView(a);
            photo.setScaleType(ImageView.ScaleType.CENTER_CROP);
            photo.setBackground(oval(0xFF16241F));
            try {
                photo.setClipToOutline(true);
            } catch (Throwable t) {
            }
            avatarBox.addView(photo, new FrameLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));

            ImageView init = new ImageView(a);
            int ri = drawable(a, "ic_person_line");
            if (ri != 0) {
                init.setImageResource(ri);
            }
            init.setColorFilter(0xFF0D1916);
            init.setScaleType(ImageView.ScaleType.FIT_CENTER);
            init.setPadding(dp(photo, 34), dp(photo, 34), dp(photo, 34), dp(photo, 34));
            init.setBackground(oval(0xFF55E99D));
            init.setVisibility(View.GONE);
            avatarBox.addView(init, new FrameLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));
            String fallbackName = "";
            try {
                if (name instanceof EditText) {
                    fallbackName = ((EditText) name).getText().toString();
                }
            } catch (Throwable t) {
            }
            loadPhoto(a, photo, init, fallbackName);
            /* الضغط على الصورة نفسها بيفتح المعرض */
            photo.setOnClickListener(new View.OnClickListener() {
                public void onClick(View v) {
                    try {
                        BadgeMenu.openGallery(a);
                    } catch (Throwable t) {
                    }
                }
            });

            /* شارة واتساب: دايرة خضرا مليانة، كاميرا بيضا في نصها، مقاسها تلت الصورة */
            int badge = dp(screen, 40);
            ImageView cam = icon(a, "ic_camera", 0xFFFFFFFF, 26);
            cam.setBackground(oval(0xFF36E99E));
            FrameLayout.LayoutParams clp = new FrameLayout.LayoutParams(badge, badge,
                    Gravity.BOTTOM | Gravity.END);
            avatarBox.addView(cam, clp);
            cam.setOnClickListener(new View.OnClickListener() {
                public void onClick(View v) {
                    if (changePhoto != null) {
                        changePhoto.performClick();
                    }
                }
            });

            row(a, col, "الاسم", name);
            row(a, col, "نبذة عنك", bio);
            row(a, col, "اسم المستخدم", user);

            /* الشاشة القديمة بتختفي، بس زرايرها بتفضل موجودة ومربوطة */
            View old = find(a, "pAv");
            if (old != null) {
                ViewGroup op = (ViewGroup) old.getParent();
                while (op != null && !(op.getParent() instanceof FrameLayout)) {
                    op = (ViewGroup) op.getParent();
                }
                if (op != null) {
                    op.setVisibility(View.INVISIBLE);
                }
            }

            /* مفيش كيبورد يفتح لوحده لما الشاشة تفتح */
            screen.setFocusableInTouchMode(true);
            screen.requestFocus();
            final View fName = name;
            final View fBio = bio;
            final View fUser = user;
            screen.post(new Runnable() {
                public void run() {
                    try {
                        if (fName instanceof EditText) {
                            ((EditText) fName).clearFocus();
                        }
                        if (fBio instanceof EditText) {
                            ((EditText) fBio).clearFocus();
                        }
                        if (fUser instanceof EditText) {
                            ((EditText) fUser).clearFocus();
                        }
                        screen.requestFocus();
                        android.view.inputmethod.InputMethodManager imm =
                                (android.view.inputmethod.InputMethodManager)
                                        a.getSystemService(Activity.INPUT_METHOD_SERVICE);
                        if (imm != null) {
                            imm.hideSoftInputFromWindow(screen.getWindowToken(), 0);
                        }
                    } catch (Throwable t) {
                    }
                }
            });
        } catch (Throwable t) {
        }
    }

    private static void loadPhoto(Activity a, ImageView v, ImageView init, String fallbackName) {
        try {
            String url = "";
            String name = "";
            try {
                Store st = Store.Companion.get(a);
                org.json.JSONObject p = st == null ? null : st.profile();
                if (p != null) {
                    url = p.optString("photo", "");
                    name = Users.INSTANCE.displayName(p);
                }
            } catch (Throwable t) {
            }
            AvatarFill.apply(v, url, name);
            String base = TextUtils.isEmpty(name) ? fallbackName : name;
            base = base == null ? "" : base.trim();
            if (TextUtils.isEmpty(url)) {
                /* مفيش صورة: دايرة خضرا وأيقونة شخص، ومفيش علامة استفهام */
                v.setVisibility(View.GONE);
                init.setVisibility(View.VISIBLE);
            } else {
                v.setVisibility(View.VISIBLE);
                init.setVisibility(View.GONE);
            }
        } catch (Throwable t) {
        }
    }

    private static void row(Activity a, LinearLayout parent, String label, View field) {
        try {
            if (field == null) {
                return;
            }
            ViewGroup holder = (ViewGroup) field.getParent();
            if (holder != null) {
                holder.removeView(field);
            }
            field.setBackground(null);
            if (field instanceof EditText) {
                EditText e = (EditText) field;
                e.setTextColor(0xFFEDF5F4);
                e.setHintTextColor(0xFF7E8F8C);
                e.setTextSize(16f);
                e.setTypeface(Faces.face(a, false));
                e.setPadding(0, 0, 0, 0);
                e.setSingleLine(false);
                /* القيمة دايمًا على اليمين زي العنوان، حتى لو اللي مكتوب لاتيني */
                int vert = e.getMinLines() > 1 ? Gravity.TOP : Gravity.CENTER_VERTICAL;
                e.setGravity(Gravity.RIGHT | vert);
                e.setTextAlignment(View.TEXT_ALIGNMENT_GRAVITY);
            }
            LinearLayout block = new LinearLayout(a);
            block.setOrientation(LinearLayout.VERTICAL);
            block.setLayoutDirection(View.LAYOUT_DIRECTION_RTL);
            block.setPadding(0, dp(field, 12), 0, dp(field, 4));
            parent.addView(block, new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

            TextView lab = new TextView(a);
            lab.setText(label);
            lab.setTextSize(12f);
            lab.setTextColor(0xFF7E8F8C);
            lab.setTypeface(Faces.face(a, false));
            block.addView(lab);

            LinearLayout line = new LinearLayout(a);
            line.setOrientation(LinearLayout.HORIZONTAL);
            line.setGravity(Gravity.CENTER_VERTICAL);
            line.setLayoutDirection(View.LAYOUT_DIRECTION_RTL);
            block.addView(line, new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

            line.addView(field, new LinearLayout.LayoutParams(
                    0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));

            final View target = field;
            ImageView pen = new ImageView(a);
            int r = drawable(a, "ic_edit");
            if (r != 0) {
                pen.setImageResource(r);
            }
            pen.setColorFilter(0xFF9FB2AE);
            pen.setPadding(dp(field, 8), dp(field, 8), dp(field, 8), dp(field, 8));
            line.addView(pen, new LinearLayout.LayoutParams(dp(field, 40), dp(field, 40)));
            pen.setOnClickListener(new View.OnClickListener() {
                public void onClick(View v) {
                    target.requestFocus();
                    if (target instanceof EditText) {
                        EditText e = (EditText) target;
                        e.setSelection(e.getText().length());
                    }
                }
            });

            View divider = new View(a);
            divider.setBackgroundColor(0x1FFFFFFF);
            LinearLayout.LayoutParams dlp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, Math.max(1, dp(field, 0.7f)));
            block.addView(divider, dlp);
        } catch (Throwable t) {
        }
    }
}
