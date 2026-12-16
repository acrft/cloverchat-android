package androidx.lifecycle;
public class LifecycleRegistry extends Lifecycle {
    public LifecycleRegistry(LifecycleOwner provider) { }
    public void addObserver(LifecycleObserver o) { }
    public void removeObserver(LifecycleObserver o) { }
    public Lifecycle.State getCurrentState() { return null; }
    public void setCurrentState(Lifecycle.State s) { }
}
