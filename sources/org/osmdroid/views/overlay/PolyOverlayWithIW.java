package org.osmdroid.views.overlay;

import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.Point;
import android.graphics.RectF;
import android.graphics.Region;
import android.view.MotionEvent;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import org.osmdroid.util.BoundingBox;
import org.osmdroid.util.Distance;
import org.osmdroid.util.GeoPoint;
import org.osmdroid.util.PointL;
import org.osmdroid.views.MapView;
import org.osmdroid.views.Projection;
import org.osmdroid.views.overlay.infowindow.InfoWindow;
import org.osmdroid.views.overlay.milestones.MilestoneManager;

/* JADX INFO: loaded from: classes.dex */
public abstract class PolyOverlayWithIW extends OverlayWithIW {
    private final boolean mClosePath;
    protected float mDensity;
    private boolean mDowngradeDisplay;
    private int mDowngradeMaximumPixelSize;
    private int mDowngradeMaximumRectanglePixelSize;
    private float[] mDowngradeSegments;
    protected Paint mFillPaint;
    private GeoPoint mInfoWindowLocation;
    private LineDrawer mLineDrawer;
    protected LinearRing mOutline;
    protected Path mPath;
    protected List<LinearRing> mHoles = new ArrayList();
    protected Paint mOutlinePaint = new Paint();
    private final List<PaintList> mOutlinePaintLists = new ArrayList();
    private List<MilestoneManager> mMilestoneManagers = new ArrayList();
    private boolean mIsPaintOrPaintList = true;
    private final PointL mVisibilityProjectedCenter = new PointL();
    private final PointL mVisibilityProjectedCorner = new PointL();
    private final PointL mVisibilityRectangleCenter = new PointL();
    private final PointL mVisibilityRectangleCorner = new PointL();
    private final Point mDowngradeTopLeft = new Point();
    private final Point mDowngradeBottomRight = new Point();
    private final PointL mDowngradeCenter = new PointL();
    private final PointL mDowngradeOffset = new PointL();
    private float mDensityMultiplier = 1.0f;

    protected abstract boolean click(MapView mapView, GeoPoint geoPoint);

    protected PolyOverlayWithIW(MapView mapView, boolean z, boolean z2) {
        this.mDensity = 1.0f;
        this.mClosePath = z2;
        if (mapView != null) {
            setInfoWindow(mapView.getRepository().getDefaultPolylineInfoWindow());
            this.mDensity = mapView.getContext().getResources().getDisplayMetrics().density;
        }
        usePath(z);
    }

    public void usePath(boolean z) {
        LinearRing linearRing = this.mOutline;
        ArrayList<GeoPoint> points = linearRing == null ? null : linearRing.getPoints();
        if (z) {
            Path path = new Path();
            this.mPath = path;
            this.mLineDrawer = null;
            this.mOutline = new LinearRing(path, this.mClosePath);
        } else {
            this.mPath = null;
            LineDrawer lineDrawer = new LineDrawer(256);
            this.mLineDrawer = lineDrawer;
            this.mOutline = new LinearRing(lineDrawer, this.mClosePath);
            this.mLineDrawer.setPaint(this.mOutlinePaint);
        }
        if (points != null) {
            setPoints(points);
        }
    }

    public void setVisible(boolean z) {
        setEnabled(z);
    }

    public boolean isVisible() {
        return isEnabled();
    }

    public Paint getOutlinePaint() {
        this.mIsPaintOrPaintList = true;
        return this.mOutlinePaint;
    }

    public List<PaintList> getOutlinePaintLists() {
        this.mIsPaintOrPaintList = false;
        return this.mOutlinePaintLists;
    }

    protected Paint getFillPaint() {
        return this.mFillPaint;
    }

    public void setGeodesic(boolean z) {
        this.mOutline.setGeodesic(z);
    }

    public boolean isGeodesic() {
        return this.mOutline.isGeodesic();
    }

