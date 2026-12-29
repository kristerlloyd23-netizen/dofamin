package android.app;

import android.content.SharedPreferences;
import android.content.pm.ApplicationInfo;
import android.content.res.CompatibilityInfo;
import android.content.res.Resources;
import black.android.app.BRActivityThread;
import de.robv.android.xposed.XSharedPreferences;
import de.robv.android.xposed.XposedBridge;
import de.robv.android.xposed.XposedHelpers;
import java.lang.ref.WeakReference;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public final class AndroidAppHelper {
    private static final Class<?> CLASS_RESOURCES_KEY = XposedHelpers.findClass("android.content.res.ResourcesKey", null);

    private AndroidAppHelper() {
    }

    private static Map<Object, WeakReference> getResourcesMap(Object obj) {
        return (Map) XposedHelpers.getObjectField(XposedHelpers.getObjectField(obj, "mResourcesManager"), "mResourceImpls");
    }

    public static void addActiveResource(String str, float f, boolean z, Resources resources) {
        addActiveResource(str, resources);
    }

    public static void addActiveResource(String str, Resources resources) {
        Object objCurrentActivityThread = BRActivityThread.get().currentActivityThread();
        if (objCurrentActivityThread == null) {
            return;
        }
        CompatibilityInfo compatibilityInfo = (CompatibilityInfo) XposedHelpers.newInstance(CompatibilityInfo.class, new Object[0]);
        XposedHelpers.setFloatField(compatibilityInfo, "applicationScale", resources.hashCode());
        try {
            getResourcesMap(objCurrentActivityThread).put(XposedHelpers.newInstance(CLASS_RESOURCES_KEY, str, null, null, null, 0, null, compatibilityInfo), new WeakReference(XposedHelpers.getObjectField(resources, "mResourcesImpl")));
        } catch (Throwable th) {
            XposedBridge.log(th);
        }
    }

    public static String currentProcessName() {
        String strCurrentPackageName = BRActivityThread.get().currentPackageName();
        return strCurrentPackageName == null ? "android" : strCurrentPackageName;
    }

    public static ApplicationInfo currentApplicationInfo() {
        Object objectField;
        Object objCurrentActivityThread = BRActivityThread.get().currentActivityThread();
        if (objCurrentActivityThread == null || (objectField = XposedHelpers.getObjectField(objCurrentActivityThread, "mBoundApplication")) == null) {
            return null;
        }
        return (ApplicationInfo) XposedHelpers.getObjectField(objectField, "appInfo");
    }

    public static String currentPackageName() {
        ApplicationInfo applicationInfoCurrentApplicationInfo = currentApplicationInfo();
        return applicationInfoCurrentApplicationInfo != null ? applicationInfoCurrentApplicationInfo.packageName : "android";
    }

    public static Application currentApplication() {
        return BRActivityThread.get().currentApplication();
    }

    @Deprecated
    public static SharedPreferences getSharedPreferencesForPackage(String str, String str2, int i) {
        return new XSharedPreferences(str, str2);
    }

    @Deprecated
    public static SharedPreferences getDefaultSharedPreferencesForPackage(String str) {
        return new XSharedPreferences(str);
    }

    @Deprecated
    public static void reloadSharedPreferencesIfNeeded(SharedPreferences sharedPreferences) {
        if (sharedPreferences instanceof XSharedPreferences) {
            ((XSharedPreferences) sharedPreferences).reload();
        }
    }
}
