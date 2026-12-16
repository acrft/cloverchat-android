import android.app.Activity;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.view.View;
import android.view.ViewGroup;
import android.view.View.MeasureSpec;
import android.widget.ImageView;
import android.widget.TextView;

import com.alamchat.app.AttachSheet;

import org.junit.Test;
import org.junit.runner.RunWith;
import org.robolectric.Robolectric;
import org.robolectric.RobolectricTestRunner;
import org.robolectric.annotation.Config;

import java.io.FileOutputStream;

@RunWith(RobolectricTestRunner.class)
@Config(sdk = 33, qualifiers = "w411dp-h890dp-xhdpi")
public class SheetRenderTest {

    @Test
    public void render() throws Exception {
        Activity h = Robolectric.buildActivity(Activity.class).setup().get();
        h.setTheme(android.R.style.Theme_Material_NoActionBar);
        TextView name = new TextView(h);
        name.setText("أحمد");
        int id = h.getResources().getIdentifier("peerName", "id", "com.alamchat.app");
        name.setId(id);
        ((ViewGroup) h.findViewById(android.R.id.content)).addView(name);

        AttachSheet s = AttachSheet.open(h, AttachSheet.REQ_CHAT, false);
        org.robolectric.shadows.ShadowLooper.getShadowMainLooper().idle();

        /* صور وهمية في الشريط عشان نشوف شكل اللوحة وهي فيها صور */
        int[] cols = {0xFF3E6B4F, 0xFF6B4F3E, 0xFF3E4F6B, 0xFF6B3E5A, 0xFF4F6B3E, 0xFF5A3E6B};
        for (int i = 0; i < cols.length; i++) {
            ImageView iv = new ImageView(h);
            iv.setBackgroundColor(cols[i]);
            int d = Math.round(64 * h.getResources().getDisplayMetrics().density);
            s.stripView().addView(iv, new android.widget.LinearLayout.LayoutParams(d, d));
        }
        s.stripView().setVisibility(View.VISIBLE);
        s.expandNow();

        int w = Math.round(411 * h.getResources().getDisplayMetrics().density);
        int hh = Math.round(890 * h.getResources().getDisplayMetrics().density);
        View root = s.rootView();
        root.measure(MeasureSpec.makeMeasureSpec(w, MeasureSpec.EXACTLY),
                MeasureSpec.makeMeasureSpec(hh, MeasureSpec.EXACTLY));
        root.layout(0, 0, w, hh);
        Bitmap bmp = Bitmap.createBitmap(w, hh, Bitmap.Config.ARGB_8888);
        Canvas c = new Canvas(bmp);
        root.draw(c);
        FileOutputStream o = new FileOutputStream("/downloads/sheet-267.png");
        bmp.compress(Bitmap.CompressFormat.PNG, 100, o);
        o.close();
        int[] loc = new int[2];
        s.shutterView().getLocationInWindow(loc);
        System.out.println("SHUTTER at " + loc[0] + "," + loc[1] + " size=" + s.shutterView().getWidth()
                + "x" + s.shutterView().getHeight());
        View band = s.cameraBandView();
        System.out.println("BAND h=" + (band == null ? -1 : band.getHeight()));
        System.out.println("RENDER " + w + "x" + hh + " sheet=" + s.sheetHeight() + " band=" + s.bandHeight()
                + " panel=" + s.panelHeight());
    }
}
