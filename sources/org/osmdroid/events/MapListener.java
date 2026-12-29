package org.osmdroid.events;

/* JADX INFO: loaded from: classes.dex */
public interface MapListener {
    boolean onScroll(ScrollEvent scrollEvent);

    boolean onZoom(ZoomEvent zoomEvent);
}
