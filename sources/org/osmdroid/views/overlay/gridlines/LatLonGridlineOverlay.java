package org.osmdroid.views.overlay.gridlines;

import android.content.Context;
import androidx.core.view.ViewCompat;
import java.io.PrintStream;
import java.text.DecimalFormat;
import java.util.ArrayList;
import org.osmdroid.util.BoundingBox;
import org.osmdroid.util.GeoPoint;
import org.osmdroid.views.MapView;
import org.osmdroid.views.overlay.FolderOverlay;
import org.osmdroid.views.overlay.Marker;
import org.osmdroid.views.overlay.Polyline;

/* JADX INFO: loaded from: classes.dex */
@Deprecated
public class LatLonGridlineOverlay {
    static final DecimalFormat df = new DecimalFormat("#.#####");
    public static int lineColor = ViewCompat.MEASURED_STATE_MASK;
    public static int fontColor = -1;
    public static short fontSizeDp = 24;
    public static int backgroundColor = ViewCompat.MEASURED_STATE_MASK;
    public static float lineWidth = 1.0f;
    public static boolean DEBUG = false;
    public static boolean DEBUG2 = false;
    private static float multiplier = 1.0f;

    private static void applyMarkerAttributes(Marker marker) {
        marker.setTextLabelBackgroundColor(backgroundColor);
        marker.setTextLabelFontSize(fontSizeDp);
        marker.setTextLabelForegroundColor(fontColor);
    }

