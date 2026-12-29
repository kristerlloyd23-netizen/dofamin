package top.niunaijun.blackboxa.data;

import android.content.pm.ApplicationInfo;
import android.graphics.drawable.Drawable;
import android.util.Log;
import androidx.lifecycle.MutableLiveData;
import java.util.ArrayList;
import java.util.List;
import kotlin.Metadata;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.internal.Intrinsics;
import top.niunaijun.blackbox.BlackBoxCore;
import top.niunaijun.blackbox.entity.location.BLocation;
import top.niunaijun.blackbox.fake.frameworks.BLocationManager;
import top.niunaijun.blackboxa.bean.FakeLocationBean;

/* JADX INFO: compiled from: FakeLocationRepository.kt */
/* JADX INFO: loaded from: classes2.dex */
@Metadata(bv = {1, 0, 3}, d1 = {"\u00006\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0002\b\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\b\u0018\u00002\u00020\u0001B\u0005¢\u0006\u0002\u0010\u0002J\"\u0010\u0007\u001a\u00020\b2\u0006\u0010\t\u001a\u00020\n2\u0012\u0010\u000b\u001a\u000e\u0012\n\u0012\b\u0012\u0004\u0012\u00020\u000e0\r0\fJ\u001a\u0010\u000f\u001a\u0004\u0018\u00010\u00102\u0006\u0010\u0011\u001a\u00020\n2\u0006\u0010\u0012\u001a\u00020\u0004H\u0002J\u0018\u0010\u0013\u001a\u00020\n2\u0006\u0010\u0011\u001a\u00020\n2\u0006\u0010\u0012\u001a\u00020\u0004H\u0002J\u001e\u0010\u0014\u001a\u00020\b2\u0006\u0010\u0011\u001a\u00020\n2\u0006\u0010\u0012\u001a\u00020\u00042\u0006\u0010\u0015\u001a\u00020\u0010J\u001e\u0010\u0016\u001a\u00020\b2\u0006\u0010\u0011\u001a\u00020\n2\u0006\u0010\u0012\u001a\u00020\u00042\u0006\u0010\u0017\u001a\u00020\nR\u0014\u0010\u0003\u001a\u00020\u0004X\u0086D¢\u0006\b\n\u0000\u001a\u0004\b\u0005\u0010\u0006¨\u0006\u0018"}, d2 = {"Ltop/niunaijun/blackboxa/data/FakeLocationRepository;", "", "()V", "TAG", "", "getTAG", "()Ljava/lang/String;", "getInstalledAppList", "", "userID", "", "appsFakeLiveData", "Landroidx/lifecycle/MutableLiveData;", "", "Ltop/niunaijun/blackboxa/bean/FakeLocationBean;", "getLocation", "Ltop/niunaijun/blackbox/entity/location/BLocation;", "userId", "pkg", "getPattern", "setLocation", "location", "setPattern", "pattern", "app_BlackBox64Release"}, k = 1, mv = {1, 4, 2})
public final class FakeLocationRepository {
    private final String TAG = "FakeLocationRepository";

    public final String getTAG() {
        return this.TAG;
    }

    public final void setPattern(int userId, String pkg, int pattern) {
        Intrinsics.checkNotNullParameter(pkg, "pkg");
        BLocationManager.get().setPattern(userId, pkg, pattern);
    }

    private final int getPattern(int userId, String pkg) {
        return BLocationManager.get().getPattern(userId, pkg);
    }

    private final BLocation getLocation(int userId, String pkg) {
        return BLocationManager.get().getLocation(userId, pkg);
    }

    public final void setLocation(int userId, String pkg, BLocation location) {
        Intrinsics.checkNotNullParameter(pkg, "pkg");
        Intrinsics.checkNotNullParameter(location, "location");
        BLocationManager.get().setLocation(userId, pkg, location);
    }

    public final void getInstalledAppList(int userID, MutableLiveData<List<FakeLocationBean>> appsFakeLiveData) {
        Intrinsics.checkNotNullParameter(appsFakeLiveData, "appsFakeLiveData");
        ArrayList arrayList = new ArrayList();
        List<ApplicationInfo> installedApplications = BlackBoxCore.get().getInstalledApplications(0, userID);
        Intrinsics.checkNotNullExpressionValue(installedApplications, "BlackBoxCore.get().getIn…edApplications(0, userID)");
        for (ApplicationInfo applicationInfo : installedApplications) {
            String string = applicationInfo.loadLabel(BlackBoxCore.getPackageManager()).toString();
            Drawable drawableLoadIcon = applicationInfo.loadIcon(BlackBoxCore.getPackageManager());
            Intrinsics.checkNotNullExpressionValue(drawableLoadIcon, "installedApplication.loa…Core.getPackageManager())");
            String str = applicationInfo.packageName;
            Intrinsics.checkNotNullExpressionValue(str, "installedApplication.packageName");
            String str2 = applicationInfo.packageName;
            Intrinsics.checkNotNullExpressionValue(str2, "installedApplication.packageName");
            int pattern = getPattern(userID, str2);
            String str3 = applicationInfo.packageName;
            Intrinsics.checkNotNullExpressionValue(str3, "installedApplication.packageName");
            arrayList.add(new FakeLocationBean(userID, string, drawableLoadIcon, str, pattern, getLocation(userID, str3)));
        }
        Log.d(this.TAG, CollectionsKt.joinToString$default(arrayList, ",", null, null, 0, null, null, 62, null));
        appsFakeLiveData.postValue(arrayList);
    }
}