    @Override // org.osmdroid.views.overlay.OverlayWithIW
    public void setInfoWindow(InfoWindow infoWindow) {
        if (this.mInfoWindow != null && this.mInfoWindow.getRelatedObject() == this) {
            this.mInfoWindow.setRelatedObject(null);
        }
        this.mInfoWindow = infoWindow;
    }

    public void showInfoWindow() {
        if (this.mInfoWindow == null || this.mInfoWindowLocation == null) {
            return;
        }
        this.mInfoWindow.open(this, this.mInfoWindowLocation, 0, 0);
    }

    public void setInfoWindowLocation(GeoPoint geoPoint) {
        this.mInfoWindowLocation = geoPoint;
    }

    public GeoPoint getInfoWindowLocation() {
        return this.mInfoWindowLocation;
    }

    public void setMilestoneManagers(List<MilestoneManager> list) {
        if (list == null) {
            if (this.mMilestoneManagers.size() > 0) {
                this.mMilestoneManagers.clear();
                return;
            }
            return;
        }
        this.mMilestoneManagers = list;
    }

    public double getDistance() {
        return this.mOutline.getDistance();
    }

    protected void setDefaultInfoWindowLocation() {
        if (this.mOutline.getPoints().size() == 0) {
            this.mInfoWindowLocation = new GeoPoint(0.0d, 0.0d);
            return;
        }
        if (this.mInfoWindowLocation == null) {
            this.mInfoWindowLocation = new GeoPoint(0.0d, 0.0d);
        }
        this.mOutline.getCenter(this.mInfoWindowLocation);
    }

    @Override // org.osmdroid.views.overlay.Overlay
    public void draw(Canvas canvas, Projection projection) throws Exception {
        if (isVisible(projection)) {
            if (this.mDowngradeMaximumPixelSize > 0 && !isWorthDisplaying(projection)) {
                if (this.mDowngradeDisplay) {
                    displayDowngrade(canvas, projection);
                }
            } else if (this.mPath != null) {
                drawWithPath(canvas, projection);
            } else {
                drawWithLines(canvas, projection);
            }
        }
    }

    private boolean isVisible(Projection projection) {
        BoundingBox bounds = getBounds();
        projection.toProjectedPixels(bounds.getCenterLatitude(), bounds.getCenterLongitude(), this.mVisibilityProjectedCenter);
        projection.toProjectedPixels(bounds.getLatNorth(), bounds.getLonEast(), this.mVisibilityProjectedCorner);
        projection.getLongPixelsFromProjected(this.mVisibilityProjectedCenter, projection.getProjectedPowerDifference(), true, this.mVisibilityRectangleCenter);
        projection.getLongPixelsFromProjected(this.mVisibilityProjectedCorner, projection.getProjectedPowerDifference(), true, this.mVisibilityRectangleCorner);
        int width = projection.getWidth() / 2;
        double d = width;
        double height = projection.getHeight() / 2;
        return Math.sqrt(Distance.getSquaredDistanceToPoint((double) this.mVisibilityRectangleCenter.x, (double) this.mVisibilityRectangleCenter.y, d, height)) <= Math.sqrt(Distance.getSquaredDistanceToPoint((double) this.mVisibilityRectangleCenter.x, (double) this.mVisibilityRectangleCenter.y, (double) this.mVisibilityRectangleCorner.x, (double) this.mVisibilityRectangleCorner.y)) + Math.sqrt(Distance.getSquaredDistanceToPoint(0.0d, 0.0d, d, height));
    }

