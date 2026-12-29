###### Class com.dofamine.oxide.CompanionPanels (com.dofamine.oxide.CompanionPanels)
.class final Lcom/dofamine/oxide/CompanionPanels;
.super Ljava/lang/Object;
.source "CompanionPanels.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/dofamine/oxide/CompanionPanels$Command;,
        Lcom/dofamine/oxide/CompanionPanels$Work;,
        Lcom/dofamine/oxide/CompanionPanels$Done;,
        Lcom/dofamine/oxide/CompanionPanels$Changed;,
        Lcom/dofamine/oxide/CompanionPanels$LayoutPreview;
    }
.end annotation


# static fields
.field static final EXPORT:I = 0x6c3

.field static final HISTORY_PERMISSION:I = 0x6c4

.field static final IMPORT:I = 0x6c2

.field static final PLAYER:I = 0x6c5


# instance fields
.field private final a:Landroid/app/Activity;

.field private accent:I

.field private background:I

.field private busy:Z

.field private closed:Z

.field private final command:Lcom/dofamine/oxide/CompanionPanels$Command;

.field private final control:Ljava/lang/String;

.field private english:Z

.field private epoch:I

.field private ink:I

.field private final io:Ljava/util/concurrent/ExecutorService;

.field private final main:Landroid/os/Handler;

.field private muted:I

.field private panel:Landroid/app/Dialog;

.field private final thumbs:Ljava/util/concurrent/ExecutorService;


