package org.osmdroid.views.overlay.mylocation;

import android.location.Location;

/* JADX INFO: loaded from: classes.dex */
public interface IMyLocationProvider {
    void destroy();

    Location getLastKnownLocation();

    boolean startLocationProvider(IMyLocationConsumer iMyLocationConsumer);

    void stopLocationProvider();
}
