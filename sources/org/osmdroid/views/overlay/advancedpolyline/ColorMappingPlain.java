package org.osmdroid.views.overlay.advancedpolyline;

/* JADX INFO: loaded from: classes.dex */
public class ColorMappingPlain implements ColorMapping {
    private final int mColorPlain;

    public ColorMappingPlain(int i) {
        this.mColorPlain = i;
    }

    @Override // org.osmdroid.views.overlay.advancedpolyline.ColorMapping
    public int getColorForIndex(int i) {
        return this.mColorPlain;
    }
}
