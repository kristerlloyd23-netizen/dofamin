###### Class top.niunaijun.blackboxa.view.setting.SettingFragment (top.niunaijun.blackboxa.view.setting.SettingFragment)
.class public final Ltop/niunaijun/blackboxa/view/setting/SettingFragment;
.super Landroidx/preference/PreferenceFragmentCompat;
.source "SettingFragment.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u00004\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\u0018\u00002\u00020\u0001B\u0005\u00a2\u0006\u0002\u0010\u0002J\u0008\u0010\u0007\u001a\u00020\u0008H\u0002J\u0016\u0010\t\u001a\u00020\u00082\u000c\u0010\n\u001a\u0008\u0012\u0004\u0012\u00020\u00060\u000bH\u0002J\u001c\u0010\u000c\u001a\u00020\u00082\u0008\u0010\r\u001a\u0004\u0018\u00010\u000e2\u0008\u0010\u000f\u001a\u0004\u0018\u00010\u0010H\u0016R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082.\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0011"
    }
    d2 = {
        "Ltop/niunaijun/blackboxa/view/setting/SettingFragment;",
        "Landroidx/preference/PreferenceFragmentCompat;",
        "()V",
        "xpEnable",
        "Landroidx/preference/SwitchPreferenceCompat;",
        "xpModule",
        "Landroidx/preference/Preference;",
        "initGms",
        "",
        "invalidHideState",
        "block",
        "Lkotlin/Function0;",
        "onCreatePreferences",
        "savedInstanceState",
        "Landroid/os/Bundle;",
        "rootKey",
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
.field private xpEnable:Landroidx/preference/SwitchPreferenceCompat;

.field private xpModule:Landroidx/preference/Preference;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 21
    invoke-direct {p0}, Landroidx/preference/PreferenceFragmentCompat;-><init>()V

    return-void
.end method

.method private final initGms()V
    .registers 4

    const-string v0, "gms_manager"

    .line 69
    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {p0, v0}, Ltop/niunaijun/blackboxa/view/setting/SettingFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 71
    invoke-static {}, Ltop/niunaijun/blackbox/BlackBoxCore;->get()Ltop/niunaijun/blackbox/BlackBoxCore;

    move-result-object v1

    const-string v2, "BlackBoxCore.get()"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1}, Ltop/niunaijun/blackbox/BlackBoxCore;->isSupportGms()Z

    move-result v1

    if-eqz v1, :cond_25

    .line 73
    new-instance v1, Ltop/niunaijun/blackboxa/view/setting/SettingFragment$initGms$1;

    invoke-direct {v1, p0}, Ltop/niunaijun/blackboxa/view/setting/SettingFragment$initGms$1;-><init>(Ltop/niunaijun/blackboxa/view/setting/SettingFragment;)V

    check-cast v1, Landroidx/preference/Preference$OnPreferenceClickListener;

    invoke-virtual {v0, v1}, Landroidx/preference/Preference;->setOnPreferenceClickListener(Landroidx/preference/Preference$OnPreferenceClickListener;)V

    goto :goto_35

    :cond_25
    const v1, 0x7f0f00a5

    .line 78
    invoke-virtual {p0, v1}, Ltop/niunaijun/blackboxa/view/setting/SettingFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroidx/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V

    const/4 v1, 0x0

    .line 79
    invoke-virtual {v0, v1}, Landroidx/preference/Preference;->setEnabled(Z)V

    :goto_35
    return-void
.end method

.method private final invalidHideState(Lkotlin/jvm/functions/Function0;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function0<",
            "+",
            "Landroidx/preference/Preference;",
            ">;)V"
        }
    .end annotation

    .line 84
    invoke-interface {p1}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/preference/Preference;

    .line 85
    sget-object v0, Ltop/niunaijun/blackboxa/view/setting/SettingFragment$invalidHideState$1;->INSTANCE:Ltop/niunaijun/blackboxa/view/setting/SettingFragment$invalidHideState$1;

    check-cast v0, Landroidx/preference/Preference$OnPreferenceChangeListener;

    invoke-virtual {p1, v0}, Landroidx/preference/Preference;->setOnPreferenceChangeListener(Landroidx/preference/Preference$OnPreferenceChangeListener;)V

    return-void
