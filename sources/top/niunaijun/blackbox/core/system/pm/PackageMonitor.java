package top.niunaijun.blackbox.core.system.pm;

/* JADX INFO: loaded from: classes2.dex */
public interface PackageMonitor {
    void onPackageInstalled(String str, int i);

    void onPackageUninstalled(String str, boolean z, int i);
}
