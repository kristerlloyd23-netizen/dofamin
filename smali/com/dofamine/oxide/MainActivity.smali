###### Class com.dofamine.oxide.MainActivity (com.dofamine.oxide.MainActivity)
.class public final Lcom/dofamine/oxide/MainActivity;
.super Landroid/app/Activity;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/dofamine/oxide/MainActivity$Session;,
        Lcom/dofamine/oxide/MainActivity$OrbitHeader;,
        Lcom/dofamine/oxide/MainActivity$Glyph;,
        Lcom/dofamine/oxide/MainActivity$Job;,
        Lcom/dofamine/oxide/MainActivity$SnowView;
    }
.end annotation


# static fields
.field private static final CAPTURE_REQUEST:I = 0x5a0

.field private static final CHECK:I = 0x7

.field private static final DIAGNOSTICS:I = 0x3

.field private static final GAME:Ljava/lang/String; = "com.catsbit.oxidesurvivalisland"

.field private static final IMPORT:I = 0x6

.field private static final MIC_REQUEST:I = 0x5a1

.field private static final NOTIFICATION_REQUEST:I = 0x5a3

.field private static final RESET_ID:I = 0x5

.field private static final ROOT_CHECK:I = 0x4

.field private static final ROOT_DENIED:Ljava/lang/String; = "DOFAMINE_ROOT_DENIED"

.field private static final ROOT_OK:Ljava/lang/String; = "DOFAMINE_ROOT_OK"

.field private static final SESSION:Lcom/dofamine/oxide/MainActivity$Session;

.field private static final START:I = 0x1

.field private static final STOP:I = 0x2

.field private static final STORAGE_REQUEST:I = 0x5a2

.field private static final WORKER:Ljava/util/concurrent/ExecutorService;

.field private static volatile virtualResult:Ljava/lang/String;

.field private static volatile virtualWorker:Ljava/lang/Thread;


# instance fields
.field private accent:I

.field private final awaitRecording:Ljava/lang/Runnable;

.field private bg:I

.field private captureDeadline:J

.field private capturePending:Z

.field private cardColor:I

.field private companion:Lcom/dofamine/oxide/CompanionPanels;

.field private companionPending:Z

.field private control:Ljava/lang/String;

.field private dark:Z

.field private details:Landroid/widget/TextView;

.field private english:Z

.field private gameBuildPicker:Landroid/app/Dialog;

.field private idNotice:Landroid/app/Dialog;

.field private ink:I

.field private keyDraft:Ljava/lang/String;

.field private keyInput:Landroid/widget/EditText;

.field private line:I

.field private muted:I

.field private nonRootTab:Z

.field private openGame:Landroid/widget/Button;

.field private panelResumed:Z

.field private primary:I

.field private recordCompletionBase:J

.field private recordDialog:Landroid/app/Dialog;

.field private final recordHandler:Landroid/os/Handler;

.field private recordUiActive:Z

.field private final recordUiHeartbeat:Ljava/lang/Runnable;

.field private recordWaitUntil:J

.field private seenSerial:I

.field private settings:Landroid/app/Dialog;

.field private softAccent:I

.field private start:Landroid/widget/Button;

.field private status:Landroid/widget/TextView;

.field private statusDot:Landroid/widget/TextView;

.field private stop:Landroid/widget/Button;

.field private systemUiTransition:Z

.field private vipTab:Z


# direct methods
.method public static synthetic $r8$lambda$JI02bX4jUrUshrbov4IOWgfNmoE(Lcom/dofamine/oxide/MainActivity;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    invoke-direct {p0, p1}, Lcom/dofamine/oxide/MainActivity;->root(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$OG9K1fAMGN5B0vwvp1SfFGufU3c(Lcom/dofamine/oxide/MainActivity;)V
    .registers 1

    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->openChannel()V

    return-void
.end method

.method public static synthetic $r8$lambda$U_H2p1MA3iS9dPFm6kmaBvnAWGo(Lcom/dofamine/oxide/MainActivity;)V
    .registers 1

    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->openActivationChannel()V

    return-void
.end method

.method public static synthetic $r8$lambda$X0X_RXswYJOL1LDxmusfLC4HKok(Lcom/dofamine/oxide/MainActivity;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    invoke-direct {p0, p1}, Lcom/dofamine/oxide/MainActivity;->root(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$juOV2QX6AoTDAHcEaDzjIJHxA5g(Lcom/dofamine/oxide/MainActivity;)V
    .registers 1

    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->openPendingPanel()V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 27
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lcom/dofamine/oxide/MainActivity;->WORKER:Ljava/util/concurrent/ExecutorService;

    .line 30
    new-instance v0, Lcom/dofamine/oxide/MainActivity$Session;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/dofamine/oxide/MainActivity$Session;-><init>(Lcom/dofamine/oxide/MainActivity$1;)V

    sput-object v0, Lcom/dofamine/oxide/MainActivity;->SESSION:Lcom/dofamine/oxide/MainActivity$Session;

    .line 599
    const-string v0, ""

    sput-object v0, Lcom/dofamine/oxide/MainActivity;->virtualResult:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .registers 3

    .line 26
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 46
    const-string v0, ""

    iput-object v0, p0, Lcom/dofamine/oxide/MainActivity;->keyDraft:Ljava/lang/String;

    .line 48
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/dofamine/oxide/MainActivity;->systemUiTransition:Z

    .line 206
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/dofamine/oxide/MainActivity;->nonRootTab:Z

    .line 443
    new-instance v0, Lcom/dofamine/oxide/MainActivity$1;

    invoke-direct {v0, p0}, Lcom/dofamine/oxide/MainActivity$1;-><init>(Lcom/dofamine/oxide/MainActivity;)V

    iput-object v0, p0, Lcom/dofamine/oxide/MainActivity;->recordUiHeartbeat:Ljava/lang/Runnable;

    .line 448
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/dofamine/oxide/MainActivity;->recordHandler:Landroid/os/Handler;

    .line 449
    new-instance v0, Lcom/dofamine/oxide/MainActivity$2;

    invoke-direct {v0, p0}, Lcom/dofamine/oxide/MainActivity$2;-><init>(Lcom/dofamine/oxide/MainActivity;)V

    iput-object v0, p0, Lcom/dofamine/oxide/MainActivity;->awaitRecording:Ljava/lang/Runnable;

    .line 599
    return-void
.end method

.method static synthetic access$100(Lcom/dofamine/oxide/MainActivity;)V
    .registers 1

    .line 26
    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->renderSession()V

    return-void
.end method

.method static synthetic access$1000(Lcom/dofamine/oxide/MainActivity;)V
    .registers 1

    .line 26
    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->launchGame()V

    return-void
.end method

.method static synthetic access$1100(Lcom/dofamine/oxide/MainActivity;)J
    .registers 3

    .line 26
    iget-wide v0, p0, Lcom/dofamine/oxide/MainActivity;->recordCompletionBase:J

    return-wide v0
.end method

.method static synthetic access$1200(Lcom/dofamine/oxide/MainActivity;)V
    .registers 1

    .line 26
    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->showRecording()V

    return-void
.end method

.method static synthetic access$1300(Lcom/dofamine/oxide/MainActivity;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 26
    invoke-direct {p0, p1, p2}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$200(Lcom/dofamine/oxide/MainActivity;I)I
    .registers 2

    .line 26
    invoke-direct {p0, p1}, Lcom/dofamine/oxide/MainActivity;->dp(I)I

    move-result p0

    return p0
.end method

.method static synthetic access$300(Lcom/dofamine/oxide/MainActivity;)Z
    .registers 1

    .line 26
    iget-boolean p0, p0, Lcom/dofamine/oxide/MainActivity;->dark:Z

    return p0
.end method

.method static synthetic access$400(Lcom/dofamine/oxide/MainActivity;)Z
    .registers 1

    .line 26
    iget-boolean p0, p0, Lcom/dofamine/oxide/MainActivity;->capturePending:Z

    return p0
.end method

.method static synthetic access$402(Lcom/dofamine/oxide/MainActivity;Z)Z
    .registers 2

    .line 26
    iput-boolean p1, p0, Lcom/dofamine/oxide/MainActivity;->capturePending:Z

    return p1
.end method

.method static synthetic access$500(Lcom/dofamine/oxide/MainActivity;)J
    .registers 3

    .line 26
    iget-wide v0, p0, Lcom/dofamine/oxide/MainActivity;->captureDeadline:J

    return-wide v0
.end method

.method static synthetic access$600(Lcom/dofamine/oxide/MainActivity;)Z
    .registers 1

    .line 26
    iget-boolean p0, p0, Lcom/dofamine/oxide/MainActivity;->recordUiActive:Z

    return p0
.end method

.method static synthetic access$700(Lcom/dofamine/oxide/MainActivity;)Z
    .registers 1

    .line 26
    iget-boolean p0, p0, Lcom/dofamine/oxide/MainActivity;->companionPending:Z

    return p0
.end method

.method static synthetic access$800(Lcom/dofamine/oxide/MainActivity;)Landroid/os/Handler;
    .registers 1

    .line 26
    iget-object p0, p0, Lcom/dofamine/oxide/MainActivity;->recordHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$900(Lcom/dofamine/oxide/MainActivity;)J
    .registers 3

    .line 26
    iget-wide v0, p0, Lcom/dofamine/oxide/MainActivity;->recordWaitUntil:J

    return-wide v0
.end method

.method static synthetic access$902(Lcom/dofamine/oxide/MainActivity;J)J
    .registers 3

    .line 26
    iput-wide p1, p0, Lcom/dofamine/oxide/MainActivity;->recordWaitUntil:J

    return-wide p1
.end method

.method private accessFile()Ljava/io/File;
    .registers 2

    .line 71
    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->keyAccess()Lcom/dofamine/oxide/KeyAccess;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dofamine/oxide/KeyAccess;->file()Ljava/io/File;

    move-result-object v0

    return-object v0
.end method

.method private addEditionTab(Landroid/widget/LinearLayout;Ljava/lang/String;Z)V
    .registers 10

    .line 353
    const/4 v0, 0x1

    const/4 v1, 0x0

    iget-boolean v2, p0, Lcom/dofamine/oxide/MainActivity;->vipTab:Z

    if-eqz p3, :cond_7

    goto :goto_10

    :cond_7
    if-nez v2, :cond_f

    iget-boolean v2, p0, Lcom/dofamine/oxide/MainActivity;->nonRootTab:Z

    if-nez v2, :cond_f

    move v2, v0

    goto :goto_10

    :cond_f
    move v2, v1

    :goto_10
    new-instance v3, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda63;

    invoke-direct {v3, p0, p3}, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda63;-><init>(Lcom/dofamine/oxide/MainActivity;Z)V

    invoke-direct {p0, p1, p2, v2, v3}, Lcom/dofamine/oxide/MainActivity;->button(Landroid/widget/LinearLayout;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object p1

    .line 354
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v2, 0x30

    invoke-direct {p0, v2}, Lcom/dofamine/oxide/MainActivity;->dp(I)I

    move-result v2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {p2, v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 355
    const/4 v2, 0x4

    invoke-direct {p0, v2}, Lcom/dofamine/oxide/MainActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, v2}, Lcom/dofamine/oxide/MainActivity;->dp(I)I

    move-result v4

    const/16 v5, 0x8

    invoke-direct {p0, v5}, Lcom/dofamine/oxide/MainActivity;->dp(I)I

    move-result v5

    invoke-virtual {p2, v3, v1, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 356
    invoke-virtual {p1, p2}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 357
    iget-boolean p2, p0, Lcom/dofamine/oxide/MainActivity;->vipTab:Z

    if-eqz p3, :cond_40

    goto :goto_49

    :cond_40
    if-nez p2, :cond_48

    iget-boolean p2, p0, Lcom/dofamine/oxide/MainActivity;->nonRootTab:Z

    if-nez p2, :cond_48

    move p2, v0

    goto :goto_49

    :cond_48
    move p2, v1

    :goto_49
    invoke-virtual {p1, p2}, Landroid/widget/Button;->setSelected(Z)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setSingleLine(Z)V

    const/high16 p2, 0x41500000    # 13.0f

    invoke-virtual {p1, p2}, Landroid/widget/Button;->setTextSize(F)V

    invoke-direct {p0, v2}, Lcom/dofamine/oxide/MainActivity;->dp(I)I

    move-result p2

    invoke-direct {p0, v2}, Lcom/dofamine/oxide/MainActivity;->dp(I)I

    move-result p3

    invoke-virtual {p1, p2, v1, p3, v1}, Landroid/widget/Button;->setPadding(IIII)V

    .line 358
    return-void
.end method

.method private beforeSystemUi()V
    .registers 2

    .line 49
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/dofamine/oxide/MainActivity;->systemUiTransition:Z

    invoke-static {v0}, Lcom/dofamine/oxide/VirtualOverlay;->setLauncherVisible(Z)V

    return-void
.end method

.method private static blend(IIF)I
    .registers 7

    .line 64
    invoke-static {p0}, Landroid/graphics/Color;->red(I)I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x3f800000    # 1.0f

    sub-float/2addr v1, p2

    mul-float/2addr v0, v1

    invoke-static {p1}, Landroid/graphics/Color;->red(I)I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, p2

    add-float/2addr v0, v2

    float-to-int v0, v0

    invoke-static {p0}, Landroid/graphics/Color;->green(I)I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, v1

    invoke-static {p1}, Landroid/graphics/Color;->green(I)I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v3, p2

    add-float/2addr v2, v3

    float-to-int v2, v2

    invoke-static {p0}, Landroid/graphics/Color;->blue(I)I

    move-result p0

    int-to-float p0, p0

    mul-float/2addr p0, v1

    invoke-static {p1}, Landroid/graphics/Color;->blue(I)I

    move-result p1

    int-to-float p1, p1

    mul-float/2addr p1, p2

    add-float/2addr p0, p1

    float-to-int p0, p0

    invoke-static {v0, v2, p0}, Landroid/graphics/Color;->rgb(III)I

    move-result p0

    return p0
.end method

.method private button(Landroid/widget/LinearLayout;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/Button;
    .registers 9

    .line 165
    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    const/4 p2, 0x0

    invoke-virtual {v0, p2}, Landroid/widget/Button;->setAllCaps(Z)V

    const/high16 v1, 0x41800000    # 16.0f

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTextSize(F)V

    invoke-static {p0}, Lcom/dofamine/oxide/BrandFonts;->bold(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTypeface(Landroid/graphics/Typeface;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setStateListAnimator(Landroid/animation/StateListAnimator;)V

    invoke-virtual {v0, p2}, Landroid/widget/Button;->setMinHeight(I)V

    invoke-virtual {v0, p2}, Landroid/widget/Button;->setMinimumHeight(I)V

    const/16 v1, 0x10

    invoke-direct {p0, v1}, Lcom/dofamine/oxide/MainActivity;->dp(I)I

    move-result v2

    invoke-direct {p0, v1}, Lcom/dofamine/oxide/MainActivity;->dp(I)I

    move-result v1

    invoke-virtual {v0, v2, p2, v1, p2}, Landroid/widget/Button;->setPadding(IIII)V

    if-eqz p3, :cond_34

    iget v1, p0, Lcom/dofamine/oxide/MainActivity;->primary:I

    goto :goto_36

    :cond_34
    iget v1, p0, Lcom/dofamine/oxide/MainActivity;->cardColor:I

    :goto_36
    const/4 v2, -0x1

    if-eqz p3, :cond_3b

    move v3, v2

    goto :goto_3d

    :cond_3b
    iget v3, p0, Lcom/dofamine/oxide/MainActivity;->ink:I

    :goto_3d
    if-eqz p3, :cond_40

    goto :goto_42

    :cond_40
    iget p2, p0, Lcom/dofamine/oxide/MainActivity;->line:I

    :goto_42
    invoke-direct {p0, v0, v1, v3, p2}, Lcom/dofamine/oxide/MainActivity;->styleButton(Landroid/widget/Button;III)V

    const/16 p2, 0x38

    invoke-direct {p0, p2}, Lcom/dofamine/oxide/MainActivity;->dp(I)I

    move-result p2

    const/16 p3, 0xc

    invoke-direct {p0, v2, p2, p3}, Lcom/dofamine/oxide/MainActivity;->lp(III)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p2

    invoke-virtual {p1, v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance p1, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda14;

    invoke-direct {p1, p0, p4}, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda14;-><init>(Lcom/dofamine/oxide/MainActivity;Landroid/view/View$OnClickListener;)V

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method private card(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;
    .registers 7

    .line 161
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v1, 0x14

    invoke-direct {p0, v1}, Lcom/dofamine/oxide/MainActivity;->dp(I)I

    move-result v2

    invoke-direct {p0, v1}, Lcom/dofamine/oxide/MainActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, v1}, Lcom/dofamine/oxide/MainActivity;->dp(I)I

    move-result v4

    invoke-direct {p0, v1}, Lcom/dofamine/oxide/MainActivity;->dp(I)I

    move-result v1

    invoke-virtual {v0, v2, v3, v4, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    iget v1, p0, Lcom/dofamine/oxide/MainActivity;->cardColor:I

    iget v2, p0, Lcom/dofamine/oxide/MainActivity;->accent:I

    iget-boolean v3, p0, Lcom/dofamine/oxide/MainActivity;->dark:Z

    if-eqz v3, :cond_2a

    const v3, 0x3dcccccd    # 0.1f

    goto :goto_2d

    :cond_2a
    const v3, 0x3d23d70a    # 0.04f

    :goto_2d
    invoke-static {v1, v2, v3}, Lcom/dofamine/oxide/MainActivity;->blend(IIF)I

    move-result v1

    iget v2, p0, Lcom/dofamine/oxide/MainActivity;->cardColor:I

    iget v3, p0, Lcom/dofamine/oxide/MainActivity;->line:I

    const/16 v4, 0x18

    invoke-direct {p0, v1, v2, v4, v3}, Lcom/dofamine/oxide/MainActivity;->gradient(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    .line 162
    iget-boolean v2, p0, Lcom/dofamine/oxide/MainActivity;->dark:Z

    if-eqz v2, :cond_44

    const/16 v2, 0xda

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setAlpha(I)V

    .line 163
    :cond_44
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {p0, v1, v2, v4}, Lcom/dofamine/oxide/MainActivity;->lp(III)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private centered(Landroid/widget/LinearLayout;Landroid/view/View;I)V
    .registers 5

    .line 85
    const/4 v0, -0x2

    invoke-direct {p0, v0, v0, p3}, Lcom/dofamine/oxide/MainActivity;->lp(III)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p3

    const/4 v0, 0x1

    iput v0, p3, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    invoke-virtual {p1, p2, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private choose(Ljava/lang/String;[Ljava/lang/String;ILjava/util/function/IntConsumer;)V
    .registers 6

    .line 395
    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->dialogBuilder()Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda66;

    invoke-direct {v0, p0, p4}, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda66;-><init>(Lcom/dofamine/oxide/MainActivity;Ljava/util/function/IntConsumer;)V

    invoke-virtual {p1, p2, p3, v0}, Landroid/app/AlertDialog$Builder;->setSingleChoiceItems([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string p2, "\u041e\u0442\u043c\u0435\u043d\u0430"

    const-string p3, "Cancel"

    invoke-direct {p0, p2, p3}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const/4 p3, 0x0

    invoke-virtual {p1, p2, p3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog;->show()V

    invoke-direct {p0, p1}, Lcom/dofamine/oxide/MainActivity;->polishDialog(Landroid/app/AlertDialog;)V

    return-void
.end method

.method private continueRecordingRequest()V
    .registers 6

    .line 479
    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->hasAccess()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_be

    sget-object v0, Lcom/dofamine/oxide/ScreenRecordService;->SESSION:Lcom/dofamine/oxide/RecordingSession;

    invoke-virtual {v0}, Lcom/dofamine/oxide/RecordingSession;->busy()Z

    move-result v0

    if-eqz v0, :cond_11

    goto/16 :goto_be

    .line 480
    :cond_11
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1d

    if-ge v0, v2, :cond_2c

    const-string v0, "android.permission.WRITE_EXTERNAL_STORAGE"

    invoke-virtual {p0, v0}, Lcom/dofamine/oxide/MainActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v2

    if-eqz v2, :cond_2c

    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->beforeSystemUi()V

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x5a2

    invoke-virtual {p0, v0, v1}, Lcom/dofamine/oxide/MainActivity;->requestPermissions([Ljava/lang/String;I)V

    return-void

    .line 481
    :cond_2c
    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->recordingPrefs()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v2, "mic"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_4d

    const-string v0, "android.permission.RECORD_AUDIO"

    invoke-virtual {p0, v0}, Lcom/dofamine/oxide/MainActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v2

    if-eqz v2, :cond_4d

    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->beforeSystemUi()V

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x5a1

    invoke-virtual {p0, v0, v1}, Lcom/dofamine/oxide/MainActivity;->requestPermissions([Ljava/lang/String;I)V

    return-void

    .line 482
    :cond_4d
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x21

    const/4 v3, 0x1

    if-lt v0, v2, :cond_84

    const-string v0, "android.permission.POST_NOTIFICATIONS"

    invoke-virtual {p0, v0}, Lcom/dofamine/oxide/MainActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v2

    if-eqz v2, :cond_84

    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->recordingPrefs()Landroid/content/SharedPreferences;

    move-result-object v2

    const-string v4, "notification_asked"

    invoke-interface {v2, v4, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-nez v2, :cond_84

    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->recordingPrefs()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1, v4, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->beforeSystemUi()V

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x5a3

    invoke-virtual {p0, v0, v1}, Lcom/dofamine/oxide/MainActivity;->requestPermissions([Ljava/lang/String;I)V

    return-void

    .line 483
    :cond_84
    const-string v0, "media_projection"

    invoke-virtual {p0, v0}, Lcom/dofamine/oxide/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/projection/MediaProjectionManager;

    .line 484
    :try_start_8c
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x22

    if-lt v2, v4, :cond_9b

    invoke-static {}, Landroid/media/projection/MediaProjectionConfig;->createConfigForDefaultDisplay()Landroid/media/projection/MediaProjectionConfig;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/media/projection/MediaProjectionManager;->createScreenCaptureIntent(Landroid/media/projection/MediaProjectionConfig;)Landroid/content/Intent;

    move-result-object v0

    goto :goto_9f

    :cond_9b
    invoke-virtual {v0}, Landroid/media/projection/MediaProjectionManager;->createScreenCaptureIntent()Landroid/content/Intent;

    move-result-object v0

    :goto_9f
    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->beforeSystemUi()V

    const/16 v2, 0x5a0

    invoke-virtual {p0, v0, v2}, Lcom/dofamine/oxide/MainActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_a7
    .catch Ljava/lang/RuntimeException; {:try_start_8c .. :try_end_a7} :catch_a8

    goto :goto_bd

    :catch_a8
    move-exception v0

    iput-boolean v1, p0, Lcom/dofamine/oxide/MainActivity;->capturePending:Z

    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->syncRecordUi()V

    const-string v0, "\u0417\u0430\u043f\u0438\u0441\u044c \u044d\u043a\u0440\u0430\u043d\u0430 \u043d\u0435\u0434\u043e\u0441\u0442\u0443\u043f\u043d\u0430"

    const-string v1, "Screen capture unavailable"

    invoke-direct {p0, v0, v1}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 485
    :goto_bd
    return-void

    .line 479
    :cond_be
    :goto_be
    iput-boolean v1, p0, Lcom/dofamine/oxide/MainActivity;->capturePending:Z

    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->syncRecordUi()V

    return-void
.end method

.method private copy(Ljava/lang/String;)V
    .registers 4

    .line 393
    const-string v0, "clipboard"

    invoke-virtual {p0, v0}, Lcom/dofamine/oxide/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ClipboardManager;

    if-eqz v0, :cond_23

    const-string v1, "Dofamine diagnostics"

    invoke-static {v1, p1}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    const-string p1, "\u0421\u043a\u043e\u043f\u0438\u0440\u043e\u0432\u0430\u043d\u043e"

    const-string v0, "Copied"

    invoke-direct {p0, p1, v0}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :cond_23
    return-void
.end method

.method private dialogBuilder()Landroid/app/AlertDialog$Builder;
    .registers 4

    .line 391
    new-instance v0, Landroid/app/AlertDialog$Builder;

    new-instance v1, Landroid/view/ContextThemeWrapper;

    iget-boolean v2, p0, Lcom/dofamine/oxide/MainActivity;->dark:Z

    if-eqz v2, :cond_c

    const v2, 0x1030226

    goto :goto_f

    :cond_c
    const v2, 0x103023a

    :goto_f
    invoke-direct {v1, p0, v2}, Landroid/view/ContextThemeWrapper;-><init>(Landroid/content/Context;I)V

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    return-object v0
.end method

.method private dp(I)I
    .registers 3

    .line 52
    int-to-float p1, p1

    invoke-virtual {p0}, Lcom/dofamine/oxide/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private footer(Landroid/widget/LinearLayout;)V
    .registers 7

    .line 360
    const/16 v0, 0x18

    invoke-direct {p0, p1, v0}, Lcom/dofamine/oxide/MainActivity;->space(Landroid/widget/LinearLayout;I)V

    .line 361
    const-string v0, "\u041a\u0430\u043d\u0430\u043b Telegram"

    const-string v1, "Telegram channel"

    invoke-direct {p0, v0, v1}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda54;

    invoke-direct {v1, p0}, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda54;-><init>(Lcom/dofamine/oxide/MainActivity;)V

    const/4 v2, 0x0

    invoke-direct {p0, p1, v0, v2, v1}, Lcom/dofamine/oxide/MainActivity;->button(Landroid/widget/LinearLayout;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v0

    .line 362
    new-instance v1, Lcom/dofamine/oxide/MainActivity$Glyph;

    iget v2, p0, Lcom/dofamine/oxide/MainActivity;->accent:I

    const/16 v3, 0x12

    const-string v4, "telegram"

    invoke-direct {v1, p0, v4, v2, v3}, Lcom/dofamine/oxide/MainActivity$Glyph;-><init>(Lcom/dofamine/oxide/MainActivity;Ljava/lang/String;II)V

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2, v2, v2}, Landroid/widget/Button;->setCompoundDrawablesWithIntrinsicBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 363
    const/16 v1, 0xa

    invoke-direct {p0, v1}, Lcom/dofamine/oxide/MainActivity;->dp(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setCompoundDrawablePadding(I)V

    .line 364
    const/16 v0, 0xb

    iget v1, p0, Lcom/dofamine/oxide/MainActivity;->muted:I

    const-string v2, "0.185 \u00b7 Dofamine Oxide"

    invoke-direct {p0, v2, v0, v1}, Lcom/dofamine/oxide/MainActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v0

    .line 365
    const/16 v1, 0xc

    invoke-direct {p0, p1, v0, v1}, Lcom/dofamine/oxide/MainActivity;->centered(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 366
    return-void
.end method

.method private gradient(IIII)Landroid/graphics/drawable/GradientDrawable;
    .registers 7

    .line 77
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    sget-object v1, Landroid/graphics/drawable/GradientDrawable$Orientation;->TL_BR:Landroid/graphics/drawable/GradientDrawable$Orientation;

    filled-new-array {p1, p2}, [I

    move-result-object p1

    invoke-direct {v0, v1, p1}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    .line 78
    invoke-direct {p0, p3}, Lcom/dofamine/oxide/MainActivity;->dp(I)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 79
    if-eqz p4, :cond_1d

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lcom/dofamine/oxide/MainActivity;->dp(I)I

    move-result p1

    invoke-virtual {v0, p1, p4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 80
    :cond_1d
    return-object v0
.end method

.method private handlePanelIntent(Landroid/content/Intent;Z)Z
    .registers 6

    .line 398
    const-string p2, "recorder_action"

    invoke-virtual {p1, p2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "config"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_28

    const-string v1, "profiles"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_28

    const-string v1, "layout"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_28

    const-string v1, "history"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_28

    return v2

    :cond_28
    invoke-virtual {p1, p2}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V

    const-string p1, "navigation"

    invoke-virtual {p0, p1, v2}, Lcom/dofamine/oxide/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "pending_panel"

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    invoke-virtual {p0}, Lcom/dofamine/oxide/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    new-instance p2, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda90;

    invoke-direct {p2, p0}, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda90;-><init>(Lcom/dofamine/oxide/MainActivity;)V

    invoke-virtual {p1, p2}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    const/4 p1, 0x1

    return p1
.end method

.method private hasAccess()Z
    .registers 2

    .line 72
    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->keyAccess()Lcom/dofamine/oxide/KeyAccess;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dofamine/oxide/KeyAccess;->hasAccess()Z

    move-result v0

    return v0
.end method

.method private icon(Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;
    .registers 9

    .line 160
    new-instance v0, Landroid/widget/ImageView;

    invoke-direct {v0, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    new-instance v1, Lcom/dofamine/oxide/MainActivity$Glyph;

    iget v2, p0, Lcom/dofamine/oxide/MainActivity;->ink:I

    const/16 v3, 0x14

    invoke-direct {v1, p0, p1, v2, v3}, Lcom/dofamine/oxide/MainActivity$Glyph;-><init>(Lcom/dofamine/oxide/MainActivity;Ljava/lang/String;II)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    const/16 p1, 0xc

    invoke-direct {p0, p1}, Lcom/dofamine/oxide/MainActivity;->dp(I)I

    move-result v1

    invoke-direct {p0, p1}, Lcom/dofamine/oxide/MainActivity;->dp(I)I

    move-result v2

    invoke-direct {p0, p1}, Lcom/dofamine/oxide/MainActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, p1}, Lcom/dofamine/oxide/MainActivity;->dp(I)I

    move-result p1

    invoke-virtual {v0, v1, v2, v3, p1}, Landroid/widget/ImageView;->setPadding(IIII)V

    new-instance p1, Landroid/graphics/drawable/RippleDrawable;

    iget v1, p0, Lcom/dofamine/oxide/MainActivity;->cardColor:I

    iget v2, p0, Lcom/dofamine/oxide/MainActivity;->ink:I

    const v3, 0x3df5c28f    # 0.12f

    invoke-static {v1, v2, v3}, Lcom/dofamine/oxide/MainActivity;->blend(IIF)I

    move-result v1

    invoke-static {v1}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v1

    iget v2, p0, Lcom/dofamine/oxide/MainActivity;->cardColor:I

    const/16 v3, 0xe

    iget v4, p0, Lcom/dofamine/oxide/MainActivity;->line:I

    invoke-direct {p0, v2, v3, v4}, Lcom/dofamine/oxide/MainActivity;->surface(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    const/4 v3, 0x0

    invoke-direct {p1, v1, v2, v3}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v0, p2}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setFocusable(Z)V

    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/16 p2, 0x2c

    invoke-direct {p0, p2}, Lcom/dofamine/oxide/MainActivity;->dp(I)I

    move-result v1

    invoke-direct {p0, p2}, Lcom/dofamine/oxide/MainActivity;->dp(I)I

    move-result p2

    invoke-direct {p1, v1, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v0, p3}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method private initializeIdPrompt()V
    .registers 4

    .line 323
    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "initial_id_prompt_seen"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1f

    .line 324
    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->hasAccess()Z

    move-result v2

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 325
    :cond_1f
    return-void
.end method

.method private keyAccess()Lcom/dofamine/oxide/KeyAccess;
    .registers 2

    .line 70
    new-instance v0, Lcom/dofamine/oxide/KeyAccess;

    invoke-direct {v0, p0}, Lcom/dofamine/oxide/KeyAccess;-><init>(Landroid/content/Context;)V

    return-object v0
.end method

.method static synthetic lambda$page$0(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .registers 6

    .line 105
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_1f

    invoke-static {}, Landroid/view/WindowInsets$Type;->systemBars()I

    move-result v0

    invoke-static {}, Landroid/view/WindowInsets$Type;->displayCutout()I

    move-result v1

    or-int/2addr v0, v1

    invoke-virtual {p1, v0}, Landroid/view/WindowInsets;->getInsets(I)Landroid/graphics/Insets;

    move-result-object v0

    iget v1, v0, Landroid/graphics/Insets;->left:I

    iget v2, v0, Landroid/graphics/Insets;->top:I

    iget v3, v0, Landroid/graphics/Insets;->right:I

    iget v0, v0, Landroid/graphics/Insets;->bottom:I

    invoke-virtual {p0, v1, v2, v3, v0}, Landroid/view/View;->setPadding(IIII)V

    return-object p1

    :cond_1f
    invoke-virtual {p1}, Landroid/view/WindowInsets;->getSystemWindowInsetLeft()I

    move-result v0

    invoke-virtual {p1}, Landroid/view/WindowInsets;->getSystemWindowInsetTop()I

    move-result v1

    invoke-virtual {p1}, Landroid/view/WindowInsets;->getSystemWindowInsetRight()I

    move-result v2

    invoke-virtual {p1}, Landroid/view/WindowInsets;->getSystemWindowInsetBottom()I

    move-result v3

    invoke-virtual {p0, v0, v1, v2, v3}, Landroid/view/View;->setPadding(IIII)V

    invoke-virtual {p1}, Landroid/view/WindowInsets;->consumeSystemWindowInsets()Landroid/view/WindowInsets;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$showDetails$1(Landroid/app/AlertDialog;Landroid/content/DialogInterface;)V
    .registers 2

    .line 392
    const p1, 0x102000b

    invoke-virtual {p0, p1}, Landroid/app/AlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/widget/TextView;

    if-eqz p0, :cond_f

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    :cond_f
    return-void
.end method

.method static synthetic lambda$showInstalledImports$1([ZLandroid/content/DialogInterface;IZ)V
    .registers 4

    .line 303
    aput-boolean p3, p0, p2

    return-void
.end method

.method static synthetic lambda$showInstalledImports$5(Ljava/util/ArrayList;)Ljava/lang/String;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 310
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 311
    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v1, 0x0

    :goto_a
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_38

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 312
    :try_start_16
    invoke-static {v2}, Lcom/dofamine/oxide/InstalledApps;->importPackage(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_1d
    .catch Ljava/lang/Exception; {:try_start_16 .. :try_end_1d} :catch_1e

    .line 313
    goto :goto_32

    :catch_1e
    move-exception v3

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, ": "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v3}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 314
    :goto_32
    const-string v2, "\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 315
    goto :goto_a

    .line 316
    :cond_38
    const-string p0, "\n\u0412 \u0430\u043a\u043a\u0430\u0443\u043d\u0442\u044b \u043d\u0443\u0436\u043d\u043e \u0432\u043e\u0439\u0442\u0438 \u0432\u043d\u0443\u0442\u0440\u0438 \u0432\u0438\u0440\u0442\u0443\u0430\u043b\u043a\u0438."

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 317
    if-gtz v1, :cond_44

    .line 318
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 317
    :cond_44
    new-instance p0, Ljava/io/IOException;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static synthetic lambda$showKeyScreen$1(Ljava/lang/Runnable;Landroid/view/View;)V
    .registers 2

    .line 181
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$showKeyScreen$2(Ljava/lang/Runnable;Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .registers 4

    .line 181
    const/4 p1, 0x6

    if-ne p2, p1, :cond_8

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method static synthetic lambda$showRecording$4(Landroid/content/SharedPreferences;Landroid/widget/CompoundButton;Z)V
    .registers 3

    .line 470
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "mic"

    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method static synthetic lambda$showVipActivation$4(Landroid/widget/TextView;Ljava/lang/Exception;Landroid/app/AlertDialog;)V
    .registers 3

    .line 199
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p0, -0x1

    invoke-virtual {p2, p0}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object p0

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Landroid/widget/Button;->setEnabled(Z)V

    return-void
.end method

.method private launchGame()V
    .registers 3

    .line 368
    iget-boolean v0, p0, Lcom/dofamine/oxide/MainActivity;->nonRootTab:Z

    if-eqz v0, :cond_e

    new-instance v0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda70;

    invoke-direct {v0}, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda70;-><init>()V

    const/4 v1, 0x1

    invoke-direct {p0, v1, v0}, Lcom/dofamine/oxide/MainActivity;->runTask(ILcom/dofamine/oxide/MainActivity$Job;)V

    return-void

    .line 369
    :cond_e
    invoke-virtual {p0}, Lcom/dofamine/oxide/MainActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const-string v1, "com.catsbit.oxidesurvivalisland"

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 370
    if-nez v0, :cond_26

    const-string v0, "Oxide \u043d\u0435 \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d\u0430."

    const-string v1, "Oxide is not installed."

    invoke-direct {p0, v0, v1}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/dofamine/oxide/MainActivity;->localError(Ljava/lang/String;)V

    return-void

    .line 371
    :cond_26
    const/4 v1, 0x0

    :try_start_27
    iput-boolean v1, p0, Lcom/dofamine/oxide/MainActivity;->systemUiTransition:Z

    invoke-static {v1}, Lcom/dofamine/oxide/VirtualOverlay;->setLauncherVisible(Z)V

    invoke-virtual {p0, v0}, Lcom/dofamine/oxide/MainActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_2f
    .catch Ljava/lang/RuntimeException; {:try_start_27 .. :try_end_2f} :catch_30

    goto :goto_38

    :catch_30
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/RuntimeException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/dofamine/oxide/MainActivity;->localError(Ljava/lang/String;)V

    .line 372
    :goto_38
    return-void
.end method

.method private localError(Ljava/lang/String;)V
    .registers 5

    .line 377
    sget-object v0, Lcom/dofamine/oxide/MainActivity;->SESSION:Lcom/dofamine/oxide/MainActivity$Session;

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/dofamine/oxide/MainActivity;->SESSION:Lcom/dofamine/oxide/MainActivity$Session;

    iget-boolean v1, v1, Lcom/dofamine/oxide/MainActivity$Session;->busy:Z

    if-nez v1, :cond_1c

    sget-object v1, Lcom/dofamine/oxide/MainActivity;->SESSION:Lcom/dofamine/oxide/MainActivity$Session;

    const/4 v2, 0x1

    iput-boolean v2, v1, Lcom/dofamine/oxide/MainActivity$Session;->failed:Z

    sget-object v1, Lcom/dofamine/oxide/MainActivity;->SESSION:Lcom/dofamine/oxide/MainActivity$Session;

    if-nez p1, :cond_1a

    const-string p1, "\u041d\u0435\u0438\u0437\u0432\u0435\u0441\u0442\u043d\u0430\u044f \u043e\u0448\u0438\u0431\u043a\u0430"

    const-string v2, "Unknown error"

    invoke-direct {p0, p1, v2}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :cond_1a
    iput-object p1, v1, Lcom/dofamine/oxide/MainActivity$Session;->detail:Ljava/lang/String;

    :cond_1c
    monitor-exit v0
    :try_end_1d
    .catchall {:try_start_3 .. :try_end_1d} :catchall_21

    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->renderSession()V

    return-void

    :catchall_21
    move-exception p1

    :try_start_22
    monitor-exit v0
    :try_end_23
    .catchall {:try_start_22 .. :try_end_23} :catchall_21

    throw p1
.end method

.method private lp(III)Landroid/widget/LinearLayout$LayoutParams;
    .registers 5

    .line 83
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, p1, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-direct {p0, p3}, Lcom/dofamine/oxide/MainActivity;->dp(I)I

    move-result p1

    iput p1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    return-object v0
.end method

.method private maybeOfferInitialIdReset()Z
    .registers 6

    .line 327
    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->hasAccess()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_77

    invoke-virtual {p0}, Lcom/dofamine/oxide/MainActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_77

    invoke-virtual {p0}, Lcom/dofamine/oxide/MainActivity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_77

    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v2, "initial_id_prompt_seen"

    const/4 v3, 0x1

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_21

    goto :goto_77

    .line 328
    :cond_21
    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity;->idNotice:Landroid/app/Dialog;

    if-eqz v0, :cond_2e

    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity;->idNotice:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_2e

    return v3

    .line 329
    :cond_2e
    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->dialogBuilder()Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v2, "\u041f\u0435\u0440\u0432\u044b\u0439 \u0437\u0430\u043f\u0443\u0441\u043a"

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 330
    const-string v2, "\u0425\u043e\u0442\u0438\u0442\u0435 \u043e\u0431\u043d\u043e\u0432\u0438\u0442\u044c \u0438\u0434\u0435\u043d\u0442\u0438\u0444\u0438\u043a\u0430\u0442\u043e\u0440 Oxide? \u0412\u044b\u0431\u0435\u0440\u0438\u0442\u0435 \u0440\u0435\u0436\u0438\u043c. \u041f\u043e\u0441\u043b\u0435 \u0441\u0431\u0440\u043e\u0441\u0430 \u0432 Non Root \u043d\u0443\u0436\u043d\u043e \u043f\u0435\u0440\u0435\u0437\u0430\u043f\u0443\u0441\u0442\u0438\u0442\u044c \u0441\u043e\u0444\u0442, \u0432 Root \u2014 \u043f\u0435\u0440\u0435\u0437\u0430\u0433\u0440\u0443\u0437\u0438\u0442\u044c \u0442\u0435\u043b\u0435\u0444\u043e\u043d."

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v2, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda16;

    invoke-direct {v2, p0}, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda16;-><init>(Lcom/dofamine/oxide/MainActivity;)V

    .line 331
    const-string v4, "Non Root"

    invoke-virtual {v0, v4, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v2, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda17;

    invoke-direct {v2, p0}, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda17;-><init>(Lcom/dofamine/oxide/MainActivity;)V

    .line 332
    const-string v4, "Root"

    invoke-virtual {v0, v4, v2}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v2, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda18;

    invoke-direct {v2, p0}, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda18;-><init>(Lcom/dofamine/oxide/MainActivity;)V

    .line 333
    const-string v4, "\u041f\u043e\u0437\u0436\u0435"

    invoke-virtual {v0, v4, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    .line 334
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->setCanceledOnTouchOutside(Z)V

    new-instance v1, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda19;

    invoke-direct {v1, p0}, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda19;-><init>(Lcom/dofamine/oxide/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)V

    iput-object v0, p0, Lcom/dofamine/oxide/MainActivity;->idNotice:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    invoke-direct {p0, v0}, Lcom/dofamine/oxide/MainActivity;->polishDialog(Landroid/app/AlertDialog;)V

    return v3

    .line 327
    :cond_77
    :goto_77
    return v1
.end method

.method private nativePath(Ljava/io/File;Z)Ljava/lang/String;
    .registers 11

    .line 615
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    .line 616
    sget v0, Landroid/system/OsConstants;->O_RDONLY:I

    sget v1, Landroid/system/OsConstants;->O_CLOEXEC:I

    or-int/2addr v0, v1

    sget v1, Landroid/system/OsConstants;->O_NOFOLLOW:I

    or-int/2addr v0, v1

    .line 619
    const/4 v1, 0x0

    :try_start_d
    invoke-static {p1, v0, v1}, Landroid/system/Os;->open(Ljava/lang/String;II)Ljava/io/FileDescriptor;

    move-result-object v0
    :try_end_11
    .catch Ljava/io/IOException; {:try_start_d .. :try_end_11} :catch_9c
    .catch Landroid/system/ErrnoException; {:try_start_d .. :try_end_11} :catch_9a

    .line 620
    :try_start_11
    invoke-static {v0}, Landroid/os/ParcelFileDescriptor;->dup(Ljava/io/FileDescriptor;)Landroid/os/ParcelFileDescriptor;

    move-result-object v1
    :try_end_15
    .catchall {:try_start_11 .. :try_end_15} :catchall_95

    .line 621
    :try_start_15
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "/proc/self/fd/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v1}, Landroid/os/ParcelFileDescriptor;->getFd()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/system/Os;->readlink(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 622
    const-string v3, "/"

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_80

    const-string v3, " (deleted)"

    invoke-virtual {v2, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_41

    goto :goto_80

    .line 623
    :cond_41
    invoke-static {v0}, Landroid/system/Os;->fstat(Ljava/io/FileDescriptor;)Landroid/system/StructStat;

    move-result-object v3

    .line 624
    if-eqz p2, :cond_50

    iget p2, v3, Landroid/system/StructStat;->st_mode:I

    invoke-static {p2}, Landroid/system/OsConstants;->S_ISDIR(I)Z

    move-result p2

    if-nez p2, :cond_61

    goto :goto_58

    :cond_50
    iget p2, v3, Landroid/system/StructStat;->st_mode:I

    invoke-static {p2}, Landroid/system/OsConstants;->S_ISREG(I)Z

    move-result p2
    :try_end_56
    .catchall {:try_start_15 .. :try_end_56} :catchall_89

    if-nez p2, :cond_61

    .line 627
    :goto_58
    if-eqz v1, :cond_5d

    :try_start_5a
    invoke-virtual {v1}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_5d
    .catchall {:try_start_5a .. :try_end_5d} :catchall_95

    :cond_5d
    :try_start_5d
    invoke-static {v0}, Landroid/system/Os;->close(Ljava/io/FileDescriptor;)V
    :try_end_60
    .catch Ljava/io/IOException; {:try_start_5d .. :try_end_60} :catch_9c
    .catch Landroid/system/ErrnoException; {:try_start_5d .. :try_end_60} :catch_9a

    .line 624
    return-object p1

    .line 625
    :cond_61
    :try_start_61
    invoke-static {v2}, Landroid/system/Os;->lstat(Ljava/lang/String;)Landroid/system/StructStat;

    move-result-object p2

    .line 626
    iget-wide v4, v3, Landroid/system/StructStat;->st_dev:J

    iget-wide v6, p2, Landroid/system/StructStat;->st_dev:J

    cmp-long v4, v4, v6

    if-nez v4, :cond_76

    iget-wide v3, v3, Landroid/system/StructStat;->st_ino:J

    iget-wide v5, p2, Landroid/system/StructStat;->st_ino:J
    :try_end_71
    .catchall {:try_start_61 .. :try_end_71} :catchall_89

    cmp-long p2, v3, v5

    if-nez p2, :cond_76

    goto :goto_77

    :cond_76
    move-object v2, p1

    .line 627
    :goto_77
    if-eqz v1, :cond_7c

    :try_start_79
    invoke-virtual {v1}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_7c
    .catchall {:try_start_79 .. :try_end_7c} :catchall_95

    :cond_7c
    :try_start_7c
    invoke-static {v0}, Landroid/system/Os;->close(Ljava/io/FileDescriptor;)V
    :try_end_7f
    .catch Ljava/io/IOException; {:try_start_7c .. :try_end_7f} :catch_9c
    .catch Landroid/system/ErrnoException; {:try_start_7c .. :try_end_7f} :catch_9a

    .line 626
    return-object v2

    .line 627
    :cond_80
    :goto_80
    if-eqz v1, :cond_85

    :try_start_82
    invoke-virtual {v1}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_85
    .catchall {:try_start_82 .. :try_end_85} :catchall_95

    :cond_85
    :try_start_85
    invoke-static {v0}, Landroid/system/Os;->close(Ljava/io/FileDescriptor;)V
    :try_end_88
    .catch Ljava/io/IOException; {:try_start_85 .. :try_end_88} :catch_9c
    .catch Landroid/system/ErrnoException; {:try_start_85 .. :try_end_88} :catch_9a

    .line 622
    return-object p1

    .line 620
    :catchall_89
    move-exception p2

    if-eqz v1, :cond_94

    :try_start_8c
    invoke-virtual {v1}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_8f
    .catchall {:try_start_8c .. :try_end_8f} :catchall_90

    goto :goto_94

    :catchall_90
    move-exception v1

    :try_start_91
    invoke-virtual {p2, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_94
    :goto_94
    throw p2
    :try_end_95
    .catchall {:try_start_91 .. :try_end_95} :catchall_95

    .line 627
    :catchall_95
    move-exception p2

    :try_start_96
    invoke-static {v0}, Landroid/system/Os;->close(Ljava/io/FileDescriptor;)V

    throw p2
    :try_end_9a
    .catch Ljava/io/IOException; {:try_start_96 .. :try_end_9a} :catch_9c
    .catch Landroid/system/ErrnoException; {:try_start_96 .. :try_end_9a} :catch_9a

    .line 628
    :catch_9a
    move-exception p2

    goto :goto_9d

    :catch_9c
    move-exception p2

    :goto_9d
    return-object p1
.end method

.method private openActivationChannel()V
    .registers 3

    .line 374
    invoke-virtual {p0}, Lcom/dofamine/oxide/MainActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_28

    invoke-virtual {p0}, Lcom/dofamine/oxide/MainActivity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_28

    :cond_d
    :try_start_d
    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->keyAccess()Lcom/dofamine/oxide/KeyAccess;

    move-result-object v0

    new-instance v1, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda71;

    invoke-direct {v1, p0}, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda71;-><init>(Lcom/dofamine/oxide/MainActivity;)V

    invoke-virtual {v0, v1}, Lcom/dofamine/oxide/KeyAccess;->openChannelOnce(Ljava/lang/Runnable;)Z
    :try_end_19
    .catch Ljava/io/IOException; {:try_start_d .. :try_end_19} :catch_1c
    .catch Ljava/lang/RuntimeException; {:try_start_d .. :try_end_19} :catch_1a

    goto :goto_28

    :catch_1a
    move-exception v0

    goto :goto_1d

    :catch_1c
    move-exception v0

    :goto_1d
    const-string v0, "\u041a\u043b\u044e\u0447 \u043f\u0440\u0438\u043d\u044f\u0442. \u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u043e\u0442\u043a\u0440\u044b\u0442\u044c \u043a\u0430\u043d\u0430\u043b \u2014 \u043d\u0430\u0436\u043c\u0438 \u00ab\u0421\u043e\u043e\u0431\u0449\u0435\u0441\u0442\u0432\u043e\u00bb."

    const-string v1, "Key accepted. Could not open the channel \u2014 tap Community."

    invoke-direct {p0, v0, v1}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/dofamine/oxide/MainActivity;->localError(Ljava/lang/String;)V

    :cond_28
    :goto_28
    return-void
.end method

.method private openChannel()V
    .registers 4

    .line 376
    new-instance v0, Landroid/content/Intent;

    const-string v1, "https://t.me/fyxod_cpp"

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const-string v2, "android.intent.action.VIEW"

    invoke-direct {v0, v2, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-direct {p0, v0}, Lcom/dofamine/oxide/MainActivity;->openOutside(Landroid/content/Intent;)V

    return-void
.end method

.method private openChannelSafely()V
    .registers 3

    .line 375
    :try_start_0
    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->openChannel()V
    :try_end_3
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_3} :catch_4

    goto :goto_10

    :catch_4
    move-exception v0

    const-string v0, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u043e\u0442\u043a\u0440\u044b\u0442\u044c \u0441\u043e\u043e\u0431\u0449\u0435\u0441\u0442\u0432\u043e."

    const-string v1, "Could not open community."

    invoke-direct {p0, v0, v1}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/dofamine/oxide/MainActivity;->localError(Ljava/lang/String;)V

    :goto_10
    return-void
.end method

.method private openOutside(Landroid/content/Intent;)V
    .registers 2

    .line 50
    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->beforeSystemUi()V

    invoke-virtual {p0, p1}, Lcom/dofamine/oxide/MainActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method private openPendingPanel()V
    .registers 5

    .line 399
    iget-boolean v0, p0, Lcom/dofamine/oxide/MainActivity;->panelResumed:Z

    if-eqz v0, :cond_72

    invoke-virtual {p0}, Lcom/dofamine/oxide/MainActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_72

    invoke-virtual {p0}, Lcom/dofamine/oxide/MainActivity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_72

    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->hasAccess()Z

    move-result v0

    if-nez v0, :cond_17

    goto :goto_72

    :cond_17
    const-string v0, "navigation"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/dofamine/oxide/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, ""

    const-string v2, "pending_panel"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_2d

    return-void

    :cond_2d
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    const-string v0, "config"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_44

    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->showRecording()V

    goto :goto_72

    :cond_44
    const-string v0, "profiles"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5c

    const-string v0, "layout"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5c

    const-string v0, "history"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_72

    :cond_5c
    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity;->settings:Landroid/app/Dialog;

    if-eqz v0, :cond_68

    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity;->settings:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-nez v0, :cond_6b

    :cond_68
    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->showSettings()V

    :cond_6b
    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->tools()Lcom/dofamine/oxide/CompanionPanels;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/dofamine/oxide/CompanionPanels;->show(Ljava/lang/String;)V

    :cond_72
    :goto_72
    return-void
.end method

.method private page(Z)Landroid/widget/LinearLayout;
    .registers 11

    .line 96
    iget-object p1, p0, Lcom/dofamine/oxide/MainActivity;->keyInput:Landroid/widget/EditText;

    if-eqz p1, :cond_10

    iget-object p1, p0, Lcom/dofamine/oxide/MainActivity;->keyInput:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/dofamine/oxide/MainActivity;->keyDraft:Ljava/lang/String;

    :cond_10
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/dofamine/oxide/MainActivity;->keyInput:Landroid/widget/EditText;

    iput-object p1, p0, Lcom/dofamine/oxide/MainActivity;->status:Landroid/widget/TextView;

    iput-object p1, p0, Lcom/dofamine/oxide/MainActivity;->statusDot:Landroid/widget/TextView;

    iput-object p1, p0, Lcom/dofamine/oxide/MainActivity;->details:Landroid/widget/TextView;

    iput-object p1, p0, Lcom/dofamine/oxide/MainActivity;->openGame:Landroid/widget/Button;

    iput-object p1, p0, Lcom/dofamine/oxide/MainActivity;->stop:Landroid/widget/Button;

    iput-object p1, p0, Lcom/dofamine/oxide/MainActivity;->start:Landroid/widget/Button;

    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->systemBars()V

    .line 97
    new-instance p1, Landroid/widget/ScrollView;

    invoke-direct {p1, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    const/4 v2, 0x0

    if-lt v0, v1, :cond_31

    invoke-virtual {p1, v2}, Landroid/widget/ScrollView;->setForceDarkAllowed(Z)V

    :cond_31
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    invoke-virtual {p1, v2}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    invoke-virtual {p1, v2}, Landroid/widget/ScrollView;->setClipToPadding(Z)V

    .line 98
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v3, 0x18

    invoke-direct {p0, v3}, Lcom/dofamine/oxide/MainActivity;->dp(I)I

    move-result v4

    const/16 v5, 0xc

    invoke-direct {p0, v5}, Lcom/dofamine/oxide/MainActivity;->dp(I)I

    move-result v6

    invoke-direct {p0, v3}, Lcom/dofamine/oxide/MainActivity;->dp(I)I

    move-result v7

    invoke-direct {p0, v3}, Lcom/dofamine/oxide/MainActivity;->dp(I)I

    move-result v3

    invoke-virtual {v1, v4, v6, v7, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 99
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0}, Lcom/dofamine/oxide/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v4

    iget v4, v4, Landroid/util/DisplayMetrics;->widthPixels:I

    invoke-direct {p0, v5}, Lcom/dofamine/oxide/MainActivity;->dp(I)I

    move-result v5

    sub-int/2addr v4, v5

    const/16 v5, 0x1e0

    invoke-direct {p0, v5}, Lcom/dofamine/oxide/MainActivity;->dp(I)I

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    move-result v4

    const/4 v5, -0x1

    invoke-direct {v0, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {p1, v3}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 100
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 101
    iget v3, p0, Lcom/dofamine/oxide/MainActivity;->bg:I

    iget v4, p0, Lcom/dofamine/oxide/MainActivity;->accent:I

    iget-boolean v6, p0, Lcom/dofamine/oxide/MainActivity;->dark:Z

    if-eqz v6, :cond_9b

    const v6, 0x3da3d70a    # 0.08f

    goto :goto_9e

    :cond_9b
    const v6, 0x3d23d70a    # 0.04f

    :goto_9e
    invoke-static {v3, v4, v6}, Lcom/dofamine/oxide/MainActivity;->blend(IIF)I

    move-result v3

    iget v4, p0, Lcom/dofamine/oxide/MainActivity;->bg:I

    invoke-direct {p0, v3, v4, v2, v2}, Lcom/dofamine/oxide/MainActivity;->gradient(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 103
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v5, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p1, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 104
    invoke-virtual {p0, v0}, Lcom/dofamine/oxide/MainActivity;->setContentView(Landroid/view/View;)V

    .line 105
    new-instance v0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda23;

    invoke-direct {v0}, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda23;-><init>()V

    invoke-virtual {p1, v0}, Landroid/widget/ScrollView;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V

    invoke-virtual {p1}, Landroid/widget/ScrollView;->requestApplyInsets()V

    .line 106
    new-instance p1, Landroid/widget/LinearLayout;

    invoke-direct {p1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v0, 0x10

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 107
    new-instance v3, Landroid/view/View;

    invoke-direct {v3, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v6, 0x2c

    invoke-direct {p0, v6}, Lcom/dofamine/oxide/MainActivity;->dp(I)I

    move-result v7

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v4, v2, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p1, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 108
    const-string v2, "\u041d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438"

    const-string v3, "Settings"

    invoke-direct {p0, v2, v3}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda24;

    invoke-direct {v3, p0}, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda24;-><init>(Lcom/dofamine/oxide/MainActivity;)V

    const-string v4, "settings"

    invoke-direct {p0, v4, v2, v3}, Lcom/dofamine/oxide/MainActivity;->icon(Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v2

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v6}, Lcom/dofamine/oxide/MainActivity;->dp(I)I

    move-result v4

    invoke-direct {p0, v6}, Lcom/dofamine/oxide/MainActivity;->dp(I)I

    move-result v6

    invoke-direct {v3, v4, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v4, 0x8

    invoke-direct {p0, v4}, Lcom/dofamine/oxide/MainActivity;->dp(I)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    invoke-virtual {p1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v1, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 109
    invoke-direct {p0, v1, v0}, Lcom/dofamine/oxide/MainActivity;->space(Landroid/widget/LinearLayout;I)V

    .line 110
    new-instance p1, Lcom/dofamine/oxide/MainActivity$OrbitHeader;

    invoke-direct {p1, p0}, Lcom/dofamine/oxide/MainActivity$OrbitHeader;-><init>(Lcom/dofamine/oxide/MainActivity;)V

    const-string v0, "Dofamine"

    invoke-virtual {p1, v0}, Lcom/dofamine/oxide/MainActivity$OrbitHeader;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 111
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v2, 0x9a

    invoke-direct {p0, v2}, Lcom/dofamine/oxide/MainActivity;->dp(I)I

    move-result v2

    invoke-direct {v0, v5, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 112
    const/4 p1, 0x0

    invoke-virtual {v1, p1}, Landroid/widget/LinearLayout;->setAlpha(F)V

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v8}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const-wide/16 v2, 0xb4

    invoke-virtual {p1, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    return-object v1
.end method

.method private palette()V
    .registers 6

    .line 55
    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "language"

    const/16 v2, 0x9

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    invoke-static {v0}, Lcom/dofamine/oxide/LocaleStrings;->selected(I)I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_16

    move v0, v1

    goto :goto_17

    :cond_16
    move v0, v2

    :goto_17
    iput-boolean v0, p0, Lcom/dofamine/oxide/MainActivity;->english:Z

    .line 56
    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v3, "theme"

    const/4 v4, 0x2

    invoke-interface {v0, v3, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    if-eq v0, v4, :cond_3a

    if-nez v0, :cond_39

    invoke-virtual {p0}, Lcom/dofamine/oxide/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 v0, v0, 0x30

    const/16 v3, 0x20

    if-ne v0, v3, :cond_39

    goto :goto_3a

    :cond_39
    move v1, v2

    :cond_3a
    :goto_3a
    iput-boolean v1, p0, Lcom/dofamine/oxide/MainActivity;->dark:Z

    .line 57
    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "accent"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    const/4 v1, 0x3

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 58
    const v1, -0xdba44b

    const v2, -0xec8492

    const v3, -0x869d23

    const v4, -0x98af5c

    filled-new-array {v3, v4, v1, v2}, [I

    move-result-object v1

    aget v1, v1, v0

    iput v1, p0, Lcom/dofamine/oxide/MainActivity;->primary:I

    .line 59
    iget-boolean v1, p0, Lcom/dofamine/oxide/MainActivity;->dark:Z

    if-eqz v1, :cond_7a

    const v1, -0x634001

    const v2, -0x7d293b

    const v3, -0x485b01

    const v4, -0x3c5501

    filled-new-array {v3, v4, v1, v2}, [I

    move-result-object v1

    aget v0, v1, v0

    goto :goto_7c

    :cond_7a
    iget v0, p0, Lcom/dofamine/oxide/MainActivity;->primary:I

    :goto_7c
    iput v0, p0, Lcom/dofamine/oxide/MainActivity;->accent:I

    .line 60
    iget-boolean v0, p0, Lcom/dofamine/oxide/MainActivity;->dark:Z

    if-eqz v0, :cond_86

    const v0, -0xf4f3ee

    goto :goto_89

    :cond_86
    const v0, -0x80806

    :goto_89
    iput v0, p0, Lcom/dofamine/oxide/MainActivity;->bg:I

    iget-boolean v0, p0, Lcom/dofamine/oxide/MainActivity;->dark:Z

    if-eqz v0, :cond_93

    const v0, -0xe8e7dd

    goto :goto_94

    :cond_93
    const/4 v0, -0x1

    :goto_94
    iput v0, p0, Lcom/dofamine/oxide/MainActivity;->cardColor:I

    .line 61
    iget-boolean v0, p0, Lcom/dofamine/oxide/MainActivity;->dark:Z

    if-eqz v0, :cond_9e

    const v0, -0xb0b08

    goto :goto_a1

    :cond_9e
    const v0, -0xdfdfd9

    :goto_a1
    iput v0, p0, Lcom/dofamine/oxide/MainActivity;->ink:I

    iget-boolean v0, p0, Lcom/dofamine/oxide/MainActivity;->dark:Z

    if-eqz v0, :cond_ab

    const v0, -0x574934

    goto :goto_ae

    :cond_ab
    const v0, -0x8d8d80

    :goto_ae
    iput v0, p0, Lcom/dofamine/oxide/MainActivity;->muted:I

    iget-boolean v0, p0, Lcom/dofamine/oxide/MainActivity;->dark:Z

    if-eqz v0, :cond_b8

    const v0, -0xcfcfbc

    goto :goto_bb

    :cond_b8
    const v0, -0x1a1a14

    :goto_bb
    iput v0, p0, Lcom/dofamine/oxide/MainActivity;->line:I

    .line 62
    iget v0, p0, Lcom/dofamine/oxide/MainActivity;->cardColor:I

    iget v1, p0, Lcom/dofamine/oxide/MainActivity;->accent:I

    iget-boolean v2, p0, Lcom/dofamine/oxide/MainActivity;->dark:Z

    if-eqz v2, :cond_c9

    const v2, 0x3df5c28f    # 0.12f

    goto :goto_cc

    :cond_c9
    const v2, 0x3d8f5c29    # 0.07f

    :goto_cc
    invoke-static {v0, v1, v2}, Lcom/dofamine/oxide/MainActivity;->blend(IIF)I

    move-result v0

    iput v0, p0, Lcom/dofamine/oxide/MainActivity;->softAccent:I

    .line 63
    return-void
.end method

.method private pill(Landroid/widget/LinearLayout;Ljava/lang/String;)V
    .registers 8

    .line 166
    const/16 v0, 0xb

    iget v1, p0, Lcom/dofamine/oxide/MainActivity;->muted:I

    invoke-direct {p0, p2, v0, v1}, Lcom/dofamine/oxide/MainActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object p2

    const v0, 0x3d75c28f    # 0.06f

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setLetterSpacing(F)V

    const/16 v0, 0x11

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setGravity(I)V

    const/16 v0, 0xc

    invoke-direct {p0, v0}, Lcom/dofamine/oxide/MainActivity;->dp(I)I

    move-result v1

    const/4 v2, 0x7

    invoke-direct {p0, v2}, Lcom/dofamine/oxide/MainActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, v0}, Lcom/dofamine/oxide/MainActivity;->dp(I)I

    move-result v4

    invoke-direct {p0, v2}, Lcom/dofamine/oxide/MainActivity;->dp(I)I

    move-result v2

    invoke-virtual {p2, v1, v3, v4, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    iget v1, p0, Lcom/dofamine/oxide/MainActivity;->cardColor:I

    const/16 v2, 0x1e

    iget v3, p0, Lcom/dofamine/oxide/MainActivity;->line:I

    invoke-direct {p0, v1, v2, v3}, Lcom/dofamine/oxide/MainActivity;->surface(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-direct {p0, p1, p2, v0}, Lcom/dofamine/oxide/MainActivity;->centered(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    return-void
.end method

.method private polishDialog(Landroid/app/AlertDialog;)V
    .registers 6

    .line 396
    const/4 v0, -0x2

    const/4 v1, -0x3

    const/4 v2, -0x1

    filled-new-array {v2, v0, v1}, [I

    move-result-object v0

    const/4 v1, 0x0

    :goto_8
    const/4 v2, 0x3

    if-ge v1, v2, :cond_1b

    aget v2, v0, v1

    invoke-virtual {p1, v2}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v2

    if-eqz v2, :cond_18

    iget v3, p0, Lcom/dofamine/oxide/MainActivity;->accent:I

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setTextColor(I)V

    :cond_18
    add-int/lit8 v1, v1, 0x1

    goto :goto_8

    :cond_1b
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getListView()Landroid/widget/ListView;

    move-result-object p1

    if-eqz p1, :cond_29

    new-instance v0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda68;

    invoke-direct {v0, p0, p1}, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda68;-><init>(Lcom/dofamine/oxide/MainActivity;Landroid/widget/ListView;)V

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->post(Ljava/lang/Runnable;)Z

    :cond_29
    return-void
.end method

.method private prefs()Landroid/content/SharedPreferences;
    .registers 2

    .line 53
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/dofamine/oxide/MainActivity;->getPreferences(I)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method private static q(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 490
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

.method private recordingChoice(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;I)V
    .registers 7

    .line 459
    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->recordingPrefs()Landroid/content/SharedPreferences;

    move-result-object v0

    array-length v1, p3

    invoke-static {v0, p1, v1, p4}, Lcom/dofamine/oxide/ScreenRecordService;->index(Landroid/content/SharedPreferences;Ljava/lang/String;II)I

    move-result p4

    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->dialogBuilder()Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0, p2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    new-instance v0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda55;

    invoke-direct {v0, p0, p1}, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda55;-><init>(Lcom/dofamine/oxide/MainActivity;Ljava/lang/String;)V

    invoke-virtual {p2, p3, p4, v0}, Landroid/app/AlertDialog$Builder;->setSingleChoiceItems([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string p2, "\u041e\u0442\u043c\u0435\u043d\u0430"

    const-string p3, "Cancel"

    invoke-direct {p0, p2, p3}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const/4 p3, 0x0

    invoke-virtual {p1, p2, p3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog;->show()V

    invoke-direct {p0, p1}, Lcom/dofamine/oxide/MainActivity;->polishDialog(Landroid/app/AlertDialog;)V

    return-void
.end method

.method private recordingPrefs()Landroid/content/SharedPreferences;
    .registers 3

    .line 458
    const-string v0, "recording"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/dofamine/oxide/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method private refreshPage()V
    .registers 2

    .line 73
    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->palette()V

    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->hasAccess()Z

    move-result v0

    if-eqz v0, :cond_d

    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->showMainScreen()V

    goto :goto_10

    :cond_d
    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->showKeyScreen()V

    :goto_10
    return-void
.end method

.method private renderSession()V
    .registers 14

    .line 379
    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity;->status:Landroid/widget/TextView;

    if-eqz v0, :cond_129

    invoke-virtual {p0}, Lcom/dofamine/oxide/MainActivity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_c

    goto/16 :goto_129

    .line 380
    :cond_c
    sget-object v0, Lcom/dofamine/oxide/MainActivity;->SESSION:Lcom/dofamine/oxide/MainActivity$Session;

    monitor-enter v0

    :try_start_f
    sget-object v1, Lcom/dofamine/oxide/MainActivity;->SESSION:Lcom/dofamine/oxide/MainActivity$Session;

    iget-boolean v1, v1, Lcom/dofamine/oxide/MainActivity$Session;->busy:Z

    sget-object v2, Lcom/dofamine/oxide/MainActivity;->SESSION:Lcom/dofamine/oxide/MainActivity$Session;

    iget-boolean v2, v2, Lcom/dofamine/oxide/MainActivity$Session;->failed:Z

    if-eqz v1, :cond_1e

    sget-object v3, Lcom/dofamine/oxide/MainActivity;->SESSION:Lcom/dofamine/oxide/MainActivity$Session;

    iget v3, v3, Lcom/dofamine/oxide/MainActivity$Session;->operation:I

    goto :goto_22

    :cond_1e
    sget-object v3, Lcom/dofamine/oxide/MainActivity;->SESSION:Lcom/dofamine/oxide/MainActivity$Session;

    iget v3, v3, Lcom/dofamine/oxide/MainActivity$Session;->completed:I

    :goto_22
    sget-object v4, Lcom/dofamine/oxide/MainActivity;->SESSION:Lcom/dofamine/oxide/MainActivity$Session;

    iget v4, v4, Lcom/dofamine/oxide/MainActivity$Session;->serial:I

    sget-object v5, Lcom/dofamine/oxide/MainActivity;->SESSION:Lcom/dofamine/oxide/MainActivity$Session;

    iget-object v5, v5, Lcom/dofamine/oxide/MainActivity$Session;->detail:Ljava/lang/String;

    monitor-exit v0
    :try_end_2b
    .catchall {:try_start_f .. :try_end_2b} :catchall_126

    .line 381
    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity;->status:Landroid/widget/TextView;

    const/4 v6, 0x6

    const/4 v7, 0x7

    const/4 v8, 0x5

    const/4 v9, 0x4

    const/4 v10, 0x1

    if-eqz v1, :cond_44

    if-ne v3, v9, :cond_3b

    const-string v11, "\u0417\u0430\u043f\u0440\u0430\u0448\u0438\u0432\u0430\u0435\u043c root\u2026"

    const-string v12, "Requesting root\u2026"

    goto :goto_3f

    :cond_3b
    const-string v11, "\u0412\u044b\u043f\u043e\u043b\u043d\u044f\u0435\u0442\u0441\u044f\u2026"

    const-string v12, "Working\u2026"

    :goto_3f
    invoke-direct {p0, v11, v12}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    goto :goto_7b

    :cond_44
    if-eqz v2, :cond_52

    if-ne v3, v9, :cond_4d

    const-string v11, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u043f\u043e\u043b\u0443\u0447\u0438\u0442\u044c root"

    const-string v12, "Could not obtain root"

    goto :goto_3f

    :cond_4d
    const-string v11, "\u041d\u0443\u0436\u043d\u0430 \u043f\u0440\u043e\u0432\u0435\u0440\u043a\u0430"

    const-string v12, "Check required"

    goto :goto_3f

    :cond_52
    if-ne v3, v7, :cond_59

    const-string v11, "\u041f\u0440\u043e\u0432\u0435\u0440\u043a\u0430 \u0437\u0430\u0432\u0435\u0440\u0448\u0435\u043d\u0430"

    const-string v12, "Check completed"

    goto :goto_3f

    :cond_59
    if-ne v3, v6, :cond_60

    const-string v11, "\u0418\u043c\u043f\u043e\u0440\u0442 \u0437\u0430\u0432\u0435\u0440\u0448\u0451\u043d"

    const-string v12, "Import completed"

    goto :goto_3f

    :cond_60
    if-ne v3, v10, :cond_67

    const-string v11, "\u0417\u0430\u043f\u0443\u0441\u043a \u043f\u043e\u0434\u0442\u0432\u0435\u0440\u0436\u0434\u0451\u043d"

    const-string v12, "Launch confirmed"

    goto :goto_3f

    :cond_67
    const/4 v11, 0x2

    if-ne v3, v11, :cond_6f

    const-string v11, "\u041c\u0435\u043d\u044e \u043e\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d\u043e"

    const-string v12, "Menu stopped"

    goto :goto_3f

    :cond_6f
    if-ne v3, v8, :cond_76

    const-string v11, "Android ID \u043e\u0431\u043d\u043e\u0432\u043b\u0451\u043d"

    const-string v12, "Android ID updated"

    goto :goto_3f

    :cond_76
    const-string v11, "\u0413\u043e\u0442\u043e\u0432\u043e \u043a \u0437\u0430\u043f\u0443\u0441\u043a\u0443"

    const-string v12, "Ready"

    goto :goto_3f

    :goto_7b
    invoke-virtual {v0, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 382
    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity;->statusDot:Landroid/widget/TextView;

    if-eqz v1, :cond_8e

    iget-boolean v10, p0, Lcom/dofamine/oxide/MainActivity;->dark:Z

    if-eqz v10, :cond_8a

    const v10, -0x1a4895

    goto :goto_ab

    :cond_8a
    const v10, -0x5995ec

    goto :goto_ab

    :cond_8e
    if-eqz v2, :cond_9b

    iget-boolean v10, p0, Lcom/dofamine/oxide/MainActivity;->dark:Z

    if-eqz v10, :cond_97

    const/16 v10, -0x685b

    goto :goto_ab

    :cond_97
    const v10, -0x52d0bf

    goto :goto_ab

    :cond_9b
    if-ne v3, v10, :cond_a9

    iget-boolean v10, p0, Lcom/dofamine/oxide/MainActivity;->dark:Z

    if-eqz v10, :cond_a5

    const v10, -0x7d294c

    goto :goto_ab

    :cond_a5
    const v10, -0xe68cb1

    goto :goto_ab

    :cond_a9
    iget v10, p0, Lcom/dofamine/oxide/MainActivity;->muted:I

    :goto_ab
    invoke-virtual {v0, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 383
    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity;->details:Landroid/widget/TextView;

    const/4 v10, 0x0

    if-nez v2, :cond_b9

    if-eq v3, v8, :cond_b9

    if-eq v3, v6, :cond_b9

    if-ne v3, v7, :cond_c1

    :cond_b9
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_c1

    move v6, v10

    goto :goto_c3

    :cond_c1
    const/16 v6, 0x8

    :goto_c3
    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setVisibility(I)V

    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity;->start:Landroid/widget/Button;

    xor-int/lit8 v6, v1, 0x1

    invoke-virtual {v0, v6}, Landroid/widget/Button;->setEnabled(Z)V

    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity;->stop:Landroid/widget/Button;

    xor-int/lit8 v6, v1, 0x1

    invoke-virtual {v0, v6}, Landroid/widget/Button;->setEnabled(Z)V

    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity;->openGame:Landroid/widget/Button;

    if-eqz v0, :cond_df

    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity;->openGame:Landroid/widget/Button;

    xor-int/lit8 v6, v1, 0x1

    invoke-virtual {v0, v6}, Landroid/widget/Button;->setEnabled(Z)V

    .line 384
    :cond_df
    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity;->start:Landroid/widget/Button;

    const v6, 0x3f0ccccd    # 0.55f

    const/high16 v7, 0x3f800000    # 1.0f

    if-eqz v1, :cond_ea

    move v11, v6

    goto :goto_eb

    :cond_ea
    move v11, v7

    :goto_eb
    invoke-virtual {v0, v11}, Landroid/widget/Button;->setAlpha(F)V

    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity;->stop:Landroid/widget/Button;

    if-eqz v1, :cond_f4

    move v11, v6

    goto :goto_f5

    :cond_f4
    move v11, v7

    :goto_f5
    invoke-virtual {v0, v11}, Landroid/widget/Button;->setAlpha(F)V

    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity;->openGame:Landroid/widget/Button;

    if-eqz v0, :cond_105

    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity;->openGame:Landroid/widget/Button;

    if-eqz v1, :cond_101

    goto :goto_102

    :cond_101
    move v6, v7

    :goto_102
    invoke-virtual {v0, v6}, Landroid/widget/Button;->setAlpha(F)V

    .line 385
    :cond_105
    iget v0, p0, Lcom/dofamine/oxide/MainActivity;->seenSerial:I

    if-le v4, v0, :cond_125

    iput v4, p0, Lcom/dofamine/oxide/MainActivity;->seenSerial:I

    if-nez v1, :cond_125

    if-nez v2, :cond_125

    .line 386
    const/4 v0, 0x3

    if-ne v3, v0, :cond_115

    invoke-direct {p0, v5}, Lcom/dofamine/oxide/MainActivity;->copy(Ljava/lang/String;)V

    .line 387
    :cond_115
    if-ne v3, v9, :cond_120

    invoke-virtual {p0}, Lcom/dofamine/oxide/MainActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_120

    invoke-direct {p0, v10}, Lcom/dofamine/oxide/MainActivity;->showGameBuildChoice(Z)V

    .line 388
    :cond_120
    if-ne v3, v8, :cond_125

    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->showRestartAfterIdReset()V

    .line 390
    :cond_125
    return-void

    .line 380
    :catchall_126
    move-exception v1

    :try_start_127
    monitor-exit v0
    :try_end_128
    .catchall {:try_start_127 .. :try_end_128} :catchall_126

    throw v1

    .line 379
    :cond_129
    :goto_129
    return-void
.end method

.method private requestRecording()V
    .registers 5

    .line 446
    iget-boolean v0, p0, Lcom/dofamine/oxide/MainActivity;->capturePending:Z

    if-eqz v0, :cond_5

    return-void

    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/dofamine/oxide/MainActivity;->capturePending:Z

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    const-wide/32 v2, 0x493e0

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/dofamine/oxide/MainActivity;->captureDeadline:J

    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->syncRecordUi()V

    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->continueRecordingRequest()V

    return-void
.end method

.method private root(Ljava/lang/String;)Ljava/lang/String;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 513
    const/16 v0, 0x1e

    const/4 v1, 0x0

    invoke-direct {p0, p1, v0, v1}, Lcom/dofamine/oxide/MainActivity;->root(Ljava/lang/String;IZ)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private root(Ljava/lang/String;IZ)Ljava/lang/String;
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 515
    iget-boolean v0, p0, Lcom/dofamine/oxide/MainActivity;->nonRootTab:Z

    if-nez v0, :cond_194

    .line 516
    const-string v0, ".txt"

    invoke-virtual {p0}, Lcom/dofamine/oxide/MainActivity;->getCacheDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "dofamine-su-"

    invoke-static {v2, v0, v1}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;

    move-result-object v0

    .line 517
    nop

    .line 519
    const/4 v1, 0x0

    :try_start_12
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "uid=$(/system/bin/id -u) || exit 78; if [ \"$uid\" != 0 ]; then printf \'%s\\n\' DOFAMINE_ROOT_DENIED; exit 77; fi; printf \'%s\\n\' DOFAMINE_ROOT_OK; "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 522
    invoke-direct {p0, p1, v0, p3}, Lcom/dofamine/oxide/MainActivity;->startSu(Ljava/lang/String;Ljava/io/File;Z)Ljava/lang/Process;

    move-result-object v2
    :try_end_29
    .catchall {:try_start_12 .. :try_end_29} :catchall_184

    .line 523
    nop

    .line 524
    if-eqz p3, :cond_60

    .line 525
    :try_start_2c
    invoke-virtual {v2}, Ljava/lang/Process;->getOutputStream()Ljava/io/OutputStream;

    move-result-object p3
    :try_end_30
    .catch Ljava/io/IOException; {:try_start_2c .. :try_end_30} :catch_5e
    .catchall {:try_start_2c .. :try_end_30} :catchall_181

    .line 526
    :try_start_30
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v3, "\nexit\n"

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    invoke-virtual {p3, p1}, Ljava/io/OutputStream;->write([B)V
    :try_end_4c
    .catchall {:try_start_30 .. :try_end_4c} :catchall_52

    .line 527
    if-eqz p3, :cond_60

    :try_start_4e
    invoke-virtual {p3}, Ljava/io/OutputStream;->close()V
    :try_end_51
    .catch Ljava/io/IOException; {:try_start_4e .. :try_end_51} :catch_5e
    .catchall {:try_start_4e .. :try_end_51} :catchall_181

    goto :goto_60

    .line 525
    :catchall_52
    move-exception p1

    if-eqz p3, :cond_5d

    :try_start_55
    invoke-virtual {p3}, Ljava/io/OutputStream;->close()V
    :try_end_58
    .catchall {:try_start_55 .. :try_end_58} :catchall_59

    goto :goto_5d

    :catchall_59
    move-exception p3

    :try_start_5a
    invoke-virtual {p1, p3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_5d
    :goto_5d
    throw p1
    :try_end_5e
    .catch Ljava/io/IOException; {:try_start_5a .. :try_end_5e} :catch_5e
    .catchall {:try_start_5a .. :try_end_5e} :catchall_181

    .line 527
    :catch_5e
    move-exception p1

    move-object v1, p1

    .line 529
    :cond_60
    :goto_60
    int-to-long v3, p2

    :try_start_61
    sget-object p1, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v2, v3, v4, p1}, Ljava/lang/Process;->waitFor(JLjava/util/concurrent/TimeUnit;)Z

    move-result p1

    if-eqz p1, :cond_162

    .line 533
    new-instance p1, Ljava/io/FileInputStream;

    invoke-direct {p1, v0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_6e
    .catchall {:try_start_61 .. :try_end_6e} :catchall_181

    .line 534
    const/16 p2, 0x5dc0

    :try_start_70
    new-array p3, p2, [B

    const/4 v3, 0x0

    move v4, v3

    .line 535
    :goto_74
    if-ge v4, p2, :cond_80

    rsub-int v5, v4, 0x5dc0

    invoke-virtual {p1, p3, v4, v5}, Ljava/io/InputStream;->read([BII)I

    move-result v5

    if-lez v5, :cond_80

    add-int/2addr v4, v5

    goto :goto_74

    .line 536
    :cond_80
    new-instance p2, Ljava/lang/String;

    sget-object v5, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {p2, p3, v3, v4, v5}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2
    :try_end_8b
    .catchall {:try_start_70 .. :try_end_8b} :catchall_158

    .line 537
    :try_start_8b
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    .line 538
    const-string p1, "(?m)^(DOFAMINE_ROOT_OK|DOFAMINE_ROOT_DENIED)\\r?$"

    invoke-static {p1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p1

    .line 539
    invoke-virtual {p1}, Ljava/util/regex/Matcher;->find()Z

    move-result p3
    :try_end_9c
    .catchall {:try_start_8b .. :try_end_9c} :catchall_181

    const-string v4, ": "

    if-eqz p3, :cond_121

    .line 542
    const/4 p3, 0x1

    :try_start_a1
    invoke-virtual {p1, p3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p3

    const-string v1, "DOFAMINE_ROOT_DENIED"

    invoke-virtual {p3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_113

    .line 543
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Ljava/util/regex/Matcher;->start()I

    move-result v1

    invoke-virtual {p2, v3, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p1}, Ljava/util/regex/Matcher;->end()I

    move-result p1

    invoke-virtual {p2, p1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 544
    invoke-virtual {v2}, Ljava/lang/Process;->exitValue()I

    move-result p2
    :try_end_d6
    .catchall {:try_start_a1 .. :try_end_d6} :catchall_181

    if-nez p2, :cond_e8

    .line 545
    nop

    .line 546
    if-eqz v2, :cond_e4

    invoke-virtual {v2}, Ljava/lang/Process;->isAlive()Z

    move-result p2

    if-eqz p2, :cond_e4

    invoke-virtual {v2}, Ljava/lang/Process;->destroyForcibly()Ljava/lang/Process;

    :cond_e4
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 545
    return-object p1

    .line 544
    :cond_e8
    :try_start_e8
    new-instance p2, Ljava/io/IOException;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Root \u043f\u043e\u0434\u0442\u0432\u0435\u0440\u0436\u0434\u0451\u043d. \u041e\u0448\u0438\u0431\u043a\u0430 \u043a\u043e\u043c\u0430\u043d\u0434\u044b, \u043a\u043e\u0434 "

    const-string v3, "Root confirmed. Command failed, exit code "

    invoke-direct {p0, v1, v3}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {v2}, Ljava/lang/Process;->exitValue()I

    move-result v1

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p2

    .line 542
    :cond_113
    new-instance p1, Ljava/io/IOException;

    const-string p2, "\u041a\u043e\u043c\u0430\u043d\u0434\u0430 su \u0437\u0430\u043f\u0443\u0441\u0442\u0438\u043b\u0430\u0441\u044c \u0431\u0435\u0437 UID 0."

    const-string p3, "The su command started without UID 0."

    invoke-direct {p0, p2, p3}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 540
    :cond_121
    new-instance p1, Ljava/io/IOException;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Root \u043d\u0435 \u0432\u044b\u0434\u0430\u043d. \u041f\u0440\u043e\u0432\u0435\u0440\u044c \u0440\u0430\u0437\u0440\u0435\u0448\u0435\u043d\u0438\u0435 Dofamine \u0432 Magisk \u0438\u043b\u0438 KernelSU. "

    const-string v5, "Root access was not granted. Check Dofamine permissions in Magisk or KernelSU. "

    invoke-direct {p0, v3, v5}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p3, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v3, "\u041a\u043e\u0434 "

    const-string v5, "Exit code "

    invoke-direct {p0, v3, v5}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p3, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {v2}, Ljava/lang/Process;->exitValue()I

    move-result v3

    invoke-virtual {p3, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1
    :try_end_158
    .catchall {:try_start_e8 .. :try_end_158} :catchall_181

    .line 533
    :catchall_158
    move-exception p2

    :try_start_159
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_15c
    .catchall {:try_start_159 .. :try_end_15c} :catchall_15d

    goto :goto_161

    :catchall_15d
    move-exception p1

    :try_start_15e
    invoke-virtual {p2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_161
    throw p2

    .line 530
    :cond_162
    new-instance p1, Ljava/io/IOException;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u0418\u0441\u0442\u0435\u043a\u043b\u043e \u0432\u0440\u0435\u043c\u044f \u043e\u0436\u0438\u0434\u0430\u043d\u0438\u044f root (\u0441): "

    const-string v3, "Root request timed out (s): "

    invoke-direct {p0, v1, v3}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_181
    .catchall {:try_start_15e .. :try_end_181} :catchall_181

    .line 546
    :catchall_181
    move-exception p1

    move-object v1, v2

    goto :goto_185

    :catchall_184
    move-exception p1

    :goto_185
    if-eqz v1, :cond_190

    invoke-virtual {v1}, Ljava/lang/Process;->isAlive()Z

    move-result p2

    if-eqz p2, :cond_190

    invoke-virtual {v1}, Ljava/lang/Process;->destroyForcibly()Ljava/lang/Process;

    :cond_190
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    throw p1

    .line 515
    :cond_194
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Root-\u043a\u043e\u043c\u0430\u043d\u0434\u044b \u043d\u0435\u0434\u043e\u0441\u0442\u0443\u043f\u043d\u044b \u0432 Non Root"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private rootDiagnostics()Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 508
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "if [ -f "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/dofamine/oxide/MainActivity;->control:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/overlay.log"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/dofamine/oxide/MainActivity;->q(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " ]; then tail -n 100 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/dofamine/oxide/MainActivity;->control:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/dofamine/oxide/MainActivity;->q(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "; fi; echo \'Android touch feedback:\'; settings --user current get system haptic_feedback_enabled; echo \'Recent vibration requests:\'; dumpsys vibrator_manager 2>/dev/null | tail -n 100; echo \'Legacy vibrator:\'; dumpsys vibrator 2>/dev/null | tail -n 40"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/dofamine/oxide/MainActivity;->root(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private runTask(ILcom/dofamine/oxide/MainActivity$Job;)V
    .registers 5

    .line 422
    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->hasAccess()Z

    move-result v0

    if-nez v0, :cond_a

    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->showKeyScreen()V

    return-void

    :cond_a
    sget-object v0, Lcom/dofamine/oxide/MainActivity;->SESSION:Lcom/dofamine/oxide/MainActivity$Session;

    invoke-virtual {v0, p1}, Lcom/dofamine/oxide/MainActivity$Session;->begin(I)Z

    move-result v0

    if-nez v0, :cond_13

    return-void

    :cond_13
    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->renderSession()V

    .line 423
    sget-object v0, Lcom/dofamine/oxide/MainActivity;->WORKER:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda72;

    invoke-direct {v1, p0, p2, p1}, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda72;-><init>(Lcom/dofamine/oxide/MainActivity;Lcom/dofamine/oxide/MainActivity$Job;I)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 424
    return-void
.end method

.method private settingRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)V
    .registers 10

    .line 394
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/4 v2, 0x4

    invoke-direct {p0, v2}, Lcom/dofamine/oxide/MainActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, v1}, Lcom/dofamine/oxide/MainActivity;->dp(I)I

    move-result v4

    invoke-direct {p0, v2}, Lcom/dofamine/oxide/MainActivity;->dp(I)I

    move-result v2

    invoke-direct {p0, v1}, Lcom/dofamine/oxide/MainActivity;->dp(I)I

    move-result v1

    invoke-virtual {v0, v3, v4, v2, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const/16 v1, 0xf

    iget v2, p0, Lcom/dofamine/oxide/MainActivity;->ink:I

    invoke-direct {p0, p2, v1, v2}, Lcom/dofamine/oxide/MainActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object p2

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v4, 0x0

    invoke-direct {v1, v4, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, p2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, "  \u203a"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const/16 p3, 0xd

    iget v1, p0, Lcom/dofamine/oxide/MainActivity;->muted:I

    invoke-direct {p0, p2, p3, v1}, Lcom/dofamine/oxide/MainActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance p2, Landroid/graphics/drawable/RippleDrawable;

    iget p3, p0, Lcom/dofamine/oxide/MainActivity;->cardColor:I

    iget v1, p0, Lcom/dofamine/oxide/MainActivity;->accent:I

    const v2, 0x3df5c28f    # 0.12f

    invoke-static {p3, v1, v2}, Lcom/dofamine/oxide/MainActivity;->blend(IIF)I

    move-result p3

    invoke-static {p3}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p3

    const/16 v1, 0xc

    const/4 v2, -0x1

    invoke-direct {p0, v2, v1, v4}, Lcom/dofamine/oxide/MainActivity;->surface(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    const/4 v3, 0x0

    invoke-direct {p2, p3, v3, v1}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v0, p2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance p2, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda28;

    invoke-direct {p2, p0, p4}, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda28;-><init>(Lcom/dofamine/oxide/MainActivity;Landroid/view/View$OnClickListener;)V

    invoke-virtual {v0, p2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/16 p3, 0x38

    invoke-direct {p0, p3}, Lcom/dofamine/oxide/MainActivity;->dp(I)I

    move-result p3

    invoke-direct {p2, v2, p3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private showDetails()V
    .registers 5

    .line 392
    sget-object v0, Lcom/dofamine/oxide/MainActivity;->SESSION:Lcom/dofamine/oxide/MainActivity$Session;

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/dofamine/oxide/MainActivity;->SESSION:Lcom/dofamine/oxide/MainActivity$Session;

    iget-object v1, v1, Lcom/dofamine/oxide/MainActivity$Session;->detail:Ljava/lang/String;

    monitor-exit v0
    :try_end_8
    .catchall {:try_start_3 .. :try_end_8} :catchall_5b

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_16

    const-string v0, "\u041f\u043e\u043a\u0430 \u043d\u0435\u0442 \u0434\u0430\u043d\u043d\u044b\u0445."

    const-string v1, "No details yet."

    invoke-direct {p0, v0, v1}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :cond_16
    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->dialogBuilder()Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v2, "\u041f\u043e\u0434\u0440\u043e\u0431\u043d\u043e\u0441\u0442\u0438"

    const-string v3, "Details"

    invoke-direct {p0, v2, v3}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v2, "\u0421\u043a\u043e\u043f\u0438\u0440\u043e\u0432\u0430\u0442\u044c"

    const-string v3, "Copy"

    invoke-direct {p0, v2, v3}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda64;

    invoke-direct {v3, p0, v1}, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda64;-><init>(Lcom/dofamine/oxide/MainActivity;Ljava/lang/String;)V

    invoke-virtual {v0, v2, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "\u0413\u043e\u0442\u043e\u0432\u043e"

    const-string v2, "Done"

    invoke-direct {p0, v1, v2}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    new-instance v1, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda65;

    invoke-direct {v1, v0}, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda65;-><init>(Landroid/app/AlertDialog;)V

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->setOnShowListener(Landroid/content/DialogInterface$OnShowListener;)V

    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    invoke-direct {p0, v0}, Lcom/dofamine/oxide/MainActivity;->polishDialog(Landroid/app/AlertDialog;)V

    return-void

    :catchall_5b
    move-exception v1

    :try_start_5c
    monitor-exit v0
    :try_end_5d
    .catchall {:try_start_5c .. :try_end_5d} :catchall_5b

    throw v1
.end method

.method private showDeviceIdReset()V
    .registers 5

    .line 345
    iget-boolean v0, p0, Lcom/dofamine/oxide/MainActivity;->nonRootTab:Z

    .line 346
    if-eqz v0, :cond_7

    const-string v1, "\u041e\u0431\u043d\u043e\u0432\u0438\u0442\u044c Android ID Oxide \u0432\u043d\u0443\u0442\u0440\u0438 \u0432\u0438\u0440\u0442\u0443\u0430\u043b\u043a\u0438? \u0418\u0433\u0440\u0430 \u0431\u0443\u0434\u0435\u0442 \u043e\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d\u0430. \u041f\u043e\u0441\u043b\u0435 \u0441\u0431\u0440\u043e\u0441\u0430 \u043f\u0435\u0440\u0435\u0437\u0430\u043f\u0443\u0441\u0442\u0438\u0442\u0435 \u0441\u043e\u0444\u0442."

    goto :goto_9

    :cond_7
    const-string v1, "\u041e\u0431\u043d\u043e\u0432\u0438\u0442\u044c Android ID Oxide \u0447\u0435\u0440\u0435\u0437 root? \u041f\u043e\u0441\u043b\u0435 \u0441\u0431\u0440\u043e\u0441\u0430 \u043f\u0435\u0440\u0435\u0437\u0430\u0433\u0440\u0443\u0437\u0438\u0442\u0435 \u0442\u0435\u043b\u0435\u0444\u043e\u043d."

    .line 347
    :goto_9
    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->dialogBuilder()Landroid/app/AlertDialog$Builder;

    move-result-object v2

    const-string v3, "\u0421\u0431\u0440\u043e\u0441\u0438\u0442\u044c \u0431\u0430\u043d ID"

    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "\u041e\u0442\u043c\u0435\u043d\u0430"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda49;

    invoke-direct {v2, p0, v0}, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda49;-><init>(Lcom/dofamine/oxide/MainActivity;Z)V

    const-string v0, "\u0421\u0431\u0440\u043e\u0441\u0438\u0442\u044c"

    invoke-virtual {v1, v0, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 350
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 351
    return-void
.end method

.method private showGameBuildChoice(Z)V
    .registers 16

    .line 549
    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity;->gameBuildPicker:Landroid/app/Dialog;

    if-eqz v0, :cond_d

    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity;->gameBuildPicker:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_d

    return-void

    .line 550
    :cond_d
    sget-object v1, Lcom/dofamine/oxide/MainActivity;->SESSION:Lcom/dofamine/oxide/MainActivity$Session;

    monitor-enter v1

    :try_start_10
    sget-object v0, Lcom/dofamine/oxide/MainActivity;->SESSION:Lcom/dofamine/oxide/MainActivity$Session;

    iget-boolean v0, v0, Lcom/dofamine/oxide/MainActivity$Session;->busy:Z
    :try_end_14
    .catchall {:try_start_10 .. :try_end_14} :catchall_125

    if-eqz v0, :cond_1d

    :try_start_16
    monitor-exit v1
    :try_end_17
    .catchall {:try_start_16 .. :try_end_17} :catchall_18

    return-void

    :catchall_18
    move-exception v0

    move-object p1, v0

    move-object v2, p0

    goto/16 :goto_128

    :cond_1d
    :try_start_1d
    monitor-exit v1
    :try_end_1e
    .catchall {:try_start_1d .. :try_end_1e} :catchall_125

    .line 551
    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->hasAccess()Z

    move-result v0

    if-nez v0, :cond_28

    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->showKeyScreen()V

    return-void

    .line 552
    :cond_28
    iget-boolean v6, p0, Lcom/dofamine/oxide/MainActivity;->vipTab:Z

    .line 553
    if-eqz v6, :cond_3b

    new-instance v0, Lcom/dofamine/oxide/VipAccess;

    invoke-direct {v0, p0}, Lcom/dofamine/oxide/VipAccess;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0}, Lcom/dofamine/oxide/VipAccess;->hasAccess()Z

    move-result v0

    if-nez v0, :cond_3b

    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->showVipActivation()V

    return-void

    .line 554
    :cond_3b
    new-instance v3, Landroid/app/Dialog;

    new-instance v0, Landroid/view/ContextThemeWrapper;

    iget-boolean v1, p0, Lcom/dofamine/oxide/MainActivity;->dark:Z

    if-eqz v1, :cond_47

    const v1, 0x1030225

    goto :goto_4a

    :cond_47
    const v1, 0x1030239

    :goto_4a
    invoke-direct {v0, p0, v1}, Landroid/view/ContextThemeWrapper;-><init>(Landroid/content/Context;I)V

    invoke-direct {v3, v0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    .line 555
    const/4 v0, 0x1

    invoke-virtual {v3, v0}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 556
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v1, 0x18

    invoke-direct {p0, v1}, Lcom/dofamine/oxide/MainActivity;->dp(I)I

    move-result v2

    invoke-direct {p0, v1}, Lcom/dofamine/oxide/MainActivity;->dp(I)I

    move-result v4

    invoke-direct {p0, v1}, Lcom/dofamine/oxide/MainActivity;->dp(I)I

    move-result v5

    invoke-direct {p0, v1}, Lcom/dofamine/oxide/MainActivity;->dp(I)I

    move-result v8

    invoke-virtual {v7, v2, v4, v5, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    iget v2, p0, Lcom/dofamine/oxide/MainActivity;->cardColor:I

    const/4 v8, 0x0

    invoke-direct {p0, v2, v1, v8}, Lcom/dofamine/oxide/MainActivity;->surface(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v7, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 557
    const-string v1, "\u0412\u0435\u0440\u0441\u0438\u044f \u0438\u0433\u0440\u044b"

    const-string v2, "Game version"

    invoke-direct {p0, v1, v2}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x16

    iget v4, p0, Lcom/dofamine/oxide/MainActivity;->ink:I

    invoke-direct {p0, v1, v2, v4}, Lcom/dofamine/oxide/MainActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    invoke-static {p0}, Lcom/dofamine/oxide/BrandFonts;->bold(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-virtual {v7, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/16 v1, 0xc

    invoke-direct {p0, v7, v1}, Lcom/dofamine/oxide/MainActivity;->space(Landroid/widget/LinearLayout;I)V

    .line 558
    const/4 v9, 0x2

    new-array v10, v9, [Lcom/dofamine/oxide/GameBuild;

    sget-object v1, Lcom/dofamine/oxide/GameBuild;->CURRENT:Lcom/dofamine/oxide/GameBuild;

    aput-object v1, v10, v8

    sget-object v1, Lcom/dofamine/oxide/GameBuild;->BETA:Lcom/dofamine/oxide/GameBuild;

    aput-object v1, v10, v0

    move v11, v8

    :goto_a6
    if-ge v11, v9, :cond_e8

    aget-object v4, v10, v11

    .line 559
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lcom/dofamine/oxide/GameBuild;->CURRENT:Lcom/dofamine/oxide/GameBuild;

    if-ne v4, v2, :cond_b8

    const-string v2, "\u0420\u0435\u043b\u0438\u0437"

    const-string v5, "Release"

    goto :goto_bc

    :cond_b8
    const-string v2, "\u0411\u0435\u0442\u0430"

    const-string v5, "Beta"

    :goto_bc
    invoke-direct {p0, v2, v5}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "  \u00b7  "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, v4, Lcom/dofamine/oxide/GameBuild;->version:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    .line 560
    sget-object v1, Lcom/dofamine/oxide/GameBuild;->CURRENT:Lcom/dofamine/oxide/GameBuild;

    if-ne v4, v1, :cond_da

    move v13, v0

    goto :goto_db

    :cond_da
    move v13, v8

    :goto_db
    new-instance v1, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda50;

    move-object v2, p0

    move v5, p1

    invoke-direct/range {v1 .. v6}, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda50;-><init>(Lcom/dofamine/oxide/MainActivity;Landroid/app/Dialog;Lcom/dofamine/oxide/GameBuild;ZZ)V

    invoke-direct {p0, v7, v12, v13, v1}, Lcom/dofamine/oxide/MainActivity;->button(Landroid/widget/LinearLayout;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/Button;

    .line 558
    add-int/lit8 v11, v11, 0x1

    goto :goto_a6

    .line 562
    :cond_e8
    move-object v2, p0

    iput-object v3, v2, Lcom/dofamine/oxide/MainActivity;->gameBuildPicker:Landroid/app/Dialog;

    new-instance p1, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda51;

    invoke-direct {p1, p0, v3}, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda51;-><init>(Lcom/dofamine/oxide/MainActivity;Landroid/app/Dialog;)V

    invoke-virtual {v3, p1}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    invoke-virtual {v3, v7}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    invoke-virtual {v3}, Landroid/app/Dialog;->show()V

    invoke-virtual {v3}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    if-eqz p1, :cond_124

    const v0, 0x106000d

    invoke-virtual {p1, v0}, Landroid/view/Window;->setBackgroundDrawableResource(I)V

    invoke-virtual {p0}, Lcom/dofamine/oxide/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    const/16 v1, 0x28

    invoke-direct {p0, v1}, Lcom/dofamine/oxide/MainActivity;->dp(I)I

    move-result v1

    sub-int/2addr v0, v1

    const/16 v1, 0x1b8

    invoke-direct {p0, v1}, Lcom/dofamine/oxide/MainActivity;->dp(I)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/4 v1, -0x2

    invoke-virtual {p1, v0, v1}, Landroid/view/Window;->setLayout(II)V

    .line 563
    :cond_124
    return-void

    .line 550
    :catchall_125
    move-exception v0

    move-object v2, p0

    :goto_127
    move-object p1, v0

    :goto_128
    :try_start_128
    monitor-exit v1
    :try_end_129
    .catchall {:try_start_128 .. :try_end_129} :catchall_12a

    throw p1

    :catchall_12a
    move-exception v0

    goto :goto_127
.end method

.method private showInstalledImports()V
    .registers 9

    .line 286
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 287
    invoke-virtual {p0}, Lcom/dofamine/oxide/MainActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/content/pm/PackageManager;->getInstalledApplications(I)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_12
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_53

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/content/pm/ApplicationInfo;

    .line 288
    iget-object v4, v3, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/dofamine/oxide/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2b

    goto :goto_12

    .line 289
    :cond_2b
    const-string v4, "com.catsbit.oxidesurvivalisland"

    iget-object v5, v3, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    const/4 v5, 0x1

    if-nez v4, :cond_47

    sget-object v4, Lcom/dofamine/oxide/InstalledApps;->PACKAGES:[Ljava/lang/String;

    invoke-static {v4}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    iget-object v6, v3, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-interface {v4, v6}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_45

    goto :goto_47

    :cond_45
    move v4, v2

    goto :goto_48

    :cond_47
    :goto_47
    move v4, v5

    .line 290
    :goto_48
    if-nez v4, :cond_4f

    iget v4, v3, Landroid/content/pm/ApplicationInfo;->flags:I

    and-int/2addr v4, v5

    if-nez v4, :cond_52

    :cond_4f
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 291
    :cond_52
    goto :goto_12

    .line 292
    :cond_53
    new-instance v1, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda84;

    invoke-direct {v1, p0}, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda84;-><init>(Lcom/dofamine/oxide/MainActivity;)V

    invoke-static {v0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 298
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    new-array v3, v1, [Ljava/lang/String;

    new-array v4, v1, [Z

    .line 299
    nop

    :goto_64
    if-ge v2, v1, :cond_92

    .line 300
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/content/pm/ApplicationInfo;

    .line 301
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/dofamine/oxide/MainActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/content/pm/ApplicationInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "\n"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v5, v5, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v3, v2

    .line 299
    add-int/lit8 v2, v2, 0x1

    goto :goto_64

    .line 303
    :cond_92
    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->dialogBuilder()Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "\u0418\u043c\u043f\u043e\u0440\u0442 \u0444\u0430\u0439\u043b\u043e\u0432 \u00b7 \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u044f \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430"

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda85;

    invoke-direct {v2, v4}, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda85;-><init>([Z)V

    invoke-virtual {v1, v3, v4, v2}, Landroid/app/AlertDialog$Builder;->setMultiChoiceItems([Ljava/lang/CharSequence;[ZLandroid/content/DialogInterface$OnMultiChoiceClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 304
    const-string v2, "\u041e\u0442\u043c\u0435\u043d\u0430"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda86;

    invoke-direct {v2, p0}, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda86;-><init>(Lcom/dofamine/oxide/MainActivity;)V

    const-string v5, "APK / APKS / XAPK"

    invoke-virtual {v1, v5, v2}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 305
    const-string v2, "\u0418\u043c\u043f\u043e\u0440\u0442\u0438\u0440\u043e\u0432\u0430\u0442\u044c"

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v1

    .line 306
    new-instance v2, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda87;

    invoke-direct {v2, p0, v1, v4, v0}, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda87;-><init>(Lcom/dofamine/oxide/MainActivity;Landroid/app/AlertDialog;[ZLjava/util/ArrayList;)V

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog;->setOnShowListener(Landroid/content/DialogInterface$OnShowListener;)V

    .line 320
    invoke-virtual {v1}, Landroid/app/AlertDialog;->show()V

    invoke-direct {p0, v1}, Lcom/dofamine/oxide/MainActivity;->polishDialog(Landroid/app/AlertDialog;)V

    .line 321
    return-void
.end method

.method private showKeyScreen()V
    .registers 11

    .line 169
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/dofamine/oxide/MainActivity;->page(Z)Landroid/widget/LinearLayout;

    move-result-object v1

    const-string v2, "\u0414\u041e\u0421\u0422\u0423\u041f"

    const-string v3, "ACCESS"

    invoke-direct {p0, v2, v3}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v1, v2}, Lcom/dofamine/oxide/MainActivity;->pill(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    invoke-direct {p0, v1}, Lcom/dofamine/oxide/MainActivity;->card(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 171
    const-string v3, "\u041e\u0431\u0449\u0435\u0441\u0442\u0432\u0435\u043d\u043d\u044b\u0439 \u043a\u043b\u044e\u0447 \u0434\u043e\u0441\u0442\u0443\u043f\u0430"

    const-string v4, "Public access key"

    invoke-direct {p0, v3, v4}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iget v4, p0, Lcom/dofamine/oxide/MainActivity;->muted:I

    const/16 v5, 0xe

    invoke-direct {p0, v3, v5, v4}, Lcom/dofamine/oxide/MainActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/16 v3, 0xc

    invoke-direct {p0, v2, v3}, Lcom/dofamine/oxide/MainActivity;->space(Landroid/widget/LinearLayout;I)V

    .line 173
    new-instance v4, Landroid/widget/EditText;

    invoke-direct {v4, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    iput-object v4, p0, Lcom/dofamine/oxide/MainActivity;->keyInput:Landroid/widget/EditText;

    iget-object v6, p0, Lcom/dofamine/oxide/MainActivity;->keyDraft:Ljava/lang/String;

    invoke-virtual {v4, v6}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v4}, Landroid/widget/EditText;->length()I

    move-result v6

    invoke-virtual {v4, v6}, Landroid/widget/EditText;->setSelection(I)V

    invoke-virtual {v4, v0}, Landroid/widget/EditText;->setSingleLine(Z)V

    iget v6, p0, Lcom/dofamine/oxide/MainActivity;->ink:I

    invoke-virtual {v4, v6}, Landroid/widget/EditText;->setTextColor(I)V

    invoke-static {p0}, Lcom/dofamine/oxide/BrandFonts;->regular(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v6

    invoke-virtual {v4, v6}, Landroid/widget/EditText;->setTypeface(Landroid/graphics/Typeface;)V

    const/high16 v6, 0x41800000    # 16.0f

    invoke-virtual {v4, v6}, Landroid/widget/EditText;->setTextSize(F)V

    iget v6, p0, Lcom/dofamine/oxide/MainActivity;->muted:I

    invoke-virtual {v4, v6}, Landroid/widget/EditText;->setHintTextColor(I)V

    const-string v6, "\u0412\u0432\u0435\u0434\u0438\u0442\u0435 \u043e\u0431\u0449\u0435\u0441\u0442\u0432\u0435\u043d\u043d\u044b\u0439 \u043a\u043b\u044e\u0447"

    const-string v7, "Enter public key"

    invoke-direct {p0, v6, v7}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    const/16 v6, 0x10

    invoke-direct {p0, v6}, Lcom/dofamine/oxide/MainActivity;->dp(I)I

    move-result v7

    const/4 v8, 0x0

    invoke-direct {p0, v6}, Lcom/dofamine/oxide/MainActivity;->dp(I)I

    move-result v6

    invoke-virtual {v4, v7, v8, v6, v8}, Landroid/widget/EditText;->setPadding(IIII)V

    iget v6, p0, Lcom/dofamine/oxide/MainActivity;->bg:I

    iget v7, p0, Lcom/dofamine/oxide/MainActivity;->line:I

    invoke-direct {p0, v6, v5, v7}, Lcom/dofamine/oxide/MainActivity;->surface(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v5, 0x11

    invoke-virtual {v4, v5}, Landroid/widget/EditText;->setInputType(I)V

    const/4 v5, 0x6

    invoke-virtual {v4, v5}, Landroid/widget/EditText;->setImeOptions(I)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v6, 0x38

    invoke-direct {p0, v6}, Lcom/dofamine/oxide/MainActivity;->dp(I)I

    move-result v6

    const/4 v7, -0x1

    invoke-direct {v5, v7, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 175
    const-string v5, "\u0417\u0434\u0435\u0441\u044c \u0432\u0432\u043e\u0434\u0438\u0442\u0441\u044f \u043e\u0431\u0449\u0435\u0441\u0442\u0432\u0435\u043d\u043d\u044b\u0439 \u043a\u043b\u044e\u0447, \u043d\u0435 VIP. VIP-\u043a\u043b\u044e\u0447 \u0430\u043a\u0442\u0438\u0432\u0438\u0440\u0443\u0435\u0442\u0441\u044f \u043e\u0442\u0434\u0435\u043b\u044c\u043d\u043e \u0432 \u0440\u0430\u0437\u0434\u0435\u043b\u0435 VIP."

    const-string v6, "Enter the public key here, not a VIP key. Activate VIP keys separately in the VIP section."

    invoke-direct {p0, v5, v6}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iget v6, p0, Lcom/dofamine/oxide/MainActivity;->muted:I

    const/16 v8, 0xd

    invoke-direct {p0, v5, v8, v6}, Lcom/dofamine/oxide/MainActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v5

    const/4 v6, -0x2

    invoke-direct {p0, v7, v6, v3}, Lcom/dofamine/oxide/MainActivity;->lp(III)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v9

    invoke-virtual {v2, v5, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 177
    iget-boolean v5, p0, Lcom/dofamine/oxide/MainActivity;->dark:Z

    if-eqz v5, :cond_b3

    const/16 v5, -0x685b

    goto :goto_b6

    :cond_b3
    const v5, -0x52d0bf

    :goto_b6
    const-string v9, ""

    invoke-direct {p0, v9, v8, v5}, Lcom/dofamine/oxide/MainActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v5

    const/16 v8, 0x8

    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setVisibility(I)V

    invoke-direct {p0, v7, v6, v3}, Lcom/dofamine/oxide/MainActivity;->lp(III)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v2, v5, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 179
    new-instance v3, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda25;

    invoke-direct {v3, p0, v4, v5}, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda25;-><init>(Lcom/dofamine/oxide/MainActivity;Landroid/widget/EditText;Landroid/widget/TextView;)V

    .line 181
    const-string v5, "\u041f\u0440\u043e\u0434\u043e\u043b\u0436\u0438\u0442\u044c"

    const-string v6, "Continue"

    invoke-direct {p0, v5, v6}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda26;

    invoke-direct {v6, v3}, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda26;-><init>(Ljava/lang/Runnable;)V

    invoke-direct {p0, v2, v5, v0, v6}, Lcom/dofamine/oxide/MainActivity;->button(Landroid/widget/LinearLayout;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/Button;

    new-instance v0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda27;

    invoke-direct {v0, v3}, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda27;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v4, v0}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    invoke-direct {p0, v1}, Lcom/dofamine/oxide/MainActivity;->footer(Landroid/widget/LinearLayout;)V

    .line 183
    return-void
.end method

.method private showMainScreen()V
    .registers 10

    .line 208
    iget-boolean v0, p0, Lcom/dofamine/oxide/MainActivity;->vipTab:Z

    if-eqz v0, :cond_8

    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->showVipScreen()V

    return-void

    .line 209
    :cond_8
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/dofamine/oxide/MainActivity;->page(Z)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 210
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 211
    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 212
    const/4 v3, -0x2

    const/16 v4, 0x14

    const/4 v5, -0x1

    invoke-direct {p0, v5, v3, v4}, Lcom/dofamine/oxide/MainActivity;->lp(III)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 213
    iget-boolean v3, p0, Lcom/dofamine/oxide/MainActivity;->nonRootTab:Z

    new-instance v4, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda48;

    invoke-direct {v4, p0}, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda48;-><init>(Lcom/dofamine/oxide/MainActivity;)V

    const-string v5, "Non Root"

    invoke-direct {p0, v2, v5, v3, v4}, Lcom/dofamine/oxide/MainActivity;->button(Landroid/widget/LinearLayout;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v3

    .line 214
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v5, 0x30

    invoke-direct {p0, v5}, Lcom/dofamine/oxide/MainActivity;->dp(I)I

    move-result v5

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v4, v0, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/4 v5, 0x4

    invoke-direct {p0, v5}, Lcom/dofamine/oxide/MainActivity;->dp(I)I

    move-result v6

    invoke-direct {p0, v5}, Lcom/dofamine/oxide/MainActivity;->dp(I)I

    move-result v7

    const/16 v8, 0x8

    invoke-direct {p0, v8}, Lcom/dofamine/oxide/MainActivity;->dp(I)I

    move-result v8

    invoke-virtual {v4, v6, v0, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    invoke-virtual {v3, v4}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-boolean v4, p0, Lcom/dofamine/oxide/MainActivity;->nonRootTab:Z

    invoke-virtual {v3, v4}, Landroid/widget/Button;->setSelected(Z)V

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Landroid/widget/Button;->setSingleLine(Z)V

    const/high16 v6, 0x41500000    # 13.0f

    invoke-virtual {v3, v6}, Landroid/widget/Button;->setTextSize(F)V

    invoke-direct {p0, v5}, Lcom/dofamine/oxide/MainActivity;->dp(I)I

    move-result v6

    invoke-direct {p0, v5}, Lcom/dofamine/oxide/MainActivity;->dp(I)I

    move-result v5

    invoke-virtual {v3, v6, v0, v5, v0}, Landroid/widget/Button;->setPadding(IIII)V

    .line 215
    const-string v3, "Root"

    invoke-direct {p0, v2, v3, v0}, Lcom/dofamine/oxide/MainActivity;->addEditionTab(Landroid/widget/LinearLayout;Ljava/lang/String;Z)V

    const-string v0, "VIP"

    invoke-direct {p0, v2, v0, v4}, Lcom/dofamine/oxide/MainActivity;->addEditionTab(Landroid/widget/LinearLayout;Ljava/lang/String;Z)V

    .line 216
    iget-boolean v0, p0, Lcom/dofamine/oxide/MainActivity;->nonRootTab:Z

    if-eqz v0, :cond_7a

    invoke-direct {p0, v1}, Lcom/dofamine/oxide/MainActivity;->showNonRoot(Landroid/widget/LinearLayout;)V

    return-void

    .line 217
    :cond_7a
    invoke-direct {p0, v1}, Lcom/dofamine/oxide/MainActivity;->showRoot(Landroid/widget/LinearLayout;)V

    .line 218
    return-void
.end method

.method private showMicroGLogin()V
    .registers 3

    .line 283
    new-instance v0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda60;

    invoke-direct {v0}, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda60;-><init>()V

    const/4 v1, 0x1

    invoke-direct {p0, v1, v0}, Lcom/dofamine/oxide/MainActivity;->runTask(ILcom/dofamine/oxide/MainActivity$Job;)V

    .line 284
    return-void
.end method

.method private showNonRoot(Landroid/widget/LinearLayout;)V
    .registers 10

    .line 240
    invoke-static {}, Lcom/dofamine/oxide/UnifiedBridge;->gameStatus()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/dofamine/oxide/MainActivity;->pill(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    .line 241
    invoke-direct {p0, p1}, Lcom/dofamine/oxide/MainActivity;->card(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v0

    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v2, 0x10

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 242
    const/16 v3, 0xd

    iget v4, p0, Lcom/dofamine/oxide/MainActivity;->muted:I

    const-string v5, "\u25cf"

    invoke-direct {p0, v5, v3, v4}, Lcom/dofamine/oxide/MainActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, p0, Lcom/dofamine/oxide/MainActivity;->statusDot:Landroid/widget/TextView;

    iget-object v3, p0, Lcom/dofamine/oxide/MainActivity;->statusDot:Landroid/widget/TextView;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v5, 0x16

    invoke-direct {p0, v5}, Lcom/dofamine/oxide/MainActivity;->dp(I)I

    move-result v5

    const/4 v6, -0x2

    invoke-direct {v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 243
    const/16 v3, 0xe

    iget v4, p0, Lcom/dofamine/oxide/MainActivity;->ink:I

    const-string v5, "\u0413\u043e\u0442\u043e\u0432\u043e \u043a \u0437\u0430\u043f\u0443\u0441\u043a\u0443"

    invoke-direct {p0, v5, v3, v4}, Lcom/dofamine/oxide/MainActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, p0, Lcom/dofamine/oxide/MainActivity;->status:Landroid/widget/TextView;

    iget-object v3, p0, Lcom/dofamine/oxide/MainActivity;->status:Landroid/widget/TextView;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v7, 0x0

    invoke-direct {v4, v7, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 244
    const/16 v3, 0xc

    iget v4, p0, Lcom/dofamine/oxide/MainActivity;->accent:I

    const-string v5, "\u041f\u043e\u0434\u0440\u043e\u0431\u043d\u0435\u0435"

    invoke-direct {p0, v5, v3, v4}, Lcom/dofamine/oxide/MainActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, p0, Lcom/dofamine/oxide/MainActivity;->details:Landroid/widget/TextView;

    iget-object v3, p0, Lcom/dofamine/oxide/MainActivity;->details:Landroid/widget/TextView;

    const/16 v4, 0x8

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setVisibility(I)V

    iget-object v3, p0, Lcom/dofamine/oxide/MainActivity;->details:Landroid/widget/TextView;

    new-instance v4, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda73;

    invoke-direct {v4, p0}, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda73;-><init>(Lcom/dofamine/oxide/MainActivity;)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v3, p0, Lcom/dofamine/oxide/MainActivity;->details:Landroid/widget/TextView;

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 245
    new-instance v1, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda74;

    invoke-direct {v1, p0}, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda74;-><init>(Lcom/dofamine/oxide/MainActivity;)V

    const-string v3, "\u0421\u0431\u0440\u043e\u0441\u0438\u0442\u044c \u0431\u0430\u043d ID"

    invoke-direct {p0, v0, v3, v7, v1}, Lcom/dofamine/oxide/MainActivity;->button(Landroid/widget/LinearLayout;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/Button;

    .line 246
    new-instance v1, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda75;

    invoke-direct {v1, p0}, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda75;-><init>(Lcom/dofamine/oxide/MainActivity;)V

    iget-boolean v3, p0, Lcom/dofamine/oxide/MainActivity;->vipTab:Z

    if-eqz v3, :cond_86

    const-string v3, "\u0417\u0430\u043f\u0443\u0441\u0442\u0438\u0442\u044c VIP"

    goto :goto_88

    :cond_86
    const-string v3, "\u0417\u0430\u043f\u0443\u0441\u0442\u0438\u0442\u044c \u0441\u043e\u0444\u0442"

    :goto_88
    const/4 v4, 0x1

    invoke-direct {p0, v0, v3, v4, v1}, Lcom/dofamine/oxide/MainActivity;->button(Landroid/widget/LinearLayout;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v1

    iput-object v1, p0, Lcom/dofamine/oxide/MainActivity;->start:Landroid/widget/Button;

    .line 247
    const-string v1, "\u0417\u0430\u043f\u0443\u0441\u0442\u0438\u0442\u044c \u0438\u0433\u0440\u0443 \u0431\u0435\u0437 \u0441\u043e\u0444\u0442\u0430"

    const-string v3, "Launch game without software"

    invoke-direct {p0, v1, v3}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v3, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda76;

    invoke-direct {v3, p0}, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda76;-><init>(Lcom/dofamine/oxide/MainActivity;)V

    invoke-direct {p0, v0, v1, v7, v3}, Lcom/dofamine/oxide/MainActivity;->button(Landroid/widget/LinearLayout;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v1

    iput-object v1, p0, Lcom/dofamine/oxide/MainActivity;->openGame:Landroid/widget/Button;

    .line 248
    iget-boolean v1, p0, Lcom/dofamine/oxide/MainActivity;->vipTab:Z

    if-eqz v1, :cond_b0

    new-instance v1, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda77;

    invoke-direct {v1, p0}, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda77;-><init>(Lcom/dofamine/oxide/MainActivity;)V

    const-string v3, "\u0410\u043a\u0442\u0438\u0432\u0438\u0440\u043e\u0432\u0430\u0442\u044c / \u0438\u0437\u043c\u0435\u043d\u0438\u0442\u044c VIP-\u043a\u043b\u044e\u0447"

    invoke-direct {p0, v0, v3, v7, v1}, Lcom/dofamine/oxide/MainActivity;->button(Landroid/widget/LinearLayout;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/Button;

    .line 249
    :cond_b0
    invoke-direct {p0, p1}, Lcom/dofamine/oxide/MainActivity;->card(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v1

    const-string v3, "\u0412\u0445\u043e\u0434 \u0432 \u0430\u043a\u043a\u0430\u0443\u043d\u0442"

    iget v4, p0, Lcom/dofamine/oxide/MainActivity;->ink:I

    invoke-direct {p0, v3, v2, v4}, Lcom/dofamine/oxide/MainActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    invoke-static {p0}, Lcom/dofamine/oxide/BrandFonts;->bold(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 250
    new-instance v2, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda78;

    invoke-direct {v2, p0}, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda78;-><init>(Lcom/dofamine/oxide/MainActivity;)V

    const-string v3, "\u0412\u043e\u0439\u0442\u0438 \u0447\u0435\u0440\u0435\u0437 Google"

    invoke-direct {p0, v1, v3, v7, v2}, Lcom/dofamine/oxide/MainActivity;->button(Landroid/widget/LinearLayout;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/Button;

    .line 251
    new-instance v2, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda79;

    invoke-direct {v2, p0}, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda79;-><init>(Lcom/dofamine/oxide/MainActivity;)V

    const-string v3, "\u0421\u043e\u0437\u0434\u0430\u0442\u044c \u043f\u0440\u043e\u0444\u0438\u043b\u044c Play Games"

    invoke-direct {p0, v1, v3, v7, v2}, Lcom/dofamine/oxide/MainActivity;->button(Landroid/widget/LinearLayout;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/Button;

    .line 252
    new-instance v2, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda80;

    invoke-direct {v2, p0}, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda80;-><init>(Lcom/dofamine/oxide/MainActivity;)V

    const-string v3, "\u0412\u043e\u0439\u0442\u0438 \u0447\u0435\u0440\u0435\u0437 LINE"

    invoke-direct {p0, v1, v3, v7, v2}, Lcom/dofamine/oxide/MainActivity;->button(Landroid/widget/LinearLayout;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/Button;

    .line 253
    new-instance v2, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda81;

    invoke-direct {v2, p0}, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda81;-><init>(Lcom/dofamine/oxide/MainActivity;)V

    const-string v3, "\u0412\u043e\u0439\u0442\u0438 \u0447\u0435\u0440\u0435\u0437 Discord"

    invoke-direct {p0, v1, v3, v7, v2}, Lcom/dofamine/oxide/MainActivity;->button(Landroid/widget/LinearLayout;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/Button;

    .line 254
    new-instance v1, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda82;

    invoke-direct {v1, p0}, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda82;-><init>(Lcom/dofamine/oxide/MainActivity;)V

    const-string v2, "\u041e\u0441\u0442\u0430\u043d\u043e\u0432\u0438\u0442\u044c \u0441\u043e\u0444\u0442"

    invoke-direct {p0, v0, v2, v7, v1}, Lcom/dofamine/oxide/MainActivity;->button(Landroid/widget/LinearLayout;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v0

    iput-object v0, p0, Lcom/dofamine/oxide/MainActivity;->stop:Landroid/widget/Button;

    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity;->stop:Landroid/widget/Button;

    iget-boolean v1, p0, Lcom/dofamine/oxide/MainActivity;->dark:Z

    if-eqz v1, :cond_105

    const v1, -0xcaded7

    goto :goto_108

    :cond_105
    const v1, -0x31413

    :goto_108
    iget-boolean v2, p0, Lcom/dofamine/oxide/MainActivity;->dark:Z

    if-eqz v2, :cond_10f

    const/16 v2, -0x685b

    goto :goto_112

    :cond_10f
    const v2, -0x52d0bf

    :goto_112
    invoke-direct {p0, v0, v1, v2, v7}, Lcom/dofamine/oxide/MainActivity;->styleButton(Landroid/widget/Button;III)V

    .line 255
    invoke-direct {p0, p1}, Lcom/dofamine/oxide/MainActivity;->footer(Landroid/widget/LinearLayout;)V

    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->renderSession()V

    .line 256
    return-void
.end method

.method private showPlayGamesProfile()V
    .registers 4

    .line 270
    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->dialogBuilder()Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "\u0418\u0433\u0440\u043e\u0432\u043e\u0439 \u043f\u0440\u043e\u0444\u0438\u043b\u044c Google"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 271
    const-string v1, "\u041e\u0442\u043a\u0440\u043e\u0435\u0442\u0441\u044f \u043e\u0444\u0438\u0446\u0438\u0430\u043b\u044c\u043d\u044b\u0439 Google Play Games \u043d\u0430 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0435. \u0412\u044b\u0431\u0435\u0440\u0438 \u0442\u043e\u0442 \u0436\u0435 Google-\u0430\u043a\u043a\u0430\u0443\u043d\u0442, \u043a\u043e\u0442\u043e\u0440\u044b\u0439 \u0434\u043e\u0431\u0430\u0432\u043b\u0435\u043d \u0432 \u0432\u0438\u0440\u0442\u0443\u0430\u043b\u043a\u0443, \u0438 \u0437\u0430\u0432\u0435\u0440\u0448\u0438 \u0441\u043e\u0437\u0434\u0430\u043d\u0438\u0435 \u0438\u0433\u0440\u043e\u0432\u043e\u0433\u043e \u043f\u0440\u043e\u0444\u0438\u043b\u044f. \u0417\u0430\u0442\u0435\u043c \u0432\u0435\u0440\u043d\u0438\u0441\u044c \u0432 \u043b\u043e\u0430\u0434\u0435\u0440 \u0438 \u043f\u043e\u0432\u0442\u043e\u0440\u0438 \u0432\u0445\u043e\u0434 \u0432 Oxide.\n\n\u0414\u043e\u0431\u0430\u0432\u043b\u0435\u043d\u0438\u0435 \u0430\u043a\u043a\u0430\u0443\u043d\u0442\u0430 \u0432 microG \u0441\u0430\u043c\u043e \u043f\u043e \u0441\u0435\u0431\u0435 \u043d\u0435 \u0441\u043e\u0437\u0434\u0430\u0451\u0442 \u0438\u0433\u0440\u043e\u0432\u043e\u0439 \u043f\u0440\u043e\u0444\u0438\u043b\u044c. \u0415\u0441\u043b\u0438 \u043f\u0440\u043e\u0444\u0438\u043b\u044c \u0443\u0436\u0435 \u0435\u0441\u0442\u044c, \u043f\u0440\u0438\u0447\u0438\u043d\u0430 \u043e\u0448\u0438\u0431\u043a\u0438 \u0442\u0440\u0435\u0431\u0443\u0435\u0442 \u043e\u0442\u0434\u0435\u043b\u044c\u043d\u043e\u0439 \u043f\u0440\u043e\u0432\u0435\u0440\u043a\u0438."

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 272
    const-string v1, "\u041e\u0442\u043c\u0435\u043d\u0430"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda52;

    invoke-direct {v1, p0}, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda52;-><init>(Lcom/dofamine/oxide/MainActivity;)V

    .line 273
    const-string v2, "\u041e\u0442\u043a\u0440\u044b\u0442\u044c Play Games"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 280
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 281
    return-void
.end method

.method private showRecording()V
    .registers 17

    .line 461
    move-object/from16 v0, p0

    invoke-direct {v0}, Lcom/dofamine/oxide/MainActivity;->hasAccess()Z

    move-result v1

    if-nez v1, :cond_c

    invoke-direct {v0}, Lcom/dofamine/oxide/MainActivity;->showKeyScreen()V

    return-void

    :cond_c
    invoke-direct {v0}, Lcom/dofamine/oxide/MainActivity;->palette()V

    .line 462
    iget-object v1, v0, Lcom/dofamine/oxide/MainActivity;->recordDialog:Landroid/app/Dialog;

    if-eqz v1, :cond_18

    iget-object v1, v0, Lcom/dofamine/oxide/MainActivity;->recordDialog:Landroid/app/Dialog;

    invoke-virtual {v1}, Landroid/app/Dialog;->dismiss()V

    :cond_18
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v3, 0x14

    invoke-direct {v0, v3}, Lcom/dofamine/oxide/MainActivity;->dp(I)I

    move-result v4

    const/16 v5, 0x8

    invoke-direct {v0, v5}, Lcom/dofamine/oxide/MainActivity;->dp(I)I

    move-result v6

    invoke-direct {v0, v3}, Lcom/dofamine/oxide/MainActivity;->dp(I)I

    move-result v3

    const/16 v7, 0x10

    invoke-direct {v0, v7}, Lcom/dofamine/oxide/MainActivity;->dp(I)I

    move-result v8

    invoke-virtual {v1, v4, v6, v3, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 463
    invoke-direct {v0}, Lcom/dofamine/oxide/MainActivity;->recordingPrefs()Landroid/content/SharedPreferences;

    move-result-object v3

    sget-object v4, Lcom/dofamine/oxide/ScreenRecordService;->SESSION:Lcom/dofamine/oxide/RecordingSession;

    invoke-virtual {v4}, Lcom/dofamine/oxide/RecordingSession;->busy()Z

    move-result v4

    .line 464
    const-string v6, "\u0418\u0441\u0445\u043e\u0434\u043d\u043e\u0435"

    const-string v8, "Native"

    invoke-direct {v0, v6, v8}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v8, "720p"

    const-string v9, "1080p"

    filled-new-array {v8, v9, v6}, [Ljava/lang/String;

    move-result-object v6

    const-string v8, "30 FPS"

    const-string v9, "60 FPS"

    const-string v10, "24 FPS"

    filled-new-array {v10, v8, v9}, [Ljava/lang/String;

    move-result-object v8

    const-string v14, "24 Mbps"

    const-string v15, "32 Mbps"

    const-string v9, "4 Mbps"

    const-string v10, "6 Mbps"

    const-string v11, "8 Mbps"

    const-string v12, "12 Mbps"

    const-string v13, "16 Mbps"

    filled-new-array/range {v9 .. v15}, [Ljava/lang/String;

    move-result-object v9

    const-string v10, "\u0410\u043b\u044c\u0431\u043e\u043c\u043d\u0430\u044f \u00b7 \u0434\u043b\u044f \u0438\u0433\u0440\u044b"

    const-string v11, "Landscape \u00b7 game"

    invoke-direct {v0, v10, v11}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    const-string v11, "\u041a\u0430\u043a \u044d\u043a\u0440\u0430\u043d"

    const-string v12, "Match display"

    invoke-direct {v0, v11, v12}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    filled-new-array {v10, v11}, [Ljava/lang/String;

    move-result-object v10

    .line 465
    const/4 v13, 0x2

    const/4 v15, 0x0

    if-nez v4, :cond_153

    .line 466
    const-string v11, "\u041a\u0430\u0447\u0435\u0441\u0442\u0432\u043e"

    const-string v12, "Quality"

    invoke-direct {v0, v11, v12}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    const-string v12, "quality"

    const/4 v5, 0x3

    invoke-static {v3, v12, v5, v15}, Lcom/dofamine/oxide/ScreenRecordService;->index(Landroid/content/SharedPreferences;Ljava/lang/String;II)I

    move-result v12

    aget-object v12, v6, v12

    new-instance v14, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda40;

    invoke-direct {v14, v0, v6}, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda40;-><init>(Lcom/dofamine/oxide/MainActivity;[Ljava/lang/String;)V

    invoke-direct {v0, v1, v11, v12, v14}, Lcom/dofamine/oxide/MainActivity;->settingRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    .line 467
    const-string v6, "fps"

    invoke-static {v3, v6, v5, v2}, Lcom/dofamine/oxide/ScreenRecordService;->index(Landroid/content/SharedPreferences;Ljava/lang/String;II)I

    move-result v5

    aget-object v5, v8, v5

    new-instance v6, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda41;

    invoke-direct {v6, v0, v8}, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda41;-><init>(Lcom/dofamine/oxide/MainActivity;[Ljava/lang/String;)V

    const-string v8, "FPS"

    invoke-direct {v0, v1, v8, v5, v6}, Lcom/dofamine/oxide/MainActivity;->settingRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    .line 468
    const-string v5, "\u0411\u0438\u0442\u0440\u0435\u0439\u0442"

    const-string v6, "Bitrate"

    invoke-direct {v0, v5, v6}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "bitrate"

    const/4 v8, 0x7

    invoke-static {v3, v6, v8, v13}, Lcom/dofamine/oxide/ScreenRecordService;->index(Landroid/content/SharedPreferences;Ljava/lang/String;II)I

    move-result v6

    aget-object v6, v9, v6

    new-instance v8, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda42;

    invoke-direct {v8, v0, v9}, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda42;-><init>(Lcom/dofamine/oxide/MainActivity;[Ljava/lang/String;)V

    invoke-direct {v0, v1, v5, v6, v8}, Lcom/dofamine/oxide/MainActivity;->settingRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    .line 469
    const-string v5, "\u041e\u0440\u0438\u0435\u043d\u0442\u0430\u0446\u0438\u044f"

    const-string v6, "Orientation"

    invoke-direct {v0, v5, v6}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "orientation"

    invoke-static {v3, v6, v13, v15}, Lcom/dofamine/oxide/ScreenRecordService;->index(Landroid/content/SharedPreferences;Ljava/lang/String;II)I

    move-result v6

    aget-object v6, v10, v6

    new-instance v8, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda43;

    invoke-direct {v8, v0, v10}, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda43;-><init>(Lcom/dofamine/oxide/MainActivity;[Ljava/lang/String;)V

    invoke-direct {v0, v1, v5, v6, v8}, Lcom/dofamine/oxide/MainActivity;->settingRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    .line 470
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    const-string v6, "\u041c\u0438\u043a\u0440\u043e\u0444\u043e\u043d"

    const-string v8, "Microphone"

    invoke-direct {v0, v6, v8}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const/16 v8, 0xf

    iget v9, v0, Lcom/dofamine/oxide/MainActivity;->ink:I

    invoke-direct {v0, v6, v8, v9}, Lcom/dofamine/oxide/MainActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v6

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v9, 0x34

    invoke-direct {v0, v9}, Lcom/dofamine/oxide/MainActivity;->dp(I)I

    move-result v9

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-direct {v8, v15, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v5, v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setGravity(I)V

    new-instance v7, Landroid/widget/Switch;

    invoke-direct {v7, v0}, Landroid/widget/Switch;-><init>(Landroid/content/Context;)V

    invoke-virtual {v6}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v6

    invoke-virtual {v7, v6}, Landroid/widget/Switch;->setContentDescription(Ljava/lang/CharSequence;)V

    const-string v6, "mic"

    invoke-interface {v3, v6, v15}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v6

    invoke-virtual {v7, v6}, Landroid/widget/Switch;->setChecked(Z)V

    new-instance v6, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda44;

    invoke-direct {v6, v3}, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda44;-><init>(Landroid/content/SharedPreferences;)V

    invoke-virtual {v7, v6}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 471
    const-string v5, "\u0412\u0438\u0434\u0435\u043e \u0432\u0441\u0435\u0433\u043e \u044d\u043a\u0440\u0430\u043d\u0430 \u0441 \u043e\u0432\u0435\u0440\u043b\u0435\u0435\u043c. \u0411\u0435\u0437 \u043c\u0438\u043a\u0440\u043e\u0444\u043e\u043d\u0430 \u2014 \u0431\u0435\u0437 \u0437\u0432\u0443\u043a\u0430. \u0415\u0441\u043b\u0438 \u043a\u043e\u0434\u0435\u043a \u043d\u0435 \u043f\u043e\u0434\u0434\u0435\u0440\u0436\u0438\u0432\u0430\u0435\u0442 \u0440\u0435\u0436\u0438\u043c, \u043f\u0430\u0440\u0430\u043c\u0435\u0442\u0440\u044b \u0431\u0443\u0434\u0443\u0442 \u0441\u043d\u0438\u0436\u0435\u043d\u044b."

    const-string v6, "Full screen video with overlay. Audio is off unless microphone is enabled. Unsupported encoder settings are reduced."

    invoke-direct {v0, v5, v6}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iget v6, v0, Lcom/dofamine/oxide/MainActivity;->muted:I

    const/16 v7, 0xc

    invoke-direct {v0, v5, v7, v6}, Lcom/dofamine/oxide/MainActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v5

    const/16 v6, 0x8

    invoke-direct {v0, v6}, Lcom/dofamine/oxide/MainActivity;->dp(I)I

    move-result v7

    invoke-direct {v0, v6}, Lcom/dofamine/oxide/MainActivity;->dp(I)I

    move-result v6

    invoke-virtual {v5, v15, v7, v15, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 472
    goto :goto_1c8

    :cond_153
    sget-object v5, Lcom/dofamine/oxide/ScreenRecordService;->SESSION:Lcom/dofamine/oxide/RecordingSession;

    invoke-virtual {v5}, Lcom/dofamine/oxide/RecordingSession;->state()I

    move-result v5

    if-ne v5, v13, :cond_160

    const-string v5, "\u0418\u0434\u0451\u0442 \u0437\u0430\u043f\u0438\u0441\u044c"

    const-string v6, "Recording"

    goto :goto_164

    :cond_160
    const-string v5, "\u041f\u043e\u0434\u0433\u043e\u0442\u043e\u0432\u043a\u0430 / \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u0435\u2026"

    const-string v6, "Preparing / saving\u2026"

    :goto_164
    invoke-direct {v0, v5, v6}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const/16 v6, 0x12

    iget v7, v0, Lcom/dofamine/oxide/MainActivity;->accent:I

    invoke-direct {v0, v5, v6, v7}, Lcom/dofamine/oxide/MainActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v5

    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    sget-object v5, Lcom/dofamine/oxide/ScreenRecordService;->actual:Lcom/dofamine/oxide/RecordingProfile;

    if-eqz v5, :cond_1c8

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    iget v7, v5, Lcom/dofamine/oxide/RecordingProfile;->width:I

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " \u00d7 "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget v7, v5, Lcom/dofamine/oxide/RecordingProfile;->height:I

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " \u00b7 "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget v7, v5, Lcom/dofamine/oxide/RecordingProfile;->fps:I

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " FPS \u00b7 "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget v5, v5, Lcom/dofamine/oxide/RecordingProfile;->bitrate:I

    int-to-float v5, v5

    const v7, 0x49742400    # 1000000.0f

    div-float/2addr v5, v7

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " Mbps"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const/16 v6, 0xd

    iget v7, v0, Lcom/dofamine/oxide/MainActivity;->muted:I

    invoke-direct {v0, v5, v6, v7}, Lcom/dofamine/oxide/MainActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v5

    const/4 v6, -0x2

    const/4 v7, -0x1

    const/16 v8, 0xc

    invoke-direct {v0, v7, v6, v8}, Lcom/dofamine/oxide/MainActivity;->lp(III)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v9

    invoke-virtual {v1, v5, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 473
    :cond_1c8
    :goto_1c8
    sget-object v5, Lcom/dofamine/oxide/ScreenRecordService;->SESSION:Lcom/dofamine/oxide/RecordingSession;

    invoke-virtual {v5}, Lcom/dofamine/oxide/RecordingSession;->error()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    const-string v7, ""

    if-eqz v6, :cond_1dc

    const-string v5, "last_error"

    invoke-interface {v3, v5, v7}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    :cond_1dc
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_1fe

    iget-boolean v6, v0, Lcom/dofamine/oxide/MainActivity;->dark:Z

    if-eqz v6, :cond_1e9

    const/16 v6, -0x685b

    goto :goto_1ec

    :cond_1e9
    const v6, -0x52d0bf

    :goto_1ec
    const/16 v8, 0xc

    invoke-direct {v0, v5, v8, v6}, Lcom/dofamine/oxide/MainActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v5

    invoke-virtual {v5, v2}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    const/4 v2, -0x1

    const/4 v6, -0x2

    invoke-direct {v0, v2, v6, v8}, Lcom/dofamine/oxide/MainActivity;->lp(III)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v1, v5, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 474
    :cond_1fe
    const-string v2, "\u0418\u0441\u0442\u043e\u0440\u0438\u044f \u0437\u0430\u043f\u0438\u0441\u0435\u0439"

    const-string v5, "Recording history"

    invoke-direct {v0, v2, v5}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v5, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda45;

    invoke-direct {v5, v0}, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda45;-><init>(Lcom/dofamine/oxide/MainActivity;)V

    invoke-direct {v0, v1, v2, v15, v5}, Lcom/dofamine/oxide/MainActivity;->button(Landroid/widget/LinearLayout;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/Button;

    .line 475
    const-string v2, "last_uri"

    invoke-interface {v3, v2, v7}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_22a

    const-string v3, "\u041f\u043e\u0441\u043b\u0435\u0434\u043d\u044f\u044f \u0437\u0430\u043f\u0438\u0441\u044c \u2197"

    const-string v5, "Last recording \u2197"

    invoke-direct {v0, v3, v5}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v5, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda46;

    invoke-direct {v5, v0, v2}, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda46;-><init>(Lcom/dofamine/oxide/MainActivity;Ljava/lang/String;)V

    invoke-direct {v0, v1, v3, v15, v5}, Lcom/dofamine/oxide/MainActivity;->button(Landroid/widget/LinearLayout;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/Button;

    .line 476
    :cond_22a
    new-instance v2, Landroid/widget/ScrollView;

    invoke-direct {v2, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    invoke-direct {v0}, Lcom/dofamine/oxide/MainActivity;->dialogBuilder()Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v3, "\u0417\u0430\u043f\u0438\u0441\u044c \u044d\u043a\u0440\u0430\u043d\u0430"

    const-string v5, "Screen recording"

    invoke-direct {v0, v3, v5}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "\u0413\u043e\u0442\u043e\u0432\u043e"

    const-string v3, "Done"

    invoke-direct {v0, v2, v3}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    if-eqz v4, :cond_25a

    const-string v2, "\u041e\u0441\u0442\u0430\u043d\u043e\u0432\u0438\u0442\u044c"

    const-string v5, "Stop"

    goto :goto_25e

    :cond_25a
    const-string v2, "\u041d\u0430\u0447\u0430\u0442\u044c \u0437\u0430\u043f\u0438\u0441\u044c"

    const-string v5, "Start recording"

    :goto_25e
    invoke-direct {v0, v2, v5}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v1

    iput-object v1, v0, Lcom/dofamine/oxide/MainActivity;->recordDialog:Landroid/app/Dialog;

    new-instance v2, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda47;

    invoke-direct {v2, v0, v1, v4}, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda47;-><init>(Lcom/dofamine/oxide/MainActivity;Landroid/app/AlertDialog;Z)V

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog;->setOnShowListener(Landroid/content/DialogInterface$OnShowListener;)V

    invoke-virtual {v1}, Landroid/app/AlertDialog;->show()V

    .line 477
    return-void
.end method

.method private showRestartAfterIdReset()V
    .registers 4

    .line 337
    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "id_restart_pending"

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 338
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_62

    invoke-virtual {p0}, Lcom/dofamine/oxide/MainActivity;->isFinishing()Z

    move-result v1

    if-nez v1, :cond_62

    invoke-virtual {p0}, Lcom/dofamine/oxide/MainActivity;->isDestroyed()Z

    move-result v1

    if-nez v1, :cond_62

    iget-object v1, p0, Lcom/dofamine/oxide/MainActivity;->idNotice:Landroid/app/Dialog;

    if-eqz v1, :cond_2b

    iget-object v1, p0, Lcom/dofamine/oxide/MainActivity;->idNotice:Landroid/app/Dialog;

    invoke-virtual {v1}, Landroid/app/Dialog;->isShowing()Z

    move-result v1

    if-eqz v1, :cond_2b

    goto :goto_62

    .line 339
    :cond_2b
    const-string v1, "phone"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_36

    const-string v0, "\u0418\u0434\u0435\u043d\u0442\u0438\u0444\u0438\u043a\u0430\u0442\u043e\u0440 \u0438\u0433\u0440\u044b \u043e\u0431\u043d\u043e\u0432\u043b\u0451\u043d. \u041f\u0435\u0440\u0435\u0437\u0430\u0433\u0440\u0443\u0437\u0438\u0442\u0435 \u0442\u0435\u043b\u0435\u0444\u043e\u043d."

    goto :goto_38

    :cond_36
    const-string v0, "\u0418\u0434\u0435\u043d\u0442\u0438\u0444\u0438\u043a\u0430\u0442\u043e\u0440 \u0438\u0433\u0440\u044b \u043e\u0431\u043d\u043e\u0432\u043b\u0451\u043d. \u041f\u0435\u0440\u0435\u0437\u0430\u043f\u0443\u0441\u0442\u0438\u0442\u0435 \u0441\u043e\u0444\u0442."

    .line 340
    :goto_38
    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->dialogBuilder()Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "\u0421\u0431\u0440\u043e\u0441 \u0437\u0430\u0432\u0435\u0440\u0448\u0451\u043d"

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda69;

    invoke-direct {v1, p0}, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda69;-><init>(Lcom/dofamine/oxide/MainActivity;)V

    .line 341
    const-string v2, "\u041f\u043e\u043d\u044f\u0442\u043d\u043e"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    .line 342
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->setCancelable(Z)V

    iput-object v0, p0, Lcom/dofamine/oxide/MainActivity;->idNotice:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    invoke-direct {p0, v0}, Lcom/dofamine/oxide/MainActivity;->polishDialog(Landroid/app/AlertDialog;)V

    .line 343
    return-void

    .line 338
    :cond_62
    :goto_62
    return-void
.end method

.method private showRoot(Landroid/widget/LinearLayout;)V
    .registers 12

    .line 220
    const-string v0, ""

    .line 221
    const/4 v1, 0x1

    const/4 v2, 0x0

    :try_start_4
    invoke-virtual {p0}, Lcom/dofamine/oxide/MainActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v3

    const-string v4, "com.catsbit.oxidesurvivalisland"

    invoke-virtual {v3, v4, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v3

    iget-object v4, v3, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    if-nez v4, :cond_14

    move-object v3, v0

    goto :goto_16

    :cond_14
    iget-object v3, v3, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;
    :try_end_16
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_16} :catch_18

    :goto_16
    move v4, v1

    goto :goto_1b

    :catch_18
    move-exception v3

    move-object v3, v0

    move v4, v2

    .line 222
    :goto_1b
    if-eqz v4, :cond_4b

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "OXIDE"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_2f

    goto :goto_42

    :cond_2f
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "  \u00b7  "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_42
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_53

    :cond_4b
    const-string v0, "OXIDE \u041d\u0415 \u041d\u0410\u0419\u0414\u0415\u041d\u0410"

    const-string v3, "OXIDE NOT FOUND"

    invoke-direct {p0, v0, v3}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_53
    invoke-direct {p0, p1, v0}, Lcom/dofamine/oxide/MainActivity;->pill(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    .line 223
    invoke-direct {p0, p1}, Lcom/dofamine/oxide/MainActivity;->card(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v0

    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v4, 0x10

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 224
    const/16 v4, 0xd

    iget v5, p0, Lcom/dofamine/oxide/MainActivity;->muted:I

    const-string v6, "\u25cf"

    invoke-direct {p0, v6, v4, v5}, Lcom/dofamine/oxide/MainActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, p0, Lcom/dofamine/oxide/MainActivity;->statusDot:Landroid/widget/TextView;

    iget-object v4, p0, Lcom/dofamine/oxide/MainActivity;->statusDot:Landroid/widget/TextView;

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v6, 0x16

    invoke-direct {p0, v6}, Lcom/dofamine/oxide/MainActivity;->dp(I)I

    move-result v6

    const/4 v7, -0x2

    invoke-direct {v5, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v4, "\u0413\u043e\u0442\u043e\u0432\u043e \u043a \u0437\u0430\u043f\u0443\u0441\u043a\u0443"

    const-string v5, "Ready"

    invoke-direct {p0, v4, v5}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/16 v5, 0xe

    iget v6, p0, Lcom/dofamine/oxide/MainActivity;->ink:I

    invoke-direct {p0, v4, v5, v6}, Lcom/dofamine/oxide/MainActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, p0, Lcom/dofamine/oxide/MainActivity;->status:Landroid/widget/TextView;

    iget-object v4, p0, Lcom/dofamine/oxide/MainActivity;->status:Landroid/widget/TextView;

    invoke-static {p0}, Lcom/dofamine/oxide/BrandFonts;->bold(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    iget-object v4, p0, Lcom/dofamine/oxide/MainActivity;->status:Landroid/widget/TextView;

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v5, v2, v7, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 225
    const-string v4, "\u041f\u043e\u0434\u0440\u043e\u0431\u043d\u0435\u0435"

    const-string v5, "Details"

    invoke-direct {p0, v4, v5}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iget v5, p0, Lcom/dofamine/oxide/MainActivity;->accent:I

    const/16 v6, 0xc

    invoke-direct {p0, v4, v6, v5}, Lcom/dofamine/oxide/MainActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, p0, Lcom/dofamine/oxide/MainActivity;->details:Landroid/widget/TextView;

    iget-object v4, p0, Lcom/dofamine/oxide/MainActivity;->details:Landroid/widget/TextView;

    const/16 v5, 0x8

    invoke-direct {p0, v5}, Lcom/dofamine/oxide/MainActivity;->dp(I)I

    move-result v7

    invoke-direct {p0, v5}, Lcom/dofamine/oxide/MainActivity;->dp(I)I

    move-result v8

    invoke-direct {p0, v5}, Lcom/dofamine/oxide/MainActivity;->dp(I)I

    move-result v9

    invoke-virtual {v4, v7, v8, v2, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    iget-object v4, p0, Lcom/dofamine/oxide/MainActivity;->details:Landroid/widget/TextView;

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setVisibility(I)V

    iget-object v4, p0, Lcom/dofamine/oxide/MainActivity;->details:Landroid/widget/TextView;

    new-instance v7, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda29;

    invoke-direct {v7, p0}, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda29;-><init>(Lcom/dofamine/oxide/MainActivity;)V

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v4, p0, Lcom/dofamine/oxide/MainActivity;->details:Landroid/widget/TextView;

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-direct {p0, v0, v5}, Lcom/dofamine/oxide/MainActivity;->space(Landroid/widget/LinearLayout;I)V

    .line 226
    iget-boolean v3, p0, Lcom/dofamine/oxide/MainActivity;->vipTab:Z

    if-eqz v3, :cond_fb

    .line 227
    const-string v3, "\u0410\u043a\u0442\u0438\u0432\u0438\u0440\u043e\u0432\u0430\u0442\u044c / \u0438\u0437\u043c\u0435\u043d\u0438\u0442\u044c VIP-\u043a\u043b\u044e\u0447"

    const-string v4, "Activate / change VIP key"

    invoke-direct {p0, v3, v4}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda30;

    invoke-direct {v4, p0}, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda30;-><init>(Lcom/dofamine/oxide/MainActivity;)V

    invoke-direct {p0, v0, v3, v2, v4}, Lcom/dofamine/oxide/MainActivity;->button(Landroid/widget/LinearLayout;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/Button;

    .line 229
    :cond_fb
    new-instance v3, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda31;

    invoke-direct {v3, p0}, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda31;-><init>(Lcom/dofamine/oxide/MainActivity;)V

    const-string v4, "\u0421\u0431\u0440\u043e\u0441\u0438\u0442\u044c \u0431\u0430\u043d ID"

    invoke-direct {p0, v0, v4, v2, v3}, Lcom/dofamine/oxide/MainActivity;->button(Landroid/widget/LinearLayout;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/Button;

    .line 230
    iget-boolean v3, p0, Lcom/dofamine/oxide/MainActivity;->vipTab:Z

    if-eqz v3, :cond_10e

    const-string v3, "\u0417\u0430\u043f\u0443\u0441\u0442\u0438\u0442\u044c VIP"

    const-string v4, "Start VIP"

    goto :goto_112

    :cond_10e
    const-string v3, "\u0417\u0430\u043f\u0443\u0441\u0442\u0438\u0442\u044c \u0441\u043e\u0444\u0442"

    const-string v4, "Start software"

    :goto_112
    invoke-direct {p0, v3, v4}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda32;

    invoke-direct {v4, p0}, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda32;-><init>(Lcom/dofamine/oxide/MainActivity;)V

    invoke-direct {p0, v0, v3, v1, v4}, Lcom/dofamine/oxide/MainActivity;->button(Landroid/widget/LinearLayout;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v1

    iput-object v1, p0, Lcom/dofamine/oxide/MainActivity;->start:Landroid/widget/Button;

    iget-object v1, p0, Lcom/dofamine/oxide/MainActivity;->start:Landroid/widget/Button;

    invoke-direct {p0, v6}, Lcom/dofamine/oxide/MainActivity;->dp(I)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/widget/Button;->setCompoundDrawablePadding(I)V

    iget-object v1, p0, Lcom/dofamine/oxide/MainActivity;->start:Landroid/widget/Button;

    new-instance v3, Lcom/dofamine/oxide/MainActivity$Glyph;

    const/4 v4, -0x1

    const/16 v5, 0x12

    const-string v6, "play"

    invoke-direct {v3, p0, v6, v4, v5}, Lcom/dofamine/oxide/MainActivity$Glyph;-><init>(Lcom/dofamine/oxide/MainActivity;Ljava/lang/String;II)V

    const/4 v4, 0x0

    invoke-virtual {v1, v3, v4, v4, v4}, Landroid/widget/Button;->setCompoundDrawablesWithIntrinsicBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 231
    const-string v1, "\u041e\u0442\u043a\u0440\u044b\u0442\u044c \u0438\u0433\u0440\u0443"

    const-string v3, "Open game"

    invoke-direct {p0, v1, v3}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v3, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda33;

    invoke-direct {v3, p0}, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda33;-><init>(Lcom/dofamine/oxide/MainActivity;)V

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/dofamine/oxide/MainActivity;->button(Landroid/widget/LinearLayout;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v1

    iput-object v1, p0, Lcom/dofamine/oxide/MainActivity;->openGame:Landroid/widget/Button;

    .line 232
    const-string v1, "\u041e\u0441\u0442\u0430\u043d\u043e\u0432\u0438\u0442\u044c \u043c\u0435\u043d\u044e"

    const-string v3, "Stop menu"

    invoke-direct {p0, v1, v3}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v3, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda34;

    invoke-direct {v3, p0}, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda34;-><init>(Lcom/dofamine/oxide/MainActivity;)V

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/dofamine/oxide/MainActivity;->button(Landroid/widget/LinearLayout;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v0

    iput-object v0, p0, Lcom/dofamine/oxide/MainActivity;->stop:Landroid/widget/Button;

    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity;->stop:Landroid/widget/Button;

    iget-boolean v1, p0, Lcom/dofamine/oxide/MainActivity;->dark:Z

    if-eqz v1, :cond_16a

    const v1, -0xcaded7

    goto :goto_16d

    :cond_16a
    const v1, -0x31413

    :goto_16d
    iget-boolean v3, p0, Lcom/dofamine/oxide/MainActivity;->dark:Z

    if-eqz v3, :cond_174

    const/16 v3, -0x685b

    goto :goto_177

    :cond_174
    const v3, -0x52d0bf

    :goto_177
    invoke-direct {p0, v0, v1, v3, v2}, Lcom/dofamine/oxide/MainActivity;->styleButton(Landroid/widget/Button;III)V

    .line 233
    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "virtual_mode"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_196

    .line 234
    const-string v0, "\u041f\u043e\u043a\u0430\u0437\u0430\u0442\u044c / \u0441\u043a\u0440\u044b\u0442\u044c \u043e\u043a\u043d\u0430 Android"

    const-string v1, "Show / hide Android overlays"

    invoke-direct {p0, v0, v1}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda35;

    invoke-direct {v1, p0}, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda35;-><init>(Lcom/dofamine/oxide/MainActivity;)V

    invoke-direct {p0, p1, v0, v2, v1}, Lcom/dofamine/oxide/MainActivity;->button(Landroid/widget/LinearLayout;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/Button;

    .line 236
    :cond_196
    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity;->status:Landroid/widget/TextView;

    const-string v1, "\u0421\u0442\u0430\u0442\u0443\u0441. \u0423\u0434\u0435\u0440\u0436\u0438\u0432\u0430\u0439\u0442\u0435 \u0434\u043b\u044f \u043a\u043e\u043f\u0438\u0440\u043e\u0432\u0430\u043d\u0438\u044f \u0434\u0438\u0430\u0433\u043d\u043e\u0441\u0442\u0438\u043a\u0438."

    const-string v2, "Status. Long press to copy diagnostics."

    invoke-direct {p0, v1, v2}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity;->status:Landroid/widget/TextView;

    new-instance v1, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda36;

    invoke-direct {v1, p0}, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda36;-><init>(Lcom/dofamine/oxide/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 237
    invoke-direct {p0, p1}, Lcom/dofamine/oxide/MainActivity;->footer(Landroid/widget/LinearLayout;)V

    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->renderSession()V

    .line 238
    return-void
.end method

.method private showSettings()V
    .registers 12

    .line 403
    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity;->settings:Landroid/app/Dialog;

    if-eqz v0, :cond_d

    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity;->settings:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_d

    return-void

    .line 404
    :cond_d
    new-instance v0, Landroid/app/Dialog;

    new-instance v1, Landroid/view/ContextThemeWrapper;

    iget-boolean v2, p0, Lcom/dofamine/oxide/MainActivity;->dark:Z

    if-eqz v2, :cond_19

    const v2, 0x1030225

    goto :goto_1c

    :cond_19
    const v2, 0x1030239

    :goto_1c
    invoke-direct {v1, p0, v2}, Landroid/view/ContextThemeWrapper;-><init>(Landroid/content/Context;I)V

    invoke-direct {v0, v1}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/dofamine/oxide/MainActivity;->settings:Landroid/app/Dialog;

    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity;->settings:Landroid/app/Dialog;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 405
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1d

    const/4 v4, 0x0

    if-lt v2, v3, :cond_3c

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setForceDarkAllowed(Z)V

    :cond_3c
    const/16 v2, 0x18

    invoke-direct {p0, v2}, Lcom/dofamine/oxide/MainActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, v2}, Lcom/dofamine/oxide/MainActivity;->dp(I)I

    move-result v5

    invoke-direct {p0, v2}, Lcom/dofamine/oxide/MainActivity;->dp(I)I

    move-result v6

    const/16 v7, 0x20

    invoke-direct {p0, v7}, Lcom/dofamine/oxide/MainActivity;->dp(I)I

    move-result v7

    invoke-virtual {v0, v3, v5, v6, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    iget v3, p0, Lcom/dofamine/oxide/MainActivity;->cardColor:I

    const/16 v5, 0x1c

    invoke-direct {p0, v3, v5, v4}, Lcom/dofamine/oxide/MainActivity;->surface(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-direct {p0, v5}, Lcom/dofamine/oxide/MainActivity;->dp(I)I

    move-result v6

    int-to-float v6, v6

    invoke-direct {p0, v5}, Lcom/dofamine/oxide/MainActivity;->dp(I)I

    move-result v7

    int-to-float v7, v7

    invoke-direct {p0, v5}, Lcom/dofamine/oxide/MainActivity;->dp(I)I

    move-result v8

    int-to-float v8, v8

    invoke-direct {p0, v5}, Lcom/dofamine/oxide/MainActivity;->dp(I)I

    move-result v5

    int-to-float v5, v5

    const/16 v9, 0x8

    new-array v9, v9, [F

    aput v6, v9, v4

    aput v7, v9, v1

    const/4 v6, 0x2

    aput v8, v9, v6

    const/4 v7, 0x3

    aput v5, v9, v7

    const/4 v5, 0x4

    const/4 v8, 0x0

    aput v8, v9, v5

    const/4 v5, 0x5

    aput v8, v9, v5

    const/4 v5, 0x6

    aput v8, v9, v5

    const/4 v5, 0x7

    aput v8, v9, v5

    invoke-virtual {v3, v9}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadii([F)V

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 406
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v5, 0x10

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    const-string v8, "\u041d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438"

    const-string v9, "Settings"

    invoke-direct {p0, v8, v9}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    iget v9, p0, Lcom/dofamine/oxide/MainActivity;->ink:I

    invoke-direct {p0, v8, v2, v9}, Lcom/dofamine/oxide/MainActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    invoke-static {p0}, Lcom/dofamine/oxide/BrandFonts;->bold(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v8

    invoke-virtual {v2, v8}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x2

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-direct {v8, v4, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v2, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v2, "\u0413\u043e\u0442\u043e\u0432\u043e"

    const-string v8, "Done"

    invoke-direct {p0, v2, v8}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v8, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda6;

    invoke-direct {v8, p0}, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda6;-><init>(Lcom/dofamine/oxide/MainActivity;)V

    const-string v9, "close"

    invoke-direct {p0, v9, v2, v8}, Lcom/dofamine/oxide/MainActivity;->icon(Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-direct {p0, v0, v5}, Lcom/dofamine/oxide/MainActivity;->space(Landroid/widget/LinearLayout;I)V

    .line 407
    const-string v2, "\u0421\u0438\u0441\u0442\u0435\u043c\u043d\u0430\u044f"

    const-string v3, "System"

    invoke-direct {p0, v2, v3}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "\u0421\u0432\u0435\u0442\u043b\u0430\u044f"

    const-string v8, "Light"

    invoke-direct {p0, v3, v8}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v8, "\u0422\u0451\u043c\u043d\u0430\u044f"

    const-string v9, "Dark"

    invoke-direct {p0, v8, v9}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    filled-new-array {v2, v3, v8}, [Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v3

    const-string v8, "theme"

    invoke-interface {v3, v8, v6}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    invoke-static {v6, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-static {v4, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 408
    const-string v8, "\u0422\u0435\u043c\u0430"

    const-string v9, "Theme"

    invoke-direct {p0, v8, v9}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    aget-object v9, v2, v3

    new-instance v10, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda7;

    invoke-direct {v10, p0, v2, v3}, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda7;-><init>(Lcom/dofamine/oxide/MainActivity;[Ljava/lang/String;I)V

    invoke-direct {p0, v0, v8, v9, v10}, Lcom/dofamine/oxide/MainActivity;->settingRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    .line 409
    const-string v2, "\u041a\u0440\u0430\u0441\u043d\u044b\u0439"

    const-string v3, "Red"

    invoke-direct {p0, v2, v3}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "\u0421\u0438\u0440\u0435\u043d\u0435\u0432\u044b\u0439"

    const-string v8, "Violet"

    invoke-direct {p0, v3, v8}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v8, "\u0421\u0438\u043d\u0438\u0439"

    const-string v9, "Blue"

    invoke-direct {p0, v8, v9}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v9, "\u041c\u044f\u0442\u043d\u044b\u0439"

    const-string v10, "Mint"

    invoke-direct {p0, v9, v10}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    filled-new-array {v2, v3, v8, v9}, [Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v3

    const-string v8, "accent"

    invoke-interface {v3, v8, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    invoke-static {v7, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-static {v4, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 410
    const-string v7, "\u0410\u043a\u0446\u0435\u043d\u0442"

    const-string v8, "Accent"

    invoke-direct {p0, v7, v8}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    aget-object v8, v2, v3

    new-instance v9, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda8;

    invoke-direct {v9, p0, v2, v3}, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda8;-><init>(Lcom/dofamine/oxide/MainActivity;[Ljava/lang/String;I)V

    invoke-direct {p0, v0, v7, v8, v9}, Lcom/dofamine/oxide/MainActivity;->settingRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    .line 411
    const-string v2, "\u042f\u0437\u044b\u043a"

    const-string v3, "Language"

    invoke-direct {p0, v2, v3}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lcom/dofamine/oxide/LocaleStrings;->NAMES:[Ljava/lang/String;

    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v7

    const-string v8, "language"

    const/16 v9, 0x9

    invoke-interface {v7, v8, v9}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v7

    invoke-static {v9, v7}, Ljava/lang/Math;->min(II)I

    move-result v7

    invoke-static {v4, v7}, Ljava/lang/Math;->max(II)I

    move-result v7

    aget-object v3, v3, v7

    new-instance v7, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda9;

    invoke-direct {v7, p0}, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda9;-><init>(Lcom/dofamine/oxide/MainActivity;)V

    invoke-direct {p0, v0, v2, v3, v7}, Lcom/dofamine/oxide/MainActivity;->settingRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    .line 412
    new-instance v2, Landroid/view/View;

    invoke-direct {v2, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    iget v3, p0, Lcom/dofamine/oxide/MainActivity;->line:I

    invoke-virtual {v2, v3}, Landroid/view/View;->setBackgroundColor(I)V

    invoke-direct {p0, v1}, Lcom/dofamine/oxide/MainActivity;->dp(I)I

    move-result v1

    const/4 v3, -0x1

    invoke-direct {p0, v3, v1, v5}, Lcom/dofamine/oxide/MainActivity;->lp(III)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 413
    const-string v1, "\u041f\u0440\u043e\u0444\u0438\u043b\u0438 \u043d\u0430\u0441\u0442\u0440\u043e\u0435\u043a"

    const-string v2, "Settings profiles"

    invoke-direct {p0, v1, v2}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u041e\u0442\u043a\u0440\u044b\u0442\u044c"

    const-string v5, "Open"

    invoke-direct {p0, v2, v5}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v5, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda10;

    invoke-direct {v5, p0}, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda10;-><init>(Lcom/dofamine/oxide/MainActivity;)V

    invoke-direct {p0, v0, v1, v2, v5}, Lcom/dofamine/oxide/MainActivity;->settingRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    .line 414
    const-string v1, "\u0420\u0435\u0434\u0430\u043a\u0442\u043e\u0440 \u0438\u043d\u0442\u0435\u0440\u0444\u0435\u0439\u0441\u0430"

    const-string v2, "Interface editor"

    invoke-direct {p0, v1, v2}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u041f\u0440\u0435\u0434\u043f\u0440\u043e\u0441\u043c\u043e\u0442\u0440"

    const-string v5, "Preview"

    invoke-direct {p0, v2, v5}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v5, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda11;

    invoke-direct {v5, p0}, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda11;-><init>(Lcom/dofamine/oxide/MainActivity;)V

    invoke-direct {p0, v0, v1, v2, v5}, Lcom/dofamine/oxide/MainActivity;->settingRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    .line 415
    const-string v1, "\u0418\u0441\u0442\u043e\u0440\u0438\u044f \u0437\u0430\u043f\u0438\u0441\u0435\u0439"

    const-string v2, "Recording history"

    invoke-direct {p0, v1, v2}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0421\u043c\u043e\u0442\u0440\u0435\u0442\u044c"

    const-string v5, "Browse"

    invoke-direct {p0, v2, v5}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v5, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda12;

    invoke-direct {v5, p0}, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda12;-><init>(Lcom/dofamine/oxide/MainActivity;)V

    invoke-direct {p0, v0, v1, v2, v5}, Lcom/dofamine/oxide/MainActivity;->settingRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    .line 416
    const-string v1, "\u0417\u0430\u043f\u0438\u0441\u044c \u044d\u043a\u0440\u0430\u043d\u0430"

    const-string v2, "Screen recording"

    invoke-direct {p0, v1, v2}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/dofamine/oxide/ScreenRecordService;->SESSION:Lcom/dofamine/oxide/RecordingSession;

    invoke-virtual {v2}, Lcom/dofamine/oxide/RecordingSession;->busy()Z

    move-result v2

    if-eqz v2, :cond_1fb

    const-string v2, "REC"

    invoke-direct {p0, v2, v2}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_203

    :cond_1fb
    const-string v2, "\u041d\u0430\u0441\u0442\u0440\u043e\u0438\u0442\u044c"

    const-string v5, "Configure"

    invoke-direct {p0, v2, v5}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :goto_203
    new-instance v5, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda13;

    invoke-direct {v5, p0}, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda13;-><init>(Lcom/dofamine/oxide/MainActivity;)V

    invoke-direct {p0, v0, v1, v2, v5}, Lcom/dofamine/oxide/MainActivity;->settingRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    .line 417
    new-instance v1, Landroid/widget/ScrollView;

    invoke-direct {v1, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, v4}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    invoke-virtual {v1, v0}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    iget-object v2, p0, Lcom/dofamine/oxide/MainActivity;->settings:Landroid/app/Dialog;

    invoke-virtual {v2, v1}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    iget-object v1, p0, Lcom/dofamine/oxide/MainActivity;->settings:Landroid/app/Dialog;

    invoke-virtual {v1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    if-eqz v1, :cond_23c

    const v2, 0x106000d

    invoke-virtual {v1, v2}, Landroid/view/Window;->setBackgroundDrawableResource(I)V

    invoke-virtual {v1, v6}, Landroid/view/Window;->addFlags(I)V

    invoke-virtual {v1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v2

    const v5, 0x3ee66666    # 0.45f

    iput v5, v2, Landroid/view/WindowManager$LayoutParams;->dimAmount:F

    const/16 v5, 0x50

    iput v5, v2, Landroid/view/WindowManager$LayoutParams;->gravity:I

    invoke-virtual {v1, v2}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 418
    :cond_23c
    iget-object v2, p0, Lcom/dofamine/oxide/MainActivity;->settings:Landroid/app/Dialog;

    invoke-virtual {v2}, Landroid/app/Dialog;->show()V

    if-eqz v1, :cond_27a

    invoke-virtual {p0}, Lcom/dofamine/oxide/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-float v2, v2

    const v5, 0x3f59999a    # 0.85f

    mul-float/2addr v2, v5

    float-to-int v2, v2

    invoke-virtual {p0}, Lcom/dofamine/oxide/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v5

    iget v5, v5, Landroid/util/DisplayMetrics;->widthPixels:I

    const/high16 v6, 0x40000000    # 2.0f

    invoke-static {v5, v6}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v5

    invoke-static {v4, v4}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v4

    invoke-virtual {v0, v5, v4}, Landroid/widget/LinearLayout;->measure(II)V

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getMeasuredHeight()I

    move-result v0

    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-virtual {v1, v3, v0}, Landroid/view/Window;->setLayout(II)V

    iget v0, p0, Lcom/dofamine/oxide/MainActivity;->cardColor:I

    invoke-virtual {v1, v0}, Landroid/view/Window;->setNavigationBarColor(I)V

    .line 419
    :cond_27a
    return-void
.end method

.method private showVipActivation()V
    .registers 7

    .line 187
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x14

    invoke-direct {p0, v2}, Lcom/dofamine/oxide/MainActivity;->dp(I)I

    move-result v3

    const/16 v4, 0x8

    invoke-direct {p0, v4}, Lcom/dofamine/oxide/MainActivity;->dp(I)I

    move-result v5

    invoke-direct {p0, v2}, Lcom/dofamine/oxide/MainActivity;->dp(I)I

    move-result v2

    invoke-direct {p0, v4}, Lcom/dofamine/oxide/MainActivity;->dp(I)I

    move-result v4

    invoke-virtual {v0, v3, v5, v2, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 189
    new-instance v2, Landroid/widget/EditText;

    invoke-direct {v2, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    const-string v3, "\u0412\u0432\u0435\u0434\u0438\u0442\u0435 \u0432\u0430\u0448 VIP \u043a\u043b\u044e\u0447"

    const-string v4, "Enter your VIP key"

    invoke-direct {p0, v3, v4}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    invoke-virtual {v2, v1}, Landroid/widget/EditText;->setSingleLine(Z)V

    const v1, 0x80001

    invoke-virtual {v2, v1}, Landroid/widget/EditText;->setInputType(I)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 191
    const-string v1, "\u041a\u043b\u044e\u0447 @fyxod_cpp \u0440\u0430\u0431\u043e\u0442\u0430\u0435\u0442 \u0431\u0435\u0437 \u0441\u0435\u0442\u0438. \u0414\u0440\u0443\u0433\u0438\u0435 VIP-\u043a\u043b\u044e\u0447\u0438 \u043f\u0440\u043e\u0432\u0435\u0440\u044f\u044e\u0442\u0441\u044f \u0447\u0435\u0440\u0435\u0437 \u0438\u043d\u0442\u0435\u0440\u043d\u0435\u0442."

    const-string v3, "@fyxod_cpp works offline. Other VIP keys require internet."

    invoke-direct {p0, v1, v3}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/16 v3, 0xd

    iget v4, p0, Lcom/dofamine/oxide/MainActivity;->muted:I

    invoke-direct {p0, v1, v3, v4}, Lcom/dofamine/oxide/MainActivity;->text(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 193
    new-instance v3, Landroid/app/AlertDialog$Builder;

    invoke-direct {v3, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v4, "\u0410\u043a\u0442\u0438\u0432\u0430\u0446\u0438\u044f VIP"

    const-string v5, "VIP activation"

    invoke-direct {p0, v4, v5}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    invoke-virtual {v3, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v3, "\u041e\u0442\u043c\u0435\u043d\u0430"

    const-string v4, "Cancel"

    invoke-direct {p0, v3, v4}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v0, v3, v4}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v3, "\u0410\u043a\u0442\u0438\u0432\u0438\u0440\u043e\u0432\u0430\u0442\u044c"

    const-string v5, "Activate"

    invoke-direct {p0, v3, v5}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3, v4}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    .line 195
    new-instance v3, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda88;

    invoke-direct {v3, p0, v0, v2, v1}, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda88;-><init>(Lcom/dofamine/oxide/MainActivity;Landroid/app/AlertDialog;Landroid/widget/EditText;Landroid/widget/TextView;)V

    invoke-virtual {v0, v3}, Landroid/app/AlertDialog;->setOnShowListener(Landroid/content/DialogInterface$OnShowListener;)V

    .line 201
    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    .line 203
    return-void
.end method

.method private showVipScreen()V
    .registers 9

    .line 258
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/dofamine/oxide/MainActivity;->page(Z)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 259
    new-instance v2, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0}, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda2;-><init>(Lcom/dofamine/oxide/MainActivity;)V

    const-string v3, "\u2039 \u041d\u0430\u0437\u0430\u0434"

    invoke-direct {p0, v1, v3, v0, v2}, Lcom/dofamine/oxide/MainActivity;->button(Landroid/widget/LinearLayout;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/Button;

    .line 260
    const-string v2, "VIP"

    invoke-direct {p0, v1, v2}, Lcom/dofamine/oxide/MainActivity;->pill(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    .line 261
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, -0x2

    const/16 v4, 0x10

    const/4 v5, -0x1

    invoke-direct {p0, v5, v3, v4}, Lcom/dofamine/oxide/MainActivity;->lp(III)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 262
    move v3, v0

    :goto_25
    const/4 v4, 0x2

    if-ge v3, v4, :cond_63

    .line 263
    const/4 v4, 0x1

    if-ne v3, v4, :cond_2d

    move v5, v4

    goto :goto_2e

    :cond_2d
    move v5, v0

    .line 264
    :goto_2e
    if-eqz v5, :cond_33

    const-string v6, "Non Root"

    goto :goto_35

    :cond_33
    const-string v6, "Root"

    :goto_35
    iget-boolean v7, p0, Lcom/dofamine/oxide/MainActivity;->nonRootTab:Z

    if-ne v7, v5, :cond_3a

    goto :goto_3b

    :cond_3a
    move v4, v0

    :goto_3b
    new-instance v7, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda3;

    invoke-direct {v7, p0, v5}, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda3;-><init>(Lcom/dofamine/oxide/MainActivity;Z)V

    invoke-direct {p0, v2, v6, v4, v7}, Lcom/dofamine/oxide/MainActivity;->button(Landroid/widget/LinearLayout;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v4

    .line 265
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v6, 0x30

    invoke-direct {p0, v6}, Lcom/dofamine/oxide/MainActivity;->dp(I)I

    move-result v6

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v5, v0, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/4 v6, 0x4

    invoke-direct {p0, v6}, Lcom/dofamine/oxide/MainActivity;->dp(I)I

    move-result v7

    invoke-direct {p0, v6}, Lcom/dofamine/oxide/MainActivity;->dp(I)I

    move-result v6

    invoke-virtual {v5, v7, v0, v6, v0}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    invoke-virtual {v4, v5}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 262
    add-int/lit8 v3, v3, 0x1

    goto :goto_25

    .line 267
    :cond_63
    iget-boolean v0, p0, Lcom/dofamine/oxide/MainActivity;->nonRootTab:Z

    if-eqz v0, :cond_6b

    invoke-direct {p0, v1}, Lcom/dofamine/oxide/MainActivity;->showNonRoot(Landroid/widget/LinearLayout;)V

    goto :goto_6e

    :cond_6b
    invoke-direct {p0, v1}, Lcom/dofamine/oxide/MainActivity;->showRoot(Landroid/widget/LinearLayout;)V

    .line 268
    :goto_6e
    return-void
.end method

.method private space(Landroid/widget/LinearLayout;I)V
    .registers 6

    .line 84
    new-instance v0, Landroid/view/View;

    invoke-direct {v0, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, 0x1

    invoke-direct {p0, p2}, Lcom/dofamine/oxide/MainActivity;->dp(I)I

    move-result p2

    invoke-direct {v1, v2, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private startOverlay(Lcom/dofamine/oxide/GameBuild;ZZ)Ljava/lang/String;
    .registers 22
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 565
    move-object/from16 v1, p0

    move-object/from16 v0, p1

    invoke-static {}, Lcom/dofamine/oxide/KeyAccess;->generation()I

    move-result v17

    move/from16 v2, p3

    const-string v3, "com.catsbit.oxidesurvivalisland"

    invoke-direct {v1}, Lcom/dofamine/oxide/MainActivity;->hasAccess()Z

    move-result v4

    if-eqz v4, :cond_452

    .line 566
    if-eqz v2, :cond_1c

    new-instance v4, Lcom/dofamine/oxide/VipAccess;

    invoke-direct {v4, v1}, Lcom/dofamine/oxide/VipAccess;-><init>(Landroid/content/Context;)V

    invoke-virtual {v4}, Lcom/dofamine/oxide/VipAccess;->prepare()V

    .line 567
    :cond_1c
    invoke-static {}, Lcom/dofamine/oxide/KeyAccess;->generation()I

    move-result v4

    move/from16 v5, v17

    if-ne v4, v5, :cond_452

    invoke-direct {v1}, Lcom/dofamine/oxide/MainActivity;->hasAccess()Z

    move-result v4

    if-eqz v4, :cond_452

    new-instance v4, Landroid/content/Intent;

    const-class v5, Lcom/dofamine/oxide/OverlayService;

    invoke-direct {v4, v1, v5}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v1, v4}, Lcom/dofamine/oxide/MainActivity;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 569
    :try_start_34
    invoke-virtual {v1}, Lcom/dofamine/oxide/MainActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v4

    const/4 v5, 0x0

    invoke-virtual {v4, v3, v5}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v4
    :try_end_3d
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_34 .. :try_end_3d} :catch_432

    .line 570
    sget v6, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v7, 0x1c

    if-lt v6, v7, :cond_48

    invoke-virtual {v4}, Landroid/content/pm/PackageInfo;->getLongVersionCode()J

    move-result-wide v6

    goto :goto_4b

    :cond_48
    iget v6, v4, Landroid/content/pm/PackageInfo;->versionCode:I

    int-to-long v6, v6

    .line 571
    :goto_4b
    iget-object v8, v4, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    invoke-virtual {v0, v8, v6, v7}, Lcom/dofamine/oxide/GameBuild;->matches(Ljava/lang/String;J)Z

    move-result v6

    if-eqz v6, :cond_3f3

    .line 572
    sget-object v4, Landroid/os/Build;->SUPPORTED_ABIS:[Ljava/lang/String;

    array-length v6, v4

    move v7, v5

    move v8, v7

    :goto_58
    const/4 v9, 0x1

    if-ge v7, v6, :cond_69

    aget-object v10, v4, v7

    const-string v11, "arm64-v8a"

    invoke-virtual {v11, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_66

    move v8, v9

    :cond_66
    add-int/lit8 v7, v7, 0x1

    goto :goto_58

    .line 573
    :cond_69
    if-eqz v8, :cond_3e5

    .line 574
    new-instance v4, Ljava/io/File;

    invoke-virtual {v1}, Lcom/dofamine/oxide/MainActivity;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v6

    iget-object v6, v6, Landroid/content/pm/ApplicationInfo;->nativeLibraryDir:Ljava/lang/String;

    const-string v7, "libdofamine_exec.so"

    invoke-direct {v4, v6, v7}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 575
    invoke-virtual {v4}, Ljava/io/File;->isFile()Z

    move-result v6

    if-eqz v6, :cond_3d7

    .line 576
    if-eqz p2, :cond_85

    invoke-direct {v1, v0, v2}, Lcom/dofamine/oxide/MainActivity;->startVirtual(Lcom/dofamine/oxide/GameBuild;Z)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 577
    :cond_85
    new-instance v6, Ljava/io/File;

    invoke-virtual {v1}, Lcom/dofamine/oxide/MainActivity;->getFilesDir()Ljava/io/File;

    move-result-object v7

    const-string v8, "root-vibration-session.sh"

    invoke-direct {v6, v7, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 578
    invoke-virtual {v1}, Lcom/dofamine/oxide/MainActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v7

    invoke-virtual {v7, v8}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v7

    .line 579
    :try_start_98
    invoke-virtual {v6}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v8

    new-array v9, v9, [Ljava/nio/file/CopyOption;

    sget-object v10, Ljava/nio/file/StandardCopyOption;->REPLACE_EXISTING:Ljava/nio/file/StandardCopyOption;

    aput-object v10, v9, v5

    invoke-static {v7, v8, v9}, Ljava/nio/file/Files;->copy(Ljava/io/InputStream;Ljava/nio/file/Path;[Ljava/nio/file/CopyOption;)J
    :try_end_a5
    .catchall {:try_start_98 .. :try_end_a5} :catchall_3ca

    .line 580
    if-eqz v7, :cond_aa

    invoke-virtual {v7}, Ljava/io/InputStream;->close()V

    .line 581
    :cond_aa
    sget-object v7, Lcom/dofamine/oxide/MainActivity;->virtualWorker:Ljava/lang/Thread;

    if-eqz v7, :cond_c5

    sget-object v7, Lcom/dofamine/oxide/MainActivity;->virtualWorker:Ljava/lang/Thread;

    invoke-virtual {v7}, Ljava/lang/Thread;->isAlive()Z

    move-result v7

    if-nez v7, :cond_b7

    goto :goto_c5

    :cond_b7
    new-instance v0, Ljava/io/IOException;

    const-string v2, "\u0421\u043d\u0430\u0447\u0430\u043b\u0430 \u043e\u0441\u0442\u0430\u043d\u043e\u0432\u0438 \u0440\u0435\u0436\u0438\u043c \u0432\u0438\u0440\u0442\u0443\u0430\u043b\u043a\u0438."

    const-string v3, "Stop virtual mode first."

    invoke-direct {v1, v2, v3}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 582
    :cond_c5
    :goto_c5
    invoke-direct {v1}, Lcom/dofamine/oxide/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v7

    invoke-interface {v7}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v7

    const-string v8, "virtual_mode"

    invoke-interface {v7, v8, v5}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    invoke-interface {v5}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 583
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v7, v0, Lcom/dofamine/oxide/GameBuild;->id:Ljava/lang/String;

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, ""

    if-eqz v2, :cond_e8

    const-string v8, "-vip"

    goto :goto_e9

    :cond_e8
    move-object v8, v7

    :goto_e9
    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 584
    iget-object v8, v1, Lcom/dofamine/oxide/MainActivity;->control:Ljava/lang/String;

    invoke-static {v8}, Lcom/dofamine/oxide/MainActivity;->q(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v10, v1, Lcom/dofamine/oxide/MainActivity;->control:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, "/ready"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Lcom/dofamine/oxide/MainActivity;->q(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v11, v1, Lcom/dofamine/oxide/MainActivity;->control:Ljava/lang/String;

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, "/Dofamine"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Lcom/dofamine/oxide/MainActivity;->q(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v12, v1, Lcom/dofamine/oxide/MainActivity;->control:Ljava/lang/String;

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, "/overlay.log"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Lcom/dofamine/oxide/MainActivity;->q(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v13, v1, Lcom/dofamine/oxide/MainActivity;->control:Ljava/lang/String;

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    const-string v13, "/vibration-session.sh"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Lcom/dofamine/oxide/MainActivity;->q(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 585
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "set -eu; [ ! -L "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    const-string v14, " ] || exit 1; mkdir -p "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    const-string v14, "; [ \"$(stat -c %u "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    const-string v14, ")\" = 0 ] || exit 1; chmod 700 "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    const-string v14, "; if [ -f "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    const-string v14, " ]; then pid=$(cat "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    const-string v14, "); case \"$pid\" in \'\'|*[!0-9]*) ;; *) if kill -0 \"$pid\" 2>/dev/null; then if cmp -s "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    .line 587
    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v14

    invoke-static {v14}, Lcom/dofamine/oxide/MainActivity;->q(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    const-string v14, " \"/proc/$pid/exe\" && [ \"$(cat "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v15, v1, Lcom/dofamine/oxide/MainActivity;->control:Ljava/lang/String;

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    const-string v15, "/game.profile"

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-static {v14}, Lcom/dofamine/oxide/MainActivity;->q(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    const-string v14, " 2>/dev/null)\" = "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-static {v5}, Lcom/dofamine/oxide/MainActivity;->q(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    const-string v14, " ]; then echo \'\u041c\u0435\u043d\u044e \u0443\u0436\u0435 \u0437\u0430\u043f\u0443\u0449\u0435\u043d\u043e\'; exit 0; fi; touch "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, v1, Lcom/dofamine/oxide/MainActivity;->control:Ljava/lang/String;

    invoke-virtual {v14, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v14, "/stop"

    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/dofamine/oxide/MainActivity;->q(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v13, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v13, "; n=0; while kill -0 \"$pid\" 2>/dev/null && [ \"$n\" -lt 8 ]; do sleep 1; n=$((n+1)); done; if kill -0 \"$pid\" 2>/dev/null; then echo \'\u0421\u0442\u0430\u0440\u0430\u044f \u0432\u0435\u0440\u0441\u0438\u044f \u043d\u0435 \u0437\u0430\u0432\u0435\u0440\u0448\u0438\u043b\u0430\u0441\u044c\'; exit 1; fi; fi ;; esac; fi; n=0; while [ -f "

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v16, v4

    iget-object v4, v1, Lcom/dofamine/oxide/MainActivity;->control:Ljava/lang/String;

    invoke-virtual {v13, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v13, "/vibration.guard.pid"

    invoke-virtual {v4, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 588
    invoke-static {v4}, Lcom/dofamine/oxide/MainActivity;->q(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " ] && [ \"$n\" -lt 5 ]; do sleep 1; n=$((n+1)); done; cp "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 589
    invoke-virtual/range {v16 .. v16}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/dofamine/oxide/MainActivity;->q(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v13, ".new; chmod 700 "

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v13, ".new; mv -f "

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v13, ".new "

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v13, "; cp "

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 590
    invoke-virtual {v6}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/dofamine/oxide/MainActivity;->q(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v6, "; chmod 700 "

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v6, "; rm -f "

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v13, v1, Lcom/dofamine/oxide/MainActivity;->control:Ljava/lang/String;

    invoke-virtual {v6, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 591
    invoke-static {v6}, Lcom/dofamine/oxide/MainActivity;->q(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v6, "; printf \'%s\\n\' "

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 592
    invoke-static {v5}, Lcom/dofamine/oxide/MainActivity;->q(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, " > "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v13, v1, Lcom/dofamine/oxide/MainActivity;->control:Ljava/lang/String;

    invoke-virtual {v6, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/dofamine/oxide/MainActivity;->q(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v6, "; nohup /system/bin/sh "

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " --live "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    if-eqz p3, :cond_301

    const-string v7, "--vip "

    :cond_301
    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, "--game-build "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v0, v0, Lcom/dofamine/oxide/GameBuild;->id:Ljava/lang/String;

    invoke-static {v0}, Lcom/dofamine/oxide/MainActivity;->q(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " --game-package "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {v3}, Lcom/dofamine/oxide/MainActivity;->q(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " --apk-path "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v1}, Lcom/dofamine/oxide/MainActivity;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v2

    iget-object v2, v2, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;

    invoke-static {v2}, Lcom/dofamine/oxide/MainActivity;->q(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " --control-dir "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " --access-file "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-direct {v1}, Lcom/dofamine/oxide/MainActivity;->accessFile()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/dofamine/oxide/MainActivity;->q(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " --record-state-file "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    new-instance v2, Ljava/io/File;

    invoke-virtual {v1}, Lcom/dofamine/oxide/MainActivity;->getFilesDir()Ljava/io/File;

    move-result-object v3

    const-string v4, "recording.status"

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/dofamine/oxide/MainActivity;->q(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " 2>&1 < /dev/null & child=$!; n=0; while [ \"$n\" -lt 10 ]; do if [ -s "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " ] && kill -0 \"$child\" 2>/dev/null; then echo \'Dofamine: \u043c\u0435\u043d\u044e \u0437\u0430\u043f\u0443\u0449\u0435\u043d\u043e. \u041f\u0440\u043e\u0444\u0438\u043b\u044c Oxide \u043f\u043e\u0434\u043a\u043b\u044e\u0447\u0451\u043d.\'; exit 0; fi; if ! kill -0 \"$child\" 2>/dev/null; then tail -n 30 "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "; exit 1; fi; sleep 1; n=$((n+1)); done; touch "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, v1, Lcom/dofamine/oxide/MainActivity;->control:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 596
    invoke-static {v2}, Lcom/dofamine/oxide/MainActivity;->q(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "; echo \'\u041c\u0435\u043d\u044e \u043d\u0435 \u043f\u043e\u0434\u0442\u0432\u0435\u0440\u0434\u0438\u043b\u043e \u0437\u0430\u043f\u0443\u0441\u043a \u0437\u0430 10 \u0441\u0435\u043a\u0443\u043d\u0434. \u041e\u0441\u0442\u0430\u043d\u043e\u0432\u043a\u0430 \u0437\u0430\u043f\u0440\u043e\u0448\u0435\u043d\u0430.\'; tail -n 30 "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "; exit 1"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 585
    invoke-direct {v1, v0}, Lcom/dofamine/oxide/MainActivity;->root(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 578
    :catchall_3ca
    move-exception v0

    move-object v2, v0

    if-eqz v7, :cond_3d6

    :try_start_3ce
    invoke-virtual {v7}, Ljava/io/InputStream;->close()V
    :try_end_3d1
    .catchall {:try_start_3ce .. :try_end_3d1} :catchall_3d2

    goto :goto_3d6

    :catchall_3d2
    move-exception v0

    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_3d6
    :goto_3d6
    throw v2

    .line 575
    :cond_3d7
    new-instance v0, Ljava/io/IOException;

    const-string v2, "ARM64-\u043c\u043e\u0434\u0443\u043b\u044c \u043e\u0442\u0441\u0443\u0442\u0441\u0442\u0432\u0443\u0435\u0442 \u0432 APK"

    const-string v3, "ARM64 module is missing from the APK"

    invoke-direct {v1, v2, v3}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 573
    :cond_3e5
    new-instance v0, Ljava/io/IOException;

    const-string v2, "\u043d\u0443\u0436\u0435\u043d ARM64 Android"

    const-string v3, "ARM64 Android is required"

    invoke-direct {v1, v2, v3}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 571
    :cond_3f3
    new-instance v2, Ljava/io/IOException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u0412\u044b\u0431\u0440\u0430\u043d \u043f\u0440\u043e\u0444\u0438\u043b\u044c "

    const-string v6, "Selected profile "

    invoke-direct {v1, v5, v6}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v0, v0, Lcom/dofamine/oxide/GameBuild;->version:Ljava/lang/String;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ", \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d\u0430 "

    const-string v5, ", installed "

    invoke-direct {v1, v3, v5}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, v4, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ". \u0412\u044b\u0431\u0435\u0440\u0438 \u0441\u043e\u043e\u0442\u0432\u0435\u0442\u0441\u0442\u0432\u0443\u044e\u0449\u0443\u044e \u0432\u0435\u0440\u0441\u0438\u044e."

    const-string v4, ". Select the matching version."

    invoke-direct {v1, v3, v4}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 569
    :catch_432
    move-exception v0

    new-instance v0, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u041d\u0435 \u043d\u0430\u0439\u0434\u0435\u043d \u043f\u0430\u043a\u0435\u0442 \u0438\u0433\u0440\u044b: "

    const-string v5, "Game package not found: "

    invoke-direct {v1, v4, v5}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 565
    :cond_452
    new-instance v0, Ljava/io/IOException;

    const-string v2, "\u0421\u043d\u0430\u0447\u0430\u043b\u0430 \u0432\u0432\u0435\u0434\u0438 \u043a\u043b\u044e\u0447"

    const-string v3, "Enter the key first"

    invoke-direct {v1, v2, v3}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private startSu(Ljava/lang/String;Ljava/io/File;Z)Ljava/lang/Process;
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 494
    nop

    .line 495
    const-string v0, "/system/bin/su"

    const-string v1, "/system/xbin/su"

    const-string v2, "su"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_d
    const/4 v3, 0x3

    if-ge v2, v3, :cond_42

    aget-object v3, v0, v2

    .line 497
    if-eqz p3, :cond_1e

    :try_start_14
    new-instance v4, Ljava/lang/ProcessBuilder;

    filled-new-array {v3}, [Ljava/lang/String;

    move-result-object v3

    invoke-direct {v4, v3}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    goto :goto_29

    :cond_1e
    new-instance v4, Ljava/lang/ProcessBuilder;

    const-string v5, "-c"

    filled-new-array {v3, v5, p1}, [Ljava/lang/String;

    move-result-object v3

    invoke-direct {v4, v3}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    .line 498
    :goto_29
    const/4 v3, 0x1

    invoke-virtual {v4, v3}, Ljava/lang/ProcessBuilder;->redirectErrorStream(Z)Ljava/lang/ProcessBuilder;

    move-result-object v3

    invoke-virtual {v3, p2}, Ljava/lang/ProcessBuilder;->redirectOutput(Ljava/io/File;)Ljava/lang/ProcessBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object p1
    :try_end_36
    .catch Ljava/io/IOException; {:try_start_14 .. :try_end_36} :catch_37

    return-object p1

    .line 499
    :catch_37
    move-exception v3

    .line 500
    if-nez v1, :cond_3c

    move-object v1, v3

    goto :goto_3f

    .line 501
    :cond_3c
    invoke-virtual {v1, v3}, Ljava/io/IOException;->addSuppressed(Ljava/lang/Throwable;)V

    .line 495
    :goto_3f
    add-int/lit8 v2, v2, 0x1

    goto :goto_d

    .line 504
    :cond_42
    new-instance p1, Ljava/io/IOException;

    const-string p2, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0437\u0430\u043f\u0443\u0441\u0442\u0438\u0442\u044c su. \u041f\u0440\u043e\u0432\u0435\u0440\u044c \u0434\u043e\u0441\u0442\u0443\u043f Dofamine \u0432 Magisk \u0438\u043b\u0438 KernelSU."

    const-string p3, "Could not start su. Check Dofamine access in Magisk or KernelSU."

    invoke-direct {p0, p2, p3}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1
.end method

.method private startVirtual(Lcom/dofamine/oxide/GameBuild;Z)Ljava/lang/String;
    .registers 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->hasAccess()Z

    move-result v0

    if-nez v0, :cond_e

    new-instance v0, Ljava/io/IOException;

    const-string v1, "Local access required."

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 631
    :cond_e
    invoke-static {p0}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_f8

    .line 639
    sget-object v0, Lcom/dofamine/oxide/MainActivity;->virtualWorker:Ljava/lang/Thread;

    .line 640
    if-eqz v0, :cond_2d

    invoke-virtual {v0}, Ljava/lang/Thread;->isAlive()Z

    move-result v0

    if-nez v0, :cond_1f

    goto :goto_2d

    :cond_1f
    new-instance p1, Ljava/io/IOException;

    const-string p2, "\u0412\u0438\u0440\u0442\u0443\u0430\u043b\u044c\u043d\u044b\u0439 \u043c\u043e\u0434\u0443\u043b\u044c \u0443\u0436\u0435 \u0437\u0430\u043f\u0443\u0449\u0435\u043d."

    const-string v0, "The virtual module is already running."

    invoke-direct {p0, p2, v0}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 641
    :cond_2d
    :goto_2d
    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->virtualDir()Ljava/io/File;

    move-result-object v0

    .line 642
    invoke-virtual {v0}, Ljava/io/File;->mkdir()Z

    move-result v1

    if-nez v1, :cond_4c

    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-eqz v1, :cond_3e

    goto :goto_4c

    :cond_3e
    new-instance p1, Ljava/io/IOException;

    const-string p2, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0441\u043e\u0437\u0434\u0430\u0442\u044c \u043a\u0430\u0442\u0430\u043b\u043e\u0433 \u0432\u0438\u0440\u0442\u0443\u0430\u043b\u044c\u043d\u043e\u0433\u043e \u0440\u0435\u0436\u0438\u043c\u0430."

    const-string v0, "Could not create the virtual runtime directory."

    invoke-direct {p0, p2, v0}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 643
    :cond_4c
    :goto_4c
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x1c0

    invoke-static {v1, v2}, Landroid/system/Os;->chmod(Ljava/lang/String;I)V

    .line 644
    new-instance v1, Ljava/io/File;

    const-string v2, "ready"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v2, Ljava/io/File;

    const-string v3, "stop"

    invoke-direct {v2, v0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 645
    invoke-virtual {v1}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v3

    invoke-static {v3}, Ljava/nio/file/Files;->deleteIfExists(Ljava/nio/file/Path;)Z

    invoke-virtual {v2}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v3

    invoke-static {v3}, Ljava/nio/file/Files;->deleteIfExists(Ljava/nio/file/Path;)Z

    .line 646
    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    const-string v4, "virtual_mode"

    const/4 v5, 0x1

    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 647
    invoke-direct {p0, v0, v5}, Lcom/dofamine/oxide/MainActivity;->nativePath(Ljava/io/File;Z)Ljava/lang/String;

    move-result-object v10

    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->accessFile()Ljava/io/File;

    move-result-object v0

    const/4 v3, 0x0

    invoke-direct {p0, v0, v3}, Lcom/dofamine/oxide/MainActivity;->nativePath(Ljava/io/File;Z)Ljava/lang/String;

    move-result-object v11

    .line 648
    const-string v0, ""

    sput-object v0, Lcom/dofamine/oxide/MainActivity;->virtualResult:Ljava/lang/String;

    .line 649
    new-instance v12, Lcom/dofamine/oxide/VirtualOverlay;

    invoke-direct {v12, p0, v2}, Lcom/dofamine/oxide/VirtualOverlay;-><init>(Landroid/content/Context;Ljava/io/File;)V

    .line 650
    new-instance v0, Ljava/lang/Thread;

    new-instance v6, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda21;

    move-object v7, p0

    move-object v8, p1

    move v9, p2

    invoke-direct/range {v6 .. v12}, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda21;-><init>(Lcom/dofamine/oxide/MainActivity;Lcom/dofamine/oxide/GameBuild;ZLjava/lang/String;Ljava/lang/String;Lcom/dofamine/oxide/VirtualOverlay;)V

    const-string p1, "dofamine-virtual"

    invoke-direct {v0, v6, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 675
    sput-object v0, Lcom/dofamine/oxide/MainActivity;->virtualWorker:Ljava/lang/Thread;

    .line 676
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 677
    nop

    :goto_ae
    const/16 p1, 0x28

    if-ge v3, p1, :cond_e4

    .line 678
    const-wide/16 p1, 0xfa

    invoke-virtual {v0, p1, p2}, Ljava/lang/Thread;->join(J)V

    .line 679
    invoke-virtual {v0}, Ljava/lang/Thread;->isAlive()Z

    move-result p1

    if-eqz p1, :cond_dc

    .line 680
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result p1

    if-eqz p1, :cond_d9

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide p1

    const-wide/16 v4, 0x0

    cmp-long p1, p1, v4

    if-lez p1, :cond_d9

    invoke-virtual {v12}, Lcom/dofamine/oxide/VirtualOverlay;->startInput()V

    const-string p1, "\u0412\u0438\u0440\u0442\u0443\u0430\u043b\u044c\u043d\u044b\u0439 \u043c\u043e\u0434\u0443\u043b\u044c \u0437\u0430\u043f\u0443\u0449\u0435\u043d \u0432 \u043b\u043e\u0430\u0434\u0435\u0440\u0435."

    const-string p2, "Virtual module started inside the launcher."

    invoke-direct {p0, p1, p2}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 677
    :cond_d9
    add-int/lit8 v3, v3, 0x1

    goto :goto_ae

    .line 679
    :cond_dc
    new-instance p1, Ljava/io/IOException;

    sget-object p2, Lcom/dofamine/oxide/MainActivity;->virtualResult:Ljava/lang/String;

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 682
    :cond_e4
    invoke-virtual {v2}, Ljava/io/File;->createNewFile()Z

    invoke-virtual {v12}, Lcom/dofamine/oxide/VirtualOverlay;->close()V

    .line 683
    new-instance p1, Ljava/io/IOException;

    const-string p2, "JNI-\u043c\u043e\u0434\u0443\u043b\u044c \u043d\u0435 \u043f\u043e\u0434\u0442\u0432\u0435\u0440\u0434\u0438\u043b \u0437\u0430\u043f\u0443\u0441\u043a. \u041e\u0441\u0442\u0430\u043d\u043e\u0432\u043a\u0430 \u0437\u0430\u043f\u0440\u043e\u0448\u0435\u043d\u0430."

    const-string v0, "JNI module did not confirm startup. Stop requested."

    invoke-direct {p0, p2, v0}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 632
    :cond_f8
    move-object v7, p0

    new-instance p1, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda20;

    invoke-direct {p1, p0}, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda20;-><init>(Lcom/dofamine/oxide/MainActivity;)V

    invoke-virtual {p0, p1}, Lcom/dofamine/oxide/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 636
    new-instance p1, Ljava/io/IOException;

    const-string p2, "\u0420\u0430\u0437\u0440\u0435\u0448\u0438 \u043f\u043e\u043a\u0430\u0437 \u043f\u043e\u0432\u0435\u0440\u0445 \u0434\u0440\u0443\u0433\u0438\u0445 \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u0439 \u0438 \u043f\u043e\u0432\u0442\u043e\u0440\u0438 \u0437\u0430\u043f\u0443\u0441\u043a."

    const-string v0, "Allow display over other apps and start again."

    invoke-direct {p0, p2, v0}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private stopOverlay()Ljava/lang/String;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 686
    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "virtual_mode"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_42

    .line 687
    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->virtualDir()Ljava/io/File;

    move-result-object v0

    sget-object v1, Lcom/dofamine/oxide/MainActivity;->virtualWorker:Ljava/lang/Thread;

    .line 688
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-eqz v2, :cond_23

    new-instance v2, Ljava/io/File;

    const-string v3, "stop"

    invoke-direct {v2, v0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->createNewFile()Z

    .line 689
    :cond_23
    if-eqz v1, :cond_39

    const-wide/16 v2, 0x1388

    invoke-virtual {v1, v2, v3}, Ljava/lang/Thread;->join(J)V

    invoke-virtual {v1}, Ljava/lang/Thread;->isAlive()Z

    move-result v0

    if-eqz v0, :cond_39

    const-string v0, "\u041e\u0441\u0442\u0430\u043d\u043e\u0432\u043a\u0430 \u0437\u0430\u043f\u0440\u043e\u0448\u0435\u043d\u0430."

    const-string v1, "Stop requested."

    invoke-direct {p0, v0, v1}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 690
    :cond_39
    const-string v0, "\u0412\u0438\u0440\u0442\u0443\u0430\u043b\u044c\u043d\u044b\u0439 \u043c\u043e\u0434\u0443\u043b\u044c \u043e\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d."

    const-string v1, "Virtual module stopped."

    invoke-direct {p0, v0, v1}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 692
    :cond_42
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "set -eu; if [ ! -d "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/dofamine/oxide/MainActivity;->control:Ljava/lang/String;

    invoke-static {v1}, Lcom/dofamine/oxide/MainActivity;->q(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " ]; then echo \'\u041c\u0435\u043d\u044e \u043d\u0435 \u0437\u0430\u043f\u0443\u0449\u0435\u043d\u043e\'; exit 0; fi; touch "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/dofamine/oxide/MainActivity;->control:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/stop"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 693
    invoke-static {v1}, Lcom/dofamine/oxide/MainActivity;->q(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "; n=0; while [ -f "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/dofamine/oxide/MainActivity;->control:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/ready"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/dofamine/oxide/MainActivity;->q(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " ] && [ \"$n\" -lt 5 ]; do sleep 1; n=$((n+1)); done; if [ -f "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/dofamine/oxide/MainActivity;->control:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 694
    invoke-static {v2}, Lcom/dofamine/oxide/MainActivity;->q(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " ]; then echo \'\u041e\u0441\u0442\u0430\u043d\u043e\u0432\u043a\u0430 \u0437\u0430\u043f\u0440\u043e\u0448\u0435\u043d\u0430; \u0437\u0430\u0432\u0435\u0440\u0448\u0435\u043d\u0438\u0435 \u0435\u0449\u0451 \u043d\u0435 \u043f\u043e\u0434\u0442\u0432\u0435\u0440\u0436\u0434\u0435\u043d\u043e.\'; else n=0; while [ -f "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/dofamine/oxide/MainActivity;->control:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "/vibration.guard.pid"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 695
    invoke-static {v2}, Lcom/dofamine/oxide/MainActivity;->q(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/dofamine/oxide/MainActivity;->control:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/vibration-session.sh"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 696
    invoke-static {v1}, Lcom/dofamine/oxide/MainActivity;->q(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " ]; then /system/bin/sh "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/dofamine/oxide/MainActivity;->control:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/dofamine/oxide/MainActivity;->q(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " --restore "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/dofamine/oxide/MainActivity;->control:Ljava/lang/String;

    invoke-static {v1}, Lcom/dofamine/oxide/MainActivity;->q(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "; fi; echo \'\u041c\u0435\u043d\u044e \u043e\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d\u043e\'; fi"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 692
    invoke-direct {p0, v0}, Lcom/dofamine/oxide/MainActivity;->root(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private styleButton(Landroid/widget/Button;III)V
    .registers 8

    .line 164
    new-instance v0, Landroid/content/res/ColorStateList;

    const v1, -0x101009e

    filled-new-array {v1}, [I

    move-result-object v1

    const/4 v2, 0x0

    new-array v2, v2, [I

    filled-new-array {v1, v2}, [[I

    move-result-object v1

    iget v2, p0, Lcom/dofamine/oxide/MainActivity;->muted:I

    filled-new-array {v2, p3}, [I

    move-result-object p3

    invoke-direct {v0, v1, p3}, Landroid/content/res/ColorStateList;-><init>([[I[I)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setTextColor(Landroid/content/res/ColorStateList;)V

    new-instance p3, Landroid/graphics/drawable/RippleDrawable;

    const v0, 0x22808080

    invoke-static {v0}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v0

    iget-boolean v1, p0, Lcom/dofamine/oxide/MainActivity;->dark:Z

    if-eqz v1, :cond_2d

    const v1, 0x3d8f5c29    # 0.07f

    goto :goto_30

    :cond_2d
    const v1, 0x3d23d70a    # 0.04f

    :goto_30
    const/4 v2, -0x1

    invoke-static {p2, v2, v1}, Lcom/dofamine/oxide/MainActivity;->blend(IIF)I

    move-result v1

    const/16 v2, 0x14

    invoke-direct {p0, v1, p2, v2, p4}, Lcom/dofamine/oxide/MainActivity;->gradient(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p2

    const/4 p4, 0x0

    invoke-direct {p3, v0, p2, p4}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p1, p3}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method private surface(III)Landroid/graphics/drawable/GradientDrawable;
    .registers 5

    .line 75
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    invoke-direct {p0, p2}, Lcom/dofamine/oxide/MainActivity;->dp(I)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    if-eqz p3, :cond_1a

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lcom/dofamine/oxide/MainActivity;->dp(I)I

    move-result p1

    invoke-virtual {v0, p1, p3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    :cond_1a
    return-object v0
.end method

.method private syncRecordUi()V
    .registers 3

    .line 444
    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity;->recordHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/dofamine/oxide/MainActivity;->recordUiHeartbeat:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-boolean v0, p0, Lcom/dofamine/oxide/MainActivity;->recordUiActive:Z

    if-nez v0, :cond_19

    iget-boolean v0, p0, Lcom/dofamine/oxide/MainActivity;->capturePending:Z

    if-nez v0, :cond_19

    iget-boolean v0, p0, Lcom/dofamine/oxide/MainActivity;->companionPending:Z

    if-eqz v0, :cond_14

    goto :goto_19

    :cond_14
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/dofamine/oxide/ScreenRecordService;->writeUi(Landroid/content/Context;Z)V

    goto :goto_1e

    :cond_19
    :goto_19
    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity;->recordUiHeartbeat:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    :goto_1e
    return-void
.end method

.method private systemBars()V
    .registers 5

    .line 87
    invoke-virtual {p0}, Lcom/dofamine/oxide/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    iget v1, p0, Lcom/dofamine/oxide/MainActivity;->bg:I

    invoke-virtual {v0, v1}, Landroid/view/Window;->setStatusBarColor(I)V

    invoke-virtual {p0}, Lcom/dofamine/oxide/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    iget v1, p0, Lcom/dofamine/oxide/MainActivity;->bg:I

    invoke-virtual {v0, v1}, Landroid/view/Window;->setNavigationBarColor(I)V

    .line 88
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    const/4 v2, 0x0

    if-lt v0, v1, :cond_27

    invoke-virtual {p0}, Lcom/dofamine/oxide/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/view/Window;->setStatusBarContrastEnforced(Z)V

    invoke-virtual {p0}, Lcom/dofamine/oxide/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/view/Window;->setNavigationBarContrastEnforced(Z)V

    .line 89
    :cond_27
    nop

    .line 90
    iget-boolean v0, p0, Lcom/dofamine/oxide/MainActivity;->dark:Z

    if-nez v0, :cond_2f

    const/16 v0, 0x2710

    goto :goto_31

    :cond_2f
    const/16 v0, 0x700

    .line 91
    :goto_31
    invoke-virtual {p0}, Lcom/dofamine/oxide/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setSystemUiVisibility(I)V

    .line 92
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_57

    invoke-virtual {p0}, Lcom/dofamine/oxide/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getInsetsController()Landroid/view/WindowInsetsController;

    move-result-object v0

    if-eqz v0, :cond_57

    iget-boolean v1, p0, Lcom/dofamine/oxide/MainActivity;->dark:Z

    const/16 v3, 0x18

    if-eqz v1, :cond_53

    goto :goto_54

    :cond_53
    move v2, v3

    :goto_54
    invoke-interface {v0, v2, v3}, Landroid/view/WindowInsetsController;->setSystemBarsAppearance(II)V

    .line 93
    :cond_57
    invoke-virtual {p0}, Lcom/dofamine/oxide/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/view/Window;->setSoftInputMode(I)V

    .line 94
    return-void
.end method

.method private tap(Landroid/view/View;)V
    .registers 3

    .line 74
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setHapticFeedbackEnabled(Z)V

    return-void
.end method

.method private text(Ljava/lang/String;II)Landroid/widget/TextView;
    .registers 5

    .line 82
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    int-to-float p1, p2

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    const-string p1, "kern"

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setFontFeatureSettings(Ljava/lang/String;)V

    invoke-static {p0}, Lcom/dofamine/oxide/BrandFonts;->regular(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/4 p1, 0x0

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    return-object v0
.end method

.method private tools()Lcom/dofamine/oxide/CompanionPanels;
    .registers 11

    .line 397
    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity;->companion:Lcom/dofamine/oxide/CompanionPanels;

    if-nez v0, :cond_1e

    new-instance v1, Lcom/dofamine/oxide/CompanionPanels;

    new-instance v3, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda89;

    invoke-direct {v3, p0}, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda89;-><init>(Lcom/dofamine/oxide/MainActivity;)V

    iget-object v4, p0, Lcom/dofamine/oxide/MainActivity;->control:Ljava/lang/String;

    iget-boolean v5, p0, Lcom/dofamine/oxide/MainActivity;->english:Z

    iget v6, p0, Lcom/dofamine/oxide/MainActivity;->cardColor:I

    iget v7, p0, Lcom/dofamine/oxide/MainActivity;->ink:I

    iget v8, p0, Lcom/dofamine/oxide/MainActivity;->muted:I

    iget v9, p0, Lcom/dofamine/oxide/MainActivity;->accent:I

    move-object v2, p0

    invoke-direct/range {v1 .. v9}, Lcom/dofamine/oxide/CompanionPanels;-><init>(Landroid/app/Activity;Lcom/dofamine/oxide/CompanionPanels$Command;Ljava/lang/String;ZIIII)V

    iput-object v1, v2, Lcom/dofamine/oxide/MainActivity;->companion:Lcom/dofamine/oxide/CompanionPanels;

    goto :goto_1f

    :cond_1e
    move-object v2, p0

    :goto_1f
    iget-object v3, v2, Lcom/dofamine/oxide/MainActivity;->companion:Lcom/dofamine/oxide/CompanionPanels;

    iget-boolean v4, v2, Lcom/dofamine/oxide/MainActivity;->english:Z

    iget v5, v2, Lcom/dofamine/oxide/MainActivity;->cardColor:I

    iget v6, v2, Lcom/dofamine/oxide/MainActivity;->ink:I

    iget v7, v2, Lcom/dofamine/oxide/MainActivity;->muted:I

    iget v8, v2, Lcom/dofamine/oxide/MainActivity;->accent:I

    invoke-virtual/range {v3 .. v8}, Lcom/dofamine/oxide/CompanionPanels;->configure(ZIIII)V

    iget-object v0, v2, Lcom/dofamine/oxide/MainActivity;->companion:Lcom/dofamine/oxide/CompanionPanels;

    return-object v0
.end method

.method private tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    .line 51
    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "language"

    const/16 v2, 0x9

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    invoke-static {p1, p2, v0}, Lcom/dofamine/oxide/LocaleStrings;->text(Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private virtualDir()Ljava/io/File;
    .registers 4

    .line 600
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Lcom/dofamine/oxide/MainActivity;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "virtual-runtime"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method private virtualLog()Ljava/lang/String;
    .registers 8

    .line 602
    const-string v0, " "

    new-instance v1, Ljava/lang/StringBuilder;

    sget-object v2, Lcom/dofamine/oxide/MainActivity;->virtualResult:Ljava/lang/String;

    if-nez v2, :cond_b

    const-string v2, ""

    goto :goto_d

    :cond_b
    sget-object v2, Lcom/dofamine/oxide/MainActivity;->virtualResult:Ljava/lang/String;

    :goto_d
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 603
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1e

    if-lt v2, v3, :cond_9d

    .line 604
    :try_start_16
    const-class v2, Landroid/app/ActivityManager;

    invoke-virtual {p0, v2}, Lcom/dofamine/oxide/MainActivity;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/ActivityManager;

    .line 605
    const-string v3, "\nAndroid process exits:\n"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 606
    const/4 v3, 0x0

    const/4 v4, 0x5

    const/4 v5, 0x0

    invoke-virtual {v2, v5, v3, v4}, Landroid/app/ActivityManager;->getHistoricalProcessExitReasons(Ljava/lang/String;II)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_2e
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_8a

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/app/ApplicationExitInfo;

    .line 607
    invoke-virtual {v3}, Landroid/app/ApplicationExitInfo;->getTimestamp()J

    move-result-wide v4

    invoke-virtual {v1, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v3}, Landroid/app/ApplicationExitInfo;->getProcessName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " reason="

    .line 608
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v3}, Landroid/app/ApplicationExitInfo;->getReason()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " status="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v3}, Landroid/app/ApplicationExitInfo;->getStatus()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " pss_kb="

    .line 609
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v3}, Landroid/app/ApplicationExitInfo;->getPss()J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v3}, Landroid/app/ApplicationExitInfo;->getDescription()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_89
    .catch Ljava/lang/RuntimeException; {:try_start_16 .. :try_end_89} :catch_8b

    .line 610
    goto :goto_2e

    .line 611
    :cond_8a
    goto :goto_9d

    :catch_8b
    move-exception v0

    const-string v2, "\nExit history unavailable: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 612
    :cond_9d
    :goto_9d
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method synthetic lambda$addEditionTab$0$com-dofamine-oxide-MainActivity(ZLandroid/view/View;)V
    .registers 3

    .line 353
    invoke-direct {p0, p2}, Lcom/dofamine/oxide/MainActivity;->tap(Landroid/view/View;)V

    if-eqz p1, :cond_7

    const/4 p1, 0x1

    goto :goto_a

    :cond_7
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/dofamine/oxide/MainActivity;->nonRootTab:Z

    :goto_a
    iput-boolean p1, p0, Lcom/dofamine/oxide/MainActivity;->vipTab:Z

    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->showMainScreen()V

    return-void
.end method

.method synthetic lambda$button$0$com-dofamine-oxide-MainActivity(Landroid/view/View$OnClickListener;Landroid/view/View;)V
    .registers 3

    .line 165
    invoke-direct {p0, p2}, Lcom/dofamine/oxide/MainActivity;->tap(Landroid/view/View;)V

    invoke-interface {p1, p2}, Landroid/view/View$OnClickListener;->onClick(Landroid/view/View;)V

    return-void
.end method

.method synthetic lambda$choose$0$com-dofamine-oxide-MainActivity(Ljava/util/function/IntConsumer;Landroid/content/DialogInterface;I)V
    .registers 4

    .line 395
    invoke-interface {p1, p3}, Ljava/util/function/IntConsumer;->accept(I)V

    invoke-interface {p2}, Landroid/content/DialogInterface;->dismiss()V

    iget-object p1, p0, Lcom/dofamine/oxide/MainActivity;->settings:Landroid/app/Dialog;

    if-eqz p1, :cond_f

    iget-object p1, p0, Lcom/dofamine/oxide/MainActivity;->settings:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    :cond_f
    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->refreshPage()V

    return-void
.end method

.method synthetic lambda$footer$0$com-dofamine-oxide-MainActivity(Landroid/view/View;)V
    .registers 2

    .line 361
    invoke-direct {p0, p1}, Lcom/dofamine/oxide/MainActivity;->tap(Landroid/view/View;)V

    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->openChannelSafely()V

    return-void
.end method

.method synthetic lambda$maybeOfferInitialIdReset$0$com-dofamine-oxide-MainActivity(Landroid/content/DialogInterface;I)V
    .registers 4

    .line 331
    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "initial_id_prompt_seen"

    const/4 v0, 0x1

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    iput-boolean v0, p0, Lcom/dofamine/oxide/MainActivity;->nonRootTab:Z

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/dofamine/oxide/MainActivity;->vipTab:Z

    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->showMainScreen()V

    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->showDeviceIdReset()V

    return-void
.end method

.method synthetic lambda$maybeOfferInitialIdReset$1$com-dofamine-oxide-MainActivity(Landroid/content/DialogInterface;I)V
    .registers 4

    .line 332
    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "initial_id_prompt_seen"

    const/4 v0, 0x1

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/dofamine/oxide/MainActivity;->nonRootTab:Z

    iput-boolean p1, p0, Lcom/dofamine/oxide/MainActivity;->vipTab:Z

    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->showMainScreen()V

    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->showDeviceIdReset()V

    return-void
.end method

.method synthetic lambda$maybeOfferInitialIdReset$2$com-dofamine-oxide-MainActivity(Landroid/content/DialogInterface;I)V
    .registers 4

    .line 333
    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "initial_id_prompt_seen"

    const/4 v0, 0x1

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method synthetic lambda$maybeOfferInitialIdReset$3$com-dofamine-oxide-MainActivity(Landroid/content/DialogInterface;)V
    .registers 4

    .line 334
    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "initial_id_prompt_seen"

    const/4 v1, 0x1

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method synthetic lambda$onResume$0$com-dofamine-oxide-MainActivity()V
    .registers 1

    .line 400
    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->showRestartAfterIdReset()V

    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->maybeOfferInitialIdReset()Z

    return-void
.end method

.method synthetic lambda$page$1$com-dofamine-oxide-MainActivity(Landroid/view/View;)V
    .registers 2

    .line 108
    invoke-direct {p0, p1}, Lcom/dofamine/oxide/MainActivity;->tap(Landroid/view/View;)V

    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->showSettings()V

    return-void
.end method

.method synthetic lambda$polishDialog$0$com-dofamine-oxide-MainActivity(Landroid/widget/ListView;)V
    .registers 5

    .line 396
    const/4 v0, 0x0

    :goto_1
    invoke-virtual {p1}, Landroid/widget/ListView;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_22

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    instance-of v2, v1, Landroid/widget/CheckedTextView;

    if-eqz v2, :cond_1f

    check-cast v1, Landroid/widget/CheckedTextView;

    iget v2, p0, Lcom/dofamine/oxide/MainActivity;->ink:I

    invoke-virtual {v1, v2}, Landroid/widget/CheckedTextView;->setTextColor(I)V

    iget v2, p0, Lcom/dofamine/oxide/MainActivity;->accent:I

    invoke-static {v2}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/CheckedTextView;->setCheckMarkTintList(Landroid/content/res/ColorStateList;)V

    :cond_1f
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_22
    return-void
.end method

.method synthetic lambda$recordingChoice$0$com-dofamine-oxide-MainActivity(Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .registers 5

    .line 459
    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->recordingPrefs()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, p1, p3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    invoke-interface {p2}, Landroid/content/DialogInterface;->dismiss()V

    iget-object p1, p0, Lcom/dofamine/oxide/MainActivity;->recordDialog:Landroid/app/Dialog;

    if-eqz p1, :cond_1b

    iget-object p1, p0, Lcom/dofamine/oxide/MainActivity;->recordDialog:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    :cond_1b
    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->showRecording()V

    return-void
.end method

.method synthetic lambda$runTask$0$com-dofamine-oxide-MainActivity(Lcom/dofamine/oxide/MainActivity$Job;I)V
    .registers 6

    .line 423
    const/4 v0, 0x1

    :try_start_1
    invoke-interface {p1}, Lcom/dofamine/oxide/MainActivity$Job;->execute()Ljava/lang/String;

    move-result-object p1

    if-ne p2, v0, :cond_2b

    iget-boolean v1, p0, Lcom/dofamine/oxide/MainActivity;->nonRootTab:Z

    if-nez v1, :cond_2b

    const-string v1, "\u043c\u0435\u043d\u044e \u0437\u0430\u043f\u0443\u0449\u0435\u043d\u043e"

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2b

    const-string v1, "\u041c\u0435\u043d\u044e \u0443\u0436\u0435 \u0437\u0430\u043f\u0443\u0449\u0435\u043d\u043e"

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2b

    const-string v1, "\u0412\u0438\u0440\u0442\u0443\u0430\u043b\u044c\u043d\u044b\u0439 \u043c\u043e\u0434\u0443\u043b\u044c \u0437\u0430\u043f\u0443\u0449\u0435\u043d \u0432 \u043b\u043e\u0430\u0434\u0435\u0440\u0435."

    const-string v2, "Virtual module started inside the launcher."

    invoke-direct {p0, v1, v2}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2b

    move v1, v0

    goto :goto_2c

    :cond_2b
    const/4 v1, 0x0

    :goto_2c
    const/4 v2, 0x2

    if-ne p2, v2, :cond_38

    const-string p2, "\u0435\u0449\u0451 \u043d\u0435 \u043f\u043e\u0434\u0442\u0432\u0435\u0440\u0436\u0434\u0435\u043d\u043e"

    invoke-virtual {p1, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2
    :try_end_35
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_35} :catch_3a

    if-eqz p2, :cond_38

    goto :goto_58

    :cond_38
    move v0, v1

    goto :goto_58

    :catch_3a
    move-exception p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u041e\u0448\u0438\u0431\u043a\u0430: "

    const-string v2, "Error: "

    invoke-direct {p0, v1, v2}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_58
    sget-object p2, Lcom/dofamine/oxide/MainActivity;->SESSION:Lcom/dofamine/oxide/MainActivity$Session;

    invoke-virtual {p2, p1, v0}, Lcom/dofamine/oxide/MainActivity$Session;->finish(Ljava/lang/String;Z)V

    return-void
.end method

.method synthetic lambda$settingRow$0$com-dofamine-oxide-MainActivity(Landroid/view/View$OnClickListener;Landroid/view/View;)V
    .registers 3

    .line 394
    invoke-direct {p0, p2}, Lcom/dofamine/oxide/MainActivity;->tap(Landroid/view/View;)V

    invoke-interface {p1, p2}, Landroid/view/View$OnClickListener;->onClick(Landroid/view/View;)V

    return-void
.end method

.method synthetic lambda$showDetails$0$com-dofamine-oxide-MainActivity(Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .registers 4

    .line 392
    invoke-direct {p0, p1}, Lcom/dofamine/oxide/MainActivity;->copy(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$showDeviceIdReset$0$com-dofamine-oxide-MainActivity(ZLandroid/content/DialogInterface;I)V
    .registers 4

    .line 347
    new-instance p2, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda83;

    invoke-direct {p2, p0, p1}, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda83;-><init>(Lcom/dofamine/oxide/MainActivity;Z)V

    const/4 p1, 0x5

    invoke-direct {p0, p1, p2}, Lcom/dofamine/oxide/MainActivity;->runTask(ILcom/dofamine/oxide/MainActivity$Job;)V

    return-void
.end method

.method synthetic lambda$showDeviceIdReset$1$com-dofamine-oxide-MainActivity(Z)Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 348
    if-eqz p1, :cond_7

    invoke-static {}, Lcom/dofamine/oxide/UnifiedBridge;->resetDeviceId()Ljava/lang/String;

    move-result-object v0

    goto :goto_10

    :cond_7
    new-instance v0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda37;

    invoke-direct {v0, p0}, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda37;-><init>(Lcom/dofamine/oxide/MainActivity;)V

    invoke-static {p0, v0}, Lcom/dofamine/oxide/DeviceIdReset;->physical(Landroid/content/Context;Lcom/dofamine/oxide/DeviceIdReset$Root;)Ljava/lang/String;

    move-result-object v0

    .line 349
    :goto_10
    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    if-eqz p1, :cond_1d

    const-string p1, "software"

    goto :goto_1f

    :cond_1d
    const-string p1, "phone"

    :goto_1f
    const-string v2, "id_restart_pending"

    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    return-object v0
.end method

.method synthetic lambda$showGameBuildChoice$0$com-dofamine-oxide-MainActivity(Landroid/app/Dialog;Lcom/dofamine/oxide/GameBuild;ZZLandroid/view/View;)V
    .registers 7

    .line 560
    invoke-direct {p0, p5}, Lcom/dofamine/oxide/MainActivity;->tap(Landroid/view/View;)V

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p5, "game_build"

    iget-object v0, p2, Lcom/dofamine/oxide/GameBuild;->id:Ljava/lang/String;

    invoke-interface {p1, p5, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    new-instance p1, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda62;

    invoke-direct {p1, p0, p3, p4, p2}, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda62;-><init>(Lcom/dofamine/oxide/MainActivity;ZZLcom/dofamine/oxide/GameBuild;)V

    const/4 p2, 0x1

    invoke-direct {p0, p2, p1}, Lcom/dofamine/oxide/MainActivity;->runTask(ILcom/dofamine/oxide/MainActivity$Job;)V

    return-void
.end method

.method synthetic lambda$showGameBuildChoice$1$com-dofamine-oxide-MainActivity(ZZLcom/dofamine/oxide/GameBuild;)Ljava/lang/String;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 560
    if-eqz p1, :cond_7

    invoke-static {p0, p2, p3}, Lcom/dofamine/oxide/UnifiedBridge;->start(Landroid/app/Activity;ZLcom/dofamine/oxide/GameBuild;)Ljava/lang/String;

    move-result-object p1

    goto :goto_c

    :cond_7
    const/4 p1, 0x0

    invoke-direct {p0, p3, p1, p2}, Lcom/dofamine/oxide/MainActivity;->startOverlay(Lcom/dofamine/oxide/GameBuild;ZZ)Ljava/lang/String;

    move-result-object p1

    :goto_c
    return-object p1
.end method

.method synthetic lambda$showGameBuildChoice$2$com-dofamine-oxide-MainActivity(Landroid/app/Dialog;Landroid/content/DialogInterface;)V
    .registers 3

    .line 562
    iget-object p2, p0, Lcom/dofamine/oxide/MainActivity;->gameBuildPicker:Landroid/app/Dialog;

    if-ne p2, p1, :cond_7

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/dofamine/oxide/MainActivity;->gameBuildPicker:Landroid/app/Dialog;

    :cond_7
    return-void
.end method

.method synthetic lambda$showInstalledImports$0$com-dofamine-oxide-MainActivity(Landroid/content/pm/ApplicationInfo;Landroid/content/pm/ApplicationInfo;)I
    .registers 9

    .line 293
    iget-object v0, p1, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    const-string v1, "com.catsbit.oxidesurvivalisland"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v2, 0x1

    const/4 v3, 0x2

    const/4 v4, 0x0

    if-eqz v0, :cond_f

    move v0, v4

    goto :goto_20

    :cond_f
    sget-object v0, Lcom/dofamine/oxide/InstalledApps;->PACKAGES:[Ljava/lang/String;

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    iget-object v5, p1, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-interface {v0, v5}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1f

    move v0, v2

    goto :goto_20

    :cond_1f
    move v0, v3

    .line 294
    :goto_20
    iget-object v5, p2, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2a

    move v2, v4

    goto :goto_3a

    :cond_2a
    sget-object v1, Lcom/dofamine/oxide/InstalledApps;->PACKAGES:[Ljava/lang/String;

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    iget-object v4, p2, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-interface {v1, v4}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_39

    goto :goto_3a

    :cond_39
    move v2, v3

    .line 295
    :goto_3a
    if-eq v0, v2, :cond_41

    invoke-static {v0, v2}, Ljava/lang/Integer;->compare(II)I

    move-result p1

    return p1

    .line 296
    :cond_41
    invoke-virtual {p0}, Lcom/dofamine/oxide/MainActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/content/pm/ApplicationInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0}, Lcom/dofamine/oxide/MainActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/content/pm/ApplicationInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object p2

    invoke-interface {p2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method synthetic lambda$showInstalledImports$2$com-dofamine-oxide-MainActivity(Landroid/content/DialogInterface;I)V
    .registers 3

    .line 304
    invoke-static {p0}, Lcom/dofamine/oxide/UnifiedBridge;->importGame(Landroid/app/Activity;)V

    return-void
.end method

.method synthetic lambda$showInstalledImports$3$com-dofamine-oxide-MainActivity(Landroid/app/AlertDialog;[ZLjava/util/ArrayList;Landroid/content/DialogInterface;)V
    .registers 6

    .line 306
    const/4 p4, -0x1

    invoke-virtual {p1, p4}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object p4

    new-instance v0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda67;

    invoke-direct {v0, p0, p2, p3, p1}, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda67;-><init>(Lcom/dofamine/oxide/MainActivity;[ZLjava/util/ArrayList;Landroid/app/AlertDialog;)V

    invoke-virtual {p4, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method synthetic lambda$showInstalledImports$4$com-dofamine-oxide-MainActivity([ZLjava/util/ArrayList;Landroid/app/AlertDialog;Landroid/view/View;)V
    .registers 8

    .line 307
    new-instance p4, Ljava/util/ArrayList;

    invoke-direct {p4}, Ljava/util/ArrayList;-><init>()V

    const/4 v0, 0x0

    move v1, v0

    :goto_7
    array-length v2, p1

    if-ge v1, v2, :cond_1c

    aget-boolean v2, p1, v1

    if-eqz v2, :cond_19

    invoke-virtual {p2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/pm/ApplicationInfo;

    iget-object v2, v2, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-virtual {p4, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_19
    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    .line 308
    :cond_1c
    invoke-virtual {p4}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_2c

    const-string p1, "\u0412\u044b\u0431\u0435\u0440\u0438 \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u044f \u0434\u043b\u044f \u0438\u043c\u043f\u043e\u0440\u0442\u0430"

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    .line 309
    :cond_2c
    invoke-virtual {p3}, Landroid/app/AlertDialog;->dismiss()V

    new-instance p1, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda56;

    invoke-direct {p1, p4}, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda56;-><init>(Ljava/util/ArrayList;)V

    const/4 p2, 0x6

    invoke-direct {p0, p2, p1}, Lcom/dofamine/oxide/MainActivity;->runTask(ILcom/dofamine/oxide/MainActivity$Job;)V

    .line 320
    return-void
.end method

.method synthetic lambda$showKeyScreen$0$com-dofamine-oxide-MainActivity(Landroid/widget/EditText;Landroid/widget/TextView;)V
    .registers 6

    .line 179
    const/4 v0, 0x0

    :try_start_1
    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->keyAccess()Lcom/dofamine/oxide/KeyAccess;

    move-result-object v1

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/dofamine/oxide/KeyAccess;->activate(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_22

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setVisibility(I)V

    const-string p1, "\u0412\u0432\u0435\u0434\u0438\u0442\u0435 \u043e\u0431\u0449\u0435\u0441\u0442\u0432\u0435\u043d\u043d\u044b\u0439 \u0431\u0435\u0441\u043f\u043b\u0430\u0442\u043d\u044b\u0439 \u043a\u043b\u044e\u0447!"

    const-string v1, "Enter the free public key!"

    invoke-direct {p0, p1, v1}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_21
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_21} :catch_47

    return-void

    :cond_22
    const-string p2, "input_method"

    invoke-virtual {p0, p2}, Lcom/dofamine/oxide/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/view/inputmethod/InputMethodManager;

    if-eqz p2, :cond_33

    invoke-virtual {p1}, Landroid/widget/EditText;->getWindowToken()Landroid/os/IBinder;

    move-result-object p1

    invoke-virtual {p2, p1, v0}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    :cond_33
    const-string p1, ""

    iput-object p1, p0, Lcom/dofamine/oxide/MainActivity;->keyDraft:Ljava/lang/String;

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/dofamine/oxide/MainActivity;->keyInput:Landroid/widget/EditText;

    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->showMainScreen()V

    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->maybeOfferInitialIdReset()Z

    move-result p1

    if-nez p1, :cond_46

    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->openActivationChannel()V

    :cond_46
    return-void

    :catch_47
    move-exception p1

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setVisibility(I)V

    const-string p1, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0441\u043e\u0445\u0440\u0430\u043d\u0438\u0442\u044c \u0434\u043e\u0441\u0442\u0443\u043f."

    const-string v0, "Could not save access."

    invoke-direct {p0, p1, v0}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method synthetic lambda$showMainScreen$0$com-dofamine-oxide-MainActivity(Landroid/view/View;)V
    .registers 2

    .line 213
    invoke-direct {p0, p1}, Lcom/dofamine/oxide/MainActivity;->tap(Landroid/view/View;)V

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/dofamine/oxide/MainActivity;->nonRootTab:Z

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/dofamine/oxide/MainActivity;->vipTab:Z

    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->showMainScreen()V

    return-void
.end method

.method synthetic lambda$showNonRoot$0$com-dofamine-oxide-MainActivity(Landroid/view/View;)V
    .registers 2

    .line 244
    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->showDetails()V

    return-void
.end method

.method synthetic lambda$showNonRoot$1$com-dofamine-oxide-MainActivity(Landroid/view/View;)V
    .registers 2

    .line 245
    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->showDeviceIdReset()V

    return-void
.end method

.method synthetic lambda$showNonRoot$2$com-dofamine-oxide-MainActivity(Landroid/view/View;)V
    .registers 2

    .line 246
    iget-boolean p1, p0, Lcom/dofamine/oxide/MainActivity;->vipTab:Z

    if-eqz p1, :cond_13

    new-instance p1, Lcom/dofamine/oxide/VipAccess;

    invoke-direct {p1, p0}, Lcom/dofamine/oxide/VipAccess;-><init>(Landroid/content/Context;)V

    invoke-virtual {p1}, Lcom/dofamine/oxide/VipAccess;->hasAccess()Z

    move-result p1

    if-nez p1, :cond_13

    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->showVipActivation()V

    return-void

    :cond_13
    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lcom/dofamine/oxide/MainActivity;->showGameBuildChoice(Z)V

    return-void
.end method

.method synthetic lambda$showNonRoot$3$com-dofamine-oxide-MainActivity(Landroid/view/View;)V
    .registers 3

    .line 247
    new-instance p1, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda70;

    invoke-direct {p1}, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda70;-><init>()V

    const/4 v0, 0x1

    invoke-direct {p0, v0, p1}, Lcom/dofamine/oxide/MainActivity;->runTask(ILcom/dofamine/oxide/MainActivity$Job;)V

    return-void
.end method

.method synthetic lambda$showNonRoot$4$com-dofamine-oxide-MainActivity(Landroid/view/View;)V
    .registers 2

    .line 248
    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->showVipActivation()V

    return-void
.end method

.method synthetic lambda$showNonRoot$5$com-dofamine-oxide-MainActivity(Landroid/view/View;)V
    .registers 2

    .line 250
    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->showMicroGLogin()V

    return-void
.end method

.method synthetic lambda$showNonRoot$6$com-dofamine-oxide-MainActivity(Landroid/view/View;)V
    .registers 2

    .line 251
    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->showPlayGamesProfile()V

    return-void
.end method

.method synthetic lambda$showNonRoot$7$com-dofamine-oxide-MainActivity(Landroid/view/View;)V
    .registers 3

    .line 252
    new-instance p1, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda0;

    invoke-direct {p1}, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda0;-><init>()V

    const/4 v0, 0x1

    invoke-direct {p0, v0, p1}, Lcom/dofamine/oxide/MainActivity;->runTask(ILcom/dofamine/oxide/MainActivity$Job;)V

    return-void
.end method

.method synthetic lambda$showNonRoot$8$com-dofamine-oxide-MainActivity(Landroid/view/View;)V
    .registers 3

    .line 253
    new-instance p1, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda92;

    invoke-direct {p1}, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda92;-><init>()V

    const/4 v0, 0x1

    invoke-direct {p0, v0, p1}, Lcom/dofamine/oxide/MainActivity;->runTask(ILcom/dofamine/oxide/MainActivity$Job;)V

    return-void
.end method

.method synthetic lambda$showNonRoot$9$com-dofamine-oxide-MainActivity(Landroid/view/View;)V
    .registers 3

    .line 254
    new-instance p1, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda57;

    invoke-direct {p1}, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda57;-><init>()V

    const/4 v0, 0x2

    invoke-direct {p0, v0, p1}, Lcom/dofamine/oxide/MainActivity;->runTask(ILcom/dofamine/oxide/MainActivity$Job;)V

    return-void
.end method

.method synthetic lambda$showPlayGamesProfile$0$com-dofamine-oxide-MainActivity(Landroid/content/DialogInterface;I)V
    .registers 4

    .line 274
    invoke-virtual {p0}, Lcom/dofamine/oxide/MainActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    const-string p2, "com.google.android.play.games"

    invoke-virtual {p1, p2}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    .line 275
    const-string p2, "android.intent.action.VIEW"

    if-nez p1, :cond_1f

    new-instance p1, Landroid/content/Intent;

    const-string v0, "market://details?id=com.google.android.play.games"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-direct {p1, p2, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    const-string v0, "com.android.vending"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    .line 276
    :cond_1f
    :try_start_1f
    invoke-direct {p0, p1}, Lcom/dofamine/oxide/MainActivity;->openOutside(Landroid/content/Intent;)V
    :try_end_22
    .catch Ljava/lang/RuntimeException; {:try_start_1f .. :try_end_22} :catch_23

    .line 279
    goto :goto_39

    .line 276
    :catch_23
    move-exception p1

    .line 277
    :try_start_24
    new-instance p1, Landroid/content/Intent;

    const-string v0, "https://play.google.com/store/apps/details?id=com.google.android.play.games"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-direct {p1, p2, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-direct {p0, p1}, Lcom/dofamine/oxide/MainActivity;->openOutside(Landroid/content/Intent;)V
    :try_end_32
    .catch Ljava/lang/RuntimeException; {:try_start_24 .. :try_end_32} :catch_33

    .line 278
    goto :goto_39

    :catch_33
    move-exception p1

    const-string p1, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u043e\u0442\u043a\u0440\u044b\u0442\u044c Play Games. \u041e\u0442\u043a\u0440\u043e\u0439 \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u0435 Google Play Games \u043d\u0430 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0435."

    invoke-direct {p0, p1}, Lcom/dofamine/oxide/MainActivity;->localError(Ljava/lang/String;)V

    .line 280
    :goto_39
    return-void
.end method

.method synthetic lambda$showRecording$0$com-dofamine-oxide-MainActivity([Ljava/lang/String;Landroid/view/View;)V
    .registers 5

    .line 466
    const-string p2, "\u041a\u0430\u0447\u0435\u0441\u0442\u0432\u043e"

    const-string v0, "Quality"

    invoke-direct {p0, p2, v0}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x0

    const-string v1, "quality"

    invoke-direct {p0, v1, p2, p1, v0}, Lcom/dofamine/oxide/MainActivity;->recordingChoice(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;I)V

    return-void
.end method

.method synthetic lambda$showRecording$1$com-dofamine-oxide-MainActivity([Ljava/lang/String;Landroid/view/View;)V
    .registers 5

    .line 467
    const-string p2, "FPS"

    const/4 v0, 0x1

    const-string v1, "fps"

    invoke-direct {p0, v1, p2, p1, v0}, Lcom/dofamine/oxide/MainActivity;->recordingChoice(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;I)V

    return-void
.end method

.method synthetic lambda$showRecording$2$com-dofamine-oxide-MainActivity([Ljava/lang/String;Landroid/view/View;)V
    .registers 5

    .line 468
    const-string p2, "\u0411\u0438\u0442\u0440\u0435\u0439\u0442"

    const-string v0, "Bitrate"

    invoke-direct {p0, p2, v0}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x2

    const-string v1, "bitrate"

    invoke-direct {p0, v1, p2, p1, v0}, Lcom/dofamine/oxide/MainActivity;->recordingChoice(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;I)V

    return-void
.end method

.method synthetic lambda$showRecording$3$com-dofamine-oxide-MainActivity([Ljava/lang/String;Landroid/view/View;)V
    .registers 5

    .line 469
    const-string p2, "\u041e\u0440\u0438\u0435\u043d\u0442\u0430\u0446\u0438\u044f"

    const-string v0, "Orientation"

    invoke-direct {p0, p2, v0}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x0

    const-string v1, "orientation"

    invoke-direct {p0, v1, p2, p1, v0}, Lcom/dofamine/oxide/MainActivity;->recordingChoice(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;I)V

    return-void
.end method

.method synthetic lambda$showRecording$5$com-dofamine-oxide-MainActivity(Landroid/view/View;)V
    .registers 3

    .line 474
    iget-object p1, p0, Lcom/dofamine/oxide/MainActivity;->recordDialog:Landroid/app/Dialog;

    if-eqz p1, :cond_9

    iget-object p1, p0, Lcom/dofamine/oxide/MainActivity;->recordDialog:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    :cond_9
    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->tools()Lcom/dofamine/oxide/CompanionPanels;

    move-result-object p1

    const-string v0, "history"

    invoke-virtual {p1, v0}, Lcom/dofamine/oxide/CompanionPanels;->show(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$showRecording$6$com-dofamine-oxide-MainActivity(Ljava/lang/String;Landroid/view/View;)V
    .registers 5

    .line 475
    const/4 p2, 0x1

    :try_start_1
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    const-string v1, "video/mp4"

    invoke-virtual {v0, p1, v1}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/dofamine/oxide/MainActivity;->openOutside(Landroid/content/Intent;)V
    :try_end_19
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_19} :catch_1a

    goto :goto_2a

    :catch_1a
    move-exception p1

    const-string p1, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u043e\u0442\u043a\u0440\u044b\u0442\u044c \u0432\u0438\u0434\u0435\u043e"

    const-string v0, "Cannot open video"

    invoke-direct {p0, p1, v0}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :goto_2a
    return-void
.end method

.method synthetic lambda$showRecording$7$com-dofamine-oxide-MainActivity(Landroid/app/AlertDialog;ZLandroid/content/DialogInterface;)V
    .registers 5

    .line 476
    invoke-direct {p0, p1}, Lcom/dofamine/oxide/MainActivity;->polishDialog(Landroid/app/AlertDialog;)V

    const/4 p3, -0x1

    invoke-virtual {p1, p3}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object p3

    new-instance v0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda38;

    invoke-direct {v0, p0, p1, p2}, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda38;-><init>(Lcom/dofamine/oxide/MainActivity;Landroid/app/AlertDialog;Z)V

    invoke-virtual {p3, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method synthetic lambda$showRecording$8$com-dofamine-oxide-MainActivity(Landroid/app/AlertDialog;ZLandroid/view/View;)V
    .registers 4

    .line 476
    invoke-direct {p0, p3}, Lcom/dofamine/oxide/MainActivity;->tap(Landroid/view/View;)V

    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    if-eqz p2, :cond_19

    new-instance p1, Landroid/content/Intent;

    const-class p2, Lcom/dofamine/oxide/ScreenRecordService;

    invoke-direct {p1, p0, p2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string p2, "com.dofamine.oxide.RECORD_STOP"

    invoke-virtual {p1, p2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/dofamine/oxide/MainActivity;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    goto :goto_1c

    :cond_19
    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->requestRecording()V

    :goto_1c
    return-void
.end method

.method synthetic lambda$showRestartAfterIdReset$0$com-dofamine-oxide-MainActivity(Landroid/content/DialogInterface;I)V
    .registers 3

    .line 341
    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "id_restart_pending"

    invoke-interface {p1, p2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method synthetic lambda$showRoot$0$com-dofamine-oxide-MainActivity(Landroid/view/View;)V
    .registers 2

    .line 225
    invoke-direct {p0, p1}, Lcom/dofamine/oxide/MainActivity;->tap(Landroid/view/View;)V

    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->showDetails()V

    return-void
.end method

.method synthetic lambda$showRoot$1$com-dofamine-oxide-MainActivity(Landroid/view/View;)V
    .registers 2

    .line 227
    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->showVipActivation()V

    return-void
.end method

.method synthetic lambda$showRoot$2$com-dofamine-oxide-MainActivity(Landroid/view/View;)V
    .registers 2

    .line 229
    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->showDeviceIdReset()V

    return-void
.end method

.method synthetic lambda$showRoot$3$com-dofamine-oxide-MainActivity(Landroid/view/View;)V
    .registers 3

    .line 230
    invoke-static {}, Landroid/os/Process;->is64Bit()Z

    move-result p1

    if-nez p1, :cond_c

    const-string p1, "Root-\u043c\u043e\u0434\u0443\u043b\u044c \u0441\u043e\u0444\u0442\u0430 \u043f\u043e\u043a\u0430 \u0434\u043e\u0441\u0442\u0443\u043f\u0435\u043d \u0442\u043e\u043b\u044c\u043a\u043e \u043d\u0430 ARM64. \u041d\u0430 \u044d\u0442\u043e\u043c \u0443\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u0435 \u0438\u0441\u043f\u043e\u043b\u044c\u0437\u0443\u0439 Non Root \u0434\u043b\u044f \u0437\u0430\u043f\u0443\u0441\u043a\u0430 \u0432\u0438\u0440\u0442\u0443\u0430\u043b\u043a\u0438."

    invoke-direct {p0, p1}, Lcom/dofamine/oxide/MainActivity;->localError(Ljava/lang/String;)V

    return-void

    :cond_c
    iget-boolean p1, p0, Lcom/dofamine/oxide/MainActivity;->vipTab:Z

    if-eqz p1, :cond_1f

    new-instance p1, Lcom/dofamine/oxide/VipAccess;

    invoke-direct {p1, p0}, Lcom/dofamine/oxide/VipAccess;-><init>(Landroid/content/Context;)V

    invoke-virtual {p1}, Lcom/dofamine/oxide/VipAccess;->hasAccess()Z

    move-result p1

    if-nez p1, :cond_1f

    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->showVipActivation()V

    return-void

    :cond_1f
    new-instance p1, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda22;

    invoke-direct {p1, p0}, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda22;-><init>(Lcom/dofamine/oxide/MainActivity;)V

    const/4 v0, 0x4

    invoke-direct {p0, v0, p1}, Lcom/dofamine/oxide/MainActivity;->runTask(ILcom/dofamine/oxide/MainActivity$Job;)V

    return-void
.end method

.method synthetic lambda$showRoot$4$com-dofamine-oxide-MainActivity()Ljava/lang/String;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 230
    const/16 v0, 0x3c

    const/4 v1, 0x1

    const-string v2, "true"

    invoke-direct {p0, v2, v0, v1}, Lcom/dofamine/oxide/MainActivity;->root(Ljava/lang/String;IZ)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method synthetic lambda$showRoot$5$com-dofamine-oxide-MainActivity(Landroid/view/View;)V
    .registers 2

    .line 231
    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->launchGame()V

    return-void
.end method

.method synthetic lambda$showRoot$6$com-dofamine-oxide-MainActivity(Landroid/view/View;)V
    .registers 3

    .line 232
    new-instance p1, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda5;

    invoke-direct {p1, p0}, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda5;-><init>(Lcom/dofamine/oxide/MainActivity;)V

    const/4 v0, 0x2

    invoke-direct {p0, v0, p1}, Lcom/dofamine/oxide/MainActivity;->runTask(ILcom/dofamine/oxide/MainActivity$Job;)V

    return-void
.end method

.method synthetic lambda$showRoot$7$com-dofamine-oxide-MainActivity()Ljava/lang/String;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 232
    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->stopOverlay()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method synthetic lambda$showRoot$8$com-dofamine-oxide-MainActivity(Landroid/view/View;)V
    .registers 2

    .line 234
    invoke-direct {p0, p1}, Lcom/dofamine/oxide/MainActivity;->tap(Landroid/view/View;)V

    invoke-static {}, Lcom/dofamine/oxide/VirtualOverlay;->toggleWindows()V

    return-void
.end method

.method synthetic lambda$showRoot$9$com-dofamine-oxide-MainActivity(Landroid/view/View;)Z
    .registers 3

    .line 236
    invoke-direct {p0, p1}, Lcom/dofamine/oxide/MainActivity;->tap(Landroid/view/View;)V

    sget-object p1, Lcom/dofamine/oxide/MainActivity;->SESSION:Lcom/dofamine/oxide/MainActivity$Session;

    monitor-enter p1

    :try_start_6
    sget-object v0, Lcom/dofamine/oxide/MainActivity;->SESSION:Lcom/dofamine/oxide/MainActivity$Session;

    iget-object v0, v0, Lcom/dofamine/oxide/MainActivity$Session;->detail:Ljava/lang/String;

    monitor-exit p1
    :try_end_b
    .catchall {:try_start_6 .. :try_end_b} :catchall_18

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_13

    const/4 p1, 0x0

    return p1

    :cond_13
    invoke-direct {p0, v0}, Lcom/dofamine/oxide/MainActivity;->copy(Ljava/lang/String;)V

    const/4 p1, 0x1

    return p1

    :catchall_18
    move-exception v0

    :try_start_19
    monitor-exit p1
    :try_end_1a
    .catchall {:try_start_19 .. :try_end_1a} :catchall_18

    throw v0
.end method

.method synthetic lambda$showSettings$0$com-dofamine-oxide-MainActivity(Landroid/view/View;)V
    .registers 2

    .line 406
    invoke-direct {p0, p1}, Lcom/dofamine/oxide/MainActivity;->tap(Landroid/view/View;)V

    iget-object p1, p0, Lcom/dofamine/oxide/MainActivity;->settings:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    return-void
.end method

.method synthetic lambda$showSettings$1$com-dofamine-oxide-MainActivity([Ljava/lang/String;ILandroid/view/View;)V
    .registers 5

    .line 408
    const-string p3, "\u0422\u0435\u043c\u0430"

    const-string v0, "Theme"

    invoke-direct {p0, p3, v0}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    new-instance v0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0}, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda4;-><init>(Lcom/dofamine/oxide/MainActivity;)V

    invoke-direct {p0, p3, p1, p2, v0}, Lcom/dofamine/oxide/MainActivity;->choose(Ljava/lang/String;[Ljava/lang/String;ILjava/util/function/IntConsumer;)V

    return-void
.end method

.method synthetic lambda$showSettings$10$com-dofamine-oxide-MainActivity(Landroid/view/View;)V
    .registers 2

    .line 416
    iget-object p1, p0, Lcom/dofamine/oxide/MainActivity;->settings:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->showRecording()V

    return-void
.end method

.method synthetic lambda$showSettings$2$com-dofamine-oxide-MainActivity(I)V
    .registers 4

    .line 408
    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "theme"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method synthetic lambda$showSettings$3$com-dofamine-oxide-MainActivity([Ljava/lang/String;ILandroid/view/View;)V
    .registers 5

    .line 410
    const-string p3, "\u0410\u043a\u0446\u0435\u043d\u0442"

    const-string v0, "Accent"

    invoke-direct {p0, p3, v0}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    new-instance v0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda53;

    invoke-direct {v0, p0}, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda53;-><init>(Lcom/dofamine/oxide/MainActivity;)V

    invoke-direct {p0, p3, p1, p2, v0}, Lcom/dofamine/oxide/MainActivity;->choose(Ljava/lang/String;[Ljava/lang/String;ILjava/util/function/IntConsumer;)V

    return-void
.end method

.method synthetic lambda$showSettings$4$com-dofamine-oxide-MainActivity(I)V
    .registers 4

    .line 410
    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "accent"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method synthetic lambda$showSettings$5$com-dofamine-oxide-MainActivity(Landroid/view/View;)V
    .registers 6

    .line 411
    const-string p1, "\u042f\u0437\u044b\u043a"

    const-string v0, "Language"

    invoke-direct {p0, p1, v0}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    sget-object v0, Lcom/dofamine/oxide/LocaleStrings;->NAMES:[Ljava/lang/String;

    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "language"

    const/16 v3, 0x9

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    new-instance v2, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda15;

    invoke-direct {v2, p0}, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda15;-><init>(Lcom/dofamine/oxide/MainActivity;)V

    invoke-direct {p0, p1, v0, v1, v2}, Lcom/dofamine/oxide/MainActivity;->choose(Ljava/lang/String;[Ljava/lang/String;ILjava/util/function/IntConsumer;)V

    return-void
.end method

.method synthetic lambda$showSettings$6$com-dofamine-oxide-MainActivity(I)V
    .registers 4

    .line 411
    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "language"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method synthetic lambda$showSettings$7$com-dofamine-oxide-MainActivity(Landroid/view/View;)V
    .registers 3

    .line 413
    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->tools()Lcom/dofamine/oxide/CompanionPanels;

    move-result-object p1

    const-string v0, "profiles"

    invoke-virtual {p1, v0}, Lcom/dofamine/oxide/CompanionPanels;->show(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$showSettings$8$com-dofamine-oxide-MainActivity(Landroid/view/View;)V
    .registers 3

    .line 414
    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->tools()Lcom/dofamine/oxide/CompanionPanels;

    move-result-object p1

    const-string v0, "layout"

    invoke-virtual {p1, v0}, Lcom/dofamine/oxide/CompanionPanels;->show(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$showSettings$9$com-dofamine-oxide-MainActivity(Landroid/view/View;)V
    .registers 3

    .line 415
    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->tools()Lcom/dofamine/oxide/CompanionPanels;

    move-result-object p1

    const-string v0, "history"

    invoke-virtual {p1, v0}, Lcom/dofamine/oxide/CompanionPanels;->show(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$showVipActivation$0$com-dofamine-oxide-MainActivity(Landroid/app/AlertDialog;Landroid/widget/EditText;Landroid/widget/TextView;Landroid/content/DialogInterface;)V
    .registers 6

    .line 195
    const/4 p4, -0x1

    invoke-virtual {p1, p4}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object p4

    new-instance v0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda39;

    invoke-direct {v0, p0, p2, p1, p3}, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda39;-><init>(Lcom/dofamine/oxide/MainActivity;Landroid/widget/EditText;Landroid/app/AlertDialog;Landroid/widget/TextView;)V

    invoke-virtual {p4, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method synthetic lambda$showVipActivation$1$com-dofamine-oxide-MainActivity(Landroid/widget/EditText;Landroid/app/AlertDialog;Landroid/widget/TextView;Landroid/view/View;)V
    .registers 6

    .line 197
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p4, -0x1

    invoke-virtual {p2, p4}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object p4

    const/4 v0, 0x0

    invoke-virtual {p4, v0}, Landroid/widget/Button;->setEnabled(Z)V

    const-string p4, "\u041f\u0440\u043e\u0432\u0435\u0440\u043a\u0430 \u043a\u043b\u044e\u0447\u0430\u2026"

    const-string v0, "Checking key\u2026"

    invoke-direct {p0, p4, v0}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p3, p4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 199
    sget-object p4, Lcom/dofamine/oxide/MainActivity;->WORKER:Ljava/util/concurrent/ExecutorService;

    new-instance v0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda1;-><init>(Lcom/dofamine/oxide/MainActivity;Ljava/lang/String;Landroid/app/AlertDialog;Landroid/widget/TextView;)V

    invoke-interface {p4, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 201
    return-void
.end method

.method synthetic lambda$showVipActivation$2$com-dofamine-oxide-MainActivity(Ljava/lang/String;Landroid/app/AlertDialog;Landroid/widget/TextView;)V
    .registers 5

    .line 199
    :try_start_0
    new-instance v0, Lcom/dofamine/oxide/VipAccess;

    invoke-direct {v0, p0}, Lcom/dofamine/oxide/VipAccess;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Lcom/dofamine/oxide/VipAccess;->activate(Ljava/lang/String;)Z

    new-instance p1, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda58;

    invoke-direct {p1, p0, p2}, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda58;-><init>(Lcom/dofamine/oxide/MainActivity;Landroid/app/AlertDialog;)V

    invoke-virtual {p0, p1}, Lcom/dofamine/oxide/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_10} :catch_11

    goto :goto_1a

    :catch_11
    move-exception p1

    new-instance v0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda59;

    invoke-direct {v0, p3, p1, p2}, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda59;-><init>(Landroid/widget/TextView;Ljava/lang/Exception;Landroid/app/AlertDialog;)V

    invoke-virtual {p0, v0}, Lcom/dofamine/oxide/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    :goto_1a
    return-void
.end method

.method synthetic lambda$showVipActivation$3$com-dofamine-oxide-MainActivity(Landroid/app/AlertDialog;)V
    .registers 2

    .line 199
    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->showMainScreen()V

    return-void
.end method

.method synthetic lambda$showVipScreen$0$com-dofamine-oxide-MainActivity(Landroid/view/View;)V
    .registers 2

    .line 259
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/dofamine/oxide/MainActivity;->vipTab:Z

    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->showMainScreen()V

    return-void
.end method

.method synthetic lambda$showVipScreen$1$com-dofamine-oxide-MainActivity(ZLandroid/view/View;)V
    .registers 3

    .line 264
    iput-boolean p1, p0, Lcom/dofamine/oxide/MainActivity;->nonRootTab:Z

    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->showMainScreen()V

    return-void
.end method

.method synthetic lambda$startVirtual$0$com-dofamine-oxide-MainActivity()V
    .registers 5

    .line 633
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.action.MANAGE_OVERLAY_PERMISSION"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "package:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 634
    invoke-virtual {p0}, Lcom/dofamine/oxide/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 633
    invoke-direct {p0, v0}, Lcom/dofamine/oxide/MainActivity;->openOutside(Landroid/content/Intent;)V
    :try_end_25
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_25} :catch_26

    goto :goto_27

    .line 634
    :catch_26
    move-exception v0

    :goto_27
    nop

    .line 635
    return-void
.end method

.method synthetic lambda$startVirtual$1$com-dofamine-oxide-MainActivity(Lcom/dofamine/oxide/GameBuild;ZLjava/lang/String;Ljava/lang/String;Lcom/dofamine/oxide/VirtualOverlay;)V
    .registers 8

    .line 652
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p1, Lcom/dofamine/oxide/GameBuild;->id:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    if-eqz p2, :cond_10

    const-string p2, "-vip"

    goto :goto_12

    :cond_10
    const-string p2, ""

    :goto_12
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p5}, Lcom/dofamine/oxide/VirtualOverlay;->awaitSurface()Landroid/view/Surface;

    move-result-object v0

    invoke-static {p2, p3, p4, v0}, Lcom/dofamine/oxide/LicenseBridge;->virtualRun(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/view/Surface;)I

    move-result p2
    :try_end_22
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_22} :catch_b5
    .catchall {:try_start_0 .. :try_end_22} :catchall_b3

    .line 654
    invoke-virtual {p5}, Lcom/dofamine/oxide/VirtualOverlay;->close()V

    .line 656
    packed-switch p2, :pswitch_data_d4

    .line 671
    :pswitch_28
    const-string p1, "\u041c\u043e\u0434\u0443\u043b\u044c \u0437\u0430\u0432\u0435\u0440\u0448\u0438\u043b\u0441\u044f."

    const-string p3, "Module stopped."

    invoke-direct {p0, p1, p3}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_8d

    .line 670
    :pswitch_31
    const-string p1, "JNI-\u043c\u043e\u0434\u0443\u043b\u044c \u043d\u0435 \u0441\u043c\u043e\u0433 \u043f\u0440\u043e\u0447\u0438\u0442\u0430\u0442\u044c \u0430\u043a\u0442\u0438\u0432\u0430\u0446\u0438\u044e."

    const-string p3, "JNI module could not read the activation receipt."

    invoke-direct {p0, p1, p3}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_8d

    .line 669
    :pswitch_3a
    const-string p1, "JNI-\u043c\u043e\u0434\u0443\u043b\u044c \u043d\u0435 \u0437\u0430\u0433\u0440\u0443\u0437\u0438\u043b\u0441\u044f."

    const-string p3, "JNI module did not load."

    invoke-direct {p0, p1, p3}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_8d

    .line 668
    :pswitch_43
    const-string p1, "\u0413\u0440\u0430\u0444\u0438\u0447\u0435\u0441\u043a\u0438\u0439 \u0438\u043d\u0442\u0435\u0440\u0444\u0435\u0439\u0441 \u0441\u0438\u0441\u0442\u0435\u043c\u044b \u043d\u0435\u0434\u043e\u0441\u0442\u0443\u043f\u0435\u043d \u043f\u0440\u043e\u0446\u0435\u0441\u0441\u0443 \u043b\u043e\u0430\u0434\u0435\u0440\u0430."

    const-string p3, "System graphics interface unavailable to the launcher process."

    invoke-direct {p0, p1, p3}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_8d

    .line 667
    :pswitch_4c
    const-string p1, "\u041a\u0430\u0442\u0430\u043b\u043e\u0433 \u0437\u0430\u043d\u044f\u0442 \u0438\u043b\u0438 \u043d\u0435\u0434\u043e\u0441\u0442\u0443\u043f\u0435\u043d \u0434\u043b\u044f \u0437\u0430\u043f\u0438\u0441\u0438."

    const-string p3, "The runtime directory is busy or not writable."

    invoke-direct {p0, p1, p3}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_8d

    .line 661
    :pswitch_55
    sget-object p3, Lcom/dofamine/oxide/GameBuild;->BETA:Lcom/dofamine/oxide/GameBuild;

    if-ne p1, p3, :cond_5b

    const/4 p1, 0x1

    goto :goto_5c

    :cond_5b
    const/4 p1, 0x0

    :goto_5c
    invoke-static {p1}, Lcom/dofamine/oxide/LicenseBridge;->virtualProbe(Z)Ljava/lang/String;

    move-result-object p1

    .line 662
    const-string p3, "Oxide PID not visible"

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_8d

    .line 663
    const-string p1, "Oxide \u043d\u0435 \u0437\u0430\u043f\u0443\u0449\u0435\u043d, \u0437\u0430\u043f\u0443\u0441\u0442\u0438\u0442\u0435 \u0438\u0433\u0440\u0443"

    const-string p2, "Oxide is not running. Launch the game."

    invoke-direct {p0, p1, p2}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    sput-object p1, Lcom/dofamine/oxide/MainActivity;->virtualResult:Ljava/lang/String;

    .line 664
    return-void

    .line 659
    :pswitch_73
    const-string p1, "\u041d\u0435\u0434\u043e\u0441\u0442\u0443\u043f\u0435\u043d \u0432\u0432\u043e\u0434 \u0447\u0435\u0440\u0435\u0437 /dev/input."

    const-string p3, "Input through /dev/input is unavailable."

    invoke-direct {p0, p1, p3}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_8d

    .line 658
    :pswitch_7c
    const-string p1, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0441\u043e\u0437\u0434\u0430\u0442\u044c \u043f\u043e\u0432\u0435\u0440\u0445\u043d\u043e\u0441\u0442\u044c \u043e\u0432\u0435\u0440\u043b\u0435\u044f."

    const-string p3, "Could not create the overlay surface."

    invoke-direct {p0, p1, p3}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_8d

    .line 657
    :pswitch_85
    const-string p1, "\u041f\u0440\u0438\u0432\u0430\u0442\u043d\u044b\u0439 \u043a\u0430\u0442\u0430\u043b\u043e\u0433 \u043d\u0435\u0434\u043e\u0441\u0442\u0443\u043f\u0435\u043d \u0438\u0437 JNI."

    const-string p3, "Private directory unavailable from JNI."

    invoke-direct {p0, p1, p3}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 673
    :cond_8d
    :goto_8d
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "JNI, \u043a\u043e\u0434 "

    const-string p5, "JNI, code "

    invoke-direct {p0, p4, p5}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, ". "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    sput-object p1, Lcom/dofamine/oxide/MainActivity;->virtualResult:Ljava/lang/String;

    .line 674
    return-void

    .line 654
    :catchall_b3
    move-exception p1

    goto :goto_cf

    .line 653
    :catch_b5
    move-exception p1

    :try_start_b6
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "Android overlay: "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    sput-object p1, Lcom/dofamine/oxide/MainActivity;->virtualResult:Ljava/lang/String;
    :try_end_cb
    .catchall {:try_start_b6 .. :try_end_cb} :catchall_b3

    .line 654
    invoke-virtual {p5}, Lcom/dofamine/oxide/VirtualOverlay;->close()V

    .line 653
    return-void

    .line 654
    :goto_cf
    invoke-virtual {p5}, Lcom/dofamine/oxide/VirtualOverlay;->close()V

    throw p1

    nop

    :pswitch_data_d4
    .packed-switch 0x40
        :pswitch_85
        :pswitch_28
        :pswitch_28
        :pswitch_28
        :pswitch_28
        :pswitch_28
        :pswitch_7c
        :pswitch_73
        :pswitch_55
        :pswitch_4c
        :pswitch_43
        :pswitch_3a
        :pswitch_28
        :pswitch_31
    .end packed-switch
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .registers 6

    .line 487
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    const/16 v0, 0x6c2

    const/4 v1, 0x0

    if-eq p1, v0, :cond_10

    const/16 v0, 0x6c3

    if-eq p1, v0, :cond_10

    const/16 v0, 0x6c5

    if-ne p1, v0, :cond_15

    :cond_10
    iput-boolean v1, p0, Lcom/dofamine/oxide/MainActivity;->companionPending:Z

    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->syncRecordUi()V

    :cond_15
    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->tools()Lcom/dofamine/oxide/CompanionPanels;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lcom/dofamine/oxide/CompanionPanels;->activityResult(IILandroid/content/Intent;)Z

    move-result v0

    if-eqz v0, :cond_20

    return-void

    :cond_20
    const/16 v0, 0x5a0

    if-ne p1, v0, :cond_93

    iget-boolean p1, p0, Lcom/dofamine/oxide/MainActivity;->capturePending:Z

    if-nez p1, :cond_29

    goto :goto_93

    :cond_29
    iput-boolean v1, p0, Lcom/dofamine/oxide/MainActivity;->capturePending:Z

    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->syncRecordUi()V

    const/4 p1, -0x1

    if-ne p2, p1, :cond_84

    if-nez p3, :cond_34

    goto :goto_84

    :cond_34
    sget-object p1, Lcom/dofamine/oxide/ScreenRecordService;->SESSION:Lcom/dofamine/oxide/RecordingSession;

    invoke-virtual {p1}, Lcom/dofamine/oxide/RecordingSession;->busy()Z

    move-result p1

    if-eqz p1, :cond_3d

    return-void

    :cond_3d
    :try_start_3d
    sget-object p1, Lcom/dofamine/oxide/ScreenRecordService;->SESSION:Lcom/dofamine/oxide/RecordingSession;

    invoke-virtual {p1}, Lcom/dofamine/oxide/RecordingSession;->completions()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/dofamine/oxide/MainActivity;->recordCompletionBase:J

    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/dofamine/oxide/ScreenRecordService;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v0, "com.dofamine.oxide.RECORD_START"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    const-string v0, "resultCode"

    invoke-virtual {p1, v0, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object p1

    const-string p2, "consent"

    invoke-virtual {p1, p2, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/dofamine/oxide/MainActivity;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide p1

    const-wide/16 v0, 0x3a98

    add-long/2addr p1, v0

    iput-wide p1, p0, Lcom/dofamine/oxide/MainActivity;->recordWaitUntil:J

    iget-object p1, p0, Lcom/dofamine/oxide/MainActivity;->recordHandler:Landroid/os/Handler;

    iget-object p2, p0, Lcom/dofamine/oxide/MainActivity;->awaitRecording:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_71
    .catch Ljava/lang/RuntimeException; {:try_start_3d .. :try_end_71} :catch_72

    goto :goto_83

    :catch_72
    move-exception p1

    const-string p1, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0437\u0430\u043f\u0443\u0441\u0442\u0438\u0442\u044c \u0437\u0430\u043f\u0438\u0441\u044c"

    const-string p2, "Could not start recording"

    invoke-direct {p0, p1, p2}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x1

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :goto_83
    return-void

    :cond_84
    :goto_84
    const-string p1, "\u0417\u0430\u043f\u0438\u0441\u044c \u043e\u0442\u043c\u0435\u043d\u0435\u043d\u0430"

    const-string p2, "Recording canceled"

    invoke-direct {p0, p1, p2}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :cond_93
    :goto_93
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .registers 6

    .line 65
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    :try_start_3
    invoke-static {p0}, Lcom/dofamine/oxide/StableDeviceIdentity;->initialize(Landroid/content/Context;)V
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_6} :catch_7

    goto :goto_f

    :catch_7
    move-exception v0

    const-string v1, "DofamineLicense"

    const-string v2, "Stable device identity unavailable"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_f
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "/data/local/tmp/dofamine-"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/dofamine/oxide/MainActivity;->control:Ljava/lang/String;

    if-eqz p1, :cond_4d

    const-string v0, "seenSerial"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/dofamine/oxide/MainActivity;->seenSerial:I

    const-string v0, "capturePending"

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/dofamine/oxide/MainActivity;->capturePending:Z

    const-string v0, "captureDeadline"

    const-wide/16 v2, 0x0

    invoke-virtual {p1, v0, v2, v3}, Landroid/os/Bundle;->getLong(Ljava/lang/String;J)J

    move-result-wide v2

    iput-wide v2, p0, Lcom/dofamine/oxide/MainActivity;->captureDeadline:J

    const-string v0, "companionPending"

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/dofamine/oxide/MainActivity;->companionPending:Z

    :cond_4d
    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->initializeIdPrompt()V

    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->refreshPage()V

    invoke-virtual {p0}, Lcom/dofamine/oxide/MainActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lcom/dofamine/oxide/MainActivity;->handlePanelIntent(Landroid/content/Intent;Z)Z

    move-result v0

    if-eqz v0, :cond_5f

    goto :goto_77

    :cond_5f
    if-nez p1, :cond_77

    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->hasAccess()Z

    move-result p1

    if-eqz p1, :cond_77

    invoke-virtual {p0}, Lcom/dofamine/oxide/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda61;

    invoke-direct {v0, p0}, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda61;-><init>(Lcom/dofamine/oxide/MainActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    :cond_77
    :goto_77
    return-void
.end method

.method protected onDestroy()V
    .registers 3

    .line 69
    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity;->recordHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/dofamine/oxide/MainActivity;->recordUiHeartbeat:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    invoke-virtual {p0}, Lcom/dofamine/oxide/MainActivity;->isChangingConfigurations()Z

    move-result v0

    if-eqz v0, :cond_17

    iget-boolean v0, p0, Lcom/dofamine/oxide/MainActivity;->capturePending:Z

    if-nez v0, :cond_15

    iget-boolean v0, p0, Lcom/dofamine/oxide/MainActivity;->companionPending:Z

    if-eqz v0, :cond_17

    :cond_15
    const/4 v0, 0x1

    goto :goto_18

    :cond_17
    const/4 v0, 0x0

    :goto_18
    invoke-static {p0, v0}, Lcom/dofamine/oxide/ScreenRecordService;->writeUi(Landroid/content/Context;Z)V

    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity;->recordHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/dofamine/oxide/MainActivity;->awaitRecording:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity;->recordDialog:Landroid/app/Dialog;

    if-eqz v0, :cond_2b

    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity;->recordDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    :cond_2b
    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity;->settings:Landroid/app/Dialog;

    if-eqz v0, :cond_34

    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity;->settings:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    :cond_34
    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity;->gameBuildPicker:Landroid/app/Dialog;

    if-eqz v0, :cond_3d

    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity;->gameBuildPicker:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    :cond_3d
    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity;->companion:Lcom/dofamine/oxide/CompanionPanels;

    if-eqz v0, :cond_46

    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity;->companion:Lcom/dofamine/oxide/CompanionPanels;

    invoke-virtual {v0}, Lcom/dofamine/oxide/CompanionPanels;->close()V

    :cond_46
    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity;->idNotice:Landroid/app/Dialog;

    if-eqz v0, :cond_4f

    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity;->idNotice:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    :cond_4f
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    return-void
.end method

.method protected onNewIntent(Landroid/content/Intent;)V
    .registers 3

    .line 488
    invoke-super {p0, p1}, Landroid/app/Activity;->onNewIntent(Landroid/content/Intent;)V

    invoke-virtual {p0, p1}, Lcom/dofamine/oxide/MainActivity;->setIntent(Landroid/content/Intent;)V

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/dofamine/oxide/MainActivity;->handlePanelIntent(Landroid/content/Intent;Z)Z

    return-void
.end method

.method protected onPause()V
    .registers 3

    .line 401
    iget-boolean v0, p0, Lcom/dofamine/oxide/MainActivity;->systemUiTransition:Z

    const/4 v1, 0x0

    if-nez v0, :cond_8

    invoke-static {v1}, Lcom/dofamine/oxide/VirtualOverlay;->setLauncherVisible(Z)V

    :cond_8
    iput-boolean v1, p0, Lcom/dofamine/oxide/MainActivity;->panelResumed:Z

    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .registers 5

    .line 486
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    const/16 p2, 0x6c4

    if-ne p1, p2, :cond_f

    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->tools()Lcom/dofamine/oxide/CompanionPanels;

    move-result-object p1

    invoke-virtual {p1, p3}, Lcom/dofamine/oxide/CompanionPanels;->permissionResult([I)V

    return-void

    :cond_f
    const/16 p2, 0x5a1

    const/16 v0, 0x5a3

    if-eq p1, p2, :cond_1c

    const/16 p2, 0x5a2

    if-eq p1, p2, :cond_1c

    if-eq p1, v0, :cond_1c

    return-void

    :cond_1c
    iget-boolean p2, p0, Lcom/dofamine/oxide/MainActivity;->capturePending:Z

    if-nez p2, :cond_21

    return-void

    :cond_21
    if-eq p1, v0, :cond_42

    array-length p1, p3

    const/4 p2, 0x0

    if-lez p1, :cond_2c

    aget p1, p3, p2

    if-nez p1, :cond_2c

    goto :goto_42

    :cond_2c
    iput-boolean p2, p0, Lcom/dofamine/oxide/MainActivity;->capturePending:Z

    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->syncRecordUi()V

    const-string p1, "\u0420\u0430\u0437\u0440\u0435\u0448\u0435\u043d\u0438\u0435 \u043d\u0435 \u0432\u044b\u0434\u0430\u043d\u043e"

    const-string p2, "Permission denied"

    invoke-direct {p0, p1, p2}, Lcom/dofamine/oxide/MainActivity;->tx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x1

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_45

    :cond_42
    :goto_42
    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->continueRecordingRequest()V

    :goto_45
    return-void
.end method

.method protected onResume()V
    .registers 3

    .line 400
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/dofamine/oxide/MainActivity;->systemUiTransition:Z

    const/4 v0, 0x1

    invoke-static {v0}, Lcom/dofamine/oxide/VirtualOverlay;->setLauncherVisible(Z)V

    iput-boolean v0, p0, Lcom/dofamine/oxide/MainActivity;->panelResumed:Z

    invoke-virtual {p0}, Lcom/dofamine/oxide/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda90;

    invoke-direct {v1, p0}, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda90;-><init>(Lcom/dofamine/oxide/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    invoke-virtual {p0}, Lcom/dofamine/oxide/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda91;

    invoke-direct {v1, p0}, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda91;-><init>(Lcom/dofamine/oxide/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method protected onSaveInstanceState(Landroid/os/Bundle;)V
    .registers 5

    .line 68
    const-string v0, "seenSerial"

    iget v1, p0, Lcom/dofamine/oxide/MainActivity;->seenSerial:I

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string v0, "capturePending"

    iget-boolean v1, p0, Lcom/dofamine/oxide/MainActivity;->capturePending:Z

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    const-string v0, "captureDeadline"

    iget-wide v1, p0, Lcom/dofamine/oxide/MainActivity;->captureDeadline:J

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    const-string v0, "companionPending"

    iget-boolean v1, p0, Lcom/dofamine/oxide/MainActivity;->companionPending:Z

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    invoke-super {p0, p1}, Landroid/app/Activity;->onSaveInstanceState(Landroid/os/Bundle;)V

    return-void
.end method

.method protected onStart()V
    .registers 3

    .line 66
    invoke-super {p0}, Landroid/app/Activity;->onStart()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/dofamine/oxide/MainActivity;->recordUiActive:Z

    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity;->recordHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/dofamine/oxide/MainActivity;->recordUiHeartbeat:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity;->recordUiHeartbeat:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    sget-object v0, Lcom/dofamine/oxide/MainActivity;->SESSION:Lcom/dofamine/oxide/MainActivity$Session;

    invoke-virtual {v0, p0}, Lcom/dofamine/oxide/MainActivity$Session;->attach(Lcom/dofamine/oxide/MainActivity;)V

    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->renderSession()V

    return-void
.end method

.method protected onStop()V
    .registers 3

    .line 67
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/dofamine/oxide/MainActivity;->recordUiActive:Z

    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->syncRecordUi()V

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/dofamine/oxide/MainActivity;->recordWaitUntil:J

    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity;->recordHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/dofamine/oxide/MainActivity;->awaitRecording:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    sget-object v0, Lcom/dofamine/oxide/MainActivity;->SESSION:Lcom/dofamine/oxide/MainActivity$Session;

    invoke-virtual {v0, p0}, Lcom/dofamine/oxide/MainActivity$Session;->detach(Lcom/dofamine/oxide/MainActivity;)V

    invoke-super {p0}, Landroid/app/Activity;->onStop()V

    return-void
.end method

.method requestLocalStop(I)V
    .registers 5

    new-instance v0, Lcom/dofamine/oxide/LocalStopTask;

    invoke-direct {v0, p0, p1}, Lcom/dofamine/oxide/LocalStopTask;-><init>(Lcom/dofamine/oxide/MainActivity;I)V

    new-instance v1, Ljava/lang/Thread;

    const-string v2, "local-access-stop"

    invoke-direct {v1, v0, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method startCompanionIntent(Landroid/content/Intent;I)V
    .registers 4

    .line 445
    iget-boolean v0, p0, Lcom/dofamine/oxide/MainActivity;->companionPending:Z

    if-eqz v0, :cond_5

    return-void

    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/dofamine/oxide/MainActivity;->companionPending:Z

    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->syncRecordUi()V

    :try_start_b
    invoke-virtual {p0, p1, p2}, Lcom/dofamine/oxide/MainActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_e
    .catch Ljava/lang/RuntimeException; {:try_start_b .. :try_end_e} :catch_f

    return-void

    :catch_f
    move-exception p1

    const/4 p2, 0x0

    iput-boolean p2, p0, Lcom/dofamine/oxide/MainActivity;->companionPending:Z

    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->syncRecordUi()V

    throw p1
.end method

.method stopLocalForGeneration(I)V
    .registers 3

    invoke-static {p1}, Lcom/dofamine/oxide/KeyAccess;->isCurrentRevocation(I)Z

    move-result v0

    if-eqz v0, :cond_14

    :try_start_6
    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity;->stopOverlay()Ljava/lang/String;
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_9} :catch_a

    goto :goto_b

    :catch_a
    move-exception v0

    :goto_b
    invoke-static {p1}, Lcom/dofamine/oxide/KeyAccess;->isCurrentRevocation(I)Z

    move-result v0

    if-eqz v0, :cond_14

    :try_start_11
    invoke-static {}, Lcom/dofamine/oxide/UnifiedBridge;->stop()Ljava/lang/String;
    :try_end_14
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_14} :catch_15

    :cond_14
    return-void

    :catch_15
    move-exception v0

    return-void
.end method

###### Class com.dofamine.oxide.MainActivity.AnonymousClass1 (com.dofamine.oxide.MainActivity$1)
.class Lcom/dofamine/oxide/MainActivity$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/dofamine/oxide/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/dofamine/oxide/MainActivity;


# direct methods
.method constructor <init>(Lcom/dofamine/oxide/MainActivity;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 443
    iput-object p1, p0, Lcom/dofamine/oxide/MainActivity$1;->this$0:Lcom/dofamine/oxide/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 7

    .line 443
    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity$1;->this$0:Lcom/dofamine/oxide/MainActivity;

    invoke-virtual {v0}, Lcom/dofamine/oxide/MainActivity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_9

    return-void

    :cond_9
    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity$1;->this$0:Lcom/dofamine/oxide/MainActivity;

    invoke-static {v0}, Lcom/dofamine/oxide/MainActivity;->access$400(Lcom/dofamine/oxide/MainActivity;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_25

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity$1;->this$0:Lcom/dofamine/oxide/MainActivity;

    invoke-static {v0}, Lcom/dofamine/oxide/MainActivity;->access$500(Lcom/dofamine/oxide/MainActivity;)J

    move-result-wide v4

    cmp-long v0, v2, v4

    if-lez v0, :cond_25

    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity$1;->this$0:Lcom/dofamine/oxide/MainActivity;

    invoke-static {v0, v1}, Lcom/dofamine/oxide/MainActivity;->access$402(Lcom/dofamine/oxide/MainActivity;Z)Z

    :cond_25
    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity$1;->this$0:Lcom/dofamine/oxide/MainActivity;

    iget-object v2, p0, Lcom/dofamine/oxide/MainActivity$1;->this$0:Lcom/dofamine/oxide/MainActivity;

    invoke-static {v2}, Lcom/dofamine/oxide/MainActivity;->access$600(Lcom/dofamine/oxide/MainActivity;)Z

    move-result v2

    if-nez v2, :cond_3f

    iget-object v2, p0, Lcom/dofamine/oxide/MainActivity$1;->this$0:Lcom/dofamine/oxide/MainActivity;

    invoke-static {v2}, Lcom/dofamine/oxide/MainActivity;->access$400(Lcom/dofamine/oxide/MainActivity;)Z

    move-result v2

    if-nez v2, :cond_3f

    iget-object v2, p0, Lcom/dofamine/oxide/MainActivity$1;->this$0:Lcom/dofamine/oxide/MainActivity;

    invoke-static {v2}, Lcom/dofamine/oxide/MainActivity;->access$700(Lcom/dofamine/oxide/MainActivity;)Z

    move-result v2

    if-eqz v2, :cond_40

    :cond_3f
    const/4 v1, 0x1

    :cond_40
    invoke-static {v0, v1}, Lcom/dofamine/oxide/ScreenRecordService;->writeUi(Landroid/content/Context;Z)V

    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity$1;->this$0:Lcom/dofamine/oxide/MainActivity;

    invoke-static {v0}, Lcom/dofamine/oxide/MainActivity;->access$600(Lcom/dofamine/oxide/MainActivity;)Z

    move-result v0

    if-nez v0, :cond_5b

    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity$1;->this$0:Lcom/dofamine/oxide/MainActivity;

    invoke-static {v0}, Lcom/dofamine/oxide/MainActivity;->access$400(Lcom/dofamine/oxide/MainActivity;)Z

    move-result v0

    if-nez v0, :cond_5b

    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity$1;->this$0:Lcom/dofamine/oxide/MainActivity;

    invoke-static {v0}, Lcom/dofamine/oxide/MainActivity;->access$700(Lcom/dofamine/oxide/MainActivity;)Z

    move-result v0

    if-eqz v0, :cond_66

    :cond_5b
    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity$1;->this$0:Lcom/dofamine/oxide/MainActivity;

    invoke-static {v0}, Lcom/dofamine/oxide/MainActivity;->access$800(Lcom/dofamine/oxide/MainActivity;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x3e8

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_66
    return-void
.end method

###### Class com.dofamine.oxide.MainActivity.AnonymousClass2 (com.dofamine.oxide.MainActivity$2)
.class Lcom/dofamine/oxide/MainActivity$2;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/dofamine/oxide/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/dofamine/oxide/MainActivity;


# direct methods
.method constructor <init>(Lcom/dofamine/oxide/MainActivity;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 449
    iput-object p1, p0, Lcom/dofamine/oxide/MainActivity$2;->this$0:Lcom/dofamine/oxide/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 9

    .line 450
    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity$2;->this$0:Lcom/dofamine/oxide/MainActivity;

    invoke-virtual {v0}, Lcom/dofamine/oxide/MainActivity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_b5

    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity$2;->this$0:Lcom/dofamine/oxide/MainActivity;

    invoke-static {v0}, Lcom/dofamine/oxide/MainActivity;->access$900(Lcom/dofamine/oxide/MainActivity;)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_16

    goto/16 :goto_b5

    .line 451
    :cond_16
    sget-object v0, Lcom/dofamine/oxide/ScreenRecordService;->SESSION:Lcom/dofamine/oxide/RecordingSession;

    invoke-virtual {v0}, Lcom/dofamine/oxide/RecordingSession;->state()I

    move-result v0

    .line 452
    const/4 v1, 0x2

    if-ne v0, v1, :cond_2a

    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity$2;->this$0:Lcom/dofamine/oxide/MainActivity;

    invoke-static {v0, v2, v3}, Lcom/dofamine/oxide/MainActivity;->access$902(Lcom/dofamine/oxide/MainActivity;J)J

    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity$2;->this$0:Lcom/dofamine/oxide/MainActivity;

    invoke-static {v0}, Lcom/dofamine/oxide/MainActivity;->access$1000(Lcom/dofamine/oxide/MainActivity;)V

    return-void

    .line 453
    :cond_2a
    if-nez v0, :cond_47

    sget-object v1, Lcom/dofamine/oxide/ScreenRecordService;->SESSION:Lcom/dofamine/oxide/RecordingSession;

    invoke-virtual {v1}, Lcom/dofamine/oxide/RecordingSession;->completions()J

    move-result-wide v4

    iget-object v1, p0, Lcom/dofamine/oxide/MainActivity$2;->this$0:Lcom/dofamine/oxide/MainActivity;

    invoke-static {v1}, Lcom/dofamine/oxide/MainActivity;->access$1100(Lcom/dofamine/oxide/MainActivity;)J

    move-result-wide v6

    cmp-long v1, v4, v6

    if-eqz v1, :cond_47

    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity$2;->this$0:Lcom/dofamine/oxide/MainActivity;

    invoke-static {v0, v2, v3}, Lcom/dofamine/oxide/MainActivity;->access$902(Lcom/dofamine/oxide/MainActivity;J)J

    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity$2;->this$0:Lcom/dofamine/oxide/MainActivity;

    invoke-static {v0}, Lcom/dofamine/oxide/MainActivity;->access$1200(Lcom/dofamine/oxide/MainActivity;)V

    return-void

    .line 454
    :cond_47
    const/4 v1, 0x4

    const/4 v4, 0x1

    if-ne v0, v1, :cond_69

    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity$2;->this$0:Lcom/dofamine/oxide/MainActivity;

    invoke-static {v0, v2, v3}, Lcom/dofamine/oxide/MainActivity;->access$902(Lcom/dofamine/oxide/MainActivity;J)J

    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity$2;->this$0:Lcom/dofamine/oxide/MainActivity;

    iget-object v1, p0, Lcom/dofamine/oxide/MainActivity$2;->this$0:Lcom/dofamine/oxide/MainActivity;

    const-string v2, "\u0417\u0430\u043f\u0438\u0441\u044c \u043d\u0435 \u043d\u0430\u0447\u0430\u043b\u0430\u0441\u044c. \u041e\u0442\u043a\u0440\u043e\u0439 \u043f\u043e\u0434\u0440\u043e\u0431\u043d\u043e\u0441\u0442\u0438."

    const-string v3, "Recording failed. Open recording details."

    invoke-static {v1, v2, v3}, Lcom/dofamine/oxide/MainActivity;->access$1300(Lcom/dofamine/oxide/MainActivity;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity$2;->this$0:Lcom/dofamine/oxide/MainActivity;

    invoke-static {v0}, Lcom/dofamine/oxide/MainActivity;->access$1200(Lcom/dofamine/oxide/MainActivity;)V

    return-void

    .line 455
    :cond_69
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget-object v5, p0, Lcom/dofamine/oxide/MainActivity$2;->this$0:Lcom/dofamine/oxide/MainActivity;

    invoke-static {v5}, Lcom/dofamine/oxide/MainActivity;->access$900(Lcom/dofamine/oxide/MainActivity;)J

    move-result-wide v5

    cmp-long v0, v0, v5

    if-ltz v0, :cond_a9

    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity$2;->this$0:Lcom/dofamine/oxide/MainActivity;

    invoke-static {v0, v2, v3}, Lcom/dofamine/oxide/MainActivity;->access$902(Lcom/dofamine/oxide/MainActivity;J)J

    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity$2;->this$0:Lcom/dofamine/oxide/MainActivity;

    new-instance v1, Landroid/content/Intent;

    iget-object v2, p0, Lcom/dofamine/oxide/MainActivity$2;->this$0:Lcom/dofamine/oxide/MainActivity;

    const-class v3, Lcom/dofamine/oxide/ScreenRecordService;

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v2, "com.dofamine.oxide.RECORD_STOP"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/dofamine/oxide/MainActivity;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity$2;->this$0:Lcom/dofamine/oxide/MainActivity;

    iget-object v1, p0, Lcom/dofamine/oxide/MainActivity$2;->this$0:Lcom/dofamine/oxide/MainActivity;

    const-string v2, "\u041f\u043e\u0434\u0433\u043e\u0442\u043e\u0432\u043a\u0430 \u0437\u0430\u043f\u0438\u0441\u0438 \u0437\u0430\u043d\u044f\u043b\u0430 \u0441\u043b\u0438\u0448\u043a\u043e\u043c \u043c\u043d\u043e\u0433\u043e \u0432\u0440\u0435\u043c\u0435\u043d\u0438."

    const-string v3, "Recording setup timed out."

    invoke-static {v1, v2, v3}, Lcom/dofamine/oxide/MainActivity;->access$1300(Lcom/dofamine/oxide/MainActivity;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity$2;->this$0:Lcom/dofamine/oxide/MainActivity;

    invoke-static {v0}, Lcom/dofamine/oxide/MainActivity;->access$1200(Lcom/dofamine/oxide/MainActivity;)V

    return-void

    .line 456
    :cond_a9
    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity$2;->this$0:Lcom/dofamine/oxide/MainActivity;

    invoke-static {v0}, Lcom/dofamine/oxide/MainActivity;->access$800(Lcom/dofamine/oxide/MainActivity;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x64

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 457
    return-void

    .line 450
    :cond_b5
    :goto_b5
    return-void
.end method

###### Class com.dofamine.oxide.MainActivity.Glyph (com.dofamine.oxide.MainActivity$Glyph)
.class final Lcom/dofamine/oxide/MainActivity$Glyph;
.super Landroid/graphics/drawable/Drawable;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/dofamine/oxide/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Glyph"
.end annotation


# instance fields
.field private alpha:I

.field private final color:I

.field private final p:Landroid/graphics/Paint;

.field private final size:I

.field final synthetic this$0:Lcom/dofamine/oxide/MainActivity;

.field private final type:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/dofamine/oxide/MainActivity;Ljava/lang/String;II)V
    .registers 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0,
            0x0,
            0x0
        }
        names = {
            null,
            null,
            null,
            null
        }
    .end annotation

    .line 427
    iput-object p1, p0, Lcom/dofamine/oxide/MainActivity$Glyph;->this$0:Lcom/dofamine/oxide/MainActivity;

    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 426
    const/16 v0, 0xff

    iput v0, p0, Lcom/dofamine/oxide/MainActivity$Glyph;->alpha:I

    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/dofamine/oxide/MainActivity$Glyph;->p:Landroid/graphics/Paint;

    .line 427
    iput-object p2, p0, Lcom/dofamine/oxide/MainActivity$Glyph;->type:Ljava/lang/String;

    iput p3, p0, Lcom/dofamine/oxide/MainActivity$Glyph;->color:I

    invoke-static {p1, p4}, Lcom/dofamine/oxide/MainActivity;->access$200(Lcom/dofamine/oxide/MainActivity;I)I

    move-result p1

    iput p1, p0, Lcom/dofamine/oxide/MainActivity$Glyph;->size:I

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .registers 21

    .line 429
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual {v0}, Lcom/dofamine/oxide/MainActivity$Glyph;->getBounds()Landroid/graphics/Rect;

    move-result-object v2

    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    iget v3, v2, Landroid/graphics/Rect;->left:I

    int-to-float v3, v3

    iget v4, v2, Landroid/graphics/Rect;->top:I

    int-to-float v4, v4

    invoke-virtual {v1, v3, v4}, Landroid/graphics/Canvas;->translate(FF)V

    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result v3

    int-to-float v3, v3

    const/high16 v4, 0x41c00000    # 24.0f

    div-float/2addr v3, v4

    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v2, v4

    invoke-virtual {v1, v3, v2}, Landroid/graphics/Canvas;->scale(FF)V

    iget-object v2, v0, Lcom/dofamine/oxide/MainActivity$Glyph;->p:Landroid/graphics/Paint;

    iget v3, v0, Lcom/dofamine/oxide/MainActivity$Glyph;->color:I

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v2, v0, Lcom/dofamine/oxide/MainActivity$Glyph;->p:Landroid/graphics/Paint;

    iget v3, v0, Lcom/dofamine/oxide/MainActivity$Glyph;->alpha:I

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object v2, v0, Lcom/dofamine/oxide/MainActivity$Glyph;->p:Landroid/graphics/Paint;

    const v3, 0x3fd9999a    # 1.7f

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v2, v0, Lcom/dofamine/oxide/MainActivity$Glyph;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    iget-object v2, v0, Lcom/dofamine/oxide/MainActivity$Glyph;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    iget-object v2, v0, Lcom/dofamine/oxide/MainActivity$Glyph;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 430
    iget-object v2, v0, Lcom/dofamine/oxide/MainActivity$Glyph;->type:Ljava/lang/String;

    const-string v3, "play"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/high16 v3, 0x40800000    # 4.0f

    const/high16 v7, 0x41000000    # 8.0f

    const/high16 v8, 0x41400000    # 12.0f

    if-eqz v2, :cond_81

    iget-object v2, v0, Lcom/dofamine/oxide/MainActivity$Glyph;->p:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    new-instance v2, Landroid/graphics/Path;

    invoke-direct {v2}, Landroid/graphics/Path;-><init>()V

    invoke-virtual {v2, v7, v3}, Landroid/graphics/Path;->moveTo(FF)V

    const/high16 v3, 0x41a00000    # 20.0f

    invoke-virtual {v2, v3, v8}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-virtual {v2, v7, v3}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-virtual {v2}, Landroid/graphics/Path;->close()V

    iget-object v3, v0, Lcom/dofamine/oxide/MainActivity$Glyph;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    goto/16 :goto_1db

    .line 431
    :cond_81
    iget-object v2, v0, Lcom/dofamine/oxide/MainActivity$Glyph;->type:Ljava/lang/String;

    const-string v4, "telegram"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/high16 v9, 0x41200000    # 10.0f

    if-eqz v2, :cond_d8

    new-instance v2, Landroid/graphics/Path;

    invoke-direct {v2}, Landroid/graphics/Path;-><init>()V

    const/high16 v3, 0x40000000    # 2.0f

    invoke-virtual {v2, v3, v9}, Landroid/graphics/Path;->moveTo(FF)V

    const/high16 v3, 0x41b00000    # 22.0f

    const/high16 v4, 0x40400000    # 3.0f

    invoke-virtual {v2, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    const/high16 v3, 0x41900000    # 18.0f

    const/high16 v4, 0x41a80000    # 21.0f

    invoke-virtual {v2, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    const/high16 v3, 0x41800000    # 16.0f

    invoke-virtual {v2, v8, v3}, Landroid/graphics/Path;->lineTo(FF)V

    const/high16 v3, 0x41980000    # 19.0f

    invoke-virtual {v2, v7, v3}, Landroid/graphics/Path;->lineTo(FF)V

    const/high16 v3, 0x40e00000    # 7.0f

    const/high16 v4, 0x41500000    # 13.0f

    invoke-virtual {v2, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-virtual {v2}, Landroid/graphics/Path;->close()V

    iget-object v3, v0, Lcom/dofamine/oxide/MainActivity$Glyph;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    const/high16 v5, 0x40e00000    # 7.0f

    iget-object v6, v0, Lcom/dofamine/oxide/MainActivity$Glyph;->p:Landroid/graphics/Paint;

    const/high16 v2, 0x40e00000    # 7.0f

    const/high16 v3, 0x41500000    # 13.0f

    const/high16 v4, 0x41900000    # 18.0f

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    iget-object v6, v0, Lcom/dofamine/oxide/MainActivity$Glyph;->p:Landroid/graphics/Paint;

    const/high16 v2, 0x41400000    # 12.0f

    const/high16 v3, 0x41800000    # 16.0f

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    goto/16 :goto_1db

    .line 432
    :cond_d8
    iget-object v1, v0, Lcom/dofamine/oxide/MainActivity$Glyph;->type:Ljava/lang/String;

    const-string v2, "close"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_fc

    const/high16 v5, 0x41900000    # 18.0f

    iget-object v6, v0, Lcom/dofamine/oxide/MainActivity$Glyph;->p:Landroid/graphics/Paint;

    const/high16 v2, 0x40c00000    # 6.0f

    const/high16 v3, 0x40c00000    # 6.0f

    const/high16 v4, 0x41900000    # 18.0f

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    iget-object v6, v0, Lcom/dofamine/oxide/MainActivity$Glyph;->p:Landroid/graphics/Paint;

    const/high16 v2, 0x41900000    # 18.0f

    const/high16 v4, 0x40c00000    # 6.0f

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    goto/16 :goto_1db

    .line 433
    :cond_fc
    move-object/from16 v1, p1

    iget-object v2, v0, Lcom/dofamine/oxide/MainActivity$Glyph;->type:Ljava/lang/String;

    const-string v4, "sun"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const-wide v10, 0x400921fb54442d18L    # Math.PI

    const/4 v4, 0x0

    if-eqz v2, :cond_145

    iget-object v2, v0, Lcom/dofamine/oxide/MainActivity$Glyph;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v8, v8, v3, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    move v12, v4

    :goto_114
    const/16 v2, 0x8

    if-ge v12, v2, :cond_1db

    int-to-double v2, v12

    mul-double/2addr v2, v10

    const-wide/high16 v4, 0x4010000000000000L    # 4.0

    div-double/2addr v2, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->cos(D)D

    move-result-wide v4

    double-to-float v4, v4

    mul-float/2addr v4, v7

    add-float/2addr v4, v8

    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v5

    double-to-float v5, v5

    mul-float/2addr v5, v7

    add-float/2addr v5, v8

    invoke-static {v2, v3}, Ljava/lang/Math;->cos(D)D

    move-result-wide v13

    double-to-float v6, v13

    mul-float/2addr v6, v9

    add-float/2addr v6, v8

    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    double-to-float v2, v2

    mul-float/2addr v2, v9

    add-float/2addr v2, v8

    move v3, v5

    move v5, v2

    move v2, v4

    move v4, v6

    iget-object v6, v0, Lcom/dofamine/oxide/MainActivity$Glyph;->p:Landroid/graphics/Paint;

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-int/lit8 v12, v12, 0x1

    goto :goto_114

    .line 434
    :cond_145
    iget-object v2, v0, Lcom/dofamine/oxide/MainActivity$Glyph;->type:Ljava/lang/String;

    const-string v3, "moon"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_191

    new-instance v12, Landroid/graphics/Path;

    invoke-direct {v12}, Landroid/graphics/Path;-><init>()V

    const v2, 0x419ccccd    # 19.6f

    const v3, 0x4174cccd    # 15.3f

    invoke-virtual {v12, v2, v3}, Landroid/graphics/Path;->moveTo(FF)V

    const/high16 v17, 0x41300000    # 11.0f

    const/high16 v18, 0x40400000    # 3.0f

    const/high16 v13, 0x41000000    # 8.0f

    const/high16 v14, 0x41980000    # 19.0f

    const/high16 v15, 0x40800000    # 4.0f

    const/high16 v16, 0x41000000    # 8.0f

    invoke-virtual/range {v12 .. v18}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    const/high16 v17, 0x41100000    # 9.0f

    const/high16 v18, 0x41a80000    # 21.0f

    const/high16 v13, 0x3f800000    # 1.0f

    const/high16 v14, 0x40800000    # 4.0f

    const/4 v15, 0x0

    const/high16 v16, 0x41880000    # 17.0f

    invoke-virtual/range {v12 .. v18}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    const v17, 0x419ccccd    # 19.6f

    const v18, 0x4174cccd    # 15.3f

    const/high16 v13, 0x41600000    # 14.0f

    const/high16 v14, 0x41b80000    # 23.0f

    const/high16 v15, 0x41900000    # 18.0f

    const/high16 v16, 0x41a00000    # 20.0f

    invoke-virtual/range {v12 .. v18}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    iget-object v2, v0, Lcom/dofamine/oxide/MainActivity$Glyph;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v12, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    goto :goto_1db

    .line 435
    :cond_191
    new-instance v2, Landroid/graphics/Path;

    invoke-direct {v2}, Landroid/graphics/Path;-><init>()V

    :goto_196
    const/16 v3, 0x20

    if-ge v4, v3, :cond_1cb

    int-to-double v5, v4

    mul-double/2addr v5, v10

    const-wide/high16 v12, 0x4030000000000000L    # 16.0

    div-double/2addr v5, v12

    const-wide v12, 0x3ff921fb54442d18L    # 1.5707963267948966

    sub-double/2addr v5, v12

    rem-int/lit8 v3, v4, 0x4

    const/4 v12, 0x1

    if-eq v3, v12, :cond_1b0

    const/4 v12, 0x2

    if-ne v3, v12, :cond_1ae

    goto :goto_1b0

    :cond_1ae
    move v3, v7

    goto :goto_1b1

    :cond_1b0
    :goto_1b0
    move v3, v9

    :goto_1b1
    invoke-static {v5, v6}, Ljava/lang/Math;->cos(D)D

    move-result-wide v12

    double-to-float v12, v12

    mul-float/2addr v12, v3

    add-float/2addr v12, v8

    invoke-static {v5, v6}, Ljava/lang/Math;->sin(D)D

    move-result-wide v5

    double-to-float v5, v5

    mul-float/2addr v5, v3

    add-float/2addr v5, v8

    if-nez v4, :cond_1c5

    invoke-virtual {v2, v12, v5}, Landroid/graphics/Path;->moveTo(FF)V

    goto :goto_1c8

    :cond_1c5
    invoke-virtual {v2, v12, v5}, Landroid/graphics/Path;->lineTo(FF)V

    :goto_1c8
    add-int/lit8 v4, v4, 0x1

    goto :goto_196

    :cond_1cb
    invoke-virtual {v2}, Landroid/graphics/Path;->close()V

    iget-object v3, v0, Lcom/dofamine/oxide/MainActivity$Glyph;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    const v2, 0x404ccccd    # 3.2f

    iget-object v3, v0, Lcom/dofamine/oxide/MainActivity$Glyph;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v8, v8, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 436
    :cond_1db
    :goto_1db
    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    .line 437
    return-void
.end method

.method public getIntrinsicHeight()I
    .registers 2

    .line 428
    iget v0, p0, Lcom/dofamine/oxide/MainActivity$Glyph;->size:I

    return v0
.end method

.method public getIntrinsicWidth()I
    .registers 2

    .line 428
    iget v0, p0, Lcom/dofamine/oxide/MainActivity$Glyph;->size:I

    return v0
.end method

.method public getOpacity()I
    .registers 2

    .line 438
    const/4 v0, -0x3

    return v0
.end method

.method public setAlpha(I)V
    .registers 2

    .line 438
    iput p1, p0, Lcom/dofamine/oxide/MainActivity$Glyph;->alpha:I

    invoke-virtual {p0}, Lcom/dofamine/oxide/MainActivity$Glyph;->invalidateSelf()V

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .registers 3

    .line 438
    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity$Glyph;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    return-void
.end method

###### Class com.dofamine.oxide.MainActivity.Job (com.dofamine.oxide.MainActivity$Job)
.class interface abstract Lcom/dofamine/oxide/MainActivity$Job;
.super Ljava/lang/Object;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/dofamine/oxide/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x60a
    name = "Job"
.end annotation


# virtual methods
.method public abstract execute()Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation
.end method

###### Class com.dofamine.oxide.MainActivity.OrbitHeader (com.dofamine.oxide.MainActivity$OrbitHeader)
.class final Lcom/dofamine/oxide/MainActivity$OrbitHeader;
.super Landroid/view/View;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/dofamine/oxide/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "OrbitHeader"
.end annotation


# instance fields
.field private final imagePaint:Landroid/graphics/Paint;

.field private final logo:Landroid/graphics/Bitmap;

.field final synthetic this$0:Lcom/dofamine/oxide/MainActivity;


# direct methods
.method constructor <init>(Lcom/dofamine/oxide/MainActivity;)V
    .registers 12
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 116
    iput-object p1, p0, Lcom/dofamine/oxide/MainActivity$OrbitHeader;->this$0:Lcom/dofamine/oxide/MainActivity;

    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 115
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/dofamine/oxide/MainActivity$OrbitHeader;->imagePaint:Landroid/graphics/Paint;

    .line 116
    const/4 v1, 0x0

    :try_start_e
    invoke-virtual {p1}, Lcom/dofamine/oxide/MainActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p1

    const-string v0, "dofamine_logo.png"

    invoke-virtual {p1, v0}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1
    :try_end_18
    .catch Ljava/io/IOException; {:try_start_e .. :try_end_18} :catch_30

    :try_start_18
    invoke-static {p1}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v1
    :try_end_1c
    .catchall {:try_start_18 .. :try_end_1c} :catchall_22

    if-eqz p1, :cond_31

    :try_start_1e
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_21
    .catch Ljava/io/IOException; {:try_start_1e .. :try_end_21} :catch_30

    goto :goto_31

    :catchall_22
    move-exception v0

    move-object v2, v0

    if-eqz p1, :cond_2f

    :try_start_26
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_29
    .catchall {:try_start_26 .. :try_end_29} :catchall_2a

    goto :goto_2f

    :catchall_2a
    move-exception v0

    move-object p1, v0

    :try_start_2c
    invoke-virtual {v2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2f
    :goto_2f
    throw v2
    :try_end_30
    .catch Ljava/io/IOException; {:try_start_2c .. :try_end_30} :catch_30

    :catch_30
    move-exception v0

    :cond_31
    :goto_31
    move-object v2, v1

    if-eqz v2, :cond_7b

    .line 119
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v9

    mul-int p1, v5, v9

    new-array v3, p1, [I

    .line 120
    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v4, 0x0

    move v8, v5

    invoke-virtual/range {v2 .. v9}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 121
    const/4 v0, 0x0

    :goto_48
    if-ge v0, p1, :cond_71

    aget v1, v3, v0

    invoke-static {v1}, Landroid/graphics/Color;->red(I)I

    move-result v4

    invoke-static {v1}, Landroid/graphics/Color;->green(I)I

    move-result v6

    invoke-static {v1}, Landroid/graphics/Color;->blue(I)I

    move-result v7

    invoke-static {v6, v7}, Ljava/lang/Math;->max(II)I

    move-result v6

    invoke-static {v4, v6}, Ljava/lang/Math;->max(II)I

    move-result v4

    invoke-static {v1}, Landroid/graphics/Color;->alpha(I)I

    move-result v1

    mul-int/2addr v1, v4

    const/16 v4, 0xff

    div-int/2addr v1, v4

    invoke-static {v1, v4, v4, v4}, Landroid/graphics/Color;->argb(IIII)I

    move-result v1

    aput v1, v3, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_48

    .line 122
    :cond_71
    sget-object p1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v3, v5, v9, p1}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p1

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->recycle()V

    move-object v2, p1

    .line 123
    :cond_7b
    iput-object v2, p0, Lcom/dofamine/oxide/MainActivity$OrbitHeader;->logo:Landroid/graphics/Bitmap;

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 10

    .line 125
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity$OrbitHeader;->logo:Landroid/graphics/Bitmap;

    if-nez v0, :cond_8

    return-void

    .line 127
    :cond_8
    new-instance v0, Landroid/graphics/Rect;

    iget-object v1, p0, Lcom/dofamine/oxide/MainActivity$OrbitHeader;->logo:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    int-to-float v1, v1

    const v2, 0x3ce56042    # 0.028f

    mul-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    iget-object v2, p0, Lcom/dofamine/oxide/MainActivity$OrbitHeader;->logo:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x3e800000    # 0.25f

    mul-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    iget-object v3, p0, Lcom/dofamine/oxide/MainActivity$OrbitHeader;->logo:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    int-to-float v3, v3

    const v4, 0x3f78d4fe    # 0.972f

    mul-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    iget-object v4, p0, Lcom/dofamine/oxide/MainActivity$OrbitHeader;->logo:Landroid/graphics/Bitmap;

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    int-to-float v4, v4

    const v5, 0x3f3c28f6    # 0.735f

    mul-float/2addr v4, v5

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-direct {v0, v1, v2, v3, v4}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 128
    invoke-virtual {p0}, Lcom/dofamine/oxide/MainActivity$OrbitHeader;->getWidth()I

    move-result v1

    iget-object v2, p0, Lcom/dofamine/oxide/MainActivity$OrbitHeader;->this$0:Lcom/dofamine/oxide/MainActivity;

    const/16 v3, 0x18

    invoke-static {v2, v3}, Lcom/dofamine/oxide/MainActivity;->access$200(Lcom/dofamine/oxide/MainActivity;I)I

    move-result v2

    sub-int/2addr v1, v2

    iget-object v2, p0, Lcom/dofamine/oxide/MainActivity$OrbitHeader;->this$0:Lcom/dofamine/oxide/MainActivity;

    const/16 v3, 0x12c

    invoke-static {v2, v3}, Lcom/dofamine/oxide/MainActivity;->access$200(Lcom/dofamine/oxide/MainActivity;I)I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v1, v2

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v1, v2

    invoke-virtual {p0}, Lcom/dofamine/oxide/MainActivity$OrbitHeader;->getHeight()I

    move-result v2

    iget-object v3, p0, Lcom/dofamine/oxide/MainActivity$OrbitHeader;->this$0:Lcom/dofamine/oxide/MainActivity;

    const/16 v4, 0x8

    invoke-static {v3, v4}, Lcom/dofamine/oxide/MainActivity;->access$200(Lcom/dofamine/oxide/MainActivity;I)I

    move-result v3

    sub-int/2addr v2, v3

    int-to-float v2, v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, v1

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v2, v3

    .line 129
    new-instance v3, Landroid/graphics/RectF;

    invoke-virtual {p0}, Lcom/dofamine/oxide/MainActivity$OrbitHeader;->getWidth()I

    move-result v4

    int-to-float v4, v4

    sub-float/2addr v4, v2

    const/high16 v5, 0x3f000000    # 0.5f

    mul-float/2addr v4, v5

    invoke-virtual {p0}, Lcom/dofamine/oxide/MainActivity$OrbitHeader;->getHeight()I

    move-result v6

    int-to-float v6, v6

    sub-float/2addr v6, v1

    mul-float/2addr v6, v5

    invoke-virtual {p0}, Lcom/dofamine/oxide/MainActivity$OrbitHeader;->getWidth()I

    move-result v7

    int-to-float v7, v7

    add-float/2addr v7, v2

    mul-float/2addr v7, v5

    invoke-virtual {p0}, Lcom/dofamine/oxide/MainActivity$OrbitHeader;->getHeight()I

    move-result v2

    int-to-float v2, v2

    add-float/2addr v2, v1

    mul-float/2addr v2, v5

    invoke-direct {v3, v4, v6, v7, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 130
    iget-object v1, p0, Lcom/dofamine/oxide/MainActivity$OrbitHeader;->logo:Landroid/graphics/Bitmap;

    iget-object v2, p0, Lcom/dofamine/oxide/MainActivity$OrbitHeader;->imagePaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v0, v3, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 131
    return-void
.end method

###### Class com.dofamine.oxide.MainActivity.Session (com.dofamine.oxide.MainActivity$Session)
.class final Lcom/dofamine/oxide/MainActivity$Session;
.super Ljava/lang/Object;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/dofamine/oxide/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Session"
.end annotation


# instance fields
.field busy:Z

.field completed:I

.field detail:Ljava/lang/String;

.field failed:Z

.field observer:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/dofamine/oxide/MainActivity;",
            ">;"
        }
    .end annotation
.end field

.field operation:I

.field serial:I


# direct methods
.method private constructor <init>()V
    .registers 3

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    const-string v0, ""

    iput-object v0, p0, Lcom/dofamine/oxide/MainActivity$Session;->detail:Ljava/lang/String;

    .line 33
    new-instance v0, Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/dofamine/oxide/MainActivity$Session;->observer:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method synthetic constructor <init>(Lcom/dofamine/oxide/MainActivity$1;)V
    .registers 2

    .line 31
    invoke-direct {p0}, Lcom/dofamine/oxide/MainActivity$Session;-><init>()V

    return-void
.end method

.method static synthetic lambda$finish$0(Lcom/dofamine/oxide/MainActivity;)V
    .registers 1

    .line 35
    invoke-static {p0}, Lcom/dofamine/oxide/MainActivity;->access$100(Lcom/dofamine/oxide/MainActivity;)V

    return-void
.end method


# virtual methods
.method declared-synchronized attach(Lcom/dofamine/oxide/MainActivity;)V
    .registers 3

    monitor-enter p0

    .line 36
    :try_start_1
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/dofamine/oxide/MainActivity$Session;->observer:Ljava/lang/ref/WeakReference;
    :try_end_8
    .catchall {:try_start_1 .. :try_end_8} :catchall_a

    monitor-exit p0

    return-void

    .line 36
    :catchall_a
    move-exception p1

    :try_start_b
    monitor-exit p0
    :try_end_c
    .catchall {:try_start_b .. :try_end_c} :catchall_a

    throw p1
.end method

.method declared-synchronized begin(I)Z
    .registers 4

    monitor-enter p0

    .line 34
    :try_start_1
    iget-boolean v0, p0, Lcom/dofamine/oxide/MainActivity$Session;->busy:Z
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_11

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    monitor-exit p0

    return v1

    :cond_8
    const/4 v0, 0x1

    :try_start_9
    iput-boolean v0, p0, Lcom/dofamine/oxide/MainActivity$Session;->busy:Z

    iput-boolean v1, p0, Lcom/dofamine/oxide/MainActivity$Session;->failed:Z

    iput p1, p0, Lcom/dofamine/oxide/MainActivity$Session;->operation:I
    :try_end_f
    .catchall {:try_start_9 .. :try_end_f} :catchall_11

    monitor-exit p0

    return v0

    .line 34
    :catchall_11
    move-exception p1

    :try_start_12
    monitor-exit p0
    :try_end_13
    .catchall {:try_start_12 .. :try_end_13} :catchall_11

    throw p1
.end method

.method declared-synchronized detach(Lcom/dofamine/oxide/MainActivity;)V
    .registers 3

    monitor-enter p0

    .line 37
    :try_start_1
    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity$Session;->observer:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, p1, :cond_e

    iget-object p1, p0, Lcom/dofamine/oxide/MainActivity$Session;->observer:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->clear()V
    :try_end_e
    .catchall {:try_start_1 .. :try_end_e} :catchall_10

    :cond_e
    monitor-exit p0

    return-void

    .line 37
    :catchall_10
    move-exception p1

    :try_start_11
    monitor-exit p0
    :try_end_12
    .catchall {:try_start_11 .. :try_end_12} :catchall_10

    throw p1
.end method

.method declared-synchronized finish(Ljava/lang/String;Z)V
    .registers 3

    monitor-enter p0

    .line 35
    :try_start_1
    iput-object p1, p0, Lcom/dofamine/oxide/MainActivity$Session;->detail:Ljava/lang/String;

    iput-boolean p2, p0, Lcom/dofamine/oxide/MainActivity$Session;->failed:Z

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/dofamine/oxide/MainActivity$Session;->busy:Z

    iget p1, p0, Lcom/dofamine/oxide/MainActivity$Session;->operation:I

    iput p1, p0, Lcom/dofamine/oxide/MainActivity$Session;->completed:I

    iget p1, p0, Lcom/dofamine/oxide/MainActivity$Session;->serial:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/dofamine/oxide/MainActivity$Session;->serial:I

    iget-object p1, p0, Lcom/dofamine/oxide/MainActivity$Session;->observer:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/dofamine/oxide/MainActivity;

    if-eqz p1, :cond_27

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance p2, Lcom/dofamine/oxide/MainActivity$Session$$ExternalSyntheticLambda0;

    invoke-direct {p2, p1}, Lcom/dofamine/oxide/MainActivity$Session$$ExternalSyntheticLambda0;-><init>(Lcom/dofamine/oxide/MainActivity;)V

    invoke-virtual {p1, p2}, Lcom/dofamine/oxide/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_27
    .catchall {:try_start_1 .. :try_end_27} :catchall_29

    :cond_27
    monitor-exit p0

    return-void

    .line 35
    :catchall_29
    move-exception p1

    :try_start_2a
    monitor-exit p0
    :try_end_2b
    .catchall {:try_start_2a .. :try_end_2b} :catchall_29

    throw p1
.end method

###### Class com.dofamine.oxide.MainActivity$Session$$ExternalSyntheticLambda0 (com.dofamine.oxide.MainActivity$Session$$ExternalSyntheticLambda0)
.class public final synthetic Lcom/dofamine/oxide/MainActivity$Session$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/MainActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/MainActivity;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/MainActivity$Session$$ExternalSyntheticLambda0;->f$0:Lcom/dofamine/oxide/MainActivity;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity$Session$$ExternalSyntheticLambda0;->f$0:Lcom/dofamine/oxide/MainActivity;

    invoke-static {v0}, Lcom/dofamine/oxide/MainActivity$Session;->lambda$finish$0(Lcom/dofamine/oxide/MainActivity;)V

    return-void
.end method

###### Class com.dofamine.oxide.MainActivity.SnowView (com.dofamine.oxide.MainActivity$SnowView)
.class final Lcom/dofamine/oxide/MainActivity$SnowView;
.super Landroid/view/View;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/dofamine/oxide/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "SnowView"
.end annotation


# instance fields
.field private final snowPaint:Landroid/graphics/Paint;

.field final synthetic this$0:Lcom/dofamine/oxide/MainActivity;


# direct methods
.method constructor <init>(Lcom/dofamine/oxide/MainActivity;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 135
    iput-object p1, p0, Lcom/dofamine/oxide/MainActivity$SnowView;->this$0:Lcom/dofamine/oxide/MainActivity;

    .line 136
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 134
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/dofamine/oxide/MainActivity$SnowView;->snowPaint:Landroid/graphics/Paint;

    .line 137
    const/4 p1, 0x2

    invoke-virtual {p0, p1}, Lcom/dofamine/oxide/MainActivity$SnowView;->setImportantForAccessibility(I)V

    .line 138
    iget-object p1, p0, Lcom/dofamine/oxide/MainActivity$SnowView;->snowPaint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 139
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 24

    .line 141
    move-object/from16 v0, p0

    invoke-super/range {p0 .. p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 142
    invoke-virtual {v0}, Lcom/dofamine/oxide/MainActivity$SnowView;->getWidth()I

    move-result v1

    invoke-virtual {v0}, Lcom/dofamine/oxide/MainActivity$SnowView;->getHeight()I

    move-result v2

    .line 143
    if-lez v1, :cond_f5

    if-gtz v2, :cond_13

    goto/16 :goto_f5

    .line 144
    :cond_13
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    const-wide/32 v5, 0x1d4c0

    rem-long/2addr v3, v5

    long-to-float v3, v3

    const/high16 v4, 0x447a0000    # 1000.0f

    div-float/2addr v3, v4

    .line 145
    const/4 v4, 0x0

    :goto_20
    const/16 v5, 0x20

    if-ge v4, v5, :cond_e3

    .line 146
    int-to-float v6, v1

    mul-int/lit8 v7, v4, 0x49

    rem-int/lit8 v7, v7, 0x65

    int-to-float v7, v7

    const v8, 0x3c23d70a    # 0.01f

    mul-float/2addr v7, v8

    mul-float/2addr v6, v7

    const v7, 0x3f333333    # 0.7f

    mul-float/2addr v7, v3

    int-to-float v8, v4

    add-float/2addr v7, v8

    float-to-double v7, v7

    invoke-static {v7, v8}, Ljava/lang/Math;->sin(D)D

    move-result-wide v7

    double-to-float v7, v7

    iget-object v8, v0, Lcom/dofamine/oxide/MainActivity$SnowView;->this$0:Lcom/dofamine/oxide/MainActivity;

    const/16 v9, 0x9

    invoke-static {v8, v9}, Lcom/dofamine/oxide/MainActivity;->access$200(Lcom/dofamine/oxide/MainActivity;I)I

    move-result v8

    int-to-float v8, v8

    mul-float/2addr v7, v8

    add-float v9, v6, v7

    .line 147
    iget-object v6, v0, Lcom/dofamine/oxide/MainActivity$SnowView;->this$0:Lcom/dofamine/oxide/MainActivity;

    rem-int/lit8 v7, v4, 0x7

    mul-int/lit8 v7, v7, 0x3

    add-int/lit8 v7, v7, 0xc

    invoke-static {v6, v7}, Lcom/dofamine/oxide/MainActivity;->access$200(Lcom/dofamine/oxide/MainActivity;I)I

    move-result v6

    int-to-float v6, v6

    mul-float/2addr v6, v3

    mul-int v7, v4, v2

    int-to-float v7, v7

    const v8, 0x3ebd70a4    # 0.37f

    mul-float/2addr v7, v8

    add-float/2addr v6, v7

    int-to-float v7, v2

    rem-float v12, v6, v7

    .line 148
    iget-object v6, v0, Lcom/dofamine/oxide/MainActivity$SnowView;->this$0:Lcom/dofamine/oxide/MainActivity;

    const/4 v7, 0x2

    invoke-static {v6, v7}, Lcom/dofamine/oxide/MainActivity;->access$200(Lcom/dofamine/oxide/MainActivity;I)I

    move-result v6

    rem-int/lit8 v7, v4, 0x3

    add-int/2addr v6, v7

    int-to-float v6, v6

    .line 149
    iget-object v7, v0, Lcom/dofamine/oxide/MainActivity$SnowView;->snowPaint:Landroid/graphics/Paint;

    iget-object v8, v0, Lcom/dofamine/oxide/MainActivity$SnowView;->this$0:Lcom/dofamine/oxide/MainActivity;

    invoke-static {v8}, Lcom/dofamine/oxide/MainActivity;->access$300(Lcom/dofamine/oxide/MainActivity;)Z

    move-result v8

    if-eqz v8, :cond_77

    const/4 v8, -0x1

    goto :goto_7a

    :cond_77
    const v8, -0xb89d71

    :goto_7a
    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setColor(I)V

    .line 150
    iget-object v7, v0, Lcom/dofamine/oxide/MainActivity$SnowView;->snowPaint:Landroid/graphics/Paint;

    iget-object v8, v0, Lcom/dofamine/oxide/MainActivity$SnowView;->this$0:Lcom/dofamine/oxide/MainActivity;

    invoke-static {v8}, Lcom/dofamine/oxide/MainActivity;->access$300(Lcom/dofamine/oxide/MainActivity;)Z

    move-result v8

    if-eqz v8, :cond_89

    const/16 v5, 0x41

    :cond_89
    rem-int/lit8 v8, v4, 0x4

    mul-int/lit8 v8, v8, 0x8

    add-int/2addr v5, v8

    invoke-virtual {v7, v5}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 151
    iget-object v5, v0, Lcom/dofamine/oxide/MainActivity$SnowView;->snowPaint:Landroid/graphics/Paint;

    iget-object v7, v0, Lcom/dofamine/oxide/MainActivity$SnowView;->this$0:Lcom/dofamine/oxide/MainActivity;

    const/4 v8, 0x1

    invoke-static {v7, v8}, Lcom/dofamine/oxide/MainActivity;->access$200(Lcom/dofamine/oxide/MainActivity;I)I

    move-result v7

    invoke-static {v8, v7}, Ljava/lang/Math;->max(II)I

    move-result v7

    int-to-float v7, v7

    invoke-virtual {v5, v7}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 152
    sub-float v11, v9, v6

    add-float v13, v9, v6

    iget-object v15, v0, Lcom/dofamine/oxide/MainActivity$SnowView;->snowPaint:Landroid/graphics/Paint;

    move v14, v12

    move-object/from16 v10, p1

    invoke-virtual/range {v10 .. v15}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 153
    move v5, v12

    sub-float v10, v5, v6

    add-float v12, v5, v6

    iget-object v13, v0, Lcom/dofamine/oxide/MainActivity$SnowView;->snowPaint:Landroid/graphics/Paint;

    move v11, v9

    move-object/from16 v8, p1

    invoke-virtual/range {v8 .. v13}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 154
    const v7, 0x3f266666    # 0.65f

    mul-float/2addr v6, v7

    sub-float v17, v9, v6

    sub-float v18, v5, v6

    add-float v19, v9, v6

    add-float v20, v5, v6

    iget-object v5, v0, Lcom/dofamine/oxide/MainActivity$SnowView;->snowPaint:Landroid/graphics/Paint;

    move-object/from16 v16, p1

    move-object/from16 v21, v5

    invoke-virtual/range {v16 .. v21}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 155
    iget-object v5, v0, Lcom/dofamine/oxide/MainActivity$SnowView;->snowPaint:Landroid/graphics/Paint;

    move/from16 v16, v20

    move/from16 v20, v18

    move/from16 v18, v16

    move-object/from16 v16, p1

    move-object/from16 v21, v5

    invoke-virtual/range {v16 .. v21}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 145
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_20

    .line 157
    :cond_e3
    invoke-virtual {v0}, Lcom/dofamine/oxide/MainActivity$SnowView;->isShown()Z

    move-result v1

    if-eqz v1, :cond_f4

    invoke-virtual {v0}, Lcom/dofamine/oxide/MainActivity$SnowView;->getWindowVisibility()I

    move-result v1

    if-nez v1, :cond_f4

    const-wide/16 v1, 0x21

    invoke-virtual {v0, v1, v2}, Lcom/dofamine/oxide/MainActivity$SnowView;->postInvalidateDelayed(J)V

    .line 158
    :cond_f4
    return-void

    .line 143
    :cond_f5
    :goto_f5
    return-void
.end method

###### Class com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda0 (com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda0)
.class public final synthetic Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/dofamine/oxide/MainActivity$Job;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final execute()Ljava/lang/String;
    .registers 2

    .line 0
    invoke-static {}, Lcom/dofamine/oxide/UnifiedBridge;->line()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda1 (com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda1)
.class public final synthetic Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/MainActivity;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Landroid/app/AlertDialog;

.field public final synthetic f$3:Landroid/widget/TextView;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/MainActivity;Ljava/lang/String;Landroid/app/AlertDialog;Landroid/widget/TextView;)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda1;->f$0:Lcom/dofamine/oxide/MainActivity;

    iput-object p2, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda1;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda1;->f$2:Landroid/app/AlertDialog;

    iput-object p4, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda1;->f$3:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda1;->f$0:Lcom/dofamine/oxide/MainActivity;

    iget-object v1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda1;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda1;->f$2:Landroid/app/AlertDialog;

    iget-object v3, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda1;->f$3:Landroid/widget/TextView;

    invoke-virtual {v0, v1, v2, v3}, Lcom/dofamine/oxide/MainActivity;->lambda$showVipActivation$2$com-dofamine-oxide-MainActivity(Ljava/lang/String;Landroid/app/AlertDialog;Landroid/widget/TextView;)V

    return-void
.end method

###### Class com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda10 (com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda10)
.class public final synthetic Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda10;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/MainActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/MainActivity;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda10;->f$0:Lcom/dofamine/oxide/MainActivity;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda10;->f$0:Lcom/dofamine/oxide/MainActivity;

    invoke-virtual {v0, p1}, Lcom/dofamine/oxide/MainActivity;->lambda$showSettings$7$com-dofamine-oxide-MainActivity(Landroid/view/View;)V

    return-void
.end method

###### Class com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda11 (com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda11)
.class public final synthetic Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda11;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/MainActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/MainActivity;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda11;->f$0:Lcom/dofamine/oxide/MainActivity;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda11;->f$0:Lcom/dofamine/oxide/MainActivity;

    invoke-virtual {v0, p1}, Lcom/dofamine/oxide/MainActivity;->lambda$showSettings$8$com-dofamine-oxide-MainActivity(Landroid/view/View;)V

    return-void
.end method

###### Class com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda12 (com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda12)
.class public final synthetic Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda12;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/MainActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/MainActivity;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda12;->f$0:Lcom/dofamine/oxide/MainActivity;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda12;->f$0:Lcom/dofamine/oxide/MainActivity;

    invoke-virtual {v0, p1}, Lcom/dofamine/oxide/MainActivity;->lambda$showSettings$9$com-dofamine-oxide-MainActivity(Landroid/view/View;)V

    return-void
.end method

###### Class com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda13 (com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda13)
.class public final synthetic Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda13;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/MainActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/MainActivity;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda13;->f$0:Lcom/dofamine/oxide/MainActivity;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda13;->f$0:Lcom/dofamine/oxide/MainActivity;

    invoke-virtual {v0, p1}, Lcom/dofamine/oxide/MainActivity;->lambda$showSettings$10$com-dofamine-oxide-MainActivity(Landroid/view/View;)V

    return-void
.end method

###### Class com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda14 (com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda14)
.class public final synthetic Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda14;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/MainActivity;

.field public final synthetic f$1:Landroid/view/View$OnClickListener;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/MainActivity;Landroid/view/View$OnClickListener;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda14;->f$0:Lcom/dofamine/oxide/MainActivity;

    iput-object p2, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda14;->f$1:Landroid/view/View$OnClickListener;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda14;->f$0:Lcom/dofamine/oxide/MainActivity;

    iget-object v1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda14;->f$1:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1, p1}, Lcom/dofamine/oxide/MainActivity;->lambda$button$0$com-dofamine-oxide-MainActivity(Landroid/view/View$OnClickListener;Landroid/view/View;)V

    return-void
.end method

###### Class com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda15 (com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda15)
.class public final synthetic Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda15;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/IntConsumer;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/MainActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/MainActivity;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda15;->f$0:Lcom/dofamine/oxide/MainActivity;

    return-void
.end method


# virtual methods
.method public final accept(I)V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda15;->f$0:Lcom/dofamine/oxide/MainActivity;

    invoke-virtual {v0, p1}, Lcom/dofamine/oxide/MainActivity;->lambda$showSettings$6$com-dofamine-oxide-MainActivity(I)V

    return-void
.end method

###### Class com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda16 (com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda16)
.class public final synthetic Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda16;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/MainActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/MainActivity;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda16;->f$0:Lcom/dofamine/oxide/MainActivity;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda16;->f$0:Lcom/dofamine/oxide/MainActivity;

    invoke-virtual {v0, p1, p2}, Lcom/dofamine/oxide/MainActivity;->lambda$maybeOfferInitialIdReset$0$com-dofamine-oxide-MainActivity(Landroid/content/DialogInterface;I)V

    return-void
.end method

###### Class com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda17 (com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda17)
.class public final synthetic Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda17;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/MainActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/MainActivity;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda17;->f$0:Lcom/dofamine/oxide/MainActivity;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda17;->f$0:Lcom/dofamine/oxide/MainActivity;

    invoke-virtual {v0, p1, p2}, Lcom/dofamine/oxide/MainActivity;->lambda$maybeOfferInitialIdReset$1$com-dofamine-oxide-MainActivity(Landroid/content/DialogInterface;I)V

    return-void
.end method

###### Class com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda18 (com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda18)
.class public final synthetic Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda18;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/MainActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/MainActivity;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda18;->f$0:Lcom/dofamine/oxide/MainActivity;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda18;->f$0:Lcom/dofamine/oxide/MainActivity;

    invoke-virtual {v0, p1, p2}, Lcom/dofamine/oxide/MainActivity;->lambda$maybeOfferInitialIdReset$2$com-dofamine-oxide-MainActivity(Landroid/content/DialogInterface;I)V

    return-void
.end method

###### Class com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda19 (com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda19)
.class public final synthetic Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda19;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnCancelListener;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/MainActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/MainActivity;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda19;->f$0:Lcom/dofamine/oxide/MainActivity;

    return-void
.end method


# virtual methods
.method public final onCancel(Landroid/content/DialogInterface;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda19;->f$0:Lcom/dofamine/oxide/MainActivity;

    invoke-virtual {v0, p1}, Lcom/dofamine/oxide/MainActivity;->lambda$maybeOfferInitialIdReset$3$com-dofamine-oxide-MainActivity(Landroid/content/DialogInterface;)V

    return-void
.end method

###### Class com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda2 (com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda2)
.class public final synthetic Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/MainActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/MainActivity;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda2;->f$0:Lcom/dofamine/oxide/MainActivity;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda2;->f$0:Lcom/dofamine/oxide/MainActivity;

    invoke-virtual {v0, p1}, Lcom/dofamine/oxide/MainActivity;->lambda$showVipScreen$0$com-dofamine-oxide-MainActivity(Landroid/view/View;)V

    return-void
.end method

###### Class com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda20 (com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda20)
.class public final synthetic Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda20;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/MainActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/MainActivity;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda20;->f$0:Lcom/dofamine/oxide/MainActivity;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda20;->f$0:Lcom/dofamine/oxide/MainActivity;

    invoke-virtual {v0}, Lcom/dofamine/oxide/MainActivity;->lambda$startVirtual$0$com-dofamine-oxide-MainActivity()V

    return-void
.end method

###### Class com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda21 (com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda21)
.class public final synthetic Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda21;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/MainActivity;

.field public final synthetic f$1:Lcom/dofamine/oxide/GameBuild;

.field public final synthetic f$2:Z

.field public final synthetic f$3:Ljava/lang/String;

.field public final synthetic f$4:Ljava/lang/String;

.field public final synthetic f$5:Lcom/dofamine/oxide/VirtualOverlay;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/MainActivity;Lcom/dofamine/oxide/GameBuild;ZLjava/lang/String;Ljava/lang/String;Lcom/dofamine/oxide/VirtualOverlay;)V
    .registers 7

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda21;->f$0:Lcom/dofamine/oxide/MainActivity;

    iput-object p2, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda21;->f$1:Lcom/dofamine/oxide/GameBuild;

    iput-boolean p3, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda21;->f$2:Z

    iput-object p4, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda21;->f$3:Ljava/lang/String;

    iput-object p5, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda21;->f$4:Ljava/lang/String;

    iput-object p6, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda21;->f$5:Lcom/dofamine/oxide/VirtualOverlay;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 7

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda21;->f$0:Lcom/dofamine/oxide/MainActivity;

    iget-object v1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda21;->f$1:Lcom/dofamine/oxide/GameBuild;

    iget-boolean v2, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda21;->f$2:Z

    iget-object v3, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda21;->f$3:Ljava/lang/String;

    iget-object v4, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda21;->f$4:Ljava/lang/String;

    iget-object v5, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda21;->f$5:Lcom/dofamine/oxide/VirtualOverlay;

    invoke-virtual/range {v0 .. v5}, Lcom/dofamine/oxide/MainActivity;->lambda$startVirtual$1$com-dofamine-oxide-MainActivity(Lcom/dofamine/oxide/GameBuild;ZLjava/lang/String;Ljava/lang/String;Lcom/dofamine/oxide/VirtualOverlay;)V

    return-void
.end method

###### Class com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda22 (com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda22)
.class public final synthetic Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda22;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/dofamine/oxide/MainActivity$Job;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/MainActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/MainActivity;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda22;->f$0:Lcom/dofamine/oxide/MainActivity;

    return-void
.end method


# virtual methods
.method public final execute()Ljava/lang/String;
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda22;->f$0:Lcom/dofamine/oxide/MainActivity;

    invoke-virtual {v0}, Lcom/dofamine/oxide/MainActivity;->lambda$showRoot$4$com-dofamine-oxide-MainActivity()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda23 (com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda23)
.class public final synthetic Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda23;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnApplyWindowInsetsListener;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onApplyWindowInsets(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .registers 3

    .line 0
    invoke-static {p1, p2}, Lcom/dofamine/oxide/MainActivity;->lambda$page$0(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;

    move-result-object p1

    return-object p1
.end method

###### Class com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda24 (com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda24)
.class public final synthetic Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda24;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/MainActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/MainActivity;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda24;->f$0:Lcom/dofamine/oxide/MainActivity;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda24;->f$0:Lcom/dofamine/oxide/MainActivity;

    invoke-virtual {v0, p1}, Lcom/dofamine/oxide/MainActivity;->lambda$page$1$com-dofamine-oxide-MainActivity(Landroid/view/View;)V

    return-void
.end method

###### Class com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda25 (com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda25)
.class public final synthetic Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda25;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/MainActivity;

.field public final synthetic f$1:Landroid/widget/EditText;

.field public final synthetic f$2:Landroid/widget/TextView;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/MainActivity;Landroid/widget/EditText;Landroid/widget/TextView;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda25;->f$0:Lcom/dofamine/oxide/MainActivity;

    iput-object p2, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda25;->f$1:Landroid/widget/EditText;

    iput-object p3, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda25;->f$2:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda25;->f$0:Lcom/dofamine/oxide/MainActivity;

    iget-object v1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda25;->f$1:Landroid/widget/EditText;

    iget-object v2, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda25;->f$2:Landroid/widget/TextView;

    invoke-virtual {v0, v1, v2}, Lcom/dofamine/oxide/MainActivity;->lambda$showKeyScreen$0$com-dofamine-oxide-MainActivity(Landroid/widget/EditText;Landroid/widget/TextView;)V

    return-void
.end method

###### Class com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda26 (com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda26)
.class public final synthetic Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda26;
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

    iput-object p1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda26;->f$0:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda26;->f$0:Ljava/lang/Runnable;

    invoke-static {v0, p1}, Lcom/dofamine/oxide/MainActivity;->lambda$showKeyScreen$1(Ljava/lang/Runnable;Landroid/view/View;)V

    return-void
.end method

###### Class com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda27 (com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda27)
.class public final synthetic Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda27;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/widget/TextView$OnEditorActionListener;


# instance fields
.field public final synthetic f$0:Ljava/lang/Runnable;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Runnable;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda27;->f$0:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public final onEditorAction(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda27;->f$0:Ljava/lang/Runnable;

    invoke-static {v0, p1, p2, p3}, Lcom/dofamine/oxide/MainActivity;->lambda$showKeyScreen$2(Ljava/lang/Runnable;Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

###### Class com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda28 (com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda28)
.class public final synthetic Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda28;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/MainActivity;

.field public final synthetic f$1:Landroid/view/View$OnClickListener;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/MainActivity;Landroid/view/View$OnClickListener;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda28;->f$0:Lcom/dofamine/oxide/MainActivity;

    iput-object p2, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda28;->f$1:Landroid/view/View$OnClickListener;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda28;->f$0:Lcom/dofamine/oxide/MainActivity;

    iget-object v1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda28;->f$1:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1, p1}, Lcom/dofamine/oxide/MainActivity;->lambda$settingRow$0$com-dofamine-oxide-MainActivity(Landroid/view/View$OnClickListener;Landroid/view/View;)V

    return-void
.end method

###### Class com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda29 (com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda29)
.class public final synthetic Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda29;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/MainActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/MainActivity;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda29;->f$0:Lcom/dofamine/oxide/MainActivity;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda29;->f$0:Lcom/dofamine/oxide/MainActivity;

    invoke-virtual {v0, p1}, Lcom/dofamine/oxide/MainActivity;->lambda$showRoot$0$com-dofamine-oxide-MainActivity(Landroid/view/View;)V

    return-void
.end method

###### Class com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda3 (com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda3)
.class public final synthetic Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/MainActivity;

.field public final synthetic f$1:Z


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/MainActivity;Z)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda3;->f$0:Lcom/dofamine/oxide/MainActivity;

    iput-boolean p2, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda3;->f$1:Z

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda3;->f$0:Lcom/dofamine/oxide/MainActivity;

    iget-boolean v1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda3;->f$1:Z

    invoke-virtual {v0, v1, p1}, Lcom/dofamine/oxide/MainActivity;->lambda$showVipScreen$1$com-dofamine-oxide-MainActivity(ZLandroid/view/View;)V

    return-void
.end method

###### Class com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda30 (com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda30)
.class public final synthetic Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda30;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/MainActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/MainActivity;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda30;->f$0:Lcom/dofamine/oxide/MainActivity;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda30;->f$0:Lcom/dofamine/oxide/MainActivity;

    invoke-virtual {v0, p1}, Lcom/dofamine/oxide/MainActivity;->lambda$showRoot$1$com-dofamine-oxide-MainActivity(Landroid/view/View;)V

    return-void
.end method

###### Class com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda31 (com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda31)
.class public final synthetic Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda31;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/MainActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/MainActivity;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda31;->f$0:Lcom/dofamine/oxide/MainActivity;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda31;->f$0:Lcom/dofamine/oxide/MainActivity;

    invoke-virtual {v0, p1}, Lcom/dofamine/oxide/MainActivity;->lambda$showRoot$2$com-dofamine-oxide-MainActivity(Landroid/view/View;)V

    return-void
.end method

###### Class com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda32 (com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda32)
.class public final synthetic Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda32;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/MainActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/MainActivity;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda32;->f$0:Lcom/dofamine/oxide/MainActivity;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda32;->f$0:Lcom/dofamine/oxide/MainActivity;

    invoke-virtual {v0, p1}, Lcom/dofamine/oxide/MainActivity;->lambda$showRoot$3$com-dofamine-oxide-MainActivity(Landroid/view/View;)V

    return-void
.end method

###### Class com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda33 (com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda33)
.class public final synthetic Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda33;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/MainActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/MainActivity;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda33;->f$0:Lcom/dofamine/oxide/MainActivity;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda33;->f$0:Lcom/dofamine/oxide/MainActivity;

    invoke-virtual {v0, p1}, Lcom/dofamine/oxide/MainActivity;->lambda$showRoot$5$com-dofamine-oxide-MainActivity(Landroid/view/View;)V

    return-void
.end method

###### Class com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda34 (com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda34)
.class public final synthetic Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda34;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/MainActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/MainActivity;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda34;->f$0:Lcom/dofamine/oxide/MainActivity;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda34;->f$0:Lcom/dofamine/oxide/MainActivity;

    invoke-virtual {v0, p1}, Lcom/dofamine/oxide/MainActivity;->lambda$showRoot$6$com-dofamine-oxide-MainActivity(Landroid/view/View;)V

    return-void
.end method

###### Class com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda35 (com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda35)
.class public final synthetic Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda35;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/MainActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/MainActivity;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda35;->f$0:Lcom/dofamine/oxide/MainActivity;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda35;->f$0:Lcom/dofamine/oxide/MainActivity;

    invoke-virtual {v0, p1}, Lcom/dofamine/oxide/MainActivity;->lambda$showRoot$8$com-dofamine-oxide-MainActivity(Landroid/view/View;)V

    return-void
.end method

###### Class com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda36 (com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda36)
.class public final synthetic Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda36;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/MainActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/MainActivity;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda36;->f$0:Lcom/dofamine/oxide/MainActivity;

    return-void
.end method


# virtual methods
.method public final onLongClick(Landroid/view/View;)Z
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda36;->f$0:Lcom/dofamine/oxide/MainActivity;

    invoke-virtual {v0, p1}, Lcom/dofamine/oxide/MainActivity;->lambda$showRoot$9$com-dofamine-oxide-MainActivity(Landroid/view/View;)Z

    move-result p1

    return p1
.end method

###### Class com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda37 (com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda37)
.class public final synthetic Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda37;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/dofamine/oxide/DeviceIdReset$Root;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/MainActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/MainActivity;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda37;->f$0:Lcom/dofamine/oxide/MainActivity;

    return-void
.end method


# virtual methods
.method public final execute(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda37;->f$0:Lcom/dofamine/oxide/MainActivity;

    invoke-static {v0, p1}, Lcom/dofamine/oxide/MainActivity;->$r8$lambda$JI02bX4jUrUshrbov4IOWgfNmoE(Lcom/dofamine/oxide/MainActivity;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

###### Class com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda38 (com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda38)
.class public final synthetic Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda38;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/MainActivity;

.field public final synthetic f$1:Landroid/app/AlertDialog;

.field public final synthetic f$2:Z


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/MainActivity;Landroid/app/AlertDialog;Z)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda38;->f$0:Lcom/dofamine/oxide/MainActivity;

    iput-object p2, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda38;->f$1:Landroid/app/AlertDialog;

    iput-boolean p3, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda38;->f$2:Z

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda38;->f$0:Lcom/dofamine/oxide/MainActivity;

    iget-object v1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda38;->f$1:Landroid/app/AlertDialog;

    iget-boolean v2, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda38;->f$2:Z

    invoke-virtual {v0, v1, v2, p1}, Lcom/dofamine/oxide/MainActivity;->lambda$showRecording$8$com-dofamine-oxide-MainActivity(Landroid/app/AlertDialog;ZLandroid/view/View;)V

    return-void
.end method

###### Class com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda39 (com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda39)
.class public final synthetic Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda39;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/MainActivity;

.field public final synthetic f$1:Landroid/widget/EditText;

.field public final synthetic f$2:Landroid/app/AlertDialog;

.field public final synthetic f$3:Landroid/widget/TextView;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/MainActivity;Landroid/widget/EditText;Landroid/app/AlertDialog;Landroid/widget/TextView;)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda39;->f$0:Lcom/dofamine/oxide/MainActivity;

    iput-object p2, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda39;->f$1:Landroid/widget/EditText;

    iput-object p3, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda39;->f$2:Landroid/app/AlertDialog;

    iput-object p4, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda39;->f$3:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 6

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda39;->f$0:Lcom/dofamine/oxide/MainActivity;

    iget-object v1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda39;->f$1:Landroid/widget/EditText;

    iget-object v2, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda39;->f$2:Landroid/app/AlertDialog;

    iget-object v3, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda39;->f$3:Landroid/widget/TextView;

    invoke-virtual {v0, v1, v2, v3, p1}, Lcom/dofamine/oxide/MainActivity;->lambda$showVipActivation$1$com-dofamine-oxide-MainActivity(Landroid/widget/EditText;Landroid/app/AlertDialog;Landroid/widget/TextView;Landroid/view/View;)V

    return-void
.end method

###### Class com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda4 (com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda4)
.class public final synthetic Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/IntConsumer;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/MainActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/MainActivity;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda4;->f$0:Lcom/dofamine/oxide/MainActivity;

    return-void
.end method


# virtual methods
.method public final accept(I)V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda4;->f$0:Lcom/dofamine/oxide/MainActivity;

    invoke-virtual {v0, p1}, Lcom/dofamine/oxide/MainActivity;->lambda$showSettings$2$com-dofamine-oxide-MainActivity(I)V

    return-void
.end method

###### Class com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda40 (com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda40)
.class public final synthetic Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda40;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/MainActivity;

.field public final synthetic f$1:[Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/MainActivity;[Ljava/lang/String;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda40;->f$0:Lcom/dofamine/oxide/MainActivity;

    iput-object p2, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda40;->f$1:[Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda40;->f$0:Lcom/dofamine/oxide/MainActivity;

    iget-object v1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda40;->f$1:[Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Lcom/dofamine/oxide/MainActivity;->lambda$showRecording$0$com-dofamine-oxide-MainActivity([Ljava/lang/String;Landroid/view/View;)V

    return-void
.end method

###### Class com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda41 (com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda41)
.class public final synthetic Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda41;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/MainActivity;

.field public final synthetic f$1:[Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/MainActivity;[Ljava/lang/String;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda41;->f$0:Lcom/dofamine/oxide/MainActivity;

    iput-object p2, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda41;->f$1:[Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda41;->f$0:Lcom/dofamine/oxide/MainActivity;

    iget-object v1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda41;->f$1:[Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Lcom/dofamine/oxide/MainActivity;->lambda$showRecording$1$com-dofamine-oxide-MainActivity([Ljava/lang/String;Landroid/view/View;)V

    return-void
.end method

###### Class com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda42 (com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda42)
.class public final synthetic Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda42;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/MainActivity;

.field public final synthetic f$1:[Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/MainActivity;[Ljava/lang/String;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda42;->f$0:Lcom/dofamine/oxide/MainActivity;

    iput-object p2, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda42;->f$1:[Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda42;->f$0:Lcom/dofamine/oxide/MainActivity;

    iget-object v1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda42;->f$1:[Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Lcom/dofamine/oxide/MainActivity;->lambda$showRecording$2$com-dofamine-oxide-MainActivity([Ljava/lang/String;Landroid/view/View;)V

    return-void
.end method

###### Class com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda43 (com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda43)
.class public final synthetic Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda43;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/MainActivity;

.field public final synthetic f$1:[Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/MainActivity;[Ljava/lang/String;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda43;->f$0:Lcom/dofamine/oxide/MainActivity;

    iput-object p2, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda43;->f$1:[Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda43;->f$0:Lcom/dofamine/oxide/MainActivity;

    iget-object v1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda43;->f$1:[Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Lcom/dofamine/oxide/MainActivity;->lambda$showRecording$3$com-dofamine-oxide-MainActivity([Ljava/lang/String;Landroid/view/View;)V

    return-void
.end method

###### Class com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda44 (com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda44)
.class public final synthetic Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda44;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# instance fields
.field public final synthetic f$0:Landroid/content/SharedPreferences;


# direct methods
.method public synthetic constructor <init>(Landroid/content/SharedPreferences;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda44;->f$0:Landroid/content/SharedPreferences;

    return-void
.end method


# virtual methods
.method public final onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda44;->f$0:Landroid/content/SharedPreferences;

    invoke-static {v0, p1, p2}, Lcom/dofamine/oxide/MainActivity;->lambda$showRecording$4(Landroid/content/SharedPreferences;Landroid/widget/CompoundButton;Z)V

    return-void
.end method

###### Class com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda45 (com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda45)
.class public final synthetic Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda45;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/MainActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/MainActivity;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda45;->f$0:Lcom/dofamine/oxide/MainActivity;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda45;->f$0:Lcom/dofamine/oxide/MainActivity;

    invoke-virtual {v0, p1}, Lcom/dofamine/oxide/MainActivity;->lambda$showRecording$5$com-dofamine-oxide-MainActivity(Landroid/view/View;)V

    return-void
.end method

###### Class com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda46 (com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda46)
.class public final synthetic Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda46;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/MainActivity;

.field public final synthetic f$1:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/MainActivity;Ljava/lang/String;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda46;->f$0:Lcom/dofamine/oxide/MainActivity;

    iput-object p2, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda46;->f$1:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda46;->f$0:Lcom/dofamine/oxide/MainActivity;

    iget-object v1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda46;->f$1:Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Lcom/dofamine/oxide/MainActivity;->lambda$showRecording$6$com-dofamine-oxide-MainActivity(Ljava/lang/String;Landroid/view/View;)V

    return-void
.end method

###### Class com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda47 (com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda47)
.class public final synthetic Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda47;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnShowListener;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/MainActivity;

.field public final synthetic f$1:Landroid/app/AlertDialog;

.field public final synthetic f$2:Z


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/MainActivity;Landroid/app/AlertDialog;Z)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda47;->f$0:Lcom/dofamine/oxide/MainActivity;

    iput-object p2, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda47;->f$1:Landroid/app/AlertDialog;

    iput-boolean p3, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda47;->f$2:Z

    return-void
.end method


# virtual methods
.method public final onShow(Landroid/content/DialogInterface;)V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda47;->f$0:Lcom/dofamine/oxide/MainActivity;

    iget-object v1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda47;->f$1:Landroid/app/AlertDialog;

    iget-boolean v2, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda47;->f$2:Z

    invoke-virtual {v0, v1, v2, p1}, Lcom/dofamine/oxide/MainActivity;->lambda$showRecording$7$com-dofamine-oxide-MainActivity(Landroid/app/AlertDialog;ZLandroid/content/DialogInterface;)V

    return-void
.end method

###### Class com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda48 (com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda48)
.class public final synthetic Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda48;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/MainActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/MainActivity;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda48;->f$0:Lcom/dofamine/oxide/MainActivity;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda48;->f$0:Lcom/dofamine/oxide/MainActivity;

    invoke-virtual {v0, p1}, Lcom/dofamine/oxide/MainActivity;->lambda$showMainScreen$0$com-dofamine-oxide-MainActivity(Landroid/view/View;)V

    return-void
.end method

###### Class com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda49 (com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda49)
.class public final synthetic Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda49;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/MainActivity;

.field public final synthetic f$1:Z


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/MainActivity;Z)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda49;->f$0:Lcom/dofamine/oxide/MainActivity;

    iput-boolean p2, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda49;->f$1:Z

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda49;->f$0:Lcom/dofamine/oxide/MainActivity;

    iget-boolean v1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda49;->f$1:Z

    invoke-virtual {v0, v1, p1, p2}, Lcom/dofamine/oxide/MainActivity;->lambda$showDeviceIdReset$0$com-dofamine-oxide-MainActivity(ZLandroid/content/DialogInterface;I)V

    return-void
.end method

###### Class com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda5 (com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda5)
.class public final synthetic Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/dofamine/oxide/MainActivity$Job;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/MainActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/MainActivity;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda5;->f$0:Lcom/dofamine/oxide/MainActivity;

    return-void
.end method


# virtual methods
.method public final execute()Ljava/lang/String;
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda5;->f$0:Lcom/dofamine/oxide/MainActivity;

    invoke-virtual {v0}, Lcom/dofamine/oxide/MainActivity;->lambda$showRoot$7$com-dofamine-oxide-MainActivity()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda50 (com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda50)
.class public final synthetic Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda50;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/MainActivity;

.field public final synthetic f$1:Landroid/app/Dialog;

.field public final synthetic f$2:Lcom/dofamine/oxide/GameBuild;

.field public final synthetic f$3:Z

.field public final synthetic f$4:Z


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/MainActivity;Landroid/app/Dialog;Lcom/dofamine/oxide/GameBuild;ZZ)V
    .registers 6

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda50;->f$0:Lcom/dofamine/oxide/MainActivity;

    iput-object p2, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda50;->f$1:Landroid/app/Dialog;

    iput-object p3, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda50;->f$2:Lcom/dofamine/oxide/GameBuild;

    iput-boolean p4, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda50;->f$3:Z

    iput-boolean p5, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda50;->f$4:Z

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 8

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda50;->f$0:Lcom/dofamine/oxide/MainActivity;

    iget-object v1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda50;->f$1:Landroid/app/Dialog;

    iget-object v2, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda50;->f$2:Lcom/dofamine/oxide/GameBuild;

    iget-boolean v3, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda50;->f$3:Z

    iget-boolean v4, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda50;->f$4:Z

    move-object v5, p1

    invoke-virtual/range {v0 .. v5}, Lcom/dofamine/oxide/MainActivity;->lambda$showGameBuildChoice$0$com-dofamine-oxide-MainActivity(Landroid/app/Dialog;Lcom/dofamine/oxide/GameBuild;ZZLandroid/view/View;)V

    return-void
.end method

###### Class com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda51 (com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda51)
.class public final synthetic Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda51;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/MainActivity;

.field public final synthetic f$1:Landroid/app/Dialog;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/MainActivity;Landroid/app/Dialog;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda51;->f$0:Lcom/dofamine/oxide/MainActivity;

    iput-object p2, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda51;->f$1:Landroid/app/Dialog;

    return-void
.end method


# virtual methods
.method public final onDismiss(Landroid/content/DialogInterface;)V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda51;->f$0:Lcom/dofamine/oxide/MainActivity;

    iget-object v1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda51;->f$1:Landroid/app/Dialog;

    invoke-virtual {v0, v1, p1}, Lcom/dofamine/oxide/MainActivity;->lambda$showGameBuildChoice$2$com-dofamine-oxide-MainActivity(Landroid/app/Dialog;Landroid/content/DialogInterface;)V

    return-void
.end method

###### Class com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda52 (com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda52)
.class public final synthetic Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda52;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/MainActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/MainActivity;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda52;->f$0:Lcom/dofamine/oxide/MainActivity;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda52;->f$0:Lcom/dofamine/oxide/MainActivity;

    invoke-virtual {v0, p1, p2}, Lcom/dofamine/oxide/MainActivity;->lambda$showPlayGamesProfile$0$com-dofamine-oxide-MainActivity(Landroid/content/DialogInterface;I)V

    return-void
.end method

###### Class com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda53 (com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda53)
.class public final synthetic Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda53;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/IntConsumer;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/MainActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/MainActivity;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda53;->f$0:Lcom/dofamine/oxide/MainActivity;

    return-void
.end method


# virtual methods
.method public final accept(I)V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda53;->f$0:Lcom/dofamine/oxide/MainActivity;

    invoke-virtual {v0, p1}, Lcom/dofamine/oxide/MainActivity;->lambda$showSettings$4$com-dofamine-oxide-MainActivity(I)V

    return-void
.end method

###### Class com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda54 (com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda54)
.class public final synthetic Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda54;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/MainActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/MainActivity;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda54;->f$0:Lcom/dofamine/oxide/MainActivity;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda54;->f$0:Lcom/dofamine/oxide/MainActivity;

    invoke-virtual {v0, p1}, Lcom/dofamine/oxide/MainActivity;->lambda$footer$0$com-dofamine-oxide-MainActivity(Landroid/view/View;)V

    return-void
.end method

###### Class com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda55 (com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda55)
.class public final synthetic Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda55;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/MainActivity;

.field public final synthetic f$1:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/MainActivity;Ljava/lang/String;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda55;->f$0:Lcom/dofamine/oxide/MainActivity;

    iput-object p2, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda55;->f$1:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda55;->f$0:Lcom/dofamine/oxide/MainActivity;

    iget-object v1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda55;->f$1:Ljava/lang/String;

    invoke-virtual {v0, v1, p1, p2}, Lcom/dofamine/oxide/MainActivity;->lambda$recordingChoice$0$com-dofamine-oxide-MainActivity(Ljava/lang/String;Landroid/content/DialogInterface;I)V

    return-void
.end method

###### Class com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda56 (com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda56)
.class public final synthetic Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda56;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/dofamine/oxide/MainActivity$Job;


# instance fields
.field public final synthetic f$0:Ljava/util/ArrayList;


# direct methods
.method public synthetic constructor <init>(Ljava/util/ArrayList;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda56;->f$0:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public final execute()Ljava/lang/String;
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda56;->f$0:Ljava/util/ArrayList;

    invoke-static {v0}, Lcom/dofamine/oxide/MainActivity;->lambda$showInstalledImports$5(Ljava/util/ArrayList;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda57 (com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda57)
.class public final synthetic Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda57;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/dofamine/oxide/MainActivity$Job;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final execute()Ljava/lang/String;
    .registers 2

    .line 0
    invoke-static {}, Lcom/dofamine/oxide/UnifiedBridge;->stop()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda58 (com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda58)
.class public final synthetic Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda58;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/MainActivity;

.field public final synthetic f$1:Landroid/app/AlertDialog;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/MainActivity;Landroid/app/AlertDialog;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda58;->f$0:Lcom/dofamine/oxide/MainActivity;

    iput-object p2, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda58;->f$1:Landroid/app/AlertDialog;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda58;->f$0:Lcom/dofamine/oxide/MainActivity;

    iget-object v1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda58;->f$1:Landroid/app/AlertDialog;

    invoke-virtual {v0, v1}, Lcom/dofamine/oxide/MainActivity;->lambda$showVipActivation$3$com-dofamine-oxide-MainActivity(Landroid/app/AlertDialog;)V

    return-void
.end method

###### Class com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda59 (com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda59)
.class public final synthetic Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda59;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/widget/TextView;

.field public final synthetic f$1:Ljava/lang/Exception;

.field public final synthetic f$2:Landroid/app/AlertDialog;


# direct methods
.method public synthetic constructor <init>(Landroid/widget/TextView;Ljava/lang/Exception;Landroid/app/AlertDialog;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda59;->f$0:Landroid/widget/TextView;

    iput-object p2, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda59;->f$1:Ljava/lang/Exception;

    iput-object p3, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda59;->f$2:Landroid/app/AlertDialog;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda59;->f$0:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda59;->f$1:Ljava/lang/Exception;

    iget-object v2, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda59;->f$2:Landroid/app/AlertDialog;

    invoke-static {v0, v1, v2}, Lcom/dofamine/oxide/MainActivity;->lambda$showVipActivation$4(Landroid/widget/TextView;Ljava/lang/Exception;Landroid/app/AlertDialog;)V

    return-void
.end method

###### Class com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda6 (com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda6)
.class public final synthetic Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/MainActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/MainActivity;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda6;->f$0:Lcom/dofamine/oxide/MainActivity;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda6;->f$0:Lcom/dofamine/oxide/MainActivity;

    invoke-virtual {v0, p1}, Lcom/dofamine/oxide/MainActivity;->lambda$showSettings$0$com-dofamine-oxide-MainActivity(Landroid/view/View;)V

    return-void
.end method

###### Class com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda60 (com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda60)
.class public final synthetic Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda60;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/dofamine/oxide/MainActivity$Job;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final execute()Ljava/lang/String;
    .registers 2

    .line 0
    invoke-static {}, Lcom/dofamine/oxide/UnifiedBridge;->google()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda61 (com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda61)
.class public final synthetic Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda61;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/MainActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/MainActivity;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda61;->f$0:Lcom/dofamine/oxide/MainActivity;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda61;->f$0:Lcom/dofamine/oxide/MainActivity;

    invoke-static {v0}, Lcom/dofamine/oxide/MainActivity;->$r8$lambda$U_H2p1MA3iS9dPFm6kmaBvnAWGo(Lcom/dofamine/oxide/MainActivity;)V

    return-void
.end method

###### Class com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda62 (com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda62)
.class public final synthetic Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda62;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/dofamine/oxide/MainActivity$Job;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/MainActivity;

.field public final synthetic f$1:Z

.field public final synthetic f$2:Z

.field public final synthetic f$3:Lcom/dofamine/oxide/GameBuild;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/MainActivity;ZZLcom/dofamine/oxide/GameBuild;)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda62;->f$0:Lcom/dofamine/oxide/MainActivity;

    iput-boolean p2, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda62;->f$1:Z

    iput-boolean p3, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda62;->f$2:Z

    iput-object p4, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda62;->f$3:Lcom/dofamine/oxide/GameBuild;

    return-void
.end method


# virtual methods
.method public final execute()Ljava/lang/String;
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda62;->f$0:Lcom/dofamine/oxide/MainActivity;

    iget-boolean v1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda62;->f$1:Z

    iget-boolean v2, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda62;->f$2:Z

    iget-object v3, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda62;->f$3:Lcom/dofamine/oxide/GameBuild;

    invoke-virtual {v0, v1, v2, v3}, Lcom/dofamine/oxide/MainActivity;->lambda$showGameBuildChoice$1$com-dofamine-oxide-MainActivity(ZZLcom/dofamine/oxide/GameBuild;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda63 (com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda63)
.class public final synthetic Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda63;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/MainActivity;

.field public final synthetic f$1:Z


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/MainActivity;Z)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda63;->f$0:Lcom/dofamine/oxide/MainActivity;

    iput-boolean p2, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda63;->f$1:Z

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda63;->f$0:Lcom/dofamine/oxide/MainActivity;

    iget-boolean v1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda63;->f$1:Z

    invoke-virtual {v0, v1, p1}, Lcom/dofamine/oxide/MainActivity;->lambda$addEditionTab$0$com-dofamine-oxide-MainActivity(ZLandroid/view/View;)V

    return-void
.end method

###### Class com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda64 (com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda64)
.class public final synthetic Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda64;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/MainActivity;

.field public final synthetic f$1:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/MainActivity;Ljava/lang/String;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda64;->f$0:Lcom/dofamine/oxide/MainActivity;

    iput-object p2, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda64;->f$1:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda64;->f$0:Lcom/dofamine/oxide/MainActivity;

    iget-object v1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda64;->f$1:Ljava/lang/String;

    invoke-virtual {v0, v1, p1, p2}, Lcom/dofamine/oxide/MainActivity;->lambda$showDetails$0$com-dofamine-oxide-MainActivity(Ljava/lang/String;Landroid/content/DialogInterface;I)V

    return-void
.end method

###### Class com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda65 (com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda65)
.class public final synthetic Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda65;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnShowListener;


# instance fields
.field public final synthetic f$0:Landroid/app/AlertDialog;


# direct methods
.method public synthetic constructor <init>(Landroid/app/AlertDialog;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda65;->f$0:Landroid/app/AlertDialog;

    return-void
.end method


# virtual methods
.method public final onShow(Landroid/content/DialogInterface;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda65;->f$0:Landroid/app/AlertDialog;

    invoke-static {v0, p1}, Lcom/dofamine/oxide/MainActivity;->lambda$showDetails$1(Landroid/app/AlertDialog;Landroid/content/DialogInterface;)V

    return-void
.end method

###### Class com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda66 (com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda66)
.class public final synthetic Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda66;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/MainActivity;

.field public final synthetic f$1:Ljava/util/function/IntConsumer;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/MainActivity;Ljava/util/function/IntConsumer;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda66;->f$0:Lcom/dofamine/oxide/MainActivity;

    iput-object p2, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda66;->f$1:Ljava/util/function/IntConsumer;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda66;->f$0:Lcom/dofamine/oxide/MainActivity;

    iget-object v1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda66;->f$1:Ljava/util/function/IntConsumer;

    invoke-virtual {v0, v1, p1, p2}, Lcom/dofamine/oxide/MainActivity;->lambda$choose$0$com-dofamine-oxide-MainActivity(Ljava/util/function/IntConsumer;Landroid/content/DialogInterface;I)V

    return-void
.end method

###### Class com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda67 (com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda67)
.class public final synthetic Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda67;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/MainActivity;

.field public final synthetic f$1:[Z

.field public final synthetic f$2:Ljava/util/ArrayList;

.field public final synthetic f$3:Landroid/app/AlertDialog;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/MainActivity;[ZLjava/util/ArrayList;Landroid/app/AlertDialog;)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda67;->f$0:Lcom/dofamine/oxide/MainActivity;

    iput-object p2, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda67;->f$1:[Z

    iput-object p3, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda67;->f$2:Ljava/util/ArrayList;

    iput-object p4, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda67;->f$3:Landroid/app/AlertDialog;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 6

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda67;->f$0:Lcom/dofamine/oxide/MainActivity;

    iget-object v1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda67;->f$1:[Z

    iget-object v2, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda67;->f$2:Ljava/util/ArrayList;

    iget-object v3, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda67;->f$3:Landroid/app/AlertDialog;

    invoke-virtual {v0, v1, v2, v3, p1}, Lcom/dofamine/oxide/MainActivity;->lambda$showInstalledImports$4$com-dofamine-oxide-MainActivity([ZLjava/util/ArrayList;Landroid/app/AlertDialog;Landroid/view/View;)V

    return-void
.end method

###### Class com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda68 (com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda68)
.class public final synthetic Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda68;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/MainActivity;

.field public final synthetic f$1:Landroid/widget/ListView;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/MainActivity;Landroid/widget/ListView;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda68;->f$0:Lcom/dofamine/oxide/MainActivity;

    iput-object p2, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda68;->f$1:Landroid/widget/ListView;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda68;->f$0:Lcom/dofamine/oxide/MainActivity;

    iget-object v1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda68;->f$1:Landroid/widget/ListView;

    invoke-virtual {v0, v1}, Lcom/dofamine/oxide/MainActivity;->lambda$polishDialog$0$com-dofamine-oxide-MainActivity(Landroid/widget/ListView;)V

    return-void
.end method

###### Class com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda69 (com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda69)
.class public final synthetic Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda69;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/MainActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/MainActivity;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda69;->f$0:Lcom/dofamine/oxide/MainActivity;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda69;->f$0:Lcom/dofamine/oxide/MainActivity;

    invoke-virtual {v0, p1, p2}, Lcom/dofamine/oxide/MainActivity;->lambda$showRestartAfterIdReset$0$com-dofamine-oxide-MainActivity(Landroid/content/DialogInterface;I)V

    return-void
.end method

###### Class com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda7 (com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda7)
.class public final synthetic Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/MainActivity;

.field public final synthetic f$1:[Ljava/lang/String;

.field public final synthetic f$2:I


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/MainActivity;[Ljava/lang/String;I)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda7;->f$0:Lcom/dofamine/oxide/MainActivity;

    iput-object p2, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda7;->f$1:[Ljava/lang/String;

    iput p3, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda7;->f$2:I

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda7;->f$0:Lcom/dofamine/oxide/MainActivity;

    iget-object v1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda7;->f$1:[Ljava/lang/String;

    iget v2, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda7;->f$2:I

    invoke-virtual {v0, v1, v2, p1}, Lcom/dofamine/oxide/MainActivity;->lambda$showSettings$1$com-dofamine-oxide-MainActivity([Ljava/lang/String;ILandroid/view/View;)V

    return-void
.end method

###### Class com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda71 (com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda71)
.class public final synthetic Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda71;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/MainActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/MainActivity;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda71;->f$0:Lcom/dofamine/oxide/MainActivity;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda71;->f$0:Lcom/dofamine/oxide/MainActivity;

    invoke-static {v0}, Lcom/dofamine/oxide/MainActivity;->$r8$lambda$OG9K1fAMGN5B0vwvp1SfFGufU3c(Lcom/dofamine/oxide/MainActivity;)V

    return-void
.end method

###### Class com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda72 (com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda72)
.class public final synthetic Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda72;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/MainActivity;

.field public final synthetic f$1:Lcom/dofamine/oxide/MainActivity$Job;

.field public final synthetic f$2:I


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/MainActivity;Lcom/dofamine/oxide/MainActivity$Job;I)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda72;->f$0:Lcom/dofamine/oxide/MainActivity;

    iput-object p2, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda72;->f$1:Lcom/dofamine/oxide/MainActivity$Job;

    iput p3, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda72;->f$2:I

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda72;->f$0:Lcom/dofamine/oxide/MainActivity;

    iget-object v1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda72;->f$1:Lcom/dofamine/oxide/MainActivity$Job;

    iget v2, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda72;->f$2:I

    invoke-virtual {v0, v1, v2}, Lcom/dofamine/oxide/MainActivity;->lambda$runTask$0$com-dofamine-oxide-MainActivity(Lcom/dofamine/oxide/MainActivity$Job;I)V

    return-void
.end method

###### Class com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda73 (com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda73)
.class public final synthetic Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda73;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/MainActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/MainActivity;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda73;->f$0:Lcom/dofamine/oxide/MainActivity;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda73;->f$0:Lcom/dofamine/oxide/MainActivity;

    invoke-virtual {v0, p1}, Lcom/dofamine/oxide/MainActivity;->lambda$showNonRoot$0$com-dofamine-oxide-MainActivity(Landroid/view/View;)V

    return-void
.end method

###### Class com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda74 (com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda74)
.class public final synthetic Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda74;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/MainActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/MainActivity;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda74;->f$0:Lcom/dofamine/oxide/MainActivity;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda74;->f$0:Lcom/dofamine/oxide/MainActivity;

    invoke-virtual {v0, p1}, Lcom/dofamine/oxide/MainActivity;->lambda$showNonRoot$1$com-dofamine-oxide-MainActivity(Landroid/view/View;)V

    return-void
.end method

###### Class com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda75 (com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda75)
.class public final synthetic Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda75;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/MainActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/MainActivity;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda75;->f$0:Lcom/dofamine/oxide/MainActivity;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda75;->f$0:Lcom/dofamine/oxide/MainActivity;

    invoke-virtual {v0, p1}, Lcom/dofamine/oxide/MainActivity;->lambda$showNonRoot$2$com-dofamine-oxide-MainActivity(Landroid/view/View;)V

    return-void
.end method

###### Class com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda76 (com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda76)
.class public final synthetic Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda76;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/MainActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/MainActivity;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda76;->f$0:Lcom/dofamine/oxide/MainActivity;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda76;->f$0:Lcom/dofamine/oxide/MainActivity;

    invoke-virtual {v0, p1}, Lcom/dofamine/oxide/MainActivity;->lambda$showNonRoot$3$com-dofamine-oxide-MainActivity(Landroid/view/View;)V

    return-void
.end method

###### Class com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda77 (com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda77)
.class public final synthetic Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda77;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/MainActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/MainActivity;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda77;->f$0:Lcom/dofamine/oxide/MainActivity;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda77;->f$0:Lcom/dofamine/oxide/MainActivity;

    invoke-virtual {v0, p1}, Lcom/dofamine/oxide/MainActivity;->lambda$showNonRoot$4$com-dofamine-oxide-MainActivity(Landroid/view/View;)V

    return-void
.end method

###### Class com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda78 (com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda78)
.class public final synthetic Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda78;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/MainActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/MainActivity;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda78;->f$0:Lcom/dofamine/oxide/MainActivity;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda78;->f$0:Lcom/dofamine/oxide/MainActivity;

    invoke-virtual {v0, p1}, Lcom/dofamine/oxide/MainActivity;->lambda$showNonRoot$5$com-dofamine-oxide-MainActivity(Landroid/view/View;)V

    return-void
.end method

###### Class com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda79 (com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda79)
.class public final synthetic Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda79;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/MainActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/MainActivity;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda79;->f$0:Lcom/dofamine/oxide/MainActivity;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda79;->f$0:Lcom/dofamine/oxide/MainActivity;

    invoke-virtual {v0, p1}, Lcom/dofamine/oxide/MainActivity;->lambda$showNonRoot$6$com-dofamine-oxide-MainActivity(Landroid/view/View;)V

    return-void
.end method

###### Class com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda8 (com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda8)
.class public final synthetic Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda8;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/MainActivity;

.field public final synthetic f$1:[Ljava/lang/String;

.field public final synthetic f$2:I


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/MainActivity;[Ljava/lang/String;I)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda8;->f$0:Lcom/dofamine/oxide/MainActivity;

    iput-object p2, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda8;->f$1:[Ljava/lang/String;

    iput p3, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda8;->f$2:I

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda8;->f$0:Lcom/dofamine/oxide/MainActivity;

    iget-object v1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda8;->f$1:[Ljava/lang/String;

    iget v2, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda8;->f$2:I

    invoke-virtual {v0, v1, v2, p1}, Lcom/dofamine/oxide/MainActivity;->lambda$showSettings$3$com-dofamine-oxide-MainActivity([Ljava/lang/String;ILandroid/view/View;)V

    return-void
.end method

###### Class com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda80 (com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda80)
.class public final synthetic Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda80;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/MainActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/MainActivity;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda80;->f$0:Lcom/dofamine/oxide/MainActivity;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda80;->f$0:Lcom/dofamine/oxide/MainActivity;

    invoke-virtual {v0, p1}, Lcom/dofamine/oxide/MainActivity;->lambda$showNonRoot$7$com-dofamine-oxide-MainActivity(Landroid/view/View;)V

    return-void
.end method

###### Class com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda81 (com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda81)
.class public final synthetic Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda81;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/MainActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/MainActivity;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda81;->f$0:Lcom/dofamine/oxide/MainActivity;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda81;->f$0:Lcom/dofamine/oxide/MainActivity;

    invoke-virtual {v0, p1}, Lcom/dofamine/oxide/MainActivity;->lambda$showNonRoot$8$com-dofamine-oxide-MainActivity(Landroid/view/View;)V

    return-void
.end method

###### Class com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda82 (com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda82)
.class public final synthetic Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda82;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/MainActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/MainActivity;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda82;->f$0:Lcom/dofamine/oxide/MainActivity;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda82;->f$0:Lcom/dofamine/oxide/MainActivity;

    invoke-virtual {v0, p1}, Lcom/dofamine/oxide/MainActivity;->lambda$showNonRoot$9$com-dofamine-oxide-MainActivity(Landroid/view/View;)V

    return-void
.end method

###### Class com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda83 (com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda83)
.class public final synthetic Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda83;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/dofamine/oxide/MainActivity$Job;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/MainActivity;

.field public final synthetic f$1:Z


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/MainActivity;Z)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda83;->f$0:Lcom/dofamine/oxide/MainActivity;

    iput-boolean p2, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda83;->f$1:Z

    return-void
.end method


# virtual methods
.method public final execute()Ljava/lang/String;
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda83;->f$0:Lcom/dofamine/oxide/MainActivity;

    iget-boolean v1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda83;->f$1:Z

    invoke-virtual {v0, v1}, Lcom/dofamine/oxide/MainActivity;->lambda$showDeviceIdReset$1$com-dofamine-oxide-MainActivity(Z)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda84 (com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda84)
.class public final synthetic Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda84;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/Comparator;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/MainActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/MainActivity;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda84;->f$0:Lcom/dofamine/oxide/MainActivity;

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda84;->f$0:Lcom/dofamine/oxide/MainActivity;

    check-cast p1, Landroid/content/pm/ApplicationInfo;

    check-cast p2, Landroid/content/pm/ApplicationInfo;

    invoke-virtual {v0, p1, p2}, Lcom/dofamine/oxide/MainActivity;->lambda$showInstalledImports$0$com-dofamine-oxide-MainActivity(Landroid/content/pm/ApplicationInfo;Landroid/content/pm/ApplicationInfo;)I

    move-result p1

    return p1
.end method

###### Class com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda85 (com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda85)
.class public final synthetic Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda85;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnMultiChoiceClickListener;


# instance fields
.field public final synthetic f$0:[Z


# direct methods
.method public synthetic constructor <init>([Z)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda85;->f$0:[Z

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;IZ)V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda85;->f$0:[Z

    invoke-static {v0, p1, p2, p3}, Lcom/dofamine/oxide/MainActivity;->lambda$showInstalledImports$1([ZLandroid/content/DialogInterface;IZ)V

    return-void
.end method

###### Class com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda86 (com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda86)
.class public final synthetic Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda86;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/MainActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/MainActivity;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda86;->f$0:Lcom/dofamine/oxide/MainActivity;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda86;->f$0:Lcom/dofamine/oxide/MainActivity;

    invoke-virtual {v0, p1, p2}, Lcom/dofamine/oxide/MainActivity;->lambda$showInstalledImports$2$com-dofamine-oxide-MainActivity(Landroid/content/DialogInterface;I)V

    return-void
.end method

###### Class com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda87 (com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda87)
.class public final synthetic Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda87;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnShowListener;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/MainActivity;

.field public final synthetic f$1:Landroid/app/AlertDialog;

.field public final synthetic f$2:[Z

.field public final synthetic f$3:Ljava/util/ArrayList;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/MainActivity;Landroid/app/AlertDialog;[ZLjava/util/ArrayList;)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda87;->f$0:Lcom/dofamine/oxide/MainActivity;

    iput-object p2, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda87;->f$1:Landroid/app/AlertDialog;

    iput-object p3, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda87;->f$2:[Z

    iput-object p4, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda87;->f$3:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public final onShow(Landroid/content/DialogInterface;)V
    .registers 6

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda87;->f$0:Lcom/dofamine/oxide/MainActivity;

    iget-object v1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda87;->f$1:Landroid/app/AlertDialog;

    iget-object v2, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda87;->f$2:[Z

    iget-object v3, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda87;->f$3:Ljava/util/ArrayList;

    invoke-virtual {v0, v1, v2, v3, p1}, Lcom/dofamine/oxide/MainActivity;->lambda$showInstalledImports$3$com-dofamine-oxide-MainActivity(Landroid/app/AlertDialog;[ZLjava/util/ArrayList;Landroid/content/DialogInterface;)V

    return-void
.end method

###### Class com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda88 (com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda88)
.class public final synthetic Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda88;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnShowListener;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/MainActivity;

.field public final synthetic f$1:Landroid/app/AlertDialog;

.field public final synthetic f$2:Landroid/widget/EditText;

.field public final synthetic f$3:Landroid/widget/TextView;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/MainActivity;Landroid/app/AlertDialog;Landroid/widget/EditText;Landroid/widget/TextView;)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda88;->f$0:Lcom/dofamine/oxide/MainActivity;

    iput-object p2, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda88;->f$1:Landroid/app/AlertDialog;

    iput-object p3, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda88;->f$2:Landroid/widget/EditText;

    iput-object p4, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda88;->f$3:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public final onShow(Landroid/content/DialogInterface;)V
    .registers 6

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda88;->f$0:Lcom/dofamine/oxide/MainActivity;

    iget-object v1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda88;->f$1:Landroid/app/AlertDialog;

    iget-object v2, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda88;->f$2:Landroid/widget/EditText;

    iget-object v3, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda88;->f$3:Landroid/widget/TextView;

    invoke-virtual {v0, v1, v2, v3, p1}, Lcom/dofamine/oxide/MainActivity;->lambda$showVipActivation$0$com-dofamine-oxide-MainActivity(Landroid/app/AlertDialog;Landroid/widget/EditText;Landroid/widget/TextView;Landroid/content/DialogInterface;)V

    return-void
.end method

###### Class com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda89 (com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda89)
.class public final synthetic Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda89;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/dofamine/oxide/CompanionPanels$Command;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/MainActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/MainActivity;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda89;->f$0:Lcom/dofamine/oxide/MainActivity;

    return-void
.end method


# virtual methods
.method public final run(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda89;->f$0:Lcom/dofamine/oxide/MainActivity;

    invoke-static {v0, p1}, Lcom/dofamine/oxide/MainActivity;->$r8$lambda$X0X_RXswYJOL1LDxmusfLC4HKok(Lcom/dofamine/oxide/MainActivity;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

###### Class com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda9 (com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda9)
.class public final synthetic Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda9;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/MainActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/MainActivity;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda9;->f$0:Lcom/dofamine/oxide/MainActivity;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda9;->f$0:Lcom/dofamine/oxide/MainActivity;

    invoke-virtual {v0, p1}, Lcom/dofamine/oxide/MainActivity;->lambda$showSettings$5$com-dofamine-oxide-MainActivity(Landroid/view/View;)V

    return-void
.end method

###### Class com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda91 (com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda91)
.class public final synthetic Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda91;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/MainActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/MainActivity;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda91;->f$0:Lcom/dofamine/oxide/MainActivity;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda91;->f$0:Lcom/dofamine/oxide/MainActivity;

    invoke-virtual {v0}, Lcom/dofamine/oxide/MainActivity;->lambda$onResume$0$com-dofamine-oxide-MainActivity()V

    return-void
.end method

###### Class com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda92 (com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda92)
.class public final synthetic Lcom/dofamine/oxide/MainActivity$$ExternalSyntheticLambda92;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/dofamine/oxide/MainActivity$Job;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final execute()Ljava/lang/String;
    .registers 2

    .line 0
    invoke-static {}, Lcom/dofamine/oxide/UnifiedBridge;->discord()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
