package top.niunaijun.blackboxa.data;

import android.content.pm.ApplicationInfo;
import java.util.Comparator;
import java.util.List;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: AppsSortCompon.kt */
/* JADX INFO: loaded from: classes2.dex */
@Metadata(bv = {1, 0, 3}, d1 = {"\u0000&\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0003\u0018\u00002\u0012\u0012\u0004\u0012\u00020\u00020\u0001j\b\u0012\u0004\u0012\u00020\u0002`\u0003B\u0013\u0012\f\u0010\u0004\u001a\b\u0012\u0004\u0012\u00020\u00060\u0005¢\u0006\u0002\u0010\u0007J\u001c\u0010\b\u001a\u00020\t2\b\u0010\n\u001a\u0004\u0018\u00010\u00022\b\u0010\u000b\u001a\u0004\u0018\u00010\u0002H\u0016R\u0014\u0010\u0004\u001a\b\u0012\u0004\u0012\u00020\u00060\u0005X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\f"}, d2 = {"Ltop/niunaijun/blackboxa/data/AppsSortComparator;", "Ljava/util/Comparator;", "Landroid/content/pm/ApplicationInfo;", "Lkotlin/Comparator;", "sortedList", "", "", "(Ljava/util/List;)V", "compare", "", "o1", "o2", "app_BlackBox64Release"}, k = 1, mv = {1, 4, 2})
public final class AppsSortComparator implements Comparator<ApplicationInfo> {
    private final List<String> sortedList;

    public AppsSortComparator(List<String> sortedList) {
        Intrinsics.checkNotNullParameter(sortedList, "sortedList");
        this.sortedList = sortedList;
    }

    @Override // java.util.Comparator
    public int compare(ApplicationInfo o1, ApplicationInfo o2) {
        if (o1 == null || o2 == null) {
            return 0;
        }
        return this.sortedList.indexOf(o1.packageName) - this.sortedList.indexOf(o2.packageName);
    }
}
