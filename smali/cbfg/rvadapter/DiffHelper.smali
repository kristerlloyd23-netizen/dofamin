###### Class cbfg.rvadapter.DiffHelper (cbfg.rvadapter.DiffHelper)
.class public final Lcbfg/rvadapter/DiffHelper;
.super Ljava/lang/Object;
.source "DiffHelper.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcbfg/rvadapter/DiffHelper$BDiffCallback;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000>\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010 \n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0002\u0008\u0002\u0018\u0000*\u0008\u0008\u0000\u0010\u0001*\u00020\u00022\u00020\u0002:\u0001\u0017B!\u0012\u000c\u0010\u0003\u001a\u0008\u0012\u0004\u0012\u00028\u00000\u0004\u0012\u000c\u0010\u0005\u001a\u0008\u0012\u0004\u0012\u00028\u00000\u0006\u00a2\u0006\u0002\u0010\u0007J\u0016\u0010\u0010\u001a\u00020\u00112\u000c\u0010\u000e\u001a\u0008\u0012\u0004\u0012\u00028\u00000\u000fH\u0007J\u001a\u0010\u0012\u001a\u00020\u00132\u0006\u0010\u0014\u001a\u00020\u00112\u0008\u0008\u0002\u0010\u0015\u001a\u00020\u0016H\u0007R\u0014\u0010\u0003\u001a\u0008\u0012\u0004\u0012\u00028\u00000\u0004X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0005\u001a\u0008\u0012\u0004\u0012\u00028\u00000\u0006X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001b\u0010\u0008\u001a\u00020\t8BX\u0082\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\u000c\u0010\r\u001a\u0004\u0008\n\u0010\u000bR\u0014\u0010\u000e\u001a\u0008\u0012\u0004\u0012\u00028\u00000\u000fX\u0082.\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0018"
    }
    d2 = {
        "Lcbfg/rvadapter/DiffHelper;",
        "T",
        "",
        "adapter",
        "Lcbfg/rvadapter/RVAdapter;",
        "bDiffCallback",
        "Lcbfg/rvadapter/DiffHelper$BDiffCallback;",
        "(Lcbfg/rvadapter/RVAdapter;Lcbfg/rvadapter/DiffHelper$BDiffCallback;)V",
        "diffCallback",
        "Landroidx/recyclerview/widget/DiffUtil$Callback;",
        "getDiffCallback",
        "()Landroidx/recyclerview/widget/DiffUtil$Callback;",
        "diffCallback$delegate",
        "Lkotlin/Lazy;",
        "newItems",
        "",
        "calculateDiff",
        "Landroidx/recyclerview/widget/DiffUtil$DiffResult;",
        "dispatchUpdates",
        "",
        "diffResult",
        "clearSelections",
        "",
        "BDiffCallback",
        "adapter_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x5,
        0x1
    }
    xi = 0x30
.end annotation


# instance fields
.field private final adapter:Lcbfg/rvadapter/RVAdapter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcbfg/rvadapter/RVAdapter<",
            "TT;>;"
        }
    .end annotation
.end field

.field private final bDiffCallback:Lcbfg/rvadapter/DiffHelper$BDiffCallback;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcbfg/rvadapter/DiffHelper$BDiffCallback<",
            "TT;>;"
        }
    .end annotation
.end field

.field private final diffCallback$delegate:Lkotlin/Lazy;

.field private newItems:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "+TT;>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>(Lcbfg/rvadapter/RVAdapter;Lcbfg/rvadapter/DiffHelper$BDiffCallback;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcbfg/rvadapter/RVAdapter<",
            "TT;>;",
            "Lcbfg/rvadapter/DiffHelper$BDiffCallback<",
            "TT;>;)V"
        }
    .end annotation

    const-string v0, "adapter"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "bDiffCallback"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 13
    iput-object p1, p0, Lcbfg/rvadapter/DiffHelper;->adapter:Lcbfg/rvadapter/RVAdapter;

    .line 14
    iput-object p2, p0, Lcbfg/rvadapter/DiffHelper;->bDiffCallback:Lcbfg/rvadapter/DiffHelper$BDiffCallback;

    .line 18
    new-instance p1, Lcbfg/rvadapter/DiffHelper$diffCallback$2;

    invoke-direct {p1, p0}, Lcbfg/rvadapter/DiffHelper$diffCallback$2;-><init>(Lcbfg/rvadapter/DiffHelper;)V

    check-cast p1, Lkotlin/jvm/functions/Function0;

    invoke-static {p1}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object p1

    iput-object p1, p0, Lcbfg/rvadapter/DiffHelper;->diffCallback$delegate:Lkotlin/Lazy;

    return-void
