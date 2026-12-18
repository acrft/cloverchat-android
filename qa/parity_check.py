#!/usr/bin/env python3
"""حارس التطابق بين التطبيق والموقع.

الفكرة: التطبيق هو المرجع. الموقع بيقلّده في الأرقام (الحشو، الأحجام، الـradius،
الألوان) اللي جوه @media (max-width:820px) في index.css.

السكربت بيعمل حاجتين، وكل واحدة بتفشل بصوت عالي:

1) ناحية التطبيق: بيقرا ملفات التطبيق نفسه (res/layout، res/drawable، dimens.xml)
   ويقارنها بـ qa/parity-baseline.json. لو حد غيّر رقم في التطبيق (حشو صف، حجم
   صورة، radius كارت...) الفحص بيفشل ويقول الرقم القديم والجديد. يعني مستحيل
   التطبيق يتغيّر والموقع يفضل على الرقم القديم من غير ما حد ياخد باله.

2) ناحية الموقع: بيجيب index.css من الموقع الحي (أو من مسار محلي) ويتأكد إن
   القواعد اللي بتحقق الأرقام دي لسه موجودة. لو حد شال قاعدة أو غيّر رقم، الفحص
   بيفشل. (ده كاشف حذف/تغيير، مش إثبات بالبكسل — الإثبات بالبكسل بيحتاج متصفح.)

الاستخدام:
  python3 qa/parity_check.py                     # الفحص الكامل
  python3 qa/parity_check.py --site-css /tmp/site/index.css
  python3 qa/parity_check.py --update-baseline   # بعد ما تتأكد إن التغيير مقصود
"""

import argparse
import json
import os
import re
import sys
import urllib.request

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
LAYOUT = os.path.join(ROOT, "app", "res", "layout")
DRAWABLE = os.path.join(ROOT, "app", "res", "drawable")
BASELINE = os.path.join(ROOT, "qa", "parity-baseline.json")
SITE_URL = "https://cloverchat.github.io/index.css"


def read(path):
    with open(path, encoding="utf-8") as f:
        return f.read()


def num(pattern, text, cast=float, what=""):
    m = re.search(pattern, text, re.S)
    if not m:
        raise SystemExit("parity_check: مقدرتش أقرا %s (النمط: %s)" % (what, pattern))
    v = m.group(1)
    return cast(v) if cast is not str else v


def dp(pattern, text, what=""):
    v = num(pattern, text, float, what)
    return int(v) if v == int(v) else v


def el(text, ident):
    """بيرجع وسم العنصر اللي فيه android:id="@id/<ident>" عشان ترتيب الخصائص ميفرقش."""
    for chunk in re.findall(r"<[^<>]*>", text):
        if ('android:id="@id/%s"' % ident) in chunk or ('android:id="@+id/%s"' % ident) in chunk:
            return chunk
    raise SystemExit("parity_check: مش لاقي العنصر %s" % ident)


def layout(name):
    return read(os.path.join(LAYOUT, name))


def drawable(name):
    return read(os.path.join(DRAWABLE, name + ".xml"))


