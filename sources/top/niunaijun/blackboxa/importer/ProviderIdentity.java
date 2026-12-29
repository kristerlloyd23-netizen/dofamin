package top.niunaijun.blackboxa.importer;

import java.lang.reflect.Field;

/* JADX INFO: loaded from: classes3.dex */
public final class ProviderIdentity {
    public static Object copy(Object obj, String str) throws Exception {
        if (obj == null) {
            return null;
        }
        Class<?> cls = Class.forName("top.niunaijun.blackbox.BlackBoxCore");
        String str2 = (String) cls.getMethod("getHostPkg", new Class[0]).invoke(null, new Object[0]);
        int iIntValue = ((Integer) cls.getMethod("getHostUid", new Class[0]).invoke(null, new Object[0])).intValue();
        Class<?> cls2 = Class.forName("android.content.AttributionSource$Builder");
        Object objNewInstance = cls2.getConstructor(obj.getClass()).newInstance(obj);
        cls2.getMethod("setPackageName", String.class).invoke(objNewInstance, str2);
        Object objInvoke = cls2.getMethod("build", new Class[0]).invoke(objNewInstance, new Object[0]);
        Field declaredField = obj.getClass().getDeclaredField("mAttributionSourceState");
        declaredField.setAccessible(true);
        Object obj2 = declaredField.get(objInvoke);
        obj2.getClass().getField("uid").setInt(obj2, iIntValue);
        return objInvoke;
    }
}
