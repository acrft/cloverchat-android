import android.app.Activity;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.view.View;
import android.view.View.MeasureSpec;
import android.widget.TextView;
import android.view.ViewGroup;

import com.alamchat.app.ProfilePhoto;

import org.junit.Test;
import org.junit.runner.RunWith;
import org.robolectric.Robolectric;
import org.robolectric.RobolectricTestRunner;
import org.robolectric.annotation.Config;

import java.io.FileOutputStream;
import java.util.ArrayList;
import java.util.List;

@RunWith(RobolectricTestRunner.class)
@Config(sdk = 33, qualifiers = "w411dp-h890dp-xhdpi")
public class ProfileRenderTest {

    static void collect(View v, List<TextView> out) {
        if (v instanceof TextView) out.add((TextView) v);
        if (v instanceof ViewGroup) {
            ViewGroup g = (ViewGroup) v;
            for (int i = 0; i < g.getChildCount(); i++) collect(g.getChildAt(i), out);
        }
    }

    @Test
    public void render() throws Exception {
        Activity h = Robolectric.buildActivity(Activity.class).setup().get();
        h.setTheme(android.R.style.Theme_Material_NoActionBar);
        ProfilePhoto p = ProfilePhoto.open(h);
        List<TextView> all = new ArrayList<TextView>();
        collect(p.rootView(), all);
        for (TextView t : all) {
            if ("✎".contentEquals(t.getText())) {
                t.performClick();
                break;
            }
        }
        int w = Math.round(411 * h.getResources().getDisplayMetrics().density);
        int hh = Math.round(890 * h.getResources().getDisplayMetrics().density);
        View root = p.rootView();
        root.measure(MeasureSpec.makeMeasureSpec(w, MeasureSpec.EXACTLY),
                MeasureSpec.makeMeasureSpec(hh, MeasureSpec.EXACTLY));
        root.layout(0, 0, w, hh);
        Bitmap bmp = Bitmap.createBitmap(w, hh, Bitmap.Config.ARGB_8888);
        root.draw(new Canvas(bmp));
        FileOutputStream o = new FileOutputStream("/downloads/profile-269.png");
        bmp.compress(Bitmap.CompressFormat.PNG, 100, o);
        o.close();
        System.out.println("RENDER profile " + w + "x" + hh);
    }
}