.end method

.method public static final synthetic access$getAdapter$p(Lcbfg/rvadapter/DiffHelper;)Lcbfg/rvadapter/RVAdapter;
    .registers 1

    .line 12
    iget-object p0, p0, Lcbfg/rvadapter/DiffHelper;->adapter:Lcbfg/rvadapter/RVAdapter;

    return-object p0
.end method

.method public static final synthetic access$getBDiffCallback$p(Lcbfg/rvadapter/DiffHelper;)Lcbfg/rvadapter/DiffHelper$BDiffCallback;
    .registers 1

    .line 12
    iget-object p0, p0, Lcbfg/rvadapter/DiffHelper;->bDiffCallback:Lcbfg/rvadapter/DiffHelper$BDiffCallback;

    return-object p0
.end method

.method public static final synthetic access$getNewItems$p(Lcbfg/rvadapter/DiffHelper;)Ljava/util/List;
    .registers 1

    .line 12
    iget-object p0, p0, Lcbfg/rvadapter/DiffHelper;->newItems:Ljava/util/List;

    return-object p0
.end method

.method public static synthetic dispatchUpdates$default(Lcbfg/rvadapter/DiffHelper;Landroidx/recyclerview/widget/DiffUtil$DiffResult;ZILjava/lang/Object;)V
    .registers 5

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_5

    const/4 p2, 0x1

    .line 60
    :cond_5
    invoke-virtual {p0, p1, p2}, Lcbfg/rvadapter/DiffHelper;->dispatchUpdates(Landroidx/recyclerview/widget/DiffUtil$DiffResult;Z)V

    return-void
.end method

.method private final getDiffCallback()Landroidx/recyclerview/widget/DiffUtil$Callback;
    .registers 2

    .line 18
    iget-object v0, p0, Lcbfg/rvadapter/DiffHelper;->diffCallback$delegate:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/recyclerview/widget/DiffUtil$Callback;

    return-object v0
.end method


# virtual methods
.method public final calculateDiff(Ljava/util/List;)Landroidx/recyclerview/widget/DiffUtil$DiffResult;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+TT;>;)",
            "Landroidx/recyclerview/widget/DiffUtil$DiffResult;"
        }
    .end annotation

    const-string v0, "newItems"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 51
    iput-object p1, p0, Lcbfg/rvadapter/DiffHelper;->newItems:Ljava/util/List;

    .line 52
    invoke-direct {p0}, Lcbfg/rvadapter/DiffHelper;->getDiffCallback()Landroidx/recyclerview/widget/DiffUtil$Callback;

    move-result-object p1

    invoke-static {p1}, Landroidx/recyclerview/widget/DiffUtil;->calculateDiff(Landroidx/recyclerview/widget/DiffUtil$Callback;)Landroidx/recyclerview/widget/DiffUtil$DiffResult;

    move-result-object p1

    const-string v0, "calculateDiff(diffCallback)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1
.end method

.method public final dispatchUpdates(Landroidx/recyclerview/widget/DiffUtil$DiffResult;Z)V
    .registers 6

    const-string v0, "diffResult"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 61
    iget-object v0, p0, Lcbfg/rvadapter/DiffHelper;->adapter:Lcbfg/rvadapter/RVAdapter;

    iget-object v1, p0, Lcbfg/rvadapter/DiffHelper;->newItems:Ljava/util/List;

    if-eqz v1, :cond_17

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p2, v2}, Lcbfg/rvadapter/RVAdapter;->setItems(Ljava/util/List;ZZ)Lcbfg/rvadapter/RVAdapter;

    .line 62
    iget-object p2, p0, Lcbfg/rvadapter/DiffHelper;->adapter:Lcbfg/rvadapter/RVAdapter;

    check-cast p2, Landroidx/recyclerview/widget/RecyclerView$Adapter;

    invoke-virtual {p1, p2}, Landroidx/recyclerview/widget/DiffUtil$DiffResult;->dispatchUpdatesTo(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    return-void

    :cond_17
    const-string p1, "newItems"

    .line 61
    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 p1, 0x0

    throw p1
.end method

###### Class cbfg.rvadapter.DiffHelper.BDiffCallback (cbfg.rvadapter.DiffHelper$BDiffCallback)
.class public interface abstract Lcbfg/rvadapter/DiffHelper$BDiffCallback;
.super Ljava/lang/Object;
.source "DiffHelper.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcbfg/rvadapter/DiffHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "BDiffCallback"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcbfg/rvadapter/DiffHelper$BDiffCallback$DefaultImpls;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0014\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0007\u0008f\u0018\u0000*\u0008\u0008\u0001\u0010\u0001*\u00020\u00022\u00020\u0002J\u001d\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00028\u00012\u0006\u0010\u0006\u001a\u00028\u0001H&\u00a2\u0006\u0002\u0010\u0007J\u001d\u0010\u0008\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00028\u00012\u0006\u0010\u0006\u001a\u00028\u0001H\u0016\u00a2\u0006\u0002\u0010\u0007J\u001f\u0010\t\u001a\u0004\u0018\u00010\u00022\u0006\u0010\u0005\u001a\u00028\u00012\u0006\u0010\u0006\u001a\u00028\u0001H&\u00a2\u0006\u0002\u0010\n\u00a8\u0006\u000b"
    }
    d2 = {
        "Lcbfg/rvadapter/DiffHelper$BDiffCallback;",
        "T",
        "",
        "areContentsTheSame",
        "",
        "oldItem",
        "newItem",
        "(Ljava/lang/Object;Ljava/lang/Object;)Z",
        "areItemsTheSame",
        "getChangePayload",
        "(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;",
        "adapter_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x5,
        0x1
    }
    xi = 0x30