.end method


# virtual methods
.method public onCreatePreferences(Landroid/os/Bundle;Ljava/lang/String;)V
    .registers 5

    const p1, 0x7f120002

    .line 28
    invoke-virtual {p0, p1, p2}, Ltop/niunaijun/blackboxa/view/setting/SettingFragment;->setPreferencesFromResource(ILjava/lang/String;)V

    const-string p1, "xp_enable"

    .line 30
    check-cast p1, Ljava/lang/CharSequence;

    invoke-virtual {p0, p1}, Ltop/niunaijun/blackboxa/view/setting/SettingFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object p1

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast p1, Landroidx/preference/SwitchPreferenceCompat;

    iput-object p1, p0, Ltop/niunaijun/blackboxa/view/setting/SettingFragment;->xpEnable:Landroidx/preference/SwitchPreferenceCompat;

    const-string p2, "xpEnable"

    if-nez p1, :cond_1c

    .line 31
    invoke-static {p2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    :cond_1c
    invoke-static {}, Ltop/niunaijun/blackbox/BlackBoxCore;->get()Ltop/niunaijun/blackbox/BlackBoxCore;

    move-result-object v0

    const-string v1, "BlackBoxCore.get()"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Ltop/niunaijun/blackbox/BlackBoxCore;->isXPEnable()Z

    move-result v0

    invoke-virtual {p1, v0}, Landroidx/preference/SwitchPreferenceCompat;->setChecked(Z)V

    .line 33
    iget-object p1, p0, Ltop/niunaijun/blackboxa/view/setting/SettingFragment;->xpEnable:Landroidx/preference/SwitchPreferenceCompat;

    if-nez p1, :cond_33

    invoke-static {p2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    :cond_33
    sget-object p2, Ltop/niunaijun/blackboxa/view/setting/SettingFragment$onCreatePreferences$1;->INSTANCE:Ltop/niunaijun/blackboxa/view/setting/SettingFragment$onCreatePreferences$1;

    check-cast p2, Landroidx/preference/Preference$OnPreferenceChangeListener;

    invoke-virtual {p1, p2}, Landroidx/preference/SwitchPreferenceCompat;->setOnPreferenceChangeListener(Landroidx/preference/Preference$OnPreferenceChangeListener;)V

    const-string p1, "xp_module"

    .line 38
    check-cast p1, Ljava/lang/CharSequence;

    invoke-virtual {p0, p1}, Ltop/niunaijun/blackboxa/view/setting/SettingFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object p1

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iput-object p1, p0, Ltop/niunaijun/blackboxa/view/setting/SettingFragment;->xpModule:Landroidx/preference/Preference;

    if-nez p1, :cond_4e

    const-string p2, "xpModule"

    .line 39
    invoke-static {p2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    :cond_4e
    new-instance p2, Ltop/niunaijun/blackboxa/view/setting/SettingFragment$onCreatePreferences$2;

    invoke-direct {p2, p0}, Ltop/niunaijun/blackboxa/view/setting/SettingFragment$onCreatePreferences$2;-><init>(Ltop/niunaijun/blackboxa/view/setting/SettingFragment;)V

    check-cast p2, Landroidx/preference/Preference$OnPreferenceClickListener;

    invoke-virtual {p1, p2}, Landroidx/preference/Preference;->setOnPreferenceClickListener(Landroidx/preference/Preference$OnPreferenceClickListener;)V

    .line 44
    invoke-direct {p0}, Ltop/niunaijun/blackboxa/view/setting/SettingFragment;->initGms()V

    .line 46
    new-instance p1, Ltop/niunaijun/blackboxa/view/setting/SettingFragment$onCreatePreferences$3;

    invoke-direct {p1, p0}, Ltop/niunaijun/blackboxa/view/setting/SettingFragment$onCreatePreferences$3;-><init>(Ltop/niunaijun/blackboxa/view/setting/SettingFragment;)V

    check-cast p1, Lkotlin/jvm/functions/Function0;

    invoke-direct {p0, p1}, Ltop/niunaijun/blackboxa/view/setting/SettingFragment;->invalidHideState(Lkotlin/jvm/functions/Function0;)V

    .line 53
    new-instance p1, Ltop/niunaijun/blackboxa/view/setting/SettingFragment$onCreatePreferences$4;

    invoke-direct {p1, p0}, Ltop/niunaijun/blackboxa/view/setting/SettingFragment$onCreatePreferences$4;-><init>(Ltop/niunaijun/blackboxa/view/setting/SettingFragment;)V

    check-cast p1, Lkotlin/jvm/functions/Function0;

    invoke-direct {p0, p1}, Ltop/niunaijun/blackboxa/view/setting/SettingFragment;->invalidHideState(Lkotlin/jvm/functions/Function0;)V

    .line 60
    new-instance p1, Ltop/niunaijun/blackboxa/view/setting/SettingFragment$onCreatePreferences$5;

    invoke-direct {p1, p0}, Ltop/niunaijun/blackboxa/view/setting/SettingFragment$onCreatePreferences$5;-><init>(Ltop/niunaijun/blackboxa/view/setting/SettingFragment;)V

    check-cast p1, Lkotlin/jvm/functions/Function0;

    invoke-direct {p0, p1}, Ltop/niunaijun/blackboxa/view/setting/SettingFragment;->invalidHideState(Lkotlin/jvm/functions/Function0;)V

    return-void
.end method

###### Class top.niunaijun.blackboxa.view.setting.SettingFragment.AnonymousClass1 (top.niunaijun.blackboxa.view.setting.SettingFragment$initGms$1)
.class final Ltop/niunaijun/blackboxa/view/setting/SettingFragment$initGms$1;
.super Ljava/lang/Object;
.source "SettingFragment.kt"

# interfaces
.implements Landroidx/preference/Preference$OnPreferenceClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ltop/niunaijun/blackboxa/view/setting/SettingFragment;->initGms()V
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
        "\u0000\u0010\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0010\u0000\u001a\u00020\u00012\u000e\u0010\u0002\u001a\n \u0004*\u0004\u0018\u00010\u00030\u0003H\n\u00a2\u0006\u0002\u0008\u0005"
    }
    d2 = {
        "<anonymous>",
        "",
        "it",
        "Landroidx/preference/Preference;",
        "kotlin.jvm.PlatformType",
        "onPreferenceClick"
    }
    k = 0x3
    mv = {
        0x1,
        0x4,
        0x2
    }
.end annotation


# instance fields
.field final synthetic this$0:Ltop/niunaijun/blackboxa/view/setting/SettingFragment;


# direct methods
.method constructor <init>(Ltop/niunaijun/blackboxa/view/setting/SettingFragment;)V
    .registers 2

    iput-object p1, p0, Ltop/niunaijun/blackboxa/view/setting/SettingFragment$initGms$1;->this$0:Ltop/niunaijun/blackboxa/view/setting/SettingFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onPreferenceClick(Landroidx/preference/Preference;)Z
    .registers 4

    .line 74
    sget-object p1, Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity;->Companion:Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity$Companion;

    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/setting/SettingFragment$initGms$1;->this$0:Ltop/niunaijun/blackboxa/view/setting/SettingFragment;

    invoke-virtual {v0}, Ltop/niunaijun/blackboxa/view/setting/SettingFragment;->requireContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "requireContext()"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ltop/niunaijun/blackboxa/view/gms/GmsManagerActivity$Companion;->start(Landroid/content/Context;)V

    const/4 p1, 0x1

    return p1
.end method

###### Class top.niunaijun.blackboxa.view.setting.SettingFragment.C02281 (top.niunaijun.blackboxa.view.setting.SettingFragment$invalidHideState$1)
.class final Ltop/niunaijun/blackboxa/view/setting/SettingFragment$invalidHideState$1;
.super Ljava/lang/Object;
.source "SettingFragment.kt"

# interfaces
.implements Landroidx/preference/Preference$OnPreferenceChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ltop/niunaijun/blackboxa/view/setting/SettingFragment;->invalidHideState(Lkotlin/jvm/functions/Function0;)V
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
        "\u0000\u0016\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0000\n\u0000\u0010\u0000\u001a\u00020\u00012\u000e\u0010\u0002\u001a\n \u0004*\u0004\u0018\u00010\u00030\u00032\u000e\u0010\u0005\u001a\n \u0004*\u0004\u0018\u00010\u00060\u0006H\n\u00a2\u0006\u0002\u0008\u0007"
    }
    d2 = {
        "<anonymous>",
        "",
        "preference",
        "Landroidx/preference/Preference;",
        "kotlin.jvm.PlatformType",
        "newValue",
        "",
        "onPreferenceChange"
    }
    k = 0x3
    mv = {
        0x1,
        0x4,
        0x2
    }
.end annotation


# static fields
.field public static final INSTANCE:Ltop/niunaijun/blackboxa/view/setting/SettingFragment$invalidHideState$1;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Ltop/niunaijun/blackboxa/view/setting/SettingFragment$invalidHideState$1;

    invoke-direct {v0}, Ltop/niunaijun/blackboxa/view/setting/SettingFragment$invalidHideState$1;-><init>()V

    sput-object v0, Ltop/niunaijun/blackboxa/view/setting/SettingFragment$invalidHideState$1;->INSTANCE:Ltop/niunaijun/blackboxa/view/setting/SettingFragment$invalidHideState$1;

    return-void
.end method

.method constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onPreferenceChange(Landroidx/preference/Preference;Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    .line 86
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-static {p2, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    const-string v1, "preference"

    .line 87
    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroidx/preference/Preference;->getKey()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_15

    goto :goto_58

    :cond_15
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v1

    const v2, -0x6f89ddd7

    if-eq v1, v2, :cond_49

    const v2, -0x33b2ad81    # -5.3823996E7f

    if-eq v1, v2, :cond_39

    const v2, 0x17706f9e

    if-eq v1, v2, :cond_29

    goto :goto_58

    :cond_29
    const-string v1, "daemon_enable"

    .line 97
    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_58

    .line 98
    invoke-static {}, Ltop/niunaijun/blackboxa/app/AppManager;->getMBlackBoxLoader()Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader;

    move-result-object p1

    invoke-virtual {p1, p2}, Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader;->invalidDaemonEnable(Z)V

    goto :goto_58

    :cond_39
    const-string v1, "root_hide"

    .line 92
    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_58

    .line 94
    invoke-static {}, Ltop/niunaijun/blackboxa/app/AppManager;->getMBlackBoxLoader()Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader;

    move-result-object p1

    invoke-virtual {p1, p2}, Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader;->invalidHideRoot(Z)V

    goto :goto_58

    :cond_49
    const-string v1, "xp_hide"

    .line 88
    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_58

    .line 89
    invoke-static {}, Ltop/niunaijun/blackboxa/app/AppManager;->getMBlackBoxLoader()Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader;

    move-result-object p1

    invoke-virtual {p1, p2}, Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader;->invalidHideXposed(Z)V

    :cond_58
    :goto_58
    const p1, 0x7f0f00b5

    .line 102
    invoke-static {p1}, Ltop/niunaijun/blackboxa/util/ToastExKt;->toast(I)V

    return v0
.end method

###### Class top.niunaijun.blackboxa.view.setting.SettingFragment.C02291 (top.niunaijun.blackboxa.view.setting.SettingFragment$onCreatePreferences$1)
.class final Ltop/niunaijun/blackboxa/view/setting/SettingFragment$onCreatePreferences$1;
.super Ljava/lang/Object;
.source "SettingFragment.kt"

# interfaces
.implements Landroidx/preference/Preference$OnPreferenceChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ltop/niunaijun/blackboxa/view/setting/SettingFragment;->onCreatePreferences(Landroid/os/Bundle;Ljava/lang/String;)V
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
        "\u0000\u0016\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0000\n\u0000\u0010\u0000\u001a\u00020\u00012\u000e\u0010\u0002\u001a\n \u0004*\u0004\u0018\u00010\u00030\u00032\u000e\u0010\u0005\u001a\n \u0004*\u0004\u0018\u00010\u00060\u0006H\n\u00a2\u0006\u0002\u0008\u0007"
    }
    d2 = {
        "<anonymous>",
        "",
        "<anonymous parameter 0>",
        "Landroidx/preference/Preference;",
        "kotlin.jvm.PlatformType",
        "newValue",
        "",
        "onPreferenceChange"
    }
    k = 0x3
    mv = {
        0x1,
        0x4,
        0x2
    }
.end annotation


# static fields
.field public static final INSTANCE:Ltop/niunaijun/blackboxa/view/setting/SettingFragment$onCreatePreferences$1;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Ltop/niunaijun/blackboxa/view/setting/SettingFragment$onCreatePreferences$1;

    invoke-direct {v0}, Ltop/niunaijun/blackboxa/view/setting/SettingFragment$onCreatePreferences$1;-><init>()V

    sput-object v0, Ltop/niunaijun/blackboxa/view/setting/SettingFragment$onCreatePreferences$1;->INSTANCE:Ltop/niunaijun/blackboxa/view/setting/SettingFragment$onCreatePreferences$1;

    return-void
.end method

.method constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onPreferenceChange(Landroidx/preference/Preference;Ljava/lang/Object;)Z
    .registers 5

    .line 34
    invoke-static {}, Ltop/niunaijun/blackbox/BlackBoxCore;->get()Ltop/niunaijun/blackbox/BlackBoxCore;

    move-result-object p1

    const-string v0, "BlackBoxCore.get()"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-static {p2, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    invoke-virtual {p1, p2}, Ltop/niunaijun/blackbox/BlackBoxCore;->setXPEnable(Z)V

    return v0
.end method

###### Class top.niunaijun.blackboxa.view.setting.SettingFragment.AnonymousClass2 (top.niunaijun.blackboxa.view.setting.SettingFragment$onCreatePreferences$2)
.class final Ltop/niunaijun/blackboxa/view/setting/SettingFragment$onCreatePreferences$2;
.super Ljava/lang/Object;
.source "SettingFragment.kt"

# interfaces
.implements Landroidx/preference/Preference$OnPreferenceClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ltop/niunaijun/blackboxa/view/setting/SettingFragment;->onCreatePreferences(Landroid/os/Bundle;Ljava/lang/String;)V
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
        "\u0000\u0010\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0010\u0000\u001a\u00020\u00012\u000e\u0010\u0002\u001a\n \u0004*\u0004\u0018\u00010\u00030\u0003H\n\u00a2\u0006\u0002\u0008\u0005"
    }
    d2 = {
        "<anonymous>",
        "",
        "it",
        "Landroidx/preference/Preference;",
        "kotlin.jvm.PlatformType",
        "onPreferenceClick"
    }
    k = 0x3
    mv = {
        0x1,
        0x4,
        0x2
    }
.end annotation


# instance fields
.field final synthetic this$0:Ltop/niunaijun/blackboxa/view/setting/SettingFragment;


# direct methods
.method constructor <init>(Ltop/niunaijun/blackboxa/view/setting/SettingFragment;)V
    .registers 2

    iput-object p1, p0, Ltop/niunaijun/blackboxa/view/setting/SettingFragment$onCreatePreferences$2;->this$0:Ltop/niunaijun/blackboxa/view/setting/SettingFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onPreferenceClick(Landroidx/preference/Preference;)Z
    .registers 4

    .line 40
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/setting/SettingFragment$onCreatePreferences$2;->this$0:Ltop/niunaijun/blackboxa/view/setting/SettingFragment;

    invoke-virtual {v0}, Ltop/niunaijun/blackboxa/view/setting/SettingFragment;->requireActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    check-cast v0, Landroid/content/Context;

    const-class v1, Ltop/niunaijun/blackboxa/view/xp/XpActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 41
    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/setting/SettingFragment$onCreatePreferences$2;->this$0:Ltop/niunaijun/blackboxa/view/setting/SettingFragment;

    invoke-virtual {v0}, Ltop/niunaijun/blackboxa/view/setting/SettingFragment;->requireContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    const/4 p1, 0x1

    return p1
.end method

###### Class top.niunaijun.blackboxa.view.setting.SettingFragment.AnonymousClass3 (top.niunaijun.blackboxa.view.setting.SettingFragment$onCreatePreferences$3)
.class final Ltop/niunaijun/blackboxa/view/setting/SettingFragment$onCreatePreferences$3;
.super Lkotlin/jvm/internal/Lambda;
.source "SettingFragment.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ltop/niunaijun/blackboxa/view/setting/SettingFragment;->onCreatePreferences(Landroid/os/Bundle;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function0<",
        "Landroidx/preference/Preference;",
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
        "\u0000\u0008\n\u0000\n\u0002\u0018\u0002\n\u0000\u0010\u0000\u001a\u00020\u0001H\n\u00a2\u0006\u0002\u0008\u0002"
    }
    d2 = {
        "<anonymous>",
        "Landroidx/preference/Preference;",
        "invoke"
    }
    k = 0x3
    mv = {
        0x1,
        0x4,
        0x2
    }
.end annotation


# instance fields
.field final synthetic this$0:Ltop/niunaijun/blackboxa/view/setting/SettingFragment;


# direct methods
.method constructor <init>(Ltop/niunaijun/blackboxa/view/setting/SettingFragment;)V
    .registers 2

    iput-object p1, p0, Ltop/niunaijun/blackboxa/view/setting/SettingFragment$onCreatePreferences$3;->this$0:Ltop/niunaijun/blackboxa/view/setting/SettingFragment;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Landroidx/preference/Preference;
    .registers 3

    .line 47
    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/setting/SettingFragment$onCreatePreferences$3;->this$0:Ltop/niunaijun/blackboxa/view/setting/SettingFragment;

    const-string v1, "xp_hide"

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Ltop/niunaijun/blackboxa/view/setting/SettingFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 48
    invoke-static {}, Ltop/niunaijun/blackboxa/app/AppManager;->getMBlackBoxLoader()Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader;

    move-result-object v1

    invoke-virtual {v1}, Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader;->hideXposed()Z

    move-result v1

    .line 49
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/preference/Preference;->setDefaultValue(Ljava/lang/Object;)V

    return-object v0
.end method

.method public bridge synthetic invoke()Ljava/lang/Object;
    .registers 2

    .line 21
    invoke-virtual {p0}, Ltop/niunaijun/blackboxa/view/setting/SettingFragment$onCreatePreferences$3;->invoke()Landroidx/preference/Preference;

    move-result-object v0

    return-object v0
.end method

###### Class top.niunaijun.blackboxa.view.setting.SettingFragment.AnonymousClass4 (top.niunaijun.blackboxa.view.setting.SettingFragment$onCreatePreferences$4)
.class final Ltop/niunaijun/blackboxa/view/setting/SettingFragment$onCreatePreferences$4;
.super Lkotlin/jvm/internal/Lambda;
.source "SettingFragment.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ltop/niunaijun/blackboxa/view/setting/SettingFragment;->onCreatePreferences(Landroid/os/Bundle;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function0<",
        "Landroidx/preference/Preference;",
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
        "\u0000\u0008\n\u0000\n\u0002\u0018\u0002\n\u0000\u0010\u0000\u001a\u00020\u0001H\n\u00a2\u0006\u0002\u0008\u0002"
    }
    d2 = {
        "<anonymous>",
        "Landroidx/preference/Preference;",
        "invoke"
    }
    k = 0x3
    mv = {
        0x1,
        0x4,
        0x2
    }