    private void drawWithPath(Canvas canvas, Projection projection) throws Exception {
        this.mPath.rewind();
        this.mOutline.setClipArea(projection);
        PointL pointLBuildPathPortion = this.mOutline.buildPathPortion(projection, null, this.mMilestoneManagers.size() > 0);
        for (MilestoneManager milestoneManager : this.mMilestoneManagers) {
            milestoneManager.init();
            milestoneManager.setDistances(this.mOutline.getDistances());
            for (PointL pointL : this.mOutline.getPointsForMilestones()) {
                milestoneManager.add(pointL.x, pointL.y);
            }
            milestoneManager.end();
        }
        List<LinearRing> list = this.mHoles;
        if (list != null) {
            for (LinearRing linearRing : list) {
                linearRing.setClipArea(projection);
                linearRing.buildPathPortion(projection, pointLBuildPathPortion, this.mMilestoneManagers.size() > 0);
            }
            this.mPath.setFillType(Path.FillType.EVEN_ODD);
        }
        if (isVisible(this.mFillPaint)) {
            canvas.drawPath(this.mPath, this.mFillPaint);
        }
        if (isVisible(this.mOutlinePaint)) {
            canvas.drawPath(this.mPath, this.mOutlinePaint);
        }
        Iterator<MilestoneManager> it = this.mMilestoneManagers.iterator();
        while (it.hasNext()) {
            it.next().draw(canvas);
        }
        if (isInfoWindowOpen() && this.mInfoWindow != null && this.mInfoWindow.getRelatedObject() == this) {
            this.mInfoWindow.draw();
        }
    }

    private void drawWithLines(Canvas canvas, Projection projection) throws Exception {
        this.mLineDrawer.setCanvas(canvas);
        this.mOutline.setClipArea(projection);
        boolean z = this.mMilestoneManagers.size() > 0;
        if (this.mIsPaintOrPaintList) {
            this.mLineDrawer.setPaint(getOutlinePaint());
            this.mOutline.buildLinePortion(projection, z);
        } else {
            Iterator<PaintList> it = getOutlinePaintLists().iterator();
            while (it.hasNext()) {
                this.mLineDrawer.setPaint(it.next());
                this.mOutline.buildLinePortion(projection, z);
                z = false;
            }
        }
        for (MilestoneManager milestoneManager : this.mMilestoneManagers) {
            milestoneManager.init();
            milestoneManager.setDistances(this.mOutline.getDistances());
            for (PointL pointL : this.mOutline.getPointsForMilestones()) {
                milestoneManager.add(pointL.x, pointL.y);
            }
            milestoneManager.end();
        }
        Iterator<MilestoneManager> it2 = this.mMilestoneManagers.iterator();
        while (it2.hasNext()) {
            it2.next().draw(canvas);
        }
        if (isInfoWindowOpen() && this.mInfoWindow != null && this.mInfoWindow.getRelatedObject() == this) {
            this.mInfoWindow.draw();
        }
    }

    @Override // org.osmdroid.views.overlay.Overlay
    public void onDetach(MapView mapView) {
        LinearRing linearRing = this.mOutline;
        if (linearRing != null) {
            linearRing.clear();
            this.mOutline = null;
        }
        this.mHoles.clear();
        this.mMilestoneManagers.clear();
        onDestroy();
    }

    @Override // org.osmdroid.views.overlay.Overlay
    public BoundingBox getBounds() {
        return this.mOutline.getBoundingBox();
    }

    public void setPoints(List<GeoPoint> list) {
        this.mOutline.setPoints(list);
        setDefaultInfoWindowLocation();
    }

    public void addPoint(GeoPoint geoPoint) {
        this.mOutline.addPoint(geoPoint);
    }

    public List<GeoPoint> getActualPoints() {
        return this.mOutline.getPoints();
    }

    public void setDowngradeDisplay(boolean z) {
        this.mDowngradeDisplay = z;
    }

    public void setDowngradePixelSizes(int i, int i2) {
        this.mDowngradeMaximumRectanglePixelSize = i2;
        this.mDowngradeMaximumPixelSize = Math.max(i, i2);
    }

