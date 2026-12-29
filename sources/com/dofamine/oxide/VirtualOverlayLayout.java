package com.dofamine.oxide;

/* JADX INFO: loaded from: classes3.dex */
final class VirtualOverlayLayout {
    final int height;
    final boolean inputActive;
    final boolean renderVisible;
    final int width;
    final int x;
    final int y;

    private VirtualOverlayLayout(int i, int i2, int i3, int i4, boolean z, boolean z2) {
        this.x = i;
        this.y = i2;
        this.width = i3;
        this.height = i4;
        this.inputActive = z;
        this.renderVisible = z2;
    }

    static VirtualOverlayLayout render(int i, int i2, boolean z, boolean z2, boolean z3, boolean z4, int[] iArr) {
        return z4 ? tiny() : new VirtualOverlayLayout(0, 0, Math.max(1, i), Math.max(1, i2), false, true);
    }

    static VirtualOverlayLayout input(int i, int i2, boolean z, boolean z2, boolean z3, int[] iArr) {
        if (z3) {
            return tiny();
        }
        if (z2 && !z) {
            return new VirtualOverlayLayout(0, 0, Math.max(1, i), Math.max(1, i2), true, false);
        }
        if (!z || iArr == null || iArr.length < 4 || i <= 0 || i2 <= 0 || iArr[2] <= 0 || iArr[3] <= 0) {
            return tiny();
        }
        int iMax = Math.max(0, Math.min(i, iArr[0]));
        int iMax2 = Math.max(0, Math.min(i2, iArr[1]));
        int iMax3 = (int) Math.max(0L, Math.min(i, ((long) iArr[0]) + ((long) iArr[2])));
        int iMax4 = (int) Math.max(0L, Math.min(i2, ((long) iArr[1]) + ((long) iArr[3])));
        if (iMax3 <= iMax || iMax4 <= iMax2) {
            return tiny();
        }
        return new VirtualOverlayLayout(iMax, iMax2, iMax3 - iMax, iMax4 - iMax2, true, false);
    }

    private static VirtualOverlayLayout tiny() {
        return new VirtualOverlayLayout(0, 0, 1, 1, false, false);
    }
}
