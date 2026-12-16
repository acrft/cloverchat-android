import com.alamchat.app.Install;

import org.junit.Test;
import org.junit.runner.RunWith;
import org.robolectric.RobolectricTestRunner;
import org.robolectric.annotation.Config;

import java.io.File;
import java.io.FileInputStream;
import java.security.MessageDigest;

import static org.junit.Assert.assertEquals;

/** بينزّل نفس الرابطين اللي التطبيق بيستخدمهم، وبيقارن اللي على القرص بـupdate.json */
@RunWith(RobolectricTestRunner.class)
@Config(sdk = 28)
public class RealDownloadTest {

    static int dl(String url, File f) throws Exception {
        java.lang.reflect.Method m = Install.class.getDeclaredMethod("download",
                String.class, File.class, Install.Progress.class, android.app.Activity.class);
        m.setAccessible(true);
        return (Integer) m.invoke(null, url, f, null, null);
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
    public void bothUrlsLandTheSameBytesTheManifestPromises() throws Exception {
        org.json.JSONObject o = new org.json.JSONObject(
                new String(java.nio.file.Files.readAllBytes(
                        new File("/tmp/site/update.json").toPath()), "UTF-8"));
        String apk = o.getString("apk");
        String alt = o.getString("apkAlt");
        long size = o.getLong("size");
        String md5 = o.getString("md5");
        System.out.println("MANIFEST v" + o.getInt("version") + " size=" + size + " md5=" + md5);

        for (String url : new String[]{apk, alt}) {
            File f = File.createTempFile("down", ".apk");
            int code = dl(url, f);
            System.out.println("FRESH " + url + " -> code=" + code + " size=" + f.length() + " md5=" + md5(f));
            assertEquals("code for " + url, 200, code);
            assertEquals("size for " + url, size, f.length());
            assertEquals("md5 for " + url, md5, md5(f));
            f.delete();
        }

        /* نفس الملف لكن ناقص: التطبيق بيكمّل من عنده بطلب Range */
        File part = File.createTempFile("part", ".apk");
        File full = File.createTempFile("full", ".apk");
        dl(apk, full);
        java.io.RandomAccessFile raf = new java.io.RandomAccessFile(full, "r");
        byte[] head = new byte[1024 * 1024];
        raf.readFully(head);
        raf.close();
        java.io.FileOutputStream fo = new java.io.FileOutputStream(part);
        fo.write(head);
        fo.close();
        int code = dl(apk, part);
        System.out.println("RESUME " + apk + " -> code=" + code + " size=" + part.length() + " md5=" + md5(part));
        assertEquals("resume code", 200, code);
        assertEquals("resume size", size, part.length());
        assertEquals("resume md5", md5, md5(part));
        part.delete();
        full.delete();
    }
}
