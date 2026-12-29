###### Class com.github.nukc.stateview.StateView (com.github.nukc.stateview.StateView)
.class public final Lcom/github/nukc/stateview/StateView;
.super Landroid/view/View;
.source "StateView.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/github/nukc/stateview/StateView$ViewType;,
        Lcom/github/nukc/stateview/StateView$OnRetryClickListener;,
        Lcom/github/nukc/stateview/StateView$OnInflateListener;,
        Lcom/github/nukc/stateview/StateView$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nStateView.kt\nKotlin\n*S Kotlin\n*F\n+ 1 StateView.kt\ncom/github/nukc/stateview/StateView\n*L\n1#1,395:1\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000^\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0010\n\u0002\u0018\u0002\n\u0002\u0008\u000b\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\r\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0017\u0018\u0000 W2\u00020\u0001:\u0004WXYZB\u000f\u0008\u0016\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0004B\u0019\u0008\u0016\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u0006\u00a2\u0006\u0002\u0010\u0007B!\u0008\u0016\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u0006\u0012\u0006\u0010\u0008\u001a\u00020\t\u00a2\u0006\u0002\u0010\nJ \u0010<\u001a\u00020\u00012\u0006\u0010=\u001a\u00020\t2\u0006\u0010>\u001a\u00020?2\u0006\u0010@\u001a\u00020\u0001H\u0002J\u0012\u0010A\u001a\u00020B2\u0008\u0010C\u001a\u0004\u0018\u00010DH\u0014J\u0012\u0010E\u001a\u00020B2\u0008\u0010C\u001a\u0004\u0018\u00010DH\u0017J\u0010\u0010F\u001a\u00020B2\u0006\u0010G\u001a\u00020\u0001H\u0002J\u001a\u0010H\u001a\u00020\u00012\u0008\u0008\u0001\u0010I\u001a\u00020\t2\u0006\u0010=\u001a\u00020\tH\u0002J\u0018\u0010J\u001a\u00020B2\u0006\u0010K\u001a\u00020\t2\u0006\u0010L\u001a\u00020\tH\u0014J\u0012\u0010M\u001a\u00020B2\u0008\u0010@\u001a\u0004\u0018\u00010\u0001H\u0002J\u001a\u0010N\u001a\u00020B2\u0006\u0010=\u001a\u00020\t2\u0008\u0010@\u001a\u0004\u0018\u00010\u0001H\u0002J\u001a\u0010O\u001a\u00020B2\u0008\u0010@\u001a\u0004\u0018\u00010\u00012\u0006\u0010P\u001a\u00020\tH\u0002J\u0010\u0010O\u001a\u00020B2\u0006\u0010P\u001a\u00020\tH\u0016J\u0008\u0010Q\u001a\u00020BH\u0002J\u0006\u0010R\u001a\u00020BJ\u0006\u0010S\u001a\u00020\u0001J\u0006\u0010T\u001a\u00020\u0001J\u0006\u0010U\u001a\u00020\u0001J\u0010\u0010G\u001a\u00020\u00012\u0006\u0010=\u001a\u00020\tH\u0002J\u0010\u0010V\u001a\u00020B2\u0006\u0010@\u001a\u00020\u0001H\u0002R\u0014\u0010\u000b\u001a\u0008\u0012\u0004\u0012\u00020\t0\u000cX\u0082\u0004\u00a2\u0006\u0002\n\u0000R(\u0010\u000f\u001a\u0004\u0018\u00010\u000e2\u0008\u0010\r\u001a\u0004\u0018\u00010\u000e@FX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0010\u0010\u0011\"\u0004\u0008\u0012\u0010\u0013R\u001a\u0010\u0014\u001a\u00020\tX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0015\u0010\u0016\"\u0004\u0008\u0017\u0010\u0018R(\u0010\u0019\u001a\u0004\u0018\u00010\u00012\u0008\u0010\r\u001a\u0004\u0018\u00010\u0001@FX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u001a\u0010\u001b\"\u0004\u0008\u001c\u0010\u001dR\u001c\u0010\u001e\u001a\u0004\u0018\u00010\u001fX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008 \u0010!\"\u0004\u0008\"\u0010#R\u001a\u0010$\u001a\u00020\tX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008%\u0010\u0016\"\u0004\u0008&\u0010\u0018R(\u0010\'\u001a\u0004\u0018\u00010\u00012\u0008\u0010\r\u001a\u0004\u0018\u00010\u0001@FX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008(\u0010\u001b\"\u0004\u0008)\u0010\u001dR\u001c\u0010*\u001a\u0004\u0018\u00010+X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008,\u0010-\"\u0004\u0008.\u0010/R\u001c\u00100\u001a\u0004\u0018\u000101X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u00082\u00103\"\u0004\u00084\u00105R\u001a\u00106\u001a\u00020\tX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u00087\u0010\u0016\"\u0004\u00088\u0010\u0018R(\u00109\u001a\u0004\u0018\u00010\u00012\u0008\u0010\r\u001a\u0004\u0018\u00010\u0001@FX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008:\u0010\u001b\"\u0004\u0008;\u0010\u001d\u00a8\u0006["
    }
    d2 = {
        "Lcom/github/nukc/stateview/StateView;",
        "Landroid/view/View;",
        "context",
        "Landroid/content/Context;",
        "(Landroid/content/Context;)V",
        "attrs",
        "Landroid/util/AttributeSet;",
        "(Landroid/content/Context;Landroid/util/AttributeSet;)V",
        "defStyleAttr",
        "",
        "(Landroid/content/Context;Landroid/util/AttributeSet;I)V",
        "addSet",
        "Landroidx/collection/ArraySet;",
        "value",
        "Lcom/github/nukc/stateview/AnimatorProvider;",
        "animatorProvider",
        "getAnimatorProvider",
        "()Lcom/github/nukc/stateview/AnimatorProvider;",
        "setAnimatorProvider",
        "(Lcom/github/nukc/stateview/AnimatorProvider;)V",
        "emptyResource",
        "getEmptyResource",
        "()I",
        "setEmptyResource",
        "(I)V",
        "emptyView",
        "getEmptyView",
        "()Landroid/view/View;",
        "setEmptyView",
        "(Landroid/view/View;)V",
        "inflater",
        "Landroid/view/LayoutInflater;",
        "getInflater",
        "()Landroid/view/LayoutInflater;",
        "setInflater",
        "(Landroid/view/LayoutInflater;)V",
        "loadingResource",
        "getLoadingResource",
        "setLoadingResource",
        "loadingView",
        "getLoadingView",
        "setLoadingView",
        "onInflateListener",
        "Lcom/github/nukc/stateview/StateView$OnInflateListener;",
        "getOnInflateListener",
        "()Lcom/github/nukc/stateview/StateView$OnInflateListener;",
        "setOnInflateListener",
        "(Lcom/github/nukc/stateview/StateView$OnInflateListener;)V",
        "onRetryClickListener",
        "Lcom/github/nukc/stateview/StateView$OnRetryClickListener;",
        "getOnRetryClickListener",
        "()Lcom/github/nukc/stateview/StateView$OnRetryClickListener;",
        "setOnRetryClickListener",
        "(Lcom/github/nukc/stateview/StateView$OnRetryClickListener;)V",
        "retryResource",
        "getRetryResource",
        "setRetryResource",
        "retryView",
        "getRetryView",
        "setRetryView",
        "addToParent",
        "viewType",
        "viewParent",
        "Landroid/view/ViewGroup;",
        "view",
        "dispatchDraw",
        "",
        "canvas",
        "Landroid/graphics/Canvas;",
        "draw",
        "hideViews",
        "showView",
        "inflate",
        "layoutResource",
        "onMeasure",
        "widthMeasureSpec",
        "heightMeasureSpec",
        "reset",
        "setView",
        "setVisibility",
        "visibility",
        "setupRetryClickListener",
        "showContent",
        "showEmpty",
        "showLoading",
        "showRetry",
        "startAnimation",
        "Companion",
        "OnInflateListener",
        "OnRetryClickListener",
        "ViewType",
        "kotlin_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x1,
        0x10
    }
