package top.niunaijun.blackbox.core.system.pm;

import android.content.Context;
import android.content.pm.ActivityInfo;
import android.content.pm.ApplicationInfo;
import android.content.pm.ConfigurationInfo;
import android.content.pm.FeatureInfo;
import android.content.pm.InstrumentationInfo;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.content.pm.PackageParser;
import android.content.pm.PermissionInfo;
import android.content.pm.ProviderInfo;
import android.content.pm.ServiceInfo;
import android.content.res.AssetManager;
import android.content.res.Resources;
import android.os.Build;
import black.android.content.pm.BRApplicationInfoL;
import black.android.content.pm.BRApplicationInfoN;
import black.android.content.pm.BRPackageParserSigningDetails;
import black.android.content.pm.BRSigningInfo;
import black.android.content.res.AssetManagerContext;
import black.android.content.res.BRAssetManager;
import java.util.HashSet;
import top.niunaijun.blackbox.BlackBoxCore;
import top.niunaijun.blackbox.core.env.AppSystemEnv;
import top.niunaijun.blackbox.core.env.BEnvironment;
import top.niunaijun.blackbox.utils.ArrayUtils;
import top.niunaijun.blackbox.utils.FileUtils;
import top.niunaijun.blackbox.utils.compat.BuildCompat;
import top.niunaijun.blackboxa.importer.SplitSupport;

/* JADX INFO: loaded from: classes2.dex */
public class PackageManagerCompat {
    public static PackageInfo generatePackageInfo(BPackageSettings bPackageSettings, int i, BPackageUserState bPackageUserState, int i2) {
        BPackage bPackage;
        if (bPackageSettings == null || (bPackage = bPackageSettings.pkg) == null) {
            return null;
        }
        try {
            return generatePackageInfo(bPackage, i, 0L, 0L, bPackageUserState, i2);
        } catch (Throwable unused) {
            return null;
        }
    }

