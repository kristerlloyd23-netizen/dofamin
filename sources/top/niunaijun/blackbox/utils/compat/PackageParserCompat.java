package top.niunaijun.blackbox.utils.compat;

import android.content.pm.PackageParser;
import android.os.Build;
import android.util.DisplayMetrics;
import black.android.content.pm.BRPackageParser;
import black.android.content.pm.BRPackageParserLollipop;
import black.android.content.pm.BRPackageParserLollipop22;
import black.android.content.pm.BRPackageParserMarshmallow;
import black.android.content.pm.BRPackageParserNougat;
import black.android.content.pm.BRPackageParserPie;
import java.io.File;

/* JADX INFO: loaded from: classes2.dex */
public class PackageParserCompat {
    private static final int myUserId = 0;
    public static final int[] GIDS = new int[0];
    private static final int API_LEVEL = Build.VERSION.SDK_INT;

    public static PackageParser createParser(File file) {
        int i = API_LEVEL;
        if (i >= 23) {
            return BRPackageParserMarshmallow.get()._new();
        }
        if (i >= 22) {
            return BRPackageParserLollipop22.get()._new();
        }
        if (i >= 21) {
            return BRPackageParserLollipop.get()._new();
        }
        return null;
    }

    public static PackageParser.Package parsePackage(PackageParser packageParser, File file, int i) throws Throwable {
        int i2 = API_LEVEL;
        if (i2 >= 23) {
            return BRPackageParserMarshmallow.getWithException(packageParser).parsePackage(file, i);
        }
        if (i2 >= 22) {
            return BRPackageParserLollipop22.getWithException(packageParser).parsePackage(file, i);
        }
        if (i2 >= 21) {
            return BRPackageParserLollipop.getWithException(packageParser).parsePackage(file, i);
        }
        return BRPackageParser.getWithException(packageParser).parsePackage(file, null, new DisplayMetrics(), i);
    }

    public static void collectCertificates(PackageParser packageParser, PackageParser.Package r3, int i) throws Throwable {
        if (BuildCompat.isPie()) {
            BRPackageParserPie.getWithException().collectCertificates(r3, false);
            return;
        }
        int i2 = API_LEVEL;
        if (i2 >= 24) {
            BRPackageParserNougat.getWithException().collectCertificates(r3, i);
            return;
        }
        if (i2 >= 23) {
            BRPackageParserMarshmallow.getWithException(packageParser).collectCertificates(r3, i);
            return;
        }
        if (i2 >= 22) {
            BRPackageParserLollipop22.getWithException(packageParser).collectCertificates(r3, i);
        } else if (i2 >= 21) {
            BRPackageParserLollipop.getWithException(packageParser).collectCertificates(r3, i);
        } else {
            BRPackageParser.get(packageParser).collectCertificates(r3, i);
        }
    }
}
