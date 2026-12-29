package org.osmdroid.views.overlay.gridlines;

import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Point;
import android.graphics.Typeface;
import androidx.core.view.ViewCompat;
import java.text.DecimalFormat;
import org.osmdroid.util.GeoPoint;
import org.osmdroid.views.MapView;
import org.osmdroid.views.Projection;
import org.osmdroid.views.overlay.LinearRing;
import org.osmdroid.views.overlay.Overlay;

/* JADX INFO: loaded from: classes.dex */
public class LatLonGridlineOverlay2 extends Overlay {
    protected DecimalFormat mDecimalFormatter = new DecimalFormat("#.#####");
    protected float mMultiplier = 1.0f;
    protected Paint mLinePaint = new Paint();
    protected Paint mTextBackgroundPaint = new Paint();
    protected Paint mTextPaint = new Paint();
    protected GeoPoint mOptimizationGeoPoint = new GeoPoint(0.0d, 0.0d);
    protected Point mOptimizationPoint = new Point();

    public LatLonGridlineOverlay2() {
        this.mLinePaint.setAntiAlias(true);
        this.mLinePaint.setStyle(Paint.Style.STROKE);
        this.mTextBackgroundPaint.setStyle(Paint.Style.FILL);
        this.mTextPaint.setAntiAlias(true);
        this.mTextPaint.setStyle(Paint.Style.STROKE);
        this.mTextPaint.setTypeface(Typeface.DEFAULT_BOLD);
        this.mTextPaint.setTextAlign(Paint.Align.CENTER);
        setLineColor(ViewCompat.MEASURED_STATE_MASK);
        setFontColor(-1);
        setBackgroundColor(ViewCompat.MEASURED_STATE_MASK);
        setLineWidth(1.0f);
        setFontSizeDp((short) 32);
    }

