package com.dofamine.oxide;

import android.content.pm.ApplicationInfo;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.os.Build;
import android.util.Log;
import java.io.File;
import java.io.IOException;
import java.util.Collections;
import java.util.HashSet;
import java.util.Set;

/* JADX INFO: loaded from: classes3.dex */
final class GameReadiness {
    GameReadiness() {
    }

    static long code(PackageInfo packageInfo) {
        return Build.VERSION.SDK_INT >= 28 ? packageInfo.getLongVersionCode() : packageInfo.versionCode;
    }

    static void requireSupported(PackageInfo packageInfo, String str) throws IOException {
        if (!GameBuild.supported(packageInfo.versionName, code(packageInfo))) {
            throw new IOException("Нужна Oxide " + GameBuild.supportedVersions() + ". " + str + ": " + packageInfo.versionName + " (" + code(packageInfo) + "). Установи поддерживаемую версию игры на телефон и повтори запуск.");
        }
    }

    static synchronized PackageInfo prepare() throws Exception {
        return prepare(null);
    }

    static synchronized PackageInfo prepare(GameBuild gameBuild) throws Exception {
        PackageInfo packageInfoGameInfo;
        PackageInfo packageInfo;
        packageInfoGameInfo = UnifiedBridge.gameInfo();
        try {
            packageInfo = UnifiedBridge.host().getPackageManager().getPackageInfo("com.catsbit.oxidesurvivalisland", 0);
        } catch (PackageManager.NameNotFoundException e) {
            packageInfo = null;
        }
        if (packageInfo != null) {
            requireSupported(packageInfo, "На телефоне");
        }
        if (gameBuild != null && packageInfo != null && !gameBuild.matches(packageInfo.versionName, code(packageInfo))) {
            throw new IOException("На телефоне установлена Oxide " + packageInfo.versionName + ". Выбери соответствующий профиль или установи выбранную версию игры.");
        }
        if (packageInfo != null && packageInfoGameInfo != null && (code(packageInfo) != code(packageInfoGameInfo) || !packageInfo.versionName.equals(packageInfoGameInfo.versionName))) {
            InstalledApps.importPackage("com.catsbit.oxidesurvivalisland");
            packageInfoGameInfo = UnifiedBridge.gameInfo();
        }
        if (packageInfoGameInfo != null) {
            requireSupported(packageInfoGameInfo, "В виртуалке");
        }
        if (packageInfoGameInfo == null) {
            if (packageInfo == null) {
                throw new IOException("Oxide не установлена на телефоне. Установи Oxide " + GameBuild.supportedVersions() + " и нажми «Запустить софт».");
            }
            Log.i("DofamineStartup", "Importing installed Oxide before first launch");
            InstalledApps.importPackage("com.catsbit.oxidesurvivalisland");
            packageInfoGameInfo = UnifiedBridge.gameInfo();
        }
        String strMissing = missing(packageInfoGameInfo);
        Set<String> setEmptySet = packageInfo == null ? Collections.emptySet() : splitNames(packageInfo);
        if (packageInfoGameInfo != null && !splitNames(packageInfoGameInfo).containsAll(setEmptySet)) {
            strMissing = "В виртуалке отсутствует часть файлов Oxide";
        }
        if (strMissing != null && packageInfo != null) {
            Log.i("DofamineStartup", "Repairing incomplete imported APK set");
            InstalledApps.importPackage("com.catsbit.oxidesurvivalisland");
            packageInfoGameInfo = UnifiedBridge.gameInfo();
            strMissing = missing(packageInfoGameInfo);
            if (packageInfoGameInfo != null && !splitNames(packageInfoGameInfo).containsAll(setEmptySet)) {
                strMissing = "После автоматического импорта не хватает файлов Oxide";
            }
        }
        if (strMissing != null) {
            throw new IOException(strMissing + ". Проверь установленную на телефоне Oxide " + GameBuild.supportedVersions() + " и повтори запуск. Данные игры сохранены.");
        }
        requireSupported(packageInfoGameInfo, "В виртуалке");
        if (gameBuild != null && !gameBuild.matches(packageInfoGameInfo.versionName, code(packageInfoGameInfo))) {
            throw new IOException("Выбрана Oxide " + gameBuild.version + ", установлена " + packageInfoGameInfo.versionName + ". Выбери соответствующую версию.");
        }
        return packageInfoGameInfo;
    }

    static String missing(PackageInfo packageInfo) {
        if (packageInfo == null || packageInfo.applicationInfo == null) {
            return "Не удалось прочитать установку Oxide";
        }
        ApplicationInfo applicationInfo = packageInfo.applicationInfo;
        if (applicationInfo.sourceDir == null || !new File(applicationInfo.sourceDir).isFile() || !new File(applicationInfo.sourceDir).canRead()) {
            return "Недоступен base APK Oxide";
        }
        if (applicationInfo.splitSourceDirs != null) {
            for (String str : applicationInfo.splitSourceDirs) {
                if (str == null || !new File(str).isFile() || !new File(str).canRead()) {
                    return "Недоступен split APK Oxide";
                }
            }
            return null;
        }
        return null;
    }

    static Set<String> splitNames(PackageInfo packageInfo) {
        HashSet hashSet = new HashSet();
        if (packageInfo.splitNames != null) {
            Collections.addAll(hashSet, packageInfo.splitNames);
        } else if (packageInfo.applicationInfo != null) {
            try {
                String[] strArr = (String[]) ApplicationInfo.class.getField("splitNames").get(packageInfo.applicationInfo);
                if (strArr != null) {
                    Collections.addAll(hashSet, strArr);
                }
            } catch (Exception e) {
            }
        }
        return hashSet;
    }
}
