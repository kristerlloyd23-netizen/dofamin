package top.niunaijun.blackboxa.bean;

import android.graphics.drawable.Drawable;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: InstalledAppBean.kt */
/* JADX INFO: loaded from: classes2.dex */
@Metadata(bv = {1, 0, 3}, d1 = {"\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u000b\n\u0002\b\u0011\n\u0002\u0010\b\n\u0002\b\u0002\b\u0086\b\u0018\u00002\u00020\u0001B-\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0003\u0012\u0006\u0010\u0007\u001a\u00020\u0003\u0012\u0006\u0010\b\u001a\u00020\t¢\u0006\u0002\u0010\nJ\t\u0010\u0012\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0013\u001a\u00020\u0005HÆ\u0003J\t\u0010\u0014\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0015\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0016\u001a\u00020\tHÆ\u0003J;\u0010\u0017\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00052\b\b\u0002\u0010\u0006\u001a\u00020\u00032\b\b\u0002\u0010\u0007\u001a\u00020\u00032\b\b\u0002\u0010\b\u001a\u00020\tHÆ\u0001J\u0013\u0010\u0018\u001a\u00020\t2\b\u0010\u0019\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u001a\u001a\u00020\u001bHÖ\u0001J\t\u0010\u001c\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\fR\u0011\u0010\b\u001a\u00020\t¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\rR\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\u000fR\u0011\u0010\u0006\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\u000fR\u0011\u0010\u0007\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\u000f¨\u0006\u001d"}, d2 = {"Ltop/niunaijun/blackboxa/bean/InstalledAppBean;", "", "name", "", "icon", "Landroid/graphics/drawable/Drawable;", "packageName", "sourceDir", "isInstall", "", "(Ljava/lang/String;Landroid/graphics/drawable/Drawable;Ljava/lang/String;Ljava/lang/String;Z)V", "getIcon", "()Landroid/graphics/drawable/Drawable;", "()Z", "getName", "()Ljava/lang/String;", "getPackageName", "getSourceDir", "component1", "component2", "component3", "component4", "component5", "copy", "equals", "other", "hashCode", "", "toString", "app_BlackBox64Release"}, k = 1, mv = {1, 4, 2})
public final /* data */ class InstalledAppBean {
    private final Drawable icon;
    private final boolean isInstall;
    private final String name;
    private final String packageName;
    private final String sourceDir;

    public static /* synthetic */ InstalledAppBean copy$default(InstalledAppBean installedAppBean, String str, Drawable drawable, String str2, String str3, boolean z, int i, Object obj) {
        if ((i & 1) != 0) {
            str = installedAppBean.name;
        }
        if ((i & 2) != 0) {
            drawable = installedAppBean.icon;
        }
        Drawable drawable2 = drawable;
        if ((i & 4) != 0) {
            str2 = installedAppBean.packageName;
        }
        String str4 = str2;
        if ((i & 8) != 0) {
            str3 = installedAppBean.sourceDir;
        }
        String str5 = str3;
        if ((i & 16) != 0) {
            z = installedAppBean.isInstall;
        }
        return installedAppBean.copy(str, drawable2, str4, str5, z);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final String getName() {
        return this.name;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final Drawable getIcon() {
        return this.icon;
    }

    /* JADX INFO: renamed from: component3, reason: from getter */
    public final String getPackageName() {
        return this.packageName;
    }

    /* JADX INFO: renamed from: component4, reason: from getter */
    public final String getSourceDir() {
        return this.sourceDir;
    }

    /* JADX INFO: renamed from: component5, reason: from getter */
    public final boolean getIsInstall() {
        return this.isInstall;
    }

    public final InstalledAppBean copy(String name, Drawable icon, String packageName, String sourceDir, boolean isInstall) {
        Intrinsics.checkNotNullParameter(name, "name");
        Intrinsics.checkNotNullParameter(icon, "icon");
        Intrinsics.checkNotNullParameter(packageName, "packageName");
        Intrinsics.checkNotNullParameter(sourceDir, "sourceDir");
        return new InstalledAppBean(name, icon, packageName, sourceDir, isInstall);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof InstalledAppBean)) {
            return false;
        }
        InstalledAppBean installedAppBean = (InstalledAppBean) other;
        return Intrinsics.areEqual(this.name, installedAppBean.name) && Intrinsics.areEqual(this.icon, installedAppBean.icon) && Intrinsics.areEqual(this.packageName, installedAppBean.packageName) && Intrinsics.areEqual(this.sourceDir, installedAppBean.sourceDir) && this.isInstall == installedAppBean.isInstall;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v10, types: [int] */
    /* JADX WARN: Type inference failed for: r1v3, types: [int] */
    /* JADX WARN: Type inference failed for: r1v4 */
    /* JADX WARN: Type inference failed for: r1v6 */
    public int hashCode() {
        String str = this.name;
        int iHashCode = (str != null ? str.hashCode() : 0) * 31;
        Drawable drawable = this.icon;
        int iHashCode2 = (iHashCode + (drawable != null ? drawable.hashCode() : 0)) * 31;
        String str2 = this.packageName;
        int iHashCode3 = (iHashCode2 + (str2 != null ? str2.hashCode() : 0)) * 31;
        String str3 = this.sourceDir;
        int iHashCode4 = (iHashCode3 + (str3 != null ? str3.hashCode() : 0)) * 31;
        boolean z = this.isInstall;
        ?? r1 = z;
        if (z) {
            r1 = 1;
        }
        return iHashCode4 + r1;
    }

    public String toString() {
        return "InstalledAppBean(name=" + this.name + ", icon=" + this.icon + ", packageName=" + this.packageName + ", sourceDir=" + this.sourceDir + ", isInstall=" + this.isInstall + ")";
    }

    public InstalledAppBean(String name, Drawable icon, String packageName, String sourceDir, boolean z) {
        Intrinsics.checkNotNullParameter(name, "name");
        Intrinsics.checkNotNullParameter(icon, "icon");
        Intrinsics.checkNotNullParameter(packageName, "packageName");
        Intrinsics.checkNotNullParameter(sourceDir, "sourceDir");
        this.name = name;
        this.icon = icon;
        this.packageName = packageName;
        this.sourceDir = sourceDir;
        this.isInstall = z;
    }

    public final Drawable getIcon() {
        return this.icon;
    }

    public final String getName() {
        return this.name;
    }

    public final String getPackageName() {
        return this.packageName;
    }

    public final String getSourceDir() {
        return this.sourceDir;
    }

    public final boolean isInstall() {
        return this.isInstall;
    }
}
