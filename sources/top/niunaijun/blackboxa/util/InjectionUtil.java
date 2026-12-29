package top.niunaijun.blackboxa.util;

import kotlin.Metadata;
import top.niunaijun.blackboxa.data.AppsRepository;
import top.niunaijun.blackboxa.data.FakeLocationRepository;
import top.niunaijun.blackboxa.data.GmsRepository;
import top.niunaijun.blackboxa.data.XpRepository;
import top.niunaijun.blackboxa.view.apps.AppsFactory;
import top.niunaijun.blackboxa.view.fake.FakeLocationFactory;
import top.niunaijun.blackboxa.view.gms.GmsFactory;
import top.niunaijun.blackboxa.view.list.ListFactory;
import top.niunaijun.blackboxa.view.xp.XpFactory;

/* JADX INFO: compiled from: InjectionUtil.kt */
/* JADX INFO: loaded from: classes2.dex */
@Metadata(bv = {1, 0, 3}, d1 = {"\u0000B\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\bÆ\u0002\u0018\u00002\u00020\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0002J\u0006\u0010\u000b\u001a\u00020\fJ\u0006\u0010\r\u001a\u00020\u000eJ\u0006\u0010\u000f\u001a\u00020\u0010J\u0006\u0010\u0011\u001a\u00020\u0012J\u0006\u0010\u0013\u001a\u00020\u0014R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\bX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\nX\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\u0015"}, d2 = {"Ltop/niunaijun/blackboxa/util/InjectionUtil;", "", "()V", "appsRepository", "Ltop/niunaijun/blackboxa/data/AppsRepository;", "fakeLocationRepository", "Ltop/niunaijun/blackboxa/data/FakeLocationRepository;", "gmsRepository", "Ltop/niunaijun/blackboxa/data/GmsRepository;", "xpRepository", "Ltop/niunaijun/blackboxa/data/XpRepository;", "getAppsFactory", "Ltop/niunaijun/blackboxa/view/apps/AppsFactory;", "getFakeLocationFactory", "Ltop/niunaijun/blackboxa/view/fake/FakeLocationFactory;", "getGmsFactory", "Ltop/niunaijun/blackboxa/view/gms/GmsFactory;", "getListFactory", "Ltop/niunaijun/blackboxa/view/list/ListFactory;", "getXpFactory", "Ltop/niunaijun/blackboxa/view/xp/XpFactory;", "app_BlackBox64Release"}, k = 1, mv = {1, 4, 2})
public final class InjectionUtil {
    public static final InjectionUtil INSTANCE = new InjectionUtil();
    private static final AppsRepository appsRepository = new AppsRepository();
    private static final XpRepository xpRepository = new XpRepository();
    private static final GmsRepository gmsRepository = new GmsRepository();
    private static final FakeLocationRepository fakeLocationRepository = new FakeLocationRepository();

    private InjectionUtil() {
    }

    public final AppsFactory getAppsFactory() {
        return new AppsFactory(appsRepository);
    }

    public final ListFactory getListFactory() {
        return new ListFactory(appsRepository);
    }

    public final XpFactory getXpFactory() {
        return new XpFactory(xpRepository);
    }

    public final GmsFactory getGmsFactory() {
        return new GmsFactory(gmsRepository);
    }

    public final FakeLocationFactory getFakeLocationFactory() {
        return new FakeLocationFactory(fakeLocationRepository);
    }
}
