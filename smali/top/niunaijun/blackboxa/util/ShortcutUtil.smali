###### Class top.niunaijun.blackboxa.util.ShortcutUtil (top.niunaijun.blackboxa.util.ShortcutUtil)
.class public final Ltop/niunaijun/blackboxa/util/ShortcutUtil;
.super Ljava/lang/Object;
.source "ShortcutUtil.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nShortcutUtil.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ShortcutUtil.kt\ntop/niunaijun/blackboxa/util/ShortcutUtil\n+ 2 MaterialDialog.kt\ncom/afollestad/materialdialogs/MaterialDialog\n*L\n1#1,86:1\n362#2,4:87\n362#2,4:91\n*E\n*S KotlinDebug\n*F\n+ 1 ShortcutUtil.kt\ntop/niunaijun/blackboxa/util/ShortcutUtil\n*L\n40#1,4:87\n72#1,4:91\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0008\u00c6\u0002\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u001e\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\u00082\u0006\u0010\t\u001a\u00020\nJ\u0010\u0010\u000b\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u0006H\u0002\u00a8\u0006\u000c"
    }
    d2 = {
        "Ltop/niunaijun/blackboxa/util/ShortcutUtil;",
        "",
        "()V",
        "createShortcut",
        "",
        "context",
        "Landroid/content/Context;",
        "userID",
        "",
        "info",
        "Ltop/niunaijun/blackboxa/bean/AppInfo;",
        "showAllowPermissionDialog",
        "app_BlackBox64Release"
    }
    k = 0x1
    mv = {
        0x1,
        0x4,
        0x2
    }
.end annotation


# static fields
.field public static final INSTANCE:Ltop/niunaijun/blackboxa/util/ShortcutUtil;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 24
    new-instance v0, Ltop/niunaijun/blackboxa/util/ShortcutUtil;

    invoke-direct {v0}, Ltop/niunaijun/blackboxa/util/ShortcutUtil;-><init>()V

    sput-object v0, Ltop/niunaijun/blackboxa/util/ShortcutUtil;->INSTANCE:Ltop/niunaijun/blackboxa/util/ShortcutUtil;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final synthetic access$showAllowPermissionDialog(Ltop/niunaijun/blackboxa/util/ShortcutUtil;Landroid/content/Context;)V
    .registers 2

    .line 24
    invoke-direct {p0, p1}, Ltop/niunaijun/blackboxa/util/ShortcutUtil;->showAllowPermissionDialog(Landroid/content/Context;)V

    return-void
.end method

