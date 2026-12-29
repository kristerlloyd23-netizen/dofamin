package top.niunaijun.blackbox.utils.compat;

import android.os.IBinder;
import android.os.IInterface;
import black.android.app.BRApplicationThreadNative;
import black.android.app.BRIApplicationThreadOreoStub;

/* JADX INFO: loaded from: classes2.dex */
public class ApplicationThreadCompat {
    public static IInterface asInterface(IBinder iBinder) {
        if (BuildCompat.isOreo()) {
            return BRIApplicationThreadOreoStub.get().asInterface(iBinder);
        }
        return BRApplicationThreadNative.get().asInterface(iBinder);
    }
}
