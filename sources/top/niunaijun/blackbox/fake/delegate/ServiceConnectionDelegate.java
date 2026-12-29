package top.niunaijun.blackbox.fake.delegate;

import android.app.IBinderSession;
import android.app.IServiceConnection;
import android.content.ComponentName;
import android.content.Intent;
import android.os.IBinder;
import android.os.RemoteException;
import java.util.HashMap;
import java.util.Map;
import top.niunaijun.blackboxa.importer.ServiceConnectionCompat;

/* JADX INFO: loaded from: classes2.dex */
public class ServiceConnectionDelegate extends IServiceConnection.Stub {
    private static final Map<IBinder, ServiceConnectionDelegate> sServiceConnectDelegate = new HashMap();
    private final ComponentName mComponentName;
    private final IServiceConnection mConn;

    public void connected(ComponentName componentName, IBinder iBinder, IBinderSession iBinderSession, boolean z) throws RemoteException {
        IServiceConnection iServiceConnection = this.mConn;
        ComponentName componentName2 = this.mComponentName;
        if (componentName2 == null) {
            componentName2 = componentName;
        }
        ServiceConnectionCompat.connected(iServiceConnection, componentName2, iBinder, iBinderSession, z);
    }

    public void connected(ComponentName componentName, IBinder iBinder, boolean z) throws RemoteException {
        IServiceConnection iServiceConnection = this.mConn;
        ComponentName componentName2 = this.mComponentName;
        if (componentName2 == null) {
            componentName2 = componentName;
        }
        ServiceConnectionCompat.connected(iServiceConnection, componentName2, iBinder, null, z);
    }

    private ServiceConnectionDelegate(IServiceConnection iServiceConnection, ComponentName componentName) {
        this.mConn = iServiceConnection;
        this.mComponentName = componentName;
    }

    public static ServiceConnectionDelegate getDelegate(IBinder iBinder) {
        return sServiceConnectDelegate.get(iBinder);
    }

    public static IServiceConnection createProxy(IServiceConnection iServiceConnection, Intent intent) {
        final IBinder iBinderAsBinder = iServiceConnection.asBinder();
        ServiceConnectionDelegate serviceConnectionDelegate = sServiceConnectDelegate.get(iBinderAsBinder);
        if (serviceConnectionDelegate != null) {
            return serviceConnectionDelegate;
        }
        try {
            iBinderAsBinder.linkToDeath(new IBinder.DeathRecipient() { // from class: top.niunaijun.blackbox.fake.delegate.ServiceConnectionDelegate.1
                @Override // android.os.IBinder.DeathRecipient
                public void binderDied() {
                    ServiceConnectionDelegate.sServiceConnectDelegate.remove(iBinderAsBinder);
                    iBinderAsBinder.unlinkToDeath(this, 0);
                }
            }, 0);
        } catch (RemoteException e) {
            e.printStackTrace();
        }
        ServiceConnectionDelegate serviceConnectionDelegate2 = new ServiceConnectionDelegate(iServiceConnection, intent.getComponent());
        sServiceConnectDelegate.put(iBinderAsBinder, serviceConnectionDelegate2);
        return serviceConnectionDelegate2;
    }

    @Override // android.app.IServiceConnection
    public void connected(ComponentName componentName, IBinder iBinder) throws RemoteException {
        connected(componentName, iBinder, false);
    }
}
