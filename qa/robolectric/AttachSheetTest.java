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
import static org.junit.Assert.assertNull;
import static org.junit.Assert.assertTrue;
import static org.junit.Assert.assertFalse;

@RunWith(RobolectricTestRunner.class)
@Config(sdk = 33, qualifiers = "w411dp-h890dp")
public class AttachSheetTest {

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
        return h;
    }

    private void layout(Activity a, View root) {
        root.measure(MeasureSpec.makeMeasureSpec(dp(a, 411), MeasureSpec.EXACTLY),
                MeasureSpec.makeMeasureSpec(dp(a, 890), MeasureSpec.EXACTLY));
        root.layout(0, 0, root.getMeasuredWidth(), root.getMeasuredHeight());
    }

    @Test
    public void theSheetIsARowWithTheRollAndTheCameraTile() {
        Host h = host();
        AttachSheet s = AttachSheet.open(h, AttachSheet.REQ_CHAT, false);
        assertNotNull("the sheet is not attached", s.rootView().getParent());
        layout(h, s.rootView());

        int H = h.getResources().getDisplayMetrics().heightPixels;
        assertEquals("the sheet must be a short panel at the bottom", dp(h, 132), s.panelHeight());
        assertEquals("the sheet height is wrong", H, s.sheetHeight());
        assertNotNull("no photo strip", s.stripView());
        assertNotNull("no camera tile", s.cameraTileView());
        assertEquals("the camera tile must be visible on a modern device",
                View.VISIBLE, s.cameraTileView().getVisibility());
        assertEquals("the camera screen must start hidden", View.GONE, s.cameraBandView().getVisibility());
        assertEquals("the camera view is not CameraX's PreviewView",
                "androidx.camera.view.PreviewView", s.previewView().getClass().getName());
        assertEquals("the shutter fill is not 62dp", dp(h, 62), s.shutterView().getLayoutParams().width);
        System.out.println("SHEET panel=" + s.panelHeight() + " sheet=" + s.sheetHeight()
                + " tile=" + s.cameraTileView().getWidth() + " shutter=" + s.shutterView().getWidth());
    }

    @Test
    public void theCameraTileStartsTheSystemCameraWithOurFileProviderTarget() {
        Host h = host();
        Intent cam = new Intent(android.provider.MediaStore.ACTION_IMAGE_CAPTURE);
        android.content.pm.ResolveInfo ri = new android.content.pm.ResolveInfo();
        ri.activityInfo = new android.content.pm.ActivityInfo();
        ri.activityInfo.packageName = "com.android.camera";
        ri.activityInfo.name = "com.android.camera.CaptureActivity";
        Shadows.shadowOf(h.getPackageManager()).addResolveInfoForIntent(cam, ri);

        AttachSheet s = AttachSheet.open(h, AttachSheet.REQ_CHAT, false);
        s.cameraTileView().performClick();
        ShadowActivity.IntentForResult r = Shadows.shadowOf(h).getNextStartedActivityForResult();
        assertNotNull("the camera app was not started", r);
        assertEquals(android.provider.MediaStore.ACTION_IMAGE_CAPTURE, r.intent.getAction());
        assertEquals(AttachSheet.REQ_CHAT, r.requestCode);
        Uri out = (Uri) r.intent.getParcelableExtra(android.provider.MediaStore.EXTRA_OUTPUT);
        assertNotNull("no FileProvider target for the full photo", out);
        assertTrue("the capture target is not our FileProvider: " + out,
                out.toString().startsWith("content://com.alamchat.app.fileprovider"));
        System.out.println("CAPTURE intent=" + r.intent.getAction() + " out=" + out);
    }

    @Test
    public void galleryButtonOpensThePickerWithTheHostCode() {
        Host h = host();
        AttachSheet s = AttachSheet.open(h, AttachSheet.REQ_CHAT, false);
        s.openPicker();
        ShadowActivity.IntentForResult r = Shadows.shadowOf(h).getNextStartedActivityForResult();
        assertNotNull("no picker was started", r);
        assertEquals(AttachSheet.REQ_CHAT, r.requestCode);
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
    }

    @Test
    public void avatarPickLandsInTheProfilesHandler() {
        Host h = host();
        AttachSheet s = AttachSheet.open(h, AttachSheet.REQ_AVATAR, true);
        Uri u = Uri.parse("content://media/picker/0/com.android.providers.media.photopicker/media/77");
        s.onPicked(u);
        assertEquals(AttachSheet.REQ_AVATAR, Host.code);
        assertEquals(u, Host.uri);
    }

    @Test
    public void neverStartsASystemCamera() {
        Host h = host();
        AttachSheet s = AttachSheet.open(h, AttachSheet.REQ_CHAT, false);
        s.shutterView().performClick();
        s.openPicker();
        java.util.List<Intent> started = new java.util.ArrayList<Intent>();
        Intent i;
        while ((i = Shadows.shadowOf(h).getNextStartedActivity()) != null) {
            started.add(i);
        }
        for (Intent x : started) {
            String a = x.getAction() == null ? "" : x.getAction();
            assertFalse("a system camera intent was started: " + a,
                    a.equals("android.media.action.IMAGE_CAPTURE") || a.equals("android.media.action.IMAGE_CAPTURE_SECURE"));
        }
    }

    @Test
    public void theCameraXProviderIsDeclared() throws Exception {
        Host h = host();
        android.content.pm.ApplicationInfo ai = h.getPackageManager().getApplicationInfo(
                "com.alamchat.app", android.content.pm.PackageManager.GET_META_DATA);
        String v = ai.metaData == null ? null
                : ai.metaData.getString("androidx.camera.core.CameraXConfig.Provider");
        assertEquals("androidx.camera.camera2.Camera2Config$DefaultProvider", v);
    }

    @Test
    public void withoutACameraTheSheetIsStillTheRollAndThePicker() {
        Host h = host();
        AttachSheet s = AttachSheet.open(h, AttachSheet.REQ_CHAT, false);
        org.robolectric.shadows.ShadowLooper.getShadowMainLooper().idleFor(java.time.Duration.ofSeconds(6));
        layout(h, s.rootView());
        assertEquals("the camera screen must close when the camera fails",
                View.GONE, s.cameraBandView().getVisibility());
        assertEquals("the sheet must keep its row", dp(h, 132), s.panelHeight());
        assertNotNull("no photo strip", s.stripView());
        System.out.println("NO-CAMERA panel=" + s.panelHeight() + " band=" + s.cameraBandView().getVisibility());
    }

    @Test
    @Config(sdk = 28, qualifiers = "w411dp-h890dp")
    public void belowApi29TheSheetOpensWithoutACameraAtAll() {
        Host h = host();
        AttachSheet s = AttachSheet.open(h, AttachSheet.REQ_CHAT, false);
        assertFalse("the camera must not be built below API 29", s.cameraSupported());
        assertNull("no camera screen below API 29", s.cameraBandView());
        assertNull("no PreviewView below API 29", s.previewView());
        assertEquals("the camera tile must be removed, not shown dead",
                View.GONE, s.cameraTileView().getVisibility());
        layout(h, s.rootView());
        assertEquals(dp(h, 132), s.panelHeight());
        assertNotNull("no photo strip", s.stripView());
        System.out.println("API28 panel=" + s.panelHeight() + " tile=" + s.cameraTileView().getVisibility());
    }

    @Test
    public void permissionsAreDeclared() throws Exception {
        Host h = host();
        PackageInfo pi = h.getPackageManager().getPackageInfo("com.alamchat.app",
                android.content.pm.PackageManager.GET_PERMISSIONS);
        java.util.List<String> perms = pi.requestedPermissions == null
                ? new java.util.ArrayList<String>() : Arrays.asList(pi.requestedPermissions);
        System.out.println("PERMS: " + perms);
        assertFalse("CAMERA must not be declared: the capture uses the system camera app", perms.contains("android.permission.CAMERA"));
        assertTrue("READ_MEDIA_IMAGES must be declared for the strip", perms.contains("android.permission.READ_MEDIA_IMAGES"));
    }
}
