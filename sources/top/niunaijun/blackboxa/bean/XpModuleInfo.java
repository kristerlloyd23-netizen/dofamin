package top.niunaijun.blackboxa.bean;

import android.graphics.drawable.Drawable;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: XpModuleInfo.kt */
/* JADX INFO: loaded from: classes2.dex */
@Metadata(bv = {1, 0, 3}, d1 = {"\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0004\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0016\n\u0002\u0010\b\n\u0002\b\u0002\b\u0086\b\u0018\u00002\u00020\u0001B5\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u0012\u0006\u0010\u0006\u001a\u00020\u0003\u0012\u0006\u0010\u0007\u001a\u00020\b\u0012\u0006\u0010\t\u001a\u00020\n¢\u0006\u0002\u0010\u000bJ\t\u0010\u0017\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0018\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0019\u001a\u00020\u0003HÆ\u0003J\t\u0010\u001a\u001a\u00020\u0003HÆ\u0003J\t\u0010\u001b\u001a\u00020\bHÆ\u0003J\t\u0010\u001c\u001a\u00020\nHÆ\u0003JE\u0010\u001d\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u00032\b\b\u0002\u0010\u0006\u001a\u00020\u00032\b\b\u0002\u0010\u0007\u001a\u00020\b2\b\b\u0002\u0010\t\u001a\u00020\nHÆ\u0001J\u0013\u0010\u001e\u001a\u00020\b2\b\u0010\u001f\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010 \u001a\u00020!HÖ\u0001J\t\u0010\"\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\rR\u001a\u0010\u0007\u001a\u00020\bX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u000e\u0010\u000f\"\u0004\b\u0010\u0010\u0011R\u0011\u0010\t\u001a\u00020\n¢\u0006\b\n\u0000\u001a\u0004\b\u0012\u0010\u0013R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0014\u0010\rR\u0011\u0010\u0005\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0015\u0010\rR\u0011\u0010\u0006\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0016\u0010\r¨\u0006#"}, d2 = {"Ltop/niunaijun/blackboxa/bean/XpModuleInfo;", "", "name", "", "desc", "packageName", "version", "enable", "", "icon", "Landroid/graphics/drawable/Drawable;", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLandroid/graphics/drawable/Drawable;)V", "getDesc", "()Ljava/lang/String;", "getEnable", "()Z", "setEnable", "(Z)V", "getIcon", "()Landroid/graphics/drawable/Drawable;", "getName", "getPackageName", "getVersion", "component1", "component2", "component3", "component4", "component5", "component6", "copy", "equals", "other", "hashCode", "", "toString", "app_BlackBox64Release"}, k = 1, mv = {1, 4, 2})
public final /* data */ class XpModuleInfo {
    private final String desc;
    private boolean enable;
    private final Drawable icon;
    private final String name;
    private final String packageName;
    private final String version;

    public static /* synthetic */ XpModuleInfo copy$default(XpModuleInfo xpModuleInfo, String str, String str2, String str3, String str4, boolean z, Drawable drawable, int i, Object obj) {
        if ((i & 1) != 0) {
            str = xpModuleInfo.name;
        }
        if ((i & 2) != 0) {
            str2 = xpModuleInfo.desc;
        }
        String str5 = str2;
        if ((i & 4) != 0) {
            str3 = xpModuleInfo.packageName;
        }
        String str6 = str3;
        if ((i & 8) != 0) {
            str4 = xpModuleInfo.version;
        }
        String str7 = str4;
        if ((i & 16) != 0) {
            z = xpModuleInfo.enable;
        }
        boolean z2 = z;
        if ((i & 32) != 0) {
            drawable = xpModuleInfo.icon;
        }
        return xpModuleInfo.copy(str, str5, str6, str7, z2, drawable);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final String getName() {
        return this.name;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final String getDesc() {
        return this.desc;
    }

    /* JADX INFO: renamed from: component3, reason: from getter */
    public final String getPackageName() {
        return this.packageName;
    }

    /* JADX INFO: renamed from: component4, reason: from getter */
    public final String getVersion() {
        return this.version;
    }

    /* JADX INFO: renamed from: component5, reason: from getter */
    public final boolean getEnable() {
        return this.enable;
    }

    /* JADX INFO: renamed from: component6, reason: from getter */
    public final Drawable getIcon() {
        return this.icon;
    }

    public final XpModuleInfo copy(String name, String desc, String packageName, String version, boolean enable, Drawable icon) {
        Intrinsics.checkNotNullParameter(name, "name");
        Intrinsics.checkNotNullParameter(desc, "desc");
        Intrinsics.checkNotNullParameter(packageName, "packageName");
        Intrinsics.checkNotNullParameter(version, "version");
        Intrinsics.checkNotNullParameter(icon, "icon");
        return new XpModuleInfo(name, desc, packageName, version, enable, icon);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof XpModuleInfo)) {
            return false;
        }
        XpModuleInfo xpModuleInfo = (XpModuleInfo) other;
        return Intrinsics.areEqual(this.name, xpModuleInfo.name) && Intrinsics.areEqual(this.desc, xpModuleInfo.desc) && Intrinsics.areEqual(this.packageName, xpModuleInfo.packageName) && Intrinsics.areEqual(this.version, xpModuleInfo.version) && this.enable == xpModuleInfo.enable && Intrinsics.areEqual(this.icon, xpModuleInfo.icon);
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v10, types: [int] */
    /* JADX WARN: Type inference failed for: r2v10, types: [int] */
    /* JADX WARN: Type inference failed for: r2v12 */
    /* JADX WARN: Type inference failed for: r2v16 */
    public int hashCode() {
        String str = this.name;
        int iHashCode = (str != null ? str.hashCode() : 0) * 31;
        String str2 = this.desc;
        int iHashCode2 = (iHashCode + (str2 != null ? str2.hashCode() : 0)) * 31;
        String str3 = this.packageName;
        int iHashCode3 = (iHashCode2 + (str3 != null ? str3.hashCode() : 0)) * 31;
        String str4 = this.version;
        int iHashCode4 = (iHashCode3 + (str4 != null ? str4.hashCode() : 0)) * 31;
        boolean z = this.enable;
        ?? r2 = z;
        if (z) {
            r2 = 1;
        }
        int i = (iHashCode4 + r2) * 31;
        Drawable drawable = this.icon;
        return i + (drawable != null ? drawable.hashCode() : 0);
    }

    public String toString() {
        return "XpModuleInfo(name=" + this.name + ", desc=" + this.desc + ", packageName=" + this.packageName + ", version=" + this.version + ", enable=" + this.enable + ", icon=" + this.icon + ")";
    }

    public XpModuleInfo(String name, String desc, String packageName, String version, boolean z, Drawable icon) {
        Intrinsics.checkNotNullParameter(name, "name");
        Intrinsics.checkNotNullParameter(desc, "desc");
        Intrinsics.checkNotNullParameter(packageName, "packageName");
        Intrinsics.checkNotNullParameter(version, "version");
        Intrinsics.checkNotNullParameter(icon, "icon");
        this.name = name;
        this.desc = desc;
        this.packageName = packageName;
        this.version = version;
        this.enable = z;
        this.icon = icon;
    }

    public final String getName() {
        return this.name;
    }

    public final String getDesc() {
        return this.desc;
    }

    public final String getPackageName() {
        return this.packageName;
    }

    public final String getVersion() {
        return this.version;
    }

    public final boolean getEnable() {
        return this.enable;
    }

    public final void setEnable(boolean z) {
        this.enable = z;
    }

    public final Drawable getIcon() {
        return this.icon;
    }
}
