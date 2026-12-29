package com.dofamine.oxide;

import android.content.pm.ApplicationInfo;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.os.Environment;
import android.os.Process;
import android.util.Log;
import androidx.core.app.NotificationCompat;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Enumeration;
import java.util.Iterator;
import java.util.List;
import java.util.UUID;
import java.util.zip.ZipEntry;
import java.util.zip.ZipFile;
import top.niunaijun.blackbox.core.GmsCore;

/* JADX INFO: loaded from: classes3.dex */
final class InstalledApps {
    static final String[] PACKAGES = {"jp.naver.line.android", "com.vkontakte.android", "com.discord", "com.facebook.katana", GmsCore.GSF_PKG, GmsCore.GMS_PKG, GmsCore.VENDING_PKG, "com.google.android.play.games"};
    static final String[] LABELS = {"LINE", "VK", "Discord", "Facebook", "Google Services Framework", "Сервисы Google Play", "Google Play", "Google Play Игры"};

    InstalledApps() {
    }

    static boolean available(String str) {
        try {
            UnifiedBridge.host().getPackageManager().getApplicationInfo(str, 0);
            return true;
        } catch (Exception e) {
            return false;
        }
    }

    static String importPackage(String str) throws Exception {
        boolean zInstalled = UnifiedBridge.installed(str);
        if (zInstalled && !"com.catsbit.oxidesurvivalisland".equals(str)) {
            return label(str) + ": уже есть в виртуалке, данные сохранены";
        }
        try {
            PackageInfo packageInfo = UnifiedBridge.host().getPackageManager().getPackageInfo(str, 0);
            if (zInstalled) {
                PackageInfo packageInfo2 = UnifiedBridge.host().getPackageManager().getPackageInfo(str, 64);
                PackageInfo packageInfo3 = (PackageInfo) UnifiedBridge.call(Class.forName("top.niunaijun.blackbox.BlackBoxCore").getMethod("getBPackageManager", new Class[0]).invoke(null, new Object[0]), "getPackageInfo", new Class[]{String.class, Integer.TYPE, Integer.TYPE}, str, 64, 0);
                if (packageInfo3 == null) {
                    throw new IOException("Не удалось прочитать установленную Oxide. Данные сохранены.");
                }
                GameReadiness.requireSupported(packageInfo2, "На телефоне");
                if (packageInfo2.signatures == null || packageInfo3.signatures == null || !Arrays.equals(packageInfo2.signatures, packageInfo3.signatures)) {
                    throw new IOException("Не удалось подтвердить одинаковую подпись Oxide. Существующая установка сохранена.");
                }
            }
            ApplicationInfo applicationInfo = packageInfo.applicationInfo;
            ArrayList<File> arrayList = new ArrayList();
            arrayList.add(new File(applicationInfo.sourceDir));
            if (applicationInfo.splitSourceDirs != null) {
                for (String str2 : applicationInfo.splitSourceDirs) {
                    arrayList.add(new File(str2));
                }
            }
            verifyAbi(arrayList, Process.is64Bit());
            long length = 0;
            for (File file : arrayList) {
                if (!file.isFile() || !file.canRead()) {
                    throw new IOException("APK недоступен: " + file.getName());
                }
                length += file.length();
            }
            File cacheDir = UnifiedBridge.host().getCacheDir();
            if (cacheDir.getUsableSpace() < (length * 2) + 67108864) {
                throw new IOException("Недостаточно свободного места для импорта " + label(str));
            }
            File file2 = new File(cacheDir, "installed-import-" + UUID.randomUUID());
            if (!file2.mkdirs()) {
                throw new IOException("Не создать папку импорта");
            }
            try {
                File file3 = new File(file2, "base.apk");
                copy((File) arrayList.get(0), file3);
                for (int i = 1; i < arrayList.size(); i++) {
                    copy((File) arrayList.get(i), new File(file2, "split-" + i + ".apk"));
                }
                if (arrayList.size() > 1 && !new File(file2, ".blackbox-cluster").createNewFile()) {
                    throw new IOException("Не сохранить описание split APK");
                }
                Object objCall = UnifiedBridge.call(UnifiedBridge.core(), "installPackageAsUser", new Class[]{File.class, Integer.TYPE}, file3, 0);
                if (!objCall.getClass().getField("success").getBoolean(objCall)) {
                    throw new IOException(String.valueOf(objCall.getClass().getField(NotificationCompat.CATEGORY_MESSAGE).get(objCall)));
                }
                if (!str.equals(objCall.getClass().getField("packageName").get(objCall))) {
                    throw new IOException("Неожиданный пакет после импорта");
                }
                String str3 = label(str) + (zInstalled ? ": файлы игры восстановлены, данные сохранены. APK: " : ": импортировано APK: ") + arrayList.size() + ("com.catsbit.oxidesurvivalisland".equals(str) ? importResources(str) : "");
                delete(file2);
                return str3;
            } catch (Throwable th) {
                delete(file2);
                throw th;
            }
        } catch (PackageManager.NameNotFoundException e) {
            throw new IOException(label(str) + " не установлено на телефоне");
        }
    }

