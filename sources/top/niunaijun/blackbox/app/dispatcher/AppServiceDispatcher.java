package top.niunaijun.blackbox.app.dispatcher;

import android.app.Service;
import android.content.Intent;
import android.content.pm.ServiceInfo;
import android.content.res.Configuration;
import android.os.Handler;
import android.os.IBinder;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Map;
import top.niunaijun.blackbox.BlackBoxCore;
import top.niunaijun.blackbox.app.BActivityThread;
import top.niunaijun.blackbox.entity.ServiceRecord;
import top.niunaijun.blackbox.entity.UnbindRecord;
import top.niunaijun.blackbox.proxy.record.ProxyServiceRecord;

/* JADX INFO: loaded from: classes2.dex */
public class AppServiceDispatcher {
    public static final String TAG = "AppServiceDispatcher";
    private static final AppServiceDispatcher sServiceDispatcher = new AppServiceDispatcher();
    private Map<Intent.FilterComparison, ServiceRecord> mService = new HashMap();
    private final Handler mHandler = BlackBoxCore.get().getHandler();

    public static AppServiceDispatcher get() {
        return sServiceDispatcher;
    }

    public IBinder onBind(Intent intent) {
        Service orCreateService;
        ProxyServiceRecord proxyServiceRecordCreate = ProxyServiceRecord.create(intent);
        Intent intent2 = proxyServiceRecordCreate.mServiceIntent;
        ServiceInfo serviceInfo = proxyServiceRecordCreate.mServiceInfo;
        if (intent2 == null || serviceInfo == null || (orCreateService = getOrCreateService(proxyServiceRecordCreate)) == null) {
            return null;
        }
        intent2.setExtrasClassLoader(orCreateService.getClassLoader());
        ServiceRecord serviceRecordFindRecord = findRecord(intent2);
        serviceRecordFindRecord.incrementAndGetBindCount(intent2);
        if (serviceRecordFindRecord.hasBinder(intent2)) {
            if (serviceRecordFindRecord.isRebind()) {
                orCreateService.onRebind(intent2);
                serviceRecordFindRecord.setRebind(false);
            }
            return serviceRecordFindRecord.getBinder(intent2);
        }
        try {
            IBinder iBinderOnBind = orCreateService.onBind(intent2);
            serviceRecordFindRecord.addBinder(intent2, iBinderOnBind);
            return iBinderOnBind;
        } catch (Throwable th) {
            th.printStackTrace();
            return null;
        }
    }

    public int onStartCommand(Intent intent, int i, int i2) {
        Service orCreateService;
        if (intent == null) {
            return 2;
        }
        ProxyServiceRecord proxyServiceRecordCreate = ProxyServiceRecord.create(intent);
        if (proxyServiceRecordCreate.mServiceIntent == null || proxyServiceRecordCreate.mServiceInfo == null || (orCreateService = getOrCreateService(proxyServiceRecordCreate)) == null) {
            return 2;
        }
        proxyServiceRecordCreate.mServiceIntent.setExtrasClassLoader(orCreateService.getClassLoader());
        findRecord(proxyServiceRecordCreate.mServiceIntent).setStartId(proxyServiceRecordCreate.mStartId);
        try {
            int iOnStartCommand = orCreateService.onStartCommand(proxyServiceRecordCreate.mServiceIntent, i, proxyServiceRecordCreate.mStartId);
            BlackBoxCore.getBActivityManager().onStartCommand(intent, proxyServiceRecordCreate.mUserId);
            return iOnStartCommand;
        } catch (Throwable th) {
            th.printStackTrace();
            return 2;
        }
    }

    public void onDestroy() {
        if (this.mService.size() > 0) {
            Iterator<ServiceRecord> it = this.mService.values().iterator();
            while (it.hasNext()) {
                try {
                    it.next().getService().onDestroy();
                } catch (Throwable th) {
                    th.printStackTrace();
                }
            }
        }
        this.mService.clear();
    }

    public void onConfigurationChanged(Configuration configuration) {
        if (this.mService.size() > 0) {
            Iterator<ServiceRecord> it = this.mService.values().iterator();
            while (it.hasNext()) {
                try {
                    it.next().getService().onConfigurationChanged(configuration);
                } catch (Throwable th) {
                    th.printStackTrace();
                }
            }
        }
    }

