###### Class top.niunaijun.blackboxa.view.list.ListAdapter (top.niunaijun.blackboxa.view.list.ListAdapter)
.class public final Ltop/niunaijun/blackboxa/view/list/ListAdapter;
.super Lcbfg/rvadapter/RVHolderFactory;
.source "ListAdapter.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ltop/niunaijun/blackboxa/view/list/ListAdapter$ListVH;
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
        "Ltop/niunaijun/blackboxa/view/list/ListAdapter;",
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
        "ListVH",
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
    new-instance p2, Ltop/niunaijun/blackboxa/view/list/ListAdapter$ListVH;

    const p3, 0x7f0b0040

    invoke-virtual {p0, p3, p1}, Ltop/niunaijun/blackboxa/view/list/ListAdapter;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    invoke-direct {p2, p1}, Ltop/niunaijun/blackboxa/view/list/ListAdapter$ListVH;-><init>(Landroid/view/View;)V

    check-cast p2, Lcbfg/rvadapter/RVHolder;

    return-object p2
.end method

###### Class top.niunaijun.blackboxa.view.list.ListAdapter.ListVH (top.niunaijun.blackboxa.view.list.ListAdapter$ListVH)
.class public final Ltop/niunaijun/blackboxa/view/list/ListAdapter$ListVH;
.super Lcbfg/rvadapter/RVHolder;
.source "ListAdapter.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackboxa/view/list/ListAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "ListVH"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcbfg/rvadapter/RVHolder<",
        "Ltop/niunaijun/blackboxa/bean/InstalledAppBean;",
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
        "\u00002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0000\n\u0000\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001B\r\u0012\u0006\u0010\u0003\u001a\u00020\u0004\u00a2\u0006\u0002\u0010\u0005J\"\u0010\n\u001a\u00020\u000b2\u0006\u0010\u000c\u001a\u00020\u00022\u0006\u0010\r\u001a\u00020\u000e2\u0008\u0010\u000f\u001a\u0004\u0018\u00010\u0010H\u0016R\u0011\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\t\u00a8\u0006\u0011"
    }
    d2 = {
        "Ltop/niunaijun/blackboxa/view/list/ListAdapter$ListVH;",
        "Lcbfg/rvadapter/RVHolder;",
        "Ltop/niunaijun/blackboxa/bean/InstalledAppBean;",
        "itemView",
        "Landroid/view/View;",
        "(Landroid/view/View;)V",
        "binding",
        "Ltop/niunaijun/blackboxa/databinding/ItemPackageBinding;",
        "getBinding",
        "()Ltop/niunaijun/blackboxa/databinding/ItemPackageBinding;",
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
.field private final binding:Ltop/niunaijun/blackboxa/databinding/ItemPackageBinding;


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .registers 3

    const-string v0, "itemView"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 24
    invoke-direct {p0, p1}, Lcbfg/rvadapter/RVHolder;-><init>(Landroid/view/View;)V

    .line 26
    invoke-static {p1}, Ltop/niunaijun/blackboxa/databinding/ItemPackageBinding;->bind(Landroid/view/View;)Ltop/niunaijun/blackboxa/databinding/ItemPackageBinding;

    move-result-object p1

    const-string v0, "ItemPackageBinding.bind(itemView)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Ltop/niunaijun/blackboxa/view/list/ListAdapter$ListVH;->binding:Ltop/niunaijun/blackboxa/databinding/ItemPackageBinding;

    return-void
.end method


# virtual methods
.method public final getBinding()Ltop/niunaijun/blackboxa/databinding/ItemPackageBinding;
    .registers 2

    .line 26
    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/list/ListAdapter$ListVH;->binding:Ltop/niunaijun/blackboxa/databinding/ItemPackageBinding;

    return-object v0
.end method

.method public bridge synthetic setContent(Ljava/lang/Object;ZLjava/lang/Object;)V
    .registers 4

    .line 24
    check-cast p1, Ltop/niunaijun/blackboxa/bean/InstalledAppBean;

    invoke-virtual {p0, p1, p2, p3}, Ltop/niunaijun/blackboxa/view/list/ListAdapter$ListVH;->setContent(Ltop/niunaijun/blackboxa/bean/InstalledAppBean;ZLjava/lang/Object;)V

    return-void
.end method

.method public setContent(Ltop/niunaijun/blackboxa/bean/InstalledAppBean;ZLjava/lang/Object;)V
    .registers 4

    const-string p2, "item"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 28
    iget-object p2, p0, Ltop/niunaijun/blackboxa/view/list/ListAdapter$ListVH;->binding:Ltop/niunaijun/blackboxa/databinding/ItemPackageBinding;

    iget-object p2, p2, Ltop/niunaijun/blackboxa/databinding/ItemPackageBinding;->icon:Landroid/widget/ImageView;

    invoke-virtual {p1}, Ltop/niunaijun/blackboxa/bean/InstalledAppBean;->getIcon()Landroid/graphics/drawable/Drawable;

    move-result-object p3

    invoke-virtual {p2, p3}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 29
    iget-object p2, p0, Ltop/niunaijun/blackboxa/view/list/ListAdapter$ListVH;->binding:Ltop/niunaijun/blackboxa/databinding/ItemPackageBinding;

    iget-object p2, p2, Ltop/niunaijun/blackboxa/databinding/ItemPackageBinding;->name:Landroid/widget/TextView;

    const-string p3, "binding.name"

    invoke-static {p2, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Ltop/niunaijun/blackboxa/bean/InstalledAppBean;->getName()Ljava/lang/String;

    move-result-object p3

    check-cast p3, Ljava/lang/CharSequence;

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 30
    iget-object p2, p0, Ltop/niunaijun/blackboxa/view/list/ListAdapter$ListVH;->binding:Ltop/niunaijun/blackboxa/databinding/ItemPackageBinding;

    iget-object p2, p2, Ltop/niunaijun/blackboxa/databinding/ItemPackageBinding;->packageName:Landroid/widget/TextView;

    const-string p3, "binding.packageName"

    invoke-static {p2, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Ltop/niunaijun/blackboxa/bean/InstalledAppBean;->getPackageName()Ljava/lang/String;

    move-result-object p3

    check-cast p3, Ljava/lang/CharSequence;

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 31
    iget-object p2, p0, Ltop/niunaijun/blackboxa/view/list/ListAdapter$ListVH;->binding:Ltop/niunaijun/blackboxa/databinding/ItemPackageBinding;

    iget-object p2, p2, Ltop/niunaijun/blackboxa/databinding/ItemPackageBinding;->cornerLabel:Lcom/othershe/cornerlabelview/CornerLabelView;

    const-string p3, "binding.cornerLabel"

    invoke-static {p2, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Ltop/niunaijun/blackboxa/bean/InstalledAppBean;->isInstall()Z

    move-result p1

    if-eqz p1, :cond_45

    const/4 p1, 0x0

    goto :goto_47

    :cond_45
    const/16 p1, 0x8

    :goto_47
    invoke-virtual {p2, p1}, Lcom/othershe/cornerlabelview/CornerLabelView;->setVisibility(I)V

    return-void
.end method