    public static FolderOverlay getLatLonGrid(Context context, MapView mapView) {
        double d;
        double d2;
        MapView mapView2 = mapView;
        BoundingBox boundingBox = mapView.getBoundingBox();
        int zoomLevel = mapView.getZoomLevel();
        if (DEBUG) {
            System.out.println("######### getLatLonGrid ");
        }
        FolderOverlay folderOverlay = new FolderOverlay();
        if (zoomLevel >= 2) {
            double latNorth = boundingBox.getLatNorth();
            double latSouth = boundingBox.getLatSouth();
            double lonEast = boundingBox.getLonEast();
            double lonWest = boundingBox.getLonWest();
            if (latNorth < latSouth) {
                return folderOverlay;
            }
            if (DEBUG) {
                System.out.println("N " + latNorth + " S " + latSouth + ", 0.0");
            }
            boolean z = lonEast < 0.0d && lonWest > 0.0d;
            if (DEBUG) {
                System.out.println("delta 0.0");
            }
            double incrementor = getIncrementor(zoomLevel);
            double[] startEndPointsNS = getStartEndPointsNS(latNorth, latSouth, zoomLevel);
            double d3 = startEndPointsNS[0];
            double d4 = startEndPointsNS[1];
            double d5 = d3;
            while (true) {
                d = latSouth;
                if (d5 > d4) {
                    break;
                }
                double d6 = latNorth;
                Polyline polyline = new Polyline();
                double d7 = incrementor;
                polyline.getOutlinePaint().setStrokeWidth(lineWidth);
                polyline.getOutlinePaint().setColor(lineColor);
                ArrayList arrayList = new ArrayList();
                arrayList.add(new GeoPoint(d5, lonEast));
                arrayList.add(new GeoPoint(d5, lonWest));
                if (DEBUG) {
                    System.out.println("drawing NS " + d5 + "," + lonEast + " to " + d5 + "," + lonWest + ", zoom " + zoomLevel);
                }
                polyline.setPoints(arrayList);
                folderOverlay.add(polyline);
                Marker marker = new Marker(mapView);
                applyMarkerAttributes(marker);
                StringBuilder sb = new StringBuilder();
                sb.append(df.format(d5));
                sb.append(d5 > 0.0d ? "N" : "S");
                String string = sb.toString();
                marker.setTitle(string);
                marker.setTextIcon(string);
                marker.setPosition(new GeoPoint(d5, lonWest + d7));
                folderOverlay.add(marker);
                d5 += d7;
                mapView2 = mapView;
                latSouth = d;
                latNorth = d6;
                incrementor = d7;
            }
            double d8 = latNorth;
            double d9 = incrementor;
            MapView mapView3 = mapView2;
            double[] startEndPointsWE = getStartEndPointsWE(lonWest, lonEast, zoomLevel);
            double d10 = startEndPointsWE[1];
            double d11 = startEndPointsWE[0];
            double d12 = d10;
            while (d12 <= d11) {
                Polyline polyline2 = new Polyline();
                polyline2.getOutlinePaint().setStrokeWidth(lineWidth);
                polyline2.getOutlinePaint().setColor(lineColor);
                ArrayList arrayList2 = new ArrayList();
                double d13 = d11;
                double d14 = d8;
                arrayList2.add(new GeoPoint(d14, d12));
                double d15 = d10;
                double d16 = d;
                arrayList2.add(new GeoPoint(d16, d12));
                polyline2.setPoints(arrayList2);
                if (DEBUG) {
                    System.err.println("drawing EW " + d16 + "," + d12 + " to " + d14 + "," + d12 + ", zoom " + zoomLevel);
                }
                folderOverlay.add(polyline2);
                Marker marker2 = new Marker(mapView3);
                applyMarkerAttributes(marker2);
                marker2.setRotation(-90.0f);
                StringBuilder sb2 = new StringBuilder();
                sb2.append(df.format(d12));
                sb2.append(d12 > 0.0d ? "E" : "W");
                String string2 = sb2.toString();
                marker2.setTitle(string2);
                marker2.setTextIcon(string2);
                marker2.setPosition(new GeoPoint(d16 + d9, d12));
                folderOverlay.add(marker2);
                d12 += d9;
                d = d16;
                d10 = d15;
                d8 = d14;
                d11 = d13;
            }
            double d17 = d11;
            double d18 = d8;
            double d19 = d10;
            double d20 = d;
            if (z) {
                if (DEBUG) {
                    PrintStream printStream = System.out;
                    StringBuilder sb3 = new StringBuilder();
                    sb3.append("DATELINE zoom ");
                    sb3.append(zoomLevel);
                    sb3.append(" ");
                    sb3.append(d19);
                    sb3.append(" ");
                    d2 = d17;
                    sb3.append(d2);
                    printStream.println(sb3.toString());
                } else {
                    d2 = d17;
                }
                double d21 = d19;
                while (d21 <= 180.0d) {
                    Polyline polyline3 = new Polyline();
                    polyline3.getOutlinePaint().setStrokeWidth(lineWidth);
                    polyline3.getOutlinePaint().setColor(lineColor);
                    ArrayList arrayList3 = new ArrayList();
                    arrayList3.add(new GeoPoint(d18, d21));
                    arrayList3.add(new GeoPoint(d20, d21));
                    polyline3.setPoints(arrayList3);
                    if (DEBUG2) {
                        System.out.println("DATELINE drawing NS" + d20 + "," + d21 + " to " + d18 + "," + d21 + ", zoom " + zoomLevel);
                    }
                    folderOverlay.add(polyline3);
                    d21 += d9;
                    d2 = d2;
                }
                double d22 = d2;
                double d23 = -180.0d;
                while (d23 <= d22) {
                    Polyline polyline4 = new Polyline();
                    polyline4.getOutlinePaint().setStrokeWidth(lineWidth);
                    polyline4.getOutlinePaint().setColor(lineColor);
                    ArrayList arrayList4 = new ArrayList();
                    arrayList4.add(new GeoPoint(d18, d23));
                    arrayList4.add(new GeoPoint(d20, d23));
                    polyline4.setPoints(arrayList4);
                    if (DEBUG2) {
                        System.out.println("DATELINE drawing EW" + d20 + "," + d23 + " to " + d18 + "," + d23 + ", zoom " + zoomLevel);
                    }
                    folderOverlay.add(polyline4);
                    Marker marker3 = new Marker(mapView);
                    applyMarkerAttributes(marker3);
                    marker3.setRotation(-90.0f);
                    StringBuilder sb4 = new StringBuilder();
                    sb4.append(df.format(d23));
                    sb4.append(d23 > 0.0d ? "E" : "W");
                    String string3 = sb4.toString();
                    marker3.setTitle(string3);
                    marker3.setTextIcon(string3);
                    marker3.setPosition(new GeoPoint(d20 + d9, d23));
                    folderOverlay.add(marker3);
                    d23 += d9;
                }
                double d24 = d19;
                while (d24 < 180.0d) {
                    Marker marker4 = new Marker(mapView);
                    applyMarkerAttributes(marker4);
                    marker4.setRotation(-90.0f);
                    StringBuilder sb5 = new StringBuilder();
                    sb5.append(df.format(d24));
                    sb5.append(d24 > 0.0d ? "E" : "W");
                    String string4 = sb5.toString();
                    marker4.setTitle(string4);
                    marker4.setTextIcon(string4);
                    marker4.setPosition(new GeoPoint(d20 + d9, d24));
                    folderOverlay.add(marker4);
                    d24 += d9;
                }
            }
        }
        return folderOverlay;
    }

