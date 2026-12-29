package top.niunaijun.blackboxa.importer;

import android.content.Intent;
import android.content.pm.ActivityInfo;
import android.os.IBinder;
import java.lang.reflect.Field;
import java.util.Collections;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public final class TransactionCompat {
    public static void updateLaunch(Object obj, Intent intent, ActivityInfo activityInfo) {
        if (obj == null || !obj.getClass().getName().equals("android.app.servertransaction.LaunchActivityItem")) {
            return;
        }
        try {
            Field declaredField = obj.getClass().getDeclaredField("mIntent");
            declaredField.setAccessible(true);
            declaredField.set(obj, intent);
            Field declaredField2 = obj.getClass().getDeclaredField("mInfo");
            declaredField2.setAccessible(true);
            declaredField2.set(obj, activityInfo);
        } catch (Exception e) {
            throw new IllegalStateException("Cannot update launch transaction", e);
        }
    }

    static Object field(Object obj, String str) {
        if (obj == null) {
            return null;
        }
        for (Class<?> superclass = obj.getClass(); superclass != null; superclass = superclass.getSuperclass()) {
            try {
                Field declaredField = superclass.getDeclaredField(str);
                declaredField.setAccessible(true);
                return declaredField.get(obj);
            } catch (NoSuchFieldException e) {
            } catch (Exception e2) {
                return null;
            }
        }
        return null;
    }

    public static List<?> items(Object obj) {
        Object objField = field(obj, "mTransactionItems");
        if (objField instanceof List) {
            return (List) objField;
        }
        Object objField2 = field(obj, "mActivityCallbacks");
        return objField2 instanceof List ? (List) objField2 : Collections.emptyList();
    }

    public static Object launch(Object obj) {
        for (Object obj2 : items(obj)) {
            if (obj2 != null && obj2.getClass().getName().equals("android.app.servertransaction.LaunchActivityItem")) {
                return obj2;
            }
        }
        return null;
    }

    public static IBinder token(Object obj, Object obj2) {
        Object objField = field(obj, "mActivityToken");
        if (!(objField instanceof IBinder)) {
            objField = field(obj2, "mActivityToken");
        }
        if (objField instanceof IBinder) {
            return (IBinder) objField;
        }
        return null;
    }
}