.end annotation


# static fields
.field public static final Companion:Lcom/github/nukc/stateview/StateView$Companion;

.field public static final EMPTY:I = 0x0

.field public static final LOADING:I = 0x2

.field public static final RETRY:I = 0x1

.field private static final TAG:Ljava/lang/String;


# instance fields
.field private _$_findViewCache:Ljava/util/HashMap;

.field private final addSet:Landroidx/collection/ArraySet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/collection/ArraySet<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private animatorProvider:Lcom/github/nukc/stateview/AnimatorProvider;

.field private emptyResource:I

.field private emptyView:Landroid/view/View;

.field private inflater:Landroid/view/LayoutInflater;

.field private loadingResource:I

.field private loadingView:Landroid/view/View;

.field private onInflateListener:Lcom/github/nukc/stateview/StateView$OnInflateListener;

.field private onRetryClickListener:Lcom/github/nukc/stateview/StateView$OnRetryClickListener;

.field private retryResource:I

.field private retryView:Landroid/view/View;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lcom/github/nukc/stateview/StateView$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/github/nukc/stateview/StateView$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/github/nukc/stateview/StateView;->Companion:Lcom/github/nukc/stateview/StateView$Companion;

    .line 336
    const-class v0, Lcom/github/nukc/stateview/StateView;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "StateView::class.java.simpleName"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    sput-object v0, Lcom/github/nukc/stateview/StateView;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 68
    invoke-direct {p0, p1, v0}, Lcom/github/nukc/stateview/StateView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 70
    invoke-direct {p0, p1, p2, v0}, Lcom/github/nukc/stateview/StateView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 5

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 72
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 54
    new-instance p3, Landroidx/collection/ArraySet;

    invoke-direct {p3}, Landroidx/collection/ArraySet;-><init>()V

    iput-object p3, p0, Lcom/github/nukc/stateview/StateView;->addSet:Landroidx/collection/ArraySet;

    .line 73
    sget-object p3, Lcom/github/nukc/stateview/R$styleable;->StateView:[I

    invoke-virtual {p1, p2, p3}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 74
    sget p2, Lcom/github/nukc/stateview/R$styleable;->StateView_emptyResource:I

    const/4 p3, 0x0

    invoke-virtual {p1, p2, p3}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p2

    iput p2, p0, Lcom/github/nukc/stateview/StateView;->emptyResource:I

    .line 75
    sget p2, Lcom/github/nukc/stateview/R$styleable;->StateView_retryResource:I

    invoke-virtual {p1, p2, p3}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p2

    iput p2, p0, Lcom/github/nukc/stateview/StateView;->retryResource:I

    .line 76
    sget p2, Lcom/github/nukc/stateview/R$styleable;->StateView_loadingResource:I

    invoke-virtual {p1, p2, p3}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p2

    iput p2, p0, Lcom/github/nukc/stateview/StateView;->loadingResource:I

    .line 77
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 79
    iget p1, p0, Lcom/github/nukc/stateview/StateView;->emptyResource:I

    if-nez p1, :cond_39

    .line 80
    sget p1, Lcom/github/nukc/stateview/R$layout;->base_empty:I

    iput p1, p0, Lcom/github/nukc/stateview/StateView;->emptyResource:I

    .line 82
    :cond_39
    iget p1, p0, Lcom/github/nukc/stateview/StateView;->retryResource:I

    if-nez p1, :cond_41

    .line 83
    sget p1, Lcom/github/nukc/stateview/R$layout;->base_retry:I

    iput p1, p0, Lcom/github/nukc/stateview/StateView;->retryResource:I

    .line 85
    :cond_41
    iget p1, p0, Lcom/github/nukc/stateview/StateView;->loadingResource:I

    if-nez p1, :cond_49

    .line 86
    sget p1, Lcom/github/nukc/stateview/R$layout;->base_loading:I

    iput p1, p0, Lcom/github/nukc/stateview/StateView;->loadingResource:I

    :cond_49
    const/16 p1, 0x8

    .line 89
    invoke-virtual {p0, p1}, Lcom/github/nukc/stateview/StateView;->setVisibility(I)V

    const/4 p1, 0x1

    .line 90
    invoke-virtual {p0, p1}, Lcom/github/nukc/stateview/StateView;->setWillNotDraw(Z)V

    return-void
.end method

.method public static final synthetic access$getTAG$cp()Ljava/lang/String;
    .registers 1

    .line 27
    sget-object v0, Lcom/github/nukc/stateview/StateView;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method private final addToParent(ILandroid/view/ViewGroup;Landroid/view/View;)Landroid/view/View;
    .registers 9

    .line 261
    iget-object v0, p0, Lcom/github/nukc/stateview/StateView;->addSet:Landroidx/collection/ArraySet;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/collection/ArraySet;->remove(Ljava/lang/Object;)Z

    .line 263
    move-object v0, p0

    check-cast v0, Landroid/view/View;

    invoke-virtual {p2, v0}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result v1

    const/4 v2, 0x1

    .line 265
    invoke-virtual {p3, v2}, Landroid/view/View;->setClickable(Z)V

    const/16 v2, 0x8

    .line 267
    invoke-virtual {p3, v2}, Landroid/view/View;->setVisibility(I)V

    .line 268
    invoke-static {v0}, Landroidx/core/view/ViewCompat;->getZ(Landroid/view/View;)F

    move-result v2

    invoke-static {p3, v2}, Landroidx/core/view/ViewCompat;->setZ(Landroid/view/View;F)V

    .line 269
    invoke-virtual {p0}, Lcom/github/nukc/stateview/StateView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    if-eqz v2, :cond_a2

    .line 270
    instance-of v2, p2, Landroid/widget/RelativeLayout;

    if-eqz v2, :cond_55

    .line 271
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x13

    if-lt v2, v3, :cond_46

    .line 272
    new-instance v2, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-virtual {p0}, Lcom/github/nukc/stateview/StateView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    if-eqz v3, :cond_3e

    check-cast v3, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-direct {v2, v3}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(Landroid/widget/RelativeLayout$LayoutParams;)V

    goto :goto_4f

    :cond_3e
    new-instance p1, Lkotlin/TypeCastException;

    const-string p2, "null cannot be cast to non-null type android.widget.RelativeLayout.LayoutParams"

    invoke-direct {p1, p2}, Lkotlin/TypeCastException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 274
    :cond_46
    new-instance v2, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-virtual {p0}, Lcom/github/nukc/stateview/StateView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(Landroid/view/ViewGroup$LayoutParams;)V

    .line 276
    :goto_4f
    check-cast v2, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {p2, p3, v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    goto :goto_a5

    .line 277
    :cond_55
    sget-object v2, Lcom/github/nukc/stateview/Injector;->INSTANCE:Lcom/github/nukc/stateview/Injector;

    invoke-virtual {v2}, Lcom/github/nukc/stateview/Injector;->getConstraintLayoutAvailable()Z

    move-result v2

    if-eqz v2, :cond_9a

    instance-of v2, p2, Landroidx/constraintlayout/widget/ConstraintLayout;

    if-eqz v2, :cond_9a

    .line 278
    invoke-virtual {p0}, Lcom/github/nukc/stateview/StateView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    if-eqz v2, :cond_92

    check-cast v2, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;

    .line 279
    new-instance v3, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;

    invoke-virtual {p0}, Lcom/github/nukc/stateview/StateView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    if-eqz v4, :cond_8a

    invoke-direct {v3, v4}, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;-><init>(Landroid/view/ViewGroup$LayoutParams;)V

    .line 280
    iget v4, v2, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;->leftToLeft:I

    iput v4, v3, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;->leftToLeft:I

    .line 281
    iget v4, v2, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;->rightToRight:I

    iput v4, v3, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;->rightToRight:I

    .line 282
    iget v4, v2, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;->topToTop:I

    iput v4, v3, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;->topToTop:I

    .line 283
    iget v2, v2, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;->bottomToBottom:I

    iput v2, v3, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;->bottomToBottom:I

    .line 284
    check-cast v3, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {p2, p3, v1, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    goto :goto_a5

    .line 279
    :cond_8a
    new-instance p1, Lkotlin/TypeCastException;

    const-string p2, "null cannot be cast to non-null type android.view.ViewGroup.LayoutParams"

    invoke-direct {p1, p2}, Lkotlin/TypeCastException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 278
    :cond_92
    new-instance p1, Lkotlin/TypeCastException;

    const-string p2, "null cannot be cast to non-null type androidx.constraintlayout.widget.ConstraintLayout.LayoutParams"

    invoke-direct {p1, p2}, Lkotlin/TypeCastException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 286
    :cond_9a
    invoke-virtual {p0}, Lcom/github/nukc/stateview/StateView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    invoke-virtual {p2, p3, v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    goto :goto_a5

    .line 289
    :cond_a2
    invoke-virtual {p2, p3, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;I)V

    .line 291
    :goto_a5
    iget-object v1, p0, Lcom/github/nukc/stateview/StateView;->loadingView:Landroid/view/View;

    if-eqz v1, :cond_b4

    iget-object v1, p0, Lcom/github/nukc/stateview/StateView;->retryView:Landroid/view/View;

    if-eqz v1, :cond_b4

    iget-object v1, p0, Lcom/github/nukc/stateview/StateView;->emptyView:Landroid/view/View;

    if-eqz v1, :cond_b4

    .line 292
    invoke-virtual {p2, v0}, Landroid/view/ViewGroup;->removeViewInLayout(Landroid/view/View;)V

    .line 294
    :cond_b4
    iget-object p2, p0, Lcom/github/nukc/stateview/StateView;->onInflateListener:Lcom/github/nukc/stateview/StateView$OnInflateListener;

    if-eqz p2, :cond_bb

    invoke-interface {p2, p1, p3}, Lcom/github/nukc/stateview/StateView$OnInflateListener;->onInflate(ILandroid/view/View;)V

    :cond_bb
    return-object p3
.end method

.method private final hideViews(Landroid/view/View;)V
    .registers 5

    .line 167
    iget-object v0, p0, Lcom/github/nukc/stateview/StateView;->emptyView:Landroid/view/View;

    const/16 v1, 0x8

    if-ne v0, p1, :cond_11

    .line 168
    iget-object p1, p0, Lcom/github/nukc/stateview/StateView;->loadingView:Landroid/view/View;

    invoke-direct {p0, p1, v1}, Lcom/github/nukc/stateview/StateView;->setVisibility(Landroid/view/View;I)V

    .line 169
    iget-object p1, p0, Lcom/github/nukc/stateview/StateView;->retryView:Landroid/view/View;

    invoke-direct {p0, p1, v1}, Lcom/github/nukc/stateview/StateView;->setVisibility(Landroid/view/View;I)V

    goto :goto_26

    .line 171
    :cond_11
    iget-object v2, p0, Lcom/github/nukc/stateview/StateView;->loadingView:Landroid/view/View;

    if-ne v2, p1, :cond_1e

    .line 172
    invoke-direct {p0, v0, v1}, Lcom/github/nukc/stateview/StateView;->setVisibility(Landroid/view/View;I)V

    .line 173
    iget-object p1, p0, Lcom/github/nukc/stateview/StateView;->retryView:Landroid/view/View;

    invoke-direct {p0, p1, v1}, Lcom/github/nukc/stateview/StateView;->setVisibility(Landroid/view/View;I)V

    goto :goto_26

    .line 176
    :cond_1e
    invoke-direct {p0, v0, v1}, Lcom/github/nukc/stateview/StateView;->setVisibility(Landroid/view/View;I)V

    .line 177
    iget-object p1, p0, Lcom/github/nukc/stateview/StateView;->loadingView:Landroid/view/View;

    invoke-direct {p0, p1, v1}, Lcom/github/nukc/stateview/StateView;->setVisibility(Landroid/view/View;I)V

    :goto_26
    return-void
.end method

.method private final inflate(II)Landroid/view/View;
    .registers 6

    .line 246
    invoke-virtual {p0}, Lcom/github/nukc/stateview/StateView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    .line 247
    instance-of v1, v0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_37

    if-eqz p1, :cond_2d

    .line 249
    iget-object v1, p0, Lcom/github/nukc/stateview/StateView;->inflater:Landroid/view/LayoutInflater;

    if-eqz v1, :cond_f

    goto :goto_1c

    :cond_f
    invoke-virtual {p0}, Lcom/github/nukc/stateview/StateView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    const-string v2, "LayoutInflater.from(context)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 250
    :goto_1c
    check-cast v0, Landroid/view/ViewGroup;

    const/4 v2, 0x0

    invoke-virtual {v1, p1, v0, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    const-string v1, "view"

    .line 251
    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p2, v0, p1}, Lcom/github/nukc/stateview/StateView;->addToParent(ILandroid/view/ViewGroup;Landroid/view/View;)Landroid/view/View;

    move-result-object p1

    return-object p1

    .line 253
    :cond_2d
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "StateView must have a valid layoutResource"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    check-cast p1, Ljava/lang/Throwable;

    throw p1

    .line 256
    :cond_37
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "StateView must have a non-null ViewGroup viewParent"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    check-cast p1, Ljava/lang/Throwable;

    throw p1
.end method

.method public static final inject(Landroid/app/Activity;)Lcom/github/nukc/stateview/StateView;
    .registers 2
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/github/nukc/stateview/StateView;->Companion:Lcom/github/nukc/stateview/StateView$Companion;

    invoke-virtual {v0, p0}, Lcom/github/nukc/stateview/StateView$Companion;->inject(Landroid/app/Activity;)Lcom/github/nukc/stateview/StateView;

    move-result-object p0

    return-object p0
.end method

.method public static final inject(Landroid/view/View;)Lcom/github/nukc/stateview/StateView;
    .registers 2
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/github/nukc/stateview/StateView;->Companion:Lcom/github/nukc/stateview/StateView$Companion;

    invoke-virtual {v0, p0}, Lcom/github/nukc/stateview/StateView$Companion;->inject(Landroid/view/View;)Lcom/github/nukc/stateview/StateView;

    move-result-object p0

    return-object p0
.end method

.method public static final inject(Landroid/view/ViewGroup;)Lcom/github/nukc/stateview/StateView;
    .registers 2
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/github/nukc/stateview/StateView;->Companion:Lcom/github/nukc/stateview/StateView$Companion;

    invoke-virtual {v0, p0}, Lcom/github/nukc/stateview/StateView$Companion;->inject(Landroid/view/ViewGroup;)Lcom/github/nukc/stateview/StateView;

    move-result-object p0

    return-object p0
.end method

.method private final reset(Landroid/view/View;)V
    .registers 4

    if-eqz p1, :cond_17

    const/4 v0, 0x0

    .line 213
    invoke-virtual {p1, v0}, Landroid/view/View;->setTranslationX(F)V

    .line 214
    invoke-virtual {p1, v0}, Landroid/view/View;->setTranslationY(F)V

    const/high16 v1, 0x3f800000    # 1.0f

    .line 215
    invoke-virtual {p1, v1}, Landroid/view/View;->setAlpha(F)V

    .line 216
    invoke-virtual {p1, v0}, Landroid/view/View;->setRotation(F)V

    .line 217
    invoke-virtual {p1, v1}, Landroid/view/View;->setScaleX(F)V

    .line 218
    invoke-virtual {p1, v1}, Landroid/view/View;->setScaleY(F)V

    :cond_17
    return-void
.end method

.method private final setView(ILandroid/view/View;)V
    .registers 5

    .line 226
    invoke-virtual {p0}, Lcom/github/nukc/stateview/StateView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    .line 227
    instance-of v1, v0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_49

    .line 229
    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v0, p2}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result p2

    const/4 v1, -0x1

    if-le p2, v1, :cond_12

    return-void

    :cond_12
    if-eqz p1, :cond_39

    const/4 p2, 0x1

    if-eq p1, p2, :cond_36

    const/4 p2, 0x2

    if-ne p1, p2, :cond_1d

    .line 235
    iget-object p2, p0, Lcom/github/nukc/stateview/StateView;->loadingView:Landroid/view/View;

    goto :goto_3b

    .line 236
    :cond_1d
    new-instance p2, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Invalid viewType: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    check-cast p2, Ljava/lang/Throwable;

    throw p2

    .line 234
    :cond_36
    iget-object p2, p0, Lcom/github/nukc/stateview/StateView;->retryView:Landroid/view/View;

    goto :goto_3b

    .line 233
    :cond_39
    iget-object p2, p0, Lcom/github/nukc/stateview/StateView;->emptyView:Landroid/view/View;

    :goto_3b
    if-eqz p2, :cond_40

    .line 238
    invoke-virtual {v0, p2}, Landroid/view/ViewGroup;->removeViewInLayout(Landroid/view/View;)V

    .line 241
    :cond_40
    iget-object p2, p0, Lcom/github/nukc/stateview/StateView;->addSet:Landroidx/collection/ArraySet;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroidx/collection/ArraySet;->add(Ljava/lang/Object;)Z

    :cond_49
    return-void
.end method

.method private final setVisibility(Landroid/view/View;I)V
    .registers 4

    if-eqz p1, :cond_13

    .line 110
    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-eq p2, v0, :cond_13

    .line 111
    iget-object v0, p0, Lcom/github/nukc/stateview/StateView;->animatorProvider:Lcom/github/nukc/stateview/AnimatorProvider;

    if-eqz v0, :cond_10

    .line 112
    invoke-direct {p0, p1}, Lcom/github/nukc/stateview/StateView;->startAnimation(Landroid/view/View;)V

    goto :goto_13

    .line 114
    :cond_10
    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    :cond_13
    :goto_13
    return-void
.end method

.method private final setupRetryClickListener()V
    .registers 3

    .line 299
    iget-object v0, p0, Lcom/github/nukc/stateview/StateView;->retryView:Landroid/view/View;

    if-eqz v0, :cond_e

    new-instance v1, Lcom/github/nukc/stateview/StateView$setupRetryClickListener$1;

    invoke-direct {v1, p0}, Lcom/github/nukc/stateview/StateView$setupRetryClickListener$1;-><init>(Lcom/github/nukc/stateview/StateView;)V

    check-cast v1, Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_e
    return-void
.end method

.method private final showView(I)Landroid/view/View;
    .registers 5

    const/4 v0, 0x2

    const/4 v1, 0x1

    if-eqz p1, :cond_27

    if-eq p1, v1, :cond_24

    if-ne p1, v0, :cond_b

    .line 136
    iget-object v2, p0, Lcom/github/nukc/stateview/StateView;->loadingView:Landroid/view/View;

    goto :goto_29

    .line 137
    :cond_b
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Invalid viewType: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    check-cast v0, Ljava/lang/Throwable;

    throw v0

    .line 135
    :cond_24
    iget-object v2, p0, Lcom/github/nukc/stateview/StateView;->retryView:Landroid/view/View;

    goto :goto_29

    .line 134
    :cond_27
    iget-object v2, p0, Lcom/github/nukc/stateview/StateView;->emptyView:Landroid/view/View;

    :goto_29
    if-nez v2, :cond_52

    if-eqz p1, :cond_39

    if-eq p1, v1, :cond_36

    if-eq p1, v0, :cond_33

    const/4 v2, -0x1

    goto :goto_3b

    .line 144
    :cond_33
    iget v2, p0, Lcom/github/nukc/stateview/StateView;->loadingResource:I

    goto :goto_3b

    .line 143
    :cond_36
    iget v2, p0, Lcom/github/nukc/stateview/StateView;->retryResource:I

    goto :goto_3b

    .line 142
    :cond_39
    iget v2, p0, Lcom/github/nukc/stateview/StateView;->emptyResource:I

    .line 147
    :goto_3b
    invoke-direct {p0, v2, p1}, Lcom/github/nukc/stateview/StateView;->inflate(II)Landroid/view/View;

    move-result-object v2

    if-eqz p1, :cond_4e

    if-eq p1, v1, :cond_4a

    if-eq p1, v0, :cond_46

    goto :goto_72

    .line 151
    :cond_46
    invoke-virtual {p0, v2}, Lcom/github/nukc/stateview/StateView;->setLoadingView(Landroid/view/View;)V

    goto :goto_72

    .line 150
    :cond_4a
    invoke-virtual {p0, v2}, Lcom/github/nukc/stateview/StateView;->setRetryView(Landroid/view/View;)V

    goto :goto_72

    .line 149
    :cond_4e
    invoke-virtual {p0, v2}, Lcom/github/nukc/stateview/StateView;->setEmptyView(Landroid/view/View;)V

    goto :goto_72

    .line 153
    :cond_52
    iget-object v0, p0, Lcom/github/nukc/stateview/StateView;->addSet:Landroidx/collection/ArraySet;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/collection/ArraySet;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_72

    .line 155
    invoke-virtual {p0}, Lcom/github/nukc/stateview/StateView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_6a

    check-cast v0, Landroid/view/ViewGroup;

    invoke-direct {p0, p1, v0, v2}, Lcom/github/nukc/stateview/StateView;->addToParent(ILandroid/view/ViewGroup;Landroid/view/View;)Landroid/view/View;

    goto :goto_72

    :cond_6a
    new-instance p1, Lkotlin/TypeCastException;

    const-string v0, "null cannot be cast to non-null type android.view.ViewGroup"

    invoke-direct {p1, v0}, Lkotlin/TypeCastException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_72
    :goto_72
    const/4 p1, 0x0

    .line 157
    invoke-direct {p0, v2, p1}, Lcom/github/nukc/stateview/StateView;->setVisibility(Landroid/view/View;I)V

    .line 158
    invoke-direct {p0, v2}, Lcom/github/nukc/stateview/StateView;->hideViews(Landroid/view/View;)V

    return-object v2
.end method

.method private final startAnimation(Landroid/view/View;)V
    .registers 6

    .line 183
    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result v0

    const/4 v1, 0x0

    const/16 v2, 0x8

    if-ne v0, v2, :cond_b

    const/4 v0, 0x1

    goto :goto_c

    :cond_b
    const/4 v0, 0x0

    .line 184
    :goto_c
    iget-object v3, p0, Lcom/github/nukc/stateview/StateView;->animatorProvider:Lcom/github/nukc/stateview/AnimatorProvider;

    if-eqz v0, :cond_1a

    if-nez v3, :cond_15

    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_15
    invoke-interface {v3, p1}, Lcom/github/nukc/stateview/AnimatorProvider;->showAnimation(Landroid/view/View;)Landroid/animation/Animator;

    move-result-object v3

    goto :goto_23

    :cond_1a
    if-nez v3, :cond_1f

    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_1f
    invoke-interface {v3, p1}, Lcom/github/nukc/stateview/AnimatorProvider;->hideAnimation(Landroid/view/View;)Landroid/animation/Animator;

    move-result-object v3

    :goto_23
    if-nez v3, :cond_2e

    if-eqz v0, :cond_28

    goto :goto_2a

    :cond_28
    const/16 v1, 0x8

    .line 186
    :goto_2a
    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    return-void

    .line 189
    :cond_2e
    new-instance v1, Lcom/github/nukc/stateview/StateView$startAnimation$1;

    invoke-direct {v1, v0, p1}, Lcom/github/nukc/stateview/StateView$startAnimation$1;-><init>(ZLandroid/view/View;)V

    check-cast v1, Landroid/animation/Animator$AnimatorListener;

    invoke-virtual {v3, v1}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 204
    invoke-virtual {v3}, Landroid/animation/Animator;->start()V

    return-void
.end method

.method public static final wrap(Landroid/view/View;)Lcom/github/nukc/stateview/StateView;
    .registers 2
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/github/nukc/stateview/StateView;->Companion:Lcom/github/nukc/stateview/StateView$Companion;

    invoke-virtual {v0, p0}, Lcom/github/nukc/stateview/StateView$Companion;->wrap(Landroid/view/View;)Lcom/github/nukc/stateview/StateView;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public _$_clearFindViewByIdCache()V
    .registers 2

    iget-object v0, p0, Lcom/github/nukc/stateview/StateView;->_$_findViewCache:Ljava/util/HashMap;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    :cond_7
    return-void
.end method

.method public _$_findCachedViewById(I)Landroid/view/View;
    .registers 4

    iget-object v0, p0, Lcom/github/nukc/stateview/StateView;->_$_findViewCache:Ljava/util/HashMap;

    if-nez v0, :cond_b

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/github/nukc/stateview/StateView;->_$_findViewCache:Ljava/util/HashMap;

    :cond_b
    iget-object v0, p0, Lcom/github/nukc/stateview/StateView;->_$_findViewCache:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    if-nez v0, :cond_26

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lcom/github/nukc/stateview/StateView;->_$_findViewCache:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v1, p1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_26
    return-object v0
.end method

.method protected dispatchDraw(Landroid/graphics/Canvas;)V
    .registers 2

    return-void
.end method

.method public draw(Landroid/graphics/Canvas;)V
    .registers 2

    return-void
.end method

.method public final getAnimatorProvider()Lcom/github/nukc/stateview/AnimatorProvider;
    .registers 2

    .line 60
    iget-object v0, p0, Lcom/github/nukc/stateview/StateView;->animatorProvider:Lcom/github/nukc/stateview/AnimatorProvider;

    return-object v0
.end method

.method public final getEmptyResource()I
    .registers 2

    .line 33
    iget v0, p0, Lcom/github/nukc/stateview/StateView;->emptyResource:I

    return v0
.end method

.method public final getEmptyView()Landroid/view/View;
    .registers 2

    .line 37
    iget-object v0, p0, Lcom/github/nukc/stateview/StateView;->emptyView:Landroid/view/View;

    return-object v0
.end method

.method public final getInflater()Landroid/view/LayoutInflater;
    .registers 2

    .line 56
    iget-object v0, p0, Lcom/github/nukc/stateview/StateView;->inflater:Landroid/view/LayoutInflater;

    return-object v0
.end method

.method public final getLoadingResource()I
    .registers 2

    .line 35
    iget v0, p0, Lcom/github/nukc/stateview/StateView;->loadingResource:I

    return v0
.end method

.method public final getLoadingView()Landroid/view/View;
    .registers 2

    .line 48
    iget-object v0, p0, Lcom/github/nukc/stateview/StateView;->loadingView:Landroid/view/View;

    return-object v0
.end method

.method public final getOnInflateListener()Lcom/github/nukc/stateview/StateView$OnInflateListener;
    .registers 2

    .line 58
    iget-object v0, p0, Lcom/github/nukc/stateview/StateView;->onInflateListener:Lcom/github/nukc/stateview/StateView$OnInflateListener;

    return-object v0
.end method

.method public final getOnRetryClickListener()Lcom/github/nukc/stateview/StateView$OnRetryClickListener;
    .registers 2

    .line 57
    iget-object v0, p0, Lcom/github/nukc/stateview/StateView;->onRetryClickListener:Lcom/github/nukc/stateview/StateView$OnRetryClickListener;

    return-object v0
.end method

.method public final getRetryResource()I
    .registers 2

    .line 34
    iget v0, p0, Lcom/github/nukc/stateview/StateView;->retryResource:I

    return v0
.end method

.method public final getRetryView()Landroid/view/View;
    .registers 2

    .line 42
    iget-object v0, p0, Lcom/github/nukc/stateview/StateView;->retryView:Landroid/view/View;

    return-object v0
.end method

.method protected onMeasure(II)V
    .registers 3

    const/4 p1, 0x0

    .line 94
    invoke-virtual {p0, p1, p1}, Lcom/github/nukc/stateview/StateView;->setMeasuredDimension(II)V

    return-void
.end method

.method public final setAnimatorProvider(Lcom/github/nukc/stateview/AnimatorProvider;)V
    .registers 2

    .line 62
    iput-object p1, p0, Lcom/github/nukc/stateview/StateView;->animatorProvider:Lcom/github/nukc/stateview/AnimatorProvider;

    .line 63
    iget-object p1, p0, Lcom/github/nukc/stateview/StateView;->emptyView:Landroid/view/View;

    invoke-direct {p0, p1}, Lcom/github/nukc/stateview/StateView;->reset(Landroid/view/View;)V

    .line 64
    iget-object p1, p0, Lcom/github/nukc/stateview/StateView;->loadingView:Landroid/view/View;

    invoke-direct {p0, p1}, Lcom/github/nukc/stateview/StateView;->reset(Landroid/view/View;)V

    .line 65
    iget-object p1, p0, Lcom/github/nukc/stateview/StateView;->retryView:Landroid/view/View;

    invoke-direct {p0, p1}, Lcom/github/nukc/stateview/StateView;->reset(Landroid/view/View;)V

    return-void
.end method

.method public final setEmptyResource(I)V
    .registers 2

    .line 33
    iput p1, p0, Lcom/github/nukc/stateview/StateView;->emptyResource:I

    return-void
.end method

.method public final setEmptyView(Landroid/view/View;)V
    .registers 3

    const/4 v0, 0x0

    .line 39
    invoke-direct {p0, v0, p1}, Lcom/github/nukc/stateview/StateView;->setView(ILandroid/view/View;)V

    .line 40
    iput-object p1, p0, Lcom/github/nukc/stateview/StateView;->emptyView:Landroid/view/View;

    return-void
.end method

.method public final setInflater(Landroid/view/LayoutInflater;)V
    .registers 2

    .line 56
    iput-object p1, p0, Lcom/github/nukc/stateview/StateView;->inflater:Landroid/view/LayoutInflater;

    return-void
.end method

.method public final setLoadingResource(I)V
    .registers 2

    .line 35
    iput p1, p0, Lcom/github/nukc/stateview/StateView;->loadingResource:I

    return-void
.end method

.method public final setLoadingView(Landroid/view/View;)V
    .registers 3

    const/4 v0, 0x2

    .line 50
    invoke-direct {p0, v0, p1}, Lcom/github/nukc/stateview/StateView;->setView(ILandroid/view/View;)V

    .line 51
    iput-object p1, p0, Lcom/github/nukc/stateview/StateView;->loadingView:Landroid/view/View;

    return-void
.end method

.method public final setOnInflateListener(Lcom/github/nukc/stateview/StateView$OnInflateListener;)V
    .registers 2

    .line 58
    iput-object p1, p0, Lcom/github/nukc/stateview/StateView;->onInflateListener:Lcom/github/nukc/stateview/StateView$OnInflateListener;

    return-void
.end method

.method public final setOnRetryClickListener(Lcom/github/nukc/stateview/StateView$OnRetryClickListener;)V
    .registers 2

    .line 57
    iput-object p1, p0, Lcom/github/nukc/stateview/StateView;->onRetryClickListener:Lcom/github/nukc/stateview/StateView$OnRetryClickListener;

    return-void
.end method

.method public final setRetryResource(I)V
    .registers 2

    .line 34
    iput p1, p0, Lcom/github/nukc/stateview/StateView;->retryResource:I

    return-void
.end method

.method public final setRetryView(Landroid/view/View;)V
    .registers 3

    const/4 v0, 0x1

    .line 44
    invoke-direct {p0, v0, p1}, Lcom/github/nukc/stateview/StateView;->setView(ILandroid/view/View;)V

    .line 45
    iput-object p1, p0, Lcom/github/nukc/stateview/StateView;->retryView:Landroid/view/View;

    .line 46
    invoke-direct {p0}, Lcom/github/nukc/stateview/StateView;->setupRetryClickListener()V

    return-void
.end method

.method public setVisibility(I)V
    .registers 3

    .line 104
    iget-object v0, p0, Lcom/github/nukc/stateview/StateView;->emptyView:Landroid/view/View;

    invoke-direct {p0, v0, p1}, Lcom/github/nukc/stateview/StateView;->setVisibility(Landroid/view/View;I)V

    .line 105
    iget-object v0, p0, Lcom/github/nukc/stateview/StateView;->retryView:Landroid/view/View;

    invoke-direct {p0, v0, p1}, Lcom/github/nukc/stateview/StateView;->setVisibility(Landroid/view/View;I)V

    .line 106
    iget-object v0, p0, Lcom/github/nukc/stateview/StateView;->loadingView:Landroid/view/View;

    invoke-direct {p0, v0, p1}, Lcom/github/nukc/stateview/StateView;->setVisibility(Landroid/view/View;I)V

    return-void
.end method

.method public final showContent()V
    .registers 2

    const/16 v0, 0x8

    .line 120
    invoke-virtual {p0, v0}, Lcom/github/nukc/stateview/StateView;->setVisibility(I)V

    return-void
.end method

.method public final showEmpty()Landroid/view/View;
    .registers 2

    const/4 v0, 0x0

    .line 123
    invoke-direct {p0, v0}, Lcom/github/nukc/stateview/StateView;->showView(I)Landroid/view/View;

    move-result-object v0

    return-object v0
.end method

.method public final showLoading()Landroid/view/View;
    .registers 2

    const/4 v0, 0x2

    .line 127
    invoke-direct {p0, v0}, Lcom/github/nukc/stateview/StateView;->showView(I)Landroid/view/View;

    move-result-object v0

    return-object v0
.end method

.method public final showRetry()Landroid/view/View;
    .registers 2

    const/4 v0, 0x1

    .line 125
    invoke-direct {p0, v0}, Lcom/github/nukc/stateview/StateView;->showView(I)Landroid/view/View;

    move-result-object v0

    return-object v0
.end method

###### Class com.github.nukc.stateview.StateView.Companion (com.github.nukc.stateview.StateView$Companion)
.class public final Lcom/github/nukc/stateview/StateView$Companion;
.super Ljava/lang/Object;
.source "StateView.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/github/nukc/stateview/StateView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u00006\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u0010\u0010\u000b\u001a\u00020\u000c2\u0006\u0010\r\u001a\u00020\u000eH\u0007J\u0010\u0010\u000b\u001a\u00020\u000c2\u0006\u0010\u000f\u001a\u00020\u0010H\u0007J\u0010\u0010\u000b\u001a\u00020\u000c2\u0006\u0010\u0011\u001a\u00020\u0012H\u0007J\u0010\u0010\u0013\u001a\u00020\u000c2\u0006\u0010\u000f\u001a\u00020\u0010H\u0007R\u000e\u0010\u0003\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0007\u001a\u00020\u0008X\u0080\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\n\u00a8\u0006\u0014"
    }
    d2 = {
        "Lcom/github/nukc/stateview/StateView$Companion;",
        "",
        "()V",
        "EMPTY",
        "",
        "LOADING",
        "RETRY",
        "TAG",
        "",
        "getTAG$kotlin_release",
        "()Ljava/lang/String;",
        "inject",
        "Lcom/github/nukc/stateview/StateView;",
        "activity",
        "Landroid/app/Activity;",
        "view",
        "Landroid/view/View;",
        "viewGroup",
        "Landroid/view/ViewGroup;",
        "wrap",
        "kotlin_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x1,
        0x10
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 331
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 2

    .line 331
    invoke-direct {p0}, Lcom/github/nukc/stateview/StateView$Companion;-><init>()V

    return-void
.end method


# virtual methods
.method public final getTAG$kotlin_release()Ljava/lang/String;
    .registers 2

    .line 336
    invoke-static {}, Lcom/github/nukc/stateview/StateView;->access$getTAG$cp()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final inject(Landroid/app/Activity;)Lcom/github/nukc/stateview/StateView;
    .registers 4
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "activity"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 340
    move-object v0, p0

    check-cast v0, Lcom/github/nukc/stateview/StateView$Companion;

    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const-string v1, "activity.window"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    const v1, 0x1020002

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const-string v1, "activity.window.decorVie\u2026ew>(android.R.id.content)"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Lcom/github/nukc/stateview/StateView$Companion;->inject(Landroid/view/View;)Lcom/github/nukc/stateview/StateView;

    move-result-object p1

    return-object p1
.end method

.method public final inject(Landroid/view/View;)Lcom/github/nukc/stateview/StateView;
    .registers 3
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 346
    instance-of v0, p1, Landroid/view/ViewGroup;

    if-eqz v0, :cond_13

    move-object v0, p0

    check-cast v0, Lcom/github/nukc/stateview/StateView$Companion;

    check-cast p1, Landroid/view/ViewGroup;

    invoke-virtual {v0, p1}, Lcom/github/nukc/stateview/StateView$Companion;->inject(Landroid/view/ViewGroup;)Lcom/github/nukc/stateview/StateView;

    move-result-object p1

    goto :goto_1a

    .line 347
    :cond_13
    move-object v0, p0

    check-cast v0, Lcom/github/nukc/stateview/StateView$Companion;

    invoke-virtual {v0, p1}, Lcom/github/nukc/stateview/StateView$Companion;->wrap(Landroid/view/View;)Lcom/github/nukc/stateview/StateView;

    move-result-object p1

    :goto_1a
    return-object p1
.end method

.method public final inject(Landroid/view/ViewGroup;)Lcom/github/nukc/stateview/StateView;
    .registers 5
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "viewGroup"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 353
    instance-of v0, p1, Landroid/widget/LinearLayout;

    if-nez v0, :cond_38

    instance-of v0, p1, Landroid/widget/ScrollView;

    if-nez v0, :cond_38

    instance-of v0, p1, Landroid/widget/AdapterView;

    if-nez v0, :cond_38

    .line 354
    instance-of v0, p1, Landroidx/core/view/ScrollingView;

    if-eqz v0, :cond_19

    instance-of v0, p1, Landroidx/core/view/NestedScrollingChild;

    if-nez v0, :cond_38

    .line 355
    :cond_19
    instance-of v0, p1, Landroidx/core/view/NestedScrollingParent;

    if-eqz v0, :cond_22

    instance-of v0, p1, Landroidx/core/view/NestedScrollingChild;

    if-eqz v0, :cond_22

    goto :goto_38

    .line 364
    :cond_22
    new-instance v0, Lcom/github/nukc/stateview/StateView;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "viewGroup.context"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Lcom/github/nukc/stateview/StateView;-><init>(Landroid/content/Context;)V

    .line 365
    move-object v1, v0

    check-cast v1, Landroid/view/View;

    const/4 v2, -0x1

    invoke-virtual {p1, v1, v2, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;II)V

    return-object v0

    .line 356
    :cond_38
    :goto_38
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_4a

    .line 357
    move-object v0, p0

    check-cast v0, Lcom/github/nukc/stateview/StateView$Companion;

    check-cast p1, Landroid/view/View;

    invoke-virtual {v0, p1}, Lcom/github/nukc/stateview/StateView$Companion;->wrap(Landroid/view/View;)Lcom/github/nukc/stateview/StateView;

    move-result-object p1

    goto :goto_50

    .line 359
    :cond_4a
    sget-object v0, Lcom/github/nukc/stateview/Injector;->INSTANCE:Lcom/github/nukc/stateview/Injector;

    invoke-virtual {v0, p1}, Lcom/github/nukc/stateview/Injector;->wrapChild(Landroid/view/ViewGroup;)Lcom/github/nukc/stateview/StateView;

    move-result-object p1

    :goto_50
    return-object p1
.end method

.method public final wrap(Landroid/view/View;)Lcom/github/nukc/stateview/StateView;
    .registers 7
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 371
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    .line 372
    instance-of v1, v0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_65

    .line 373
    sget-object v1, Lcom/github/nukc/stateview/Injector;->INSTANCE:Lcom/github/nukc/stateview/Injector;

    invoke-virtual {v1}, Lcom/github/nukc/stateview/Injector;->getConstraintLayoutAvailable()Z

    move-result v1

    if-eqz v1, :cond_22

    instance-of v1, v0, Landroidx/constraintlayout/widget/ConstraintLayout;

    if-eqz v1, :cond_22

    .line 374
    sget-object v1, Lcom/github/nukc/stateview/Injector;->INSTANCE:Lcom/github/nukc/stateview/Injector;

    check-cast v0, Landroidx/constraintlayout/widget/ConstraintLayout;

    invoke-virtual {v1, v0, p1}, Lcom/github/nukc/stateview/Injector;->matchViewIfParentIsConstraintLayout(Landroidx/constraintlayout/widget/ConstraintLayout;Landroid/view/View;)Lcom/github/nukc/stateview/StateView;

    move-result-object p1

    return-object p1

    .line 376
    :cond_22
    instance-of v1, v0, Landroid/widget/RelativeLayout;

    if-eqz v1, :cond_2f

    .line 377
    sget-object v1, Lcom/github/nukc/stateview/Injector;->INSTANCE:Lcom/github/nukc/stateview/Injector;

    check-cast v0, Landroid/widget/RelativeLayout;

    invoke-virtual {v1, v0, p1}, Lcom/github/nukc/stateview/Injector;->matchViewIfParentIsRelativeLayout(Landroid/widget/RelativeLayout;Landroid/view/View;)Lcom/github/nukc/stateview/StateView;

    move-result-object p1

    return-object p1

    .line 381
    :cond_2f
    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v0, p1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 382
    new-instance v1, Landroid/widget/FrameLayout;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 383
    move-object v2, v1

    check-cast v2, Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v0, -0x1

    .line 384
    invoke-virtual {v1, p1, v0, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;II)V

    .line 385
    new-instance v2, Lcom/github/nukc/stateview/StateView;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    const-string v4, "view.context"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v2, v3}, Lcom/github/nukc/stateview/StateView;-><init>(Landroid/content/Context;)V

    .line 386
    move-object v3, v2

    check-cast v3, Landroid/view/View;

    invoke-virtual {v1, v3, v0, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;II)V

    .line 387
    sget-object v0, Lcom/github/nukc/stateview/Injector;->INSTANCE:Lcom/github/nukc/stateview/Injector;

    invoke-virtual {v0, v2, p1}, Lcom/github/nukc/stateview/Injector;->setStateListAnimator(Lcom/github/nukc/stateview/StateView;Landroid/view/View;)V

    return-object v2

    .line 390
    :cond_65
    new-instance p1, Ljava/lang/ClassCastException;

    const-string v0, "view.getParent() must be ViewGroup"

    invoke-direct {p1, v0}, Ljava/lang/ClassCastException;-><init>(Ljava/lang/String;)V

    check-cast p1, Ljava/lang/Throwable;

    throw p1
.end method

###### Class com.github.nukc.stateview.StateView.OnInflateListener (com.github.nukc.stateview.StateView$OnInflateListener)
.class public interface abstract Lcom/github/nukc/stateview/StateView$OnInflateListener;
.super Ljava/lang/Object;
.source "StateView.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/github/nukc/stateview/StateView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "OnInflateListener"
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000\u001c\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0000\u0008f\u0018\u00002\u00020\u0001J\u001a\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u0007H&\u00a8\u0006\u0008"
    }
    d2 = {
        "Lcom/github/nukc/stateview/StateView$OnInflateListener;",
        "",
        "onInflate",
        "",
        "viewType",
        "",
        "view",
        "Landroid/view/View;",
        "kotlin_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x1,
        0x10
    }
.end annotation


# virtual methods
.method public abstract onInflate(ILandroid/view/View;)V
.end method

###### Class com.github.nukc.stateview.StateView.OnRetryClickListener (com.github.nukc.stateview.StateView$OnRetryClickListener)
.class public interface abstract Lcom/github/nukc/stateview/StateView$OnRetryClickListener;
.super Ljava/lang/Object;
.source "StateView.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/github/nukc/stateview/StateView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "OnRetryClickListener"
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000\u0010\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0002\n\u0000\u0008f\u0018\u00002\u00020\u0001J\u0008\u0010\u0002\u001a\u00020\u0003H&\u00a8\u0006\u0004"
    }
    d2 = {
        "Lcom/github/nukc/stateview/StateView$OnRetryClickListener;",
        "",
        "onRetryClick",
        "",
        "kotlin_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x1,
        0x10
    }
