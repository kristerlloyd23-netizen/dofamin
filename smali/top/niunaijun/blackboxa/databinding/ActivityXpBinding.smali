###### Class top.niunaijun.blackboxa.databinding.ActivityXpBinding (top.niunaijun.blackboxa.databinding.ActivityXpBinding)
.class public final Ltop/niunaijun/blackboxa/databinding/ActivityXpBinding;
.super Ljava/lang/Object;
.source "ActivityXpBinding.java"

# interfaces
.implements Landroidx/viewbinding/ViewBinding;


# instance fields
.field public final fab:Lcom/google/android/material/floatingactionbutton/FloatingActionButton;

.field public final recyclerView:Landroidx/recyclerview/widget/RecyclerView;

.field private final rootView:Landroid/widget/FrameLayout;

.field public final stateView:Lcom/github/nukc/stateview/StateView;

.field public final toolbarLayout:Ltop/niunaijun/blackboxa/databinding/ViewToolbarBinding;


# direct methods
.method private constructor <init>(Landroid/widget/FrameLayout;Lcom/google/android/material/floatingactionbutton/FloatingActionButton;Landroidx/recyclerview/widget/RecyclerView;Lcom/github/nukc/stateview/StateView;Ltop/niunaijun/blackboxa/databinding/ViewToolbarBinding;)V
    .registers 6

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    iput-object p1, p0, Ltop/niunaijun/blackboxa/databinding/ActivityXpBinding;->rootView:Landroid/widget/FrameLayout;

    .line 39
    iput-object p2, p0, Ltop/niunaijun/blackboxa/databinding/ActivityXpBinding;->fab:Lcom/google/android/material/floatingactionbutton/FloatingActionButton;

    .line 40
    iput-object p3, p0, Ltop/niunaijun/blackboxa/databinding/ActivityXpBinding;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    .line 41
    iput-object p4, p0, Ltop/niunaijun/blackboxa/databinding/ActivityXpBinding;->stateView:Lcom/github/nukc/stateview/StateView;

    .line 42
    iput-object p5, p0, Ltop/niunaijun/blackboxa/databinding/ActivityXpBinding;->toolbarLayout:Ltop/niunaijun/blackboxa/databinding/ViewToolbarBinding;

    return-void
.end method

.method public static bind(Landroid/view/View;)Ltop/niunaijun/blackboxa/databinding/ActivityXpBinding;
    .registers 9

    const v0, 0x7f0800b7

    .line 73
    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    move-object v4, v1

    check-cast v4, Lcom/google/android/material/floatingactionbutton/FloatingActionButton;

    if-eqz v4, :cond_3b

    const v0, 0x7f080163

    .line 79
    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v5, :cond_3b

    const v0, 0x7f0801a9

    .line 85
    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    move-object v6, v1

    check-cast v6, Lcom/github/nukc/stateview/StateView;

    if-eqz v6, :cond_3b

    const v0, 0x7f0801db

    .line 91
    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_3b

    .line 95
    invoke-static {v1}, Ltop/niunaijun/blackboxa/databinding/ViewToolbarBinding;->bind(Landroid/view/View;)Ltop/niunaijun/blackboxa/databinding/ViewToolbarBinding;

    move-result-object v7

    .line 97
    new-instance v0, Ltop/niunaijun/blackboxa/databinding/ActivityXpBinding;

    move-object v3, p0

    check-cast v3, Landroid/widget/FrameLayout;

    move-object v2, v0

    invoke-direct/range {v2 .. v7}, Ltop/niunaijun/blackboxa/databinding/ActivityXpBinding;-><init>(Landroid/widget/FrameLayout;Lcom/google/android/material/floatingactionbutton/FloatingActionButton;Landroidx/recyclerview/widget/RecyclerView;Lcom/github/nukc/stateview/StateView;Ltop/niunaijun/blackboxa/databinding/ViewToolbarBinding;)V

    return-object v0

    .line 100
    :cond_3b
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;

    move-result-object p0

    .line 101
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "Missing required view with ID: "

    invoke-virtual {v1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static inflate(Landroid/view/LayoutInflater;)Ltop/niunaijun/blackboxa/databinding/ActivityXpBinding;
    .registers 3

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 53
    invoke-static {p0, v0, v1}, Ltop/niunaijun/blackboxa/databinding/ActivityXpBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Ltop/niunaijun/blackboxa/databinding/ActivityXpBinding;

    move-result-object p0

    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Ltop/niunaijun/blackboxa/databinding/ActivityXpBinding;
    .registers 5

    const v0, 0x7f0b0022

    const/4 v1, 0x0

    .line 59
    invoke-virtual {p0, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p0

    if-eqz p2, :cond_d

    .line 61
    invoke-virtual {p1, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 63
    :cond_d
    invoke-static {p0}, Ltop/niunaijun/blackboxa/databinding/ActivityXpBinding;->bind(Landroid/view/View;)Ltop/niunaijun/blackboxa/databinding/ActivityXpBinding;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public bridge synthetic getRoot()Landroid/view/View;
    .registers 2

    .line 19
    invoke-virtual {p0}, Ltop/niunaijun/blackboxa/databinding/ActivityXpBinding;->getRoot()Landroid/widget/FrameLayout;

    move-result-object v0

    return-object v0
.end method

.method public getRoot()Landroid/widget/FrameLayout;
    .registers 2

    .line 48
    iget-object v0, p0, Ltop/niunaijun/blackboxa/databinding/ActivityXpBinding;->rootView:Landroid/widget/FrameLayout;

    return-object v0
.end method