    public static PackageInfo generatePackageInfo(BPackage bPackage, int i, long j, long j2, BPackageUserState bPackageUserState, int i2) {
        PackageInfo packageInfo = null;
        if (!checkUseInstalledOrHidden(i, bPackageUserState, bPackage.applicationInfo)) {
            return null;
        }
        PackageInfo packageInfo2 = new PackageInfo();
        packageInfo2.packageName = bPackage.packageName;
        packageInfo2.versionCode = bPackage.mVersionCode;
        packageInfo2.versionName = bPackage.mVersionName;
        packageInfo2.sharedUserId = bPackage.mSharedUserId;
        packageInfo2.sharedUserLabel = bPackage.mSharedUserLabel;
        packageInfo2.applicationInfo = generateApplicationInfo(bPackage, i, bPackageUserState, i2);
        SplitSupport.fillPackage(packageInfo2);
        packageInfo2.firstInstallTime = j;
        packageInfo2.lastUpdateTime = j2;
        if (!bPackage.requestedPermissions.isEmpty()) {
            String[] strArr = new String[bPackage.requestedPermissions.size()];
            bPackage.requestedPermissions.toArray(strArr);
            packageInfo2.requestedPermissions = strArr;
        }
        if ((i & 256) != 0) {
            packageInfo2.gids = new int[0];
        }
        if ((i & 16384) != 0) {
            int size = bPackage.configPreferences != null ? bPackage.configPreferences.size() : 0;
            if (size > 0) {
                packageInfo2.configPreferences = new ConfigurationInfo[size];
                bPackage.configPreferences.toArray(packageInfo2.configPreferences);
            }
            int size2 = bPackage.reqFeatures != null ? bPackage.reqFeatures.size() : 0;
            if (size2 > 0) {
                packageInfo2.reqFeatures = new FeatureInfo[size2];
                bPackage.reqFeatures.toArray(packageInfo2.reqFeatures);
            }
        }
        if ((i & 1) != 0) {
            packageInfo2.activities = null;
            int size3 = bPackage.activities.size();
            if (size3 > 0) {
                ActivityInfo[] activityInfoArr = new ActivityInfo[size3];
                int i3 = 0;
                int i4 = 0;
                while (i3 < size3) {
                    activityInfoArr[i4] = generateActivityInfo(bPackage.activities.get(i3), i, bPackageUserState, i2);
                    i3++;
                    i4++;
                }
                packageInfo2.activities = (ActivityInfo[]) ArrayUtils.trimToSize(activityInfoArr, i4);
            }
        }
        if ((i & 2) != 0) {
            packageInfo2.receivers = null;
            int size4 = bPackage.receivers.size();
            if (size4 > 0) {
                ActivityInfo[] activityInfoArr2 = new ActivityInfo[size4];
                int i5 = 0;
                int i6 = 0;
                while (i5 < size4) {
                    activityInfoArr2[i6] = generateActivityInfo(bPackage.receivers.get(i5), i, bPackageUserState, i2);
                    i5++;
                    i6++;
                }
                packageInfo2.receivers = (ActivityInfo[]) ArrayUtils.trimToSize(activityInfoArr2, i6);
            }
        }
        if ((i & 4) != 0) {
            packageInfo2.services = null;
            int size5 = bPackage.services.size();
            if (size5 > 0) {
                ServiceInfo[] serviceInfoArr = new ServiceInfo[size5];
                int i7 = 0;
                int i8 = 0;
                while (i7 < size5) {
                    serviceInfoArr[i8] = generateServiceInfo(bPackage.services.get(i7), i, bPackageUserState, i2);
                    i7++;
                    i8++;
                }
                packageInfo2.services = (ServiceInfo[]) ArrayUtils.trimToSize(serviceInfoArr, i8);
            }
        }
        if ((i & 8) != 0) {
            packageInfo2.providers = null;
            int size6 = bPackage.providers.size();
            if (size6 > 0) {
                ProviderInfo[] providerInfoArr = new ProviderInfo[size6];
                int i9 = 0;
                for (int i10 = 0; i10 < size6; i10++) {
                    ProviderInfo providerInfoGenerateProviderInfo = generateProviderInfo(bPackage.providers.get(i10), i, bPackageUserState, i2);
                    if (providerInfoGenerateProviderInfo != null) {
                        providerInfoArr[i9] = providerInfoGenerateProviderInfo;
                        i9++;
                    }
                }
                packageInfo2.providers = (ProviderInfo[]) ArrayUtils.trimToSize(providerInfoArr, i9);
            }
        }
        if ((i & 16) != 0) {
            packageInfo2.instrumentation = null;
            int size7 = bPackage.instrumentation.size();
            if (size7 > 0) {
                packageInfo2.instrumentation = new InstrumentationInfo[size7];
                for (int i11 = 0; i11 < size7; i11++) {
                    packageInfo2.instrumentation[i11] = generateInstrumentationInfo(bPackage.instrumentation.get(i11), i);
                }
            }
        }
        if ((i & 4096) != 0) {
            packageInfo2.permissions = null;
            int size8 = bPackage.permissions.size();
            if (size8 > 0) {
                packageInfo2.permissions = new PermissionInfo[size8];
                for (int i12 = 0; i12 < size8; i12++) {
                    packageInfo2.permissions[i12] = generatePermissionInfo(bPackage.permissions.get(i12), i);
                }
            }
            packageInfo2.requestedPermissions = null;
            int size9 = bPackage.requestedPermissions.size();
            if (size9 > 0) {
                packageInfo2.requestedPermissions = new String[size9];
                packageInfo2.requestedPermissionsFlags = new int[size9];
                for (int i13 = 0; i13 < size9; i13++) {
                    packageInfo2.requestedPermissions[i13] = bPackage.requestedPermissions.get(i13);
                }
            }
        }
        try {
            packageInfo = BlackBoxCore.getContext().getPackageManager().getPackageInfo(bPackage.packageName, i);
        } catch (PackageManager.NameNotFoundException unused) {
        }
        if ((i & 64) != 0) {
            if (packageInfo == null) {
                packageInfo2.signatures = bPackage.mSignatures;
            } else {
                packageInfo2.signatures = packageInfo.signatures;
            }
        }
        if (BuildCompat.isPie() && (i & 134217728) != 0) {
            if (packageInfo == null) {
                PackageParser.SigningDetails signingDetails = PackageParser.SigningDetails.UNKNOWN;
                BRPackageParserSigningDetails.get(signingDetails)._set_signatures(bPackage.mSigningDetails.signatures);
                packageInfo2.signingInfo = BRSigningInfo.get()._new(signingDetails);
            } else {
                packageInfo2.signingInfo = packageInfo.signingInfo;
            }
        }
        return packageInfo2;
    }

