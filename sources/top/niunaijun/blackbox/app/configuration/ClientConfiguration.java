package top.niunaijun.blackbox.app.configuration;

import java.io.File;

/* JADX INFO: loaded from: classes2.dex */
public abstract class ClientConfiguration {
    public abstract String getHostPackageName();

    public boolean isEnableDaemonService() {
        return true;
    }

    public boolean isEnableLauncherActivity() {
        return true;
    }

    public boolean isHideRoot() {
        return false;
    }

    public boolean isHideXposed() {
        return false;
    }

    public boolean requestInstallPackage(File file) {
        return false;
    }
}
