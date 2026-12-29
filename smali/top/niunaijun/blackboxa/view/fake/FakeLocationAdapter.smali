###### Class top.niunaijun.blackboxa.view.fake.FakeLocationAdapter (top.niunaijun.blackboxa.view.fake.FakeLocationAdapter)
.class public final Ltop/niunaijun/blackboxa/view/fake/FakeLocationAdapter;
.super Lcbfg/rvadapter/RVHolderFactory;
.source "FakeLocationAdapter.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ltop/niunaijun/blackboxa/view/fake/FakeLocationAdapter$FakeLocationVH;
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
        "Ltop/niunaijun/blackboxa/view/fake/FakeLocationAdapter;",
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
        "FakeLocationVH",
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

    .line 20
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

    .line 23
    new-instance p2, Ltop/niunaijun/blackboxa/view/fake/FakeLocationAdapter$FakeLocationVH;

    const p3, 0x7f0b003e

    invoke-virtual {p0, p3, p1}, Ltop/niunaijun/blackboxa/view/fake/FakeLocationAdapter;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    invoke-direct {p2, p1}, Ltop/niunaijun/blackboxa/view/fake/FakeLocationAdapter$FakeLocationVH;-><init>(Landroid/view/View;)V

    check-cast p2, Lcbfg/rvadapter/RVHolder;

    return-object p2
.end method

###### Class top.niunaijun.blackboxa.view.fake.FakeLocationAdapter.FakeLocationVH (top.niunaijun.blackboxa.view.fake.FakeLocationAdapter$FakeLocationVH)
.class public final Ltop/niunaijun/blackboxa/view/fake/FakeLocationAdapter$FakeLocationVH;
.super Lcbfg/rvadapter/RVHolder;
.source "FakeLocationAdapter.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackboxa/view/fake/FakeLocationAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "FakeLocationVH"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcbfg/rvadapter/RVHolder<",
        "Ltop/niunaijun/blackboxa/bean/FakeLocationBean;",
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
        "Ltop/niunaijun/blackboxa/view/fake/FakeLocationAdapter$FakeLocationVH;",
        "Lcbfg/rvadapter/RVHolder;",
        "Ltop/niunaijun/blackboxa/bean/FakeLocationBean;",
        "itemView",
        "Landroid/view/View;",
        "(Landroid/view/View;)V",
        "binding",
        "Ltop/niunaijun/blackboxa/databinding/ItemFakeBinding;",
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
.field private final binding:Ltop/niunaijun/blackboxa/databinding/ItemFakeBinding;


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .registers 3

    const-string v0, "itemView"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 26
    invoke-direct {p0, p1}, Lcbfg/rvadapter/RVHolder;-><init>(Landroid/view/View;)V

    .line 28
    invoke-static {p1}, Ltop/niunaijun/blackboxa/databinding/ItemFakeBinding;->bind(Landroid/view/View;)Ltop/niunaijun/blackboxa/databinding/ItemFakeBinding;

    move-result-object p1

    const-string v0, "ItemFakeBinding.bind(itemView)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Ltop/niunaijun/blackboxa/view/fake/FakeLocationAdapter$FakeLocationVH;->binding:Ltop/niunaijun/blackboxa/databinding/ItemFakeBinding;

    return-void
.end method


# virtual methods
.method public bridge synthetic setContent(Ljava/lang/Object;ZLjava/lang/Object;)V
    .registers 4

    .line 26
    check-cast p1, Ltop/niunaijun/blackboxa/bean/FakeLocationBean;

    invoke-virtual {p0, p1, p2, p3}, Ltop/niunaijun/blackboxa/view/fake/FakeLocationAdapter$FakeLocationVH;->setContent(Ltop/niunaijun/blackboxa/bean/FakeLocationBean;ZLjava/lang/Object;)V

    return-void
.end method