.end annotation


# virtual methods
.method public abstract onRetryClick()V
.end method

###### Class com.github.nukc.stateview.StateView.ViewType (com.github.nukc.stateview.StateView$ViewType)
.class public interface abstract annotation Lcom/github/nukc/stateview/StateView$ViewType;
.super Ljava/lang/Object;
.source "StateView.kt"

# interfaces
.implements Ljava/lang/annotation/Annotation;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/github/nukc/stateview/StateView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2609
    name = "ViewType"
.end annotation

.annotation runtime Ljava/lang/annotation/Retention;
    value = .enum Ljava/lang/annotation/RetentionPolicy;->SOURCE:Ljava/lang/annotation/RetentionPolicy;
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000\n\n\u0002\u0018\u0002\n\u0002\u0010\u001b\n\u0000\u0008\u0087\u0002\u0018\u00002\u00020\u0001B\u0000\u00a8\u0006\u0002"
    }
    d2 = {
        "Lcom/github/nukc/stateview/StateView$ViewType;",
        "",
        "kotlin_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x1,
        0x10
    }
.end annotation

.annotation runtime Lkotlin/annotation/Retention;
    value = .enum Lkotlin/annotation/AnnotationRetention;->SOURCE:Lkotlin/annotation/AnnotationRetention;
