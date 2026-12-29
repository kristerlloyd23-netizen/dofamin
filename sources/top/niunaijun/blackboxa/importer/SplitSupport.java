package top.niunaijun.blackboxa.importer;

import android.content.pm.ApplicationInfo;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.content.res.AssetManager;
import android.util.Log;
import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.lang.reflect.Method;
import java.nio.file.Files;
import java.nio.file.StandardCopyOption;

/* JADX INFO: loaded from: classes3.dex */
public final class SplitSupport {
    public static synchronized void prepareRuntime(ApplicationInfo applicationInfo) {
        if (applicationInfo != null) {
            if (applicationInfo.splitSourceDirs != null) {
                try {
                    String[] strArr = (String[]) ApplicationInfo.class.getField("splitNames").get(applicationInfo);
                    if (strArr != null && strArr.length == applicationInfo.splitSourceDirs.length) {
                        String[] strArr2 = (String[]) applicationInfo.splitSourceDirs.clone();
                        for (int i = 0; i < strArr2.length; i++) {
                            File file = new File(strArr2[i]);
                            if (strArr2[i].replace(File.separatorChar, '/').contains("/blackbox/data/app/" + applicationInfo.packageName + "/") && strArr[i].matches("[A-Za-z0-9_.]+")) {
                                File file2 = new File(file.getParentFile(), "split_" + strArr[i] + ".apk");
                                if (!file.equals(file2)) {
                                    if (file.isFile()) {
                                        Files.move(file.toPath(), file2.toPath(), StandardCopyOption.REPLACE_EXISTING);
                                    }
                                    strArr2[i] = file2.getAbsolutePath();
                                }
                            }
                        }
                        applicationInfo.splitSourceDirs = strArr2;
                        applicationInfo.splitPublicSourceDirs = (String[]) strArr2.clone();
                    }
                } catch (Exception e) {
                    throw new IllegalStateException("Cannot prepare installed split paths", e);
                }
            }
        }
    }

    public static PackageInfo archiveInfo(PackageManager packageManager, String str, int i) {
        PackageInfo packageArchiveInfo = packageManager.getPackageArchiveInfo(str, i);
        if (packageArchiveInfo != null || parsePath(str).equals(str)) {
            return packageArchiveInfo;
        }
        try {
            ArchivePlan.Manifest manifest = ArchivePlan.manifest(new File(str));
            PackageInfo packageInfo = new PackageInfo();
            packageInfo.packageName = manifest.pkg;
            packageInfo.versionCode = (int) manifest.version;
            packageInfo.applicationInfo = new ApplicationInfo();
            packageInfo.applicationInfo.packageName = manifest.pkg;
            packageInfo.applicationInfo.sourceDir = str;
            packageInfo.applicationInfo.publicSourceDir = str;
            return packageInfo;
        } catch (IOException e) {
            throw new IllegalStateException("Invalid cluster base", e);
        }
    }

    public static void prepareParsed(Object obj) {
        try {
            ApplicationInfo applicationInfo = (ApplicationInfo) obj.getClass().getField("applicationInfo").get(obj);
            String[] strArr = (String[]) obj.getClass().getField("splitCodePaths").get(obj);
            if (strArr != null && strArr.length > 0) {
                applicationInfo.splitSourceDirs = (String[]) strArr.clone();
                applicationInfo.splitPublicSourceDirs = (String[]) strArr.clone();
                ApplicationInfo.class.getField("splitNames").set(applicationInfo, obj.getClass().getField("splitNames").get(obj));
            }
        } catch (Exception e) {
            throw new IllegalStateException("Cannot prepare split metadata", e);
        }
    }

    public static void fillPackage(PackageInfo packageInfo) {
        if (packageInfo.applicationInfo == null || packageInfo.applicationInfo.splitSourceDirs == null) {
            return;
        }
        prepareRuntime(packageInfo.applicationInfo);
        try {
            packageInfo.splitNames = (String[]) ((String[]) ApplicationInfo.class.getField("splitNames").get(packageInfo.applicationInfo)).clone();
            packageInfo.splitRevisionCodes = new int[packageInfo.applicationInfo.splitSourceDirs.length];
            for (int i = 0; i < packageInfo.splitRevisionCodes.length; i++) {
                File file = new File(packageInfo.applicationInfo.splitSourceDirs[i]);
                packageInfo.splitRevisionCodes[i] = file.isFile() ? ArchivePlan.manifest(file).revision : 0;
            }
        } catch (Exception e) {
            throw new IllegalStateException("Cannot expose split names", e);
        }
    }

