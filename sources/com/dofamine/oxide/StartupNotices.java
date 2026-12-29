package com.dofamine.oxide;

import android.content.Context;
import android.os.Handler;
import android.os.Looper;
import android.widget.Toast;

/* JADX INFO: loaded from: classes3.dex */
final class StartupNotices {
    private static int generation;
    private static final Handler main = new Handler(Looper.getMainLooper());

    StartupNotices() {
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static void show(final Context context) {
        if (Looper.myLooper() != Looper.getMainLooper()) {
            main.post(new Runnable() { // from class: com.dofamine.oxide.StartupNotices$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    StartupNotices.show(context);
                }
            });
            return;
        }
        final Context applicationContext = context.getApplicationContext();
        final int i = generation + 1;
        generation = i;
        Toast.makeText(applicationContext, "Загрузка файла с сервера", 0).show();
        main.postDelayed(new Runnable() { // from class: com.dofamine.oxide.StartupNotices$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                StartupNotices.lambda$show$1(i, applicationContext);
            }
        }, 2200L);
    }

    static /* synthetic */ void lambda$show$1(int i, Context context) {
        if (generation == i) {
            Toast.makeText(context, "OXIDE BYPASSED", 0).show();
        }
    }
}
