package com.alamchat.app;

import android.app.Activity;
import android.content.Intent;
import android.widget.TextView;
import com.sun.net.httpserver.HttpExchange;
import com.sun.net.httpserver.HttpHandler;
import com.sun.net.httpserver.HttpServer;
import java.io.File;
import java.io.OutputStream;
import java.net.InetSocketAddress;
import java.nio.file.Files;
import java.util.concurrent.atomic.AtomicInteger;
import org.junit.AfterClass;
import org.junit.BeforeClass;
import org.junit.Test;
import org.junit.runner.RunWith;
import org.robolectric.Robolectric;
import org.robolectric.RobolectricTestRunner;
import org.robolectric.Shadows;
import org.robolectric.annotation.Config;
import org.robolectric.shadows.ShadowActivity;
import org.robolectric.shadows.ShadowLooper;

@RunWith(RobolectricTestRunner.class)
@Config(sdk = 28, qualifiers = "w411dp-h890dp")
public class InstallPathTest {

    private static HttpServer server;
    private static String base;
    private static final AtomicInteger hits = new AtomicInteger();

    @BeforeClass
    public static void serve() throws Exception {
        server = HttpServer.create(new InetSocketAddress("127.0.0.1", 0), 0);
        server.createContext("/apk", new HttpHandler() {
            public void handle(HttpExchange e) throws java.io.IOException {
                hits.incrementAndGet();
                byte[] b = Files.readAllBytes(new File("/tmp/rl/upd/fixture.apk").toPath());
                e.getResponseHeaders().add("Content-Type", "application/vnd.android.package-archive");
                e.sendResponseHeaders(200, b.length);
                OutputStream o = e.getResponseBody(); o.write(b); o.close();
            }
        });
        server.start();
        base = "http://127.0.0.1:" + server.getAddress().getPort();
    }

    @AfterClass
    public static void stop() { if (server != null) server.stop(0); }

    private static String md5Of(File f) throws Exception { return Install.md5(f); }

    private static void settle() throws Exception {
        for (int i = 0; i < 200; i++) {
            ShadowLooper.idleMainLooper();
            if (!Install.isRunning()) break;
            Thread.sleep(50);
        }
        ShadowLooper.idleMainLooper();
    }

    @Test
    public void verifiedDownloadTurnsTheButtonIntoInstallAndDoesNotDownloadTwice() throws Exception {
        Activity a = Robolectric.buildActivity(Activity.class).setup().get();
        ShadowActivity sa = Shadows.shadowOf(a);
        File fixture = new File("/tmp/rl/upd/fixture.apk");
        String md5 = md5Of(fixture);
        File ready = Prefetch.ready(a);
        if (ready.exists()) ready.delete();
        Prefetch.clearPart(a);
        hits.set(0);

        TextView status = new TextView(a), btn = new TextView(a);
        btn.setText("تحديث");
        Install.start(a, base + "/apk", md5, status, btn, null, null);
        settle();

        String afterDownload = btn.getText().toString();
        String statusAfter = status.getText().toString();
        Intent first = sa.getNextStartedActivity();
        System.out.println("INSTALL after download: btn=\"" + afterDownload + "\" status=\"" + statusAfter
                + "\" hits=" + hits.get() + " file=" + ready.exists() + " intent=" + describe(first));

        if (!afterDownload.equals("تثبيت")) throw new AssertionError("the button did not become تثبيت: " + afterDownload);
        if (!ready.exists() || ready.length() <= 0) throw new AssertionError("no verified file on disk");
        if (!Install.hasVerified(a, md5)) throw new AssertionError("the file on disk is not seen as verified");
        assertInstallIntent(first);

        // second press with the file already there: install again, no second download
        int before = hits.get();
        String why = Install.installNow(a);
        Intent second = sa.getNextStartedActivity();
        System.out.println("INSTALL second press: why=" + why + " hitsBefore=" + before + " hitsAfter=" + hits.get()
                + " intent=" + describe(second));
        if (why != null) throw new AssertionError("installNow failed: " + why);
        if (hits.get() != before) throw new AssertionError("a second download started: hits " + before + " -> " + hits.get());
        assertInstallIntent(second);
    }

    @Test
    public void aMissingFileIsReportedInArabicInsteadOfSilentlyResetting() {
        Activity a = Robolectric.buildActivity(Activity.class).setup().get();
        File ready = Prefetch.ready(a);
        if (ready.exists()) ready.delete();
        String why = Install.installNow(a);
        System.out.println("INSTALL missing file: " + why);
        if (why == null || !why.contains("مفيش ملف تحديث")) throw new AssertionError("no honest message: " + why);
    }

    private static void assertInstallIntent(Intent i) {
        if (i == null) throw new AssertionError("no install intent was fired");
        if (!Intent.ACTION_VIEW.equals(i.getAction())) throw new AssertionError("action is " + i.getAction());
        if (!"application/vnd.android.package-archive".equals(i.getType())) throw new AssertionError("mime is " + i.getType());
        if (i.getData() == null || !"content".equals(i.getData().getScheme()))
            throw new AssertionError("data is not a content:// uri: " + i.getData());
        if ((i.getFlags() & Intent.FLAG_GRANT_READ_URI_PERMISSION) == 0)
            throw new AssertionError("FLAG_GRANT_READ_URI_PERMISSION is missing");
    }

    private static String describe(Intent i) {
        if (i == null) return "null";
        return i.getAction() + " " + i.getType() + " " + i.getData() + " flags=" + Integer.toHexString(i.getFlags());
    }
}
