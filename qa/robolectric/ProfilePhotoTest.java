import android.app.Activity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.TextView;

import com.alamchat.app.ProfilePhoto;

import org.junit.Test;
import org.junit.runner.RunWith;
import org.robolectric.Robolectric;
import org.robolectric.RobolectricTestRunner;
import org.robolectric.annotation.Config;

import java.util.ArrayList;
import java.util.List;

import static org.junit.Assert.assertNotNull;
import static org.junit.Assert.assertTrue;

@RunWith(RobolectricTestRunner.class)
@Config(sdk = 33, qualifiers = "w411dp-h890dp")
public class ProfilePhotoTest {

    public static class Host extends Activity {
    }

    private static void collect(View v, List<TextView> out) {
        if (v instanceof TextView) {
            out.add((TextView) v);
        }
        if (v instanceof ViewGroup) {
            ViewGroup g = (ViewGroup) v;
            for (int i = 0; i < g.getChildCount(); i++) {
                collect(g.getChildAt(i), out);
            }
        }
    }

    private static TextView find(View root, String text) {
        List<TextView> all = new ArrayList<TextView>();
        collect(root, all);
        for (TextView t : all) {
            if (text.contentEquals(t.getText())) {
                return t;
            }
        }
        return null;
    }

    @Test
    public void theProfilePhotoScreenHasTheBarAndTheSheet() {
        Activity h = Robolectric.buildActivity(Host.class).setup().get();
        ProfilePhoto p = ProfilePhoto.open(h);
        assertNotNull("the screen is not attached", ((View) p.rootView()).getParent());
        assertTrue("the title is missing", find(p.rootView(), "صورة الملف الشخصي") != null);
        assertTrue("the share action is missing", find(p.rootView(), "↗") != null);
        TextView pencil = find(p.rootView(), "✎");
        assertNotNull("the edit action is missing", pencil);
        assertTrue("the sheet must not be open yet", find(p.rootView(), "الكاميرا") == null);

        pencil.performClick();
        TextView cam = find(p.rootView(), "الكاميرا");
        TextView gal = find(p.rootView(), "المعرض");
        assertNotNull("the camera row is missing", cam);
        assertNotNull("the gallery row is missing", gal);
        assertTrue("the close X is missing", find(p.rootView(), "×") != null);
        System.out.println("PROFILE title+share+pencil, sheet rows: " + cam.getText() + " / " + gal.getText());
    }
}