    private boolean isWorthDisplaying(Projection projection) {
        BoundingBox bounds = getBounds();
        projection.toPixels(new GeoPoint(bounds.getLatNorth(), bounds.getLonEast()), this.mDowngradeTopLeft);
        projection.toPixels(new GeoPoint(bounds.getLatSouth(), bounds.getLonWest()), this.mDowngradeBottomRight);
        double worldMapSize = projection.getWorldMapSize();
        return Math.abs(this.mDowngradeTopLeft.x - this.mDowngradeBottomRight.x) >= this.mDowngradeMaximumPixelSize && Math.abs(((long) this.mDowngradeTopLeft.x) - Math.round(LinearRing.getCloserValue((double) this.mDowngradeTopLeft.x, (double) this.mDowngradeBottomRight.x, worldMapSize))) >= ((long) this.mDowngradeMaximumPixelSize) && Math.abs(this.mDowngradeTopLeft.y - this.mDowngradeBottomRight.y) >= this.mDowngradeMaximumPixelSize && Math.abs(((long) this.mDowngradeTopLeft.y) - Math.round(LinearRing.getCloserValue((double) this.mDowngradeTopLeft.y, (double) this.mDowngradeBottomRight.y, worldMapSize))) >= ((long) this.mDowngradeMaximumPixelSize);
    }

    private boolean isVisible(Paint paint) {
        return (paint == null || paint.getColor() == 0) ? false : true;
    }

    /* JADX WARN: Code duplicated, block: B:25:0x00dc A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:26:0x00dd  */
    /* JADX WARN: Code duplicated, block: B:28:0x00e1  */
    /* JADX WARN: Code duplicated, block: B:29:0x00e3  */
    /* JADX WARN: Code duplicated, block: B:32:0x00eb  */
    /* JADX WARN: Code duplicated, block: B:34:0x0101  */
    private void displayDowngrade(Canvas canvas, Projection projection) {
        long j;
        PaintList paintList;
        long j2;
        float[] fArrComputeDowngradePointList;
        BoundingBox boundingBox = this.mOutline.getBoundingBox();
        projection.toPixels(new GeoPoint(boundingBox.getLatNorth(), boundingBox.getLonEast()), this.mDowngradeTopLeft);
        projection.toPixels(new GeoPoint(boundingBox.getLatSouth(), boundingBox.getLonWest()), this.mDowngradeBottomRight);
        double worldMapSize = projection.getWorldMapSize();
        long j3 = this.mDowngradeTopLeft.x;
        long j4 = this.mDowngradeTopLeft.y;
        long jRound = Math.round(LinearRing.getCloserValue(j3, this.mDowngradeBottomRight.x, worldMapSize));
        long jRound2 = Math.round(LinearRing.getCloserValue(j4, this.mDowngradeBottomRight.y, worldMapSize));
        long j5 = 1;
        if (j3 == jRound) {
            j = 1;
        } else if (j3 > jRound) {
            j = j3 - jRound;
            j3 = jRound;
        } else {
            j = jRound - j3;
        }
        if (j4 != jRound2) {
            if (j4 > jRound2) {
                j5 = j4 - jRound2;
                j4 = jRound2;
            } else {
                j5 = jRound2 - j4;
            }
        }
        this.mDowngradeCenter.set((j / 2) + j3, (j5 / 2) + j4);
        this.mOutline.getBestOffset(projection, this.mDowngradeOffset, this.mDowngradeCenter);
        long j6 = j3 + this.mDowngradeOffset.x;
        long j7 = j4 + this.mDowngradeOffset.y;
        Paint paint = null;
        if (this.mIsPaintOrPaintList) {
            paint = getOutlinePaint();
        } else {
            if (getOutlinePaintLists().size() > 0 && (paint = (paintList = getOutlinePaintLists().get(0)).getPaint()) == null) {
                paint = paintList.getPaint(0, j6, j7, j6 + j, j7 + j5);
            }
            if (isVisible(paint)) {
                if (j > j5) {
                    j2 = j;
                } else {
                    j2 = j5;
                }
                if (j2 <= this.mDowngradeMaximumRectanglePixelSize) {
                    canvas.drawRect(j6, j7, j6 + j, j7 + j5, paint);
                    return;
                }
                fArrComputeDowngradePointList = this.mOutline.computeDowngradePointList(this.mDowngradeMaximumPixelSize);
                if (fArrComputeDowngradePointList != null || fArrComputeDowngradePointList.length == 0) {
                }
                int length = fArrComputeDowngradePointList.length * 2;
                float[] fArr = this.mDowngradeSegments;
                if (fArr == null || fArr.length < length) {
                    this.mDowngradeSegments = new float[length];
                }
                float f = (j2 * 1.0f) / this.mDowngradeMaximumPixelSize;
                float f2 = 0.0f;
                float f3 = 0.0f;
                int i = 0;
                int i2 = 0;
                while (i < fArrComputeDowngradePointList.length) {
                    int i3 = i + 1;
                    float f4 = this.mDowngradeCenter.x + (fArrComputeDowngradePointList[i] * f);
                    int i4 = i3 + 1;
                    float f5 = this.mDowngradeCenter.y + (fArrComputeDowngradePointList[i3] * f);
                    if (i2 == 0) {
                        f3 = f5;
                        f2 = f4;
                    } else {
                        float[] fArr2 = this.mDowngradeSegments;
                        int i5 = i2 + 1;
                        fArr2[i2] = f4;
                        i2 = i5 + 1;
                        fArr2[i5] = f5;
                    }
                    float[] fArr3 = this.mDowngradeSegments;
                    int i6 = i2 + 1;
                    fArr3[i2] = f4;
                    i2 = i6 + 1;
                    fArr3[i6] = f5;
                    i = i4;
                }
                float[] fArr4 = this.mDowngradeSegments;
                int i7 = i2 + 1;
                fArr4[i2] = f2;
                int i8 = i7 + 1;
                fArr4[i7] = f3;
                if (i8 <= 4) {
                    return;
                }
                canvas.drawLines(fArr4, 0, i8, paint);
                return;
            }
            return;
        }
        if (isVisible(paint)) {
            return;
        }
        if (j > j5) {
            j2 = j;
        } else {
            j2 = j5;
        }
        if (j2 <= this.mDowngradeMaximumRectanglePixelSize) {
            canvas.drawRect(j6, j7, j6 + j, j7 + j5, paint);
            return;
        }
        fArrComputeDowngradePointList = this.mOutline.computeDowngradePointList(this.mDowngradeMaximumPixelSize);
        if (fArrComputeDowngradePointList != null) {
        }
    }