    static void verifyAbi(List<File> list, boolean z) throws IOException {
        String str = z ? "arm64-v8a" : "armeabi-v7a";
        Iterator<File> it = list.iterator();
        boolean z2 = false;
        boolean z3 = false;
        while (it.hasNext()) {
            ZipFile zipFile = new ZipFile(it.next());
            try {
                Enumeration<? extends ZipEntry> enumerationEntries = zipFile.entries();
                while (enumerationEntries.hasMoreElements()) {
                    String name = enumerationEntries.nextElement().getName();
                    if (name.startsWith("lib/") && name.endsWith(".so")) {
                        if (name.startsWith("lib/" + str + "/")) {
                            z2 = true;
                            z3 = true;
                        } else {
                            z2 = true;
                        }
                    }
                }
                zipFile.close();
            } catch (Throwable th) {
                try {
                    zipFile.close();
                } catch (Throwable th2) {
                    th.addSuppressed(th2);
                }
                throw th;
            }
        }
        if (z2 && !z3) {
            throw new IOException("У приложения нет библиотек " + str + " для этой виртуалки. Нужна версия приложения с подходящей архитектурой.");
        }
    }

    private static String importResources(String str) throws Exception {
        File file = (File) Class.forName("top.niunaijun.blackbox.core.env.BEnvironment").getMethod("getExternalUserDir", Integer.TYPE).invoke(null, 0);
        String[] strArr = {"obb", "data"};
        int iCopyTree = 0;
        boolean z = false;
        for (int i = 0; i < 2; i++) {
            String str2 = strArr[i];
            File file2 = new File(Environment.getExternalStorageDirectory(), "Android/" + str2 + "/" + str);
            File[] fileArrListFiles = file2.listFiles();
            if (fileArrListFiles == null) {
                z = true;
            } else {
                File file3 = new File(file, "Android/" + str2 + "/" + str);
                if (!file3.exists() || file3.list() == null || file3.list().length <= 0) {
                    try {
                        for (File file4 : fileArrListFiles) {
                            iCopyTree += copyTree(file2, file4, new File(file3, file4.getName()));
                        }
                    } catch (IOException e) {
                        Log.w("DofamineImport", "Some external resources are unreadable", e);
                        z = true;
                    }
                }
            }
        }
        return "\nРесурсов скопировано: " + iCopyTree + (z ? ". Android ограничил доступ к части Android/data или obb; игре потребуется скачать недостающее." : "");
    }

    private static int copyTree(File file, File file2, File file3) throws IOException {
        if (!file2.getCanonicalPath().startsWith(file.getCanonicalPath() + File.separator)) {
            throw new IOException("Ресурс вне каталога игры");
        }
        if (file2.isDirectory()) {
            File[] fileArrListFiles = file2.listFiles();
            if (fileArrListFiles == null) {
                throw new IOException("Нет доступа к ресурсам");
            }
            int iCopyTree = 0;
            for (File file4 : fileArrListFiles) {
                iCopyTree += copyTree(file, file4, new File(file3, file4.getName()));
            }
            return iCopyTree;
        }
        if (file3.exists()) {
            return 0;
        }
        copy(file2, file3);
        return 1;
    }

    private static void copy(File file, File file2) throws IOException {
        File parentFile = file2.getParentFile();
        if (!parentFile.isDirectory() && !parentFile.mkdirs()) {
            throw new IOException("Не создать каталог");
        }
        File file3 = new File(parentFile, file2.getName() + ".part");
        try {
            FileInputStream fileInputStream = new FileInputStream(file);
            try {
                FileOutputStream fileOutputStream = new FileOutputStream(file3);
                try {
                    byte[] bArr = new byte[262144];
                    while (true) {
                        int i = fileInputStream.read(bArr);
                        if (i == -1) {
                            break;
                        } else {
                            fileOutputStream.write(bArr, 0, i);
                        }
                        try {
                            fileInputStream.close();
                        } catch (Throwable th) {
                            th.addSuppressed(th);
                        }
                        throw th;
                    }
                    fileOutputStream.close();
                    fileInputStream.close();
                    if (!file3.renameTo(file2)) {
                        file3.delete();
                        throw new IOException("Не сохранить импортированный файл");
                    }
                } catch (Throwable th2) {
                    try {
                        fileOutputStream.close();
                    } catch (Throwable th3) {
                        th2.addSuppressed(th3);
                    }
                    throw th2;
                }
            } catch (Throwable th4) {
                fileInputStream.close();
                throw th4;
            }
        } catch (IOException e) {
            file3.delete();
            throw e;
        }
    }

    private static String label(String str) {
        for (int i = 0; i < PACKAGES.length; i++) {
            if (PACKAGES[i].equals(str)) {
                return LABELS[i];
            }
        }
        return "com.catsbit.oxidesurvivalisland".equals(str) ? "Oxide" : str;
    }

    private static void delete(File file) {
        File[] fileArrListFiles = file.listFiles();
        if (fileArrListFiles != null) {
            for (File file2 : fileArrListFiles) {
                delete(file2);
            }
        }
        file.delete();
    }
}
