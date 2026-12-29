package top.niunaijun.blackboxa.view.apps;

import androidx.lifecycle.MutableLiveData;
import java.util.List;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlinx.coroutines.CoroutineScope;
import top.niunaijun.blackboxa.bean.AppInfo;
import top.niunaijun.blackboxa.data.AppsRepository;
import top.niunaijun.blackboxa.view.base.BaseViewModel;

/* JADX INFO: compiled from: AppsViewModel.kt */
/* JADX INFO: loaded from: classes2.dex */
@Metadata(bv = {1, 0, 3}, d1 = {"\u0000B\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0002\b\u0004\n\u0002\u0010\u0002\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\t\u0018\u00002\u00020\u0001B\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0002\u0010\u0004J\u0016\u0010\u0013\u001a\u00020\u00142\u0006\u0010\u0015\u001a\u00020\u000f2\u0006\u0010\u0016\u001a\u00020\u0017J\u000e\u0010\u0018\u001a\u00020\u00142\u0006\u0010\u0019\u001a\u00020\u0017J\u0016\u0010\u001a\u001a\u00020\u00142\u0006\u0010\u001b\u001a\u00020\u000f2\u0006\u0010\u0016\u001a\u00020\u0017J\u0016\u0010\u001c\u001a\u00020\u00142\u0006\u0010\u0015\u001a\u00020\u000f2\u0006\u0010\u0016\u001a\u00020\u0017J\u0016\u0010\u001d\u001a\u00020\u00142\u0006\u0010\u0015\u001a\u00020\u000f2\u0006\u0010\u0016\u001a\u00020\u0017J\u001c\u0010\u001e\u001a\u00020\u00142\u0006\u0010\u0016\u001a\u00020\u00172\f\u0010\u001f\u001a\b\u0012\u0004\u0012\u00020\b0\u0007R\u001d\u0010\u0005\u001a\u000e\u0012\n\u0012\b\u0012\u0004\u0012\u00020\b0\u00070\u0006¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\nR\u0017\u0010\u000b\u001a\b\u0012\u0004\u0012\u00020\f0\u0006¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\nR\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004¢\u0006\u0002\n\u0000R\u0017\u0010\u000e\u001a\b\u0012\u0004\u0012\u00020\u000f0\u0006¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\nR\u0017\u0010\u0011\u001a\b\u0012\u0004\u0012\u00020\f0\u0006¢\u0006\b\n\u0000\u001a\u0004\b\u0012\u0010\n¨\u0006 "}, d2 = {"Ltop/niunaijun/blackboxa/view/apps/AppsViewModel;", "Ltop/niunaijun/blackboxa/view/base/BaseViewModel;", "repo", "Ltop/niunaijun/blackboxa/data/AppsRepository;", "(Ltop/niunaijun/blackboxa/data/AppsRepository;)V", "appsLiveData", "Landroidx/lifecycle/MutableLiveData;", "", "Ltop/niunaijun/blackboxa/bean/AppInfo;", "getAppsLiveData", "()Landroidx/lifecycle/MutableLiveData;", "launchLiveData", "", "getLaunchLiveData", "resultLiveData", "", "getResultLiveData", "updateSortLiveData", "getUpdateSortLiveData", "clearApkData", "", "packageName", "userID", "", "getInstalledApps", "userId", "install", "source", "launchApk", "unInstall", "updateApkOrder", "dataList", "app_BlackBox64Release"}, k = 1, mv = {1, 4, 2})
public final class AppsViewModel extends BaseViewModel {
    private final MutableLiveData<List<AppInfo>> appsLiveData;
    private final MutableLiveData<Boolean> launchLiveData;
    private final AppsRepository repo;
    private final MutableLiveData<String> resultLiveData;
    private final MutableLiveData<Boolean> updateSortLiveData;

    public AppsViewModel(AppsRepository repo) {
        Intrinsics.checkNotNullParameter(repo, "repo");
        this.repo = repo;
        this.appsLiveData = new MutableLiveData<>();
        this.resultLiveData = new MutableLiveData<>();
        this.launchLiveData = new MutableLiveData<>();
        this.updateSortLiveData = new MutableLiveData<>();
    }