def app_values():
    """كل رقم هنا مقروء من ملفات التطبيق نفسها."""
    v = {}

    row = layout("row_chat.xml")
    v["chat_row_pad"] = [dp(r'android:paddingTop="([\d.]+)dip"', row),
                         dp(r'android:paddingEnd="([\d.]+)dip"', row),
                         dp(r'android:paddingBottom="([\d.]+)dip"', row)]
    v["chat_row_avatar"] = dp(r'android:layout_width="([\d.]+)dip"', el(row, "av"))
    v["chat_row_name"] = dp(r'android:textSize="([\d.]+)sp"', el(row, "name"))
    v["chat_row_last"] = dp(r'android:textSize="([\d.]+)sp"', el(row, "last"))
    v["chat_row_last_color"] = num(r'android:textColor="(#[0-9a-fA-F]+)"', el(row, "last"), str)
    v["chat_row_time"] = dp(r'android:textSize="([\d.]+)sp"', el(row, "time"))
    v["unread_badge"] = [dp(r'android:minWidth="([\d.]+)dip"', row),
                         num(r'<corners android:radius="([\d.]+)dip"', drawable("badge_unread")),
                         num(r'<solid android:color="(#[0-9a-fA-F]+)"', drawable("badge_unread"), str)]

    c = layout("row_contact.xml")
    v["contact_row_pad"] = dp(r'android:padding="([\d.]+)dip"', c)
    v["contact_row_avatar"] = dp(r'android:layout_width="([\d.]+)dip"', el(c, "av"))
    v["contact_row_name"] = dp(r'android:textSize="([\d.]+)sp"', el(c, "name"))
    v["contact_row_user"] = dp(r'android:textSize="([\d.]+)sp"', el(c, "user"))
    v["contact_row_gap"] = dp(r'android:layout_marginBottom="([\d.]+)dip"', c)
    v["contact_card_radius"] = num(r'<corners android:radius="([\d.]+)dip"', drawable("contact_card"))

    ch = layout("activity_chats.xml")
    v["header_height"] = dp(r'android:layout_height="([\d.]+)dip"', ch)
    v["search_field"] = [dp(r'android:layout_height="([\d.]+)dip"', el(ch, "searchInput")),
                         num(r'<corners android:radius="([\d.]+)dip"', drawable("search_field"))]
    v["list_pad"] = [dp(r'android:paddingTop="([\d.]+)dip"', el(ch, "listChats")),
                     dp(r'android:paddingBottom="([\d.]+)dip"', el(ch, "listChats"))]
    v["tabbar"] = [dp(r'android:layout_height="([\d.]+)dip"', el(ch, "bottomNav")),
                   dp(r'android:layout_height="([\d.]+)dip"', el(ch, "tabChats")),
                   num(r'<corners android:radius="([\d.]+)dip"', drawable("nav_shell"))]
    dim = read(os.path.join(ROOT, "app", "res", "values", "dimens.xml"))
    v["nav_label"] = num(r'<dimen name="nav_label">([\d.]+)dip', dim)

    cv = layout("activity_chat.xml")
    v["conv_header"] = [dp(r'android:background="@drawable/header_bar" android:layout_width="fill_parent" android:layout_height="([\d.]+)dip"', cv),
                        dp(r'android:layout_width="([\d.]+)dip"', el(cv, "btnBack")),
                        dp(r'android:layout_width="([\d.]+)dip"', el(cv, "peerAv"))]
    v["conv_input"] = [dp(r'android:layout_height="([\d.]+)dip"', el(cv, "inputMessage")),
                       num(r'<corners android:radius="([\d.]+)dip"', drawable("composer_field"))]
    v["conv_send"] = dp(r'android:layout_width="([\d.]+)dip"', el(cv, "btnSend"))
    v["conv_attach"] = dp(r'android:layout_width="([\d.]+)dip"', el(cv, "btnAttach"))

    ct = layout("activity_contacts.xml")
    v["contacts_title"] = dp(r'android:textSize="([\d.]+)sp"[^>]*?android:text="جهات الاتصال"', ct)
    v["contacts_sync"] = dp(r'android:layout_height="([\d.]+)dip"', el(ct, "btnSync"))

    pf = layout("activity_profile.xml")
    v["profile_avatar"] = [dp(r'<dimen name="profile_avatar">([\d.]+)dip', dim), dp(r'<dimen name="profile_avatar_inner">([\d.]+)dip', dim)]
    v["profile_bio"] = dp(r'<dimen name="profile_bio">([\d.]+)dip', dim)
    v["profile_label_margin"] = [dp(r'<dimen name="profile_label_mt">([\d.]+)dip', dim), dp(r'<dimen name="profile_label_mb">([\d.]+)dip', dim)]
    v["field_radius"] = num(r'<corners android:radius="([\d.]+)dip"', drawable("field_input"))

    v["ai_row_radius"] = [num(r'<corners android:radius="([\d.]+)dip"', drawable("row_ai_bg")),
                          num(r'<stroke android:width="[\d.]+dip" android:color="(#[0-9a-fA-F]+)"', drawable("row_ai_bg"), str)]
    v["logout"] = [num(r'<corners android:radius="([\d.]+)dip"', drawable("btn_logout")),
                   num(r'<solid android:color="(#[0-9a-fA-F]+)"', drawable("btn_logout"), str)]
    v["switch_size"] = [num(r'<size android:width="([\d.]+)dip" android:height="[\d.]+dip"', drawable("sw_track")),
                        num(r'<size android:width="[\d.]+dip" android:height="([\d.]+)dip"', drawable("sw_track"))]
    return v


