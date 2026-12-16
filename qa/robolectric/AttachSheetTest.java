import android.app.Activity;
import android.content.Intent;
import android.content.pm.PackageInfo;
import android.net.Uri;
import android.view.View;
import android.view.ViewGroup;
import android.view.View.MeasureSpec;
import android.widget.FrameLayout;
import android.widget.TextView;

import com.alamchat.app.AttachSheet;

import org.junit.Test;
import org.junit.runner.RunWith;
import org.robolectric.Robolectric;
import org.robolectric.RobolectricTestRunner;
import org.robolectric.Shadows;
import org.robolectric.annotation.Config;
import org.robolectric.shadows.ShadowActivity;

import java.util.Arrays;

import static org.junit.Assert.assertEquals;
import static org.junit.Assert.assertNotNull;
import static org.junit.Assert.assertTrue;
import static org.junit.Assert.assertFalse;

@RunWith(RobolectricTestRunner.class)
@Config(sdk = 28, qualifiers = "w411dp-h890dp")
public class AttachSheetTest {

    /** نشاط بيسجّل اللي وصل من الشيت بالظبط زي ما ChatActivity/ProfileActivity بيعملوا */
    public static class Host extends Activity {
        static int code = -1;
        static int result = -1;
        static Uri uri;
        static int calls;

        static void reset() {
            code = -1;
            result = -1;
            uri = null;
            calls = 0;
        }

        @Override
        protected void onActivityResult(int requestCode, int resultCode, Intent data) {
            calls++;
            code = requestCode;
            result = resultCode;
            uri = data == null ? null : data.getData();
        }
    }

    private int dp(Activity a, float v) {
        return Math.round(v * a.getResources().getDisplayMetrics().density);
    }

    private Host host() {
        Host.reset();
        Host h = Robolectric.buildActivity(Host.class).setup().get();
        TextView name = new TextView(h);
        name.setText("أحمد");
        int id = h.getResources().getIdentifier("peerName", "id", "com.alamchat.app");
        assertTrue("peerName id missing from the app resources", id != 0);
        name.setId(id);
        ((ViewGroup) h.findViewById(android.R.id.content)).addView(name);
        return h;
    }

    private void layout(Activity a, View root) {
        root.measure(MeasureSpec.makeMeasureSpec(dp(a, 411), MeasureSpec.EXACTLY),
                MeasureSpec.makeMeasureSpec(dp(a, 890), MeasureSpec.EXACTLY));
        root.layout(0, 0, root.getMeasuredWidth(), root.getMeasuredHeight());
    }

    @Test
    public void chatSheetHasCameraAndGrid() {
        Host h = host();
        AttachSheet s = AttachSheet.open(h, AttachSheet.REQ_CHAT, false);
        assertNotNull("the sheet is not attached", s.rootView().getParent());
        assertEquals("إلى أحمد", s.titleView().getText().toString());

        layout(h, s.rootView());
        assertTrue("the camera zone has no height", s.cameraZoneView().getHeight() > dp(h, 100));
        assertNotNull("no shutter in the camera zone", s.shutterView());
        assertTrue("the grid zone has no height", s.gridView().getHeight() > 0);

        // المعاينة بتاخد كل مساحة الكاميرا، والزرار ملزوق في آخرها مش في نصها
        View preview = s.cameraZoneView() instanceof ViewGroup ? ((ViewGroup) s.cameraZoneView()).getChildAt(0) : null;
        assertNotNull("no preview view in the camera zone", preview);
        assertEquals("the preview does not fill the camera area",
                s.cameraZoneView().getHeight(), preview.getHeight());
        View shutter = s.shutterView();
        int gap = s.cameraZoneView().getHeight() - (shutter.getTop() + shutter.getHeight());
        assertTrue("the shutter is not pinned to the bottom of the preview, gap=" + gap,
                gap >= 0 && gap <= dp(h, 16));
        System.out.println("CAMERA zone=" + s.cameraZoneView().getHeight()
                + " preview=" + preview.getHeight() + " shutterBottomGap=" + gap);
        assertEquals("this device has no embedded picker service, so the tile must be there",
                1, s.gridKind());
        assertEquals("collapsed height is not 62% of the screen",
                Math.round(h.getResources().getDisplayMetrics().heightPixels * 0.62f), s.panelHeight());
    }

