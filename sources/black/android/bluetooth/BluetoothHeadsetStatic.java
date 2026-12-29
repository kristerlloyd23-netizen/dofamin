package black.android.bluetooth;

import java.lang.reflect.Field;
import top.niunaijun.blackreflection.annotation.BClassNameNotProcess;
import top.niunaijun.blackreflection.annotation.BFieldCheckNotProcess;
import top.niunaijun.blackreflection.annotation.BFieldNotProcess;
import top.niunaijun.blackreflection.annotation.BFieldSetNotProcess;

/* JADX INFO: loaded from: classes.dex */
@BClassNameNotProcess("android.bluetooth.BluetoothHeadset")
public interface BluetoothHeadsetStatic {
    @BFieldNotProcess
    Integer MESSAGE_HEADSET_SERVICE_CONNECTED();

    @BFieldNotProcess
    Integer MESSAGE_HEADSET_SERVICE_DISCONNECTED();

    @BFieldCheckNotProcess
    Field _check_MESSAGE_HEADSET_SERVICE_CONNECTED();

    @BFieldCheckNotProcess
    Field _check_MESSAGE_HEADSET_SERVICE_DISCONNECTED();

    @BFieldSetNotProcess
    void _set_MESSAGE_HEADSET_SERVICE_CONNECTED(Object obj);

    @BFieldSetNotProcess
    void _set_MESSAGE_HEADSET_SERVICE_DISCONNECTED(Object obj);
}
