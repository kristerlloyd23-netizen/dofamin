package org.osmdroid.api;

/* JADX INFO: loaded from: classes.dex */
public interface IGeoPoint {
    double getLatitude();

    @Deprecated
    int getLatitudeE6();

    double getLongitude();

    @Deprecated
    int getLongitudeE6();
}
