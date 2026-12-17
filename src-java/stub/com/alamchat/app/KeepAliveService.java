package com.alamchat.app;
public class KeepAliveService extends android.app.Service {
    public static final Companion Companion = new Companion();
    public android.os.IBinder onBind(android.content.Intent i) { return null; }
    public void repost() { }
    public static final class Companion {
        public void start(android.content.Context c) { }
        public void stop(android.content.Context c) { }
        public void schedule(android.content.Context c) { }
    }
}
