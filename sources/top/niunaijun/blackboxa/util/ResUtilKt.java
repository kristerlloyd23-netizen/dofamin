package top.niunaijun.blackboxa.util;

import java.util.Arrays;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;
import top.niunaijun.blackboxa.app.App;

/* JADX INFO: compiled from: ResUtil.kt */
/* JADX INFO: loaded from: classes2.dex */
@Metadata(bv = {1, 0, 3}, d1 = {"\u0000\u0016\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u0011\n\u0002\b\u0002\u001a)\u0010\u0000\u001a\u00020\u00012\b\b\u0001\u0010\u0002\u001a\u00020\u00032\u0012\u0010\u0004\u001a\n\u0012\u0006\b\u0001\u0012\u00020\u00010\u0005\"\u00020\u0001¢\u0006\u0002\u0010\u0006¨\u0006\u0007"}, d2 = {"getString", "", "id", "", "arg", "", "(I[Ljava/lang/String;)Ljava/lang/String;", "app_BlackBox64Release"}, k = 2, mv = {1, 4, 2})
public final class ResUtilKt {
    public static final String getString(int i, String... arg) {
        Intrinsics.checkNotNullParameter(arg, "arg");
        if (arg.length == 0) {
            String string = App.INSTANCE.getContext().getString(i);
            Intrinsics.checkNotNullExpressionValue(string, "App.getContext().getString(id)");
            return string;
        }
        String string2 = App.INSTANCE.getContext().getString(i, Arrays.copyOf(arg, arg.length));
        Intrinsics.checkNotNullExpressionValue(string2, "App.getContext().getString(id,*arg)");
        return string2;
    }
}
