package top.niunaijun.blackboxa.view.gms;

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
import top.niunaijun.blackboxa.bean.GmsBean;
import top.niunaijun.blackboxa.bean.GmsInstallBean;
import top.niunaijun.blackboxa.data.GmsRepository;
import top.niunaijun.blackboxa.view.base.BaseViewModel;

/* JADX INFO: compiled from: GmsViewModel.kt */
/* JADX INFO: loaded from: classes2.dex */
@Metadata(bv = {1, 0, 3}, d1 = {"\u0000:\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u0002\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\u0018\u00002\u00020\u0001B\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0002\u0010\u0004J\u0006\u0010\u000e\u001a\u00020\u000fJ\u000e\u0010\u0010\u001a\u00020\u000f2\u0006\u0010\u0011\u001a\u00020\u0012J\u000e\u0010\u0013\u001a\u00020\u000f2\u0006\u0010\u0011\u001a\u00020\u0012R\u001d\u0010\u0005\u001a\u000e\u0012\n\u0012\b\u0012\u0004\u0012\u00020\b0\u00070\u0006¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\nR\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004¢\u0006\u0002\n\u0000R\u0017\u0010\u000b\u001a\b\u0012\u0004\u0012\u00020\f0\u0006¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\n¨\u0006\u0014"}, d2 = {"Ltop/niunaijun/blackboxa/view/gms/GmsViewModel;", "Ltop/niunaijun/blackboxa/view/base/BaseViewModel;", "mRepo", "Ltop/niunaijun/blackboxa/data/GmsRepository;", "(Ltop/niunaijun/blackboxa/data/GmsRepository;)V", "mInstalledLiveData", "Landroidx/lifecycle/MutableLiveData;", "", "Ltop/niunaijun/blackboxa/bean/GmsBean;", "getMInstalledLiveData", "()Landroidx/lifecycle/MutableLiveData;", "mUpdateInstalledLiveData", "Ltop/niunaijun/blackboxa/bean/GmsInstallBean;", "getMUpdateInstalledLiveData", "getInstalledUser", "", "installGms", "userID", "", "uninstallGms", "app_BlackBox64Release"}, k = 1, mv = {1, 4, 2})
public final class GmsViewModel extends BaseViewModel {
    private final MutableLiveData<List<GmsBean>> mInstalledLiveData;
    private final GmsRepository mRepo;
    private final MutableLiveData<GmsInstallBean> mUpdateInstalledLiveData;

    public GmsViewModel(GmsRepository mRepo) {
        Intrinsics.checkNotNullParameter(mRepo, "mRepo");
        this.mRepo = mRepo;
        this.mInstalledLiveData = new MutableLiveData<>();
        this.mUpdateInstalledLiveData = new MutableLiveData<>();
    }

    public final MutableLiveData<List<GmsBean>> getMInstalledLiveData() {
        return this.mInstalledLiveData;
    }

    public final MutableLiveData<GmsInstallBean> getMUpdateInstalledLiveData() {
        return this.mUpdateInstalledLiveData;
    }

    /* JADX INFO: renamed from: top.niunaijun.blackboxa.view.gms.GmsViewModel$getInstalledUser$1, reason: invalid class name */
    /* JADX INFO: compiled from: GmsViewModel.kt */
    @Metadata(bv = {1, 0, 3}, d1 = {"\u0000\u000e\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u008a@¢\u0006\u0004\b\u0003\u0010\u0004"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;", "invoke", "(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;"}, k = 3, mv = {1, 4, 2})
    @DebugMetadata(c = "top.niunaijun.blackboxa.view.gms.GmsViewModel$getInstalledUser$1", f = "GmsViewModel.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    static final class AnonymousClass1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        int label;

        AnonymousClass1(Continuation continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> completion) {
            Intrinsics.checkNotNullParameter(completion, "completion");
            return GmsViewModel.this.new AnonymousClass1(completion);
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
            GmsViewModel.this.mRepo.getGmsInstalledList(GmsViewModel.this.getMInstalledLiveData());
            return Unit.INSTANCE;
        }
    }

    public final void getInstalledUser() {
        launchOnUI(new AnonymousClass1(null));
    }

    /* JADX INFO: renamed from: top.niunaijun.blackboxa.view.gms.GmsViewModel$installGms$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: GmsViewModel.kt */
    @Metadata(bv = {1, 0, 3}, d1 = {"\u0000\u000e\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u008a@¢\u0006\u0004\b\u0003\u0010\u0004"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;", "invoke", "(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;"}, k = 3, mv = {1, 4, 2})
    @DebugMetadata(c = "top.niunaijun.blackboxa.view.gms.GmsViewModel$installGms$1", f = "GmsViewModel.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    static final class C02201 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ int $userID;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C02201(int i, Continuation continuation) {
            super(2, continuation);
            this.$userID = i;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> completion) {
            Intrinsics.checkNotNullParameter(completion, "completion");
            return GmsViewModel.this.new C02201(this.$userID, completion);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C02201) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) throws Throwable {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            GmsViewModel.this.mRepo.installGms(this.$userID, GmsViewModel.this.getMUpdateInstalledLiveData());
            return Unit.INSTANCE;
        }
    }

    public final void installGms(int userID) {
        launchOnUI(new C02201(userID, null));
    }

    /* JADX INFO: renamed from: top.niunaijun.blackboxa.view.gms.GmsViewModel$uninstallGms$1, reason: invalid class name and case insensitive filesystem */
    /* JADX INFO: compiled from: GmsViewModel.kt */
    @Metadata(bv = {1, 0, 3}, d1 = {"\u0000\u000e\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u008a@¢\u0006\u0004\b\u0003\u0010\u0004"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;", "invoke", "(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;"}, k = 3, mv = {1, 4, 2})
    @DebugMetadata(c = "top.niunaijun.blackboxa.view.gms.GmsViewModel$uninstallGms$1", f = "GmsViewModel.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    static final class C02211 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ int $userID;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C02211(int i, Continuation continuation) {
            super(2, continuation);
            this.$userID = i;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> completion) {
            Intrinsics.checkNotNullParameter(completion, "completion");
            return GmsViewModel.this.new C02211(this.$userID, completion);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C02211) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) throws Throwable {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            GmsViewModel.this.mRepo.uninstallGms(this.$userID, GmsViewModel.this.getMUpdateInstalledLiveData());
            return Unit.INSTANCE;
        }
    }

    public final void uninstallGms(int userID) {
        launchOnUI(new C02211(userID, null));
    }
}
