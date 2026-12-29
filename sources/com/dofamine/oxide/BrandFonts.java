package com.dofamine.oxide;

import android.content.Context;
import android.graphics.Typeface;

/* JADX INFO: loaded from: classes3.dex */
final class BrandFonts {
    private static final Typeface[] cache = new Typeface[3];

    BrandFonts() {
    }

    private static synchronized Typeface get(Context context, int i) {
        if (cache[i] == null) {
            try {
                cache[i] = Typeface.createFromAsset(context.getAssets(), "fonts/" + new String[]{"DejaVuSans.ttf", "DejaVuSans-Bold.ttf", "DejaVuSans-ExtraLight.ttf"}[i]);
            } catch (RuntimeException e) {
                Typeface[] typefaceArr = cache;
                int i2 = 1;
                if (i != 1) {
                    i2 = 0;
                }
                typefaceArr[i] = Typeface.create("sans-serif", i2);
            }
        }
        return cache[i];
    }

    static Typeface regular(Context context) {
        return get(context, 0);
    }

    static Typeface bold(Context context) {
        return get(context, 1);
    }

    static Typeface display(Context context) {
        return get(context, 2);
    }
}