.end annotation


# instance fields
.field final synthetic this$0:Ltop/niunaijun/blackboxa/view/setting/SettingFragment;


# direct methods
.method constructor <init>(Ltop/niunaijun/blackboxa/view/setting/SettingFragment;)V
    .registers 2

    iput-object p1, p0, Ltop/niunaijun/blackboxa/view/setting/SettingFragment$onCreatePreferences$4;->this$0:Ltop/niunaijun/blackboxa/view/setting/SettingFragment;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Landroidx/preference/Preference;
    .registers 3

    .line 54
    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/setting/SettingFragment$onCreatePreferences$4;->this$0:Ltop/niunaijun/blackboxa/view/setting/SettingFragment;

    const-string v1, "root_hide"

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Ltop/niunaijun/blackboxa/view/setting/SettingFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 55
    invoke-static {}, Ltop/niunaijun/blackboxa/app/AppManager;->getMBlackBoxLoader()Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader;

    move-result-object v1

    invoke-virtual {v1}, Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader;->hideRoot()Z

    move-result v1

    .line 56
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/preference/Preference;->setDefaultValue(Ljava/lang/Object;)V

    return-object v0
.end method

.method public bridge synthetic invoke()Ljava/lang/Object;
    .registers 2

    .line 21
    invoke-virtual {p0}, Ltop/niunaijun/blackboxa/view/setting/SettingFragment$onCreatePreferences$4;->invoke()Landroidx/preference/Preference;

    move-result-object v0

    return-object v0
