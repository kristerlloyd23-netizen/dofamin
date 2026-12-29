package top.niunaijun.blackboxa.data;

import android.graphics.drawable.Drawable;
import android.net.Uri;
import android.webkit.URLUtil;
import androidx.lifecycle.MutableLiveData;
import java.util.ArrayList;
import java.util.List;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;
import top.niunaijun.blackbox.BlackBoxCore;
import top.niunaijun.blackbox.entity.pm.InstallResult;
import top.niunaijun.blackbox.entity.pm.InstalledModule;
import top.niunaijun.blackboxa.bean.XpModuleInfo;
import top.niunaijun.blackboxa.util.ResUtilKt;
import top.niunaijun.blackboxa64.importer.R;

/* JADX INFO: compiled from: XpRepository.kt */
/* JADX INFO: loaded from: classes2.dex */
@Metadata(bv = {1, 0, 3}, d1 = {"\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0002\b\u0004\u0018\u00002\u00020\u0001B\u0005¢\u0006\u0002\u0010\u0002J\u001a\u0010\u0003\u001a\u00020\u00042\u0012\u0010\u0005\u001a\u000e\u0012\n\u0012\b\u0012\u0004\u0012\u00020\b0\u00070\u0006J\u001c\u0010\t\u001a\u00020\u00042\u0006\u0010\n\u001a\u00020\u000b2\f\u0010\f\u001a\b\u0012\u0004\u0012\u00020\u000b0\u0006J\u001c\u0010\r\u001a\u00020\u00042\u0006\u0010\u000e\u001a\u00020\u000b2\f\u0010\f\u001a\b\u0012\u0004\u0012\u00020\u000b0\u0006¨\u0006\u000f"}, d2 = {"Ltop/niunaijun/blackboxa/data/XpRepository;", "", "()V", "getInstallModules", "", "modulesLiveData", "Landroidx/lifecycle/MutableLiveData;", "", "Ltop/niunaijun/blackboxa/bean/XpModuleInfo;", "installModule", "source", "", "resultLiveData", "unInstallModule", "packageName", "app_BlackBox64Release"}, k = 1, mv = {1, 4, 2})
public final class XpRepository {
    public final void getInstallModules(MutableLiveData<List<XpModuleInfo>> modulesLiveData) {
        Intrinsics.checkNotNullParameter(modulesLiveData, "modulesLiveData");
        BlackBoxCore blackBoxCore = BlackBoxCore.get();
        Intrinsics.checkNotNullExpressionValue(blackBoxCore, "BlackBoxCore.get()");
        List<InstalledModule> moduleList = blackBoxCore.getInstalledXPModules();
        ArrayList arrayList = new ArrayList();
        Intrinsics.checkNotNullExpressionValue(moduleList, "moduleList");
        for (InstalledModule it : moduleList) {
            String str = it.name;
            Intrinsics.checkNotNullExpressionValue(str, "it.name");
            String str2 = it.desc;
            Intrinsics.checkNotNullExpressionValue(str2, "it.desc");
            String str3 = it.packageName;
            Intrinsics.checkNotNullExpressionValue(str3, "it.packageName");
            Intrinsics.checkNotNullExpressionValue(it, "it");
            String str4 = it.getPackageInfo().versionName;
            Intrinsics.checkNotNullExpressionValue(str4, "it.packageInfo.versionName");
            boolean z = it.enable;
            Drawable drawableLoadIcon = it.getApplication().loadIcon(BlackBoxCore.getPackageManager());
            Intrinsics.checkNotNullExpressionValue(drawableLoadIcon, "it.application.loadIcon(getPackageManager())");
            arrayList.add(new XpModuleInfo(str, str2, str3, str4, z, drawableLoadIcon));
        }
        modulesLiveData.postValue(arrayList);
    }

    public final void installModule(String source, MutableLiveData<String> resultLiveData) {
        InstallResult installResultInstallXPModule;
        Intrinsics.checkNotNullParameter(source, "source");
        Intrinsics.checkNotNullParameter(resultLiveData, "resultLiveData");
        BlackBoxCore blackBoxCore = BlackBoxCore.get();
        if (URLUtil.isValidUrl(source)) {
            installResultInstallXPModule = blackBoxCore.installXPModule(Uri.parse(source));
        } else {
            installResultInstallXPModule = blackBoxCore.installXPModule(source);
        }
        if (installResultInstallXPModule.success) {
            resultLiveData.postValue(ResUtilKt.getString(R.string.install_success, new String[0]));
            return;
        }
        String str = installResultInstallXPModule.msg;
        Intrinsics.checkNotNullExpressionValue(str, "installResult.msg");
        resultLiveData.postValue(ResUtilKt.getString(R.string.install_fail, str));
    }

    public final void unInstallModule(String packageName, MutableLiveData<String> resultLiveData) {
        Intrinsics.checkNotNullParameter(packageName, "packageName");
        Intrinsics.checkNotNullParameter(resultLiveData, "resultLiveData");
        BlackBoxCore.get().uninstallXPModule(packageName);
        resultLiveData.postValue(ResUtilKt.getString(R.string.remove_success, new String[0]));
    }
}
