package org.osmdroid.views.overlay.mylocation;

import android.location.Location;

/* JADX INFO: loaded from: classes.dex */
public interface IMyLocationConsumer {
    void onLocationChanged(Location location, IMyLocationProvider iMyLocationProvider);
}
