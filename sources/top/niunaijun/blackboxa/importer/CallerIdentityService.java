package top.niunaijun.blackboxa.importer;

import android.os.Binder;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Parcel;
import android.util.Log;
import java.lang.reflect.Method;

/* JADX INFO: loaded from: classes3.dex */
public final class CallerIdentityService {
    static final String DESCRIPTOR = "blackbox.internal.CallerIdentity";
    static final int TRANSACTION = 15745865;

    static boolean permitted(int i, int i2, int i3, int i4, boolean z, boolean z2) {
        return i == i2 && i2 >= 10000 && i3 >= 0 && i3 == i4 && z && z2;
    }

    private static int number(Object obj, String str) throws Exception {
        return obj.getClass().getField(str).getInt(obj);
    }

    private static boolean alive(Object obj) throws Exception {
        if (obj == null) {
            return false;
        }
        Object obj2 = obj.getClass().getField("bActivityThread").get(obj);
        return (obj2 instanceof IInterface) && ((IInterface) obj2).asBinder().isBinderAlive();
    }

    /* JADX WARN: Code duplicated, block: B:14:0x0094  */
    public static boolean dispatch(int i, Parcel parcel, Parcel parcel2) throws Exception {
        int iNumber;
        if (i != TRANSACTION) {
            return false;
        }
        parcel.enforceInterface(DESCRIPTOR);
        int i2 = parcel.readInt();
        int callingUid = Binder.getCallingUid();
        int callingPid = Binder.getCallingPid();
        int iIntValue = ((Integer) Class.forName("top.niunaijun.blackbox.BlackBoxCore").getMethod("getHostUid", new Class[0]).invoke(null, new Object[0])).intValue();
        if (callingUid == iIntValue && i2 > 0) {
            Class<?> cls = Class.forName("top.niunaijun.blackbox.core.system.BProcessManagerService");
            Object objInvoke = cls.getMethod("get", new Class[0]).invoke(null, new Object[0]);
            Method method = cls.getMethod("findProcessByPid", Integer.TYPE);
            Object objInvoke2 = method.invoke(objInvoke, Integer.valueOf(callingPid));
            Object objInvoke3 = method.invoke(objInvoke, Integer.valueOf(i2));
            if (objInvoke2 == null || objInvoke3 == null || !permitted(callingUid, iIntValue, number(objInvoke2, "userId"), number(objInvoke3, "userId"), alive(objInvoke2), alive(objInvoke3))) {
                iNumber = -1;
            } else {
                iNumber = number(objInvoke3, "buid");
            }
        } else {
            iNumber = -1;
        }
        Log.d("BBCallerService", "sender=" + i2 + " requester=" + callingPid + " kernel=" + callingUid + " virtual=" + iNumber);
        parcel2.writeNoException();
        parcel2.writeInt(iNumber);
        return true;
    }

    static int lookup(int i) throws Exception {
        Object objInvoke = Class.forName("top.niunaijun.blackbox.fake.frameworks.BActivityManager").getMethod("get", new Class[0]).invoke(null, new Object[0]);
        Method declaredMethod = Class.forName("top.niunaijun.blackbox.fake.frameworks.BlackManager").getDeclaredMethod("getService", new Class[0]);
        declaredMethod.setAccessible(true);
        IBinder iBinderAsBinder = ((IInterface) declaredMethod.invoke(objInvoke, new Object[0])).asBinder();
        Parcel parcelObtain = Parcel.obtain();
        Parcel parcelObtain2 = Parcel.obtain();
        try {
            parcelObtain.writeInterfaceToken(DESCRIPTOR);
            parcelObtain.writeInt(i);
            if (!iBinderAsBinder.transact(TRANSACTION, parcelObtain, parcelObtain2, 0)) {
                return -1;
            }
            parcelObtain2.readException();
            return parcelObtain2.readInt();
        } finally {
            parcelObtain.recycle();
            parcelObtain2.recycle();
        }
    }
}
