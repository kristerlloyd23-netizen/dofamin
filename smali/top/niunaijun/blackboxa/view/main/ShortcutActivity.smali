###### Class top.niunaijun.blackboxa.view.main.ShortcutActivity (top.niunaijun.blackboxa.view.main.ShortcutActivity)
.class public final Ltop/niunaijun/blackboxa/view/main/ShortcutActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "ShortcutActivity.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u0018\u00002\u00020\u0001B\u0005\u00a2\u0006\u0002\u0010\u0002J\u0012\u0010\u0003\u001a\u00020\u00042\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u0006H\u0014\u00a8\u0006\u0007"
    }
    d2 = {
        "Ltop/niunaijun/blackboxa/view/main/ShortcutActivity;",
        "Landroidx/appcompat/app/AppCompatActivity;",
        "()V",
        "onCreate",
        "",
        "savedInstanceState",
        "Landroid/os/Bundle;",
        "app_BlackBox64Release"
    }
    k = 0x1
    mv = {
        0x1,
        0x4,
        0x2
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 15
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .registers 10

    .line 18
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    .line 20
    invoke-virtual {p0}, Ltop/niunaijun/blackboxa/view/main/ShortcutActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "pkg"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 21
    invoke-virtual {p0}, Ltop/niunaijun/blackboxa/view/main/ShortcutActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "userId"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    .line 23
    invoke-static {p0}, Landroidx/lifecycle/LifecycleOwnerKt;->getLifecycleScope(Landroidx/lifecycle/LifecycleOwner;)Landroidx/lifecycle/LifecycleCoroutineScope;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Lkotlinx/coroutines/CoroutineScope;

    new-instance v1, Ltop/niunaijun/blackboxa/view/main/ShortcutActivity$onCreate$1;

    const/4 v3, 0x0

    invoke-direct {v1, p0, p1, v0, v3}, Ltop/niunaijun/blackboxa/view/main/ShortcutActivity$onCreate$1;-><init>(Ltop/niunaijun/blackboxa/view/main/ShortcutActivity;Ljava/lang/String;ILkotlin/coroutines/Continuation;)V

    move-object v5, v1

    check-cast v5, Lkotlin/jvm/functions/Function2;

    const/4 v4, 0x0

    const/4 v6, 0x3

    const/4 v7, 0x0

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

###### Class top.niunaijun.blackboxa.view.main.ShortcutActivity.AnonymousClass1 (top.niunaijun.blackboxa.view.main.ShortcutActivity$onCreate$1)
.class final Ltop/niunaijun/blackboxa/view/main/ShortcutActivity$onCreate$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "ShortcutActivity.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ltop/niunaijun/blackboxa/view/main/ShortcutActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/coroutines/jvm/internal/SuspendLambda;",
        "Lkotlin/jvm/functions/Function2<",
        "Lkotlinx/coroutines/CoroutineScope;",
        "Lkotlin/coroutines/Continuation<",
        "-",
        "Lkotlin/Unit;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000\u000e\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u008a@\u00a2\u0006\u0004\u0008\u0003\u0010\u0004"
    }
    d2 = {
        "<anonymous>",
        "",
        "Lkotlinx/coroutines/CoroutineScope;",
        "invoke",
        "(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;"
    }
    k = 0x3
    mv = {
        0x1,
        0x4,
        0x2
    }
.end annotation

.annotation runtime Lkotlin/coroutines/jvm/internal/DebugMetadata;
    c = "top.niunaijun.blackboxa.view.main.ShortcutActivity$onCreate$1"
    f = "ShortcutActivity.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $pkg:Ljava/lang/String;

.field final synthetic $userID:I

.field label:I

.field final synthetic this$0:Ltop/niunaijun/blackboxa/view/main/ShortcutActivity;


# direct methods
.method constructor <init>(Ltop/niunaijun/blackboxa/view/main/ShortcutActivity;Ljava/lang/String;ILkotlin/coroutines/Continuation;)V
    .registers 5

    iput-object p1, p0, Ltop/niunaijun/blackboxa/view/main/ShortcutActivity$onCreate$1;->this$0:Ltop/niunaijun/blackboxa/view/main/ShortcutActivity;

    iput-object p2, p0, Ltop/niunaijun/blackboxa/view/main/ShortcutActivity$onCreate$1;->$pkg:Ljava/lang/String;

    iput p3, p0, Ltop/niunaijun/blackboxa/view/main/ShortcutActivity$onCreate$1;->$userID:I

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Lkotlin/coroutines/Continuation<",
            "*>;)",
            "Lkotlin/coroutines/Continuation<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation

    const-string p1, "completion"

    invoke-static {p2, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p1, Ltop/niunaijun/blackboxa/view/main/ShortcutActivity$onCreate$1;

    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/main/ShortcutActivity$onCreate$1;->this$0:Ltop/niunaijun/blackboxa/view/main/ShortcutActivity;

    iget-object v1, p0, Ltop/niunaijun/blackboxa/view/main/ShortcutActivity$onCreate$1;->$pkg:Ljava/lang/String;

    iget v2, p0, Ltop/niunaijun/blackboxa/view/main/ShortcutActivity$onCreate$1;->$userID:I

    invoke-direct {p1, v0, v1, v2, p2}, Ltop/niunaijun/blackboxa/view/main/ShortcutActivity$onCreate$1;-><init>(Ltop/niunaijun/blackboxa/view/main/ShortcutActivity;Ljava/lang/String;ILkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Ltop/niunaijun/blackboxa/view/main/ShortcutActivity$onCreate$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Ltop/niunaijun/blackboxa/view/main/ShortcutActivity$onCreate$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Ltop/niunaijun/blackboxa/view/main/ShortcutActivity$onCreate$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 23
    iget v0, p0, Ltop/niunaijun/blackboxa/view/main/ShortcutActivity$onCreate$1;->label:I

    if-nez v0, :cond_1d

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 24
    invoke-static {}, Ltop/niunaijun/blackbox/BlackBoxCore;->get()Ltop/niunaijun/blackbox/BlackBoxCore;

    move-result-object p1

    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/main/ShortcutActivity$onCreate$1;->$pkg:Ljava/lang/String;

    iget v1, p0, Ltop/niunaijun/blackboxa/view/main/ShortcutActivity$onCreate$1;->$userID:I

    invoke-virtual {p1, v0, v1}, Ltop/niunaijun/blackbox/BlackBoxCore;->launchApk(Ljava/lang/String;I)Z

    .line 25
    iget-object p1, p0, Ltop/niunaijun/blackboxa/view/main/ShortcutActivity$onCreate$1;->this$0:Ltop/niunaijun/blackboxa/view/main/ShortcutActivity;

    invoke-virtual {p1}, Ltop/niunaijun/blackboxa/view/main/ShortcutActivity;->finish()V

    .line 26
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    :cond_1d
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
