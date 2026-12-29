###### Class com.roger.catloadinglibrary.CatLoadingView (com.roger.catloadinglibrary.CatLoadingView)
.class public final Lcom/roger/catloadinglibrary/CatLoadingView;
.super Lcom/roger/catloadinglibrary/BaseDialogFragment;
.source "CatLoadingView.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000Z\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u000b\n\u0002\u0008\u0003\u0018\u00002\u00020\u0001B\u0005\u00a2\u0006\u0002\u0010\u0002J\u0012\u0010\u0018\u001a\u00020\u00132\u0008\u0010\u0019\u001a\u0004\u0018\u00010\u001aH\u0016J\u0008\u0010\u001b\u001a\u00020\u001cH\u0016J\u0008\u0010\u001d\u001a\u00020\u001cH\u0016J\u0008\u0010\u001e\u001a\u00020\u001cH\u0016J\u000e\u0010\u001f\u001a\u00020\u001c2\u0006\u0010\u0005\u001a\u00020\u0006J\u000e\u0010 \u001a\u00020\u001c2\u0006\u0010!\u001a\u00020\"J\u0010\u0010#\u001a\u00020\u001c2\u0008\u0010$\u001a\u0004\u0018\u00010\u0017R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0008X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\nX\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u0008X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000c\u001a\u00020\nX\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u000eX\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\u000eX\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0010\u001a\u00020\u0011X\u0082.\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0012\u001a\u0004\u0018\u00010\u0013X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0014\u001a\u00020\u0008X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0015\u001a\u00020\nX\u0082.\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0016\u001a\u0004\u0018\u00010\u0017X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006%"
    }
    d2 = {
        "Lcom/roger/catloadinglibrary/CatLoadingView;",
        "Lcom/roger/catloadinglibrary/BaseDialogFragment;",
        "()V",
        "background",
        "Landroid/widget/RelativeLayout;",
        "color",
        "",
        "eyeLeft",
        "Landroid/view/View;",
        "eyeLeftAnim",
        "Landroid/view/animation/Animation;",
        "eyeRight",
        "eyeRightAnim",
        "eyelidLeft",
        "Lcom/roger/catloadinglibrary/EyelidView;",
        "eyelidRight",
        "graduallyTextView",
        "Lcom/roger/catloadinglibrary/GraduallyTextView;",
        "mainDialog",
        "Landroid/app/Dialog;",
        "mouse",
        "operatingAnim",
        "viewText",
        "",
        "onCreateDialog",
        "savedInstanceState",
        "Landroid/os/Bundle;",
        "onDestroyView",
        "",
        "onPause",
        "onResume",
        "setBackgroundColor",
        "setClickCancelAble",
        "flag",
        "",
        "setText",
        "labelText",
        "catloadinglibrary_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x4,
        0x1
    }
.end annotation


# instance fields
.field private _$_findViewCache:Ljava/util/HashMap;

.field private background:Landroid/widget/RelativeLayout;

.field private color:I

.field private eyeLeft:Landroid/view/View;

.field private eyeLeftAnim:Landroid/view/animation/Animation;

.field private eyeRight:Landroid/view/View;

.field private eyeRightAnim:Landroid/view/animation/Animation;

.field private eyelidLeft:Lcom/roger/catloadinglibrary/EyelidView;

.field private eyelidRight:Lcom/roger/catloadinglibrary/EyelidView;

.field private graduallyTextView:Lcom/roger/catloadinglibrary/GraduallyTextView;

.field private mainDialog:Landroid/app/Dialog;

.field private mouse:Landroid/view/View;

.field private operatingAnim:Landroid/view/animation/Animation;

.field private viewText:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 20
    invoke-direct {p0}, Lcom/roger/catloadinglibrary/BaseDialogFragment;-><init>()V

    return-void
.end method