    public static String parsePath(String str) {
        File file = new File(str);
        return new File(file.getParentFile(), ".blackbox-cluster").isFile() ? file.getParent() : str;
    }

    public static int copy(Object obj) {
        try {
            Object obj2 = obj.getClass().getField("pkg").get(obj);
            ApplicationInfo applicationInfo = (ApplicationInfo) obj2.getClass().getField("applicationInfo").get(obj2);
            String[] strArr = applicationInfo.splitSourceDirs;
            if (strArr != null && strArr.length != 0) {
                String str = (String) obj2.getClass().getField("packageName").get(obj2);
                Class<?> cls = Class.forName("top.niunaijun.blackbox.core.env.BEnvironment");
                File file = (File) cls.getMethod("getAppDir", String.class).invoke(null, str);
                File file2 = (File) cls.getMethod("getAppLibDir", String.class).invoke(null, str);
                String[] strArr2 = new String[strArr.length];
                String[] strArr3 = (String[]) ApplicationInfo.class.getField("splitNames").get(applicationInfo);
                for (int i = 0; i < strArr.length; i++) {
                    if (strArr3 == null || strArr3.length != strArr.length || strArr3[i] == null || !strArr3[i].matches("[A-Za-z0-9_.]+")) {
                        throw new IOException("Missing or invalid split identity");
                    }
                    File file3 = new File(strArr[i]);
                    File file4 = new File(file, "split_" + strArr3[i] + ".apk");
                    if (!file3.getCanonicalPath().equals(file4.getCanonicalPath())) {
                        File file5 = new File(file, "split-" + i + ".apk.part");
                        FileInputStream fileInputStream = new FileInputStream(file3);
                        try {
                            ArchivePlan.copy(fileInputStream, file5, ArchivePlan.MAX_BYTES);
                            fileInputStream.close();
                            Files.move(file5.toPath(), file4.toPath(), StandardCopyOption.REPLACE_EXISTING);
                        } catch (Throwable th) {
                            try {
                                fileInputStream.close();
                            } catch (Throwable th2) {
                                th.addSuppressed(th2);
                            }
                            throw th;
                        }
                    }
                    Class.forName("top.niunaijun.blackbox.utils.NativeUtils").getMethod("copyNativeLib", File.class, File.class).invoke(null, file4, file2);
                    strArr2[i] = file4.getAbsolutePath();
                }
                applicationInfo.splitSourceDirs = strArr2;
                applicationInfo.splitPublicSourceDirs = (String[]) strArr2.clone();
                return 0;
            }
            return 0;
        } catch (Exception e) {
            Log.e("BlackBoxImport", "Split install failed", e);
            return -1;
        }
    }

    public static void addAssets(AssetManager assetManager, Object obj) {
        try {
            ApplicationInfo applicationInfo = (ApplicationInfo) obj.getClass().getField("applicationInfo").get(obj);
            prepareRuntime(applicationInfo);
            if (applicationInfo.splitSourceDirs != null) {
                Method declaredMethod = AssetManager.class.getDeclaredMethod("addAssetPath", String.class);
                declaredMethod.setAccessible(true);
                for (String str : applicationInfo.splitSourceDirs) {
                    if (!new File(str).isFile()) {
                        throw new IOException("Missing installed resource APK: " + str);
                    }
                    Object objInvoke = declaredMethod.invoke(assetManager, str);
                    if ((objInvoke instanceof Integer) && ((Integer) objInvoke).intValue() == 0) {
                        throw new IOException("Cannot load resource APK: " + str);
                    }
                }
            }
        } catch (Exception e) {
            throw new IllegalStateException("Cannot load split resources", e);
        }
    }
}
