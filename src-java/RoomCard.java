package com.alamchat.app;

import android.app.Activity;
import android.app.Dialog;
import android.content.Context;
import android.content.Intent;
import android.graphics.drawable.ColorDrawable;
import android.view.LayoutInflater;
import android.view.View;
import android.view.Window;
import android.view.inputmethod.InputMethodManager;
import android.widget.EditText;
import android.widget.ImageView;
import android.widget.TextView;

/**
 * بطاقة الشات العام و Clover AI: نفس dialog_user بالحرف — نفس الشكل والألوان وأحجام الخط
 * وعلامة الإغلاق — بس بمحتوى وزرار مناسبين لكل واحد، بدل "إرسال رسالة" اللي مالوش معنى هنا.
 * الشارة بتتفتح من نفس الحتة اللي بتفتح بطاقة المستخدم: الضغط على الأفاتار أو الاسم في الهيدر.
 */
public final class RoomCard {

    private static final String LINK = "https://cloverchat.github.io";

    private RoomCard() {
    }

    private static int id(Activity a, String name, String kind) {
        try {
            return a.getResources().getIdentifier(name, kind, a.getPackageName());
        } catch (Throwable t) {
            return 0;
        }
    }

    private static int dp(Context c, float v) {
        return Math.round(v * c.getResources().getDisplayMetrics().density);
    }

    /**
     * بيبني البطاقة لو الوضع واحد من الاتنين، وبيرجّع false لأي وضع تاني
     * (المحادثة العادية ليها بطاقة المستخدم بتاعتها).
     */
    public static boolean openFor(final Activity act, final String mode) {
        if (act == null || mode == null) {
            return false;
        }
        if ("ai".equals(mode)) {
            return open(act, "Clover AI", "مساعدك الذكي",
                    "مساعدك الذكي جوه CloverChat. بيرد على أسئلتك ويكمّل معاك على نفس السياق، "
                            + "وبيشتغل على طول ما في نت.",
                    "اسأل Clover AI", true);
        }
        if ("global".equals(mode)) {
            return open(act, "الشات العام", "مجموعة عامة",
                    "روم عام لكل اللي على CloverChat. أي حد يقدر يقرا ويكتب فيه، "
                            + "والرسايل بتوصل لكل اللي فاتحينه في اللحظة دي.",
                    "شارك الشات العام", false);
        }
        return false;
    }

    private static boolean open(final Activity act, final String name, final String handle,
                                final String bio, final String button, final boolean ask) {
        try {
            int layout = id(act, "dialog_user", "layout");
            if (layout == 0) {
                return false;
            }
            final Dialog d = new Dialog(act, 0x1030010);
            View v = LayoutInflater.from(act).inflate(layout, null);
            d.setContentView(v);
            Window w = d.getWindow();
            if (w != null) {
                w.setBackgroundDrawable(new ColorDrawable(0));
                w.setLayout(-1, -1);
                w.setDimAmount(0.78f);
            }

            TextView n = (TextView) v.findViewById(id(act, "ucName", "id"));
            TextView u = (TextView) v.findViewById(id(act, "ucUser", "id"));
            TextView b = (TextView) v.findViewById(id(act, "ucBio", "id"));
            final TextView c = (TextView) v.findViewById(id(act, "ucChat", "id"));
            ImageView p = (ImageView) v.findViewById(id(act, "ucPhoto", "id"));
            if (n != null) {
                n.setText(name);
            }
            if (u != null) {
                u.setText(handle);
            }
            if (b != null) {
                b.setText(bio);
            }
            if (c != null) {
                c.setText(button);
            }
            if (p != null) {
                /* نفس علامة الهيدر بالظبط (القمر للـAI والفقاعة للعام)، بس متوسّطة جوه الدايرة */
                p.setScaleType(ImageView.ScaleType.FIT_CENTER);
                p.setPadding(0, 0, 0, 0);
                try {
                    Marks.applyHeader(p);
                } catch (Throwable t) {
                }
            }

            View close = v.findViewById(id(act, "ucClose", "id"));
            if (close != null) {
                close.setOnClickListener(new View.OnClickListener() {
                    public void onClick(View x) {
                        d.dismiss();
                    }
                });
            }
            v.setOnClickListener(new View.OnClickListener() {
                public void onClick(View x) {
                    d.dismiss();
                }
            });
            if (c != null) {
                c.setOnClickListener(new View.OnClickListener() {
                    public void onClick(View x) {
                        d.dismiss();
                        if (ask) {
                            focus(act);
                        } else {
                            share(act);
                        }
                    }
                });
            }
            d.show();
            Dlg.fix(d);
            return true;
        } catch (Throwable t) {
            /* لو البطاقة ما اتبنتش، بنرجّع false عشان المسار العادي يشتغل بدل ما يبقى مفيش حاجة */
            return false;
        }
    }

    /** زرار الـAI: يقفل البطاقة ويحط المؤشر في مربع الكتابة عشان يسأل على طول. */
    private static void focus(final Activity act) {
        try {
            int i = id(act, "inputMessage", "id");
            View found = i == 0 ? null : act.findViewById(i);
            if (!(found instanceof EditText)) {
                return;
            }
            final EditText in = (EditText) found;
            in.requestFocus();
            in.postDelayed(new Runnable() {
                public void run() {
                    try {
                        Object svc = act.getSystemService(Context.INPUT_METHOD_SERVICE);
                        if (svc instanceof InputMethodManager) {
                            ((InputMethodManager) svc).showSoftInput(in, InputMethodManager.SHOW_IMPLICIT);
                        }
                    } catch (Throwable t) {
                    }
                }
            }, 250L);
        } catch (Throwable t) {
        }
    }

    /** زرار الشات العام: يشارك لينك الموقع، لأنه أبسط طريقة حد تاني يدخل بيه. */
    private static void share(final Activity act) {
        try {
            Intent s = new Intent(Intent.ACTION_SEND);
            s.setType("text/plain");
            s.putExtra(Intent.EXTRA_TEXT, LINK);
            act.startActivity(Intent.createChooser(s, "شارك الشات العام"));
        } catch (Throwable t) {
        }
    }
}
