package com.alamchat.app;

import android.app.Activity;
import android.widget.TextView;
import com.sun.net.httpserver.HttpExchange;
import com.sun.net.httpserver.HttpHandler;
import com.sun.net.httpserver.HttpServer;
import java.io.File;
import java.io.OutputStream;
import java.net.InetSocketAddress;
import java.nio.file.Files;
import org.junit.AfterClass;
import org.junit.BeforeClass;
import org.junit.Test;
import org.junit.runner.RunWith;
import org.robolectric.Robolectric;
import org.robolectric.RobolectricTestRunner;
import org.robolectric.annotation.Config;
import org.robolectric.shadows.ShadowLooper;

@RunWith(RobolectricTestRunner.class)
@Config(sdk = 28, qualifiers = "w411dp-h890dp")
public class UpdateRowTest {

    private static HttpServer server;
    private static String base;

    @BeforeClass
    public static void serve() throws Exception {
        server = HttpServer.create(new InetSocketAddress("127.0.0.1", 0), 0);
        server.createContext("/live.json", file("/tmp/rl/upd/live.json"));
        server.createContext("/newer.json", file("/tmp/rl/upd/newer.json"));
        server.createContext("/api404", new HttpHandler() {
            public void handle(HttpExchange e) throws java.io.IOException {
                byte[] b = "{\"message\":\"Not Found\"}".getBytes("UTF-8");
                e.getResponseHeaders().add("Content-Type", "application/json");
                e.sendResponseHeaders(404, b.length);
                OutputStream o = e.getResponseBody(); o.write(b); o.close();
            }
        });
        server.start();
        base = "http://127.0.0.1:" + server.getAddress().getPort();
    }

    @AfterClass
    public static void stop() {
        if (server != null) server.stop(0);
    }

    private static HttpHandler file(final String path) {
        return new HttpHandler() {
            public void handle(HttpExchange e) throws java.io.IOException {
                byte[] b = Files.readAllBytes(new File(path).toPath());
                e.getResponseHeaders().add("Content-Type", "application/json; charset=utf-8");
                e.sendResponseHeaders(200, b.length);
                OutputStream o = e.getResponseBody(); o.write(b); o.close();
            }
        };
    }

    /** presses the row's button and waits for the row to settle, no network: both sources point at the fixture server */
    private String[] press(String manifest) throws Exception {
        Activity a = Robolectric.buildActivity(Activity.class).setup().get();
        UpdateRow.manifestUrl = base + manifest;
        UpdateRow.apiUrl = base + "/api404";
        TextView status = new TextView(a), last = new TextView(a), btn = new TextView(a);
        UpdateRow.arm(a, status, last, btn);
        String armed = status.getText().toString() + "|" + btn.getText().toString();
        UpdateRow.start(a, status, last, btn);
        String during = status.getText().toString();
        for (int i = 0; i < 100; i++) {
            ShadowLooper.idleMainLooper();
            if (!status.getText().toString().equals(during)) break;
            Thread.sleep(50);
        }
        ShadowLooper.idleMainLooper();
        System.out.println("ROW armed=\"" + armed + "\" during=\"" + during + "\" after=\"" + status.getText()
                + "\" btn=\"" + btn.getText() + "\"");
        return new String[]{armed, during, status.getText().toString(), btn.getText().toString()};
    }

    @Test
    public void liveManifestOnThisBuildIsUpToDate() throws Exception {
        String[] r = press("/live.json");
        // the APK under test is 256 and the live manifest is 256
        if (!r[2].startsWith("أنت على أحدث إصدار")) throw new AssertionError("expected up to date, got: " + r[2]);
        if (!r[3].equals("تحقق")) throw new AssertionError("button should read تحقق, got: " + r[3]);
        String installedName = Robolectric.buildActivity(android.app.Activity.class).setup().get()
                .getPackageManager().getPackageInfo("com.alamchat.app", 0).versionName;
        if (!r[2].contains(installedName)) throw new AssertionError("the installed version name is missing from the line: " + r[2]);
    }

    @Test
    public void newerManifestOffersTheUpdateWithItsName() throws Exception {
        // one above whatever this APK is, so the case holds for any build
        int installed = Robolectric.buildActivity(android.app.Activity.class).setup().get()
                .getPackageManager().getPackageInfo("com.alamchat.app", 0).versionCode;
        String live = new String(Files.readAllBytes(new File("/tmp/rl/upd/live.json").toPath()), "UTF-8");
        String bumped = live.replaceFirst("\"version\":\\s*\\d+", "\"version\": " + (installed + 1))
                            .replaceFirst("\"versionName\":\\s*\"[^\"]*\"", "\"versionName\": \"5.99\"");
        Files.write(new File("/tmp/rl/upd/newer.json").toPath(), bumped.getBytes("UTF-8"));
        String[] r = press("/newer.json");
        if (!r[2].startsWith("إصدار جديد")) throw new AssertionError("expected an offered update, got: " + r[2]);
        if (!r[2].contains("v" + (installed + 1))) throw new AssertionError("the tag is missing from the line: " + r[2]);
        if (!r[2].contains("5.99")) throw new AssertionError("the version name is missing from the line: " + r[2]);
        if (!r[3].equals("تحديث")) throw new AssertionError("button should read تحديث, got: " + r[3]);
    }
}
