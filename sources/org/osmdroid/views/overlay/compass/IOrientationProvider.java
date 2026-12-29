package org.osmdroid.views.overlay.compass;

/* JADX INFO: loaded from: classes.dex */
public interface IOrientationProvider {
    void destroy();

    float getLastKnownOrientation();

    boolean startOrientationProvider(IOrientationConsumer iOrientationConsumer);

    void stopOrientationProvider();
}