.end annotation


# virtual methods
.method public abstract areContentsTheSame(Ljava/lang/Object;Ljava/lang/Object;)Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;TT;)Z"
        }
    .end annotation
.end method

.method public abstract areItemsTheSame(Ljava/lang/Object;Ljava/lang/Object;)Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;TT;)Z"
        }
    .end annotation
.end method

.method public abstract getChangePayload(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;TT;)",
            "Ljava/lang/Object;"
        }
    .end annotation
.end method

###### Class cbfg.rvadapter.DiffHelper.BDiffCallback.DefaultImpls (cbfg.rvadapter.DiffHelper$BDiffCallback$DefaultImpls)
.class public final Lcbfg/rvadapter/DiffHelper$BDiffCallback$DefaultImpls;
.super Ljava/lang/Object;
.source "DiffHelper.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcbfg/rvadapter/DiffHelper$BDiffCallback;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "DefaultImpls"
.end annotation

.annotation runtime Lkotlin/Metadata;
    k = 0x3
    mv = {
        0x1,
        0x5,
        0x1
    }
    xi = 0x30
.end annotation


# direct methods
.method public static areItemsTheSame(Lcbfg/rvadapter/DiffHelper$BDiffCallback;Ljava/lang/Object;Ljava/lang/Object;)Z
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lcbfg/rvadapter/DiffHelper$BDiffCallback<",
            "TT;>;TT;TT;)Z"
        }
    .end annotation

    const-string v0, "this"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "oldItem"

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "newItem"

    invoke-static {p2, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 75
    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

###### Class cbfg.rvadapter.DiffHelper$diffCallback$2 (cbfg.rvadapter.DiffHelper$diffCallback$2)
.class final Lcbfg/rvadapter/DiffHelper$diffCallback$2;
.super Lkotlin/jvm/internal/Lambda;
.source "DiffHelper.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcbfg/rvadapter/DiffHelper;-><init>(Lcbfg/rvadapter/RVAdapter;Lcbfg/rvadapter/DiffHelper$BDiffCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function0<",
        "Lcbfg/rvadapter/DiffHelper$diffCallback$2$1;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\r\n\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u0000*\u0001\u0001\u0010\u0000\u001a\u0008\u0012\u0004\u0012\u0002H\u00020\u0001\"\u0008\u0008\u0000\u0010\u0002*\u00020\u0003H\n"
    }
    d2 = {
        "<anonymous>",
        "cbfg/rvadapter/DiffHelper$diffCallback$2$1",
        "T",
        ""
    }
    k = 0x3
    mv = {
        0x1,
        0x5,
        0x1
    }
    xi = 0x30
.end annotation


# instance fields
.field final synthetic this$0:Lcbfg/rvadapter/DiffHelper;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcbfg/rvadapter/DiffHelper<",
            "TT;>;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lcbfg/rvadapter/DiffHelper;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcbfg/rvadapter/DiffHelper<",
            "TT;>;)V"
        }
    .end annotation

    iput-object p1, p0, Lcbfg/rvadapter/DiffHelper$diffCallback$2;->this$0:Lcbfg/rvadapter/DiffHelper;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Lcbfg/rvadapter/DiffHelper$diffCallback$2$1;
    .registers 3

    .line 19
    new-instance v0, Lcbfg/rvadapter/DiffHelper$diffCallback$2$1;

    iget-object v1, p0, Lcbfg/rvadapter/DiffHelper$diffCallback$2;->this$0:Lcbfg/rvadapter/DiffHelper;

    invoke-direct {v0, v1}, Lcbfg/rvadapter/DiffHelper$diffCallback$2$1;-><init>(Lcbfg/rvadapter/DiffHelper;)V

    return-object v0
