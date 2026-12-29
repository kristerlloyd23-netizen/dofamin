package top.niunaijun.blackbox.app;

import android.content.Intent;
import android.os.IBinder;

/* JADX INFO: renamed from: top.niunaijun.blackbox.app.-$$Lambda$BActivityThread$J5rjwWhPPryRMqrffG57qc-YRsA, reason: invalid class name */
/* JADX INFO: compiled from: lambda */
/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class $$Lambda$BActivityThread$J5rjwWhPPryRMqrffG57qcYRsA implements Runnable {
    public final /* synthetic */ Intent f$0;
    public final /* synthetic */ IBinder f$1;

    public /* synthetic */ $$Lambda$BActivityThread$J5rjwWhPPryRMqrffG57qcYRsA(Intent intent, IBinder iBinder) {
        this.f$0 = intent;
        this.f$1 = iBinder;
    }

    @Override // java.lang.Runnable
    public final void run() {
        BActivityThread.lambda$handleNewIntent$2(this.f$0, this.f$1);
    }
}
