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
    public void theSheetIsTheCameraAndTheStripSitsAtTheBottom() {
        Host h = host();
        AttachSheet s = AttachSheet.open(h, AttachSheet.REQ_CHAT, false);
        assertNotNull("the sheet is not attached", s.rootView().getParent());
        layout(h, s.rootView());

        int H = h.getResources().getDisplayMetrics().heightPixels;
        int W = h.getResources().getDisplayMetrics().widthPixels;

        // الشيت شبه الشاشة كلها، والمعاينة بتملا اللي فوق اللوحة
        assertEquals("the sheet does not leave a small gap at the top", H - dp(h, 12), s.sheetHeight());
        assertTrue("the preview does not fill the sheet", s.bandHeight() > s.sheetHeight() * 0.7f);
        assertEquals("the panel is not at the bottom of the sheet",
                s.sheetHeight(), s.bandHeight() + s.panelHeight());
        assertEquals("the camera view is not CameraX's PreviewView",
                "androidx.camera.view.PreviewView", s.previewView().getClass().getName());

        // الكاميرا هي الخلفية: المعاينة بتملا الشريط اللي فوق اللوحة
        assertEquals(ViewGroup.LayoutParams.MATCH_PARENT, s.previewView().getLayoutParams().width);

        View shutter = s.shutterView();
        assertEquals("the shutter is not 13% of the width", Math.round(W * 0.13f), shutter.getWidth());
        assertTrue("the shutter is not inside the preview", shutter.getHeight() > 0);

        assertNotNull("no photo strip", s.stripView());
        assertEquals("the strip must be inside the sheet", ViewGroup.LayoutParams.MATCH_PARENT,
                s.stripView().getLayoutParams().width);
        System.out.println("SHEET sheet=" + s.sheetHeight() + " band=" + s.bandHeight()
                + " panel=" + s.panelHeight() + " shutter=" + shutter.getWidth());
    }

    @Test
    public void draggingTheStripOpensTheSystemPickerFullScreen() {
        Host h = host();
        AttachSheet s = AttachSheet.open(h, AttachSheet.REQ_CHAT, false);
        android.view.MotionEvent down = android.view.MotionEvent.obtain(0, 0,
                android.view.MotionEvent.ACTION_DOWN, 10f, 10f, 0);
        android.view.MotionEvent up = android.view.MotionEvent.obtain(0, 0,
                android.view.MotionEvent.ACTION_UP, 10f, -200f, 0);
        View panel = (View) s.stripView().getParent();
        panel.dispatchTouchEvent(down);
        panel.dispatchTouchEvent(up);
        ShadowActivity.IntentForResult r = null;
        for (int i = 0; i < 6; i++) {
            ShadowActivity.IntentForResult next = Shadows.shadowOf(h).getNextStartedActivityForResult();
            if (next == null) {
                break;
            }
            if (next.requestCode == AttachSheet.REQ_CHAT) {
                r = next;
                break;
            }
        }
        assertNotNull("dragging up started nothing", r);
        System.out.println("DRAG picker: " + r.intent.getAction() + " " + r.intent.getType());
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
    public void withoutACameraTheStripAndThePickerFillTheSheet() {
        Host h = host();
        AttachSheet s = AttachSheet.open(h, AttachSheet.REQ_CHAT, false);
        org.robolectric.shadows.ShadowLooper.getShadowMainLooper().idleFor(java.time.Duration.ofSeconds(6));
        layout(h, s.rootView());
        // مفيش كاميرا في بيئة الاختبار: مفيش شريط ميت، واللوحة بتملا الشيت
        assertEquals(View.GONE, s.cameraBandView().getVisibility());
        assertEquals("the panel does not fill the sheet", s.sheetHeight(), s.panelHeight());
        assertEquals("the gallery tile must be there", View.VISIBLE, s.gridView().getVisibility());
        assertNotNull("no photo strip", s.stripView());
        assertTrue("the sheet has no height", s.panelHeight() > 0);
        System.out.println("NO-CAMERA panel=" + s.panelHeight() + " sheet=" + s.sheetHeight()
                + " band=" + s.cameraBandView().getVisibility());
    }

    @Test
    @Config(sdk = 28, qualifiers = "w411dp-h890dp")
    public void belowApi29TheSheetOpensWithoutTheCameraBand() {
        Host h = host();
        AttachSheet s = AttachSheet.open(h, AttachSheet.REQ_CHAT, false);
        assertFalse("the camera must not be built below API 29", s.cameraSupported());
        org.robolectric.shadows.ShadowLooper.getShadowMainLooper().idleFor(java.time.Duration.ofSeconds(3));
        assertNull("no camera band below API 29", s.cameraBandView());
        assertNull("no PreviewView below API 29", s.previewView());
        assertEquals("the preview must not take any height", 0, s.bandHeight());
        layout(h, s.rootView());
        assertEquals("the strip and the picker must fill the sheet", s.sheetHeight(), s.panelHeight());
        assertEquals(View.VISIBLE, s.gridView().getVisibility());
        assertNotNull("no photo strip", s.stripView());
        System.out.println("API28 panel=" + s.panelHeight() + " sheet=" + s.sheetHeight());
    }

    @Test
    public void permissionsAreDeclared() throws Exception {
        Host h = host();
        PackageInfo pi = h.getPackageManager().getPackageInfo("com.alamchat.app",
                android.content.pm.PackageManager.GET_PERMISSIONS);
        java.util.List<String> perms = pi.requestedPermissions == null
                ? new java.util.ArrayList<String>() : Arrays.asList(pi.requestedPermissions);
        System.out.println("PERMS: " + perms);
        assertTrue("CAMERA must be declared for the live preview", perms.contains("android.permission.CAMERA"));
        assertTrue("READ_MEDIA_IMAGES must be declared for the strip", perms.contains("android.permission.READ_MEDIA_IMAGES"));
    }
}
