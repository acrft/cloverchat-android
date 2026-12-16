package androidx.lifecycle;
/** Compile-time stub; the real class is already in the app's classes.dex. */
public abstract class Lifecycle {
    public abstract void addObserver(LifecycleObserver o);
    public abstract void removeObserver(LifecycleObserver o);
    public abstract State getCurrentState();

    public enum State { DESTROYED, INITIALIZED, CREATED, STARTED, RESUMED }

    public enum Event { ON_CREATE, ON_START, ON_RESUME, ON_PAUSE, ON_STOP, ON_DESTROY, ON_ANY }
}