.method public static final synthetic access$getEyelidLeft$p(Lcom/roger/catloadinglibrary/CatLoadingView;)Lcom/roger/catloadinglibrary/EyelidView;
    .registers 2

    .line 20
    iget-object p0, p0, Lcom/roger/catloadinglibrary/CatLoadingView;->eyelidLeft:Lcom/roger/catloadinglibrary/EyelidView;

    if-nez p0, :cond_9

    const-string v0, "eyelidLeft"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    :cond_9
    return-object p0
.end method

.method public static final synthetic access$getEyelidRight$p(Lcom/roger/catloadinglibrary/CatLoadingView;)Lcom/roger/catloadinglibrary/EyelidView;
    .registers 2

    .line 20
    iget-object p0, p0, Lcom/roger/catloadinglibrary/CatLoadingView;->eyelidRight:Lcom/roger/catloadinglibrary/EyelidView;

    if-nez p0, :cond_9

    const-string v0, "eyelidRight"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    :cond_9
    return-object p0
.end method

.method public static final synthetic access$setEyelidLeft$p(Lcom/roger/catloadinglibrary/CatLoadingView;Lcom/roger/catloadinglibrary/EyelidView;)V
    .registers 2

    .line 20
    iput-object p1, p0, Lcom/roger/catloadinglibrary/CatLoadingView;->eyelidLeft:Lcom/roger/catloadinglibrary/EyelidView;

    return-void
.end method

.method public static final synthetic access$setEyelidRight$p(Lcom/roger/catloadinglibrary/CatLoadingView;Lcom/roger/catloadinglibrary/EyelidView;)V
    .registers 2

    .line 20
    iput-object p1, p0, Lcom/roger/catloadinglibrary/CatLoadingView;->eyelidRight:Lcom/roger/catloadinglibrary/EyelidView;

    return-void
.end method


# virtual methods
.method public _$_clearFindViewByIdCache()V
    .registers 2

    iget-object v0, p0, Lcom/roger/catloadinglibrary/CatLoadingView;->_$_findViewCache:Ljava/util/HashMap;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    :cond_7
    return-void
.end method

