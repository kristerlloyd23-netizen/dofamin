package com.dofamine.oxide;

/* JADX INFO: loaded from: classes3.dex */
final class RecordingProfile {
    final int bitrate;
    final int fps;
    final int height;
    final int width;

    interface Limits {
        int heightAlignment();

        int maxBitrate();

        int minBitrate();

        boolean supports(int i, int i2, int i3);

        int widthAlignment();
    }

    RecordingProfile(int i, int i2, int i3, int i4) {
        this.width = i;
        this.height = i2;
        this.fps = i3;
        this.bitrate = i4;
    }

    static RecordingProfile choose(int i, int i2, int i3, int i4, int i5, boolean z, Limits limits) {
        if (i < 1 || i2 < 1 || i > 16384 || i2 > 16384 || i4 < 1 || i4 > 60 || i5 < 100000 || i5 > 50000000) {
            throw new IllegalArgumentException("Invalid recording profile");
        }
        int iMax = z ? Math.max(i, i2) : i;
        int iMin = z ? Math.min(i, i2) : i2;
        double dMin = Math.min(Math.min(1.0d, i3 > 0 ? ((double) i3) / ((double) Math.min(iMax, iMin)) : 1.0d), 4096.0d / ((double) Math.max(iMax, iMin)));
        int iMax2 = Math.max(2, limits.widthAlignment());
        int iMax3 = Math.max(2, limits.heightAlignment());
        if (iMax2 > 256 || iMax3 > 256 || limits.minBitrate() > limits.maxBitrate()) {
            throw new IllegalArgumentException("Invalid encoder limits");
        }
        double[] dArr = {1.0d, 0.75d, 0.6666666666666666d, 0.5d, 0.375d, 0.25d};
        int[] iArr = {i4, 30, 24, 15};
        int i6 = 0;
        for (int i7 = 6; i6 < i7; i7 = 6) {
            double d = dArr[i6];
            double[] dArr2 = dArr;
            int i8 = (((int) ((((double) iMax) * dMin) * d)) / iMax2) * iMax2;
            int i9 = i6;
            int i10 = (((int) ((((double) iMin) * dMin) * d)) / iMax3) * iMax3;
            if (Math.min(i8, i10) >= 240) {
                for (int i11 = 0; i11 < 4; i11++) {
                    int i12 = iArr[i11];
                    if (i12 <= i4 && limits.supports(i8, i10, i12)) {
                        return new RecordingProfile(i8, i10, i12, Math.max(limits.minBitrate(), Math.min(limits.maxBitrate(), i5)));
                    }
                }
            }
            i6 = i9 + 1;
            dArr = dArr2;
        }
        throw new IllegalArgumentException("No supported H.264 recording profile");
    }
}