.end method

.method public bridge synthetic invoke()Ljava/lang/Object;
    .registers 2

    .line 18
    invoke-virtual {p0}, Lcbfg/rvadapter/DiffHelper$diffCallback$2;->invoke()Lcbfg/rvadapter/DiffHelper$diffCallback$2$1;

    move-result-object v0

    return-object v0
.end method

###### Class cbfg.rvadapter.DiffHelper$diffCallback$2.AnonymousClass1 (cbfg.rvadapter.DiffHelper$diffCallback$2$1)
.class public final Lcbfg/rvadapter/DiffHelper$diffCallback$2$1;
.super Landroidx/recyclerview/widget/DiffUtil$Callback;
.source "DiffHelper.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcbfg/rvadapter/DiffHelper$diffCallback$2;->invoke()Lcbfg/rvadapter/DiffHelper$diffCallback$2$1;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000!\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0010\u0000\n\u0002\u0008\u0003*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0018\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0005H\u0016J\u0018\u0010\u0007\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0005H\u0016J\u001a\u0010\u0008\u001a\u0004\u0018\u00010\t2\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0005H\u0016J\u0008\u0010\n\u001a\u00020\u0005H\u0016J\u0008\u0010\u000b\u001a\u00020\u0005H\u0016\u00a8\u0006\u000c"
    }
    d2 = {
        "cbfg/rvadapter/DiffHelper$diffCallback$2$1",
        "Landroidx/recyclerview/widget/DiffUtil$Callback;",
        "areContentsTheSame",
        "",
        "oldItemPosition",
        "",
        "newItemPosition",
        "areItemsTheSame",
        "getChangePayload",
        "",
        "getNewListSize",
        "getOldListSize",
        "adapter_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x5,
        0x1
    }
    xi = 0x30
.end annotation


# instance fields
.field final synthetic this$0:Lcbfg/rvadapter/DiffHelper;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcbfg/rvadapter/DiffHelper<",
            "TT;>;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lcbfg/rvadapter/DiffHelper;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcbfg/rvadapter/DiffHelper<",
            "TT;>;)V"
        }
    .end annotation

    iput-object p1, p0, Lcbfg/rvadapter/DiffHelper$diffCallback$2$1;->this$0:Lcbfg/rvadapter/DiffHelper;

    .line 19
    invoke-direct {p0}, Landroidx/recyclerview/widget/DiffUtil$Callback;-><init>()V

    return-void
.end method