.end annotation

###### Class com.github.nukc.stateview.StateView.AnonymousClass1 (com.github.nukc.stateview.StateView$setupRetryClickListener$1)
.class final Lcom/github/nukc/stateview/StateView$setupRetryClickListener$1;
.super Ljava/lang/Object;
.source "StateView.kt"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/github/nukc/stateview/StateView;->setupRetryClickListener()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000\u0010\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0010\u0000\u001a\u00020\u00012\u000e\u0010\u0002\u001a\n \u0004*\u0004\u0018\u00010\u00030\u0003H\n\u00a2\u0006\u0002\u0008\u0005"
    }
    d2 = {
        "<anonymous>",
        "",
        "it",
        "Landroid/view/View;",
        "kotlin.jvm.PlatformType",
        "onClick"
    }
    k = 0x3
    mv = {
        0x1,
        0x1,
        0x10
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/github/nukc/stateview/StateView;


# direct methods
.method constructor <init>(Lcom/github/nukc/stateview/StateView;)V
    .registers 2

    iput-object p1, p0, Lcom/github/nukc/stateview/StateView$setupRetryClickListener$1;->this$0:Lcom/github/nukc/stateview/StateView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 5

    .line 300
    iget-object p1, p0, Lcom/github/nukc/stateview/StateView$setupRetryClickListener$1;->this$0:Lcom/github/nukc/stateview/StateView;

    invoke-virtual {p1}, Lcom/github/nukc/stateview/StateView;->getOnRetryClickListener()Lcom/github/nukc/stateview/StateView$OnRetryClickListener;

    move-result-object p1

    if-eqz p1, :cond_24

    .line 301
    iget-object p1, p0, Lcom/github/nukc/stateview/StateView$setupRetryClickListener$1;->this$0:Lcom/github/nukc/stateview/StateView;

    invoke-virtual {p1}, Lcom/github/nukc/stateview/StateView;->showLoading()Landroid/view/View;

    .line 302
    iget-object p1, p0, Lcom/github/nukc/stateview/StateView$setupRetryClickListener$1;->this$0:Lcom/github/nukc/stateview/StateView;

    invoke-virtual {p1}, Lcom/github/nukc/stateview/StateView;->getRetryView()Landroid/view/View;

    move-result-object p1

    if-nez p1, :cond_18

    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_18
    new-instance v0, Lcom/github/nukc/stateview/StateView$setupRetryClickListener$1$1;

    invoke-direct {v0, p0}, Lcom/github/nukc/stateview/StateView$setupRetryClickListener$1$1;-><init>(Lcom/github/nukc/stateview/StateView$setupRetryClickListener$1;)V

    check-cast v0, Ljava/lang/Runnable;

    const-wide/16 v1, 0x190

    invoke-virtual {p1, v0, v1, v2}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_24
    return-void
.end method

###### Class com.github.nukc.stateview.StateView.AnonymousClass1.RunnableC00051 (com.github.nukc.stateview.StateView$setupRetryClickListener$1$1)
.class final Lcom/github/nukc/stateview/StateView$setupRetryClickListener$1$1;
.super Ljava/lang/Object;
.source "StateView.kt"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/github/nukc/stateview/StateView$setupRetryClickListener$1;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000\u0008\n\u0000\n\u0002\u0010\u0002\n\u0000\u0010\u0000\u001a\u00020\u0001H\n\u00a2\u0006\u0002\u0008\u0002"
    }
    d2 = {
        "<anonymous>",
        "",
        "run"
    }
    k = 0x3
    mv = {
        0x1,
        0x1,
        0x10
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/github/nukc/stateview/StateView$setupRetryClickListener$1;


# direct methods
.method constructor <init>(Lcom/github/nukc/stateview/StateView$setupRetryClickListener$1;)V
    .registers 2

    iput-object p1, p0, Lcom/github/nukc/stateview/StateView$setupRetryClickListener$1$1;->this$0:Lcom/github/nukc/stateview/StateView$setupRetryClickListener$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 303
    iget-object v0, p0, Lcom/github/nukc/stateview/StateView$setupRetryClickListener$1$1;->this$0:Lcom/github/nukc/stateview/StateView$setupRetryClickListener$1;

    iget-object v0, v0, Lcom/github/nukc/stateview/StateView$setupRetryClickListener$1;->this$0:Lcom/github/nukc/stateview/StateView;

    invoke-virtual {v0}, Lcom/github/nukc/stateview/StateView;->getOnRetryClickListener()Lcom/github/nukc/stateview/StateView$OnRetryClickListener;

    move-result-object v0

    if-eqz v0, :cond_d

    invoke-interface {v0}, Lcom/github/nukc/stateview/StateView$OnRetryClickListener;->onRetryClick()V

    :cond_d
    return-void
.end method

###### Class com.github.nukc.stateview.StateView.C00441 (com.github.nukc.stateview.StateView$startAnimation$1)
.class public final Lcom/github/nukc/stateview/StateView$startAnimation$1;
.super Landroid/animation/AnimatorListenerAdapter;
.source "StateView.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/github/nukc/stateview/StateView;->startAnimation(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000\u0019\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0010\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016J\u0010\u0010\u0006\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016\u00a8\u0006\u0007"
    }
    d2 = {
        "com/github/nukc/stateview/StateView$startAnimation$1",
        "Landroid/animation/AnimatorListenerAdapter;",
        "onAnimationEnd",
        "",
        "animation",
        "Landroid/animation/Animator;",
        "onAnimationStart",
        "kotlin_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x1,
        0x10
    }