    public void setDensityMultiplier(float f) {
        this.mDensityMultiplier = f;
    }

    public boolean contains(MotionEvent motionEvent) {
        if (this.mPath.isEmpty()) {
            return false;
        }
        RectF rectF = new RectF();
        this.mPath.computeBounds(rectF, true);
        Region region = new Region();
        region.setPath(this.mPath, new Region((int) rectF.left, (int) rectF.top, (int) rectF.right, (int) rectF.bottom));
        return region.contains((int) motionEvent.getX(), (int) motionEvent.getY());
    }

    public boolean isCloseTo(GeoPoint geoPoint, double d, MapView mapView) {
        return getCloseTo(geoPoint, d, mapView) != null;
    }

    public GeoPoint getCloseTo(GeoPoint geoPoint, double d, MapView mapView) {
        return this.mOutline.getCloseTo(geoPoint, d, mapView.getProjection(), this.mClosePath);
    }

    @Override // org.osmdroid.views.overlay.Overlay
    public boolean onSingleTapConfirmed(MotionEvent motionEvent, MapView mapView) {
        GeoPoint closeTo = (GeoPoint) mapView.getProjection().fromPixels((int) motionEvent.getX(), (int) motionEvent.getY());
        if (this.mPath != null) {
            if (!contains(motionEvent)) {
                closeTo = null;
            }
        } else {
            closeTo = getCloseTo(closeTo, this.mOutlinePaint.getStrokeWidth() * this.mDensity * this.mDensityMultiplier, mapView);
        }
        if (closeTo != null) {
            return click(mapView, closeTo);
        }
        return false;
    }
}