    private static double[] getStartEndPointsNS(double d, double d2, int i) {
        if (i < 10) {
            double dFloor = Math.floor(d2);
            double incrementor = getIncrementor(i);
            double d3 = -90.0d;
            while (d3 < dFloor) {
                d3 += incrementor;
            }
            double d4 = 90.0d;
            while (d4 > Math.ceil(d)) {
                d4 -= incrementor;
            }
            return new double[]{d3 >= -90.0d ? d3 : -90.0d, d4 <= 90.0d ? d4 : 90.0d};
        }
        double d5 = d2 > 0.0d ? 0.0d : -90.0d;
        double d6 = d < 0.0d ? 0.0d : 90.0d;
        for (int i2 = 2; i2 <= i; i2++) {
            double incrementor2 = getIncrementor(i2);
            while (d5 < d2 - incrementor2) {
                d5 += incrementor2;
                if (DEBUG) {
                    System.out.println("south " + d5);
                }
            }
            while (d6 > d + incrementor2) {
                d6 -= incrementor2;
                if (DEBUG) {
                    System.out.println("north " + d6);
                }
            }
        }
        return new double[]{d5, d6};
    }

    private static double[] getStartEndPointsWE(double d, double d2, int i) {
        double incrementor = getIncrementor(i);
        if (i < 10) {
            double d3 = 180.0d;
            while (d3 > Math.floor(d)) {
                d3 -= incrementor;
            }
            double dCeil = Math.ceil(d2);
            for (double d4 = -180.0d; d4 < dCeil; d4 += incrementor) {
            }
            return new double[]{dCeil <= 180.0d ? dCeil : 180.0d, d3 >= -180.0d ? d3 : -180.0d};
        }
        double d5 = d > 0.0d ? 0.0d : -180.0d;
        double d6 = d2 < 0.0d ? 0.0d : 180.0d;
        for (int i2 = 2; i2 <= i; i2++) {
            double incrementor2 = getIncrementor(i2);
            while (d6 > d2 + incrementor2) {
                d6 -= incrementor2;
            }
            while (d5 < d - incrementor2) {
                d5 += incrementor2;
                if (DEBUG) {
                    System.out.println("west " + d5);
                }
            }
        }
        if (DEBUG) {
            System.out.println("return EW set as " + d5 + " " + d6);
        }
        return new double[]{d6, d5};
    }

    private static double getIncrementor(int i) {
        double d;
        float f;
        switch (i) {
            case 0:
            case 1:
                d = 30.0d;
                f = multiplier;
                break;
            case 2:
                d = 15.0d;
                f = multiplier;
                break;
            case 3:
                d = 9.0d;
                f = multiplier;
                break;
            case 4:
                d = 6.0d;
                f = multiplier;
                break;
            case 5:
                d = 3.0d;
                f = multiplier;
                break;
            case 6:
                d = 2.0d;
                f = multiplier;
                break;
            case 7:
                d = 1.0d;
                f = multiplier;
                break;
            case 8:
                d = 0.5d;
                f = multiplier;
                break;
            case 9:
                d = 0.25d;
                f = multiplier;
                break;
            case 10:
                d = 0.1d;
                f = multiplier;
                break;
            case 11:
                d = 0.05d;
                f = multiplier;
                break;
            case 12:
                d = 0.025d;
                f = multiplier;
                break;
            case 13:
                d = 0.0125d;
                f = multiplier;
                break;
            case 14:
                d = 0.00625d;
                f = multiplier;
                break;
            case 15:
                d = 0.003125d;
                f = multiplier;
                break;
            case 16:
                d = 0.0015625d;
                f = multiplier;
                break;
            case 17:
                d = 7.8125E-4d;
                f = multiplier;
                break;
            case 18:
                d = 3.90625E-4d;
                f = multiplier;
                break;
            case 19:
                d = 1.953125E-4d;
                f = multiplier;
                break;
            case 20:
                d = 9.765625E-5d;
                f = multiplier;
                break;
            case 21:
                d = 4.8828125E-5d;
                f = multiplier;
                break;
            default:
                d = 2.44140625E-5d;
                f = multiplier;
                break;
        }
        return ((double) f) * d;
    }

    public static void setDefaults() {
        lineColor = ViewCompat.MEASURED_STATE_MASK;
        fontColor = -1;
        backgroundColor = ViewCompat.MEASURED_STATE_MASK;
        lineWidth = 1.0f;
        fontSizeDp = (short) 32;
        DEBUG = false;
        DEBUG2 = false;
    }
}
