package top.niunaijun.blackbox.core.system.pm.installer;

import java.io.File;
import java.io.IOException;
import top.niunaijun.blackbox.core.env.BEnvironment;
import top.niunaijun.blackbox.core.system.pm.BPackageSettings;
import top.niunaijun.blackbox.entity.pm.InstallOption;
import top.niunaijun.blackbox.utils.FileUtils;
import top.niunaijun.blackbox.utils.NativeUtils;
import top.niunaijun.blackboxa.importer.SplitSupport;

/* JADX INFO: loaded from: classes2.dex */
public class CopyExecutor implements Executor {
    @Override // top.niunaijun.blackbox.core.system.pm.installer.Executor
    public int exec(BPackageSettings bPackageSettings, InstallOption installOption, int i) throws Throwable {
        try {
            if (!installOption.isFlag(1)) {
                NativeUtils.copyNativeLib(new File(bPackageSettings.pkg.baseCodePath), BEnvironment.getAppLibDir(bPackageSettings.pkg.packageName));
            }
            if (installOption.isFlag(2)) {
                File file = new File(bPackageSettings.pkg.baseCodePath);
                File baseApkDir = BEnvironment.getBaseApkDir(bPackageSettings.pkg.packageName);
                try {
                    if (!installOption.isFlag(8) || !FileUtils.renameTo(file, baseApkDir)) {
                        FileUtils.copyFile(file, baseApkDir);
                    }
                    bPackageSettings.pkg.baseCodePath = baseApkDir.getAbsolutePath();
                } catch (IOException e) {
                    e.printStackTrace();
                    return -1;
                }
            } else {
                installOption.isFlag(1);
            }
            return SplitSupport.copy(bPackageSettings);
        } catch (Exception e2) {
            e2.printStackTrace();
            return -1;
        }
    }
}