.end annotation


# instance fields
.field final synthetic $toShow:Z

.field final synthetic $view:Landroid/view/View;


# direct methods
.method constructor <init>(ZLandroid/view/View;)V
    .registers 3

    .line 189
    iput-boolean p1, p0, Lcom/github/nukc/stateview/StateView$startAnimation$1;->$toShow:Z

    iput-object p2, p0, Lcom/github/nukc/stateview/StateView$startAnimation$1;->$view:Landroid/view/View;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .registers 3

    const-string v0, "animation"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 191
    invoke-super {p0, p1}, Landroid/animation/AnimatorListenerAdapter;->onAnimationEnd(Landroid/animation/Animator;)V

    .line 192
    iget-boolean p1, p0, Lcom/github/nukc/stateview/StateView$startAnimation$1;->$toShow:Z

    if-nez p1, :cond_13

    .line 193
    iget-object p1, p0, Lcom/github/nukc/stateview/StateView$startAnimation$1;->$view:Landroid/view/View;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_13
    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .registers 3

    const-string v0, "animation"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 198
    invoke-super {p0, p1}, Landroid/animation/AnimatorListenerAdapter;->onAnimationStart(Landroid/animation/Animator;)V

    .line 199
    iget-boolean p1, p0, Lcom/github/nukc/stateview/StateView$startAnimation$1;->$toShow:Z

    if-eqz p1, :cond_12

    .line 200
    iget-object p1, p0, Lcom/github/nukc/stateview/StateView$startAnimation$1;->$view:Landroid/view/View;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_12
    return-void
.end method
