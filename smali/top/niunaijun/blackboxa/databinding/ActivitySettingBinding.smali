###### Class top.niunaijun.blackboxa.databinding.ActivitySettingBinding (top.niunaijun.blackboxa.databinding.ActivitySettingBinding)
.class public final Ltop/niunaijun/blackboxa/databinding/ActivitySettingBinding;
.super Ljava/lang/Object;
.source "ActivitySettingBinding.java"

# interfaces
.implements Landroidx/viewbinding/ViewBinding;


# instance fields
.field public final fragment:Landroidx/fragment/app/FragmentContainerView;

.field private final rootView:Landroidx/constraintlayout/widget/ConstraintLayout;

.field public final toolbarLayout:Ltop/niunaijun/blackboxa/databinding/ViewToolbarBinding;


# direct methods
.method private constructor <init>(Landroidx/constraintlayout/widget/ConstraintLayout;Landroidx/fragment/app/FragmentContainerView;Ltop/niunaijun/blackboxa/databinding/ViewToolbarBinding;)V
    .registers 4

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    iput-object p1, p0, Ltop/niunaijun/blackboxa/databinding/ActivitySettingBinding;->rootView:Landroidx/constraintlayout/widget/ConstraintLayout;

    .line 30
    iput-object p2, p0, Ltop/niunaijun/blackboxa/databinding/ActivitySettingBinding;->fragment:Landroidx/fragment/app/FragmentContainerView;

    .line 31
    iput-object p3, p0, Ltop/niunaijun/blackboxa/databinding/ActivitySettingBinding;->toolbarLayout:Ltop/niunaijun/blackboxa/databinding/ViewToolbarBinding;

    return-void
.end method

.method public static bind(Landroid/view/View;)Ltop/niunaijun/blackboxa/databinding/ActivitySettingBinding;
    .registers 4

    const v0, 0x7f0800c4

    .line 62
    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroidx/fragment/app/FragmentContainerView;

    if-eqz v1, :cond_20

    const v0, 0x7f0801db

    .line 68
    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    if-eqz v2, :cond_20

    .line 72
    invoke-static {v2}, Ltop/niunaijun/blackboxa/databinding/ViewToolbarBinding;->bind(Landroid/view/View;)Ltop/niunaijun/blackboxa/databinding/ViewToolbarBinding;

    move-result-object v0

    .line 74
    new-instance v2, Ltop/niunaijun/blackboxa/databinding/ActivitySettingBinding;

    check-cast p0, Landroidx/constraintlayout/widget/ConstraintLayout;

    invoke-direct {v2, p0, v1, v0}, Ltop/niunaijun/blackboxa/databinding/ActivitySettingBinding;-><init>(Landroidx/constraintlayout/widget/ConstraintLayout;Landroidx/fragment/app/FragmentContainerView;Ltop/niunaijun/blackboxa/databinding/ViewToolbarBinding;)V

    return-object v2

    .line 77
    :cond_20
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;

    move-result-object p0

    .line 78
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "Missing required view with ID: "

    invoke-virtual {v1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static inflate(Landroid/view/LayoutInflater;)Ltop/niunaijun/blackboxa/databinding/ActivitySettingBinding;
    .registers 3

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 42
    invoke-static {p0, v0, v1}, Ltop/niunaijun/blackboxa/databinding/ActivitySettingBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Ltop/niunaijun/blackboxa/databinding/ActivitySettingBinding;

    move-result-object p0

    return-object p0
.end method

.method public static inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Ltop/niunaijun/blackboxa/databinding/ActivitySettingBinding;
    .registers 5

    const v0, 0x7f0b0021

    const/4 v1, 0x0

    .line 48
    invoke-virtual {p0, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p0

    if-eqz p2, :cond_d

    .line 50
    invoke-virtual {p1, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 52
    :cond_d
    invoke-static {p0}, Ltop/niunaijun/blackboxa/databinding/ActivitySettingBinding;->bind(Landroid/view/View;)Ltop/niunaijun/blackboxa/databinding/ActivitySettingBinding;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public bridge synthetic getRoot()Landroid/view/View;
    .registers 2

    .line 17
    invoke-virtual {p0}, Ltop/niunaijun/blackboxa/databinding/ActivitySettingBinding;->getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;

    move-result-object v0

    return-object v0
.end method

.method public getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;
    .registers 2

    .line 37
    iget-object v0, p0, Ltop/niunaijun/blackboxa/databinding/ActivitySettingBinding;->rootView:Landroidx/constraintlayout/widget/ConstraintLayout;

    return-object v0
.end method
