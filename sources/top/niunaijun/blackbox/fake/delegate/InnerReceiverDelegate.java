package top.niunaijun.blackbox.fake.delegate;

import android.content.IIntentReceiver;
import android.content.Intent;
import android.os.Bundle;
import android.os.IBinder;
import android.os.RemoteException;
import black.android.content.BRIIntentReceiver;
import java.lang.ref.WeakReference;
import java.util.HashMap;
import java.util.Map;
import top.niunaijun.blackbox.app.BActivityThread;
import top.niunaijun.blackbox.proxy.record.ProxyBroadcastRecord;

/* JADX INFO: loaded from: classes2.dex */
public class InnerReceiverDelegate extends IIntentReceiver.Stub {
    public static final String TAG = "InnerReceiverDelegate";
    private static final Map<IBinder, InnerReceiverDelegate> sInnerReceiverDelegate = new HashMap();
    private final WeakReference<IIntentReceiver> mIntentReceiver;

    private InnerReceiverDelegate(IIntentReceiver iIntentReceiver) {
        this.mIntentReceiver = new WeakReference<>(iIntentReceiver);
    }

    public static InnerReceiverDelegate getDelegate(IBinder iBinder) {
        return sInnerReceiverDelegate.get(iBinder);
    }

    public static IIntentReceiver createProxy(IIntentReceiver iIntentReceiver) {
        if (iIntentReceiver instanceof InnerReceiverDelegate) {
            return iIntentReceiver;
        }
        final IBinder iBinderAsBinder = iIntentReceiver.asBinder();
        InnerReceiverDelegate innerReceiverDelegate = sInnerReceiverDelegate.get(iBinderAsBinder);
        if (innerReceiverDelegate != null) {
            return innerReceiverDelegate;
        }
        try {
            iBinderAsBinder.linkToDeath(new IBinder.DeathRecipient() { // from class: top.niunaijun.blackbox.fake.delegate.InnerReceiverDelegate.1
                @Override // android.os.IBinder.DeathRecipient
                public void binderDied() {
                    InnerReceiverDelegate.sInnerReceiverDelegate.remove(iBinderAsBinder);
                    iBinderAsBinder.unlinkToDeath(this, 0);
                }
            }, 0);
        } catch (RemoteException e) {
            e.printStackTrace();
        }
        InnerReceiverDelegate innerReceiverDelegate2 = new InnerReceiverDelegate(iIntentReceiver);
        sInnerReceiverDelegate.put(iBinderAsBinder, innerReceiverDelegate2);
        return innerReceiverDelegate2;
    }

    @Override // android.content.IIntentReceiver
    public void performReceive(Intent intent, int i, String str, Bundle bundle, boolean z, boolean z2, int i2) throws RemoteException {
        intent.setExtrasClassLoader(BActivityThread.getApplication().getClassLoader());
        ProxyBroadcastRecord proxyBroadcastRecordCreate = ProxyBroadcastRecord.create(intent);
        if (proxyBroadcastRecordCreate.mIntent != null) {
            proxyBroadcastRecordCreate.mIntent.setExtrasClassLoader(BActivityThread.getApplication().getClassLoader());
            intent = proxyBroadcastRecordCreate.mIntent;
        }
        Intent intent2 = intent;
        IIntentReceiver iIntentReceiver = this.mIntentReceiver.get();
        if (iIntentReceiver != null) {
            BRIIntentReceiver.get(iIntentReceiver).performReceive(intent2, i, str, bundle, z, z2, i2);
        }
    }
}