# direct methods
.method public static synthetic $r8$lambda$s6_qlwtkw3Ku67FHWUOGexEjEtQ(Lcom/dofamine/oxide/CompanionPanels;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/dofamine/oxide/CompanionPanels;->applied(Ljava/lang/String;)V

    return-void
.end method

.method constructor <init>(Landroid/app/Activity;Lcom/dofamine/oxide/CompanionPanels$Command;Ljava/lang/String;ZIIII)V
    .registers 11

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/dofamine/oxide/CompanionPanels;->io:Ljava/util/concurrent/ExecutorService;

    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/dofamine/oxide/CompanionPanels;->thumbs:Ljava/util/concurrent/ExecutorService;

    .line 28
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/dofamine/oxide/CompanionPanels;->main:Landroid/os/Handler;

    .line 30
    iput-object p1, p0, Lcom/dofamine/oxide/CompanionPanels;->a:Landroid/app/Activity;

    iput-object p2, p0, Lcom/dofamine/oxide/CompanionPanels;->command:Lcom/dofamine/oxide/CompanionPanels$Command;

    iput-object p3, p0, Lcom/dofamine/oxide/CompanionPanels;->control:Ljava/lang/String;

    iput-boolean p4, p0, Lcom/dofamine/oxide/CompanionPanels;->english:Z

    iput p5, p0, Lcom/dofamine/oxide/CompanionPanels;->background:I

    iput p6, p0, Lcom/dofamine/oxide/CompanionPanels;->ink:I

    iput p7, p0, Lcom/dofamine/oxide/CompanionPanels;->muted:I

    iput p8, p0, Lcom/dofamine/oxide/CompanionPanels;->accent:I

    return-void
.end method

.method private alive()Z
    .registers 2

    .line 35
    iget-boolean v0, p0, Lcom/dofamine/oxide/CompanionPanels;->closed:Z

    if-nez v0, :cond_16

    iget-object v0, p0, Lcom/dofamine/oxide/CompanionPanels;->a:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_16

    iget-object v0, p0, Lcom/dofamine/oxide/CompanionPanels;->a:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_16

    const/4 v0, 0x1

    goto :goto_17

    :cond_16
    const/4 v0, 0x0

    :goto_17
    return v0
.end method

.method private applied(Ljava/lang/String;)V
    .registers 3

    .line 51
    const-string v0, "APPLIED"

    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_d

    const-string p1, "\u041d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438 \u043f\u0440\u0438\u043c\u0435\u043d\u0435\u043d\u044b"

    const-string v0, "Settings applied"

    goto :goto_11

    :cond_d
    const-string p1, "\u041d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438 \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u044b. \u0411\u0443\u0434\u0443\u0442 \u043f\u0440\u0438\u043c\u0435\u043d\u0435\u043d\u044b \u043f\u0440\u0438 \u0437\u0430\u043f\u0443\u0441\u043a\u0435 \u043c\u0435\u043d\u044e."

    const-string v0, "Settings saved. They will apply when the menu starts."

    :goto_11
    invoke-direct {p0, p1, v0}, Lcom/dofamine/oxide/CompanionPanels;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/dofamine/oxide/CompanionPanels;->toast(Ljava/lang/String;)V

    return-void
.end method

.method private apply([B)Ljava/lang/String;
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 46
    const-string v0, " "

    invoke-static {p1}, Lcom/dofamine/oxide/ConfigDocument;->parse([B)Lcom/dofamine/oxide/ConfigDocument;

    iget-object v1, p0, Lcom/dofamine/oxide/CompanionPanels;->a:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "config-import-"

    const-string v3, ".tmp"

    invoke-static {v2, v3, v1}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;

    move-result-object v1

    .line 47
    :try_start_13
    invoke-static {v1, p1}, Lcom/dofamine/oxide/ProfileStore;->atomic(Ljava/io/File;[B)V

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/dofamine/oxide/CompanionPanels;->control:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, "/config-import.pending"

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/dofamine/oxide/CompanionPanels;->q(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/dofamine/oxide/CompanionPanels;->control:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "/oxide.conf"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/dofamine/oxide/CompanionPanels;->q(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/dofamine/oxide/CompanionPanels;->control:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "/oxide.conf.reload"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/dofamine/oxide/CompanionPanels;->q(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, p0, Lcom/dofamine/oxide/CompanionPanels;->control:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "/Dofamine"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/dofamine/oxide/CompanionPanels;->q(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 48
    iget-object v5, p0, Lcom/dofamine/oxide/CompanionPanels;->command:Lcom/dofamine/oxide/CompanionPanels$Command;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "set -eu; [ -x "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " ] || { echo \'Start the menu first\'; exit 1; }; trap \'rm -f "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "\' EXIT; cp "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lcom/dofamine/oxide/CompanionPanels;->q(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "; chmod 600 "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "; "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, " --check-config "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, " || { echo \'Restart the menu with this version\'; exit 1; }; mv -f "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "; touch "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "; if [ -s "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/dofamine/oxide/CompanionPanels;->control:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "/ready"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/dofamine/oxide/CompanionPanels;->q(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " ]; then n=0; while [ -f "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " ] && [ \"$n\" -lt 20 ]; do sleep 0.1; n=$((n+1)); done; fi; if [ -f "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " ]; then echo SAVED; else echo APPLIED; fi"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v5, p1}, Lcom/dofamine/oxide/CompanionPanels$Command;->run(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1
    :try_end_12e
    .catchall {:try_start_13 .. :try_end_12e} :catchall_132

    .line 49
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 48
    return-object p1

    .line 49
    :catchall_132
    move-exception p1

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    throw p1
.end method

.method private builder()Landroid/app/AlertDialog$Builder;
    .registers 5

    .line 40
    iget v0, p0, Lcom/dofamine/oxide/CompanionPanels;->background:I

    invoke-static {v0}, Landroid/graphics/Color;->red(I)I

    move-result v0

    const/16 v1, 0x5a

    if-ge v0, v1, :cond_c

    const/4 v0, 0x1

    goto :goto_d

    :cond_c
    const/4 v0, 0x0

    :goto_d
    new-instance v1, Landroid/app/AlertDialog$Builder;

    new-instance v2, Landroid/view/ContextThemeWrapper;

    iget-object v3, p0, Lcom/dofamine/oxide/CompanionPanels;->a:Landroid/app/Activity;

    if-eqz v0, :cond_19

    const v0, 0x1030226

    goto :goto_1c

    :cond_19
    const v0, 0x103023a

    :goto_1c
    invoke-direct {v2, v3, v0}, Landroid/view/ContextThemeWrapper;-><init>(Landroid/content/Context;I)V

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    return-object v1
.end method

.method private button(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;
    .registers 6

    .line 39
    new-instance v0, Landroid/widget/Button;

    iget-object v1, p0, Lcom/dofamine/oxide/CompanionPanels;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    iget-object p2, p0, Lcom/dofamine/oxide/CompanionPanels;->a:Landroid/app/Activity;

    invoke-static {p2}, Lcom/dofamine/oxide/BrandFonts;->bold(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/widget/Button;->setTypeface(Landroid/graphics/Typeface;)V

    const/4 p2, 0x0

    invoke-virtual {v0, p2}, Landroid/widget/Button;->setAllCaps(Z)V

    iget p2, p0, Lcom/dofamine/oxide/CompanionPanels;->accent:I

    invoke-virtual {v0, p2}, Landroid/widget/Button;->setTextColor(I)V

    const/high16 p2, 0x41600000    # 14.0f

    invoke-virtual {v0, p2}, Landroid/widget/Button;->setTextSize(F)V

    new-instance p2, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda21;

    invoke-direct {p2, p3}, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda21;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0, p2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/16 p3, 0x34

    invoke-direct {p0, p3}, Lcom/dofamine/oxide/CompanionPanels;->dp(I)I

    move-result p3

    const/4 v1, -0x1

    invoke-direct {p2, v1, p3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private current()[B
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 44
    iget-object v0, p0, Lcom/dofamine/oxide/CompanionPanels;->command:Lcom/dofamine/oxide/CompanionPanels$Command;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "set -eu; [ -f "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/dofamine/oxide/CompanionPanels;->control:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "/oxide.conf"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/dofamine/oxide/CompanionPanels;->q(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " ] || { echo \'Start the menu first\'; exit 1; }; cat "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/dofamine/oxide/CompanionPanels;->control:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/dofamine/oxide/CompanionPanels;->q(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/dofamine/oxide/CompanionPanels$Command;->run(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    invoke-static {v0}, Lcom/dofamine/oxide/ConfigDocument;->parse([B)Lcom/dofamine/oxide/ConfigDocument;

    return-object v0
.end method

.method private dp(I)I
    .registers 3

    .line 33
    int-to-float p1, p1

    iget-object v0, p0, Lcom/dofamine/oxide/CompanionPanels;->a:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private export(Lcom/dofamine/oxide/ProfileStore$Entry;)V
    .registers 3

    .line 68
    new-instance v0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda6;

    invoke-direct {v0, p0, p1}, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda6;-><init>(Lcom/dofamine/oxide/CompanionPanels;Lcom/dofamine/oxide/ProfileStore$Entry;)V

    new-instance p1, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda7;

    invoke-direct {p1, p0}, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda7;-><init>(Lcom/dofamine/oxide/CompanionPanels;)V

    invoke-direct {p0, v0, p1}, Lcom/dofamine/oxide/CompanionPanels;->run(Lcom/dofamine/oxide/CompanionPanels$Work;Lcom/dofamine/oxide/CompanionPanels$Done;)V

    return-void
.end method

.method private exportFile()Ljava/io/File;
    .registers 4

    .line 67
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/dofamine/oxide/CompanionPanels;->a:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "profile-export.pending"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method private history()V
    .registers 6

    .line 94
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    if-ge v0, v1, :cond_1c

    iget-object v0, p0, Lcom/dofamine/oxide/CompanionPanels;->a:Landroid/app/Activity;

    const-string v1, "android.permission.WRITE_EXTERNAL_STORAGE"

    invoke-virtual {v0, v1}, Landroid/app/Activity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_1c

    iget-object v0, p0, Lcom/dofamine/oxide/CompanionPanels;->a:Landroid/app/Activity;

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x6c4

    invoke-virtual {v0, v1, v2}, Landroid/app/Activity;->requestPermissions([Ljava/lang/String;I)V

    return-void

    .line 95
    :cond_1c
    const-string v0, "\u0418\u0441\u0442\u043e\u0440\u0438\u044f \u0437\u0430\u043f\u0438\u0441\u0435\u0439"

    const-string v1, "Recording history"

    invoke-direct {p0, v0, v1}, Lcom/dofamine/oxide/CompanionPanels;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/dofamine/oxide/CompanionPanels;->window(Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v0

    const-string v1, "\u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430\u2026"

    const-string v2, "Loading\u2026"

    invoke-direct {p0, v1, v2}, Lcom/dofamine/oxide/CompanionPanels;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0xe

    iget v3, p0, Lcom/dofamine/oxide/CompanionPanels;->muted:I

    invoke-direct {p0, v1, v2, v3}, Lcom/dofamine/oxide/CompanionPanels;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget v2, p0, Lcom/dofamine/oxide/CompanionPanels;->epoch:I

    .line 96
    new-instance v3, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda10;

    invoke-direct {v3, p0}, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda10;-><init>(Lcom/dofamine/oxide/CompanionPanels;)V

    new-instance v4, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda11;

    invoke-direct {v4, p0, v0, v1, v2}, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda11;-><init>(Lcom/dofamine/oxide/CompanionPanels;Landroid/widget/LinearLayout;Landroid/widget/TextView;I)V

    invoke-direct {p0, v3, v4}, Lcom/dofamine/oxide/CompanionPanels;->run(Lcom/dofamine/oxide/CompanionPanels$Work;Lcom/dofamine/oxide/CompanionPanels$Done;)V

    .line 104
    return-void
.end method

.method static synthetic lambda$button$0(Ljava/lang/Runnable;Landroid/view/View;)V
    .registers 2

    .line 39
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$layout$2(Lcom/dofamine/oxide/ConfigDocument;Ljava/lang/String;Lcom/dofamine/oxide/CompanionPanels$LayoutPreview;I)V
    .registers 4

    .line 83
    invoke-virtual {p0, p1, p3}, Lcom/dofamine/oxide/ConfigDocument;->setNumber(Ljava/lang/String;I)V

    invoke-virtual {p2}, Lcom/dofamine/oxide/CompanionPanels$LayoutPreview;->invalidate()V

    return-void
.end method

.method private layout()V
    .registers 5

    .line 80
    const-string v0, "\u0420\u0435\u0434\u0430\u043a\u0442\u043e\u0440 \u0438\u043d\u0442\u0435\u0440\u0444\u0435\u0439\u0441\u0430"

    const-string v1, "Interface editor"

    invoke-direct {p0, v0, v1}, Lcom/dofamine/oxide/CompanionPanels;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/dofamine/oxide/CompanionPanels;->window(Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v0

    const-string v1, "\u0427\u0442\u0435\u043d\u0438\u0435 \u043d\u0430\u0441\u0442\u0440\u043e\u0435\u043a\u2026"

    const-string v2, "Reading settings\u2026"

    invoke-direct {p0, v1, v2}, Lcom/dofamine/oxide/CompanionPanels;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0xe

    iget v3, p0, Lcom/dofamine/oxide/CompanionPanels;->muted:I

    invoke-direct {p0, v1, v2, v3}, Lcom/dofamine/oxide/CompanionPanels;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 81
    new-instance v2, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda14;

    invoke-direct {v2, p0}, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda14;-><init>(Lcom/dofamine/oxide/CompanionPanels;)V

    new-instance v3, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda15;

    invoke-direct {v3, p0, v0, v1}, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda15;-><init>(Lcom/dofamine/oxide/CompanionPanels;Landroid/widget/LinearLayout;Landroid/widget/TextView;)V

    invoke-direct {p0, v2, v3}, Lcom/dofamine/oxide/CompanionPanels;->run(Lcom/dofamine/oxide/CompanionPanels$Work;Lcom/dofamine/oxide/CompanionPanels$Done;)V

    .line 87
    return-void
.end method

.method private nameProfile()V
    .registers 6

    .line 66
    iget-boolean v0, p0, Lcom/dofamine/oxide/CompanionPanels;->busy:Z

    if-eqz v0, :cond_5

    return-void

    :cond_5
    new-instance v0, Landroid/widget/EditText;

    iget-object v1, p0, Lcom/dofamine/oxide/CompanionPanels;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setSingleLine(Z)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u041f\u0440\u043e\u0444\u0438\u043b\u044c "

    const-string v3, "Profile "

    invoke-direct {p0, v2, v3}, Lcom/dofamine/oxide/CompanionPanels;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    new-instance v2, Ljava/text/SimpleDateFormat;

    const-string v3, "dd.MM HH.mm"

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v3, Ljava/util/Date;

    invoke-direct {v3}, Ljava/util/Date;-><init>()V

    invoke-virtual {v2, v3}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    invoke-direct {p0}, Lcom/dofamine/oxide/CompanionPanels;->builder()Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "\u041d\u0430\u0437\u0432\u0430\u043d\u0438\u0435 \u043f\u0440\u043e\u0444\u0438\u043b\u044f"

    const-string v3, "Profile name"

    invoke-direct {p0, v2, v3}, Lcom/dofamine/oxide/CompanionPanels;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "\u0421\u043e\u0445\u0440\u0430\u043d\u0438\u0442\u044c"

    const-string v3, "Save"

    invoke-direct {p0, v2, v3}, Lcom/dofamine/oxide/CompanionPanels;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda32;

    invoke-direct {v3, p0, v0}, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda32;-><init>(Lcom/dofamine/oxide/CompanionPanels;Landroid/widget/EditText;)V

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "\u041e\u0442\u043c\u0435\u043d\u0430"

    const-string v2, "Cancel"

    invoke-direct {p0, v1, v2}, Lcom/dofamine/oxide/CompanionPanels;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private profiles()V
    .registers 5

    .line 54
    const-string v0, "\u041f\u0440\u043e\u0444\u0438\u043b\u0438 \u043d\u0430\u0441\u0442\u0440\u043e\u0435\u043a"

    const-string v1, "Settings profiles"

    invoke-direct {p0, v0, v1}, Lcom/dofamine/oxide/CompanionPanels;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/dofamine/oxide/CompanionPanels;->window(Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 55
    const-string v1, "\u0421\u043e\u0445\u0440\u0430\u043d\u0438\u0442\u044c \u0442\u0435\u043a\u0443\u0449\u0438\u0435 \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438"

    const-string v2, "Save current settings"

    invoke-direct {p0, v1, v2}, Lcom/dofamine/oxide/CompanionPanels;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda34;

    invoke-direct {v2, p0}, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda34;-><init>(Lcom/dofamine/oxide/CompanionPanels;)V

    invoke-direct {p0, v0, v1, v2}, Lcom/dofamine/oxide/CompanionPanels;->button(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;

    .line 56
    const-string v1, "\u0418\u043c\u043f\u043e\u0440\u0442\u0438\u0440\u043e\u0432\u0430\u0442\u044c \u0444\u0430\u0439\u043b"

    const-string v2, "Import file"

    invoke-direct {p0, v1, v2}, Lcom/dofamine/oxide/CompanionPanels;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda35;

    invoke-direct {v2, p0}, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda35;-><init>(Lcom/dofamine/oxide/CompanionPanels;)V

    invoke-direct {p0, v0, v1, v2}, Lcom/dofamine/oxide/CompanionPanels;->button(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;

    .line 57
    const-string v1, "\u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430\u2026"

    const-string v2, "Loading\u2026"

    invoke-direct {p0, v1, v2}, Lcom/dofamine/oxide/CompanionPanels;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0xd

    iget v3, p0, Lcom/dofamine/oxide/CompanionPanels;->muted:I

    invoke-direct {p0, v1, v2, v3}, Lcom/dofamine/oxide/CompanionPanels;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 58
    new-instance v2, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda36;

    invoke-direct {v2, p0}, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda36;-><init>(Lcom/dofamine/oxide/CompanionPanels;)V

    new-instance v3, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda37;

    invoke-direct {v3, p0, v0, v1}, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda37;-><init>(Lcom/dofamine/oxide/CompanionPanels;Landroid/widget/LinearLayout;Landroid/widget/TextView;)V

    invoke-direct {p0, v2, v3}, Lcom/dofamine/oxide/CompanionPanels;->run(Lcom/dofamine/oxide/CompanionPanels$Work;Lcom/dofamine/oxide/CompanionPanels$Done;)V

    .line 65
    return-void
.end method

.method private static q(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 36
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "\'\\\'\'"

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private run(Lcom/dofamine/oxide/CompanionPanels$Work;Lcom/dofamine/oxide/CompanionPanels$Done;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/dofamine/oxide/CompanionPanels$Work<",
            "TT;>;",
            "Lcom/dofamine/oxide/CompanionPanels$Done<",
            "TT;>;)V"
        }
    .end annotation

    .line 42
    iget-boolean v0, p0, Lcom/dofamine/oxide/CompanionPanels;->busy:Z

    if-eqz v0, :cond_10

    const-string p1, "\u041f\u043e\u0434\u043e\u0436\u0434\u0438 \u0437\u0430\u0432\u0435\u0440\u0448\u0435\u043d\u0438\u044f \u043e\u043f\u0435\u0440\u0430\u0446\u0438\u0438"

    const-string p2, "Wait for the current operation"

    invoke-direct {p0, p1, p2}, Lcom/dofamine/oxide/CompanionPanels;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/dofamine/oxide/CompanionPanels;->toast(Ljava/lang/String;)V

    return-void

    :cond_10
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/dofamine/oxide/CompanionPanels;->busy:Z

    iget v0, p0, Lcom/dofamine/oxide/CompanionPanels;->epoch:I

    iget-object v1, p0, Lcom/dofamine/oxide/CompanionPanels;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda27;

    invoke-direct {v2, p0, p1, v0, p2}, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda27;-><init>(Lcom/dofamine/oxide/CompanionPanels;Lcom/dofamine/oxide/CompanionPanels$Work;ILcom/dofamine/oxide/CompanionPanels$Done;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private shape(I)Landroid/graphics/drawable/GradientDrawable;
    .registers 3

    .line 37
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/16 p1, 0x10

    invoke-direct {p0, p1}, Lcom/dofamine/oxide/CompanionPanels;->dp(I)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    return-object v0
.end method

.method private slider(Landroid/widget/LinearLayout;Ljava/lang/String;IIILcom/dofamine/oxide/CompanionPanels$Changed;)V
    .registers 16

    .line 78
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "  "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0xe

    iget v2, p0, Lcom/dofamine/oxide/CompanionPanels;->ink:I

    invoke-direct {p0, v0, v1, v2}, Lcom/dofamine/oxide/CompanionPanels;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v6

    invoke-virtual {p1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v0, Landroid/widget/SeekBar;

    iget-object v1, p0, Lcom/dofamine/oxide/CompanionPanels;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V

    sub-int/2addr p5, p4

    invoke-virtual {v0, p5}, Landroid/widget/SeekBar;->setMax(I)V

    sub-int/2addr p3, p4

    invoke-static {p5, p3}, Ljava/lang/Math;->min(II)I

    move-result p3

    const/4 p5, 0x0

    invoke-static {p5, p3}, Ljava/lang/Math;->max(II)I

    move-result p3

    invoke-virtual {v0, p3}, Landroid/widget/SeekBar;->setProgress(I)V

    new-instance v3, Lcom/dofamine/oxide/CompanionPanels$1;

    move-object v4, p0

    move-object v7, p2

    move v5, p4

    move-object v8, p6

    invoke-direct/range {v3 .. v8}, Lcom/dofamine/oxide/CompanionPanels$1;-><init>(Lcom/dofamine/oxide/CompanionPanels;ILandroid/widget/TextView;Ljava/lang/String;Lcom/dofamine/oxide/CompanionPanels$Changed;)V

    invoke-virtual {v0, v3}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/16 p3, 0x2c

    invoke-direct {p0, p3}, Lcom/dofamine/oxide/CompanionPanels;->dp(I)I

    move-result p3

    const/4 p4, -0x1

    invoke-direct {p2, p4, p3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private store()Lcom/dofamine/oxide/ProfileStore;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 43
    new-instance v0, Lcom/dofamine/oxide/ProfileStore;

    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lcom/dofamine/oxide/CompanionPanels;->a:Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/app/Activity;->getFilesDir()Ljava/io/File;

    move-result-object v2

    const-string v3, "profiles"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Lcom/dofamine/oxide/ProfileStore;-><init>(Ljava/io/File;)V

    return-object v0
.end method

.method private t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 32
    iget-boolean v0, p0, Lcom/dofamine/oxide/CompanionPanels;->english:Z

    if-eqz v0, :cond_5

    move-object p1, p2

    :cond_5
    return-object p1
.end method

.method private text(Ljava/lang/String;II)Landroid/widget/TextView;
    .registers 6

    .line 38
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/dofamine/oxide/CompanionPanels;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/16 p1, 0x11

    if-lt p2, p1, :cond_15

    iget-object p1, p0, Lcom/dofamine/oxide/CompanionPanels;->a:Landroid/app/Activity;

    invoke-static {p1}, Lcom/dofamine/oxide/BrandFonts;->bold(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object p1

    goto :goto_1b

    :cond_15
    iget-object p1, p0, Lcom/dofamine/oxide/CompanionPanels;->a:Landroid/app/Activity;

    invoke-static {p1}, Lcom/dofamine/oxide/BrandFonts;->regular(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object p1

    :goto_1b
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    int-to-float p1, p2

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 p1, 0x6

    invoke-direct {p0, p1}, Lcom/dofamine/oxide/CompanionPanels;->dp(I)I

    move-result p2

    invoke-direct {p0, p1}, Lcom/dofamine/oxide/CompanionPanels;->dp(I)I

    move-result p1

    const/4 p3, 0x0

    invoke-virtual {v0, p3, p2, p3, p1}, Landroid/widget/TextView;->setPadding(IIII)V

    return-object v0
.end method

.method private toast(Ljava/lang/String;)V
    .registers 4

    .line 34
    iget-object v0, p0, Lcom/dofamine/oxide/CompanionPanels;->a:Landroid/app/Activity;

    const/4 v1, 0x1

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private window(Ljava/lang/String;)Landroid/widget/LinearLayout;
    .registers 8

    .line 41
    iget v0, p0, Lcom/dofamine/oxide/CompanionPanels;->epoch:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/dofamine/oxide/CompanionPanels;->epoch:I

    iget-object v0, p0, Lcom/dofamine/oxide/CompanionPanels;->panel:Landroid/app/Dialog;

    if-eqz v0, :cond_f

    iget-object v0, p0, Lcom/dofamine/oxide/CompanionPanels;->panel:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    :cond_f
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/dofamine/oxide/CompanionPanels;->a:Landroid/app/Activity;

    invoke-direct {v0, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x14

    invoke-direct {p0, v2}, Lcom/dofamine/oxide/CompanionPanels;->dp(I)I

    move-result v3

    const/16 v4, 0xa

    invoke-direct {p0, v4}, Lcom/dofamine/oxide/CompanionPanels;->dp(I)I

    move-result v4

    invoke-direct {p0, v2}, Lcom/dofamine/oxide/CompanionPanels;->dp(I)I

    move-result v2

    const/16 v5, 0x12

    invoke-direct {p0, v5}, Lcom/dofamine/oxide/CompanionPanels;->dp(I)I

    move-result v5

    invoke-virtual {v0, v3, v4, v2, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    iget v2, p0, Lcom/dofamine/oxide/CompanionPanels;->background:I

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    new-instance v2, Landroid/widget/ScrollView;

    iget-object v3, p0, Lcom/dofamine/oxide/CompanionPanels;->a:Landroid/app/Activity;

    invoke-direct {v2, v3}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v1}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    invoke-virtual {v2, v0}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    invoke-direct {p0}, Lcom/dofamine/oxide/CompanionPanels;->builder()Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1, v2}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string v1, "\u0413\u043e\u0442\u043e\u0432\u043e"

    const-string v2, "Done"

    invoke-direct {p0, v1, v2}, Lcom/dofamine/oxide/CompanionPanels;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {p1, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    iput-object p1, p0, Lcom/dofamine/oxide/CompanionPanels;->panel:Landroid/app/Dialog;

    iget-object p1, p0, Lcom/dofamine/oxide/CompanionPanels;->panel:Landroid/app/Dialog;

    new-instance v1, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda33;

    invoke-direct {v1, p0}, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda33;-><init>(Lcom/dofamine/oxide/CompanionPanels;)V

    invoke-virtual {p1, v1}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    iget-object p1, p0, Lcom/dofamine/oxide/CompanionPanels;->panel:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    return-object v0
.end method


# virtual methods
.method activityResult(IILandroid/content/Intent;)Z
    .registers 8

    .line 70
    const/16 v0, 0x6c5

    const/4 v1, 0x1

    if-ne p1, v0, :cond_6

    return v1

    :cond_6
    const/16 v0, 0x6c3

    const/16 v2, 0x6c2

    if-eq p1, v2, :cond_10

    if-eq p1, v0, :cond_10

    const/4 p1, 0x0

    return p1

    .line 71
    :cond_10
    const/4 v3, -0x1

    if-ne p2, v3, :cond_3e

    if-eqz p3, :cond_3e

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p2

    if-nez p2, :cond_1c

    goto :goto_3e

    .line 72
    :cond_1c
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p2

    .line 73
    if-ne p1, v2, :cond_30

    new-instance p1, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda38;

    invoke-direct {p1, p0, p2}, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda38;-><init>(Lcom/dofamine/oxide/CompanionPanels;Landroid/net/Uri;)V

    new-instance p2, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda39;

    invoke-direct {p2, p0}, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda39;-><init>(Lcom/dofamine/oxide/CompanionPanels;)V

    invoke-direct {p0, p1, p2}, Lcom/dofamine/oxide/CompanionPanels;->run(Lcom/dofamine/oxide/CompanionPanels$Work;Lcom/dofamine/oxide/CompanionPanels$Done;)V

    goto :goto_3d

    .line 74
    :cond_30
    new-instance p1, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda40;

    invoke-direct {p1, p0, p2}, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda40;-><init>(Lcom/dofamine/oxide/CompanionPanels;Landroid/net/Uri;)V

    new-instance p2, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda41;

    invoke-direct {p2, p0}, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda41;-><init>(Lcom/dofamine/oxide/CompanionPanels;)V

    invoke-direct {p0, p1, p2}, Lcom/dofamine/oxide/CompanionPanels;->run(Lcom/dofamine/oxide/CompanionPanels$Work;Lcom/dofamine/oxide/CompanionPanels$Done;)V

    .line 75
    :goto_3d
    return v1

    .line 71
    :cond_3e
    :goto_3e
    if-ne p1, v0, :cond_47

    invoke-direct {p0}, Lcom/dofamine/oxide/CompanionPanels;->exportFile()Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    :cond_47
    return v1
.end method

.method close()V
    .registers 3

    .line 106
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/dofamine/oxide/CompanionPanels;->closed:Z

    iget v1, p0, Lcom/dofamine/oxide/CompanionPanels;->epoch:I

    add-int/2addr v1, v0

    iput v1, p0, Lcom/dofamine/oxide/CompanionPanels;->epoch:I

    iget-object v0, p0, Lcom/dofamine/oxide/CompanionPanels;->panel:Landroid/app/Dialog;

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/dofamine/oxide/CompanionPanels;->panel:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    :cond_11
    iget-object v0, p0, Lcom/dofamine/oxide/CompanionPanels;->io:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    iget-object v0, p0, Lcom/dofamine/oxide/CompanionPanels;->thumbs:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    iget-object v0, p0, Lcom/dofamine/oxide/CompanionPanels;->main:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    return-void
.end method

.method configure(ZIIII)V
    .registers 6

    .line 31
    iput-boolean p1, p0, Lcom/dofamine/oxide/CompanionPanels;->english:Z

    iput p2, p0, Lcom/dofamine/oxide/CompanionPanels;->background:I

    iput p3, p0, Lcom/dofamine/oxide/CompanionPanels;->ink:I

    iput p4, p0, Lcom/dofamine/oxide/CompanionPanels;->muted:I

    iput p5, p0, Lcom/dofamine/oxide/CompanionPanels;->accent:I

    return-void
.end method

.method synthetic lambda$activityResult$0$com-dofamine-oxide-CompanionPanels(Landroid/net/Uri;)Lcom/dofamine/oxide/ProfileStore$Entry;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 73
    iget-object v0, p0, Lcom/dofamine/oxide/CompanionPanels;->a:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p1

    if-eqz p1, :cond_2b

    const/16 v0, 0x4e20

    :try_start_e
    invoke-static {p1, v0}, Lcom/dofamine/oxide/ConfigDocument;->bounded(Ljava/io/InputStream;I)[B

    move-result-object v0
    :try_end_12
    .catchall {:try_start_e .. :try_end_12} :catchall_29

    if-eqz p1, :cond_17

    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    :cond_17
    invoke-static {v0}, Lcom/dofamine/oxide/ProfileStore;->unpack([B)Lcom/dofamine/oxide/ProfileStore$Entry;

    move-result-object p1

    invoke-direct {p0}, Lcom/dofamine/oxide/CompanionPanels;->store()Lcom/dofamine/oxide/ProfileStore;

    move-result-object v0

    iget-object v1, p1, Lcom/dofamine/oxide/ProfileStore$Entry;->name:Ljava/lang/String;

    iget-object p1, p1, Lcom/dofamine/oxide/ProfileStore$Entry;->config:[B

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p1, v2}, Lcom/dofamine/oxide/ProfileStore;->save(Ljava/lang/String;[BZ)Lcom/dofamine/oxide/ProfileStore$Entry;

    move-result-object p1

    return-object p1

    :catchall_29
    move-exception v0

    goto :goto_33

    :cond_2b
    :try_start_2b
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Cannot open file"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_33
    .catchall {:try_start_2b .. :try_end_33} :catchall_29

    :goto_33
    if-eqz p1, :cond_3d

    :try_start_35
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_38
    .catchall {:try_start_35 .. :try_end_38} :catchall_39

    goto :goto_3d

    :catchall_39
    move-exception p1

    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_3d
    :goto_3d
    throw v0
.end method

.method synthetic lambda$activityResult$1$com-dofamine-oxide-CompanionPanels(Lcom/dofamine/oxide/ProfileStore$Entry;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 73
    const-string p1, "\u041f\u0440\u043e\u0444\u0438\u043b\u044c \u0438\u043c\u043f\u043e\u0440\u0442\u0438\u0440\u043e\u0432\u0430\u043d"

    const-string v0, "Profile imported"

    invoke-direct {p0, p1, v0}, Lcom/dofamine/oxide/CompanionPanels;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/dofamine/oxide/CompanionPanels;->toast(Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/dofamine/oxide/CompanionPanels;->profiles()V

    return-void
.end method

.method synthetic lambda$activityResult$2$com-dofamine-oxide-CompanionPanels(Landroid/net/Uri;)Ljava/lang/Boolean;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 74
    :try_start_0
    invoke-direct {p0}, Lcom/dofamine/oxide/CompanionPanels;->exportFile()Ljava/io/File;

    move-result-object v0

    const/16 v1, 0x4e20

    invoke-static {v0, v1}, Lcom/dofamine/oxide/ProfileStore;->read(Ljava/io/File;I)[B

    move-result-object v0

    invoke-static {v0}, Lcom/dofamine/oxide/ProfileStore;->unpack([B)Lcom/dofamine/oxide/ProfileStore$Entry;

    iget-object v1, p0, Lcom/dofamine/oxide/CompanionPanels;->a:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "wt"

    invoke-virtual {v1, p1, v2}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;Ljava/lang/String;)Ljava/io/OutputStream;

    move-result-object p1
    :try_end_19
    .catchall {:try_start_0 .. :try_end_19} :catchall_48

    if-eqz p1, :cond_35

    :try_start_1b
    invoke-virtual {p1, v0}, Ljava/io/OutputStream;->write([B)V

    invoke-virtual {p1}, Ljava/io/OutputStream;->flush()V
    :try_end_21
    .catchall {:try_start_1b .. :try_end_21} :catchall_33

    if-eqz p1, :cond_26

    :try_start_23
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V

    :cond_26
    const/4 p1, 0x1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1
    :try_end_2b
    .catchall {:try_start_23 .. :try_end_2b} :catchall_48

    invoke-direct {p0}, Lcom/dofamine/oxide/CompanionPanels;->exportFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    return-object p1

    :catchall_33
    move-exception v0

    goto :goto_3d

    :cond_35
    :try_start_35
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Cannot write file"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_3d
    .catchall {:try_start_35 .. :try_end_3d} :catchall_33

    :goto_3d
    if-eqz p1, :cond_47

    :try_start_3f
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V
    :try_end_42
    .catchall {:try_start_3f .. :try_end_42} :catchall_43

    goto :goto_47

    :catchall_43
    move-exception p1

    :try_start_44
    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_47
    :goto_47
    throw v0
    :try_end_48
    .catchall {:try_start_44 .. :try_end_48} :catchall_48

    :catchall_48
    move-exception p1

    invoke-direct {p0}, Lcom/dofamine/oxide/CompanionPanels;->exportFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    throw p1
.end method

.method synthetic lambda$activityResult$3$com-dofamine-oxide-CompanionPanels(Ljava/lang/Boolean;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 74
    const-string p1, "\u041f\u0440\u043e\u0444\u0438\u043b\u044c \u044d\u043a\u0441\u043f\u043e\u0440\u0442\u0438\u0440\u043e\u0432\u0430\u043d"

    const-string v0, "Profile exported"

    invoke-direct {p0, p1, v0}, Lcom/dofamine/oxide/CompanionPanels;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/dofamine/oxide/CompanionPanels;->toast(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$export$0$com-dofamine-oxide-CompanionPanels(Lcom/dofamine/oxide/ProfileStore$Entry;)Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 68
    invoke-direct {p0}, Lcom/dofamine/oxide/CompanionPanels;->exportFile()Ljava/io/File;

    move-result-object v0

    iget-object v1, p1, Lcom/dofamine/oxide/ProfileStore$Entry;->name:Ljava/lang/String;

    iget-object v2, p1, Lcom/dofamine/oxide/ProfileStore$Entry;->config:[B

    invoke-static {v1, v2}, Lcom/dofamine/oxide/ProfileStore;->pack(Ljava/lang/String;[B)[B

    move-result-object v1

    invoke-static {v0, v1}, Lcom/dofamine/oxide/ProfileStore;->atomic(Ljava/io/File;[B)V

    iget-object p1, p1, Lcom/dofamine/oxide/ProfileStore$Entry;->name:Ljava/lang/String;

    return-object p1
.end method

.method synthetic lambda$export$1$com-dofamine-oxide-CompanionPanels(Ljava/lang/String;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 68
    :try_start_0
    iget-object v0, p0, Lcom/dofamine/oxide/CompanionPanels;->a:Landroid/app/Activity;

    check-cast v0, Lcom/dofamine/oxide/MainActivity;

    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.CREATE_DOCUMENT"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v2, "text/plain"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    const-string v2, "android.intent.category.OPENABLE"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    const-string v2, "android.intent.extra.TITLE"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v3, ".dofprofile"

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, v2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    const/16 v1, 0x6c3

    invoke-virtual {v0, p1, v1}, Lcom/dofamine/oxide/MainActivity;->startCompanionIntent(Landroid/content/Intent;I)V
    :try_end_35
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_35} :catch_36

    goto :goto_49

    :catch_36
    move-exception p1

    invoke-direct {p0}, Lcom/dofamine/oxide/CompanionPanels;->exportFile()Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    const-string p1, "\u042d\u043a\u0441\u043f\u043e\u0440\u0442 \u043d\u0435\u0434\u043e\u0441\u0442\u0443\u043f\u0435\u043d"

    const-string v0, "Export unavailable"

    invoke-direct {p0, p1, v0}, Lcom/dofamine/oxide/CompanionPanels;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/dofamine/oxide/CompanionPanels;->toast(Ljava/lang/String;)V

    :goto_49
    return-void
.end method

.method synthetic lambda$history$0$com-dofamine-oxide-CompanionPanels()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 96
    iget-object v0, p0, Lcom/dofamine/oxide/CompanionPanels;->a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/dofamine/oxide/VideoCatalog;->list(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method synthetic lambda$history$1$com-dofamine-oxide-CompanionPanels(Landroid/widget/LinearLayout;Landroid/widget/TextView;ILjava/util/List;)V
    .registers 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 96
    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->removeView(Landroid/view/View;)V

    invoke-interface {p4}, Ljava/util/List;->isEmpty()Z

    move-result p2

    const/16 v0, 0xe

    const/16 v1, 0xc

    if-eqz p2, :cond_1c

    const-string p2, "\u0421\u043e\u0445\u0440\u0430\u043d\u0451\u043d\u043d\u044b\u0445 \u0437\u0430\u043f\u0438\u0441\u0435\u0439 \u043f\u043e\u043a\u0430 \u043d\u0435\u0442"

    const-string v2, "No saved recordings yet"

    invoke-direct {p0, p2, v2}, Lcom/dofamine/oxide/CompanionPanels;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    iget v2, p0, Lcom/dofamine/oxide/CompanionPanels;->muted:I

    invoke-direct {p0, p2, v0, v2}, Lcom/dofamine/oxide/CompanionPanels;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object p2

    goto :goto_3f

    :cond_1c
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u041f\u043e\u0441\u043b\u0435\u0434\u043d\u0438\u0435 \u0437\u0430\u043f\u0438\u0441\u0438: "

    const-string v3, "Recent recordings: "

    invoke-direct {p0, v2, v3}, Lcom/dofamine/oxide/CompanionPanels;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-interface {p4}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    iget v2, p0, Lcom/dofamine/oxide/CompanionPanels;->muted:I

    invoke-direct {p0, p2, v1, v2}, Lcom/dofamine/oxide/CompanionPanels;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object p2

    :goto_3f
    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 97
    const/4 p2, 0x0

    :goto_43
    invoke-interface {p4}, Ljava/util/List;->size()I

    move-result v2

    if-ge p2, v2, :cond_16e

    invoke-interface {p4, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/dofamine/oxide/VideoCatalog$Clip;

    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v4, p0, Lcom/dofamine/oxide/CompanionPanels;->a:Landroid/app/Activity;

    invoke-direct {v3, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v4, 0xa

    invoke-direct {p0, v4}, Lcom/dofamine/oxide/CompanionPanels;->dp(I)I

    move-result v5

    const/16 v6, 0x8

    invoke-direct {p0, v6}, Lcom/dofamine/oxide/CompanionPanels;->dp(I)I

    move-result v6

    invoke-direct {p0, v4}, Lcom/dofamine/oxide/CompanionPanels;->dp(I)I

    move-result v4

    invoke-direct {p0, v1}, Lcom/dofamine/oxide/CompanionPanels;->dp(I)I

    move-result v7

    invoke-virtual {v3, v5, v6, v4, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const/16 v4, 0x12

    const/16 v5, 0x80

    invoke-static {v4, v5, v5, v5}, Landroid/graphics/Color;->argb(IIII)I

    move-result v4

    invoke-direct {p0, v4}, Lcom/dofamine/oxide/CompanionPanels;->shape(I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    const/4 v6, -0x1

    invoke-direct {v4, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-direct {p0, v1}, Lcom/dofamine/oxide/CompanionPanels;->dp(I)I

    move-result v5

    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    invoke-virtual {p1, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 98
    const/16 v4, 0x18

    if-ge p2, v4, :cond_bd

    new-instance v4, Landroid/widget/ImageView;

    iget-object v5, p0, Lcom/dofamine/oxide/CompanionPanels;->a:Landroid/app/Activity;

    invoke-direct {v4, v5}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    sget-object v5, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v4, v5}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    iget-object v5, v2, Lcom/dofamine/oxide/VideoCatalog$Clip;->name:Ljava/lang/String;

    invoke-virtual {v4, v5}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v7, 0x90

    invoke-direct {p0, v7}, Lcom/dofamine/oxide/CompanionPanels;->dp(I)I

    move-result v7

    invoke-direct {v5, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v5, p0, Lcom/dofamine/oxide/CompanionPanels;->thumbs:Ljava/util/concurrent/ExecutorService;

    new-instance v6, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda23;

    invoke-direct {v6, p0, v2, p3, v4}, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda23;-><init>(Lcom/dofamine/oxide/CompanionPanels;Lcom/dofamine/oxide/VideoCatalog$Clip;ILandroid/widget/ImageView;)V

    invoke-interface {v5, v6}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 99
    :cond_bd
    iget-object v4, v2, Lcom/dofamine/oxide/VideoCatalog$Clip;->name:Ljava/lang/String;

    iget v5, p0, Lcom/dofamine/oxide/CompanionPanels;->ink:I

    invoke-direct {p0, v4, v0, v5}, Lcom/dofamine/oxide/CompanionPanels;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-wide v4, v2, Lcom/dofamine/oxide/VideoCatalog$Clip;->duration:J

    const-wide/16 v6, 0x0

    cmp-long v4, v4, v6

    if-lez v4, :cond_f3

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    iget-wide v5, v2, Lcom/dofamine/oxide/VideoCatalog$Clip;->duration:J

    const-wide/32 v7, 0xea60

    div-long/2addr v5, v7

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    iget-wide v6, v2, Lcom/dofamine/oxide/VideoCatalog$Clip;->duration:J

    const-wide/16 v8, 0x3e8

    div-long/2addr v6, v8

    const-wide/16 v8, 0x3c

    rem-long/2addr v6, v8

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    filled-new-array {v5, v6}, [Ljava/lang/Object;

    move-result-object v5

    const-string v6, "%d:%02d \u00b7 "

    invoke-static {v4, v6, v5}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    goto :goto_f5

    :cond_f3
    const-string v4, ""

    :goto_f5
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v5

    iget-wide v6, v2, Lcom/dofamine/oxide/VideoCatalog$Clip;->size:J

    long-to-double v6, v6

    const-wide v8, 0x412e848000000000L    # 1000000.0

    div-double/2addr v6, v8

    invoke-static {v6, v7}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v6

    filled-new-array {v6}, [Ljava/lang/Object;

    move-result-object v6

    const-string v7, "%.1f MB"

    invoke-static {v5, v7, v6}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " \u00b7 "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    new-instance v5, Ljava/text/SimpleDateFormat;

    const-string v6, "dd.MM.yyyy HH:mm"

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v7

    invoke-direct {v5, v6, v7}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v6, Ljava/util/Date;

    iget-wide v7, v2, Lcom/dofamine/oxide/VideoCatalog$Clip;->date:J

    invoke-direct {v6, v7, v8}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v5, v6}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iget v5, p0, Lcom/dofamine/oxide/CompanionPanels;->muted:I

    invoke-direct {p0, v4, v1, v5}, Lcom/dofamine/oxide/CompanionPanels;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 100
    const-string v4, "\u0421\u043c\u043e\u0442\u0440\u0435\u0442\u044c"

    const-string v5, "Play"

    invoke-direct {p0, v4, v5}, Lcom/dofamine/oxide/CompanionPanels;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda24;

    invoke-direct {v5, p0, v2}, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda24;-><init>(Lcom/dofamine/oxide/CompanionPanels;Lcom/dofamine/oxide/VideoCatalog$Clip;)V

    invoke-direct {p0, v3, v4, v5}, Lcom/dofamine/oxide/CompanionPanels;->button(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;

    .line 101
    const-string v4, "\u0423\u0434\u0430\u043b\u0438\u0442\u044c \u0437\u0430\u043f\u0438\u0441\u044c"

    const-string v5, "Delete recording"

    invoke-direct {p0, v4, v5}, Lcom/dofamine/oxide/CompanionPanels;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda25;

    invoke-direct {v5, p0, v2}, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda25;-><init>(Lcom/dofamine/oxide/CompanionPanels;Lcom/dofamine/oxide/VideoCatalog$Clip;)V

    invoke-direct {p0, v3, v4, v5}, Lcom/dofamine/oxide/CompanionPanels;->button(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;

    .line 97
    add-int/lit8 p2, p2, 0x1

    goto/16 :goto_43

    .line 103
    :cond_16e
    return-void
.end method

.method synthetic lambda$history$2$com-dofamine-oxide-CompanionPanels(Lcom/dofamine/oxide/VideoCatalog$Clip;ILandroid/widget/ImageView;)V
    .registers 6

    .line 98
    :try_start_0
    iget-object v0, p0, Lcom/dofamine/oxide/CompanionPanels;->a:Landroid/app/Activity;

    invoke-static {v0, p1}, Lcom/dofamine/oxide/VideoCatalog;->thumbnail(Landroid/content/Context;Lcom/dofamine/oxide/VideoCatalog$Clip;)Landroid/graphics/Bitmap;

    move-result-object p1
    :try_end_6
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_6} :catch_7

    goto :goto_9

    :catch_7
    move-exception p1

    const/4 p1, 0x0

    :goto_9
    iget-object v0, p0, Lcom/dofamine/oxide/CompanionPanels;->main:Landroid/os/Handler;

    new-instance v1, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0, p2, p1, p3}, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda5;-><init>(Lcom/dofamine/oxide/CompanionPanels;ILandroid/graphics/Bitmap;Landroid/widget/ImageView;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$history$3$com-dofamine-oxide-CompanionPanels(ILandroid/graphics/Bitmap;Landroid/widget/ImageView;)V
    .registers 5

    .line 98
    invoke-direct {p0}, Lcom/dofamine/oxide/CompanionPanels;->alive()Z

    move-result v0

    if-eqz v0, :cond_10

    iget v0, p0, Lcom/dofamine/oxide/CompanionPanels;->epoch:I

    if-ne v0, p1, :cond_10

    if-eqz p2, :cond_10

    invoke-virtual {p3, p2}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    goto :goto_15

    :cond_10
    if-eqz p2, :cond_15

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->recycle()V

    :cond_15
    :goto_15
    return-void
.end method

.method synthetic lambda$history$4$com-dofamine-oxide-CompanionPanels(Lcom/dofamine/oxide/VideoCatalog$Clip;)V
    .registers 5

    .line 100
    :try_start_0
    iget-object v0, p0, Lcom/dofamine/oxide/CompanionPanels;->a:Landroid/app/Activity;

    check-cast v0, Lcom/dofamine/oxide/MainActivity;

    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.VIEW"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    iget-object p1, p1, Lcom/dofamine/oxide/VideoCatalog$Clip;->uri:Landroid/net/Uri;

    const-string v2, "video/mp4"

    invoke-virtual {v1, p1, v2}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    const/4 v1, 0x1

    invoke-virtual {p1, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object p1

    const/16 v1, 0x6c5

    invoke-virtual {v0, p1, v1}, Lcom/dofamine/oxide/MainActivity;->startCompanionIntent(Landroid/content/Intent;I)V
    :try_end_1d
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_1d} :catch_1e

    goto :goto_2a

    :catch_1e
    move-exception p1

    const-string p1, "\u041d\u0435 \u043d\u0430\u0439\u0434\u0435\u043d \u0432\u0438\u0434\u0435\u043e\u043f\u043b\u0435\u0435\u0440 \u0438\u043b\u0438 \u0444\u0430\u0439\u043b \u043d\u0435\u0434\u043e\u0441\u0442\u0443\u043f\u0435\u043d"

    const-string v0, "No video player or file unavailable"

    invoke-direct {p0, p1, v0}, Lcom/dofamine/oxide/CompanionPanels;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/dofamine/oxide/CompanionPanels;->toast(Ljava/lang/String;)V

    :goto_2a
    return-void
.end method

.method synthetic lambda$history$5$com-dofamine-oxide-CompanionPanels(Lcom/dofamine/oxide/VideoCatalog$Clip;)V
    .registers 5

    .line 101
    invoke-direct {p0}, Lcom/dofamine/oxide/CompanionPanels;->builder()Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "\u0423\u0434\u0430\u043b\u0438\u0442\u044c \u0437\u0430\u043f\u0438\u0441\u044c?"

    const-string v2, "Delete recording?"

    invoke-direct {p0, v1, v2}, Lcom/dofamine/oxide/CompanionPanels;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    iget-object v1, p1, Lcom/dofamine/oxide/VideoCatalog$Clip;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "\u0423\u0434\u0430\u043b\u0438\u0442\u044c"

    const-string v2, "Delete"

    invoke-direct {p0, v1, v2}, Lcom/dofamine/oxide/CompanionPanels;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda22;

    invoke-direct {v2, p0, p1}, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda22;-><init>(Lcom/dofamine/oxide/CompanionPanels;Lcom/dofamine/oxide/VideoCatalog$Clip;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string v0, "\u041e\u0442\u043c\u0435\u043d\u0430"

    const-string v1, "Cancel"

    invoke-direct {p0, v0, v1}, Lcom/dofamine/oxide/CompanionPanels;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method synthetic lambda$history$6$com-dofamine-oxide-CompanionPanels(Lcom/dofamine/oxide/VideoCatalog$Clip;Landroid/content/DialogInterface;I)V
    .registers 4

    .line 101
    new-instance p2, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda8;

    invoke-direct {p2, p0, p1}, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda8;-><init>(Lcom/dofamine/oxide/CompanionPanels;Lcom/dofamine/oxide/VideoCatalog$Clip;)V

    new-instance p1, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda9;

    invoke-direct {p1, p0}, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda9;-><init>(Lcom/dofamine/oxide/CompanionPanels;)V

    invoke-direct {p0, p2, p1}, Lcom/dofamine/oxide/CompanionPanels;->run(Lcom/dofamine/oxide/CompanionPanels$Work;Lcom/dofamine/oxide/CompanionPanels$Done;)V

    return-void
.end method

.method synthetic lambda$history$7$com-dofamine-oxide-CompanionPanels(Lcom/dofamine/oxide/VideoCatalog$Clip;)Ljava/lang/Boolean;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 101
    iget-object v0, p0, Lcom/dofamine/oxide/CompanionPanels;->a:Landroid/app/Activity;

    invoke-static {v0, p1}, Lcom/dofamine/oxide/VideoCatalog;->delete(Landroid/content/Context;Lcom/dofamine/oxide/VideoCatalog$Clip;)V

    const/4 p1, 0x1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method synthetic lambda$history$8$com-dofamine-oxide-CompanionPanels(Ljava/lang/Boolean;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 101
    invoke-direct {p0}, Lcom/dofamine/oxide/CompanionPanels;->history()V

    return-void
.end method

.method synthetic lambda$layout$0$com-dofamine-oxide-CompanionPanels()Lcom/dofamine/oxide/ConfigDocument;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 81
    invoke-direct {p0}, Lcom/dofamine/oxide/CompanionPanels;->current()[B

    move-result-object v0

    invoke-static {v0}, Lcom/dofamine/oxide/ConfigDocument;->parse([B)Lcom/dofamine/oxide/ConfigDocument;

    move-result-object v0

    return-object v0
.end method

.method synthetic lambda$layout$1$com-dofamine-oxide-CompanionPanels(Landroid/widget/LinearLayout;Landroid/widget/TextView;Lcom/dofamine/oxide/ConfigDocument;)V
    .registers 20
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 81
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v7, p3

    invoke-virtual/range {p1 .. p2}, Landroid/widget/LinearLayout;->removeView(Landroid/view/View;)V

    new-instance v8, Lcom/dofamine/oxide/CompanionPanels$LayoutPreview;

    iget-object v2, v0, Lcom/dofamine/oxide/CompanionPanels;->a:Landroid/app/Activity;

    invoke-direct {v8, v2, v7}, Lcom/dofamine/oxide/CompanionPanels$LayoutPreview;-><init>(Landroid/content/Context;Lcom/dofamine/oxide/ConfigDocument;)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v3, 0xbe

    invoke-direct {v0, v3}, Lcom/dofamine/oxide/CompanionPanels;->dp(I)I

    move-result v3

    const/4 v4, -0x1

    invoke-direct {v2, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v8, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v2, "\u041f\u0440\u0435\u0434\u043f\u0440\u043e\u0441\u043c\u043e\u0442\u0440 \u043c\u0435\u043d\u044e \u043d\u0430 \u044d\u043a\u0440\u0430\u043d\u0435"

    const-string v3, "Menu preview on screen"

    invoke-direct {v0, v2, v3}, Lcom/dofamine/oxide/CompanionPanels;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0xc

    iget v4, v0, Lcom/dofamine/oxide/CompanionPanels;->muted:I

    invoke-direct {v0, v2, v3, v4}, Lcom/dofamine/oxide/CompanionPanels;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 82
    const-string v2, "menu_x"

    const-string v3, "menu_y"

    const-string v4, "menu_scale"

    const-string v5, "menu_opacity"

    filled-new-array {v4, v5, v2, v3}, [Ljava/lang/String;

    move-result-object v9

    const-string v2, "\u0420\u0430\u0437\u043c\u0435\u0440 \u043c\u0435\u043d\u044e (%)"

    const-string v3, "Menu size (%)"

    invoke-direct {v0, v2, v3}, Lcom/dofamine/oxide/CompanionPanels;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "\u041d\u0435\u043f\u0440\u043e\u0437\u0440\u0430\u0447\u043d\u043e\u0441\u0442\u044c (%)"

    const-string v4, "Opacity (%)"

    invoke-direct {v0, v3, v4}, Lcom/dofamine/oxide/CompanionPanels;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "\u041f\u043e\u043b\u043e\u0436\u0435\u043d\u0438\u0435 X (%)"

    const-string v5, "Position X (%)"

    invoke-direct {v0, v4, v5}, Lcom/dofamine/oxide/CompanionPanels;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "\u041f\u043e\u043b\u043e\u0436\u0435\u043d\u0438\u0435 Y (%)"

    const-string v6, "Position Y (%)"

    invoke-direct {v0, v5, v6}, Lcom/dofamine/oxide/CompanionPanels;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    filled-new-array {v2, v3, v4, v5}, [Ljava/lang/String;

    move-result-object v10

    const/16 v2, 0x64

    const/16 v3, 0x32

    filled-new-array {v2, v2, v3, v3}, [I

    move-result-object v11

    const/16 v4, 0x46

    const/4 v5, 0x0

    filled-new-array {v4, v3, v5, v5}, [I

    move-result-object v12

    const/16 v3, 0x6e

    filled-new-array {v3, v2, v2, v2}, [I

    move-result-object v13

    .line 83
    move v14, v5

    :goto_78
    const/4 v2, 0x4

    if-ge v14, v2, :cond_a5

    aget-object v2, v9, v14

    aget-object v3, v10, v14

    aget v4, v12, v14

    aget v5, v13, v14

    aget v6, v11, v14

    invoke-virtual {v7, v2, v6}, Lcom/dofamine/oxide/ConfigDocument;->number(Ljava/lang/String;I)I

    move-result v6

    invoke-static {v5, v6}, Ljava/lang/Math;->min(II)I

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->max(II)I

    move-result v4

    move-object v5, v3

    move v3, v4

    aget v4, v12, v14

    move-object v6, v5

    aget v5, v13, v14

    move-object v15, v6

    new-instance v6, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda28;

    invoke-direct {v6, v7, v2, v8}, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda28;-><init>(Lcom/dofamine/oxide/ConfigDocument;Ljava/lang/String;Lcom/dofamine/oxide/CompanionPanels$LayoutPreview;)V

    move-object v2, v15

    invoke-direct/range {v0 .. v6}, Lcom/dofamine/oxide/CompanionPanels;->slider(Landroid/widget/LinearLayout;Ljava/lang/String;IIILcom/dofamine/oxide/CompanionPanels$Changed;)V

    add-int/lit8 v14, v14, 0x1

    goto :goto_78

    .line 84
    :cond_a5
    const-string v2, "\u041f\u0440\u0438\u043c\u0435\u043d\u0438\u0442\u044c \u043a \u043c\u0435\u043d\u044e"

    const-string v3, "Apply to menu"

    invoke-direct {v0, v2, v3}, Lcom/dofamine/oxide/CompanionPanels;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda29;

    invoke-direct {v3, v0, v7}, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda29;-><init>(Lcom/dofamine/oxide/CompanionPanels;Lcom/dofamine/oxide/ConfigDocument;)V

    invoke-direct {v0, v1, v2, v3}, Lcom/dofamine/oxide/CompanionPanels;->button(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;

    .line 85
    const-string v2, "\u0421\u0431\u0440\u043e\u0441\u0438\u0442\u044c \u0440\u0430\u0441\u043f\u043e\u043b\u043e\u0436\u0435\u043d\u0438\u0435"

    const-string v3, "Reset layout"

    invoke-direct {v0, v2, v3}, Lcom/dofamine/oxide/CompanionPanels;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda30;

    invoke-direct {v3, v0, v9, v7, v11}, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda30;-><init>(Lcom/dofamine/oxide/CompanionPanels;[Ljava/lang/String;Lcom/dofamine/oxide/ConfigDocument;[I)V

    invoke-direct {v0, v1, v2, v3}, Lcom/dofamine/oxide/CompanionPanels;->button(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;

    .line 86
    return-void
.end method

.method synthetic lambda$layout$3$com-dofamine-oxide-CompanionPanels(Lcom/dofamine/oxide/ConfigDocument;)V
    .registers 3

    .line 84
    new-instance v0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda18;

    invoke-direct {v0, p0, p1}, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda18;-><init>(Lcom/dofamine/oxide/CompanionPanels;Lcom/dofamine/oxide/ConfigDocument;)V

    new-instance p1, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda17;

    invoke-direct {p1, p0}, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda17;-><init>(Lcom/dofamine/oxide/CompanionPanels;)V

    invoke-direct {p0, v0, p1}, Lcom/dofamine/oxide/CompanionPanels;->run(Lcom/dofamine/oxide/CompanionPanels$Work;Lcom/dofamine/oxide/CompanionPanels$Done;)V

    return-void
.end method

.method synthetic lambda$layout$4$com-dofamine-oxide-CompanionPanels(Lcom/dofamine/oxide/ConfigDocument;)Ljava/lang/String;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 84
    invoke-virtual {p1}, Lcom/dofamine/oxide/ConfigDocument;->bytes()[B

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/dofamine/oxide/CompanionPanels;->apply([B)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method synthetic lambda$layout$5$com-dofamine-oxide-CompanionPanels([Ljava/lang/String;Lcom/dofamine/oxide/ConfigDocument;[I)V
    .registers 7

    .line 85
    const/4 v0, 0x0

    :goto_1
    array-length v1, p1

    if-ge v0, v1, :cond_e

    aget-object v1, p1, v0

    aget v2, p3, v0

    invoke-virtual {p2, v1, v2}, Lcom/dofamine/oxide/ConfigDocument;->setNumber(Ljava/lang/String;I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_e
    new-instance p1, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda19;

    invoke-direct {p1, p0, p2}, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda19;-><init>(Lcom/dofamine/oxide/CompanionPanels;Lcom/dofamine/oxide/ConfigDocument;)V

    new-instance p2, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda20;

    invoke-direct {p2, p0}, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda20;-><init>(Lcom/dofamine/oxide/CompanionPanels;)V

    invoke-direct {p0, p1, p2}, Lcom/dofamine/oxide/CompanionPanels;->run(Lcom/dofamine/oxide/CompanionPanels$Work;Lcom/dofamine/oxide/CompanionPanels$Done;)V

    return-void
.end method

.method synthetic lambda$layout$6$com-dofamine-oxide-CompanionPanels(Lcom/dofamine/oxide/ConfigDocument;)Ljava/lang/String;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 85
    invoke-virtual {p1}, Lcom/dofamine/oxide/ConfigDocument;->bytes()[B

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/dofamine/oxide/CompanionPanels;->apply([B)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method synthetic lambda$layout$7$com-dofamine-oxide-CompanionPanels(Ljava/lang/String;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 85
    invoke-direct {p0, p1}, Lcom/dofamine/oxide/CompanionPanels;->applied(Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/dofamine/oxide/CompanionPanels;->layout()V

    return-void
.end method

.method synthetic lambda$nameProfile$0$com-dofamine-oxide-CompanionPanels(Landroid/widget/EditText;Landroid/content/DialogInterface;I)V
    .registers 4

    .line 66
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    new-instance p2, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda12;

    invoke-direct {p2, p0, p1}, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda12;-><init>(Lcom/dofamine/oxide/CompanionPanels;Ljava/lang/String;)V

    new-instance p1, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda13;

    invoke-direct {p1, p0}, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda13;-><init>(Lcom/dofamine/oxide/CompanionPanels;)V

    invoke-direct {p0, p2, p1}, Lcom/dofamine/oxide/CompanionPanels;->run(Lcom/dofamine/oxide/CompanionPanels$Work;Lcom/dofamine/oxide/CompanionPanels$Done;)V

    return-void
.end method

.method synthetic lambda$nameProfile$1$com-dofamine-oxide-CompanionPanels(Ljava/lang/String;)Lcom/dofamine/oxide/ProfileStore$Entry;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 66
    invoke-direct {p0}, Lcom/dofamine/oxide/CompanionPanels;->store()Lcom/dofamine/oxide/ProfileStore;

    move-result-object v0

    invoke-direct {p0}, Lcom/dofamine/oxide/CompanionPanels;->current()[B

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, p1, v1, v2}, Lcom/dofamine/oxide/ProfileStore;->save(Ljava/lang/String;[BZ)Lcom/dofamine/oxide/ProfileStore$Entry;

    move-result-object p1

    return-object p1
.end method

.method synthetic lambda$nameProfile$2$com-dofamine-oxide-CompanionPanels(Lcom/dofamine/oxide/ProfileStore$Entry;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 66
    invoke-direct {p0}, Lcom/dofamine/oxide/CompanionPanels;->profiles()V

    return-void
.end method

.method synthetic lambda$profiles$0$com-dofamine-oxide-CompanionPanels()V
    .registers 1

    .line 55
    invoke-direct {p0}, Lcom/dofamine/oxide/CompanionPanels;->nameProfile()V

    return-void
.end method

.method synthetic lambda$profiles$1$com-dofamine-oxide-CompanionPanels()V
    .registers 4

    .line 56
    iget-boolean v0, p0, Lcom/dofamine/oxide/CompanionPanels;->busy:Z

    if-eqz v0, :cond_5

    return-void

    :cond_5
    :try_start_5
    iget-object v0, p0, Lcom/dofamine/oxide/CompanionPanels;->a:Landroid/app/Activity;

    check-cast v0, Lcom/dofamine/oxide/MainActivity;

    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v2, "*/*"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    const-string v2, "android.intent.category.OPENABLE"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    const/16 v2, 0x6c2

    invoke-virtual {v0, v1, v2}, Lcom/dofamine/oxide/MainActivity;->startCompanionIntent(Landroid/content/Intent;I)V
    :try_end_21
    .catch Ljava/lang/RuntimeException; {:try_start_5 .. :try_end_21} :catch_22

    goto :goto_2e

    :catch_22
    move-exception v0

    const-string v0, "\u0412\u044b\u0431\u043e\u0440 \u0444\u0430\u0439\u043b\u0430 \u043d\u0435\u0434\u043e\u0441\u0442\u0443\u043f\u0435\u043d"

    const-string v1, "File picker unavailable"

    invoke-direct {p0, v0, v1}, Lcom/dofamine/oxide/CompanionPanels;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/dofamine/oxide/CompanionPanels;->toast(Ljava/lang/String;)V

    :goto_2e
    return-void
.end method

.method synthetic lambda$profiles$10$com-dofamine-oxide-CompanionPanels(Ljava/lang/Boolean;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 63
    invoke-direct {p0}, Lcom/dofamine/oxide/CompanionPanels;->profiles()V

    return-void
.end method

.method synthetic lambda$profiles$2$com-dofamine-oxide-CompanionPanels()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 58
    invoke-direct {p0}, Lcom/dofamine/oxide/CompanionPanels;->store()Lcom/dofamine/oxide/ProfileStore;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dofamine/oxide/ProfileStore;->list()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method synthetic lambda$profiles$3$com-dofamine-oxide-CompanionPanels(Landroid/widget/LinearLayout;Landroid/widget/TextView;Ljava/util/List;)V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 58
    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->removeView(Landroid/view/View;)V

    invoke-interface {p3}, Ljava/util/List;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_1c

    const-string p2, "\u041f\u0440\u043e\u0444\u0438\u043b\u0435\u0439 \u043f\u043e\u043a\u0430 \u043d\u0435\u0442"

    const-string v0, "No profiles yet"

    invoke-direct {p0, p2, v0}, Lcom/dofamine/oxide/CompanionPanels;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const/16 v0, 0xe

    iget v1, p0, Lcom/dofamine/oxide/CompanionPanels;->muted:I

    invoke-direct {p0, p2, v0, v1}, Lcom/dofamine/oxide/CompanionPanels;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_1c
    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_20
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_cb

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/dofamine/oxide/ProfileStore$Entry;

    .line 59
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/dofamine/oxide/CompanionPanels;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v1, 0xc

    invoke-direct {p0, v1}, Lcom/dofamine/oxide/CompanionPanels;->dp(I)I

    move-result v2

    const/16 v3, 0x8

    invoke-direct {p0, v3}, Lcom/dofamine/oxide/CompanionPanels;->dp(I)I

    move-result v4

    invoke-direct {p0, v1}, Lcom/dofamine/oxide/CompanionPanels;->dp(I)I

    move-result v5

    invoke-direct {p0, v3}, Lcom/dofamine/oxide/CompanionPanels;->dp(I)I

    move-result v3

    invoke-virtual {v0, v2, v4, v5, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const/16 v2, 0x12

    const/16 v3, 0x80

    invoke-static {v2, v3, v3, v3}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    invoke-direct {p0, v2}, Lcom/dofamine/oxide/CompanionPanels;->shape(I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-direct {p0, v1}, Lcom/dofamine/oxide/CompanionPanels;->dp(I)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    invoke-virtual {p1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 60
    iget-object v2, p3, Lcom/dofamine/oxide/ProfileStore$Entry;->name:Ljava/lang/String;

    const/16 v3, 0x11

    iget v4, p0, Lcom/dofamine/oxide/CompanionPanels;->ink:I

    invoke-direct {p0, v2, v3, v4}, Lcom/dofamine/oxide/CompanionPanels;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v2, Ljava/text/SimpleDateFormat;

    const-string v3, "dd.MM.yyyy HH:mm"

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v3, Ljava/util/Date;

    iget-wide v4, p3, Lcom/dofamine/oxide/ProfileStore$Entry;->modified:J

    invoke-direct {v3, v4, v5}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v2, v3}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v2

    iget v3, p0, Lcom/dofamine/oxide/CompanionPanels;->muted:I

    invoke-direct {p0, v2, v1, v3}, Lcom/dofamine/oxide/CompanionPanels;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 61
    const-string v1, "\u041f\u0440\u0438\u043c\u0435\u043d\u0438\u0442\u044c"

    const-string v2, "Apply"

    invoke-direct {p0, v1, v2}, Lcom/dofamine/oxide/CompanionPanels;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0, p3}, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda2;-><init>(Lcom/dofamine/oxide/CompanionPanels;Lcom/dofamine/oxide/ProfileStore$Entry;)V

    invoke-direct {p0, v0, v1, v2}, Lcom/dofamine/oxide/CompanionPanels;->button(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;

    .line 62
    const-string v1, "\u042d\u043a\u0441\u043f\u043e\u0440\u0442\u0438\u0440\u043e\u0432\u0430\u0442\u044c"

    const-string v2, "Export"

    invoke-direct {p0, v1, v2}, Lcom/dofamine/oxide/CompanionPanels;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda3;

    invoke-direct {v2, p0, p3}, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda3;-><init>(Lcom/dofamine/oxide/CompanionPanels;Lcom/dofamine/oxide/ProfileStore$Entry;)V

    invoke-direct {p0, v0, v1, v2}, Lcom/dofamine/oxide/CompanionPanels;->button(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;

    .line 63
    const-string v1, "\u0423\u0434\u0430\u043b\u0438\u0442\u044c \u043f\u0440\u043e\u0444\u0438\u043b\u044c"

    const-string v2, "Delete profile"

    invoke-direct {p0, v1, v2}, Lcom/dofamine/oxide/CompanionPanels;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda4;

    invoke-direct {v2, p0, p3}, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda4;-><init>(Lcom/dofamine/oxide/CompanionPanels;Lcom/dofamine/oxide/ProfileStore$Entry;)V

    invoke-direct {p0, v0, v1, v2}, Lcom/dofamine/oxide/CompanionPanels;->button(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;

    .line 64
    goto/16 :goto_20

    :cond_cb
    return-void
.end method

.method synthetic lambda$profiles$4$com-dofamine-oxide-CompanionPanels(Lcom/dofamine/oxide/ProfileStore$Entry;)V
    .registers 3

    .line 61
    new-instance v0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda16;

    invoke-direct {v0, p0, p1}, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda16;-><init>(Lcom/dofamine/oxide/CompanionPanels;Lcom/dofamine/oxide/ProfileStore$Entry;)V

    new-instance p1, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda17;

    invoke-direct {p1, p0}, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda17;-><init>(Lcom/dofamine/oxide/CompanionPanels;)V

    invoke-direct {p0, v0, p1}, Lcom/dofamine/oxide/CompanionPanels;->run(Lcom/dofamine/oxide/CompanionPanels$Work;Lcom/dofamine/oxide/CompanionPanels$Done;)V

    return-void
.end method

.method synthetic lambda$profiles$5$com-dofamine-oxide-CompanionPanels(Lcom/dofamine/oxide/ProfileStore$Entry;)Ljava/lang/String;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 61
    iget-object p1, p1, Lcom/dofamine/oxide/ProfileStore$Entry;->config:[B

    invoke-direct {p0, p1}, Lcom/dofamine/oxide/CompanionPanels;->apply([B)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method synthetic lambda$profiles$6$com-dofamine-oxide-CompanionPanels(Lcom/dofamine/oxide/ProfileStore$Entry;)V
    .registers 2

    .line 62
    invoke-direct {p0, p1}, Lcom/dofamine/oxide/CompanionPanels;->export(Lcom/dofamine/oxide/ProfileStore$Entry;)V

    return-void
.end method

.method synthetic lambda$profiles$7$com-dofamine-oxide-CompanionPanels(Lcom/dofamine/oxide/ProfileStore$Entry;)V
    .registers 5

    .line 63
    invoke-direct {p0}, Lcom/dofamine/oxide/CompanionPanels;->builder()Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "\u0423\u0434\u0430\u043b\u0438\u0442\u044c \u043f\u0440\u043e\u0444\u0438\u043b\u044c?"

    const-string v2, "Delete profile?"

    invoke-direct {p0, v1, v2}, Lcom/dofamine/oxide/CompanionPanels;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    iget-object v1, p1, Lcom/dofamine/oxide/ProfileStore$Entry;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "\u0423\u0434\u0430\u043b\u0438\u0442\u044c"

    const-string v2, "Delete"

    invoke-direct {p0, v1, v2}, Lcom/dofamine/oxide/CompanionPanels;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda31;

    invoke-direct {v2, p0, p1}, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda31;-><init>(Lcom/dofamine/oxide/CompanionPanels;Lcom/dofamine/oxide/ProfileStore$Entry;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string v0, "\u041e\u0442\u043c\u0435\u043d\u0430"

    const-string v1, "Cancel"

    invoke-direct {p0, v0, v1}, Lcom/dofamine/oxide/CompanionPanels;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method synthetic lambda$profiles$8$com-dofamine-oxide-CompanionPanels(Lcom/dofamine/oxide/ProfileStore$Entry;Landroid/content/DialogInterface;I)V
    .registers 4

    .line 63
    new-instance p2, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda0;

    invoke-direct {p2, p0, p1}, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda0;-><init>(Lcom/dofamine/oxide/CompanionPanels;Lcom/dofamine/oxide/ProfileStore$Entry;)V

    new-instance p1, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda1;

    invoke-direct {p1, p0}, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda1;-><init>(Lcom/dofamine/oxide/CompanionPanels;)V

    invoke-direct {p0, p2, p1}, Lcom/dofamine/oxide/CompanionPanels;->run(Lcom/dofamine/oxide/CompanionPanels$Work;Lcom/dofamine/oxide/CompanionPanels$Done;)V

    return-void
.end method

.method synthetic lambda$profiles$9$com-dofamine-oxide-CompanionPanels(Lcom/dofamine/oxide/ProfileStore$Entry;)Ljava/lang/Boolean;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 63
    invoke-direct {p0}, Lcom/dofamine/oxide/CompanionPanels;->store()Lcom/dofamine/oxide/ProfileStore;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/dofamine/oxide/ProfileStore;->delete(Lcom/dofamine/oxide/ProfileStore$Entry;)V

    const/4 p1, 0x1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method synthetic lambda$run$0$com-dofamine-oxide-CompanionPanels(Lcom/dofamine/oxide/CompanionPanels$Work;ILcom/dofamine/oxide/CompanionPanels$Done;)V
    .registers 12

    .line 42
    const/4 v1, 0x0

    :try_start_1
    invoke-interface {p1}, Lcom/dofamine/oxide/CompanionPanels$Work;->run()Ljava/lang/Object;

    move-result-object p1
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_5} :catch_8

    move-object v7, p1

    move-object v5, v1

    goto :goto_c

    :catch_8
    move-exception v0

    move-object p1, v0

    move-object v5, p1

    move-object v7, v1

    :goto_c
    iget-object p1, p0, Lcom/dofamine/oxide/CompanionPanels;->main:Landroid/os/Handler;

    new-instance v2, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda26;

    move-object v3, p0

    move v4, p2

    move-object v6, p3

    invoke-direct/range {v2 .. v7}, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda26;-><init>(Lcom/dofamine/oxide/CompanionPanels;ILjava/lang/Exception;Lcom/dofamine/oxide/CompanionPanels$Done;Ljava/lang/Object;)V

    invoke-virtual {p1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$run$1$com-dofamine-oxide-CompanionPanels(ILjava/lang/Exception;Lcom/dofamine/oxide/CompanionPanels$Done;Ljava/lang/Object;)V
    .registers 6

    .line 42
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/dofamine/oxide/CompanionPanels;->busy:Z

    invoke-direct {p0}, Lcom/dofamine/oxide/CompanionPanels;->alive()Z

    move-result v0

    if-eqz v0, :cond_46

    iget v0, p0, Lcom/dofamine/oxide/CompanionPanels;->epoch:I

    if-eq p1, v0, :cond_e

    goto :goto_46

    :cond_e
    if-nez p2, :cond_16

    :try_start_10
    invoke-interface {p3, p4}, Lcom/dofamine/oxide/CompanionPanels$Done;->accept(Ljava/lang/Object;)V

    goto :goto_46

    :catch_14
    move-exception p1

    goto :goto_17

    :cond_16
    throw p2
    :try_end_17
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_17} :catch_14

    :goto_17
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0432\u044b\u043f\u043e\u043b\u043d\u0438\u0442\u044c: "

    const-string p4, "Could not complete: "

    invoke-direct {p0, p3, p4}, Lcom/dofamine/oxide/CompanionPanels;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p3

    if-nez p3, :cond_37

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    goto :goto_3b

    :cond_37
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    :goto_3b
    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/dofamine/oxide/CompanionPanels;->toast(Ljava/lang/String;)V

    :cond_46
    :goto_46
    return-void
.end method

.method synthetic lambda$window$0$com-dofamine-oxide-CompanionPanels(Landroid/content/DialogInterface;)V
    .registers 3

    .line 41
    iget-object v0, p0, Lcom/dofamine/oxide/CompanionPanels;->panel:Landroid/app/Dialog;

    if-ne v0, p1, :cond_d

    iget p1, p0, Lcom/dofamine/oxide/CompanionPanels;->epoch:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/dofamine/oxide/CompanionPanels;->epoch:I

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/dofamine/oxide/CompanionPanels;->panel:Landroid/app/Dialog;

    :cond_d
    return-void
.end method

.method permissionResult([I)V
    .registers 3

    .line 105
    array-length v0, p1

    if-lez v0, :cond_c

    const/4 v0, 0x0

    aget p1, p1, v0

    if-nez p1, :cond_c

    invoke-direct {p0}, Lcom/dofamine/oxide/CompanionPanels;->history()V

    goto :goto_17

    :cond_c
    const-string p1, "\u041d\u0435\u0442 \u0434\u043e\u0441\u0442\u0443\u043f\u0430 \u043a \u0437\u0430\u043f\u0438\u0441\u044f\u043c"

    const-string v0, "Recording access denied"

    invoke-direct {p0, p1, v0}, Lcom/dofamine/oxide/CompanionPanels;->t(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/dofamine/oxide/CompanionPanels;->toast(Ljava/lang/String;)V

    :goto_17
    return-void
.end method

.method show(Ljava/lang/String;)V
    .registers 3

    .line 52
    invoke-direct {p0}, Lcom/dofamine/oxide/CompanionPanels;->alive()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    :cond_7
    const-string v0, "profiles"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_13

    invoke-direct {p0}, Lcom/dofamine/oxide/CompanionPanels;->profiles()V

    goto :goto_2a

    :cond_13
    const-string v0, "layout"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1f

    invoke-direct {p0}, Lcom/dofamine/oxide/CompanionPanels;->layout()V

    goto :goto_2a

    :cond_1f
    const-string v0, "history"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2a

    invoke-direct {p0}, Lcom/dofamine/oxide/CompanionPanels;->history()V

    :cond_2a
    :goto_2a
    return-void
.end method

###### Class com.dofamine.oxide.CompanionPanels.AnonymousClass1 (com.dofamine.oxide.CompanionPanels$1)
.class Lcom/dofamine/oxide/CompanionPanels$1;
.super Ljava/lang/Object;
.source "CompanionPanels.java"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/dofamine/oxide/CompanionPanels;->slider(Landroid/widget/LinearLayout;Ljava/lang/String;IIILcom/dofamine/oxide/CompanionPanels$Changed;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/dofamine/oxide/CompanionPanels;

.field final synthetic val$changed:Lcom/dofamine/oxide/CompanionPanels$Changed;

.field final synthetic val$label:Landroid/widget/TextView;

.field final synthetic val$low:I

.field final synthetic val$title:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/dofamine/oxide/CompanionPanels;ILandroid/widget/TextView;Ljava/lang/String;Lcom/dofamine/oxide/CompanionPanels$Changed;)V
    .registers 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 78
    iput p2, p0, Lcom/dofamine/oxide/CompanionPanels$1;->val$low:I

    iput-object p3, p0, Lcom/dofamine/oxide/CompanionPanels$1;->val$label:Landroid/widget/TextView;

    iput-object p4, p0, Lcom/dofamine/oxide/CompanionPanels$1;->val$title:Ljava/lang/String;

    iput-object p5, p0, Lcom/dofamine/oxide/CompanionPanels$1;->val$changed:Lcom/dofamine/oxide/CompanionPanels$Changed;

    iput-object p1, p0, Lcom/dofamine/oxide/CompanionPanels$1;->this$0:Lcom/dofamine/oxide/CompanionPanels;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .registers 5

    .line 78
    iget p1, p0, Lcom/dofamine/oxide/CompanionPanels$1;->val$low:I

    add-int/2addr p2, p1

    iget-object p1, p0, Lcom/dofamine/oxide/CompanionPanels$1;->val$label:Landroid/widget/TextView;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p0, Lcom/dofamine/oxide/CompanionPanels$1;->val$title:Ljava/lang/String;

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v0, "  "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p1, p0, Lcom/dofamine/oxide/CompanionPanels$1;->val$changed:Lcom/dofamine/oxide/CompanionPanels$Changed;

    invoke-interface {p1, p2}, Lcom/dofamine/oxide/CompanionPanels$Changed;->set(I)V

    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .registers 2

    .line 78
    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .registers 2

    .line 78
    return-void
.end method

###### Class com.dofamine.oxide.CompanionPanels.Changed (com.dofamine.oxide.CompanionPanels$Changed)
.class interface abstract Lcom/dofamine/oxide/CompanionPanels$Changed;
.super Ljava/lang/Object;
.source "CompanionPanels.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/dofamine/oxide/CompanionPanels;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x60a
    name = "Changed"
.end annotation


# virtual methods
.method public abstract set(I)V
.end method

###### Class com.dofamine.oxide.CompanionPanels.Command (com.dofamine.oxide.CompanionPanels$Command)
.class interface abstract Lcom/dofamine/oxide/CompanionPanels$Command;
.super Ljava/lang/Object;
.source "CompanionPanels.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/dofamine/oxide/CompanionPanels;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x608
    name = "Command"
.end annotation


# virtual methods
.method public abstract run(Ljava/lang/String;)Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation
.end method

###### Class com.dofamine.oxide.CompanionPanels.Done (com.dofamine.oxide.CompanionPanels$Done)
.class interface abstract Lcom/dofamine/oxide/CompanionPanels$Done;
.super Ljava/lang/Object;
.source "CompanionPanels.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/dofamine/oxide/CompanionPanels;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x608
    name = "Done"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# virtual methods
.method public abstract accept(Ljava/lang/Object;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation
.end method

###### Class com.dofamine.oxide.CompanionPanels.LayoutPreview (com.dofamine.oxide.CompanionPanels$LayoutPreview)
.class final Lcom/dofamine/oxide/CompanionPanels$LayoutPreview;
.super Landroid/view/View;
.source "CompanionPanels.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/dofamine/oxide/CompanionPanels;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "LayoutPreview"
.end annotation


# instance fields
.field private final colors:[I

.field private final doc:Lcom/dofamine/oxide/ConfigDocument;

.field private final p:Landroid/graphics/Paint;


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/dofamine/oxide/ConfigDocument;)V
    .registers 5

    .line 90
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 89
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/dofamine/oxide/CompanionPanels$LayoutPreview;->p:Landroid/graphics/Paint;

    const/16 v0, 0xc

    new-array v0, v0, [I

    fill-array-data v0, :array_26

    iput-object v0, p0, Lcom/dofamine/oxide/CompanionPanels$LayoutPreview;->colors:[I

    .line 90
    iput-object p2, p0, Lcom/dofamine/oxide/CompanionPanels$LayoutPreview;->doc:Lcom/dofamine/oxide/ConfigDocument;

    iget-object p2, p0, Lcom/dofamine/oxide/CompanionPanels$LayoutPreview;->p:Landroid/graphics/Paint;

    invoke-static {p1}, Lcom/dofamine/oxide/BrandFonts;->regular(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const-string p1, "Menu layout preview"

    invoke-virtual {p0, p1}, Lcom/dofamine/oxide/CompanionPanels$LayoutPreview;->setContentDescription(Ljava/lang/CharSequence;)V

    return-void

    nop

    :array_26
    .array-data 4
        -0x1fd9d5
        -0x91e1
        -0x45df
        -0x5919d5
        -0xd1339f
        -0xe5405f
        -0xde3313
        -0xbf7a01
        -0x91a60b
        -0x4cb21a
        -0xab24d
        -0x21211a
    .end array-data
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 29

    .line 91
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-super/range {p0 .. p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    invoke-virtual {v0}, Lcom/dofamine/oxide/CompanionPanels$LayoutPreview;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    invoke-virtual {v1, v2, v2}, Landroid/graphics/Canvas;->scale(FF)V

    invoke-virtual {v0}, Lcom/dofamine/oxide/CompanionPanels$LayoutPreview;->getWidth()I

    move-result v3

    int-to-float v3, v3

    div-float v4, v3, v2

    invoke-virtual {v0}, Lcom/dofamine/oxide/CompanionPanels$LayoutPreview;->getHeight()I

    move-result v3

    int-to-float v3, v3

    div-float v5, v3, v2

    iget-object v2, v0, Lcom/dofamine/oxide/CompanionPanels$LayoutPreview;->p:Landroid/graphics/Paint;

    const v3, -0xeeeae3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v7, 0x41a00000    # 20.0f

    iget-object v8, v0, Lcom/dofamine/oxide/CompanionPanels$LayoutPreview;->p:Landroid/graphics/Paint;

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/high16 v6, 0x41a00000    # 20.0f

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    iget-object v1, v0, Lcom/dofamine/oxide/CompanionPanels$LayoutPreview;->doc:Lcom/dofamine/oxide/ConfigDocument;

    const-string v2, "menu_scale"

    const/16 v9, 0x64

    invoke-virtual {v1, v2, v9}, Lcom/dofamine/oxide/ConfigDocument;->number(Ljava/lang/String;I)I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x42c80000    # 100.0f

    div-float/2addr v1, v2

    const v3, 0x3f8ccccd    # 1.1f

    invoke-static {v3, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    const v3, 0x3f333333    # 0.7f

    invoke-static {v3, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    const v3, 0x3f70a3d7    # 0.94f

    mul-float/2addr v3, v4

    const v6, 0x3f3851ec    # 0.72f

    mul-float/2addr v6, v4

    mul-float/2addr v6, v1

    invoke-static {v3, v6}, Ljava/lang/Math;->min(FF)F

    move-result v10

    const v3, 0x3f6b851f    # 0.92f

    mul-float/2addr v3, v5

    const v6, 0x3f4ccccd    # 0.8f

    mul-float/2addr v6, v5

    mul-float/2addr v6, v1

    invoke-static {v3, v6}, Ljava/lang/Math;->min(FF)F

    move-result v11

    sub-float/2addr v4, v10

    iget-object v1, v0, Lcom/dofamine/oxide/CompanionPanels$LayoutPreview;->doc:Lcom/dofamine/oxide/ConfigDocument;

    const-string v3, "menu_x"

    const/16 v6, 0x32

    invoke-virtual {v1, v3, v6}, Lcom/dofamine/oxide/ConfigDocument;->number(Ljava/lang/String;I)I

    move-result v1

    invoke-static {v9, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    const/4 v12, 0x0

    invoke-static {v12, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v4, v1

    div-float/2addr v4, v2

    sub-float/2addr v5, v11

    iget-object v1, v0, Lcom/dofamine/oxide/CompanionPanels$LayoutPreview;->doc:Lcom/dofamine/oxide/ConfigDocument;

    const-string v3, "menu_y"

    invoke-virtual {v1, v3, v6}, Lcom/dofamine/oxide/ConfigDocument;->number(Ljava/lang/String;I)I

    move-result v1

    invoke-static {v9, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v12, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v5, v1

    div-float v3, v5, v2

    iget-object v1, v0, Lcom/dofamine/oxide/CompanionPanels$LayoutPreview;->doc:Lcom/dofamine/oxide/ConfigDocument;

    const-string v2, "menu_opacity"

    invoke-virtual {v1, v2, v9}, Lcom/dofamine/oxide/ConfigDocument;->number(Ljava/lang/String;I)I

    move-result v1

    const/16 v2, 0xff

    mul-int/2addr v1, v2

    div-int/2addr v1, v9

    invoke-static {v2, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    const/16 v2, 0x80

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v13

    iget-object v1, v0, Lcom/dofamine/oxide/CompanionPanels$LayoutPreview;->p:Landroid/graphics/Paint;

    const/16 v2, 0x26

    const/16 v5, 0x30

    const/16 v6, 0x24

    invoke-static {v13, v6, v2, v5}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    move v2, v4

    add-float v4, v2, v10

    add-float v5, v3, v11

    const/high16 v7, 0x41400000    # 12.0f

    iget-object v8, v0, Lcom/dofamine/oxide/CompanionPanels$LayoutPreview;->p:Landroid/graphics/Paint;

    const/high16 v6, 0x41400000    # 12.0f

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    move v14, v2

    move v15, v3

    move/from16 v16, v4

    move/from16 v17, v5

    iget-object v1, v0, Lcom/dofamine/oxide/CompanionPanels$LayoutPreview;->p:Landroid/graphics/Paint;

    iget-object v2, v0, Lcom/dofamine/oxide/CompanionPanels$LayoutPreview;->colors:[I

    iget-object v3, v0, Lcom/dofamine/oxide/CompanionPanels$LayoutPreview;->doc:Lcom/dofamine/oxide/ConfigDocument;

    const-string v4, "menu_theme"

    invoke-virtual {v3, v4, v12}, Lcom/dofamine/oxide/ConfigDocument;->number(Ljava/lang/String;I)I

    move-result v3

    const/16 v5, 0xb

    invoke-static {v5, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-static {v12, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    aget v2, v2, v3

    const v18, 0xffffff

    and-int v2, v2, v18

    shl-int/lit8 v19, v13, 0x18

    or-int v2, v2, v19

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v1, 0x41000000    # 8.0f

    add-float v2, v14, v1

    add-float v3, v15, v1

    sub-float v1, v16, v1

    const/high16 v20, 0x41b80000    # 23.0f

    move v6, v5

    add-float v5, v15, v20

    const/high16 v7, 0x40a00000    # 5.0f

    iget-object v8, v0, Lcom/dofamine/oxide/CompanionPanels$LayoutPreview;->p:Landroid/graphics/Paint;

    move/from16 v21, v6

    const/high16 v6, 0x40a00000    # 5.0f

    move-object/from16 v23, v4

    move v4, v1

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    move/from16 v21, v2

    move/from16 v24, v4

    iget-object v2, v0, Lcom/dofamine/oxide/CompanionPanels$LayoutPreview;->p:Landroid/graphics/Paint;

    invoke-virtual {v0}, Lcom/dofamine/oxide/CompanionPanels$LayoutPreview;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v3

    iget v3, v3, Landroid/content/res/Configuration;->fontScale:F

    const/high16 v4, 0x41300000    # 11.0f

    mul-float/2addr v3, v4

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object v2, v0, Lcom/dofamine/oxide/CompanionPanels$LayoutPreview;->p:Landroid/graphics/Paint;

    const/16 v3, 0xf5

    const/16 v4, 0xfa

    invoke-static {v13, v3, v3, v4}, Landroid/graphics/Color;->argb(IIII)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v25, 0x41600000    # 14.0f

    add-float v4, v14, v25

    const/high16 v2, 0x41a00000    # 20.0f

    add-float v3, v15, v2

    iget-object v2, v0, Lcom/dofamine/oxide/CompanionPanels$LayoutPreview;->p:Landroid/graphics/Paint;

    const-string v5, "Dofamine \u00b7 Oxide"

    invoke-virtual {v1, v5, v4, v3, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    move v2, v12

    :goto_146
    const/4 v3, 0x3

    if-ge v2, v3, :cond_1b7

    iget-object v3, v0, Lcom/dofamine/oxide/CompanionPanels$LayoutPreview;->p:Landroid/graphics/Paint;

    const/16 v4, 0x68

    const/16 v5, 0x7d

    invoke-static {v13, v9, v4, v5}, Landroid/graphics/Color;->argb(IIII)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v3, 0x42140000    # 37.0f

    add-float/2addr v3, v15

    int-to-float v4, v2

    const/high16 v5, 0x42800000    # 64.0f

    sub-float v5, v11, v5

    mul-float/2addr v4, v5

    const/high16 v5, 0x40400000    # 3.0f

    div-float/2addr v4, v5

    add-float/2addr v3, v4

    const/high16 v4, 0x41400000    # 12.0f

    add-float/2addr v4, v14

    const v5, 0x3edc28f6    # 0.43f

    mul-float/2addr v5, v10

    add-float/2addr v5, v14

    const/high16 v6, 0x40c00000    # 6.0f

    add-float/2addr v6, v3

    const/high16 v7, 0x40400000    # 3.0f

    iget-object v8, v0, Lcom/dofamine/oxide/CompanionPanels$LayoutPreview;->p:Landroid/graphics/Paint;

    move/from16 v26, v2

    move v2, v4

    move v4, v5

    move v5, v6

    const/high16 v6, 0x40400000    # 3.0f

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    iget-object v1, v0, Lcom/dofamine/oxide/CompanionPanels$LayoutPreview;->p:Landroid/graphics/Paint;

    iget-object v2, v0, Lcom/dofamine/oxide/CompanionPanels$LayoutPreview;->colors:[I

    iget-object v4, v0, Lcom/dofamine/oxide/CompanionPanels$LayoutPreview;->doc:Lcom/dofamine/oxide/ConfigDocument;

    move-object/from16 v5, v23

    invoke-virtual {v4, v5, v12}, Lcom/dofamine/oxide/ConfigDocument;->number(Ljava/lang/String;I)I

    move-result v4

    const/16 v6, 0xb

    invoke-static {v6, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    invoke-static {v12, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    aget v2, v2, v4

    and-int v2, v2, v18

    or-int v2, v2, v19

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    const v1, 0x3f1eb852    # 0.62f

    mul-float/2addr v1, v10

    add-float v2, v14, v1

    sub-float v4, v16, v25

    const/high16 v1, 0x41100000    # 9.0f

    add-float/2addr v1, v3

    const/high16 v7, 0x40a00000    # 5.0f

    iget-object v8, v0, Lcom/dofamine/oxide/CompanionPanels$LayoutPreview;->p:Landroid/graphics/Paint;

    move/from16 v22, v6

    const/high16 v6, 0x40a00000    # 5.0f

    move v5, v1

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    add-int/lit8 v2, v26, 0x1

    goto :goto_146

    :cond_1b7
    iget-object v1, v0, Lcom/dofamine/oxide/CompanionPanels$LayoutPreview;->p:Landroid/graphics/Paint;

    const/16 v2, 0x44

    const/16 v3, 0x56

    const/16 v4, 0x40

    invoke-static {v13, v4, v2, v3}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    sub-float v3, v17, v20

    const/high16 v1, 0x40e00000    # 7.0f

    sub-float v5, v17, v1

    const/high16 v7, 0x40a00000    # 5.0f

    iget-object v8, v0, Lcom/dofamine/oxide/CompanionPanels$LayoutPreview;->p:Landroid/graphics/Paint;

    const/high16 v6, 0x40a00000    # 5.0f

    move-object/from16 v1, p1

    move/from16 v2, v21

    move/from16 v4, v24

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    return-void
.end method

###### Class com.dofamine.oxide.CompanionPanels.Work (com.dofamine.oxide.CompanionPanels$Work)
.class interface abstract Lcom/dofamine/oxide/CompanionPanels$Work;
.super Ljava/lang/Object;
.source "CompanionPanels.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/dofamine/oxide/CompanionPanels;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x608
    name = "Work"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# virtual methods
.method public abstract run()Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation
.end method

###### Class com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda0 (com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda0)
.class public final synthetic Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/dofamine/oxide/CompanionPanels$Work;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/CompanionPanels;

.field public final synthetic f$1:Lcom/dofamine/oxide/ProfileStore$Entry;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/CompanionPanels;Lcom/dofamine/oxide/ProfileStore$Entry;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda0;->f$0:Lcom/dofamine/oxide/CompanionPanels;

    iput-object p2, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda0;->f$1:Lcom/dofamine/oxide/ProfileStore$Entry;

    return-void
.end method


# virtual methods
.method public final run()Ljava/lang/Object;
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda0;->f$0:Lcom/dofamine/oxide/CompanionPanels;

    iget-object v1, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda0;->f$1:Lcom/dofamine/oxide/ProfileStore$Entry;

    invoke-virtual {v0, v1}, Lcom/dofamine/oxide/CompanionPanels;->lambda$profiles$9$com-dofamine-oxide-CompanionPanels(Lcom/dofamine/oxide/ProfileStore$Entry;)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

###### Class com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda1 (com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda1)
.class public final synthetic Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/dofamine/oxide/CompanionPanels$Done;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/CompanionPanels;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/CompanionPanels;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda1;->f$0:Lcom/dofamine/oxide/CompanionPanels;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda1;->f$0:Lcom/dofamine/oxide/CompanionPanels;

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {v0, p1}, Lcom/dofamine/oxide/CompanionPanels;->lambda$profiles$10$com-dofamine-oxide-CompanionPanels(Ljava/lang/Boolean;)V

    return-void
.end method

###### Class com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda10 (com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda10)
.class public final synthetic Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda10;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/dofamine/oxide/CompanionPanels$Work;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/CompanionPanels;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/CompanionPanels;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda10;->f$0:Lcom/dofamine/oxide/CompanionPanels;

    return-void
.end method


# virtual methods
.method public final run()Ljava/lang/Object;
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda10;->f$0:Lcom/dofamine/oxide/CompanionPanels;

    invoke-virtual {v0}, Lcom/dofamine/oxide/CompanionPanels;->lambda$history$0$com-dofamine-oxide-CompanionPanels()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

###### Class com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda11 (com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda11)
.class public final synthetic Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda11;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/dofamine/oxide/CompanionPanels$Done;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/CompanionPanels;

.field public final synthetic f$1:Landroid/widget/LinearLayout;

.field public final synthetic f$2:Landroid/widget/TextView;

.field public final synthetic f$3:I


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/CompanionPanels;Landroid/widget/LinearLayout;Landroid/widget/TextView;I)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda11;->f$0:Lcom/dofamine/oxide/CompanionPanels;

    iput-object p2, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda11;->f$1:Landroid/widget/LinearLayout;

    iput-object p3, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda11;->f$2:Landroid/widget/TextView;

    iput p4, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda11;->f$3:I

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 6

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda11;->f$0:Lcom/dofamine/oxide/CompanionPanels;

    iget-object v1, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda11;->f$1:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda11;->f$2:Landroid/widget/TextView;

    iget v3, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda11;->f$3:I

    check-cast p1, Ljava/util/List;

    invoke-virtual {v0, v1, v2, v3, p1}, Lcom/dofamine/oxide/CompanionPanels;->lambda$history$1$com-dofamine-oxide-CompanionPanels(Landroid/widget/LinearLayout;Landroid/widget/TextView;ILjava/util/List;)V

    return-void
.end method

###### Class com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda12 (com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda12)
.class public final synthetic Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda12;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/dofamine/oxide/CompanionPanels$Work;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/CompanionPanels;

.field public final synthetic f$1:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/CompanionPanels;Ljava/lang/String;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda12;->f$0:Lcom/dofamine/oxide/CompanionPanels;

    iput-object p2, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda12;->f$1:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()Ljava/lang/Object;
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda12;->f$0:Lcom/dofamine/oxide/CompanionPanels;

    iget-object v1, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda12;->f$1:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/dofamine/oxide/CompanionPanels;->lambda$nameProfile$1$com-dofamine-oxide-CompanionPanels(Ljava/lang/String;)Lcom/dofamine/oxide/ProfileStore$Entry;

    move-result-object v0

    return-object v0
.end method

###### Class com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda13 (com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda13)
.class public final synthetic Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda13;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/dofamine/oxide/CompanionPanels$Done;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/CompanionPanels;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/CompanionPanels;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda13;->f$0:Lcom/dofamine/oxide/CompanionPanels;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda13;->f$0:Lcom/dofamine/oxide/CompanionPanels;

    check-cast p1, Lcom/dofamine/oxide/ProfileStore$Entry;

    invoke-virtual {v0, p1}, Lcom/dofamine/oxide/CompanionPanels;->lambda$nameProfile$2$com-dofamine-oxide-CompanionPanels(Lcom/dofamine/oxide/ProfileStore$Entry;)V

    return-void
.end method

###### Class com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda14 (com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda14)
.class public final synthetic Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda14;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/dofamine/oxide/CompanionPanels$Work;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/CompanionPanels;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/CompanionPanels;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda14;->f$0:Lcom/dofamine/oxide/CompanionPanels;

    return-void
.end method


# virtual methods
.method public final run()Ljava/lang/Object;
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda14;->f$0:Lcom/dofamine/oxide/CompanionPanels;

    invoke-virtual {v0}, Lcom/dofamine/oxide/CompanionPanels;->lambda$layout$0$com-dofamine-oxide-CompanionPanels()Lcom/dofamine/oxide/ConfigDocument;

    move-result-object v0

    return-object v0
.end method

###### Class com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda15 (com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda15)
.class public final synthetic Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda15;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/dofamine/oxide/CompanionPanels$Done;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/CompanionPanels;

.field public final synthetic f$1:Landroid/widget/LinearLayout;

.field public final synthetic f$2:Landroid/widget/TextView;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/CompanionPanels;Landroid/widget/LinearLayout;Landroid/widget/TextView;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda15;->f$0:Lcom/dofamine/oxide/CompanionPanels;

    iput-object p2, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda15;->f$1:Landroid/widget/LinearLayout;

    iput-object p3, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda15;->f$2:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda15;->f$0:Lcom/dofamine/oxide/CompanionPanels;

    iget-object v1, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda15;->f$1:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda15;->f$2:Landroid/widget/TextView;

    check-cast p1, Lcom/dofamine/oxide/ConfigDocument;

    invoke-virtual {v0, v1, v2, p1}, Lcom/dofamine/oxide/CompanionPanels;->lambda$layout$1$com-dofamine-oxide-CompanionPanels(Landroid/widget/LinearLayout;Landroid/widget/TextView;Lcom/dofamine/oxide/ConfigDocument;)V

    return-void
.end method

###### Class com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda16 (com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda16)
.class public final synthetic Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda16;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/dofamine/oxide/CompanionPanels$Work;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/CompanionPanels;

.field public final synthetic f$1:Lcom/dofamine/oxide/ProfileStore$Entry;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/CompanionPanels;Lcom/dofamine/oxide/ProfileStore$Entry;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda16;->f$0:Lcom/dofamine/oxide/CompanionPanels;

    iput-object p2, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda16;->f$1:Lcom/dofamine/oxide/ProfileStore$Entry;

    return-void
.end method


# virtual methods
.method public final run()Ljava/lang/Object;
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda16;->f$0:Lcom/dofamine/oxide/CompanionPanels;

    iget-object v1, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda16;->f$1:Lcom/dofamine/oxide/ProfileStore$Entry;

    invoke-virtual {v0, v1}, Lcom/dofamine/oxide/CompanionPanels;->lambda$profiles$5$com-dofamine-oxide-CompanionPanels(Lcom/dofamine/oxide/ProfileStore$Entry;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda18 (com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda18)
.class public final synthetic Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda18;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/dofamine/oxide/CompanionPanels$Work;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/CompanionPanels;

.field public final synthetic f$1:Lcom/dofamine/oxide/ConfigDocument;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/CompanionPanels;Lcom/dofamine/oxide/ConfigDocument;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda18;->f$0:Lcom/dofamine/oxide/CompanionPanels;

    iput-object p2, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda18;->f$1:Lcom/dofamine/oxide/ConfigDocument;

    return-void
.end method


# virtual methods
.method public final run()Ljava/lang/Object;
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda18;->f$0:Lcom/dofamine/oxide/CompanionPanels;

    iget-object v1, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda18;->f$1:Lcom/dofamine/oxide/ConfigDocument;

    invoke-virtual {v0, v1}, Lcom/dofamine/oxide/CompanionPanels;->lambda$layout$4$com-dofamine-oxide-CompanionPanels(Lcom/dofamine/oxide/ConfigDocument;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda19 (com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda19)
.class public final synthetic Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda19;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/dofamine/oxide/CompanionPanels$Work;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/CompanionPanels;

.field public final synthetic f$1:Lcom/dofamine/oxide/ConfigDocument;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/CompanionPanels;Lcom/dofamine/oxide/ConfigDocument;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda19;->f$0:Lcom/dofamine/oxide/CompanionPanels;

    iput-object p2, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda19;->f$1:Lcom/dofamine/oxide/ConfigDocument;

    return-void
.end method


# virtual methods
.method public final run()Ljava/lang/Object;
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda19;->f$0:Lcom/dofamine/oxide/CompanionPanels;

    iget-object v1, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda19;->f$1:Lcom/dofamine/oxide/ConfigDocument;

    invoke-virtual {v0, v1}, Lcom/dofamine/oxide/CompanionPanels;->lambda$layout$6$com-dofamine-oxide-CompanionPanels(Lcom/dofamine/oxide/ConfigDocument;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda2 (com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda2)
.class public final synthetic Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/CompanionPanels;

.field public final synthetic f$1:Lcom/dofamine/oxide/ProfileStore$Entry;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/CompanionPanels;Lcom/dofamine/oxide/ProfileStore$Entry;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda2;->f$0:Lcom/dofamine/oxide/CompanionPanels;

    iput-object p2, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda2;->f$1:Lcom/dofamine/oxide/ProfileStore$Entry;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda2;->f$0:Lcom/dofamine/oxide/CompanionPanels;

    iget-object v1, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda2;->f$1:Lcom/dofamine/oxide/ProfileStore$Entry;

    invoke-virtual {v0, v1}, Lcom/dofamine/oxide/CompanionPanels;->lambda$profiles$4$com-dofamine-oxide-CompanionPanels(Lcom/dofamine/oxide/ProfileStore$Entry;)V

    return-void
.end method

###### Class com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda20 (com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda20)
.class public final synthetic Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda20;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/dofamine/oxide/CompanionPanels$Done;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/CompanionPanels;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/CompanionPanels;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda20;->f$0:Lcom/dofamine/oxide/CompanionPanels;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda20;->f$0:Lcom/dofamine/oxide/CompanionPanels;

    check-cast p1, Ljava/lang/String;

    invoke-virtual {v0, p1}, Lcom/dofamine/oxide/CompanionPanels;->lambda$layout$7$com-dofamine-oxide-CompanionPanels(Ljava/lang/String;)V

    return-void
.end method

###### Class com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda21 (com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda21)
.class public final synthetic Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda21;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Ljava/lang/Runnable;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Runnable;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda21;->f$0:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda21;->f$0:Ljava/lang/Runnable;

    invoke-static {v0, p1}, Lcom/dofamine/oxide/CompanionPanels;->lambda$button$0(Ljava/lang/Runnable;Landroid/view/View;)V

    return-void
.end method

###### Class com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda22 (com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda22)
.class public final synthetic Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda22;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/CompanionPanels;

.field public final synthetic f$1:Lcom/dofamine/oxide/VideoCatalog$Clip;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/CompanionPanels;Lcom/dofamine/oxide/VideoCatalog$Clip;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda22;->f$0:Lcom/dofamine/oxide/CompanionPanels;

    iput-object p2, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda22;->f$1:Lcom/dofamine/oxide/VideoCatalog$Clip;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda22;->f$0:Lcom/dofamine/oxide/CompanionPanels;

    iget-object v1, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda22;->f$1:Lcom/dofamine/oxide/VideoCatalog$Clip;

    invoke-virtual {v0, v1, p1, p2}, Lcom/dofamine/oxide/CompanionPanels;->lambda$history$6$com-dofamine-oxide-CompanionPanels(Lcom/dofamine/oxide/VideoCatalog$Clip;Landroid/content/DialogInterface;I)V

    return-void
.end method

###### Class com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda23 (com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda23)
.class public final synthetic Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda23;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/CompanionPanels;

.field public final synthetic f$1:Lcom/dofamine/oxide/VideoCatalog$Clip;

.field public final synthetic f$2:I

.field public final synthetic f$3:Landroid/widget/ImageView;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/CompanionPanels;Lcom/dofamine/oxide/VideoCatalog$Clip;ILandroid/widget/ImageView;)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda23;->f$0:Lcom/dofamine/oxide/CompanionPanels;

    iput-object p2, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda23;->f$1:Lcom/dofamine/oxide/VideoCatalog$Clip;

    iput p3, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda23;->f$2:I

    iput-object p4, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda23;->f$3:Landroid/widget/ImageView;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda23;->f$0:Lcom/dofamine/oxide/CompanionPanels;

    iget-object v1, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda23;->f$1:Lcom/dofamine/oxide/VideoCatalog$Clip;

    iget v2, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda23;->f$2:I

    iget-object v3, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda23;->f$3:Landroid/widget/ImageView;

    invoke-virtual {v0, v1, v2, v3}, Lcom/dofamine/oxide/CompanionPanels;->lambda$history$2$com-dofamine-oxide-CompanionPanels(Lcom/dofamine/oxide/VideoCatalog$Clip;ILandroid/widget/ImageView;)V

    return-void
.end method

###### Class com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda24 (com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda24)
.class public final synthetic Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda24;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/CompanionPanels;

.field public final synthetic f$1:Lcom/dofamine/oxide/VideoCatalog$Clip;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/CompanionPanels;Lcom/dofamine/oxide/VideoCatalog$Clip;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda24;->f$0:Lcom/dofamine/oxide/CompanionPanels;

    iput-object p2, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda24;->f$1:Lcom/dofamine/oxide/VideoCatalog$Clip;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda24;->f$0:Lcom/dofamine/oxide/CompanionPanels;

    iget-object v1, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda24;->f$1:Lcom/dofamine/oxide/VideoCatalog$Clip;

    invoke-virtual {v0, v1}, Lcom/dofamine/oxide/CompanionPanels;->lambda$history$4$com-dofamine-oxide-CompanionPanels(Lcom/dofamine/oxide/VideoCatalog$Clip;)V

    return-void
.end method

###### Class com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda25 (com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda25)
.class public final synthetic Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda25;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/CompanionPanels;

.field public final synthetic f$1:Lcom/dofamine/oxide/VideoCatalog$Clip;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/CompanionPanels;Lcom/dofamine/oxide/VideoCatalog$Clip;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda25;->f$0:Lcom/dofamine/oxide/CompanionPanels;

    iput-object p2, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda25;->f$1:Lcom/dofamine/oxide/VideoCatalog$Clip;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda25;->f$0:Lcom/dofamine/oxide/CompanionPanels;

    iget-object v1, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda25;->f$1:Lcom/dofamine/oxide/VideoCatalog$Clip;

    invoke-virtual {v0, v1}, Lcom/dofamine/oxide/CompanionPanels;->lambda$history$5$com-dofamine-oxide-CompanionPanels(Lcom/dofamine/oxide/VideoCatalog$Clip;)V

    return-void
.end method

###### Class com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda26 (com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda26)
.class public final synthetic Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda26;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/CompanionPanels;

.field public final synthetic f$1:I

.field public final synthetic f$2:Ljava/lang/Exception;

.field public final synthetic f$3:Lcom/dofamine/oxide/CompanionPanels$Done;

.field public final synthetic f$4:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/CompanionPanels;ILjava/lang/Exception;Lcom/dofamine/oxide/CompanionPanels$Done;Ljava/lang/Object;)V
    .registers 6

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda26;->f$0:Lcom/dofamine/oxide/CompanionPanels;

    iput p2, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda26;->f$1:I

    iput-object p3, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda26;->f$2:Ljava/lang/Exception;

    iput-object p4, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda26;->f$3:Lcom/dofamine/oxide/CompanionPanels$Done;

    iput-object p5, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda26;->f$4:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 6

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda26;->f$0:Lcom/dofamine/oxide/CompanionPanels;

    iget v1, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda26;->f$1:I

    iget-object v2, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda26;->f$2:Ljava/lang/Exception;

    iget-object v3, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda26;->f$3:Lcom/dofamine/oxide/CompanionPanels$Done;

    iget-object v4, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda26;->f$4:Ljava/lang/Object;

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/dofamine/oxide/CompanionPanels;->lambda$run$1$com-dofamine-oxide-CompanionPanels(ILjava/lang/Exception;Lcom/dofamine/oxide/CompanionPanels$Done;Ljava/lang/Object;)V

    return-void
.end method

###### Class com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda27 (com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda27)
.class public final synthetic Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda27;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/CompanionPanels;

.field public final synthetic f$1:Lcom/dofamine/oxide/CompanionPanels$Work;

.field public final synthetic f$2:I

.field public final synthetic f$3:Lcom/dofamine/oxide/CompanionPanels$Done;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/CompanionPanels;Lcom/dofamine/oxide/CompanionPanels$Work;ILcom/dofamine/oxide/CompanionPanels$Done;)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda27;->f$0:Lcom/dofamine/oxide/CompanionPanels;

    iput-object p2, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda27;->f$1:Lcom/dofamine/oxide/CompanionPanels$Work;

    iput p3, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda27;->f$2:I

    iput-object p4, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda27;->f$3:Lcom/dofamine/oxide/CompanionPanels$Done;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda27;->f$0:Lcom/dofamine/oxide/CompanionPanels;

    iget-object v1, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda27;->f$1:Lcom/dofamine/oxide/CompanionPanels$Work;

    iget v2, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda27;->f$2:I

    iget-object v3, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda27;->f$3:Lcom/dofamine/oxide/CompanionPanels$Done;

    invoke-virtual {v0, v1, v2, v3}, Lcom/dofamine/oxide/CompanionPanels;->lambda$run$0$com-dofamine-oxide-CompanionPanels(Lcom/dofamine/oxide/CompanionPanels$Work;ILcom/dofamine/oxide/CompanionPanels$Done;)V

    return-void
.end method

###### Class com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda28 (com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda28)
.class public final synthetic Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda28;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/dofamine/oxide/CompanionPanels$Changed;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/ConfigDocument;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Lcom/dofamine/oxide/CompanionPanels$LayoutPreview;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/ConfigDocument;Ljava/lang/String;Lcom/dofamine/oxide/CompanionPanels$LayoutPreview;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda28;->f$0:Lcom/dofamine/oxide/ConfigDocument;

    iput-object p2, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda28;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda28;->f$2:Lcom/dofamine/oxide/CompanionPanels$LayoutPreview;

    return-void
.end method


# virtual methods
.method public final set(I)V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda28;->f$0:Lcom/dofamine/oxide/ConfigDocument;

    iget-object v1, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda28;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda28;->f$2:Lcom/dofamine/oxide/CompanionPanels$LayoutPreview;

    invoke-static {v0, v1, v2, p1}, Lcom/dofamine/oxide/CompanionPanels;->lambda$layout$2(Lcom/dofamine/oxide/ConfigDocument;Ljava/lang/String;Lcom/dofamine/oxide/CompanionPanels$LayoutPreview;I)V

    return-void
.end method

###### Class com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda29 (com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda29)
.class public final synthetic Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda29;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/CompanionPanels;

.field public final synthetic f$1:Lcom/dofamine/oxide/ConfigDocument;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/CompanionPanels;Lcom/dofamine/oxide/ConfigDocument;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda29;->f$0:Lcom/dofamine/oxide/CompanionPanels;

    iput-object p2, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda29;->f$1:Lcom/dofamine/oxide/ConfigDocument;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda29;->f$0:Lcom/dofamine/oxide/CompanionPanels;

    iget-object v1, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda29;->f$1:Lcom/dofamine/oxide/ConfigDocument;

    invoke-virtual {v0, v1}, Lcom/dofamine/oxide/CompanionPanels;->lambda$layout$3$com-dofamine-oxide-CompanionPanels(Lcom/dofamine/oxide/ConfigDocument;)V

    return-void
.end method

###### Class com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda3 (com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda3)
.class public final synthetic Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/CompanionPanels;

.field public final synthetic f$1:Lcom/dofamine/oxide/ProfileStore$Entry;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/CompanionPanels;Lcom/dofamine/oxide/ProfileStore$Entry;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda3;->f$0:Lcom/dofamine/oxide/CompanionPanels;

    iput-object p2, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda3;->f$1:Lcom/dofamine/oxide/ProfileStore$Entry;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda3;->f$0:Lcom/dofamine/oxide/CompanionPanels;

    iget-object v1, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda3;->f$1:Lcom/dofamine/oxide/ProfileStore$Entry;

    invoke-virtual {v0, v1}, Lcom/dofamine/oxide/CompanionPanels;->lambda$profiles$6$com-dofamine-oxide-CompanionPanels(Lcom/dofamine/oxide/ProfileStore$Entry;)V

    return-void
.end method

###### Class com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda30 (com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda30)
.class public final synthetic Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda30;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/CompanionPanels;

.field public final synthetic f$1:[Ljava/lang/String;

.field public final synthetic f$2:Lcom/dofamine/oxide/ConfigDocument;

.field public final synthetic f$3:[I


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/CompanionPanels;[Ljava/lang/String;Lcom/dofamine/oxide/ConfigDocument;[I)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda30;->f$0:Lcom/dofamine/oxide/CompanionPanels;

    iput-object p2, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda30;->f$1:[Ljava/lang/String;

    iput-object p3, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda30;->f$2:Lcom/dofamine/oxide/ConfigDocument;

    iput-object p4, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda30;->f$3:[I

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda30;->f$0:Lcom/dofamine/oxide/CompanionPanels;

    iget-object v1, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda30;->f$1:[Ljava/lang/String;

    iget-object v2, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda30;->f$2:Lcom/dofamine/oxide/ConfigDocument;

    iget-object v3, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda30;->f$3:[I

    invoke-virtual {v0, v1, v2, v3}, Lcom/dofamine/oxide/CompanionPanels;->lambda$layout$5$com-dofamine-oxide-CompanionPanels([Ljava/lang/String;Lcom/dofamine/oxide/ConfigDocument;[I)V

    return-void
.end method

###### Class com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda31 (com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda31)
.class public final synthetic Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda31;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/CompanionPanels;

.field public final synthetic f$1:Lcom/dofamine/oxide/ProfileStore$Entry;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/CompanionPanels;Lcom/dofamine/oxide/ProfileStore$Entry;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda31;->f$0:Lcom/dofamine/oxide/CompanionPanels;

    iput-object p2, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda31;->f$1:Lcom/dofamine/oxide/ProfileStore$Entry;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda31;->f$0:Lcom/dofamine/oxide/CompanionPanels;

    iget-object v1, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda31;->f$1:Lcom/dofamine/oxide/ProfileStore$Entry;

    invoke-virtual {v0, v1, p1, p2}, Lcom/dofamine/oxide/CompanionPanels;->lambda$profiles$8$com-dofamine-oxide-CompanionPanels(Lcom/dofamine/oxide/ProfileStore$Entry;Landroid/content/DialogInterface;I)V

    return-void
.end method

###### Class com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda32 (com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda32)
.class public final synthetic Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda32;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/CompanionPanels;

.field public final synthetic f$1:Landroid/widget/EditText;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/CompanionPanels;Landroid/widget/EditText;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda32;->f$0:Lcom/dofamine/oxide/CompanionPanels;

    iput-object p2, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda32;->f$1:Landroid/widget/EditText;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda32;->f$0:Lcom/dofamine/oxide/CompanionPanels;

    iget-object v1, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda32;->f$1:Landroid/widget/EditText;

    invoke-virtual {v0, v1, p1, p2}, Lcom/dofamine/oxide/CompanionPanels;->lambda$nameProfile$0$com-dofamine-oxide-CompanionPanels(Landroid/widget/EditText;Landroid/content/DialogInterface;I)V

    return-void
.end method

###### Class com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda33 (com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda33)
.class public final synthetic Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda33;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/CompanionPanels;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/CompanionPanels;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda33;->f$0:Lcom/dofamine/oxide/CompanionPanels;

    return-void
.end method


# virtual methods
.method public final onDismiss(Landroid/content/DialogInterface;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda33;->f$0:Lcom/dofamine/oxide/CompanionPanels;

    invoke-virtual {v0, p1}, Lcom/dofamine/oxide/CompanionPanels;->lambda$window$0$com-dofamine-oxide-CompanionPanels(Landroid/content/DialogInterface;)V

    return-void
.end method

###### Class com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda34 (com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda34)
.class public final synthetic Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda34;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/CompanionPanels;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/CompanionPanels;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda34;->f$0:Lcom/dofamine/oxide/CompanionPanels;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda34;->f$0:Lcom/dofamine/oxide/CompanionPanels;

    invoke-virtual {v0}, Lcom/dofamine/oxide/CompanionPanels;->lambda$profiles$0$com-dofamine-oxide-CompanionPanels()V

    return-void
.end method

###### Class com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda35 (com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda35)
.class public final synthetic Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda35;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/CompanionPanels;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/CompanionPanels;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda35;->f$0:Lcom/dofamine/oxide/CompanionPanels;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda35;->f$0:Lcom/dofamine/oxide/CompanionPanels;

    invoke-virtual {v0}, Lcom/dofamine/oxide/CompanionPanels;->lambda$profiles$1$com-dofamine-oxide-CompanionPanels()V

    return-void
.end method

###### Class com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda36 (com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda36)
.class public final synthetic Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda36;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/dofamine/oxide/CompanionPanels$Work;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/CompanionPanels;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/CompanionPanels;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda36;->f$0:Lcom/dofamine/oxide/CompanionPanels;

    return-void
.end method


# virtual methods
.method public final run()Ljava/lang/Object;
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda36;->f$0:Lcom/dofamine/oxide/CompanionPanels;

    invoke-virtual {v0}, Lcom/dofamine/oxide/CompanionPanels;->lambda$profiles$2$com-dofamine-oxide-CompanionPanels()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

###### Class com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda37 (com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda37)
.class public final synthetic Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda37;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/dofamine/oxide/CompanionPanels$Done;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/CompanionPanels;

.field public final synthetic f$1:Landroid/widget/LinearLayout;

.field public final synthetic f$2:Landroid/widget/TextView;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/CompanionPanels;Landroid/widget/LinearLayout;Landroid/widget/TextView;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda37;->f$0:Lcom/dofamine/oxide/CompanionPanels;

    iput-object p2, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda37;->f$1:Landroid/widget/LinearLayout;

    iput-object p3, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda37;->f$2:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda37;->f$0:Lcom/dofamine/oxide/CompanionPanels;

    iget-object v1, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda37;->f$1:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda37;->f$2:Landroid/widget/TextView;

    check-cast p1, Ljava/util/List;

    invoke-virtual {v0, v1, v2, p1}, Lcom/dofamine/oxide/CompanionPanels;->lambda$profiles$3$com-dofamine-oxide-CompanionPanels(Landroid/widget/LinearLayout;Landroid/widget/TextView;Ljava/util/List;)V

    return-void
.end method

###### Class com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda38 (com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda38)
.class public final synthetic Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda38;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/dofamine/oxide/CompanionPanels$Work;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/CompanionPanels;

.field public final synthetic f$1:Landroid/net/Uri;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/CompanionPanels;Landroid/net/Uri;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda38;->f$0:Lcom/dofamine/oxide/CompanionPanels;

    iput-object p2, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda38;->f$1:Landroid/net/Uri;

    return-void
.end method


# virtual methods
.method public final run()Ljava/lang/Object;
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda38;->f$0:Lcom/dofamine/oxide/CompanionPanels;

    iget-object v1, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda38;->f$1:Landroid/net/Uri;

    invoke-virtual {v0, v1}, Lcom/dofamine/oxide/CompanionPanels;->lambda$activityResult$0$com-dofamine-oxide-CompanionPanels(Landroid/net/Uri;)Lcom/dofamine/oxide/ProfileStore$Entry;

    move-result-object v0

    return-object v0
.end method

###### Class com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda39 (com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda39)
.class public final synthetic Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda39;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/dofamine/oxide/CompanionPanels$Done;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/CompanionPanels;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/CompanionPanels;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda39;->f$0:Lcom/dofamine/oxide/CompanionPanels;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda39;->f$0:Lcom/dofamine/oxide/CompanionPanels;

    check-cast p1, Lcom/dofamine/oxide/ProfileStore$Entry;

    invoke-virtual {v0, p1}, Lcom/dofamine/oxide/CompanionPanels;->lambda$activityResult$1$com-dofamine-oxide-CompanionPanels(Lcom/dofamine/oxide/ProfileStore$Entry;)V

    return-void
.end method

###### Class com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda4 (com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda4)
.class public final synthetic Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/CompanionPanels;

.field public final synthetic f$1:Lcom/dofamine/oxide/ProfileStore$Entry;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/CompanionPanels;Lcom/dofamine/oxide/ProfileStore$Entry;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda4;->f$0:Lcom/dofamine/oxide/CompanionPanels;

    iput-object p2, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda4;->f$1:Lcom/dofamine/oxide/ProfileStore$Entry;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda4;->f$0:Lcom/dofamine/oxide/CompanionPanels;

    iget-object v1, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda4;->f$1:Lcom/dofamine/oxide/ProfileStore$Entry;

    invoke-virtual {v0, v1}, Lcom/dofamine/oxide/CompanionPanels;->lambda$profiles$7$com-dofamine-oxide-CompanionPanels(Lcom/dofamine/oxide/ProfileStore$Entry;)V

    return-void
.end method

###### Class com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda40 (com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda40)
.class public final synthetic Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda40;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/dofamine/oxide/CompanionPanels$Work;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/CompanionPanels;

.field public final synthetic f$1:Landroid/net/Uri;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/CompanionPanels;Landroid/net/Uri;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda40;->f$0:Lcom/dofamine/oxide/CompanionPanels;

    iput-object p2, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda40;->f$1:Landroid/net/Uri;

    return-void
.end method


# virtual methods
.method public final run()Ljava/lang/Object;
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda40;->f$0:Lcom/dofamine/oxide/CompanionPanels;

    iget-object v1, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda40;->f$1:Landroid/net/Uri;

    invoke-virtual {v0, v1}, Lcom/dofamine/oxide/CompanionPanels;->lambda$activityResult$2$com-dofamine-oxide-CompanionPanels(Landroid/net/Uri;)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

###### Class com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda41 (com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda41)
.class public final synthetic Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda41;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/dofamine/oxide/CompanionPanels$Done;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/CompanionPanels;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/CompanionPanels;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda41;->f$0:Lcom/dofamine/oxide/CompanionPanels;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda41;->f$0:Lcom/dofamine/oxide/CompanionPanels;

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {v0, p1}, Lcom/dofamine/oxide/CompanionPanels;->lambda$activityResult$3$com-dofamine-oxide-CompanionPanels(Ljava/lang/Boolean;)V

    return-void
.end method

###### Class com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda5 (com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda5)
.class public final synthetic Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/CompanionPanels;

.field public final synthetic f$1:I

.field public final synthetic f$2:Landroid/graphics/Bitmap;

.field public final synthetic f$3:Landroid/widget/ImageView;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/CompanionPanels;ILandroid/graphics/Bitmap;Landroid/widget/ImageView;)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda5;->f$0:Lcom/dofamine/oxide/CompanionPanels;

    iput p2, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda5;->f$1:I

    iput-object p3, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda5;->f$2:Landroid/graphics/Bitmap;

    iput-object p4, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda5;->f$3:Landroid/widget/ImageView;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda5;->f$0:Lcom/dofamine/oxide/CompanionPanels;

    iget v1, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda5;->f$1:I

    iget-object v2, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda5;->f$2:Landroid/graphics/Bitmap;

    iget-object v3, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda5;->f$3:Landroid/widget/ImageView;

    invoke-virtual {v0, v1, v2, v3}, Lcom/dofamine/oxide/CompanionPanels;->lambda$history$3$com-dofamine-oxide-CompanionPanels(ILandroid/graphics/Bitmap;Landroid/widget/ImageView;)V

    return-void
.end method

###### Class com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda6 (com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda6)
.class public final synthetic Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/dofamine/oxide/CompanionPanels$Work;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/CompanionPanels;

.field public final synthetic f$1:Lcom/dofamine/oxide/ProfileStore$Entry;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/CompanionPanels;Lcom/dofamine/oxide/ProfileStore$Entry;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda6;->f$0:Lcom/dofamine/oxide/CompanionPanels;

    iput-object p2, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda6;->f$1:Lcom/dofamine/oxide/ProfileStore$Entry;

    return-void
.end method


# virtual methods
.method public final run()Ljava/lang/Object;
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda6;->f$0:Lcom/dofamine/oxide/CompanionPanels;

    iget-object v1, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda6;->f$1:Lcom/dofamine/oxide/ProfileStore$Entry;

    invoke-virtual {v0, v1}, Lcom/dofamine/oxide/CompanionPanels;->lambda$export$0$com-dofamine-oxide-CompanionPanels(Lcom/dofamine/oxide/ProfileStore$Entry;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda7 (com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda7)
.class public final synthetic Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/dofamine/oxide/CompanionPanels$Done;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/CompanionPanels;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/CompanionPanels;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda7;->f$0:Lcom/dofamine/oxide/CompanionPanels;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda7;->f$0:Lcom/dofamine/oxide/CompanionPanels;

    check-cast p1, Ljava/lang/String;

    invoke-virtual {v0, p1}, Lcom/dofamine/oxide/CompanionPanels;->lambda$export$1$com-dofamine-oxide-CompanionPanels(Ljava/lang/String;)V

    return-void
.end method

###### Class com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda8 (com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda8)
.class public final synthetic Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda8;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/dofamine/oxide/CompanionPanels$Work;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/CompanionPanels;

.field public final synthetic f$1:Lcom/dofamine/oxide/VideoCatalog$Clip;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/CompanionPanels;Lcom/dofamine/oxide/VideoCatalog$Clip;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda8;->f$0:Lcom/dofamine/oxide/CompanionPanels;

    iput-object p2, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda8;->f$1:Lcom/dofamine/oxide/VideoCatalog$Clip;

    return-void
.end method


# virtual methods
.method public final run()Ljava/lang/Object;
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda8;->f$0:Lcom/dofamine/oxide/CompanionPanels;

    iget-object v1, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda8;->f$1:Lcom/dofamine/oxide/VideoCatalog$Clip;

    invoke-virtual {v0, v1}, Lcom/dofamine/oxide/CompanionPanels;->lambda$history$7$com-dofamine-oxide-CompanionPanels(Lcom/dofamine/oxide/VideoCatalog$Clip;)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

###### Class com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda9 (com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda9)
.class public final synthetic Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda9;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/dofamine/oxide/CompanionPanels$Done;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/CompanionPanels;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/CompanionPanels;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda9;->f$0:Lcom/dofamine/oxide/CompanionPanels;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/CompanionPanels$$ExternalSyntheticLambda9;->f$0:Lcom/dofamine/oxide/CompanionPanels;

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {v0, p1}, Lcom/dofamine/oxide/CompanionPanels;->lambda$history$8$com-dofamine-oxide-CompanionPanels(Ljava/lang/Boolean;)V

    return-void
.end method