    public final MutableLiveData<List<AppInfo>> getAppsLiveData() {
        return this.appsLiveData;
    }

    public final MutableLiveData<String> getResultLiveData() {
        return this.resultLiveData;
    }

    public final MutableLiveData<Boolean> getLaunchLiveData() {
        return this.launchLiveData;
    }

    public final MutableLiveData<Boolean> getUpdateSortLiveData() {
        return this.updateSortLiveData;
    }

    /* JADX INFO: renamed from: top.niunaijun.blackboxa.view.apps.AppsViewModel$getInstalledApps$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: AppsViewModel.kt */
    @Metadata(bv = {1, 0, 3}, d1 = {"\u0000\u000e\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u008a@¢\u0006\u0004\b\u0003\u0010\u0004"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;", "invoke", "(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;"}, k = 3, mv = {1, 4, 2})
    @DebugMetadata(c = "top.niunaijun.blackboxa.view.apps.AppsViewModel$getInstalledApps$1", f = "AppsViewModel.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    static final class C02091 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ int $userId;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C02091(int i, Continuation continuation) {
            super(2, continuation);
            this.$userId = i;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> completion) {
            Intrinsics.checkNotNullParameter(completion, "completion");
            return AppsViewModel.this.new C02091(this.$userId, completion);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C02091) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) throws Throwable {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            AppsViewModel.this.repo.getVmInstallList(this.$userId, AppsViewModel.this.getAppsLiveData());
            return Unit.INSTANCE;
        }
    }

    public final void getInstalledApps(int userId) {
        launchOnUI(new C02091(userId, null));
    }

    /* JADX INFO: renamed from: top.niunaijun.blackboxa.view.apps.AppsViewModel$install$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: AppsViewModel.kt */
    @Metadata(bv = {1, 0, 3}, d1 = {"\u0000\u000e\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u008a@¢\u0006\u0004\b\u0003\u0010\u0004"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;", "invoke", "(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;"}, k = 3, mv = {1, 4, 2})
    @DebugMetadata(c = "top.niunaijun.blackboxa.view.apps.AppsViewModel$install$1", f = "AppsViewModel.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    static final class C02101 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ String $source;
        final /* synthetic */ int $userID;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C02101(String str, int i, Continuation continuation) {
            super(2, continuation);
            this.$source = str;
            this.$userID = i;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> completion) {
            Intrinsics.checkNotNullParameter(completion, "completion");
            return AppsViewModel.this.new C02101(this.$source, this.$userID, completion);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C02101) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) throws Throwable {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            AppsViewModel.this.repo.installApk(this.$source, this.$userID, AppsViewModel.this.getResultLiveData());
            return Unit.INSTANCE;
        }
    }

    public final void install(String source, int userID) {
        Intrinsics.checkNotNullParameter(source, "source");
        launchOnUI(new C02101(source, userID, null));
    }

    /* JADX INFO: renamed from: top.niunaijun.blackboxa.view.apps.AppsViewModel$unInstall$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: AppsViewModel.kt */
    @Metadata(bv = {1, 0, 3}, d1 = {"\u0000\u000e\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u008a@¢\u0006\u0004\b\u0003\u0010\u0004"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;", "invoke", "(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;"}, k = 3, mv = {1, 4, 2})
    @DebugMetadata(c = "top.niunaijun.blackboxa.view.apps.AppsViewModel$unInstall$1", f = "AppsViewModel.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    static final class C02121 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ String $packageName;
        final /* synthetic */ int $userID;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C02121(String str, int i, Continuation continuation) {
            super(2, continuation);
            this.$packageName = str;
            this.$userID = i;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> completion) {
            Intrinsics.checkNotNullParameter(completion, "completion");
            return AppsViewModel.this.new C02121(this.$packageName, this.$userID, completion);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C02121) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) throws Throwable {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            AppsViewModel.this.repo.unInstall(this.$packageName, this.$userID, AppsViewModel.this.getResultLiveData());
            return Unit.INSTANCE;
        }
    }

    public final void unInstall(String packageName, int userID) {
        Intrinsics.checkNotNullParameter(packageName, "packageName");
        launchOnUI(new C02121(packageName, userID, null));
    }

    /* JADX INFO: renamed from: top.niunaijun.blackboxa.view.apps.AppsViewModel$clearApkData$1, reason: invalid class name */
    /* JADX INFO: compiled from: AppsViewModel.kt */
    @Metadata(bv = {1, 0, 3}, d1 = {"\u0000\u000e\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u008a@¢\u0006\u0004\b\u0003\u0010\u0004"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;", "invoke", "(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;"}, k = 3, mv = {1, 4, 2})
    @DebugMetadata(c = "top.niunaijun.blackboxa.view.apps.AppsViewModel$clearApkData$1", f = "AppsViewModel.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    static final class AnonymousClass1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ String $packageName;
        final /* synthetic */ int $userID;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass1(String str, int i, Continuation continuation) {
            super(2, continuation);
            this.$packageName = str;
            this.$userID = i;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> completion) {
            Intrinsics.checkNotNullParameter(completion, "completion");
            return AppsViewModel.this.new AnonymousClass1(this.$packageName, this.$userID, completion);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) throws Throwable {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            AppsViewModel.this.repo.clearApkData(this.$packageName, this.$userID, AppsViewModel.this.getResultLiveData());
            return Unit.INSTANCE;
        }
    }

    public final void clearApkData(String packageName, int userID) {
        Intrinsics.checkNotNullParameter(packageName, "packageName");
        launchOnUI(new AnonymousClass1(packageName, userID, null));
    }

    /* JADX INFO: renamed from: top.niunaijun.blackboxa.view.apps.AppsViewModel$launchApk$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: AppsViewModel.kt */
    @Metadata(bv = {1, 0, 3}, d1 = {"\u0000\u000e\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u008a@¢\u0006\u0004\b\u0003\u0010\u0004"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;", "invoke", "(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;"}, k = 3, mv = {1, 4, 2})
    @DebugMetadata(c = "top.niunaijun.blackboxa.view.apps.AppsViewModel$launchApk$1", f = "AppsViewModel.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    static final class C02111 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ String $packageName;
        final /* synthetic */ int $userID;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C02111(String str, int i, Continuation continuation) {
            super(2, continuation);
            this.$packageName = str;
            this.$userID = i;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> completion) {
            Intrinsics.checkNotNullParameter(completion, "completion");
            return AppsViewModel.this.new C02111(this.$packageName, this.$userID, completion);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C02111) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) throws Throwable {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            AppsViewModel.this.repo.launchApk(this.$packageName, this.$userID, AppsViewModel.this.getLaunchLiveData());
            return Unit.INSTANCE;
        }
    }

    public final void launchApk(String packageName, int userID) {
        Intrinsics.checkNotNullParameter(packageName, "packageName");
        launchOnUI(new C02111(packageName, userID, null));
    }

    /* JADX INFO: renamed from: top.niunaijun.blackboxa.view.apps.AppsViewModel$updateApkOrder$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: AppsViewModel.kt */
    @Metadata(bv = {1, 0, 3}, d1 = {"\u0000\u000e\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u008a@¢\u0006\u0004\b\u0003\u0010\u0004"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;", "invoke", "(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;"}, k = 3, mv = {1, 4, 2})
    @DebugMetadata(c = "top.niunaijun.blackboxa.view.apps.AppsViewModel$updateApkOrder$1", f = "AppsViewModel.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    static final class C02131 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ List $dataList;
        final /* synthetic */ int $userID;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C02131(int i, List list, Continuation continuation) {
            super(2, continuation);
            this.$userID = i;
            this.$dataList = list;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> completion) {
            Intrinsics.checkNotNullParameter(completion, "completion");
            return AppsViewModel.this.new C02131(this.$userID, this.$dataList, completion);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C02131) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) throws Throwable {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            AppsViewModel.this.repo.updateApkOrder(this.$userID, this.$dataList);
            return Unit.INSTANCE;
        }
    }

    public final void updateApkOrder(int userID, List<AppInfo> dataList) {
        Intrinsics.checkNotNullParameter(dataList, "dataList");
        launchOnUI(new C02131(userID, dataList, null));
    }
}
