package top.niunaijun.blackbox.core.env;

import android.content.ComponentName;
import android.os.Build;
import java.util.ArrayList;
import java.util.List;
import top.niunaijun.blackbox.BlackBoxCore;

/* JADX INFO: loaded from: classes2.dex */
public class AppSystemEnv {
    private static final List<String> sSystemPackages = new ArrayList();
    private static final List<String> sSuPackages = new ArrayList();
    private static final List<String> sXposedPackages = new ArrayList();
    private static final List<String> sPreInstallPackages = new ArrayList();

    static {
        sSystemPackages.add("android");
        sSystemPackages.add("com.google.android.webview");
        sSystemPackages.add("com.google.android.webview.dev");
        sSystemPackages.add("com.google.android.webview.beta");
        sSystemPackages.add("com.google.android.webview.canary");
        sSystemPackages.add("com.android.webview");
        sSystemPackages.add("com.android.camera");
        sSystemPackages.add("com.google.android.inputmethod.latin");
        sSystemPackages.add(BlackBoxCore.getHostPkg());
        sSystemPackages.add("com.huawei.webview");
        sSystemPackages.add("com.coloros.safecenter");
        sSuPackages.add("com.noshufou.android.su");
        sSuPackages.add("com.noshufou.android.su.elite");
        sSuPackages.add("eu.chainfire.supersu");
        sSuPackages.add("com.koushikdutta.superuser");
        sSuPackages.add("com.thirdparty.superuser");
        sSuPackages.add("com.yellowes.su");
        sXposedPackages.add("de.robv.android.xposed.installer");
        sPreInstallPackages.add("com.huawei.hwid");
        if (Build.VERSION.SDK_INT >= 24) {
            int i = Build.VERSION.SDK_INT;
        }
        sSuPackages.add("com.topjohnwu.magisk");
        sSuPackages.add("me.weishu.kernelsu");
        sSuPackages.add("me.bmax.apatch");
        sSuPackages.add("com.rifsxd.ksunext");
        sXposedPackages.add("org.lsposed.manager");
        sXposedPackages.add("org.meowcat.edxposed.manager");
    }

    public static boolean isOpenPackage(String str) {
        return sSystemPackages.contains(str);
    }

    public static boolean isOpenPackage(ComponentName componentName) {
        return componentName != null && isOpenPackage(componentName.getPackageName());
    }

    public static boolean isBlackPackage(String str) {
        if (BlackBoxCore.get().isHideRoot() && sSuPackages.contains(str)) {
            return true;
        }
        return BlackBoxCore.get().isHideXposed() && sXposedPackages.contains(str);
    }

    public static List<String> getPreInstallPackages() {
        return sPreInstallPackages;
    }
}