    /* JADX WARN: Code duplicated, block: B:60:0x01aa A[PHI: r32
      0x01aa: PHI (r32v6 boolean) = (r32v3 boolean), (r32v3 boolean), (r32v1 boolean) binds: [B:68:0x01f6, B:70:0x01fa, B:59:0x01a8] A[DONT_GENERATE, DONT_INLINE]] */
    @Override // org.osmdroid.views.overlay.Overlay
    public void draw(Canvas canvas, Projection projection) {
        int i;
        float f;
        float f2;
        int i2;
        int i3;
        double d;
        float f3;
        float f4;
        float f5;
        float f6;
        int i4;
        if (!isEnabled()) {
            return;
        }
        double incrementor = getIncrementor((int) projection.getZoomLevel());
        GeoPoint currentCenter = projection.getCurrentCenter();
        double dRound = incrementor * Math.round(currentCenter.getLongitude() / incrementor);
        double dComputeStartLatitude = computeStartLatitude(currentCenter.getLatitude(), incrementor);
        double worldMapSize = projection.getWorldMapSize();
        float width = projection.getWidth();
        float height = projection.getHeight();
        float f7 = width / 2.0f;
        float f8 = height / 2.0f;
        float fSqrt = (float) Math.sqrt((width * width) + (height * height));
        double d2 = fSqrt / 2.0f;
        double d3 = d2 * d2;
        float f9 = width / 5.0f;
        float f10 = height / 5.0f;
        float f11 = (-this.mTextPaint.ascent()) + 0.5f;
        float fDescent = this.mTextPaint.descent() + 0.5f;
        float f12 = f11 + fDescent;
        int i5 = 0;
        while (true) {
            if (i5 > 1) {
                return;
            }
            int i6 = 0;
            for (int i7 = 1; i6 <= i7; i7 = 1) {
                float f13 = (i6 == 0 ? 0 : 90) + (-projection.getOrientation());
                int i8 = i5;
                int i9 = 0;
                while (i9 <= 1) {
                    int i10 = i9;
                    double d4 = i9 == 0 ? incrementor : -incrementor;
                    int iRound = i6 == 0 ? Math.round(f8) : Math.round(f7);
                    double d5 = dRound;
                    double dComputeStartLatitude2 = dComputeStartLatitude;
                    boolean z = true;
                    int i11 = 0;
                    while (z) {
                        if (i11 <= 0) {
                            i = iRound;
                        } else if (i6 == 1) {
                            d5 += d4;
                            while (d5 < -180.0d) {
                                d5 += 360.0d;
                            }
                            while (d5 > 180.0d) {
                                d5 -= 360.0d;
                            }
                            i = iRound;
                        } else {
                            dComputeStartLatitude2 += d4;
                            if (dComputeStartLatitude2 > MapView.getTileSystem().getMaxLatitude()) {
                                i = iRound;
                                dComputeStartLatitude2 = computeStartLatitude(MapView.getTileSystem().getMinLatitude(), incrementor);
                            } else {
                                i = iRound;
                                if (dComputeStartLatitude2 < MapView.getTileSystem().getMinLatitude()) {
                                    dComputeStartLatitude2 = computeStartLatitude(MapView.getTileSystem().getMaxLatitude(), incrementor);
                                }
                            }
                        }
                        float f14 = f13;
                        double d6 = dComputeStartLatitude2;
                        double d7 = incrementor;
                        double d8 = d5;
                        this.mOptimizationGeoPoint.setCoords(d6, d8);
                        projection.toPixels(this.mOptimizationGeoPoint, this.mOptimizationPoint);
                        if (i6 == 0) {
                            Point point = this.mOptimizationPoint;
                            int i12 = i;
                            i2 = i6;
                            f = fSqrt;
                            f2 = f14;
                            point.y = (int) Math.round(LinearRing.getCloserValue(i12, point.y, worldMapSize));
                            if (i11 > 0) {
                                if (d4 < 0.0d) {
                                    while (this.mOptimizationPoint.y < i12) {
                                        Point point2 = this.mOptimizationPoint;
                                        point2.y = (int) (((double) point2.y) + worldMapSize);
                                    }
                                } else {
                                    while (this.mOptimizationPoint.y > i12) {
                                        Point point3 = this.mOptimizationPoint;
                                        point3.y = (int) (((double) point3.y) - worldMapSize);
                                    }
                                }
                            }
                            i3 = this.mOptimizationPoint.y;
                        } else {
                            f = fSqrt;
                            f2 = f14;
                            i2 = i6;
                            Point point4 = this.mOptimizationPoint;
                            point4.x = (int) Math.round(LinearRing.getCloserValue(i, point4.x, worldMapSize));
                            i3 = this.mOptimizationPoint.x;
                        }
                        int i13 = i3;
                        if (i11 == 0 && i10 == 1) {
                            i4 = i13;
                        } else {
                            if (i2 == 0) {
                                float f15 = this.mOptimizationPoint.y;
                                f5 = f7 - f;
                                f6 = f7 + f;
                                d = (this.mOptimizationPoint.y - f8) * (this.mOptimizationPoint.y - f8);
                                f3 = f15;
                                f4 = f3;
                            } else {
                                float f16 = this.mOptimizationPoint.x;
                                d = (this.mOptimizationPoint.x - f7) * (this.mOptimizationPoint.x - f7);
                                f3 = f8 - f;
                                f4 = f8 + f;
                                f5 = f16;
                                f6 = f5;
                            }
                            z = d <= d3;
                            if (!z) {
                                i4 = i13;
                            } else if (i8 == 0) {
                                canvas.drawLine(f5, f3, f6, f4, this.mLinePaint);
                                i4 = i13;
                            } else {
                                String coordinate = formatCoordinate(i2 == 0 ? d6 : d8, i2 == 0);
                                float f17 = i2 == 0 ? f9 : f5;
                                if (i2 != 0) {
                                    f3 = height - f10;
                                }
                                float fMeasureText = this.mTextPaint.measureText(coordinate) + 0.5f;
                                if (f2 != 0.0f) {
                                    canvas.save();
                                    canvas.rotate(f2, f17, f3);
                                }
                                float f18 = fMeasureText / 2.0f;
                                float f19 = f12 / 2.0f;
                                float f20 = f3 + f19;
                                i4 = i13;
                                canvas.drawRect(f17 - f18, f3 - f19, f17 + f18, f20, this.mTextBackgroundPaint);
                                canvas.drawText(coordinate, f17, f20 - fDescent, this.mTextPaint);
                                if (f2 != 0.0f) {
                                    canvas.restore();
                                }
                            }
                        }
                        i11++;
                        f13 = f2;
                        i6 = i2;
                        height = height;
                        fSqrt = f;
                        dRound = dRound;
                        iRound = i4;
                        i10 = i10;
                        incrementor = d7;
                        dComputeStartLatitude2 = d6;
                        d5 = d8;
                    }
                    i9 = i10 + 1;
                    incrementor = incrementor;
                    dRound = dRound;
                }
                i6++;
                i5 = i8;
            }
            i5++;
        }
    }

