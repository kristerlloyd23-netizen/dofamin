package top.niunaijun.blackboxa.bean;

import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: GmsBean.kt */
/* JADX INFO: loaded from: classes2.dex */
@Metadata(bv = {1, 0, 3}, d1 = {"\u0000\u001e\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0011\b\u0086\b\u0018\u00002\u00020\u0001B\u001d\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007¢\u0006\u0002\u0010\bJ\t\u0010\u0010\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0011\u001a\u00020\u0005HÆ\u0003J\t\u0010\u0012\u001a\u00020\u0007HÆ\u0003J'\u0010\u0013\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00052\b\b\u0002\u0010\u0006\u001a\u00020\u0007HÆ\u0001J\u0013\u0010\u0014\u001a\u00020\u00072\b\u0010\u0015\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0016\u001a\u00020\u0003HÖ\u0001J\t\u0010\u0017\u001a\u00020\u0005HÖ\u0001R\u001a\u0010\u0006\u001a\u00020\u0007X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0006\u0010\t\"\u0004\b\n\u0010\u000bR\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\rR\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\u000f¨\u0006\u0018"}, d2 = {"Ltop/niunaijun/blackboxa/bean/GmsBean;", "", "userID", "", "userName", "", "isInstalledGms", "", "(ILjava/lang/String;Z)V", "()Z", "setInstalledGms", "(Z)V", "getUserID", "()I", "getUserName", "()Ljava/lang/String;", "component1", "component2", "component3", "copy", "equals", "other", "hashCode", "toString", "app_BlackBox64Release"}, k = 1, mv = {1, 4, 2})
public final /* data */ class GmsBean {
    private boolean isInstalledGms;
    private final int userID;
    private final String userName;

    public static /* synthetic */ GmsBean copy$default(GmsBean gmsBean, int i, String str, boolean z, int i2, Object obj) {
        if ((i2 & 1) != 0) {
            i = gmsBean.userID;
        }
        if ((i2 & 2) != 0) {
            str = gmsBean.userName;
        }
        if ((i2 & 4) != 0) {
            z = gmsBean.isInstalledGms;
        }
        return gmsBean.copy(i, str, z);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final int getUserID() {
        return this.userID;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final String getUserName() {
        return this.userName;
    }

    /* JADX INFO: renamed from: component3, reason: from getter */
    public final boolean getIsInstalledGms() {
        return this.isInstalledGms;
    }

    public final GmsBean copy(int userID, String userName, boolean isInstalledGms) {
        Intrinsics.checkNotNullParameter(userName, "userName");
        return new GmsBean(userID, userName, isInstalledGms);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof GmsBean)) {
            return false;
        }
        GmsBean gmsBean = (GmsBean) other;
        return this.userID == gmsBean.userID && Intrinsics.areEqual(this.userName, gmsBean.userName) && this.isInstalledGms == gmsBean.isInstalledGms;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v4, types: [int] */
    /* JADX WARN: Type inference failed for: r1v4, types: [int] */
    /* JADX WARN: Type inference failed for: r1v5 */
    /* JADX WARN: Type inference failed for: r1v7 */
    public int hashCode() {
        int i = this.userID * 31;
        String str = this.userName;
        int iHashCode = (i + (str != null ? str.hashCode() : 0)) * 31;
        boolean z = this.isInstalledGms;
        ?? r1 = z;
        if (z) {
            r1 = 1;
        }
        return iHashCode + r1;
    }

    public String toString() {
        return "GmsBean(userID=" + this.userID + ", userName=" + this.userName + ", isInstalledGms=" + this.isInstalledGms + ")";
    }

    public GmsBean(int i, String userName, boolean z) {
        Intrinsics.checkNotNullParameter(userName, "userName");
        this.userID = i;
        this.userName = userName;
        this.isInstalledGms = z;
    }

    public final int getUserID() {
        return this.userID;
    }

    public final String getUserName() {
        return this.userName;
    }

    public final boolean isInstalledGms() {
        return this.isInstalledGms;
    }

    public final void setInstalledGms(boolean z) {
        this.isInstalledGms = z;
    }
}