    @Test
    public void dragExpandsTheSheet() {
        Host h = host();
        AttachSheet s = AttachSheet.open(h, AttachSheet.REQ_CHAT, false);
        int collapsed = s.panelHeight();
        s.expandNow();
        assertEquals(s.expandedHeight(), s.panelHeight());
        assertTrue("expanded is not taller than collapsed", s.expandedHeight() > collapsed);
        assertTrue(s.isExpanded());
        s.collapseNow();
        assertEquals(collapsed, s.panelHeight());
        assertFalse(s.isExpanded());
    }

    @Test
    public void avatarEntryUsesTheSameSheet() {
        Host h = host();
        AttachSheet s = AttachSheet.open(h, AttachSheet.REQ_AVATAR, true);
        assertEquals("صورة البروفايل", s.titleView().getText().toString());
        assertNotNull(s.cameraZoneView());
        assertNotNull(s.gridView());
        assertEquals(1, s.gridKind());
    }

    @Test
    public void galleryGoesToTheSystemPickerWithTheHostCode() {
        Host h = host();
        AttachSheet s = AttachSheet.open(h, AttachSheet.REQ_CHAT, false);
        s.openGallery();
        ShadowActivity.IntentForResult r = Shadows.shadowOf(h).getNextStartedActivityForResult();
        assertNotNull("no picker was started", r);
        assertEquals(AttachSheet.REQ_CHAT, r.requestCode);
        assertEquals(Intent.ACTION_GET_CONTENT, r.intent.getAction());
        assertEquals("image/*", r.intent.getType());
        System.out.println("PICKER chat: " + r.intent.getAction() + " " + r.intent.getType()
                + " req=" + r.requestCode);
    }

    @Test
    public void pickedPhotoLandsInTheHostsExistingHandler() {
        Host h = host();
        AttachSheet s = AttachSheet.open(h, AttachSheet.REQ_CHAT, false);
        Uri u = Uri.parse("content://media/picker/0/com.android.providers.media.photopicker/media/42");
        s.onPicked(u);
        assertEquals(1, Host.calls);
        assertEquals(AttachSheet.REQ_CHAT, Host.code);
        assertEquals(Activity.RESULT_OK, Host.result);
        assertEquals(u, Host.uri);
        System.out.println("HANDOFF chat: code=" + Host.code + " result=" + Host.result
                + " uri=" + Host.uri + " calls=" + Host.calls);
    }

    @Test
    public void avatarPickLandsInTheProfilesHandler() {
        Host h = host();
        AttachSheet s = AttachSheet.open(h, AttachSheet.REQ_AVATAR, true);
        Uri u = Uri.parse("content://media/picker/0/com.android.providers.media.photopicker/media/77");
        s.onPicked(u);
        assertEquals(AttachSheet.REQ_AVATAR, Host.code);
        assertEquals(Activity.RESULT_OK, Host.result);
        assertEquals(u, Host.uri);
        System.out.println("HANDOFF avatar: code=" + Host.code + " uri=" + Host.uri);
    }

    @Test
    public void noMediaPermissionIsRequested() throws Exception {
        Host h = host();
        PackageInfo pi = h.getPackageManager().getPackageInfo("com.alamchat.app",
                android.content.pm.PackageManager.GET_PERMISSIONS);
        java.util.List<String> perms = pi.requestedPermissions == null
                ? new java.util.ArrayList<String>() : Arrays.asList(pi.requestedPermissions);
        System.out.println("PERMS: " + perms);
        assertTrue("CAMERA must be declared for the live preview", perms.contains("android.permission.CAMERA"));
        assertFalse("READ_MEDIA_IMAGES must not be requested", perms.contains("android.permission.READ_MEDIA_IMAGES"));
        assertFalse("READ_EXTERNAL_STORAGE must not be requested", perms.contains("android.permission.READ_EXTERNAL_STORAGE"));
        assertFalse("READ_MEDIA_VISUAL_USER_SELECTED must not be requested",
                perms.contains("android.permission.READ_MEDIA_VISUAL_USER_SELECTED"));
    }
}