    public void onLowMemory() {
        if (this.mService.size() > 0) {
            Iterator<ServiceRecord> it = this.mService.values().iterator();
            while (it.hasNext()) {
                try {
                    it.next().getService().onLowMemory();
                } catch (Throwable th) {
                    th.printStackTrace();
                }
            }
        }
    }

    public void onTrimMemory(int i) {
        if (this.mService.size() > 0) {
            Iterator<ServiceRecord> it = this.mService.values().iterator();
            while (it.hasNext()) {
                try {
                    it.next().getService().onTrimMemory(i);
                } catch (Throwable th) {
                    th.printStackTrace();
                }
            }
        }
    }

    public boolean onUnbind(Intent intent) {
        Service orCreateService;
        ProxyServiceRecord proxyServiceRecordCreate = ProxyServiceRecord.create(intent);
        if (proxyServiceRecordCreate.mServiceIntent != null && proxyServiceRecordCreate.mServiceInfo != null) {
            Intent intent2 = proxyServiceRecordCreate.mServiceIntent;
            try {
                UnbindRecord unbindRecordOnServiceUnbind = BlackBoxCore.getBActivityManager().onServiceUnbind(intent, BActivityThread.getUserId());
                if (unbindRecordOnServiceUnbind == null || (orCreateService = getOrCreateService(proxyServiceRecordCreate)) == null) {
                    return false;
                }
                proxyServiceRecordCreate.mServiceIntent.setExtrasClassLoader(orCreateService.getClassLoader());
                ServiceRecord serviceRecordFindRecord = findRecord(intent2);
                boolean z = unbindRecordOnServiceUnbind.getStartId() == 0;
                if (z || serviceRecordFindRecord.decreaseConnectionCount(intent2)) {
                    orCreateService.onUnbind(intent2);
                    if (z) {
                        orCreateService.onDestroy();
                        BlackBoxCore.getBActivityManager().onServiceDestroy(intent, BActivityThread.getUserId());
                        this.mService.remove(new Intent.FilterComparison(intent2));
                    }
                    serviceRecordFindRecord.setRebind(true);
                }
            } catch (Throwable th) {
                th.printStackTrace();
            }
        }
        return false;
    }

    public IBinder peekService(Intent intent) {
        ServiceRecord serviceRecordFindRecord = findRecord(intent);
        if (serviceRecordFindRecord == null) {
            return null;
        }
        return serviceRecordFindRecord.getBinder(intent);
    }

    public void stopService(Intent intent) {
        final ServiceRecord serviceRecordFindRecord;
        if (intent == null || (serviceRecordFindRecord = findRecord(intent)) == null || serviceRecordFindRecord.getService() == null) {
            return;
        }
        if (serviceRecordFindRecord.getStartId() > 0) {
            try {
                this.mHandler.post(new Runnable() { // from class: top.niunaijun.blackbox.app.dispatcher.-$$Lambda$AppServiceDispatcher$sxUx-3JjfpWLyCctY9Xo9BOvNos
                    @Override // java.lang.Runnable
                    public final void run() {
                        serviceRecordFindRecord.getService().onDestroy();
                    }
                });
                BlackBoxCore.getBActivityManager().onServiceDestroy(intent, BActivityThread.getUserId());
                this.mService.remove(new Intent.FilterComparison(intent));
            } catch (Throwable th) {
                th.printStackTrace();
            }
        }
    }

    private ServiceRecord findRecord(Intent intent) {
        return this.mService.get(new Intent.FilterComparison(intent));
    }

    private Service getOrCreateService(ProxyServiceRecord proxyServiceRecord) {
        Intent intent = proxyServiceRecord.mServiceIntent;
        ServiceInfo serviceInfo = proxyServiceRecord.mServiceInfo;
        IBinder iBinder = proxyServiceRecord.mToken;
        ServiceRecord serviceRecordFindRecord = findRecord(intent);
        if (serviceRecordFindRecord != null && serviceRecordFindRecord.getService() != null) {
            return serviceRecordFindRecord.getService();
        }
        Service serviceCreateService = BActivityThread.currentActivityThread().createService(serviceInfo, iBinder);
        if (serviceCreateService == null) {
            return null;
        }
        ServiceRecord serviceRecord = new ServiceRecord();
        serviceRecord.setService(serviceCreateService);
        this.mService.put(new Intent.FilterComparison(intent), serviceRecord);
        return serviceCreateService;
    }
}
