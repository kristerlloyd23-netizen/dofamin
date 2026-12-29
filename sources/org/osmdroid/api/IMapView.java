package org.osmdroid.api;

/* JADX INFO: loaded from: classes.dex */
public interface IMapView {
    public static final String LOGTAG = "OsmDroid";

    IMapController getController();

    double getLatitudeSpanDouble();

    double getLongitudeSpanDouble();

    IGeoPoint getMapCenter();

    double getMaxZoomLevel();

    IProjection getProjection();

    @Deprecated
    int getZoomLevel();

    double getZoomLevelDouble();

    void setBackgroundColor(int i);
}
