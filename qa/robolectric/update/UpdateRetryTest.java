import android.app.Activity;
import android.widget.TextView;

import com.alamchat.app.Install;
import com.alamchat.app.Prefetch;

import com.sun.net.httpserver.HttpExchange;
import com.sun.net.httpserver.HttpHandler;
import com.sun.net.httpserver.HttpServer;

import org.junit.Test;
import org.junit.runner.RunWith;
import org.robolectric.Robolectric;
import org.robolectric.RobolectricTestRunner;
import org.robolectric.annotation.Config;
import org.robolectric.shadows.ShadowLooper;

import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.OutputStream;
import java.net.InetSocketAddress;
import java.security.MessageDigest;
import java.util.concurrent.Executors;

import static org.junit.Assert.assertEquals;
import static org.junit.Assert.assertTrue;

/**
 * الملف المؤقت اللي على الجهاز بايتاته غلط بنفس حجم الملف الصح (ده اللي بيخلي السيرفر
 * يرد 416 على طلب الإكمال). التطبيق لازم يمسحه وينزّل من الأول لوحده ويوصل للبصمة الصح،
 * من غير ما يقول للسايب بصمة غلط ومن غير ما يطلب منه يدوس تاني.
 */
@RunWith(RobolectricTestRunner.class)
@Config(sdk = 28, qualifiers = "w411dp-h890dp")
public class UpdateRetryTest {

    public static class Host extends Activity {
    }

    static String md5(File f) throws Exception {
        MessageDigest md = MessageDigest.getInstance("MD5");
        FileInputStream in = new FileInputStream(f);
        byte[] buf = new byte[8192];
        int n;
        while ((n = in.read(buf)) > 0) {
            md.update(buf, 0, n);
        }
        in.close();
        StringBuilder sb = new StringBuilder();
        for (byte b : md.digest()) {
            String h = Integer.toHexString(b & 0xff);
            if (h.length() == 1) {
                sb.append('0');
            }
            sb.append(h);
        }
        return sb.toString();
    }

    @Test
    public void aStalePartFileOfTheRightSizeDoesNotBecomeAHashError() throws Exception {
        final byte[] data = new byte[1024 * 1024];
        long x = 999L;
        for (int i = 0; i < data.length; i++) {
            x = x * 6364136223846793005L + 1442695040888963407L;
            data[i] = (byte) (x >>> 33);
        }
        File tmp = File.createTempFile("payload", ".bin");
        FileOutputStream fo = new FileOutputStream(tmp);
        fo.write(data);
        fo.close();
        final String want = md5(tmp);
        System.out.println("PAYLOAD md5=" + want + " size=" + data.length);

        HttpServer srv = HttpServer.create(new InetSocketAddress("127.0.0.1", 0), 0);
        srv.createContext("/apk", new HttpHandler() {
            public void handle(HttpExchange e) throws java.io.IOException {
                String range = e.getRequestHeaders().getFirst("Range");
                long from = 0L;
                if (range != null && range.startsWith("bytes=")) {
                    try {
                        from = Long.parseLong(range.substring(6, range.indexOf('-')));
                    } catch (Throwable t) {
                        from = 0L;
                    }
                }
                if (from >= data.length) {
                    e.getResponseHeaders().add("Content-Range", "bytes */" + data.length);
                    e.sendResponseHeaders(416, -1);
                    e.close();
                    return;
                }
                if (from > 0) {
                    e.getResponseHeaders().add("Content-Range",
                            "bytes " + from + "-" + (data.length - 1) + "/" + data.length);
                    e.sendResponseHeaders(206, data.length - from);
                } else {
                    e.sendResponseHeaders(200, data.length);
                }
                OutputStream o = e.getResponseBody();
                o.write(data, (int) from, (int) (data.length - from));
                o.close();
            }
        });
        srv.setExecutor(Executors.newCachedThreadPool());
        srv.start();
        String url = "http://127.0.0.1:" + srv.getAddress().getPort() + "/apk";

        Host h = Robolectric.buildActivity(Host.class).setup().get();
        try {
            java.lang.reflect.Method m = Install.class.getDeclaredMethod("setExpect", String.class, long.class);
            m.setAccessible(true);
            m.invoke(null, want, data.length);
        } catch (Throwable t) {
        }

        /* ملف مؤقت بايتاته غلط بنفس حجم الملف الصح + بصمة بتقول إنه بتاع النسخة الجديدة */
        File part = new File(h.getCacheDir(), "update.part");
        byte[] bad = new byte[data.length];
        for (int i = 0; i < bad.length; i++) {
            bad[i] = (byte) (i * 7);
        }
        FileOutputStream po = new FileOutputStream(part);
        po.write(bad);
        po.close();
        FileOutputStream mo = new FileOutputStream(new File(h.getCacheDir(), "update.part.txt"));
        mo.write(want.getBytes("UTF-8"));
        mo.close();
        System.out.println("STALE part size=" + part.length() + " (same as the real file)");

        TextView status = new TextView(h);
        TextView btn = new TextView(h);
        Install.start(h, url, want, status, btn, null, null);

        long until = System.currentTimeMillis() + 30000L;
        while (System.currentTimeMillis() < until) {
            ShadowLooper.idleMainLooper();
            if (!Install.isRunning()) {
                break;
            }
            Thread.sleep(100);
        }
        ShadowLooper.idleMainLooper();
        srv.stop(0);

        File out = new File(h.getCacheDir(), "update.apk");
        System.out.println("LANDED exists=" + out.exists() + " size=" + (out.exists() ? out.length() : -1));
        assertTrue("no update.apk landed on disk", out.exists());
        assertEquals("the landed file is not the size update.json says", data.length, out.length());
        assertEquals("the landed file does not match the md5", want, md5(out));
        assertTrue("the rejected part file was left behind", !part.exists());
    }
}
