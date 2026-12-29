package com.dofamine.oxide;

/* JADX INFO: loaded from: classes3.dex */
final class OverlayOpacity {
    OverlayOpacity() {
    }

    static float renderAlpha(float f) {
        if (Float.isNaN(f) || f <= 0.0f) {
            return 0.0f;
        }
        return Math.min(0.75f, Math.max(0.0f, f - 0.05f));
    }
}
