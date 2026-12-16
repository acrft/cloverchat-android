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
import java.io.OutputStream;
import java.net.InetSocketAddress;
import java.security.MessageDigest;
import java.util.concurrent.Executors;

import static org.junit.Assert.assertEquals;
import static org.junit.Assert.assertTrue;

/**
 * التحديث: الملف اللي بينزل على القرص لازم يطابق البصمة والحجم اللي في update.json،
 * حتى لو تنزيل الخلفية شغال في نفس اللحظة اللي بيدوس فيها على تحديث.
 */
@RunWith(RobolectricTestRunner.class)
@Config(sdk = 28, qualifiers = "w411dp-h890dp")
public class UpdateDownloadTest {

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

    static byte[] payload(int size) {
        byte[] d = new byte[size];
        long x = 12345L;
        for (int i = 0; i < size; i++) {
            x = x * 6364136223846793005L + 1442695040888963407L;
            d[i] = (byte) (x >>> 33);
        }
        return d;
    }

    static void setExpect(String md5, long v) {
        try {
            java.lang.reflect.Method m = Install.class.getDeclaredMethod("setExpect", String.class, long.class);
            m.setAccessible(true);
            m.invoke(null, md5, v);
        } catch (Throwable t) {
            /* النسخة القديمة مفيهاش الحقل: الاختبار بيفشل وقتها من المسار العادي */
        }
    }

    @Test
    public void aSlowServerAndTheBackgroundPrefetchDoNotCorruptTheFile() throws Exception {
        final byte[] data = payload(3 * 1024 * 1024);
        File tmp = File.createTempFile("payload", ".bin");
        java.io.FileOutputStream fo = new java.io.FileOutputStream(tmp);
        fo.write(data);
        fo.close();
        final String want = md5(tmp);
        System.out.println("PAYLOAD md5=" + want + " size=" + data.length);

        final java.util.concurrent.atomic.AtomicInteger hits = new java.util.concurrent.atomic.AtomicInteger();
        HttpServer srv = HttpServer.create(new InetSocketAddress("127.0.0.1", 0), 0);
        srv.createContext("/apk", new HttpHandler() {
            public void handle(HttpExchange x) throws java.io.IOException {
                int hit = hits.incrementAndGet();
                String range = x.getRequestHeaders().getFirst("Range");
                long from = 0L;
                if (range != null && range.startsWith("bytes=")) {
                    try {
                        from = Long.parseLong(range.substring(6, range.indexOf('-')));
                    } catch (Throwable t) {
                        from = 0L;
                    }
                }
                if (from > 0 && from < data.length) {
                    x.getResponseHeaders().add("Content-Range", "bytes " + from + "-" + (data.length - 1) + "/" + data.length);
                    x.sendResponseHeaders(206, data.length - from);
                } else {
                    from = 0L;
                    x.sendResponseHeaders(200, data.length);
                }
                OutputStream o = x.getResponseBody();
                int chunk = 64 * 1024;
                for (long p = from; p < data.length; p += chunk) {
                    int len = (int) Math.min(chunk, data.length - p);
                    o.write(data, (int) p, len);
                    o.flush();
                    if (hit == 1) {
                        /* أول طلب (تنزيل الخلفية) بطيء زي شبكة الموبايل، واللي بعده عادي:
                           ده اللي بيخلي تنزيل الزرار يخلص الأول ويحسب البصمة والملف لسه بيتكتب */
                        try {
                            Thread.sleep(40);
                        } catch (InterruptedException ie) {
                            return;
                        }
                    }
                }
                o.close();
            }
        });
        srv.setExecutor(Executors.newCachedThreadPool());
        srv.start();
        String url = "http://127.0.0.1:" + srv.getAddress().getPort() + "/apk";
        System.out.println("SERVER " + url);

        Host h = Robolectric.buildActivity(Host.class).setup().get();
        setExpect(want, data.length);

        Prefetch.start(h, url, "", want);
        Thread.sleep(400);   /* الخلفية بدأت تنزّل فعلاً */
        File p0 = new File(h.getCacheDir(), "update.part");
        System.out.println("PREFETCH running=" + Prefetch.isRunning() + " part=" + (p0.exists() ? p0.length() : -1)
                + " hits=" + hits.get());

        TextView status = new TextView(h);
        TextView btn = new TextView(h);
        Install.start(h, url, want, status, btn, null, null);

        long until = System.currentTimeMillis() + 40000L;
        while (System.currentTimeMillis() < until) {
            ShadowLooper.idleMainLooper();
            if (!Install.isRunning() && !Prefetch.isRunning()) {
                break;
            }
            Thread.sleep(100);
        }
        ShadowLooper.idleMainLooper();
        srv.stop(0);

        File out = new File(h.getCacheDir(), "update.apk");
        System.out.println("HITS total=" + hits.get());
        System.out.println("LANDED exists=" + out.exists() + " size=" + (out.exists() ? out.length() : -1)
                + " status=" + status.getText());
        assertTrue("no update.apk landed on disk: " + status.getText(), out.exists());
        assertEquals("the landed file is not the size update.json says", data.length, out.length());
        assertEquals("the landed file does not match the md5", want, md5(out));
    }
}
