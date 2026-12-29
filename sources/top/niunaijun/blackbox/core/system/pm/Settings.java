package top.niunaijun.blackbox.core.system.pm;

import android.content.pm.PackageInfo;
import android.content.pm.PackageParser;
import android.os.Parcel;
import android.util.ArrayMap;
import android.util.AtomicFile;
import java.io.File;
import java.io.FileOutputStream;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Map;
import java.util.Set;
import top.niunaijun.blackbox.BlackBoxCore;
import top.niunaijun.blackbox.core.env.BEnvironment;
import top.niunaijun.blackbox.core.system.BProcessManagerService;
import top.niunaijun.blackbox.entity.pm.InstallOption;
import top.niunaijun.blackbox.utils.FileUtils;
import top.niunaijun.blackbox.utils.Slog;
import top.niunaijun.blackbox.utils.compat.PackageParserCompat;

/* JADX INFO: loaded from: classes2.dex */
class Settings {
    public static final String TAG = "Settings";
    final ArrayMap<String, BPackageSettings> mPackages = new ArrayMap<>();
    private final Map<String, Integer> mAppIds = new HashMap();
    private final Map<String, SharedUserSetting> mSharedUsers = SharedUserSetting.sSharedUsers;
    private int mCurrUid = 0;

    public Settings() {
        synchronized (this.mPackages) {
            loadUidLP();
            SharedUserSetting.loadSharedUsers();
        }
    }

    BPackageSettings getPackageLPw(String str, PackageParser.Package r5, InstallOption installOption) {
        BPackageSettings bPackageSettings = new BPackageSettings();
        bPackageSettings.pkg = new BPackage(r5);
        bPackageSettings.pkg.installOption = installOption;
        bPackageSettings.installOption = installOption;
        bPackageSettings.pkg.mExtras = bPackageSettings;
        bPackageSettings.pkg.applicationInfo = PackageManagerCompat.generateApplicationInfo(bPackageSettings.pkg, 0, BPackageUserState.create(), 0);
        synchronized (this.mPackages) {
            BPackageSettings bPackageSettings2 = this.mPackages.get(str);
            if (bPackageSettings2 != null) {
                bPackageSettings.appId = bPackageSettings2.appId;
                bPackageSettings.userState = bPackageSettings2.userState;
            } else if (!registerAppIdLPw(bPackageSettings)) {
                throw new RuntimeException("registerAppIdLPw err.");
            }
        }
        return bPackageSettings;
    }

    boolean registerAppIdLPw(BPackageSettings bPackageSettings) {
        SharedUserSetting sharedUserSetting;
        String str = bPackageSettings.pkg.mSharedUserId;
        if (str != null) {
            sharedUserSetting = this.mSharedUsers.get(str);
            if (sharedUserSetting == null) {
                sharedUserSetting = new SharedUserSetting(str);
                sharedUserSetting.userId = acquireAndRegisterNewAppIdLPw(bPackageSettings);
                this.mSharedUsers.put(str, sharedUserSetting);
            }
        } else {
            sharedUserSetting = null;
        }
        if (sharedUserSetting != null) {
            bPackageSettings.appId = sharedUserSetting.userId;
            Slog.d(TAG, bPackageSettings.pkg.packageName + " sharedUserId = " + str + ", setAppId = " + bPackageSettings.appId);
        }
        if (bPackageSettings.appId == 0) {
            bPackageSettings.appId = acquireAndRegisterNewAppIdLPw(bPackageSettings);
        }
        boolean z = bPackageSettings.appId >= 0;
        saveUidLP();
        SharedUserSetting.saveSharedUsers();
        return z;
    }

    private int acquireAndRegisterNewAppIdLPw(BPackageSettings bPackageSettings) {
        Integer num = this.mAppIds.get(bPackageSettings.pkg.packageName);
        if (num != null) {
            return num.intValue();
        }
        int i = this.mCurrUid;
        if (i >= 19999) {
            return -1;
        }
        this.mCurrUid = i + 1;
        this.mAppIds.put(bPackageSettings.pkg.packageName, Integer.valueOf(this.mCurrUid));
        return this.mCurrUid + 10000;
    }

