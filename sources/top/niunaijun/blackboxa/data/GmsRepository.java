package top.niunaijun.blackboxa.data;

import androidx.lifecycle.MutableLiveData;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;
import top.niunaijun.blackbox.BlackBoxCore;
import top.niunaijun.blackbox.core.system.user.BUserInfo;
import top.niunaijun.blackbox.entity.pm.InstallResult;
import top.niunaijun.blackboxa.app.AppManager;
import top.niunaijun.blackboxa.bean.GmsBean;
import top.niunaijun.blackboxa.bean.GmsInstallBean;
import top.niunaijun.blackboxa.util.ResUtilKt;
import top.niunaijun.blackboxa64.importer.R;

/* JADX INFO: compiled from: GmsRepository.kt */
/* JADX INFO: loaded from: classes2.dex */
@Metadata(bv = {1, 0, 3}, d1 = {"\u00000\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\u0018\u00002\u00020\u0001B\u0005¢\u0006\u0002\u0010\u0002J\u001a\u0010\u0003\u001a\u00020\u00042\u0012\u0010\u0005\u001a\u000e\u0012\n\u0012\b\u0012\u0004\u0012\u00020\b0\u00070\u0006J\u001c\u0010\t\u001a\u00020\u00042\u0006\u0010\n\u001a\u00020\u000b2\f\u0010\f\u001a\b\u0012\u0004\u0012\u00020\r0\u0006J\u001c\u0010\u000e\u001a\u00020\u00042\u0006\u0010\n\u001a\u00020\u000b2\f\u0010\f\u001a\b\u0012\u0004\u0012\u00020\r0\u0006¨\u0006\u000f"}, d2 = {"Ltop/niunaijun/blackboxa/data/GmsRepository;", "", "()V", "getGmsInstalledList", "", "mInstalledLiveData", "Landroidx/lifecycle/MutableLiveData;", "", "Ltop/niunaijun/blackboxa/bean/GmsBean;", "installGms", "userID", "", "mUpdateInstalledLiveData", "Ltop/niunaijun/blackboxa/bean/GmsInstallBean;", "uninstallGms", "app_BlackBox64Release"}, k = 1, mv = {1, 4, 2})
public final class GmsRepository {
    public final void getGmsInstalledList(MutableLiveData<List<GmsBean>> mInstalledLiveData) {
        Intrinsics.checkNotNullParameter(mInstalledLiveData, "mInstalledLiveData");
        ArrayList arrayList = new ArrayList();
        BlackBoxCore blackBoxCore = BlackBoxCore.get();
        Intrinsics.checkNotNullExpressionValue(blackBoxCore, "BlackBoxCore.get()");
        List<BUserInfo> users = blackBoxCore.getUsers();
        Intrinsics.checkNotNullExpressionValue(users, "BlackBoxCore.get().users");
        Iterator<T> it = users.iterator();
        while (it.hasNext()) {
            int i = ((BUserInfo) it.next()).id;
            String string = AppManager.getMRemarkSharedPreferences().getString("Remark" + i, "User " + i);
            if (string == null) {
                string = "";
            }
            Intrinsics.checkNotNullExpressionValue(string, "AppManager.mRemarkShared…d\", \"User $userId\") ?: \"\"");
            arrayList.add(new GmsBean(i, string, BlackBoxCore.get().isInstallGms(i)));
        }
        mInstalledLiveData.postValue(arrayList);
    }

    public final void installGms(int userID, MutableLiveData<GmsInstallBean> mUpdateInstalledLiveData) {
        String string;
        Intrinsics.checkNotNullParameter(mUpdateInstalledLiveData, "mUpdateInstalledLiveData");
        InstallResult installResultInstallGms = BlackBoxCore.get().installGms(userID);
        if (installResultInstallGms.success) {
            string = ResUtilKt.getString(R.string.install_success, new String[0]);
        } else {
            String str = installResultInstallGms.msg;
            Intrinsics.checkNotNullExpressionValue(str, "installResult.msg");
            string = ResUtilKt.getString(R.string.install_fail, str);
        }
        mUpdateInstalledLiveData.postValue(new GmsInstallBean(userID, installResultInstallGms.success, string));
    }

    public final void uninstallGms(int userID, MutableLiveData<GmsInstallBean> mUpdateInstalledLiveData) {
        String string;
        Intrinsics.checkNotNullParameter(mUpdateInstalledLiveData, "mUpdateInstalledLiveData");
        boolean zUninstallGms = BlackBoxCore.get().isInstallGms(userID) ? BlackBoxCore.get().uninstallGms(userID) : false;
        if (zUninstallGms) {
            string = ResUtilKt.getString(R.string.uninstall_success, new String[0]);
        } else {
            string = ResUtilKt.getString(R.string.uninstall_fail, new String[0]);
        }
        mUpdateInstalledLiveData.postValue(new GmsInstallBean(userID, zUninstallGms, string));
    }
}