.method public _$_findCachedViewById(I)Landroid/view/View;
    .registers 4

    iget-object v0, p0, Lcom/roger/catloadinglibrary/CatLoadingView;->_$_findViewCache:Ljava/util/HashMap;

    if-nez v0, :cond_b

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/roger/catloadinglibrary/CatLoadingView;->_$_findViewCache:Ljava/util/HashMap;

    :cond_b
    iget-object v0, p0, Lcom/roger/catloadinglibrary/CatLoadingView;->_$_findViewCache:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    if-nez v0, :cond_2e

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getView()Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_21

    const/4 p1, 0x0

    return-object p1

    :cond_21
    invoke-virtual {v0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lcom/roger/catloadinglibrary/CatLoadingView;->_$_findViewCache:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v1, p1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2e
    return-object v0
.end method

.method public onCreateDialog(Landroid/os/Bundle;)Landroid/app/Dialog;
    .registers 14

    .line 36
    new-instance p1, Landroid/app/Dialog;

    invoke-virtual {p0}, Lcom/roger/catloadinglibrary/CatLoadingView;->requireActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    check-cast v0, Landroid/content/Context;

    sget v1, Lcom/roger/catloadinglibrary/R$style;->cart_dialog:I

    invoke-direct {p1, v0, v1}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    .line 37
    sget v0, Lcom/roger/catloadinglibrary/R$layout;->catloading_main:I

    invoke-virtual {p1, v0}, Landroid/app/Dialog;->setContentView(I)V

    .line 38
    invoke-virtual {p1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :cond_1d

    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/view/Window;->setGravity(I)V

    .line 39
    :cond_1d
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 36
    iput-object p1, p0, Lcom/roger/catloadinglibrary/CatLoadingView;->mainDialog:Landroid/app/Dialog;

    .line 40
    new-instance p1, Landroid/view/animation/RotateAnimation;

    const/high16 v2, 0x43b40000    # 360.0f

    const/4 v3, 0x0

    const/4 v4, 0x1

    const/high16 v5, 0x3f000000    # 0.5f

    const/4 v6, 0x1

    const/high16 v7, 0x3f000000    # 0.5f

    move-object v1, p1

    invoke-direct/range {v1 .. v7}, Landroid/view/animation/RotateAnimation;-><init>(FFIFIF)V

    check-cast p1, Landroid/view/animation/Animation;

    iput-object p1, p0, Lcom/roger/catloadinglibrary/CatLoadingView;->operatingAnim:Landroid/view/animation/Animation;

    const-string v0, "operatingAnim"

    if-nez p1, :cond_3b

    .line 44
    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    :cond_3b
    const/4 v1, -0x1

    invoke-virtual {p1, v1}, Landroid/view/animation/Animation;->setRepeatCount(I)V

    .line 45
    iget-object p1, p0, Lcom/roger/catloadinglibrary/CatLoadingView;->operatingAnim:Landroid/view/animation/Animation;

    if-nez p1, :cond_46

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    :cond_46
    const-wide/16 v2, 0x7d0

    invoke-virtual {p1, v2, v3}, Landroid/view/animation/Animation;->setDuration(J)V

    .line 46
    new-instance p1, Landroid/view/animation/RotateAnimation;

    const/high16 v5, 0x43b40000    # 360.0f

    const/4 v6, 0x0

    const/4 v7, 0x1

    const/high16 v8, 0x3f000000    # 0.5f

    const/4 v9, 0x1

    const/high16 v10, 0x3f000000    # 0.5f

    move-object v4, p1

    invoke-direct/range {v4 .. v10}, Landroid/view/animation/RotateAnimation;-><init>(FFIFIF)V

    check-cast p1, Landroid/view/animation/Animation;

    iput-object p1, p0, Lcom/roger/catloadinglibrary/CatLoadingView;->eyeLeftAnim:Landroid/view/animation/Animation;

    const-string v4, "eyeLeftAnim"

    if-nez p1, :cond_65

    .line 50
    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    :cond_65
    invoke-virtual {p1, v1}, Landroid/view/animation/Animation;->setRepeatCount(I)V

    .line 51
    iget-object p1, p0, Lcom/roger/catloadinglibrary/CatLoadingView;->eyeLeftAnim:Landroid/view/animation/Animation;

    if-nez p1, :cond_6f

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    :cond_6f
    invoke-virtual {p1, v2, v3}, Landroid/view/animation/Animation;->setDuration(J)V

    .line 52
    new-instance p1, Landroid/view/animation/RotateAnimation;

    const/high16 v6, 0x43b40000    # 360.0f

    const/4 v7, 0x0

    const/4 v8, 0x1

    const/high16 v9, 0x3f000000    # 0.5f

    const/4 v10, 0x1

    const/high16 v11, 0x3f000000    # 0.5f

    move-object v5, p1

    invoke-direct/range {v5 .. v11}, Landroid/view/animation/RotateAnimation;-><init>(FFIFIF)V

    check-cast p1, Landroid/view/animation/Animation;

    iput-object p1, p0, Lcom/roger/catloadinglibrary/CatLoadingView;->eyeRightAnim:Landroid/view/animation/Animation;

    const-string v5, "eyeRightAnim"

    if-nez p1, :cond_8c

    .line 56
    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    :cond_8c
    invoke-virtual {p1, v1}, Landroid/view/animation/Animation;->setRepeatCount(I)V

    .line 57
    iget-object p1, p0, Lcom/roger/catloadinglibrary/CatLoadingView;->eyeRightAnim:Landroid/view/animation/Animation;

    if-nez p1, :cond_96

    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    :cond_96
    invoke-virtual {p1, v2, v3}, Landroid/view/animation/Animation;->setDuration(J)V

    .line 58
    new-instance p1, Landroid/view/animation/LinearInterpolator;

    invoke-direct {p1}, Landroid/view/animation/LinearInterpolator;-><init>()V

    .line 59
    iget-object v1, p0, Lcom/roger/catloadinglibrary/CatLoadingView;->operatingAnim:Landroid/view/animation/Animation;

    if-nez v1, :cond_a5

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    :cond_a5
    check-cast p1, Landroid/view/animation/Interpolator;

    invoke-virtual {v1, p1}, Landroid/view/animation/Animation;->setInterpolator(Landroid/view/animation/Interpolator;)V

    .line 60
    iget-object v1, p0, Lcom/roger/catloadinglibrary/CatLoadingView;->eyeLeftAnim:Landroid/view/animation/Animation;

    if-nez v1, :cond_b1

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    :cond_b1
    invoke-virtual {v1, p1}, Landroid/view/animation/Animation;->setInterpolator(Landroid/view/animation/Interpolator;)V

    .line 61
    iget-object v1, p0, Lcom/roger/catloadinglibrary/CatLoadingView;->eyeRightAnim:Landroid/view/animation/Animation;

    if-nez v1, :cond_bb

    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    :cond_bb
    invoke-virtual {v1, p1}, Landroid/view/animation/Animation;->setInterpolator(Landroid/view/animation/Interpolator;)V

    .line 62
    iget-object p1, p0, Lcom/roger/catloadinglibrary/CatLoadingView;->mainDialog:Landroid/app/Dialog;

    if-eqz p1, :cond_1d9

    invoke-virtual {p1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    if-eqz p1, :cond_1d9

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_1d9

    .line 63
    sget v1, Lcom/roger/catloadinglibrary/R$id;->background:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    const-string v2, "view.findViewById(R.id.background)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Landroid/widget/RelativeLayout;

    iput-object v1, p0, Lcom/roger/catloadinglibrary/CatLoadingView;->background:Landroid/widget/RelativeLayout;

    .line 64
    iget v1, p0, Lcom/roger/catloadinglibrary/CatLoadingView;->color:I

    if-eqz v1, :cond_10f

    const-string v1, "view"

    .line 65
    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v2, Lcom/roger/catloadinglibrary/R$drawable;->background:I

    invoke-static {v1, v2}, Landroidx/appcompat/content/res/AppCompatResources;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    if-eqz v1, :cond_10f

    .line 67
    invoke-static {v1}, Landroidx/core/graphics/drawable/DrawableCompat;->wrap(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    .line 68
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    iget v3, p0, Lcom/roger/catloadinglibrary/CatLoadingView;->color:I

    invoke-static {v2, v3}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v2

    invoke-static {v1, v2}, Landroidx/core/graphics/drawable/DrawableCompat;->setTint(Landroid/graphics/drawable/Drawable;I)V

    .line 69
    iget-object v2, p0, Lcom/roger/catloadinglibrary/CatLoadingView;->background:Landroid/widget/RelativeLayout;

    if-nez v2, :cond_10c

    const-string v3, "background"

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    :cond_10c
    invoke-virtual {v2, v1}, Landroid/widget/RelativeLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 72
    :cond_10f
    sget v1, Lcom/roger/catloadinglibrary/R$id;->mouse:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    const-string v2, "view.findViewById(R.id.mouse)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v1, p0, Lcom/roger/catloadinglibrary/CatLoadingView;->mouse:Landroid/view/View;

    .line 73
    sget v1, Lcom/roger/catloadinglibrary/R$id;->eye_left:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    const-string v2, "view.findViewById(R.id.eye_left)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v1, p0, Lcom/roger/catloadinglibrary/CatLoadingView;->eyeLeft:Landroid/view/View;

    .line 74
    sget v1, Lcom/roger/catloadinglibrary/R$id;->eye_right:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    const-string v2, "view.findViewById(R.id.eye_right)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v1, p0, Lcom/roger/catloadinglibrary/CatLoadingView;->eyeRight:Landroid/view/View;

    .line 75
    sget v1, Lcom/roger/catloadinglibrary/R$id;->eyelid_left:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    const-string v2, "null cannot be cast to non-null type com.roger.catloadinglibrary.EyelidView"

    if-eqz v1, :cond_1d3

    check-cast v1, Lcom/roger/catloadinglibrary/EyelidView;

    iput-object v1, p0, Lcom/roger/catloadinglibrary/CatLoadingView;->eyelidLeft:Lcom/roger/catloadinglibrary/EyelidView;

    const-string v3, "eyelidLeft"

    if-nez v1, :cond_14b

    .line 76
    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    :cond_14b
    invoke-virtual {p0}, Lcom/roger/catloadinglibrary/CatLoadingView;->requireContext()Landroid/content/Context;

    move-result-object v4

    sget v5, Lcom/roger/catloadinglibrary/R$color;->eyelid:I

    invoke-static {v4, v5}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v4

    invoke-virtual {v1, v4}, Lcom/roger/catloadinglibrary/EyelidView;->setColor(I)V

    .line 77
    iget-object v1, p0, Lcom/roger/catloadinglibrary/CatLoadingView;->eyelidLeft:Lcom/roger/catloadinglibrary/EyelidView;

    if-nez v1, :cond_15f

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    :cond_15f
    const/4 v3, 0x1

    invoke-virtual {v1, v3}, Lcom/roger/catloadinglibrary/EyelidView;->setFromFull(Z)V

    .line 78
    sget v1, Lcom/roger/catloadinglibrary/R$id;->eyelid_right:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_1cd

    check-cast v1, Lcom/roger/catloadinglibrary/EyelidView;

    iput-object v1, p0, Lcom/roger/catloadinglibrary/CatLoadingView;->eyelidRight:Lcom/roger/catloadinglibrary/EyelidView;

    const-string v2, "eyelidRight"

    if-nez v1, :cond_176

    .line 79
    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    :cond_176
    invoke-virtual {p0}, Lcom/roger/catloadinglibrary/CatLoadingView;->requireContext()Landroid/content/Context;

    move-result-object v4

    sget v5, Lcom/roger/catloadinglibrary/R$color;->eyelid:I

    invoke-static {v4, v5}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v4

    invoke-virtual {v1, v4}, Lcom/roger/catloadinglibrary/EyelidView;->setColor(I)V

    .line 80
    iget-object v1, p0, Lcom/roger/catloadinglibrary/CatLoadingView;->eyelidRight:Lcom/roger/catloadinglibrary/EyelidView;

    if-nez v1, :cond_18a

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    :cond_18a
    invoke-virtual {v1, v3}, Lcom/roger/catloadinglibrary/EyelidView;->setFromFull(Z)V

    .line 82
    sget v1, Lcom/roger/catloadinglibrary/R$id;->graduallyTextView:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_1c5

    check-cast p1, Lcom/roger/catloadinglibrary/GraduallyTextView;

    iput-object p1, p0, Lcom/roger/catloadinglibrary/CatLoadingView;->graduallyTextView:Lcom/roger/catloadinglibrary/GraduallyTextView;

    .line 83
    iget-object p1, p0, Lcom/roger/catloadinglibrary/CatLoadingView;->viewText:Ljava/lang/String;

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_1b3

    .line 84
    iget-object p1, p0, Lcom/roger/catloadinglibrary/CatLoadingView;->graduallyTextView:Lcom/roger/catloadinglibrary/GraduallyTextView;

    if-nez p1, :cond_1ac

    const-string v1, "graduallyTextView"

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    :cond_1ac
    iget-object v1, p0, Lcom/roger/catloadinglibrary/CatLoadingView;->viewText:Ljava/lang/String;

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {p1, v1}, Lcom/roger/catloadinglibrary/GraduallyTextView;->setText(Ljava/lang/CharSequence;)V

    .line 86
    :cond_1b3
    iget-object p1, p0, Lcom/roger/catloadinglibrary/CatLoadingView;->operatingAnim:Landroid/view/animation/Animation;

    if-nez p1, :cond_1ba

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    :cond_1ba
    new-instance v0, Lcom/roger/catloadinglibrary/CatLoadingView$onCreateDialog$$inlined$let$lambda$1;

    invoke-direct {v0, p0}, Lcom/roger/catloadinglibrary/CatLoadingView$onCreateDialog$$inlined$let$lambda$1;-><init>(Lcom/roger/catloadinglibrary/CatLoadingView;)V

    check-cast v0, Landroid/view/animation/Animation$AnimationListener;

    invoke-virtual {p1, v0}, Landroid/view/animation/Animation;->setAnimationListener(Landroid/view/animation/Animation$AnimationListener;)V

    goto :goto_1d9

    .line 82
    :cond_1c5
    new-instance p1, Ljava/lang/NullPointerException;

    const-string v0, "null cannot be cast to non-null type com.roger.catloadinglibrary.GraduallyTextView"

    invoke-direct {p1, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 78
    :cond_1cd
    new-instance p1, Ljava/lang/NullPointerException;

    invoke-direct {p1, v2}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 75
    :cond_1d3
    new-instance p1, Ljava/lang/NullPointerException;

    invoke-direct {p1, v2}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 95
    :cond_1d9
    :goto_1d9
    iget-object p1, p0, Lcom/roger/catloadinglibrary/CatLoadingView;->mainDialog:Landroid/app/Dialog;

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    return-object p1
.end method

.method public onDestroyView()V
    .registers 3

    .line 119
    iget-object v0, p0, Lcom/roger/catloadinglibrary/CatLoadingView;->mainDialog:Landroid/app/Dialog;

    if-eqz v0, :cond_17

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_17

    .line 120
    iget-object v0, p0, Lcom/roger/catloadinglibrary/CatLoadingView;->mainDialog:Landroid/app/Dialog;

    if-eqz v0, :cond_12

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    :cond_12
    const/4 v0, 0x0

    .line 121
    check-cast v0, Landroid/app/Dialog;

    iput-object v0, p0, Lcom/roger/catloadinglibrary/CatLoadingView;->mainDialog:Landroid/app/Dialog;

    .line 123
    :cond_17
    invoke-super {p0}, Lcom/roger/catloadinglibrary/BaseDialogFragment;->onDestroyView()V

    .line 124
    invoke-virtual {p0}, Lcom/roger/catloadinglibrary/CatLoadingView;->_$_clearFindViewByIdCache()V

    return-void
.end method

.method public onPause()V
    .registers 3

    .line 109
    iget-object v0, p0, Lcom/roger/catloadinglibrary/CatLoadingView;->mouse:Landroid/view/View;

    if-nez v0, :cond_9

    const-string v1, "mouse"

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    :cond_9
    invoke-virtual {v0}, Landroid/view/View;->clearAnimation()V

    .line 110
    iget-object v0, p0, Lcom/roger/catloadinglibrary/CatLoadingView;->eyeLeft:Landroid/view/View;

    if-nez v0, :cond_15

    const-string v1, "eyeLeft"

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    :cond_15
    invoke-virtual {v0}, Landroid/view/View;->clearAnimation()V

    .line 111
    iget-object v0, p0, Lcom/roger/catloadinglibrary/CatLoadingView;->eyeRight:Landroid/view/View;

    if-nez v0, :cond_21

    const-string v1, "eyeRight"

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    :cond_21
    invoke-virtual {v0}, Landroid/view/View;->clearAnimation()V

    .line 112
    iget-object v0, p0, Lcom/roger/catloadinglibrary/CatLoadingView;->eyelidLeft:Lcom/roger/catloadinglibrary/EyelidView;

    if-nez v0, :cond_2d

    const-string v1, "eyelidLeft"

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    :cond_2d
    invoke-virtual {v0}, Lcom/roger/catloadinglibrary/EyelidView;->stopLoading()V

    .line 113
    iget-object v0, p0, Lcom/roger/catloadinglibrary/CatLoadingView;->eyelidRight:Lcom/roger/catloadinglibrary/EyelidView;

    if-nez v0, :cond_39

    const-string v1, "eyelidRight"

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    :cond_39
    invoke-virtual {v0}, Lcom/roger/catloadinglibrary/EyelidView;->stopLoading()V

    .line 114
    iget-object v0, p0, Lcom/roger/catloadinglibrary/CatLoadingView;->graduallyTextView:Lcom/roger/catloadinglibrary/GraduallyTextView;

    if-nez v0, :cond_45

    const-string v1, "graduallyTextView"

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    :cond_45
    invoke-virtual {v0}, Lcom/roger/catloadinglibrary/GraduallyTextView;->stopLoading()V

    .line 115
    invoke-super {p0}, Lcom/roger/catloadinglibrary/BaseDialogFragment;->onPause()V

    return-void
.end method

.method public onResume()V
    .registers 4

    .line 99
    iget-object v0, p0, Lcom/roger/catloadinglibrary/CatLoadingView;->mouse:Landroid/view/View;

    if-nez v0, :cond_9

    const-string v1, "mouse"

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    :cond_9
    iget-object v1, p0, Lcom/roger/catloadinglibrary/CatLoadingView;->operatingAnim:Landroid/view/animation/Animation;

    if-nez v1, :cond_12

    const-string v2, "operatingAnim"

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    :cond_12
    invoke-virtual {v0, v1}, Landroid/view/View;->setAnimation(Landroid/view/animation/Animation;)V

    .line 100
    iget-object v0, p0, Lcom/roger/catloadinglibrary/CatLoadingView;->eyeLeft:Landroid/view/View;

    if-nez v0, :cond_1e

    const-string v1, "eyeLeft"

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    :cond_1e
    iget-object v1, p0, Lcom/roger/catloadinglibrary/CatLoadingView;->eyeLeftAnim:Landroid/view/animation/Animation;

    if-nez v1, :cond_27

    const-string v2, "eyeLeftAnim"

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    :cond_27
    invoke-virtual {v0, v1}, Landroid/view/View;->setAnimation(Landroid/view/animation/Animation;)V

    .line 101
    iget-object v0, p0, Lcom/roger/catloadinglibrary/CatLoadingView;->eyeRight:Landroid/view/View;

    if-nez v0, :cond_33

    const-string v1, "eyeRight"

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    :cond_33
    iget-object v1, p0, Lcom/roger/catloadinglibrary/CatLoadingView;->eyeRightAnim:Landroid/view/animation/Animation;

    if-nez v1, :cond_3c

    const-string v2, "eyeRightAnim"

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    :cond_3c
    invoke-virtual {v0, v1}, Landroid/view/View;->setAnimation(Landroid/view/animation/Animation;)V

    .line 102
    iget-object v0, p0, Lcom/roger/catloadinglibrary/CatLoadingView;->eyelidLeft:Lcom/roger/catloadinglibrary/EyelidView;

    if-nez v0, :cond_48

    const-string v1, "eyelidLeft"

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    :cond_48
    invoke-virtual {v0}, Lcom/roger/catloadinglibrary/EyelidView;->startLoading()V

    .line 103
    iget-object v0, p0, Lcom/roger/catloadinglibrary/CatLoadingView;->eyelidRight:Lcom/roger/catloadinglibrary/EyelidView;

    if-nez v0, :cond_54

    const-string v1, "eyelidRight"

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    :cond_54
    invoke-virtual {v0}, Lcom/roger/catloadinglibrary/EyelidView;->startLoading()V

    .line 104
    iget-object v0, p0, Lcom/roger/catloadinglibrary/CatLoadingView;->graduallyTextView:Lcom/roger/catloadinglibrary/GraduallyTextView;

    if-nez v0, :cond_60

    const-string v1, "graduallyTextView"

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    :cond_60
    invoke-virtual {v0}, Lcom/roger/catloadinglibrary/GraduallyTextView;->startLoading()V

    .line 105
    invoke-super {p0}, Lcom/roger/catloadinglibrary/BaseDialogFragment;->onResume()V

    return-void
.end method

.method public final setBackgroundColor(I)V
    .registers 2

    .line 135
    iput p1, p0, Lcom/roger/catloadinglibrary/CatLoadingView;->color:I

    return-void
.end method

.method public final setClickCancelAble(Z)V
    .registers 2

    .line 131
    invoke-virtual {p0, p1}, Lcom/roger/catloadinglibrary/CatLoadingView;->setCancelable(Z)V

    return-void
.end method

.method public final setText(Ljava/lang/String;)V
    .registers 2

    .line 127
    iput-object p1, p0, Lcom/roger/catloadinglibrary/CatLoadingView;->viewText:Ljava/lang/String;

    return-void
.end method

###### Class com.roger.catloadinglibrary.CatLoadingView$onCreateDialog$$inlined$let$lambda$1 (com.roger.catloadinglibrary.CatLoadingView$onCreateDialog$$inlined$let$lambda$1)
.class public final Lcom/roger/catloadinglibrary/CatLoadingView$onCreateDialog$$inlined$let$lambda$1;
.super Ljava/lang/Object;
.source "CatLoadingView.kt"

# interfaces
.implements Landroid/view/animation/Animation$AnimationListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/roger/catloadinglibrary/CatLoadingView;->onCreateDialog(Landroid/os/Bundle;)Landroid/app/Dialog;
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
        "\u0000\u0019\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0010\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016J\u0010\u0010\u0006\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016J\u0010\u0010\u0007\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016\u00a8\u0006\u0008\u00b8\u0006\u0000"
    }
    d2 = {
        "com/roger/catloadinglibrary/CatLoadingView$onCreateDialog$2$2",
        "Landroid/view/animation/Animation$AnimationListener;",
        "onAnimationEnd",
        "",
        "animation",
        "Landroid/view/animation/Animation;",
        "onAnimationRepeat",
        "onAnimationStart",
        "catloadinglibrary_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x4,
        0x1
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/roger/catloadinglibrary/CatLoadingView;


# direct methods
.method constructor <init>(Lcom/roger/catloadinglibrary/CatLoadingView;)V
    .registers 2

    iput-object p1, p0, Lcom/roger/catloadinglibrary/CatLoadingView$onCreateDialog$$inlined$let$lambda$1;->this$0:Lcom/roger/catloadinglibrary/CatLoadingView;

    .line 86
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/view/animation/Animation;)V
    .registers 3

    const-string v0, "animation"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public onAnimationRepeat(Landroid/view/animation/Animation;)V
    .registers 3

    const-string v0, "animation"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 90
    iget-object p1, p0, Lcom/roger/catloadinglibrary/CatLoadingView$onCreateDialog$$inlined$let$lambda$1;->this$0:Lcom/roger/catloadinglibrary/CatLoadingView;

    invoke-static {p1}, Lcom/roger/catloadinglibrary/CatLoadingView;->access$getEyelidLeft$p(Lcom/roger/catloadinglibrary/CatLoadingView;)Lcom/roger/catloadinglibrary/EyelidView;

    move-result-object p1

    invoke-virtual {p1}, Lcom/roger/catloadinglibrary/EyelidView;->resetAnimator()V

    .line 91
    iget-object p1, p0, Lcom/roger/catloadinglibrary/CatLoadingView$onCreateDialog$$inlined$let$lambda$1;->this$0:Lcom/roger/catloadinglibrary/CatLoadingView;

    invoke-static {p1}, Lcom/roger/catloadinglibrary/CatLoadingView;->access$getEyelidRight$p(Lcom/roger/catloadinglibrary/CatLoadingView;)Lcom/roger/catloadinglibrary/EyelidView;

    move-result-object p1

    invoke-virtual {p1}, Lcom/roger/catloadinglibrary/EyelidView;->resetAnimator()V

    return-void
.end method

.method public onAnimationStart(Landroid/view/animation/Animation;)V
    .registers 3

    const-string v0, "animation"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method
