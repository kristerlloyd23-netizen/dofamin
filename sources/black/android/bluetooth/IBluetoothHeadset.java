package black.android.bluetooth;

import android.os.IBinder;
import android.os.IInterface;
import top.niunaijun.blackreflection.annotation.BClassName;
import top.niunaijun.blackreflection.annotation.BStaticMethod;

/* JADX INFO: loaded from: classes.dex */
@BClassName("android.bluetooth.IBluetoothHeadset")
public interface IBluetoothHeadset {

    @BClassName("android.bluetooth.IBluetoothHeadset$Stub")
    public interface Stub {
        @BStaticMethod
        IInterface asInterface(IBinder iBinder);
    }
}
