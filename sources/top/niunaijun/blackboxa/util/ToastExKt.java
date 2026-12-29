package top.niunaijun.blackboxa.util;

import android.content.Context;
import android.widget.Toast;
import androidx.core.app.NotificationCompat;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;
import top.niunaijun.blackboxa.app.App;

/* JADX INFO: compiled from: ToastEx.kt */
/* JADX INFO: loaded from: classes2.dex */
@Metadata(bv = {1, 0, 3}, d1 = {"\u0000 \n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0002\u0018\u0002\n\u0000\u001a\u0010\u0010\u0006\u001a\u00020\u00072\b\b\u0001\u0010\b\u001a\u00020\t\u001a\u000e\u0010\u0006\u001a\u00020\u00072\u0006\u0010\n\u001a\u00020\u000b\u001a\u0012\u0010\u0006\u001a\u00020\u0007*\u00020\f2\u0006\u0010\n\u001a\u00020\u000b\"\u001c\u0010\u0000\u001a\u0004\u0018\u00010\u0001X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0002\u0010\u0003\"\u0004\b\u0004\u0010\u0005¨\u0006\r"}, d2 = {"toastImpl", "Landroid/widget/Toast;", "getToastImpl", "()Landroid/widget/Toast;", "setToastImpl", "(Landroid/widget/Toast;)V", "toast", "", "msgID", "", NotificationCompat.CATEGORY_MESSAGE, "", "Landroid/content/Context;", "app_BlackBox64Release"}, k = 2, mv = {1, 4, 2})
public final class ToastExKt {
    private static Toast toastImpl;

    public static final Toast getToastImpl() {
        return toastImpl;
    }

    public static final void setToastImpl(Toast toast) {
        toastImpl = toast;
    }

    public static final void toast(Context toast, String msg) {
        Intrinsics.checkNotNullParameter(toast, "$this$toast");
        Intrinsics.checkNotNullParameter(msg, "msg");
        Toast toast2 = toastImpl;
        if (toast2 != null) {
            toast2.cancel();
        }
        Toast toastMakeText = Toast.makeText(toast, msg, 0);
        toastImpl = toastMakeText;
        if (toastMakeText != null) {
            toastMakeText.show();
        }
    }

    public static final void toast(String msg) {
        Intrinsics.checkNotNullParameter(msg, "msg");
        toast(App.INSTANCE.getContext(), msg);
    }

    public static final void toast(int i) {
        toast(ResUtilKt.getString(i, new String[0]));
    }
}
