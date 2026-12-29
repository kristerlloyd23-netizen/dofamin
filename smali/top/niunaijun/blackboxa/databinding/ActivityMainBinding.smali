###### Class top.niunaijun.blackboxa.databinding.ActivityMainBinding (top.niunaijun.blackboxa.databinding.ActivityMainBinding)
.class public final Ltop/niunaijun/blackboxa/databinding/ActivityMainBinding;
.super Ljava/lang/Object;
.source "ActivityMainBinding.java"

# interfaces
.implements Landroidx/viewbinding/ViewBinding;


# instance fields
.field public final dotsIndicator:Lcom/tbuonomo/viewpagerdotsindicator/WormDotsIndicator;

.field public final fab:Lcom/google/android/material/floatingactionbutton/FloatingActionButton;

.field private final rootView:Landroidx/constraintlayout/widget/ConstraintLayout;

.field public final stateView:Lcom/github/nukc/stateview/StateView;

.field public final toolbarLayout:Ltop/niunaijun/blackboxa/databinding/ViewToolbarBinding;

.field public final viewPager:Landroidx/viewpager2/widget/ViewPager2;


# direct methods
.method private constructor <init>(Landroidx/constraintlayout/widget/ConstraintLayout;Lcom/tbuonomo/viewpagerdotsindicator/WormDotsIndicator;Lcom/google/android/material/floatingactionbutton/FloatingActionButton;Lcom/github/nukc/stateview/StateView;Ltop/niunaijun/blackboxa/databinding/ViewToolbarBinding;Landroidx/viewpager2/widget/ViewPager2;)V
    .registers 7

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 43
    iput-object p1, p0, Ltop/niunaijun/blackboxa/databinding/ActivityMainBinding;->rootView:Landroidx/constraintlayout/widget/ConstraintLayout;

    .line 44
    iput-object p2, p0, Ltop/niunaijun/blackboxa/databinding/ActivityMainBinding;->dotsIndicator:Lcom/tbuonomo/viewpagerdotsindicator/WormDotsIndicator;

    .line 45
    iput-object p3, p0, Ltop/niunaijun/blackboxa/databinding/ActivityMainBinding;->fab:Lcom/google/android/material/floatingactionbutton/FloatingActionButton;

    .line 46
    iput-object p4, p0, Ltop/niunaijun/blackboxa/databinding/ActivityMainBinding;->stateView:Lcom/github/nukc/stateview/StateView;

    .line 47
    iput-object p5, p0, Ltop/niunaijun/blackboxa/databinding/ActivityMainBinding;->toolbarLayout:Ltop/niunaijun/blackboxa/databinding/ViewToolbarBinding;

    .line 48
    iput-object p6, p0, Ltop/niunaijun/blackboxa/databinding/ActivityMainBinding;->viewPager:Landroidx/viewpager2/widget/ViewPager2;

    return-void
.end method

.method public static bind(Landroid/view/View;)Ltop/niunaijun/blackboxa/databinding/ActivityMainBinding;
    .registers 10

    const v0, 0x7f08009e

    .line 79
    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    move-object v4, v1

    check-cast v4, Lcom/tbuonomo/viewpagerdotsindicator/WormDotsIndicator;

    if-eqz v4, :cond_47

    const v0, 0x7f0800b7

    .line 85
    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Lcom/google/android/material/floatingactionbutton/FloatingActionButton;

    if-eqz v5, :cond_47

    const v0, 0x7f0801a9

    .line 91
    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    move-object v6, v1

    check-cast v6, Lcom/github/nukc/stateview/StateView;

    if-eqz v6, :cond_47

    const v0, 0x7f0801db

    .line 97
    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_47

    .line 101
    invoke-static {v1}, Ltop/niunaijun/blackboxa/databinding/ViewToolbarBinding;->bind(Landroid/view/View;)Ltop/niunaijun/blackboxa/databinding/ViewToolbarBinding;

    move-result-object v7

    const v0, 0x7f0801ee

    .line 104
    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    move-object v8, v1

    check-cast v8, Landroidx/viewpager2/widget/ViewPager2;

    if-eqz v8, :cond_47

    .line 109
    new-instance v0, Ltop/niunaijun/blackboxa/databinding/ActivityMainBinding;

    move-object v3, p0

    check-cast v3, Landroidx/constraintlayout/widget/ConstraintLayout;

    move-object v2, v0

    invoke-direct/range {v2 .. v8}, Ltop/niunaijun/blackboxa/databinding/ActivityMainBinding;-><init>(Landroidx/constraintlayout/widget/ConstraintLayout;Lcom/tbuonomo/viewpagerdotsindicator/WormDotsIndicator;Lcom/google/android/material/floatingactionbutton/FloatingActionButton;Lcom/github/nukc/stateview/StateView;Ltop/niunaijun/blackboxa/databinding/ViewToolbarBinding;Landroidx/viewpager2/widget/ViewPager2;)V

    return-object v0

    .line 112
    :cond_47
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;

    move-result-object p0

    .line 113
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "Missing required view with ID: "

    invoke-virtual {v1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static inflate(Landroid/view/LayoutInflater;)Ltop/niunaijun/blackboxa/databinding/ActivityMainBinding;
    .registers 3

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 59
    invoke-static {p0, v0, v1}, Ltop/niunaijun/blackboxa/databinding/ActivityMainBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Ltop/niunaijun/blackboxa/databinding/ActivityMainBinding;

    move-result-object p0

    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Ltop/niunaijun/blackboxa/databinding/ActivityMainBinding;
    .registers 5

    const v0, 0x7f0b001f

    const/4 v1, 0x0

    .line 65
    invoke-virtual {p0, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p0

    if-eqz p2, :cond_d

    .line 67
    invoke-virtual {p1, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 69
    :cond_d
    invoke-static {p0}, Ltop/niunaijun/blackboxa/databinding/ActivityMainBinding;->bind(Landroid/view/View;)Ltop/niunaijun/blackboxa/databinding/ActivityMainBinding;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public bridge synthetic getRoot()Landroid/view/View;
    .registers 2

    .line 20
    invoke-virtual {p0}, Ltop/niunaijun/blackboxa/databinding/ActivityMainBinding;->getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;

    move-result-object v0

    return-object v0
.end method

.method public getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;
    .registers 2

    .line 54
    iget-object v0, p0, Ltop/niunaijun/blackboxa/databinding/ActivityMainBinding;->rootView:Landroidx/constraintlayout/widget/ConstraintLayout;

    return-object v0
.end method
