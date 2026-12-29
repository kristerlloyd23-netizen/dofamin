package top.niunaijun.blackbox.core.system.pm;

import android.content.pm.ApplicationInfo;
import android.os.Parcel;
import androidx.core.util.AtomicFile;
import java.io.File;
import java.io.FileOutputStream;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import top.niunaijun.blackbox.core.env.BEnvironment;
import top.niunaijun.blackbox.core.system.ISystemService;
import top.niunaijun.blackbox.entity.pm.InstalledModule;
import top.niunaijun.blackbox.entity.pm.XposedConfig;
import top.niunaijun.blackbox.utils.CloseUtils;
import top.niunaijun.blackbox.utils.FileUtils;
import top.niunaijun.blackbox.utils.compat.XposedParserCompat;

/* JADX INFO: loaded from: classes2.dex */
public class BXposedManagerService extends IBXposedManagerService.Stub implements ISystemService, PackageMonitor {
    private static final BXposedManagerService sService = new BXposedManagerService();
    private BPackageManagerService mPms;
    private XposedConfig mXposedConfig;
    private final Object mLock = new Object();
    private final Map<String, InstalledModule> mCacheModule = new HashMap();

    public static BXposedManagerService get() {
        return sService;
    }

    @Override // top.niunaijun.blackbox.core.system.ISystemService
    public void systemReady() {
        loadModuleStateLr();
        BPackageManagerService bPackageManagerService = BPackageManagerService.get();
        this.mPms = bPackageManagerService;
        bPackageManagerService.addPackageMonitor(this);
    }

    @Override // top.niunaijun.blackbox.core.system.pm.IBXposedManagerService
    public boolean isXPEnable() {
        boolean z;
        synchronized (this.mLock) {
            z = this.mXposedConfig.enable;
        }
        return z;
    }

    @Override // top.niunaijun.blackbox.core.system.pm.IBXposedManagerService
    public void setXPEnable(boolean z) {
        synchronized (this.mLock) {
            this.mXposedConfig.enable = z;
            saveModuleStateLw();
        }
    }

    @Override // top.niunaijun.blackbox.core.system.pm.IBXposedManagerService
    public boolean isModuleEnable(String str) {
        boolean z;
        synchronized (this.mLock) {
            Boolean bool = this.mXposedConfig.moduleState.get(str);
            z = bool != null && bool.booleanValue();
        }
        return z;
    }

    @Override // top.niunaijun.blackbox.core.system.pm.IBXposedManagerService
    public void setModuleEnable(String str, boolean z) {
        synchronized (this.mLock) {
            if (this.mPms.isInstalled(str, -4)) {
                this.mXposedConfig.moduleState.put(str, Boolean.valueOf(z));
                saveModuleStateLw();
            }
        }
    }

    @Override // top.niunaijun.blackbox.core.system.pm.IBXposedManagerService
    public List<InstalledModule> getInstalledModules() {
        ArrayList<InstalledModule> arrayList;
        InstalledModule module;
        List<ApplicationInfo> installedApplications = this.mPms.getInstalledApplications(128, -4);
        synchronized (this.mCacheModule) {
            for (ApplicationInfo applicationInfo : installedApplications) {
                if (!this.mCacheModule.containsKey(applicationInfo.packageName) && (module = XposedParserCompat.parseModule(applicationInfo)) != null) {
                    this.mCacheModule.put(applicationInfo.packageName, module);
                }
            }
            arrayList = new ArrayList(this.mCacheModule.values());
            for (InstalledModule installedModule : arrayList) {
                installedModule.enable = isModuleEnable(installedModule.packageName);
            }
        }
        return arrayList;
    }

    private void loadModuleStateLr() {
        File xPModuleConf = BEnvironment.getXPModuleConf();
        if (!xPModuleConf.exists()) {
            this.mXposedConfig = new XposedConfig();
            saveModuleStateLw();
            return;
        }
        Parcel toParcel = null;
        try {
            toParcel = FileUtils.readToParcel(xPModuleConf);
            this.mXposedConfig = new XposedConfig(toParcel);
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            if (toParcel != null) {
                toParcel.recycle();
            }
        }
    }

    private void saveModuleStateLw() {
        Parcel parcelObtain = Parcel.obtain();
        AtomicFile atomicFile = new AtomicFile(BEnvironment.getXPModuleConf());
        FileOutputStream fileOutputStreamStartWrite = null;
        try {
            try {
                this.mXposedConfig.writeToParcel(parcelObtain, 0);
                parcelObtain.setDataPosition(0);
                fileOutputStreamStartWrite = atomicFile.startWrite();
                FileUtils.writeParcelToOutput(parcelObtain, fileOutputStreamStartWrite);
                atomicFile.finishWrite(fileOutputStreamStartWrite);
                parcelObtain.recycle();
                CloseUtils.close(fileOutputStreamStartWrite);
            } catch (Exception unused) {
                atomicFile.failWrite(fileOutputStreamStartWrite);
                parcelObtain.recycle();
                CloseUtils.close(fileOutputStreamStartWrite);
            }
        } catch (Throwable th) {
            parcelObtain.recycle();
            CloseUtils.close(fileOutputStreamStartWrite);
            throw th;
        }
    }

    @Override // top.niunaijun.blackbox.core.system.pm.PackageMonitor
    public void onPackageUninstalled(String str, boolean z, int i) {
        if (i == -4 || i == -1) {
            synchronized (this.mCacheModule) {
                this.mCacheModule.remove(str);
            }
            synchronized (this.mLock) {
                this.mXposedConfig.moduleState.remove(str);
                saveModuleStateLw();
            }
        }
    }

    @Override // top.niunaijun.blackbox.core.system.pm.PackageMonitor
    public void onPackageInstalled(String str, int i) {
        if (i == -4 || i == -1) {
            synchronized (this.mCacheModule) {
                this.mCacheModule.remove(str);
            }
            synchronized (this.mLock) {
                this.mXposedConfig.moduleState.put(str, false);
                saveModuleStateLw();
            }
        }
    }
}