# virtual methods
.method public areContentsTheSame(II)Z
    .registers 5

    .line 31
    iget-object v0, p0, Lcbfg/rvadapter/DiffHelper$diffCallback$2$1;->this$0:Lcbfg/rvadapter/DiffHelper;

    invoke-static {v0}, Lcbfg/rvadapter/DiffHelper;->access$getBDiffCallback$p(Lcbfg/rvadapter/DiffHelper;)Lcbfg/rvadapter/DiffHelper$BDiffCallback;

    move-result-object v0

    .line 32
    iget-object v1, p0, Lcbfg/rvadapter/DiffHelper$diffCallback$2$1;->this$0:Lcbfg/rvadapter/DiffHelper;

    invoke-static {v1}, Lcbfg/rvadapter/DiffHelper;->access$getAdapter$p(Lcbfg/rvadapter/DiffHelper;)Lcbfg/rvadapter/RVAdapter;

    move-result-object v1

    invoke-virtual {v1}, Lcbfg/rvadapter/RVAdapter;->getItems()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    .line 33
    iget-object v1, p0, Lcbfg/rvadapter/DiffHelper$diffCallback$2$1;->this$0:Lcbfg/rvadapter/DiffHelper;

    invoke-static {v1}, Lcbfg/rvadapter/DiffHelper;->access$getNewItems$p(Lcbfg/rvadapter/DiffHelper;)Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_25

    invoke-interface {v1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    .line 31
    invoke-interface {v0, p1, p2}, Lcbfg/rvadapter/DiffHelper$BDiffCallback;->areContentsTheSame(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    return p1

    :cond_25
    const-string p1, "newItems"

    .line 33
    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 p1, 0x0

    throw p1
.end method

.method public areItemsTheSame(II)Z
    .registers 5

    .line 24
    iget-object v0, p0, Lcbfg/rvadapter/DiffHelper$diffCallback$2$1;->this$0:Lcbfg/rvadapter/DiffHelper;

    invoke-static {v0}, Lcbfg/rvadapter/DiffHelper;->access$getBDiffCallback$p(Lcbfg/rvadapter/DiffHelper;)Lcbfg/rvadapter/DiffHelper$BDiffCallback;

    move-result-object v0

    .line 25
    iget-object v1, p0, Lcbfg/rvadapter/DiffHelper$diffCallback$2$1;->this$0:Lcbfg/rvadapter/DiffHelper;

    invoke-static {v1}, Lcbfg/rvadapter/DiffHelper;->access$getAdapter$p(Lcbfg/rvadapter/DiffHelper;)Lcbfg/rvadapter/RVAdapter;

    move-result-object v1

    invoke-virtual {v1}, Lcbfg/rvadapter/RVAdapter;->getItems()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    .line 26
    iget-object v1, p0, Lcbfg/rvadapter/DiffHelper$diffCallback$2$1;->this$0:Lcbfg/rvadapter/DiffHelper;

    invoke-static {v1}, Lcbfg/rvadapter/DiffHelper;->access$getNewItems$p(Lcbfg/rvadapter/DiffHelper;)Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_25

    invoke-interface {v1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    .line 24
    invoke-interface {v0, p1, p2}, Lcbfg/rvadapter/DiffHelper$BDiffCallback;->areItemsTheSame(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    return p1

    :cond_25
    const-string p1, "newItems"

    .line 26
    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 p1, 0x0

    throw p1
.end method

.method public getChangePayload(II)Ljava/lang/Object;
    .registers 5

    .line 38
    iget-object v0, p0, Lcbfg/rvadapter/DiffHelper$diffCallback$2$1;->this$0:Lcbfg/rvadapter/DiffHelper;

    invoke-static {v0}, Lcbfg/rvadapter/DiffHelper;->access$getBDiffCallback$p(Lcbfg/rvadapter/DiffHelper;)Lcbfg/rvadapter/DiffHelper$BDiffCallback;

    move-result-object v0

    .line 39
    iget-object v1, p0, Lcbfg/rvadapter/DiffHelper$diffCallback$2$1;->this$0:Lcbfg/rvadapter/DiffHelper;

    invoke-static {v1}, Lcbfg/rvadapter/DiffHelper;->access$getAdapter$p(Lcbfg/rvadapter/DiffHelper;)Lcbfg/rvadapter/RVAdapter;

    move-result-object v1

    invoke-virtual {v1}, Lcbfg/rvadapter/RVAdapter;->getItems()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    .line 40
    iget-object v1, p0, Lcbfg/rvadapter/DiffHelper$diffCallback$2$1;->this$0:Lcbfg/rvadapter/DiffHelper;

    invoke-static {v1}, Lcbfg/rvadapter/DiffHelper;->access$getNewItems$p(Lcbfg/rvadapter/DiffHelper;)Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_25

    invoke-interface {v1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    .line 38
    invoke-interface {v0, p1, p2}, Lcbfg/rvadapter/DiffHelper$BDiffCallback;->getChangePayload(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    :cond_25
    const-string p1, "newItems"

    .line 40
    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 p1, 0x0

    throw p1
.end method

.method public getNewListSize()I
    .registers 2

    .line 21
    iget-object v0, p0, Lcbfg/rvadapter/DiffHelper$diffCallback$2$1;->this$0:Lcbfg/rvadapter/DiffHelper;

    invoke-static {v0}, Lcbfg/rvadapter/DiffHelper;->access$getNewItems$p(Lcbfg/rvadapter/DiffHelper;)Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_d

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0

    :cond_d
    const-string v0, "newItems"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v0, 0x0

    throw v0
.end method

.method public getOldListSize()I
    .registers 2

    .line 20
    iget-object v0, p0, Lcbfg/rvadapter/DiffHelper$diffCallback$2$1;->this$0:Lcbfg/rvadapter/DiffHelper;

    invoke-static {v0}, Lcbfg/rvadapter/DiffHelper;->access$getAdapter$p(Lcbfg/rvadapter/DiffHelper;)Lcbfg/rvadapter/RVAdapter;

    move-result-object v0

    invoke-virtual {v0}, Lcbfg/rvadapter/RVAdapter;->getRealItemCount()I

    move-result v0

    return v0
.end method
