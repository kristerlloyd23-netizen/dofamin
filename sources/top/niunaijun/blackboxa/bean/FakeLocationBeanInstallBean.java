package top.niunaijun.blackboxa.bean;

import androidx.core.app.NotificationCompat;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: FakeLocationBean.kt */
/* JADX INFO: loaded from: classes2.dex */
@Metadata(bv = {1, 0, 3}, d1 = {"\u0000\u001e\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0010\b\u0086\b\u0018\u00002\u00020\u0001B\u001d\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007¢\u0006\u0002\u0010\bJ\t\u0010\u000f\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0010\u001a\u00020\u0005HÆ\u0003J\t\u0010\u0011\u001a\u00020\u0007HÆ\u0003J'\u0010\u0012\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00052\b\b\u0002\u0010\u0006\u001a\u00020\u0007HÆ\u0001J\u0013\u0010\u0013\u001a\u00020\u00052\b\u0010\u0014\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0015\u001a\u00020\u0003HÖ\u0001J\t\u0010\u0016\u001a\u00020\u0007HÖ\u0001R\u0011\u0010\u0006\u001a\u00020\u0007¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\nR\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\fR\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\u000e¨\u0006\u0017"}, d2 = {"Ltop/niunaijun/blackboxa/bean/FakeLocationBeanInstallBean;", "", "userID", "", "success", "", NotificationCompat.CATEGORY_MESSAGE, "", "(IZLjava/lang/String;)V", "getMsg", "()Ljava/lang/String;", "getSuccess", "()Z", "getUserID", "()I", "component1", "component2", "component3", "copy", "equals", "other", "hashCode", "toString", "app_BlackBox64Release"}, k = 1, mv = {1, 4, 2})
public final /* data */ class FakeLocationBeanInstallBean {
    private final String msg;
    private final boolean success;
    private final int userID;

    public static /* synthetic */ FakeLocationBeanInstallBean copy$default(FakeLocationBeanInstallBean fakeLocationBeanInstallBean, int i, boolean z, String str, int i2, Object obj) {
        if ((i2 & 1) != 0) {
            i = fakeLocationBeanInstallBean.userID;
        }
        if ((i2 & 2) != 0) {
            z = fakeLocationBeanInstallBean.success;
        }
        if ((i2 & 4) != 0) {
            str = fakeLocationBeanInstallBean.msg;
        }
        return fakeLocationBeanInstallBean.copy(i, z, str);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final int getUserID() {
        return this.userID;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final boolean getSuccess() {
        return this.success;
    }

    /* JADX INFO: renamed from: component3, reason: from getter */
    public final String getMsg() {
        return this.msg;
    }

    public final FakeLocationBeanInstallBean copy(int userID, boolean success, String msg) {
        Intrinsics.checkNotNullParameter(msg, "msg");
        return new FakeLocationBeanInstallBean(userID, success, msg);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof FakeLocationBeanInstallBean)) {
            return false;
        }
        FakeLocationBeanInstallBean fakeLocationBeanInstallBean = (FakeLocationBeanInstallBean) other;
        return this.userID == fakeLocationBeanInstallBean.userID && this.success == fakeLocationBeanInstallBean.success && Intrinsics.areEqual(this.msg, fakeLocationBeanInstallBean.msg);
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v2, types: [int] */
    /* JADX WARN: Type inference failed for: r1v1, types: [int] */
    /* JADX WARN: Type inference failed for: r1v6 */
    /* JADX WARN: Type inference failed for: r1v7 */
    public int hashCode() {
        int i = this.userID * 31;
        boolean z = this.success;
        ?? r1 = z;
        if (z) {
            r1 = 1;
        }
        int i2 = (i + r1) * 31;
        String str = this.msg;
        return i2 + (str != null ? str.hashCode() : 0);
    }

    public String toString() {
        return "FakeLocationBeanInstallBean(userID=" + this.userID + ", success=" + this.success + ", msg=" + this.msg + ")";
    }

    public FakeLocationBeanInstallBean(int i, boolean z, String msg) {
        Intrinsics.checkNotNullParameter(msg, "msg");
        this.userID = i;
        this.success = z;
        this.msg = msg;
    }

    public final String getMsg() {
        return this.msg;
    }

    public final boolean getSuccess() {
        return this.success;
    }

    public final int getUserID() {
        return this.userID;
    }
}
