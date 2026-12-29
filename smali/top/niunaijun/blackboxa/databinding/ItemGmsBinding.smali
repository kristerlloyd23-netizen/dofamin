###### Class top.niunaijun.blackboxa.databinding.ItemGmsBinding (top.niunaijun.blackboxa.databinding.ItemGmsBinding)
.class public final Ltop/niunaijun/blackboxa/databinding/ItemGmsBinding;
.super Ljava/lang/Object;
.source "ItemGmsBinding.java"

# interfaces
.implements Landroidx/viewbinding/ViewBinding;


# instance fields
.field public final checkbox:Landroid/widget/Switch;

.field private final rootView:Landroid/widget/LinearLayout;

.field public final tvTitle:Landroid/widget/TextView;


# direct methods
.method private constructor <init>(Landroid/widget/LinearLayout;Landroid/widget/Switch;Landroid/widget/TextView;)V
    .registers 4

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    iput-object p1, p0, Ltop/niunaijun/blackboxa/databinding/ItemGmsBinding;->rootView:Landroid/widget/LinearLayout;

    .line 31
    iput-object p2, p0, Ltop/niunaijun/blackboxa/databinding/ItemGmsBinding;->checkbox:Landroid/widget/Switch;

    .line 32
    iput-object p3, p0, Ltop/niunaijun/blackboxa/databinding/ItemGmsBinding;->tvTitle:Landroid/widget/TextView;

    return-void
.end method

.method public static bind(Landroid/view/View;)Ltop/niunaijun/blackboxa/databinding/ItemGmsBinding;
    .registers 4

    const v0, 0x7f08006e

    .line 63
    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Switch;

    if-eqz v1, :cond_1e

    const v0, 0x7f0801e7

    .line 69
    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    if-eqz v2, :cond_1e

    .line 74
    new-instance v0, Ltop/niunaijun/blackboxa/databinding/ItemGmsBinding;

    check-cast p0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0, v1, v2}, Ltop/niunaijun/blackboxa/databinding/ItemGmsBinding;-><init>(Landroid/widget/LinearLayout;Landroid/widget/Switch;Landroid/widget/TextView;)V

    return-object v0

    .line 76
    :cond_1e
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;

    move-result-object p0

    .line 77
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "Missing required view with ID: "

    invoke-virtual {v1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static inflate(Landroid/view/LayoutInflater;)Ltop/niunaijun/blackboxa/databinding/ItemGmsBinding;
    .registers 3

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 43
    invoke-static {p0, v0, v1}, Ltop/niunaijun/blackboxa/databinding/ItemGmsBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Ltop/niunaijun/blackboxa/databinding/ItemGmsBinding;

    move-result-object p0

    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Ltop/niunaijun/blackboxa/databinding/ItemGmsBinding;
    .registers 5

    const v0, 0x7f0b003f

    const/4 v1, 0x0

    .line 49
    invoke-virtual {p0, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p0

    if-eqz p2, :cond_d

    .line 51
    invoke-virtual {p1, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 53
    :cond_d
    invoke-static {p0}, Ltop/niunaijun/blackboxa/databinding/ItemGmsBinding;->bind(Landroid/view/View;)Ltop/niunaijun/blackboxa/databinding/ItemGmsBinding;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public bridge synthetic getRoot()Landroid/view/View;
    .registers 2

    .line 18
    invoke-virtual {p0}, Ltop/niunaijun/blackboxa/databinding/ItemGmsBinding;->getRoot()Landroid/widget/LinearLayout;

    move-result-object v0

    return-object v0
.end method

.method public getRoot()Landroid/widget/LinearLayout;
    .registers 2

    .line 38
    iget-object v0, p0, Ltop/niunaijun/blackboxa/databinding/ItemGmsBinding;->rootView:Landroid/widget/LinearLayout;

    return-object v0
.end method