    public static ActivityInfo generateActivityInfo(BPackage.Activity activity, int i, BPackageUserState bPackageUserState, int i2) {
        if (!checkUseInstalledOrHidden(i, bPackageUserState, activity.info.applicationInfo)) {
            return null;
        }
        ActivityInfo activityInfo = new ActivityInfo(activity.info);
        activityInfo.metaData = activity.metaData;
        activityInfo.processName = BPackageManagerService.fixProcessName(activityInfo.packageName, activityInfo.processName);
        activityInfo.applicationInfo = generateApplicationInfo(activity.owner, i, bPackageUserState, i2);
        return activityInfo;
    }

    public static ServiceInfo generateServiceInfo(BPackage.Service service, int i, BPackageUserState bPackageUserState, int i2) {
        if (!checkUseInstalledOrHidden(i, bPackageUserState, service.info.applicationInfo)) {
            return null;
        }
        ServiceInfo serviceInfo = new ServiceInfo(service.info);
        serviceInfo.metaData = service.metaData;
        serviceInfo.processName = BPackageManagerService.fixProcessName(serviceInfo.packageName, serviceInfo.processName);
        serviceInfo.applicationInfo = generateApplicationInfo(service.owner, i, bPackageUserState, i2);
        return serviceInfo;
    }

    public static ProviderInfo generateProviderInfo(BPackage.Provider provider, int i, BPackageUserState bPackageUserState, int i2) {
        if (!checkUseInstalledOrHidden(i, bPackageUserState, provider.info.applicationInfo)) {
            return null;
        }
        ProviderInfo providerInfo = new ProviderInfo(provider.info);
        if (providerInfo.authority == null) {
            return null;
        }
        providerInfo.metaData = provider.metaData;
        providerInfo.processName = BPackageManagerService.fixProcessName(providerInfo.packageName, providerInfo.processName);
        if ((i & 2048) == 0) {
            providerInfo.uriPermissionPatterns = null;
        }
        providerInfo.applicationInfo = generateApplicationInfo(provider.owner, i, bPackageUserState, i2);
        return providerInfo;
    }

    public static PermissionInfo generatePermissionInfo(BPackage.Permission permission, int i) {
        if (permission == null) {
            return null;
        }
        if ((i & 128) == 0) {
            return permission.info;
        }
        PermissionInfo permissionInfo = new PermissionInfo(permission.info);
        permissionInfo.metaData = permission.metaData;
        return permissionInfo;
    }

    public static InstrumentationInfo generateInstrumentationInfo(BPackage.Instrumentation instrumentation, int i) {
        if (instrumentation == null) {
            return null;
        }
        if ((i & 128) == 0) {
            return instrumentation.info;
        }
        InstrumentationInfo instrumentationInfo = new InstrumentationInfo(instrumentation.info);
        instrumentationInfo.metaData = instrumentation.metaData;
        return instrumentationInfo;
    }