    private void saveUidLP() {
        Parcel parcelObtain = Parcel.obtain();
        AtomicFile atomicFile = new AtomicFile(BEnvironment.getUidConf());
        FileOutputStream fileOutputStreamStartWrite = null;
        try {
            try {
                Set<String> setKeySet = this.mPackages.keySet();
                for (String str : new HashSet(this.mAppIds.keySet())) {
                    if (!setKeySet.contains(str)) {
                        this.mAppIds.remove(str);
                    }
                }
                parcelObtain.writeInt(this.mCurrUid);
                parcelObtain.writeMap(this.mAppIds);
                fileOutputStreamStartWrite = atomicFile.startWrite();
                FileUtils.writeParcelToOutput(parcelObtain, fileOutputStreamStartWrite);
                atomicFile.finishWrite(fileOutputStreamStartWrite);
            } catch (Exception e) {
                e.printStackTrace();
                atomicFile.failWrite(fileOutputStreamStartWrite);
            }
        } finally {
            parcelObtain.recycle();
        }
    }

    private void loadUidLP() {
        Parcel parcelObtain = Parcel.obtain();
        try {
            byte[] byteArray = FileUtils.toByteArray(BEnvironment.getUidConf());
            parcelObtain.unmarshall(byteArray, 0, byteArray.length);
            parcelObtain.setDataPosition(0);
            this.mCurrUid = parcelObtain.readInt();
            HashMap hashMap = parcelObtain.readHashMap(HashMap.class.getClassLoader());
            synchronized (this.mAppIds) {
                this.mAppIds.clear();
                this.mAppIds.putAll(hashMap);
            }
        } catch (Exception unused) {
        } catch (Throwable th) {
            parcelObtain.recycle();
            throw th;
        }
        parcelObtain.recycle();
    }

    public void scanPackage() {
        synchronized (this.mPackages) {
            File appRootDir = BEnvironment.getAppRootDir();
            FileUtils.mkdirs(appRootDir);
            for (File file : appRootDir.listFiles()) {
                if (file.isDirectory()) {
                    scanPackage(file.getName());
                }
            }
        }
    }

    public void scanPackage(String str) {
        synchronized (this.mPackages) {
            updatePackageLP(BEnvironment.getAppDir(str));
        }
    }

    private void updatePackageLP(File file) {
        String name = file.getName();
        Parcel parcelObtain = Parcel.obtain();
        try {
            byte[] byteArray = FileUtils.toByteArray(BEnvironment.getPackageConf(name));
            parcelObtain.unmarshall(byteArray, 0, byteArray.length);
            parcelObtain.setDataPosition(0);
            BPackageSettings bPackageSettings = new BPackageSettings(parcelObtain);
            bPackageSettings.pkg.mExtras = bPackageSettings;
            if (bPackageSettings.installOption.isFlag(1)) {
                PackageInfo packageInfo = BlackBoxCore.getPackageManager().getPackageInfo(name, 128);
                if (!packageInfo.applicationInfo.sourceDir.equals(bPackageSettings.pkg.baseCodePath)) {
                    BProcessManagerService.get().killAllByPackageName(bPackageSettings.pkg.packageName);
                    bPackageSettings.pkg = reInstallBySystem(packageInfo, bPackageSettings.installOption).pkg;
                }
            } else {
                bPackageSettings.pkg.applicationInfo = PackageManagerCompat.generateApplicationInfo(bPackageSettings.pkg, 0, BPackageUserState.create(), 0);
            }
            bPackageSettings.save();
            this.mPackages.put(bPackageSettings.pkg.packageName, bPackageSettings);
            Slog.d(TAG, "loaded Package: " + name);
        } catch (Throwable th) {
            try {
                th.printStackTrace();
                FileUtils.deleteDir(file);
                removePackage(name);
                BProcessManagerService.get().killAllByPackageName(name);
                BPackageManagerService.get().onPackageUninstalled(name, true, -1);
                Slog.d(TAG, "bad Package: " + name);
            } finally {
                parcelObtain.recycle();
            }
        }
    }

    private BPackageSettings reInstallBySystem(PackageInfo packageInfo, InstallOption installOption) throws Exception {
        Slog.d(TAG, "reInstallBySystem: " + packageInfo.packageName);
        PackageParser.Package r4 = parserApk(packageInfo.applicationInfo.sourceDir);
        if (r4 == null) {
            throw new RuntimeException("parser apk error.");
        }
        r4.applicationInfo = BlackBoxCore.getPackageManager().getPackageInfo(r4.packageName, 0).applicationInfo;
        return getPackageLPw(r4.packageName, r4, installOption);
    }

    public void removePackage(String str) {
        this.mPackages.remove(str);
    }

    private PackageParser.Package parserApk(String str) {
        try {
            PackageParser packageParserCreateParser = PackageParserCompat.createParser(new File(str));
            PackageParser.Package r1 = PackageParserCompat.parsePackage(packageParserCreateParser, new File(str), 0);
            PackageParserCompat.collectCertificates(packageParserCreateParser, r1, 0);
            return r1;
        } catch (Throwable th) {
            th.printStackTrace();
            return null;
        }
    }
}
