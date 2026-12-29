###### Class top.niunaijun.blackboxa.view.xp.XpAdapter (top.niunaijun.blackboxa.view.xp.XpAdapter)
.class public final Ltop/niunaijun/blackboxa/view/xp/XpAdapter;
.super Lcbfg/rvadapter/RVHolderFactory;
.source "XpAdapter.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ltop/niunaijun/blackboxa/view/xp/XpAdapter$XpVH;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000$\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0003\u0018\u00002\u00020\u0001:\u0001\u000bB\u0005\u00a2\u0006\u0002\u0010\u0002J*\u0010\u0003\u001a\n\u0012\u0006\u0008\u0001\u0012\u00020\u00050\u00042\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u00072\u0006\u0010\u0008\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u0005H\u0016\u00a8\u0006\u000c"
    }
    d2 = {
        "Ltop/niunaijun/blackboxa/view/xp/XpAdapter;",
        "Lcbfg/rvadapter/RVHolderFactory;",
        "()V",
        "createViewHolder",
        "Lcbfg/rvadapter/RVHolder;",
        "",
        "parent",
        "Landroid/view/ViewGroup;",
        "viewType",
        "",
        "item",
        "XpVH",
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

    .line 18
    invoke-direct {p0}, Lcbfg/rvadapter/RVHolderFactory;-><init>()V

    return-void
.end method


# virtual methods
.method public createViewHolder(Landroid/view/ViewGroup;ILjava/lang/Object;)Lcbfg/rvadapter/RVHolder;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/ViewGroup;",
            "I",
            "Ljava/lang/Object;",
            ")",
            "Lcbfg/rvadapter/RVHolder<",
            "+",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    const-string p2, "item"

    invoke-static {p3, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 21
    new-instance p2, Ltop/niunaijun/blackboxa/view/xp/XpAdapter$XpVH;

    const p3, 0x7f0b0042

    invoke-virtual {p0, p3, p1}, Ltop/niunaijun/blackboxa/view/xp/XpAdapter;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    invoke-direct {p2, p1}, Ltop/niunaijun/blackboxa/view/xp/XpAdapter$XpVH;-><init>(Landroid/view/View;)V

    check-cast p2, Lcbfg/rvadapter/RVHolder;

    return-object p2
.end method

###### Class top.niunaijun.blackboxa.view.xp.XpAdapter.XpVH (top.niunaijun.blackboxa.view.xp.XpAdapter$XpVH)
.class public final Ltop/niunaijun/blackboxa/view/xp/XpAdapter$XpVH;
.super Lcbfg/rvadapter/RVHolder;
.source "XpAdapter.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackboxa/view/xp/XpAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "XpVH"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcbfg/rvadapter/RVHolder<",
        "Ltop/niunaijun/blackboxa/bean/XpModuleInfo;",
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
        "\u00000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0000\n\u0000\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001B\r\u0012\u0006\u0010\u0003\u001a\u00020\u0004\u00a2\u0006\u0002\u0010\u0005J\"\u0010\u0008\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u00022\u0006\u0010\u000b\u001a\u00020\u000c2\u0008\u0010\r\u001a\u0004\u0018\u00010\u000eH\u0016R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u000f"
    }
    d2 = {
        "Ltop/niunaijun/blackboxa/view/xp/XpAdapter$XpVH;",
        "Lcbfg/rvadapter/RVHolder;",
        "Ltop/niunaijun/blackboxa/bean/XpModuleInfo;",
        "itemView",
        "Landroid/view/View;",
        "(Landroid/view/View;)V",
        "binding",
        "Ltop/niunaijun/blackboxa/databinding/ItemXpBinding;",
        "setContent",
        "",
        "item",
        "isSelected",
        "",
        "payload",
        "",
        "app_BlackBox64Release"
    }
    k = 0x1
    mv = {
        0x1,
        0x4,
        0x2
    }
.end annotation


# instance fields
.field private final binding:Ltop/niunaijun/blackboxa/databinding/ItemXpBinding;


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .registers 3

    const-string v0, "itemView"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 24
    invoke-direct {p0, p1}, Lcbfg/rvadapter/RVHolder;-><init>(Landroid/view/View;)V

    .line 26
    invoke-static {p1}, Ltop/niunaijun/blackboxa/databinding/ItemXpBinding;->bind(Landroid/view/View;)Ltop/niunaijun/blackboxa/databinding/ItemXpBinding;

    move-result-object p1

    const-string v0, "ItemXpBinding.bind(itemView)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Ltop/niunaijun/blackboxa/view/xp/XpAdapter$XpVH;->binding:Ltop/niunaijun/blackboxa/databinding/ItemXpBinding;

    return-void
.end method

.method public static final synthetic access$getBinding$p(Ltop/niunaijun/blackboxa/view/xp/XpAdapter$XpVH;)Ltop/niunaijun/blackboxa/databinding/ItemXpBinding;
    .registers 1

    .line 24
    iget-object p0, p0, Ltop/niunaijun/blackboxa/view/xp/XpAdapter$XpVH;->binding:Ltop/niunaijun/blackboxa/databinding/ItemXpBinding;

    return-object p0
.end method


# virtual methods
.method public bridge synthetic setContent(Ljava/lang/Object;ZLjava/lang/Object;)V
    .registers 4

    .line 24
    check-cast p1, Ltop/niunaijun/blackboxa/bean/XpModuleInfo;

    invoke-virtual {p0, p1, p2, p3}, Ltop/niunaijun/blackboxa/view/xp/XpAdapter$XpVH;->setContent(Ltop/niunaijun/blackboxa/bean/XpModuleInfo;ZLjava/lang/Object;)V

    return-void
.end method

.method public setContent(Ltop/niunaijun/blackboxa/bean/XpModuleInfo;ZLjava/lang/Object;)V
    .registers 4

    const-string p2, "item"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 29
    iget-object p2, p0, Ltop/niunaijun/blackboxa/view/xp/XpAdapter$XpVH;->binding:Ltop/niunaijun/blackboxa/databinding/ItemXpBinding;

    iget-object p2, p2, Ltop/niunaijun/blackboxa/databinding/ItemXpBinding;->icon:Landroid/widget/ImageView;

    invoke-virtual {p1}, Ltop/niunaijun/blackboxa/bean/XpModuleInfo;->getIcon()Landroid/graphics/drawable/Drawable;

    move-result-object p3

    invoke-virtual {p2, p3}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 30
    iget-object p2, p0, Ltop/niunaijun/blackboxa/view/xp/XpAdapter$XpVH;->binding:Ltop/niunaijun/blackboxa/databinding/ItemXpBinding;

    iget-object p2, p2, Ltop/niunaijun/blackboxa/databinding/ItemXpBinding;->name:Landroid/widget/TextView;

    const-string p3, "binding.name"

    invoke-static {p2, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Ltop/niunaijun/blackboxa/bean/XpModuleInfo;->getName()Ljava/lang/String;

    move-result-object p3

    check-cast p3, Ljava/lang/CharSequence;

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 31
    iget-object p2, p0, Ltop/niunaijun/blackboxa/view/xp/XpAdapter$XpVH;->binding:Ltop/niunaijun/blackboxa/databinding/ItemXpBinding;

    iget-object p2, p2, Ltop/niunaijun/blackboxa/databinding/ItemXpBinding;->desc:Landroid/widget/TextView;

    const-string p3, "binding.desc"

    invoke-static {p2, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Ltop/niunaijun/blackboxa/bean/XpModuleInfo;->getDesc()Ljava/lang/String;

    move-result-object p3

    check-cast p3, Ljava/lang/CharSequence;

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 32
    iget-object p2, p0, Ltop/niunaijun/blackboxa/view/xp/XpAdapter$XpVH;->binding:Ltop/niunaijun/blackboxa/databinding/ItemXpBinding;

    iget-object p2, p2, Ltop/niunaijun/blackboxa/databinding/ItemXpBinding;->enable:Landroid/widget/CheckBox;

    const-string p3, "binding.enable"

    invoke-static {p2, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Ltop/niunaijun/blackboxa/bean/XpModuleInfo;->getEnable()Z

    move-result p1

    invoke-virtual {p2, p1}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 33
    iget-object p1, p0, Ltop/niunaijun/blackboxa/view/xp/XpAdapter$XpVH;->binding:Ltop/niunaijun/blackboxa/databinding/ItemXpBinding;

    iget-object p1, p1, Ltop/niunaijun/blackboxa/databinding/ItemXpBinding;->enable:Landroid/widget/CheckBox;

    new-instance p2, Ltop/niunaijun/blackboxa/view/xp/XpAdapter$XpVH$setContent$1;

    invoke-direct {p2, p0}, Ltop/niunaijun/blackboxa/view/xp/XpAdapter$XpVH$setContent$1;-><init>(Ltop/niunaijun/blackboxa/view/xp/XpAdapter$XpVH;)V

    check-cast p2, Landroid/widget/CompoundButton$OnCheckedChangeListener;

    invoke-virtual {p1, p2}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    return-void
.end method

###### Class top.niunaijun.blackboxa.view.xp.XpAdapter$XpVH$setContent$1 (top.niunaijun.blackboxa.view.xp.XpAdapter$XpVH$setContent$1)
.class final Ltop/niunaijun/blackboxa/view/xp/XpAdapter$XpVH$setContent$1;
.super Ljava/lang/Object;
.source "XpAdapter.kt"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ltop/niunaijun/blackboxa/view/xp/XpAdapter$XpVH;->setContent(Ltop/niunaijun/blackboxa/bean/XpModuleInfo;ZLjava/lang/Object;)V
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
        "\u0000\u0016\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0000\u0010\u0000\u001a\u00020\u00012\u000e\u0010\u0002\u001a\n \u0004*\u0004\u0018\u00010\u00030\u00032\u0006\u0010\u0005\u001a\u00020\u0006H\n\u00a2\u0006\u0002\u0008\u0007"
    }
    d2 = {
        "<anonymous>",
        "",
        "buttonView",
        "Landroid/widget/CompoundButton;",
        "kotlin.jvm.PlatformType",
        "<anonymous parameter 1>",
        "",
        "onCheckedChanged"
    }
    k = 0x3
    mv = {
        0x1,
        0x4,
        0x2
    }
.end annotation


# instance fields
.field final synthetic this$0:Ltop/niunaijun/blackboxa/view/xp/XpAdapter$XpVH;


# direct methods
.method constructor <init>(Ltop/niunaijun/blackboxa/view/xp/XpAdapter$XpVH;)V
    .registers 2

    iput-object p1, p0, Ltop/niunaijun/blackboxa/view/xp/XpAdapter$XpVH$setContent$1;->this$0:Ltop/niunaijun/blackboxa/view/xp/XpAdapter$XpVH;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .registers 3

    const-string p2, "buttonView"

    .line 34
    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/widget/CompoundButton;->isPressed()Z

    move-result p1

    if-eqz p1, :cond_18

    .line 35
    iget-object p1, p0, Ltop/niunaijun/blackboxa/view/xp/XpAdapter$XpVH$setContent$1;->this$0:Ltop/niunaijun/blackboxa/view/xp/XpAdapter$XpVH;

    invoke-static {p1}, Ltop/niunaijun/blackboxa/view/xp/XpAdapter$XpVH;->access$getBinding$p(Ltop/niunaijun/blackboxa/view/xp/XpAdapter$XpVH;)Ltop/niunaijun/blackboxa/databinding/ItemXpBinding;

    move-result-object p1

    invoke-virtual {p1}, Ltop/niunaijun/blackboxa/databinding/ItemXpBinding;->getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/constraintlayout/widget/ConstraintLayout;->performClick()Z

    :cond_18
    return-void
.end method
