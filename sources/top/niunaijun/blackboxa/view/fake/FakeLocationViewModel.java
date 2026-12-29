package top.niunaijun.blackboxa.view.fake;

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
import top.niunaijun.blackbox.entity.location.BLocation;
import top.niunaijun.blackboxa.bean.FakeLocationBean;
import top.niunaijun.blackboxa.data.FakeLocationRepository;
import top.niunaijun.blackboxa.view.base.BaseViewModel;

/* JADX INFO: compiled from: FakeLocationViewModel.kt */
/* JADX INFO: loaded from: classes2.dex */
@Metadata(bv = {1, 0, 3}, d1 = {"\u0000>\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\u0018\u00002\u00020\u0001B\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0002\u0010\u0004J\u000e\u0010\u000b\u001a\u00020\f2\u0006\u0010\r\u001a\u00020\u000eJ\u001e\u0010\u000f\u001a\u00020\f2\u0006\u0010\u0010\u001a\u00020\u000e2\u0006\u0010\u0011\u001a\u00020\u00122\u0006\u0010\u0013\u001a\u00020\u0014J\u001e\u0010\u0015\u001a\u00020\f2\u0006\u0010\u0010\u001a\u00020\u000e2\u0006\u0010\u0011\u001a\u00020\u00122\u0006\u0010\u0016\u001a\u00020\u000eR\u001d\u0010\u0005\u001a\u000e\u0012\n\u0012\b\u0012\u0004\u0012\u00020\b0\u00070\u0006¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\nR\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\u0017"}, d2 = {"Ltop/niunaijun/blackboxa/view/fake/FakeLocationViewModel;", "Ltop/niunaijun/blackboxa/view/base/BaseViewModel;", "mRepo", "Ltop/niunaijun/blackboxa/data/FakeLocationRepository;", "(Ltop/niunaijun/blackboxa/data/FakeLocationRepository;)V", "appsLiveData", "Landroidx/lifecycle/MutableLiveData;", "", "Ltop/niunaijun/blackboxa/bean/FakeLocationBean;", "getAppsLiveData", "()Landroidx/lifecycle/MutableLiveData;", "getInstallAppList", "", "userID", "", "setLocation", "userId", "pkg", "", "location", "Ltop/niunaijun/blackbox/entity/location/BLocation;", "setPattern", "pattern", "app_BlackBox64Release"}, k = 1, mv = {1, 4, 2})
public final class FakeLocationViewModel extends BaseViewModel {
    private final MutableLiveData<List<FakeLocationBean>> appsLiveData;
    private final FakeLocationRepository mRepo;

    public FakeLocationViewModel(FakeLocationRepository mRepo) {
        Intrinsics.checkNotNullParameter(mRepo, "mRepo");
        this.mRepo = mRepo;
        this.appsLiveData = new MutableLiveData<>();
    }

    public final MutableLiveData<List<FakeLocationBean>> getAppsLiveData() {
        return this.appsLiveData;
    }

    /* JADX INFO: renamed from: top.niunaijun.blackboxa.view.fake.FakeLocationViewModel$getInstallAppList$1, reason: invalid class name */
    /* JADX INFO: compiled from: FakeLocationViewModel.kt */
    @Metadata(bv = {1, 0, 3}, d1 = {"\u0000\u000e\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u008a@¢\u0006\u0004\b\u0003\u0010\u0004"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;", "invoke", "(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;"}, k = 3, mv = {1, 4, 2})
    @DebugMetadata(c = "top.niunaijun.blackboxa.view.fake.FakeLocationViewModel$getInstallAppList$1", f = "FakeLocationViewModel.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    static final class AnonymousClass1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ int $userID;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass1(int i, Continuation continuation) {
            super(2, continuation);
            this.$userID = i;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> completion) {
            Intrinsics.checkNotNullParameter(completion, "completion");
            return FakeLocationViewModel.this.new AnonymousClass1(this.$userID, completion);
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
            FakeLocationViewModel.this.mRepo.getInstalledAppList(this.$userID, FakeLocationViewModel.this.getAppsLiveData());
            return Unit.INSTANCE;
        }
    }

    public final void getInstallAppList(int userID) {
        launchOnUI(new AnonymousClass1(userID, null));
    }

    /* JADX INFO: renamed from: top.niunaijun.blackboxa.view.fake.FakeLocationViewModel$setPattern$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: FakeLocationViewModel.kt */
    @Metadata(bv = {1, 0, 3}, d1 = {"\u0000\u000e\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u008a@¢\u0006\u0004\b\u0003\u0010\u0004"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;", "invoke", "(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;"}, k = 3, mv = {1, 4, 2})
    @DebugMetadata(c = "top.niunaijun.blackboxa.view.fake.FakeLocationViewModel$setPattern$1", f = "FakeLocationViewModel.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    static final class C02161 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ int $pattern;
        final /* synthetic */ String $pkg;
        final /* synthetic */ int $userId;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C02161(int i, String str, int i2, Continuation continuation) {
            super(2, continuation);
            this.$userId = i;
            this.$pkg = str;
            this.$pattern = i2;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> completion) {
            Intrinsics.checkNotNullParameter(completion, "completion");
            return FakeLocationViewModel.this.new C02161(this.$userId, this.$pkg, this.$pattern, completion);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C02161) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) throws Throwable {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            FakeLocationViewModel.this.mRepo.setPattern(this.$userId, this.$pkg, this.$pattern);
            return Unit.INSTANCE;
        }
    }

    public final void setPattern(int userId, String pkg, int pattern) {
        Intrinsics.checkNotNullParameter(pkg, "pkg");
        launchOnUI(new C02161(userId, pkg, pattern, null));
    }

    /* JADX INFO: renamed from: top.niunaijun.blackboxa.view.fake.FakeLocationViewModel$setLocation$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: FakeLocationViewModel.kt */
    @Metadata(bv = {1, 0, 3}, d1 = {"\u0000\u000e\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u008a@¢\u0006\u0004\b\u0003\u0010\u0004"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;", "invoke", "(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;"}, k = 3, mv = {1, 4, 2})
    @DebugMetadata(c = "top.niunaijun.blackboxa.view.fake.FakeLocationViewModel$setLocation$1", f = "FakeLocationViewModel.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    static final class C02151 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ BLocation $location;
        final /* synthetic */ String $pkg;
        final /* synthetic */ int $userId;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C02151(int i, String str, BLocation bLocation, Continuation continuation) {
            super(2, continuation);
            this.$userId = i;
            this.$pkg = str;
            this.$location = bLocation;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> completion) {
            Intrinsics.checkNotNullParameter(completion, "completion");
            return FakeLocationViewModel.this.new C02151(this.$userId, this.$pkg, this.$location, completion);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C02151) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) throws Throwable {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            FakeLocationViewModel.this.mRepo.setLocation(this.$userId, this.$pkg, this.$location);
            return Unit.INSTANCE;
        }
    }

    public final void setLocation(int userId, String pkg, BLocation location) {
        Intrinsics.checkNotNullParameter(pkg, "pkg");
        Intrinsics.checkNotNullParameter(location, "location");
        launchOnUI(new C02151(userId, pkg, location, null));
    }
}
