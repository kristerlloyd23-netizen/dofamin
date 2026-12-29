package org.osmdroid.events;

import org.osmdroid.util.GeoPoint;

/* JADX INFO: loaded from: classes.dex */
public interface MapEventsReceiver {
    boolean longPressHelper(GeoPoint geoPoint);

    boolean singleTapConfirmedHelper(GeoPoint geoPoint);
}