.end method

###### Class top.niunaijun.blackboxa.view.setting.SettingFragment.AnonymousClass5 (top.niunaijun.blackboxa.view.setting.SettingFragment$onCreatePreferences$5)
.class final Ltop/niunaijun/blackboxa/view/setting/SettingFragment$onCreatePreferences$5;
.super Lkotlin/jvm/internal/Lambda;
.source "SettingFragment.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ltop/niunaijun/blackboxa/view/setting/SettingFragment;->onCreatePreferences(Landroid/os/Bundle;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function0<",
        "Landroidx/preference/Preference;",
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
        "\u0000\u0008\n\u0000\n\u0002\u0018\u0002\n\u0000\u0010\u0000\u001a\u00020\u0001H\n\u00a2\u0006\u0002\u0008\u0002"
    }
    d2 = {
        "<anonymous>",
        "Landroidx/preference/Preference;",
        "invoke"
    }
    k = 0x3
    mv = {
        0x1,
        0x4,
        0x2
    }
.end annotation


# instance fields
.field final synthetic this$0:Ltop/niunaijun/blackboxa/view/setting/SettingFragment;


# direct methods
.method constructor <init>(Ltop/niunaijun/blackboxa/view/setting/SettingFragment;)V
    .registers 2

    iput-object p1, p0, Ltop/niunaijun/blackboxa/view/setting/SettingFragment$onCreatePreferences$5;->this$0:Ltop/niunaijun/blackboxa/view/setting/SettingFragment;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Landroidx/preference/Preference;
    .registers 3

    .line 61
    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/setting/SettingFragment$onCreatePreferences$5;->this$0:Ltop/niunaijun/blackboxa/view/setting/SettingFragment;

    const-string v1, "daemon_enable"

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Ltop/niunaijun/blackboxa/view/setting/SettingFragment;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v0

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 62
    invoke-static {}, Ltop/niunaijun/blackboxa/app/AppManager;->getMBlackBoxLoader()Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader;

    move-result-object v1

    invoke-virtual {v1}, Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader;->daemonEnable()Z

    move-result v1

    .line 63
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/preference/Preference;->setDefaultValue(Ljava/lang/Object;)V

    return-object v0
.end method

.method public bridge synthetic invoke()Ljava/lang/Object;
    .registers 2

    .line 21
    invoke-virtual {p0}, Ltop/niunaijun/blackboxa/view/setting/SettingFragment$onCreatePreferences$5;->invoke()Landroidx/preference/Preference;

    move-result-object v0

    return-object v0
.end method