.method public setContent(Ltop/niunaijun/blackboxa/bean/FakeLocationBean;ZLjava/lang/Object;)V
    .registers 9

    const-string p2, "item"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 31
    iget-object p2, p0, Ltop/niunaijun/blackboxa/view/fake/FakeLocationAdapter$FakeLocationVH;->binding:Ltop/niunaijun/blackboxa/databinding/ItemFakeBinding;

    iget-object p2, p2, Ltop/niunaijun/blackboxa/databinding/ItemFakeBinding;->icon:Landroid/widget/ImageView;

    invoke-virtual {p1}, Ltop/niunaijun/blackboxa/bean/FakeLocationBean;->getIcon()Landroid/graphics/drawable/Drawable;

    move-result-object p3

    invoke-virtual {p2, p3}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 32
    iget-object p2, p0, Ltop/niunaijun/blackboxa/view/fake/FakeLocationAdapter$FakeLocationVH;->binding:Ltop/niunaijun/blackboxa/databinding/ItemFakeBinding;

    iget-object p2, p2, Ltop/niunaijun/blackboxa/databinding/ItemFakeBinding;->name:Landroid/widget/TextView;

    const-string p3, "binding.name"

    invoke-static {p2, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Ltop/niunaijun/blackboxa/bean/FakeLocationBean;->getName()Ljava/lang/String;

    move-result-object p3

    check-cast p3, Ljava/lang/CharSequence;

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 33
    invoke-virtual {p1}, Ltop/niunaijun/blackboxa/bean/FakeLocationBean;->getFakeLocation()Ltop/niunaijun/blackbox/entity/location/BLocation;

    move-result-object p2

    const-string p3, "binding.fakeLocation"

    const/4 v0, 0x0

    if-eqz p2, :cond_76

    invoke-virtual {p1}, Ltop/niunaijun/blackboxa/bean/FakeLocationBean;->getFakeLocationPattern()I

    move-result p2

    if-nez p2, :cond_32

    goto :goto_76

    .line 37
    :cond_32
    iget-object p2, p0, Ltop/niunaijun/blackboxa/view/fake/FakeLocationAdapter$FakeLocationVH;->binding:Ltop/niunaijun/blackboxa/databinding/ItemFakeBinding;

    iget-object p2, p2, Ltop/niunaijun/blackboxa/databinding/ItemFakeBinding;->fakeLocation:Landroid/widget/TextView;

    invoke-static {p2, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object p3, Lkotlin/jvm/internal/StringCompanionObject;->INSTANCE:Lkotlin/jvm/internal/StringCompanionObject;

    const/4 p3, 0x2

    new-array v1, p3, [Ljava/lang/Object;

    invoke-virtual {p1}, Ltop/niunaijun/blackboxa/bean/FakeLocationBean;->getFakeLocation()Ltop/niunaijun/blackbox/entity/location/BLocation;

    move-result-object v2

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v2}, Ltop/niunaijun/blackbox/entity/location/BLocation;->getLatitude()D

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    aput-object v2, v1, v0

    const/4 v2, 0x1

    invoke-virtual {p1}, Ltop/niunaijun/blackboxa/bean/FakeLocationBean;->getFakeLocation()Ltop/niunaijun/blackbox/entity/location/BLocation;

    move-result-object p1

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {p1}, Ltop/niunaijun/blackbox/entity/location/BLocation;->getLongitude()D

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p1

    aput-object p1, v1, v2

    invoke-static {v1, p3}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p1

    const-string p3, "%f, %f"

    invoke-static {p3, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const-string p3, "java.lang.String.format(format, *args)"

    invoke-static {p1, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Ljava/lang/CharSequence;

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_8b

    .line 34
    :cond_76
    :goto_76
    iget-object p1, p0, Ltop/niunaijun/blackboxa/view/fake/FakeLocationAdapter$FakeLocationVH;->binding:Ltop/niunaijun/blackboxa/databinding/ItemFakeBinding;

    iget-object p1, p1, Ltop/niunaijun/blackboxa/databinding/ItemFakeBinding;->fakeLocation:Landroid/widget/TextView;

    invoke-static {p1, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const p2, 0x7f0f00b3

    new-array p3, v0, [Ljava/lang/String;

    invoke-static {p2, p3}, Ltop/niunaijun/blackboxa/util/ResUtilKt;->getString(I[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    check-cast p2, Ljava/lang/CharSequence;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 39
    :goto_8b
    iget-object p1, p0, Ltop/niunaijun/blackboxa/view/fake/FakeLocationAdapter$FakeLocationVH;->binding:Ltop/niunaijun/blackboxa/databinding/ItemFakeBinding;

    iget-object p1, p1, Ltop/niunaijun/blackboxa/databinding/ItemFakeBinding;->cornerLabel:Lcom/othershe/cornerlabelview/CornerLabelView;

    const-string p2, "binding.cornerLabel"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Lcom/othershe/cornerlabelview/CornerLabelView;->setVisibility(I)V

    return-void
.end method