    public void setDecimalFormatter(DecimalFormat decimalFormat) {
        this.mDecimalFormatter = decimalFormat;
    }

    public void setLineColor(int i) {
        this.mLinePaint.setColor(i);
    }

    public void setFontColor(int i) {
        this.mTextPaint.setColor(i);
    }

    public void setFontSizeDp(short s) {
        this.mTextPaint.setTextSize(s);
    }

    public void setTextStyle(Paint.Style style) {
        this.mTextPaint.setStyle(style);
    }

    public void setTextPaint(Paint paint) {
        this.mTextPaint = paint;
    }

    public Paint getTextPaint() {
        return this.mTextPaint;
    }

    public void setBackgroundColor(int i) {
        this.mTextBackgroundPaint.setColor(i);
    }

    public void setLineWidth(float f) {
        this.mLinePaint.setStrokeWidth(f);
    }

    public void setMultiplier(float f) {
        this.mMultiplier = f;
    }

    protected double getIncrementor(int i) {
        double d;
        float f;
        switch (i) {
            case 0:
            case 1:
                d = 30.0d;
                f = this.mMultiplier;
                break;
            case 2:
                d = 15.0d;
                f = this.mMultiplier;
                break;
            case 3:
                d = 9.0d;
                f = this.mMultiplier;
                break;
            case 4:
                d = 6.0d;
                f = this.mMultiplier;
                break;
            case 5:
                d = 3.0d;
                f = this.mMultiplier;
                break;
            case 6:
                d = 2.0d;
                f = this.mMultiplier;
                break;
            case 7:
                d = 1.0d;
                f = this.mMultiplier;
                break;
            case 8:
                d = 0.5d;
                f = this.mMultiplier;
                break;
            case 9:
                d = 0.25d;
                f = this.mMultiplier;
                break;
            case 10:
                d = 0.1d;
                f = this.mMultiplier;
                break;
            case 11:
                d = 0.05d;
                f = this.mMultiplier;
                break;
            case 12:
                d = 0.025d;
                f = this.mMultiplier;
                break;
            case 13:
                d = 0.0125d;
                f = this.mMultiplier;
                break;
            case 14:
                d = 0.00625d;
                f = this.mMultiplier;
                break;
            case 15:
                d = 0.003125d;
                f = this.mMultiplier;
                break;
            case 16:
                d = 0.0015625d;
                f = this.mMultiplier;
                break;
            case 17:
                d = 7.8125E-4d;
                f = this.mMultiplier;
                break;
            case 18:
                d = 3.90625E-4d;
                f = this.mMultiplier;
                break;
            case 19:
                d = 1.953125E-4d;
                f = this.mMultiplier;
                break;
            case 20:
                d = 9.765625E-5d;
                f = this.mMultiplier;
                break;
            case 21:
                d = 4.8828125E-5d;
                f = this.mMultiplier;
                break;
            case 22:
                d = 2.44140625E-5d;
                f = this.mMultiplier;
                break;
            case 23:
                d = 1.220703125E-5d;
                f = this.mMultiplier;
                break;
            case 24:
                d = 6.103515625E-6d;
                f = this.mMultiplier;
                break;
            case 25:
                d = 3.0517578125E-6d;
                f = this.mMultiplier;
                break;
            case 26:
                d = 1.52587890625E-6d;
                f = this.mMultiplier;
                break;
            case 27:
                d = 7.62939453125E-7d;
                f = this.mMultiplier;
                break;
            case 28:
                d = 3.814697265625E-7d;
                f = this.mMultiplier;
                break;
            default:
                d = 1.9073486328125E-7d;
                f = this.mMultiplier;
                break;
        }
        return ((double) f) * d;
    }

    private double computeStartLatitude(double d, double d2) {
        double dRound = Math.round(d / d2) * d2;
        while (dRound > MapView.getTileSystem().getMaxLatitude()) {
            dRound -= d2;
        }
        while (dRound < MapView.getTileSystem().getMinLatitude()) {
            dRound += d2;
        }
        return dRound;
    }

    private String formatCoordinate(double d, boolean z) {
        String str;
        StringBuilder sb = new StringBuilder();
        sb.append(this.mDecimalFormatter.format(d));
        if (d == 0.0d) {
            str = "";
        } else if (d > 0.0d) {
            str = z ? "N" : "E";
        } else {
            str = z ? "S" : "W";
        }
        sb.append(str);
        return sb.toString();
    }
}