.method private final showAllowPermissionDialog(Landroid/content/Context;)V
    .registers 9

    .line 68
    invoke-static {}, Ltop/niunaijun/blackboxa/app/AppManager;->getMBlackBoxLoader()Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader;

    move-result-object v0

    invoke-virtual {v0}, Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader;->showShortcutPermissionDialog()Z

    move-result v0

    if-nez v0, :cond_b

    return-void

    .line 72
    :cond_b
    new-instance v0, Lcom/afollestad/materialdialogs/MaterialDialog;

    const/4 v1, 0x0

    const/4 v2, 0x2

    invoke-direct {v0, p1, v1, v2, v1}, Lcom/afollestad/materialdialogs/MaterialDialog;-><init>(Landroid/content/Context;Lcom/afollestad/materialdialogs/DialogBehavior;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const p1, 0x7f0f00cb

    .line 73
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {v0, p1, v1, v2, v1}, Lcom/afollestad/materialdialogs/MaterialDialog;->title$default(Lcom/afollestad/materialdialogs/MaterialDialog;Ljava/lang/Integer;Ljava/lang/String;ILjava/lang/Object;)Lcom/afollestad/materialdialogs/MaterialDialog;

    const p1, 0x7f0f0020

    .line 74
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x6

    const/4 v6, 0x0

    move-object v1, v0

    invoke-static/range {v1 .. v6}, Lcom/afollestad/materialdialogs/MaterialDialog;->message$default(Lcom/afollestad/materialdialogs/MaterialDialog;Ljava/lang/Integer;Ljava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/afollestad/materialdialogs/MaterialDialog;

    const p1, 0x7f0f0042

    .line 75
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static/range {v1 .. v6}, Lcom/afollestad/materialdialogs/MaterialDialog;->positiveButton$default(Lcom/afollestad/materialdialogs/MaterialDialog;Ljava/lang/Integer;Ljava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/afollestad/materialdialogs/MaterialDialog;

    const p1, 0x7f0f00b0

    .line 76
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    sget-object p1, Ltop/niunaijun/blackboxa/util/ShortcutUtil$showAllowPermissionDialog$1$1;->INSTANCE:Ltop/niunaijun/blackboxa/util/ShortcutUtil$showAllowPermissionDialog$1$1;

    move-object v4, p1

    check-cast v4, Lkotlin/jvm/functions/Function1;

    const/4 v5, 0x2

    invoke-static/range {v1 .. v6}, Lcom/afollestad/materialdialogs/MaterialDialog;->negativeButton$default(Lcom/afollestad/materialdialogs/MaterialDialog;Ljava/lang/Integer;Ljava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/afollestad/materialdialogs/MaterialDialog;

    const p1, 0x7f0f00a6

    .line 80
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    sget-object p1, Ltop/niunaijun/blackboxa/util/ShortcutUtil$showAllowPermissionDialog$1$2;->INSTANCE:Ltop/niunaijun/blackboxa/util/ShortcutUtil$showAllowPermissionDialog$1$2;

    move-object v4, p1

    check-cast v4, Lkotlin/jvm/functions/Function1;

    invoke-static/range {v1 .. v6}, Lcom/afollestad/materialdialogs/MaterialDialog;->neutralButton$default(Lcom/afollestad/materialdialogs/MaterialDialog;Ljava/lang/Integer;Ljava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/afollestad/materialdialogs/MaterialDialog;

    .line 93
    invoke-virtual {v0}, Lcom/afollestad/materialdialogs/MaterialDialog;->show()V

    return-void
.end method


# virtual methods
.method public final createShortcut(Landroid/content/Context;ILtop/niunaijun/blackboxa/bean/AppInfo;)V
    .registers 22

    move-object/from16 v2, p1

    move/from16 v4, p2

    const-string v0, "context"

    invoke-static {v2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "info"

    move-object/from16 v3, p3

    invoke-static {v3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 34
    invoke-static/range {p1 .. p1}, Landroidx/core/content/pm/ShortcutManagerCompat;->isRequestPinShortcutSupported(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_a2

    .line 35
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual/range {p3 .. p3}, Ltop/niunaijun/blackboxa/bean/AppInfo;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 36
    new-instance v0, Landroid/content/Intent;

    const-class v5, Ltop/niunaijun/blackboxa/view/main/ShortcutActivity;

    invoke-direct {v0, v2, v5}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v5, "android.intent.action.MAIN"

    .line 37
    invoke-virtual {v0, v5}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 38
    invoke-virtual/range {p3 .. p3}, Ltop/niunaijun/blackboxa/bean/AppInfo;->getPackageName()Ljava/lang/String;

    move-result-object v5

    const-string v6, "pkg"

    invoke-virtual {v0, v6, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const-string v5, "userId"

    .line 39
    invoke-virtual {v0, v5, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object v5

    const-string v0, "Intent(context, Shortcut\u2026utExtra(\"userId\", userID)"

    invoke-static {v5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 40
    new-instance v15, Lcom/afollestad/materialdialogs/MaterialDialog;

    const/4 v0, 0x0

    const/4 v6, 0x2

    invoke-direct {v15, v2, v0, v6, v0}, Lcom/afollestad/materialdialogs/MaterialDialog;-><init>(Landroid/content/Context;Lcom/afollestad/materialdialogs/DialogBehavior;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const v7, 0x7f0f0025

    .line 41
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-static {v15, v7, v0, v6, v0}, Lcom/afollestad/materialdialogs/MaterialDialog;->title$default(Lcom/afollestad/materialdialogs/MaterialDialog;Ljava/lang/Integer;Ljava/lang/String;ILjava/lang/Object;)Lcom/afollestad/materialdialogs/MaterialDialog;

    const/4 v7, 0x0

    const v0, 0x7f0f00c0

    .line 43
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    .line 44
    move-object v9, v1

    check-cast v9, Ljava/lang/CharSequence;

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    .line 45
    new-instance v6, Ltop/niunaijun/blackboxa/util/ShortcutUtil$createShortcut$$inlined$show$lambda$1;

    move-object v0, v6

    move-object/from16 v2, p1

    move-object/from16 v3, p3

    move/from16 v4, p2

    invoke-direct/range {v0 .. v5}, Ltop/niunaijun/blackboxa/util/ShortcutUtil$createShortcut$$inlined$show$lambda$1;-><init>(Ljava/lang/String;Landroid/content/Context;Ltop/niunaijun/blackboxa/bean/AppInfo;ILandroid/content/Intent;)V

    move-object v0, v6

    check-cast v0, Lkotlin/jvm/functions/Function2;

    const/16 v16, 0xf9

    const/16 v17, 0x0

    move-object v6, v15

    move-object v1, v15

    move-object v15, v0

    .line 42
    invoke-static/range {v6 .. v17}, Lcom/afollestad/materialdialogs/input/DialogInputExtKt;->input$default(Lcom/afollestad/materialdialogs/MaterialDialog;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/CharSequence;Ljava/lang/Integer;ILjava/lang/Integer;ZZLkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lcom/afollestad/materialdialogs/MaterialDialog;

    const v0, 0x7f0f0042

    .line 58
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x6

    const/4 v11, 0x0

    move-object v6, v1

    invoke-static/range {v6 .. v11}, Lcom/afollestad/materialdialogs/MaterialDialog;->positiveButton$default(Lcom/afollestad/materialdialogs/MaterialDialog;Ljava/lang/Integer;Ljava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/afollestad/materialdialogs/MaterialDialog;

    const v0, 0x7f0f002f

    .line 59
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-static/range {v6 .. v11}, Lcom/afollestad/materialdialogs/MaterialDialog;->negativeButton$default(Lcom/afollestad/materialdialogs/MaterialDialog;Ljava/lang/Integer;Ljava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lcom/afollestad/materialdialogs/MaterialDialog;

    .line 89
    invoke-virtual {v1}, Lcom/afollestad/materialdialogs/MaterialDialog;->show()V

    goto :goto_a8

    :cond_a2
    const v0, 0x7f0f0030

    .line 63
    invoke-static {v0}, Ltop/niunaijun/blackboxa/util/ToastExKt;->toast(I)V

    :goto_a8
    return-void
.end method

###### Class top.niunaijun.blackboxa.util.ShortcutUtil$createShortcut$$inlined$show$lambda$1 (top.niunaijun.blackboxa.util.ShortcutUtil$createShortcut$$inlined$show$lambda$1)
.class final Ltop/niunaijun/blackboxa/util/ShortcutUtil$createShortcut$$inlined$show$lambda$1;
.super Lkotlin/jvm/internal/Lambda;
.source "ShortcutUtil.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ltop/niunaijun/blackboxa/util/ShortcutUtil;->createShortcut(Landroid/content/Context;ILtop/niunaijun/blackboxa/bean/AppInfo;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function2<",
        "Lcom/afollestad/materialdialogs/MaterialDialog;",
        "Ljava/lang/CharSequence;",
        "Lkotlin/Unit;",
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
        "\u0000\u0016\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\r\n\u0002\u0008\u0002\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\n\u00a2\u0006\u0002\u0008\u0006\u00a8\u0006\u0007"
    }
    d2 = {
        "<anonymous>",
        "",
        "<anonymous parameter 0>",
        "Lcom/afollestad/materialdialogs/MaterialDialog;",
        "input",
        "",
        "invoke",
        "top/niunaijun/blackboxa/util/ShortcutUtil$createShortcut$1$1"
    }
    k = 0x3
    mv = {
        0x1,
        0x4,
        0x2
    }
.end annotation


# instance fields
.field final synthetic $context$inlined:Landroid/content/Context;

.field final synthetic $info$inlined:Ltop/niunaijun/blackboxa/bean/AppInfo;

.field final synthetic $intent$inlined:Landroid/content/Intent;

.field final synthetic $labelName$inlined:Ljava/lang/String;

.field final synthetic $userID$inlined:I


# direct methods
.method constructor <init>(Ljava/lang/String;Landroid/content/Context;Ltop/niunaijun/blackboxa/bean/AppInfo;ILandroid/content/Intent;)V
    .registers 6

    iput-object p1, p0, Ltop/niunaijun/blackboxa/util/ShortcutUtil$createShortcut$$inlined$show$lambda$1;->$labelName$inlined:Ljava/lang/String;

    iput-object p2, p0, Ltop/niunaijun/blackboxa/util/ShortcutUtil$createShortcut$$inlined$show$lambda$1;->$context$inlined:Landroid/content/Context;

    iput-object p3, p0, Ltop/niunaijun/blackboxa/util/ShortcutUtil$createShortcut$$inlined$show$lambda$1;->$info$inlined:Ltop/niunaijun/blackboxa/bean/AppInfo;

    iput p4, p0, Ltop/niunaijun/blackboxa/util/ShortcutUtil$createShortcut$$inlined$show$lambda$1;->$userID$inlined:I

    iput-object p5, p0, Ltop/niunaijun/blackboxa/util/ShortcutUtil$createShortcut$$inlined$show$lambda$1;->$intent$inlined:Landroid/content/Intent;

    const/4 p1, 0x2

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    .line 24
    check-cast p1, Lcom/afollestad/materialdialogs/MaterialDialog;

    check-cast p2, Ljava/lang/CharSequence;

    invoke-virtual {p0, p1, p2}, Ltop/niunaijun/blackboxa/util/ShortcutUtil$createShortcut$$inlined$show$lambda$1;->invoke(Lcom/afollestad/materialdialogs/MaterialDialog;Ljava/lang/CharSequence;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Lcom/afollestad/materialdialogs/MaterialDialog;Ljava/lang/CharSequence;)V
    .registers 9

    const-string v0, "<anonymous parameter 0>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "input"

    invoke-static {p2, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 48
    new-instance p1, Landroidx/core/content/pm/ShortcutInfoCompat$Builder;

    iget-object v0, p0, Ltop/niunaijun/blackboxa/util/ShortcutUtil$createShortcut$$inlined$show$lambda$1;->$context$inlined:Landroid/content/Context;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Ltop/niunaijun/blackboxa/util/ShortcutUtil$createShortcut$$inlined$show$lambda$1;->$info$inlined:Ltop/niunaijun/blackboxa/bean/AppInfo;

    invoke-virtual {v2}, Ltop/niunaijun/blackboxa/bean/AppInfo;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Ltop/niunaijun/blackboxa/util/ShortcutUtil$createShortcut$$inlined$show$lambda$1;->$userID$inlined:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p1, v0, v1}, Landroidx/core/content/pm/ShortcutInfoCompat$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 49
    iget-object v0, p0, Ltop/niunaijun/blackboxa/util/ShortcutUtil$createShortcut$$inlined$show$lambda$1;->$intent$inlined:Landroid/content/Intent;

    invoke-virtual {p1, v0}, Landroidx/core/content/pm/ShortcutInfoCompat$Builder;->setIntent(Landroid/content/Intent;)Landroidx/core/content/pm/ShortcutInfoCompat$Builder;

    move-result-object p1

    .line 50
    invoke-virtual {p1, p2}, Landroidx/core/content/pm/ShortcutInfoCompat$Builder;->setShortLabel(Ljava/lang/CharSequence;)Landroidx/core/content/pm/ShortcutInfoCompat$Builder;

    move-result-object p1

    .line 51
    invoke-virtual {p1, p2}, Landroidx/core/content/pm/ShortcutInfoCompat$Builder;->setLongLabel(Ljava/lang/CharSequence;)Landroidx/core/content/pm/ShortcutInfoCompat$Builder;

    move-result-object p1

    .line 52
    iget-object p2, p0, Ltop/niunaijun/blackboxa/util/ShortcutUtil$createShortcut$$inlined$show$lambda$1;->$info$inlined:Ltop/niunaijun/blackboxa/bean/AppInfo;

    invoke-virtual {p2}, Ltop/niunaijun/blackboxa/bean/AppInfo;->getIcon()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x7

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Landroidx/core/graphics/drawable/DrawableKt;->toBitmap$default(Landroid/graphics/drawable/Drawable;IILandroid/graphics/Bitmap$Config;ILjava/lang/Object;)Landroid/graphics/Bitmap;

    move-result-object p2

    invoke-static {p2}, Landroidx/core/graphics/drawable/IconCompat;->createWithBitmap(Landroid/graphics/Bitmap;)Landroidx/core/graphics/drawable/IconCompat;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroidx/core/content/pm/ShortcutInfoCompat$Builder;->setIcon(Landroidx/core/graphics/drawable/IconCompat;)Landroidx/core/content/pm/ShortcutInfoCompat$Builder;

    move-result-object p1

    .line 53
    invoke-virtual {p1}, Landroidx/core/content/pm/ShortcutInfoCompat$Builder;->build()Landroidx/core/content/pm/ShortcutInfoCompat;

    move-result-object p1

    const-string p2, "ShortcutInfoCompat.Build\u2026                 .build()"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 55
    iget-object p2, p0, Ltop/niunaijun/blackboxa/util/ShortcutUtil$createShortcut$$inlined$show$lambda$1;->$context$inlined:Landroid/content/Context;

    const/4 v0, 0x0

    invoke-static {p2, p1, v0}, Landroidx/core/content/pm/ShortcutManagerCompat;->requestPinShortcut(Landroid/content/Context;Landroidx/core/content/pm/ShortcutInfoCompat;Landroid/content/IntentSender;)Z

    .line 56
    sget-object p1, Ltop/niunaijun/blackboxa/util/ShortcutUtil;->INSTANCE:Ltop/niunaijun/blackboxa/util/ShortcutUtil;

    iget-object p2, p0, Ltop/niunaijun/blackboxa/util/ShortcutUtil$createShortcut$$inlined$show$lambda$1;->$context$inlined:Landroid/content/Context;

    invoke-static {p1, p2}, Ltop/niunaijun/blackboxa/util/ShortcutUtil;->access$showAllowPermissionDialog(Ltop/niunaijun/blackboxa/util/ShortcutUtil;Landroid/content/Context;)V

    return-void
.end method

###### Class top.niunaijun.blackboxa.util.ShortcutUtil$showAllowPermissionDialog$1$1 (top.niunaijun.blackboxa.util.ShortcutUtil$showAllowPermissionDialog$1$1)
.class final Ltop/niunaijun/blackboxa/util/ShortcutUtil$showAllowPermissionDialog$1$1;
.super Lkotlin/jvm/internal/Lambda;
.source "ShortcutUtil.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ltop/niunaijun/blackboxa/util/ShortcutUtil;->showAllowPermissionDialog(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function1<",
        "Lcom/afollestad/materialdialogs/MaterialDialog;",
        "Lkotlin/Unit;",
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
        "\u0000\u000e\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0003H\n\u00a2\u0006\u0002\u0008\u0004"
    }
    d2 = {
        "<anonymous>",
        "",
        "it",
        "Lcom/afollestad/materialdialogs/MaterialDialog;",
        "invoke"
    }
    k = 0x3
    mv = {
        0x1,
        0x4,
        0x2
    }
.end annotation


# static fields
.field public static final INSTANCE:Ltop/niunaijun/blackboxa/util/ShortcutUtil$showAllowPermissionDialog$1$1;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Ltop/niunaijun/blackboxa/util/ShortcutUtil$showAllowPermissionDialog$1$1;

    invoke-direct {v0}, Ltop/niunaijun/blackboxa/util/ShortcutUtil$showAllowPermissionDialog$1$1;-><init>()V

    sput-object v0, Ltop/niunaijun/blackboxa/util/ShortcutUtil$showAllowPermissionDialog$1$1;->INSTANCE:Ltop/niunaijun/blackboxa/util/ShortcutUtil$showAllowPermissionDialog$1$1;

    return-void
.end method

.method constructor <init>()V
    .registers 2

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 24
    check-cast p1, Lcom/afollestad/materialdialogs/MaterialDialog;

    invoke-virtual {p0, p1}, Ltop/niunaijun/blackboxa/util/ShortcutUtil$showAllowPermissionDialog$1$1;->invoke(Lcom/afollestad/materialdialogs/MaterialDialog;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Lcom/afollestad/materialdialogs/MaterialDialog;)V
    .registers 3

    const-string v0, "it"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 77
    sget-object p1, Ltop/niunaijun/blackboxa/util/ContextUtil;->INSTANCE:Ltop/niunaijun/blackboxa/util/ContextUtil;

    sget-object v0, Ltop/niunaijun/blackboxa/app/App;->Companion:Ltop/niunaijun/blackboxa/app/App$Companion;

    invoke-virtual {v0}, Ltop/niunaijun/blackboxa/app/App$Companion;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p1, v0}, Ltop/niunaijun/blackboxa/util/ContextUtil;->openAppSystemSettings(Landroid/content/Context;)V

    return-void
.end method

###### Class top.niunaijun.blackboxa.util.ShortcutUtil$showAllowPermissionDialog$1$2 (top.niunaijun.blackboxa.util.ShortcutUtil$showAllowPermissionDialog$1$2)
.class final Ltop/niunaijun/blackboxa/util/ShortcutUtil$showAllowPermissionDialog$1$2;
.super Lkotlin/jvm/internal/Lambda;
.source "ShortcutUtil.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ltop/niunaijun/blackboxa/util/ShortcutUtil;->showAllowPermissionDialog(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function1<",
        "Lcom/afollestad/materialdialogs/MaterialDialog;",
        "Lkotlin/Unit;",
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
        "\u0000\u000e\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0003H\n\u00a2\u0006\u0002\u0008\u0004"
    }
    d2 = {
        "<anonymous>",
        "",
        "it",
        "Lcom/afollestad/materialdialogs/MaterialDialog;",
        "invoke"
    }
    k = 0x3
    mv = {
        0x1,
        0x4,
        0x2
    }
.end annotation


# static fields
.field public static final INSTANCE:Ltop/niunaijun/blackboxa/util/ShortcutUtil$showAllowPermissionDialog$1$2;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Ltop/niunaijun/blackboxa/util/ShortcutUtil$showAllowPermissionDialog$1$2;

    invoke-direct {v0}, Ltop/niunaijun/blackboxa/util/ShortcutUtil$showAllowPermissionDialog$1$2;-><init>()V

    sput-object v0, Ltop/niunaijun/blackboxa/util/ShortcutUtil$showAllowPermissionDialog$1$2;->INSTANCE:Ltop/niunaijun/blackboxa/util/ShortcutUtil$showAllowPermissionDialog$1$2;

    return-void
.end method

.method constructor <init>()V
    .registers 2

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 24
    check-cast p1, Lcom/afollestad/materialdialogs/MaterialDialog;

    invoke-virtual {p0, p1}, Ltop/niunaijun/blackboxa/util/ShortcutUtil$showAllowPermissionDialog$1$2;->invoke(Lcom/afollestad/materialdialogs/MaterialDialog;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Lcom/afollestad/materialdialogs/MaterialDialog;)V
    .registers 3

    const-string v0, "it"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 81
    invoke-static {}, Ltop/niunaijun/blackboxa/app/AppManager;->getMBlackBoxLoader()Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Ltop/niunaijun/blackboxa/view/main/BlackBoxLoader;->invalidShortcutPermissionDialog(Z)V

    return-void
.end method