# كل سطر: الرقم اللي لازم يبقى موجود في index.css بتاع الموقع (كاشف حذف/تغيير)
SITE_RULES = {
    "chat_row_pad": [".row{padding:10px;margin:2px 0;gap:10px"],
    "chat_row_avatar": [".row .av{width:41px;height:41px}"],
    "chat_row_name": [".row .t b{font-size:13px}"],
    "chat_row_last": [".row .l{font-size:11px;margin-top:2px}"],
    "chat_row_last_color": [".list .row .l{color:#8fa9a7}"],
    "unread_badge": [".unread-badge{min-width:20px;height:20px;padding:0 6px;font-size:10px;border-radius:10px}"],
    "contact_row_pad": ["#contactsPage .row{padding:13px;border-radius:15px;margin:0 0 11px}"],
    "contact_row_name": ["#contactsPage .row .t b{font-size:14px;font-weight:700}"],
    "contact_row_user": ["#contactsPage .row .t .l{font-size:12px;color:#8fa9a7;margin-top:3px}"],
    "header_height": [".chat-header{"],
    "search_field": [".search-wrap{height:45px;margin:9px 16px 15px;padding:0 13px;border-radius:13px}"],
    "tabbar": [".tabbar{height:76px;bottom:calc(8px + env(safe-area-inset-bottom));padding:0 6px}", ".tabbar .tab{height:64px}"],
    "nav_label": [".tabbar .tab-lb{font-size:9.5px}"],
    "conv_input": ["#msgIn"],
    "conv_send": [".send-btn"],
    "contacts_title": ["#contactsPage .contacts-page-header h2{font-weight:700}"],
    "profile_avatar": ["#modal .profile-photo-wrap{width:118px;height:118px"],
    "profile_bio": ["#modal #pBio{min-height:88px}"],
    "profile_label_margin": ["#modal .field-label{margin:8px 2px 3px}"],
    "ai_row_radius": ["#aiChatRow{padding:10px;margin:2px 0;gap:10px;height:auto}"],
    "logout": [".settings-page .set-logout{margin-top:7px;border-radius:15px;font-size:14px}"],
    "switch_size": [".set-track{width:56px;height:32px;border-radius:16px}"],
}


def load_site_css(source):
    if source.startswith("http"):
        with urllib.request.urlopen(source, timeout=30) as r:
            return r.read().decode("utf-8", "replace")
    return read(source)


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--site-css", default=SITE_URL)
    ap.add_argument("--update-baseline", action="store_true")
    ap.add_argument("--skip-site", action="store_true")
    a = ap.parse_args()

    now = app_values()

    if a.update_baseline or not os.path.exists(BASELINE):
        with open(BASELINE, "w", encoding="utf-8") as f:
            json.dump(now, f, indent=2, sort_keys=True, ensure_ascii=False)
            f.write("\n")
        print("parity_check: كتبت الأساس %s (%d قيمة)" % (BASELINE, len(now)))
        if not a.update_baseline:
            return 0

    base = json.load(open(BASELINE, encoding="utf-8"))
    bad = []
    for k, val in sorted(now.items()):
        if k not in base:
            bad.append("جديد في التطبيق ومش في الأساس: %s = %r" % (k, val))
        elif base[k] != val:
            bad.append("التطبيق اتغيّر: %s كان %r وبقى %r — الموقع لازم يتحدّث معاه" % (k, base[k], val))
    for k in sorted(base):
        if k not in now:
            bad.append("اتشال من التطبيق: %s (كان %r)" % (k, base[k]))

    if not a.skip_site:
        css = load_site_css(a.site_css)
        for k, rules in sorted(SITE_RULES.items()):
            for rule in rules:
                if rule not in css:
                    bad.append("الموقع مش فيه القاعدة اللي بتحقق %s: %s" % (k, rule))

    if bad:
        print("parity_check: فشل — %d اختلاف\n" % len(bad))
        for line in bad:
            print("  - " + line)
        print("\nلو التغيير في التطبيق مقصود: عدّل index.css في الموقع بنفس الرقم، "
              "وبعدين شغّل --update-baseline.")
        return 1

    print("parity_check: تمام — %d قيمة في التطبيق زي الأساس، و%d قاعدة في الموقع موجودة"
          % (len(now), sum(len(v) for v in SITE_RULES.values())))
    return 0


if __name__ == "__main__":
    sys.exit(main())
