package top.niunaijun.blackbox.fake.delegate;

import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.os.IInterface;
import android.util.ArrayMap;
import black.android.app.BRActivityThread;
import black.android.app.BRActivityThreadProviderClientRecordP;
import black.android.app.BRIActivityManagerContentProviderHolder;
import black.android.content.BRContentProviderHolderOreo;
import black.android.providers.BRSettingsContentProviderHolder;
import black.android.providers.BRSettingsGlobal;
import black.android.providers.BRSettingsNameValueCache;
import black.android.providers.BRSettingsNameValueCacheOreo;
import black.android.providers.BRSettingsSecure;
import black.android.providers.BRSettingsSystem;
import java.lang.reflect.Proxy;
import java.util.HashSet;
import java.util.Set;
import top.niunaijun.blackbox.BlackBoxCore;
import top.niunaijun.blackbox.fake.service.context.providers.ContentProviderStub;
import top.niunaijun.blackbox.fake.service.context.providers.SettingsProviderStub;
import top.niunaijun.blackbox.utils.compat.BuildCompat;

/* JADX INFO: loaded from: classes2.dex */
public class ContentProviderDelegate {
    public static final String TAG = "ContentProviderDelegate";
    private static Set<String> sInjected = new HashSet();

    public static void update(Object obj, String str) {
        IInterface iInterfaceProvider;
        IInterface iInterfaceWrapper;
        if (BuildCompat.isOreo()) {
            iInterfaceProvider = BRContentProviderHolderOreo.get(obj).provider();
        } else {
            iInterfaceProvider = BRIActivityManagerContentProviderHolder.get(obj).provider();
        }
        if (iInterfaceProvider instanceof Proxy) {
            return;
        }
        byte b = -1;
        if (str.hashCode() == 1434631203 && str.equals("settings")) {
            b = 0;
        }
        if (b == 0) {
            iInterfaceWrapper = new SettingsProviderStub().wrapper(iInterfaceProvider, BlackBoxCore.getHostPkg());
        } else {
            iInterfaceWrapper = new ContentProviderStub().wrapper(iInterfaceProvider, BlackBoxCore.getHostPkg());
        }
        if (BuildCompat.isOreo()) {
            BRContentProviderHolderOreo.get(obj)._set_provider(iInterfaceWrapper);
        } else {
            BRIActivityManagerContentProviderHolder.get(obj)._set_provider(iInterfaceWrapper);
        }
    }

    public static void init() {
        clearSettingProvider();
        BlackBoxCore.getContext().getContentResolver().call(Uri.parse("content://settings"), "", (String) null, (Bundle) null);
        for (Object obj : ((ArrayMap) BRActivityThread.get(BlackBoxCore.mainThread()).mProviderMap()).values()) {
            String[] strArrMNames = BRActivityThreadProviderClientRecordP.get(obj).mNames();
            if (strArrMNames != null && strArrMNames.length > 0) {
                String str = strArrMNames[0];
                if (!sInjected.contains(str)) {
                    sInjected.add(str);
                    BRActivityThreadProviderClientRecordP.get(obj)._set_mProvider(new ContentProviderStub().wrapper(BRActivityThreadProviderClientRecordP.get(obj).mProvider(), BlackBoxCore.getHostPkg()));
                    BRActivityThreadProviderClientRecordP.get(obj)._set_mNames(new String[]{str});
                }
            }
        }
    }

    public static void clearSettingProvider() {
        Object objSNameValueCache;
        Object objSNameValueCache2 = BRSettingsSystem.get().sNameValueCache();
        if (objSNameValueCache2 != null) {
            clearContentProvider(objSNameValueCache2);
        }
        Object objSNameValueCache3 = BRSettingsSecure.get().sNameValueCache();
        if (objSNameValueCache3 != null) {
            clearContentProvider(objSNameValueCache3);
        }
        if (Build.VERSION.SDK_INT < 17 || BRSettingsGlobal.getRealClass() == null || (objSNameValueCache = BRSettingsGlobal.get().sNameValueCache()) == null) {
            return;
        }
        clearContentProvider(objSNameValueCache);
    }

    private static void clearContentProvider(Object obj) {
        if (BuildCompat.isOreo()) {
            Object objMProviderHolder = BRSettingsNameValueCacheOreo.get(obj).mProviderHolder();
            if (objMProviderHolder != null) {
                BRSettingsContentProviderHolder.get(objMProviderHolder)._set_mContentProvider(null);
                return;
            }
            return;
        }
        BRSettingsNameValueCache.get(obj)._set_mContentProvider(null);
    }
}
