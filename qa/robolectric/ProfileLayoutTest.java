import android.app.Activity;
import android.content.res.Resources;
import android.graphics.Rect;
import android.view.View;
import android.view.ViewGroup;
import android.view.View.MeasureSpec;
import org.junit.Test;
import org.junit.runner.RunWith;
import org.robolectric.Robolectric;
import org.robolectric.RobolectricTestRunner;
import org.robolectric.RuntimeEnvironment;
import org.robolectric.annotation.Config;
import org.robolectric.shadows.ShadowLooper;
import java.util.ArrayList;
import java.util.List;

@RunWith(RobolectricTestRunner.class)
@Config(sdk = 28, qualifiers = "w411dp-h890dp")
public class ProfileLayoutTest {

    private static int dp(Activity a, float v) {
        return Math.round(v * a.getResources().getDisplayMetrics().density);
    }

    private static View byId(Activity a, String name) {
        int id = a.getResources().getIdentifier(name, "id", a.getPackageName());
        if (id == 0) throw new IllegalStateException("id not found: " + name);
        return a.findViewById(id);
    }

    private static void collect(View v, List<View> out) {
        out.add(v);
        if (v instanceof ViewGroup) {
            ViewGroup g = (ViewGroup) v;
            for (int i = 0; i < g.getChildCount(); i++) collect(g.getChildAt(i), out);
        }
    }

    @Test
    public void profileIsFixedAndFits() {
        Activity a = Robolectric.buildActivity(Activity.class).setup().get();
        a.setTheme(android.R.style.Theme_Material_NoActionBar);
        int layoutId = a.getResources().getIdentifier("activity_profile", "layout", a.getPackageName());
        if (layoutId == 0) throw new IllegalStateException("layout not found");
        View root = a.getLayoutInflater().inflate(layoutId, null);

        int wSpec = MeasureSpec.makeMeasureSpec(dp(a, 411), MeasureSpec.EXACTLY);
        int hSpec = MeasureSpec.makeMeasureSpec(dp(a, 890), MeasureSpec.EXACTLY);
        root.measure(wSpec, hSpec);
        root.layout(0, 0, root.getMeasuredWidth(), root.getMeasuredHeight());

        List<View> all = new ArrayList<View>();
        collect(root, all);

        List<String> scrollers = new ArrayList<String>();
        for (View v : all) if (v instanceof android.widget.ScrollView || v instanceof android.widget.HorizontalScrollView
                || v instanceof android.widget.ListView) {
            scrollers.add(v.getClass().getName());
        }

        View frame = byId(root, a, "pAv");
        View avatar = frame;              // pAv is the inner ImageView
        View avatarRing = (View) avatar.getParent();
        View save = byId(root, a, "btnSave");
        View nav = byId(root, a, "bottomNav");
        View bio = byId(root, a, "pBio");

        Rect s = new Rect(); save.getHitRect(s);
        Rect n = new Rect(); nav.getHitRect(n);

        int frameTop = nav.getTop() - ((View) nav.getParent()).getPaddingBottom();
        System.out.println("MEASURED avatar=" + avatarRing.getWidth() + "x" + avatarRing.getHeight()
                + " inner=" + avatar.getWidth() + "x" + avatar.getHeight()
                + " bio=" + bio.getHeight()
                + " root=" + root.getMeasuredWidth() + "x" + root.getMeasuredHeight()
                + " nav.top=" + nav.getTop()
                + " save=" + s.left + "," + s.top + "," + s.right + "," + s.bottom
                + " scrollers=" + scrollers);

        if (!scrollers.isEmpty()) throw new AssertionError("a scrolling view is still in the profile hierarchy: " + scrollers);
        if (avatarRing.getWidth() != dp(a, 118)) throw new AssertionError("avatar is " + avatarRing.getWidth() + "px, expected " + dp(a, 118));
        if (avatar.getWidth() != dp(a, 104)) throw new AssertionError("inner photo is " + avatar.getWidth() + "px, expected " + dp(a, 104));
        if (s.bottom > n.top) throw new AssertionError("the save button reaches into the nav: save.bottom=" + s.bottom + " nav.top=" + n.top);
        if (s.bottom > root.getMeasuredHeight()) throw new AssertionError("the save button is outside the screen");
    }

    private static View byId(View root, Activity a, String name) {
        int id = a.getResources().getIdentifier(name, "id", a.getPackageName());
        if (id == 0) throw new IllegalStateException("id not found: " + name);
        View v = root.findViewById(id);
        if (v == null) throw new IllegalStateException("view not found: " + name);
        return v;
    }
}