    public static ApplicationInfo generateApplicationInfo(BPackage bPackage, int i, BPackageUserState bPackageUserState, int i2) {
        if (!checkUseInstalledOrHidden(i, bPackageUserState, bPackage.applicationInfo)) {
            return null;
        }
        try {
            ApplicationInfo applicationInfo = BlackBoxCore.getPackageManager().getApplicationInfo(BlackBoxCore.getHostPkg(), i);
            String str = bPackage.baseCodePath;
            if (bPackage.applicationInfo == null) {
                bPackage.applicationInfo = BlackBoxCore.getPackageManager().getPackageArchiveInfo(str, 0).applicationInfo;
            }
            ApplicationInfo applicationInfo2 = new ApplicationInfo(bPackage.applicationInfo);
            SplitSupport.prepareRuntime(applicationInfo2);
            if ((i & 128) != 0) {
                applicationInfo2.metaData = bPackage.mAppMetaData;
            }
            applicationInfo2.dataDir = BEnvironment.getDataDir(applicationInfo2.packageName, i2).getAbsolutePath();
            if (!bPackage.installOption.isFlag(1)) {
                applicationInfo2.nativeLibraryDir = BEnvironment.getAppLibDir(applicationInfo2.packageName).getAbsolutePath();
            }
            applicationInfo2.processName = BPackageManagerService.fixProcessName(bPackage.packageName, applicationInfo2.packageName);
            applicationInfo2.publicSourceDir = str;
            applicationInfo2.sourceDir = str;
            applicationInfo2.uid = bPackage.mExtras.appId;
            if (BuildCompat.isL()) {
                BRApplicationInfoL.get(applicationInfo2)._set_primaryCpuAbi(Build.CPU_ABI);
                BRApplicationInfoL.get(applicationInfo2)._set_scanPublicSourceDir(BRApplicationInfoL.get(applicationInfo).scanPublicSourceDir());
                BRApplicationInfoL.get(applicationInfo2)._set_scanSourceDir(BRApplicationInfoL.get(applicationInfo).scanSourceDir());
            }
            if (BuildCompat.isN()) {
                applicationInfo2.deviceProtectedDataDir = BEnvironment.getDeDataDir(bPackage.packageName, i2).getAbsolutePath();
                if (BRApplicationInfoN.get(applicationInfo2)._check_deviceEncryptedDataDir() != null) {
                    BRApplicationInfoN.get(applicationInfo2)._set_deviceEncryptedDataDir(applicationInfo2.deviceProtectedDataDir);
                }
                if (BRApplicationInfoN.get(applicationInfo2)._check_credentialEncryptedDataDir() != null) {
                    BRApplicationInfoN.get(applicationInfo2)._set_credentialEncryptedDataDir(applicationInfo2.dataDir);
                }
                if (BRApplicationInfoN.get(applicationInfo2)._check_deviceProtectedDataDir() != null) {
                    BRApplicationInfoN.get(applicationInfo2)._set_deviceProtectedDataDir(applicationInfo2.deviceProtectedDataDir);
                }
                if (BRApplicationInfoN.get(applicationInfo2)._check_credentialProtectedDataDir() != null) {
                    BRApplicationInfoN.get(applicationInfo2)._set_credentialProtectedDataDir(applicationInfo2.dataDir);
                }
            }
            fixJar(applicationInfo2);
            return applicationInfo2;
        } catch (Exception unused) {
            return null;
        }
    }

    private static boolean checkUseInstalledOrHidden(int i, BPackageUserState bPackageUserState, ApplicationInfo applicationInfo) {
        return (AppSystemEnv.isBlackPackage(applicationInfo.packageName) || !bPackageUserState.installed || bPackageUserState.hidden) ? false : true;
    }

    private static void fixJar(ApplicationInfo applicationInfo) {
        HashSet hashSet = new HashSet();
        if (!BuildCompat.isQ() || !FileUtils.isExist("/system/framework/org.apache.http.legacy.jar")) {
            hashSet.add("/system/framework/org.apache.http.legacy.boot.jar");
        } else {
            hashSet.add("/system/framework/org.apache.http.legacy.jar");
        }
        applicationInfo.sharedLibraryFiles = (String[]) hashSet.toArray(new String[0]);
    }

    public static Resources getResources(Context context, ApplicationInfo applicationInfo) {
        BPackageSettings bPackageSetting = BPackageManagerService.get().getBPackageSetting(applicationInfo.packageName);
        if (bPackageSetting == null) {
            return null;
        }
        AssetManager assetManager_new = BRAssetManager.get()._new();
        AssetManagerContext assetManagerContext = BRAssetManager.get(assetManager_new);
        BPackage bPackage = bPackageSetting.pkg;
        assetManagerContext.addAssetPath(bPackage.baseCodePath);
        SplitSupport.addAssets(assetManager_new, bPackage);
        Resources resources = context.getResources();
        return new Resources(assetManager_new, resources.getDisplayMetrics(), resources.getConfiguration());
    }
}
