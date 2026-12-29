package android.content.res;

/* JADX INFO: loaded from: classes.dex */
public class XResForwarder {
    private final int id;
    private final Resources res;

    public XResForwarder(Resources resources, int i) {
        this.res = resources;
        this.id = i;
    }

    public Resources getResources() {
        return this.res;
    }

    public int getId() {
        return this.id;
    }
}
