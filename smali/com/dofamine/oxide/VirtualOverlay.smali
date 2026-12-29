###### Class com.dofamine.oxide.VirtualOverlay (com.dofamine.oxide.VirtualOverlay)
.class final Lcom/dofamine/oxide/VirtualOverlay;
.super Ljava/lang/Object;
.source "VirtualOverlay.java"


# static fields
.field private static final VISIBILITY:Lcom/dofamine/oxide/OverlayVisibilityPolicy;

.field private static volatile current:Lcom/dofamine/oxide/VirtualOverlay;


# instance fields
.field private attachAttempts:I

.field private attached:Z

.field private climb:Landroid/widget/TextView;

.field private closed:Z

.field private final context:Landroid/content/Context;

.field private volatile failure:Ljava/lang/Exception;

.field private flying:Z

.field private freecam:Landroid/widget/TextView;

.field private fullVisuals:Z

.field private final gameActivity:Landroid/app/Activity;

.field private final gameOrigin:[I

.field private final handler:Landroid/os/Handler;

.field private final inputBounds:[I

.field private inputParams:Landroid/view/WindowManager$LayoutParams;

.field private inputView:Landroid/view/View;

.field private lastLookX:F

.field private lastLookY:F

.field private lookId:I

.field private lookX:F

.field private lookY:F

.field private manager:Landroid/view/WindowManager;

.field private menuOpen:Z

.field private moveId:I

.field private moveStartX:F

.field private moveStartY:F

.field private moveX:F

.field private moveY:F

.field private opener:Landroid/widget/ImageButton;

.field private openerX:I

.field private openerY:I

.field private params:Landroid/view/WindowManager$LayoutParams;

.field private pointerDown:Z

.field private final ready:Ljava/util/concurrent/CountDownLatch;

.field private screenHeight:I

.field private screenWidth:I

.field private final stop:Ljava/io/File;

.field private volatile surface:Landroid/view/Surface;

.field private final sync:Ljava/lang/Runnable;

.field private teleport:Landroid/widget/TextView;

.field private touchable:Z

.field private view:Landroid/view/TextureView;

.field private visualAlpha:F


# direct methods
.method public static synthetic $r8$lambda$vog5L3OeC54MzOSs-WRizqUNuPQ(Lcom/dofamine/oxide/VirtualOverlay;)V
    .registers 1

    invoke-direct {p0}, Lcom/dofamine/oxide/VirtualOverlay;->show()V

    return-void
.end method

.method public static synthetic $r8$lambda$vueOTySRmncShjHdmF9A2PgJFJs(Lcom/dofamine/oxide/VirtualOverlay;)V
    .registers 1

    invoke-direct {p0}, Lcom/dofamine/oxide/VirtualOverlay;->remove()V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 24
    new-instance v0, Lcom/dofamine/oxide/OverlayVisibilityPolicy;

    invoke-direct {v0}, Lcom/dofamine/oxide/OverlayVisibilityPolicy;-><init>()V

    sput-object v0, Lcom/dofamine/oxide/VirtualOverlay;->VISIBILITY:Lcom/dofamine/oxide/OverlayVisibilityPolicy;

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Ljava/io/File;)V
    .registers 4

    .line 96
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lcom/dofamine/oxide/VirtualOverlay;-><init>(Landroid/content/Context;Ljava/io/File;Landroid/app/Activity;)V

    .line 97
    return-void
.end method

.method constructor <init>(Landroid/content/Context;Ljava/io/File;Landroid/app/Activity;)V
    .registers 6

    .line 98
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    const/4 v0, 0x2

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/dofamine/oxide/VirtualOverlay;->gameOrigin:[I

    .line 46
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/dofamine/oxide/VirtualOverlay;->handler:Landroid/os/Handler;

    .line 47
    new-instance v0, Ljava/util/concurrent/CountDownLatch;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    iput-object v0, p0, Lcom/dofamine/oxide/VirtualOverlay;->ready:Ljava/util/concurrent/CountDownLatch;

    .line 52
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/dofamine/oxide/VirtualOverlay;->visualAlpha:F

    .line 55
    const/4 v0, 0x4

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/dofamine/oxide/VirtualOverlay;->inputBounds:[I

    .line 59
    const/4 v0, -0x1

    iput v0, p0, Lcom/dofamine/oxide/VirtualOverlay;->moveId:I

    iput v0, p0, Lcom/dofamine/oxide/VirtualOverlay;->lookId:I

    .line 61
    iput v0, p0, Lcom/dofamine/oxide/VirtualOverlay;->openerX:I

    iput v0, p0, Lcom/dofamine/oxide/VirtualOverlay;->openerY:I

    .line 66
    new-instance v0, Lcom/dofamine/oxide/VirtualOverlay$1;

    invoke-direct {v0, p0}, Lcom/dofamine/oxide/VirtualOverlay$1;-><init>(Lcom/dofamine/oxide/VirtualOverlay;)V

    iput-object v0, p0, Lcom/dofamine/oxide/VirtualOverlay;->sync:Ljava/lang/Runnable;

    .line 99
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/dofamine/oxide/VirtualOverlay;->context:Landroid/content/Context;

    sput-object p0, Lcom/dofamine/oxide/VirtualOverlay;->current:Lcom/dofamine/oxide/VirtualOverlay;

    .line 100
    iput-object p3, p0, Lcom/dofamine/oxide/VirtualOverlay;->gameActivity:Landroid/app/Activity;

    .line 101
    iput-object p2, p0, Lcom/dofamine/oxide/VirtualOverlay;->stop:Ljava/io/File;

    .line 102
    return-void
.end method

.method static synthetic access$000(Lcom/dofamine/oxide/VirtualOverlay;)Z
    .registers 1

    .line 23
    iget-boolean p0, p0, Lcom/dofamine/oxide/VirtualOverlay;->closed:Z

    return p0
.end method

.method static synthetic access$100(Lcom/dofamine/oxide/VirtualOverlay;)Z
    .registers 1

    .line 23
    iget-boolean p0, p0, Lcom/dofamine/oxide/VirtualOverlay;->attached:Z

    return p0
.end method

.method static synthetic access$1002(Lcom/dofamine/oxide/VirtualOverlay;Z)Z
    .registers 2

    .line 23
    iput-boolean p1, p0, Lcom/dofamine/oxide/VirtualOverlay;->fullVisuals:Z

    return p1
.end method

.method static synthetic access$1100(Lcom/dofamine/oxide/VirtualOverlay;ZZ)V
    .registers 3

    .line 23
    invoke-direct {p0, p1, p2}, Lcom/dofamine/oxide/VirtualOverlay;->syncInput(ZZ)V

    return-void
.end method

.method static synthetic access$1200(Lcom/dofamine/oxide/VirtualOverlay;)Landroid/widget/ImageButton;
    .registers 1

    .line 23
    iget-object p0, p0, Lcom/dofamine/oxide/VirtualOverlay;->opener:Landroid/widget/ImageButton;

    return-object p0
.end method

.method static synthetic access$1300(Lcom/dofamine/oxide/VirtualOverlay;)V
    .registers 1

    .line 23
    invoke-direct {p0}, Lcom/dofamine/oxide/VirtualOverlay;->addOpener()V

    return-void
.end method

.method static synthetic access$1400(Lcom/dofamine/oxide/VirtualOverlay;)Landroid/widget/TextView;
    .registers 1

    .line 23
    iget-object p0, p0, Lcom/dofamine/oxide/VirtualOverlay;->freecam:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$1500(Lcom/dofamine/oxide/VirtualOverlay;)V
    .registers 1

    .line 23
    invoke-direct {p0}, Lcom/dofamine/oxide/VirtualOverlay;->addFreecam()V

    return-void
.end method

.method static synthetic access$1600(Lcom/dofamine/oxide/VirtualOverlay;)V
    .registers 1

    .line 23
    invoke-direct {p0}, Lcom/dofamine/oxide/VirtualOverlay;->removeFreecam()V

    return-void
.end method

.method static synthetic access$1700(Lcom/dofamine/oxide/VirtualOverlay;)Landroid/widget/TextView;
    .registers 1

    .line 23
    iget-object p0, p0, Lcom/dofamine/oxide/VirtualOverlay;->climb:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$1702(Lcom/dofamine/oxide/VirtualOverlay;Landroid/widget/TextView;)Landroid/widget/TextView;
    .registers 2

    .line 23
    iput-object p1, p0, Lcom/dofamine/oxide/VirtualOverlay;->climb:Landroid/widget/TextView;

    return-object p1
.end method

.method static synthetic access$1800(Lcom/dofamine/oxide/VirtualOverlay;Ljava/lang/String;II)Landroid/widget/TextView;
    .registers 4

    .line 23
    invoke-direct {p0, p1, p2, p3}, Lcom/dofamine/oxide/VirtualOverlay;->addAction(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1900(Lcom/dofamine/oxide/VirtualOverlay;)Landroid/view/WindowManager;
    .registers 1

    .line 23
    iget-object p0, p0, Lcom/dofamine/oxide/VirtualOverlay;->manager:Landroid/view/WindowManager;

    return-object p0
.end method

.method static synthetic access$200()Lcom/dofamine/oxide/OverlayVisibilityPolicy;
    .registers 1

    .line 23
    sget-object v0, Lcom/dofamine/oxide/VirtualOverlay;->VISIBILITY:Lcom/dofamine/oxide/OverlayVisibilityPolicy;

    return-object v0
.end method

.method static synthetic access$2000(Lcom/dofamine/oxide/VirtualOverlay;)Landroid/widget/TextView;
    .registers 1

    .line 23
    iget-object p0, p0, Lcom/dofamine/oxide/VirtualOverlay;->teleport:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$2002(Lcom/dofamine/oxide/VirtualOverlay;Landroid/widget/TextView;)Landroid/widget/TextView;
    .registers 2

    .line 23
    iput-object p1, p0, Lcom/dofamine/oxide/VirtualOverlay;->teleport:Landroid/widget/TextView;

    return-object p1
.end method

.method static synthetic access$2102(Lcom/dofamine/oxide/VirtualOverlay;Landroid/view/Surface;)Landroid/view/Surface;
    .registers 2

    .line 23
    iput-object p1, p0, Lcom/dofamine/oxide/VirtualOverlay;->surface:Landroid/view/Surface;

    return-object p1
.end method

.method static synthetic access$2200(Lcom/dofamine/oxide/VirtualOverlay;)Ljava/util/concurrent/CountDownLatch;
    .registers 1

    .line 23
    iget-object p0, p0, Lcom/dofamine/oxide/VirtualOverlay;->ready:Ljava/util/concurrent/CountDownLatch;

    return-object p0
.end method

.method static synthetic access$2300(Lcom/dofamine/oxide/VirtualOverlay;)V
    .registers 1

    .line 23
    invoke-direct {p0}, Lcom/dofamine/oxide/VirtualOverlay;->stopAndClose()V

    return-void
.end method

.method static synthetic access$2400(Lcom/dofamine/oxide/VirtualOverlay;)I
    .registers 1

    .line 23
    iget p0, p0, Lcom/dofamine/oxide/VirtualOverlay;->screenWidth:I

    return p0
.end method

.method static synthetic access$2500(II)I
    .registers 2

    .line 23
    invoke-static {p0, p1}, Lcom/dofamine/oxide/VirtualOverlay;->clamp(II)I

    move-result p0

    return p0
.end method

.method static synthetic access$2600(Lcom/dofamine/oxide/VirtualOverlay;)I
    .registers 1

    .line 23
    iget p0, p0, Lcom/dofamine/oxide/VirtualOverlay;->screenHeight:I

    return p0
.end method

.method static synthetic access$2700(Lcom/dofamine/oxide/VirtualOverlay;)Landroid/content/Context;
    .registers 1

    .line 23
    iget-object p0, p0, Lcom/dofamine/oxide/VirtualOverlay;->context:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$2802(Lcom/dofamine/oxide/VirtualOverlay;I)I
    .registers 2

    .line 23
    iput p1, p0, Lcom/dofamine/oxide/VirtualOverlay;->openerX:I

    return p1
.end method

.method static synthetic access$2902(Lcom/dofamine/oxide/VirtualOverlay;I)I
    .registers 2

    .line 23
    iput p1, p0, Lcom/dofamine/oxide/VirtualOverlay;->openerY:I

    return p1
.end method

.method static synthetic access$300(Lcom/dofamine/oxide/VirtualOverlay;)V
    .registers 1

    .line 23
    invoke-direct {p0}, Lcom/dofamine/oxide/VirtualOverlay;->refreshNotification()V

    return-void
.end method

.method static synthetic access$400(Lcom/dofamine/oxide/VirtualOverlay;)V
    .registers 1

    .line 23
    invoke-direct {p0}, Lcom/dofamine/oxide/VirtualOverlay;->applyWindowVisibility()V

    return-void
.end method

.method static synthetic access$500(Lcom/dofamine/oxide/VirtualOverlay;Ljava/lang/Throwable;)V
    .registers 2

    .line 23
    invoke-direct {p0, p1}, Lcom/dofamine/oxide/VirtualOverlay;->failAndClose(Ljava/lang/Throwable;)V

    return-void
.end method

.method static synthetic access$600(Lcom/dofamine/oxide/VirtualOverlay;)Landroid/os/Handler;
    .registers 1

    .line 23
    iget-object p0, p0, Lcom/dofamine/oxide/VirtualOverlay;->handler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$700(Lcom/dofamine/oxide/VirtualOverlay;)Z
    .registers 1

    .line 23
    iget-boolean p0, p0, Lcom/dofamine/oxide/VirtualOverlay;->flying:Z

    return p0
.end method

.method static synthetic access$702(Lcom/dofamine/oxide/VirtualOverlay;Z)Z
    .registers 2

    .line 23
    iput-boolean p1, p0, Lcom/dofamine/oxide/VirtualOverlay;->flying:Z

    return p1
.end method

.method static synthetic access$800(Lcom/dofamine/oxide/VirtualOverlay;)V
    .registers 1

    .line 23
    invoke-direct {p0}, Lcom/dofamine/oxide/VirtualOverlay;->resetFlight()V

    return-void
.end method

.method static synthetic access$902(Lcom/dofamine/oxide/VirtualOverlay;Z)Z
    .registers 2

    .line 23
    iput-boolean p1, p0, Lcom/dofamine/oxide/VirtualOverlay;->menuOpen:Z

    return p1
.end method

.method private addAction(Ljava/lang/String;II)Landroid/widget/TextView;
    .registers 12

    .line 219
    new-instance v5, Landroid/widget/TextView;

    iget-object v0, p0, Lcom/dofamine/oxide/VirtualOverlay;->context:Landroid/content/Context;

    invoke-direct {v5, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v5, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v0, -0xd1201

    invoke-virtual {v5, v0}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v0, 0x41400000    # 12.0f

    invoke-virtual {v5, v0}, Landroid/widget/TextView;->setTextSize(F)V

    sget-object v0, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v5, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/16 v0, 0x11

    invoke-virtual {v5, v0}, Landroid/widget/TextView;->setGravity(I)V

    .line 220
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const v1, -0x11e6e8dc

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v1, 0x41900000    # 18.0f

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const v1, -0x657f0b

    const/4 v2, 0x2

    invoke-virtual {v0, v2, v1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v5, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 221
    iget v0, p0, Lcom/dofamine/oxide/VirtualOverlay;->screenWidth:I

    int-to-float v0, v0

    const/high16 v1, 0x42800000    # 64.0f

    mul-float/2addr v0, v1

    const/high16 v1, 0x44f00000    # 1920.0f

    div-float/2addr v0, v1

    const/high16 v1, 0x42a00000    # 80.0f

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const/high16 v1, 0x42600000    # 56.0f

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v4

    .line 222
    const/16 v0, 0x20

    invoke-direct {p0, v4, v4, v0}, Lcom/dofamine/oxide/VirtualOverlay;->window(III)Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    .line 223
    iget-object v1, p0, Lcom/dofamine/oxide/VirtualOverlay;->context:Landroid/content/Context;

    const-string v3, "overlay-positions"

    const/4 v6, 0x0

    invoke-virtual {v1, v3, v6}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v6

    .line 224
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "x"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iget v3, p0, Lcom/dofamine/oxide/VirtualOverlay;->screenWidth:I

    mul-int/lit8 v7, v4, 0x2

    sub-int/2addr v3, v7

    invoke-interface {v6, v1, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    iget v3, p0, Lcom/dofamine/oxide/VirtualOverlay;->screenWidth:I

    sub-int/2addr v3, v4

    invoke-static {v1, v3}, Lcom/dofamine/oxide/VirtualOverlay;->clamp(II)I

    move-result v1

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "y"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    mul-int/2addr p3, v2

    add-int/2addr p3, v2

    mul-int/2addr p3, v4

    invoke-interface {v6, v1, p3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p3

    iget v1, p0, Lcom/dofamine/oxide/VirtualOverlay;->screenHeight:I

    sub-int/2addr v1, v4

    invoke-static {p3, v1}, Lcom/dofamine/oxide/VirtualOverlay;->clamp(II)I

    move-result p3

    iput p3, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 225
    move-object v2, v0

    new-instance v0, Lcom/dofamine/oxide/VirtualOverlay$3;

    move-object v1, p0

    move-object v7, p1

    move v3, p2

    invoke-direct/range {v0 .. v7}, Lcom/dofamine/oxide/VirtualOverlay$3;-><init>(Lcom/dofamine/oxide/VirtualOverlay;Landroid/view/WindowManager$LayoutParams;IILandroid/widget/TextView;Landroid/content/SharedPreferences;Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Landroid/widget/TextView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 243
    iget-object p1, v1, Lcom/dofamine/oxide/VirtualOverlay;->manager:Landroid/view/WindowManager;

    invoke-interface {p1, v5, v2}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v5
.end method

.method private addFreecam()V
    .registers 3

    .line 217
    const-string v0, "FC"

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1, v1}, Lcom/dofamine/oxide/VirtualOverlay;->addAction(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/dofamine/oxide/VirtualOverlay;->freecam:Landroid/widget/TextView;

    return-void
.end method

.method private addOpener()V
    .registers 9

    .line 281
    new-instance v3, Landroid/widget/ImageButton;

    iget-object v0, p0, Lcom/dofamine/oxide/VirtualOverlay;->context:Landroid/content/Context;

    invoke-direct {v3, v0}, Landroid/widget/ImageButton;-><init>(Landroid/content/Context;)V

    .line 282
    const-string v0, "Dofamine"

    invoke-virtual {v3, v0}, Landroid/widget/ImageButton;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 283
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 284
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 285
    const v2, -0xeeeeef

    invoke-virtual {v0, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 286
    const/4 v2, 0x0

    invoke-virtual {v3, v2}, Landroid/widget/ImageButton;->setBackgroundTintList(Landroid/content/res/ColorStateList;)V

    .line 287
    invoke-virtual {v3, v0}, Landroid/widget/ImageButton;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 288
    invoke-virtual {v3, v2}, Landroid/widget/ImageButton;->setImageTintList(Landroid/content/res/ColorStateList;)V

    .line 289
    const/16 v0, 0xff

    invoke-virtual {v3, v0}, Landroid/widget/ImageButton;->setImageAlpha(I)V

    .line 290
    const/high16 v4, 0x3f800000    # 1.0f

    invoke-virtual {v3, v4}, Landroid/widget/ImageButton;->setAlpha(F)V

    .line 291
    invoke-virtual {v3, v2}, Landroid/widget/ImageButton;->setStateListAnimator(Landroid/animation/StateListAnimator;)V

    .line 292
    const/4 v5, 0x0

    invoke-virtual {v3, v5}, Landroid/widget/ImageButton;->setHapticFeedbackEnabled(Z)V

    .line 293
    invoke-virtual {v3, v1}, Landroid/widget/ImageButton;->setClipToOutline(Z)V

    .line 294
    invoke-virtual {v3, v5, v5, v5, v5}, Landroid/widget/ImageButton;->setPadding(IIII)V

    .line 295
    sget-object v0, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v3, v0}, Landroid/widget/ImageButton;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 296
    :try_start_41
    iget-object v0, p0, Lcom/dofamine/oxide/VirtualOverlay;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    const-string v1, "dofamine_logo.png"

    invoke-virtual {v0, v1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v1
    :try_end_4d
    .catch Ljava/io/IOException; {:try_start_41 .. :try_end_4d} :catch_67

    .line 297
    :try_start_4d
    invoke-static {v1, v2}, Landroid/graphics/drawable/Drawable;->createFromStream(Ljava/io/InputStream;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/widget/ImageButton;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
    :try_end_54
    .catchall {:try_start_4d .. :try_end_54} :catchall_5a

    .line 298
    if-eqz v1, :cond_6e

    :try_start_56
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_59
    .catch Ljava/io/IOException; {:try_start_56 .. :try_end_59} :catch_67

    goto :goto_6e

    .line 296
    :catchall_5a
    move-exception v0

    move-object v2, v0

    if-eqz v1, :cond_66

    :try_start_5e
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_61
    .catchall {:try_start_5e .. :try_end_61} :catchall_62

    goto :goto_66

    :catchall_62
    move-exception v0

    :try_start_63
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_66
    :goto_66
    throw v2
    :try_end_67
    .catch Ljava/io/IOException; {:try_start_63 .. :try_end_67} :catch_67

    .line 298
    :catch_67
    move-exception v0

    const v0, 0x1080057

    invoke-virtual {v3, v0}, Landroid/widget/ImageButton;->setImageResource(I)V

    .line 299
    :cond_6e
    :goto_6e
    new-instance v0, Lcom/dofamine/oxide/VirtualOverlay$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Lcom/dofamine/oxide/VirtualOverlay$$ExternalSyntheticLambda2;-><init>()V

    invoke-virtual {v3, v0}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 300
    iget v0, p0, Lcom/dofamine/oxide/VirtualOverlay;->screenWidth:I

    int-to-float v0, v0

    const/high16 v1, 0x42a00000    # 80.0f

    mul-float/2addr v0, v1

    const/high16 v1, 0x44f00000    # 1920.0f

    div-float/2addr v0, v1

    const/high16 v1, 0x42e00000    # 112.0f

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const/high16 v1, 0x42900000    # 72.0f

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 301
    const/16 v1, 0x20

    invoke-direct {p0, v0, v0, v1}, Lcom/dofamine/oxide/VirtualOverlay;->window(III)Landroid/view/WindowManager$LayoutParams;

    move-result-object v2

    .line 302
    iput v4, v2, Landroid/view/WindowManager$LayoutParams;->alpha:F

    .line 303
    iget v1, p0, Lcom/dofamine/oxide/VirtualOverlay;->openerX:I

    const-string v4, "overlay-positions"

    if-gez v1, :cond_ac

    iget-object v1, p0, Lcom/dofamine/oxide/VirtualOverlay;->context:Landroid/content/Context;

    invoke-virtual {v1, v4, v5}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    div-int/lit8 v6, v0, 0x4

    const-string v7, "open_x"

    invoke-interface {v1, v7, v6}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    goto :goto_ae

    :cond_ac
    iget v1, p0, Lcom/dofamine/oxide/VirtualOverlay;->openerX:I

    :goto_ae
    iget v6, p0, Lcom/dofamine/oxide/VirtualOverlay;->screenWidth:I

    sub-int/2addr v6, v0

    invoke-static {v1, v6}, Lcom/dofamine/oxide/VirtualOverlay;->clamp(II)I

    move-result v1

    iput v1, v2, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 304
    iget v1, p0, Lcom/dofamine/oxide/VirtualOverlay;->openerY:I

    if-gez v1, :cond_c8

    iget-object v1, p0, Lcom/dofamine/oxide/VirtualOverlay;->context:Landroid/content/Context;

    invoke-virtual {v1, v4, v5}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v4, "open_y"

    invoke-interface {v1, v4, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    goto :goto_ca

    :cond_c8
    iget v1, p0, Lcom/dofamine/oxide/VirtualOverlay;->openerY:I

    :goto_ca
    iget v4, p0, Lcom/dofamine/oxide/VirtualOverlay;->screenHeight:I

    sub-int/2addr v4, v0

    invoke-static {v1, v4}, Lcom/dofamine/oxide/VirtualOverlay;->clamp(II)I

    move-result v1

    iput v1, v2, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 305
    iget-object v1, p0, Lcom/dofamine/oxide/VirtualOverlay;->context:Landroid/content/Context;

    invoke-static {v1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v4

    .line 306
    move v5, v0

    new-instance v0, Lcom/dofamine/oxide/VirtualOverlay$4;

    move-object v1, p0

    invoke-direct/range {v0 .. v5}, Lcom/dofamine/oxide/VirtualOverlay$4;-><init>(Lcom/dofamine/oxide/VirtualOverlay;Landroid/view/WindowManager$LayoutParams;Landroid/widget/ImageButton;II)V

    invoke-virtual {v3, v0}, Landroid/widget/ImageButton;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 335
    iget-object v0, v1, Lcom/dofamine/oxide/VirtualOverlay;->manager:Landroid/view/WindowManager;

    invoke-interface {v0, v3, v2}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 336
    iput-object v3, v1, Lcom/dofamine/oxide/VirtualOverlay;->opener:Landroid/widget/ImageButton;

    .line 337
    return-void
.end method

.method private applyWindowVisibility()V
    .registers 12

    .line 32
    sget-object v0, Lcom/dofamine/oxide/VirtualOverlay;->VISIBILITY:Lcom/dofamine/oxide/OverlayVisibilityPolicy;

    invoke-virtual {v0}, Lcom/dofamine/oxide/OverlayVisibilityPolicy;->hidden()Z

    move-result v0

    invoke-static {v0}, Lcom/dofamine/oxide/LicenseBridge;->virtualSuspend(Z)V

    .line 33
    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_10

    invoke-static {v1, v2}, Lcom/dofamine/oxide/LicenseBridge;->virtualAction(IZ)V

    .line 34
    :cond_10
    if-eqz v0, :cond_2a

    iget-object v3, p0, Lcom/dofamine/oxide/VirtualOverlay;->params:Landroid/view/WindowManager$LayoutParams;

    if-eqz v3, :cond_2a

    iget-object v3, p0, Lcom/dofamine/oxide/VirtualOverlay;->view:Landroid/view/TextureView;

    if-eqz v3, :cond_2a

    iget v4, p0, Lcom/dofamine/oxide/VirtualOverlay;->screenWidth:I

    iget v5, p0, Lcom/dofamine/oxide/VirtualOverlay;->screenHeight:I

    const/4 v9, 0x1

    const/4 v10, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-static/range {v4 .. v10}, Lcom/dofamine/oxide/VirtualOverlayLayout;->render(IIZZZZ[I)Lcom/dofamine/oxide/VirtualOverlayLayout;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/dofamine/oxide/VirtualOverlay;->placeRender(Lcom/dofamine/oxide/VirtualOverlayLayout;)V

    .line 35
    :cond_2a
    const/4 v3, 0x0

    if-eqz v0, :cond_42

    iget-boolean v4, p0, Lcom/dofamine/oxide/VirtualOverlay;->touchable:Z

    if-eqz v4, :cond_42

    iget-object v4, p0, Lcom/dofamine/oxide/VirtualOverlay;->manager:Landroid/view/WindowManager;

    iget-object v5, p0, Lcom/dofamine/oxide/VirtualOverlay;->inputView:Landroid/view/View;

    invoke-interface {v4, v5}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V

    iput-boolean v2, p0, Lcom/dofamine/oxide/VirtualOverlay;->touchable:Z

    iput-boolean v2, p0, Lcom/dofamine/oxide/VirtualOverlay;->pointerDown:Z

    invoke-static {v3, v3, v2}, Lcom/dofamine/oxide/LicenseBridge;->virtualPointer(FFZ)V

    invoke-direct {p0}, Lcom/dofamine/oxide/VirtualOverlay;->resetFlight()V

    .line 36
    :cond_42
    const/4 v4, 0x4

    new-array v5, v4, [Landroid/view/View;

    iget-object v6, p0, Lcom/dofamine/oxide/VirtualOverlay;->opener:Landroid/widget/ImageButton;

    aput-object v6, v5, v2

    iget-object v6, p0, Lcom/dofamine/oxide/VirtualOverlay;->freecam:Landroid/widget/TextView;

    aput-object v6, v5, v1

    const/4 v1, 0x2

    iget-object v6, p0, Lcom/dofamine/oxide/VirtualOverlay;->climb:Landroid/widget/TextView;

    aput-object v6, v5, v1

    const/4 v1, 0x3

    iget-object v6, p0, Lcom/dofamine/oxide/VirtualOverlay;->teleport:Landroid/widget/TextView;

    aput-object v6, v5, v1

    :goto_57
    if-ge v2, v4, :cond_88

    aget-object v1, v5, v2

    if-eqz v1, :cond_85

    .line 37
    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v6

    check-cast v6, Landroid/view/WindowManager$LayoutParams;

    if-eqz v0, :cond_67

    move v7, v3

    goto :goto_69

    :cond_67
    const/high16 v7, 0x3f800000    # 1.0f

    :goto_69
    iget v8, v6, Landroid/view/WindowManager$LayoutParams;->flags:I

    if-eqz v0, :cond_70

    or-int/lit8 v8, v8, 0x10

    goto :goto_72

    :cond_70
    and-int/lit8 v8, v8, -0x11

    .line 38
    :goto_72
    iget v9, v6, Landroid/view/WindowManager$LayoutParams;->alpha:F

    cmpl-float v9, v9, v7

    if-nez v9, :cond_7c

    iget v9, v6, Landroid/view/WindowManager$LayoutParams;->flags:I

    if-eq v9, v8, :cond_85

    :cond_7c
    iput v7, v6, Landroid/view/WindowManager$LayoutParams;->alpha:F

    iput v8, v6, Landroid/view/WindowManager$LayoutParams;->flags:I

    iget-object v7, p0, Lcom/dofamine/oxide/VirtualOverlay;->manager:Landroid/view/WindowManager;

    invoke-interface {v7, v1, v6}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 36
    :cond_85
    add-int/lit8 v2, v2, 0x1

    goto :goto_57

    .line 40
    :cond_88
    return-void
.end method

.method private static clamp(II)I
    .registers 3

    .line 338
    const/4 v0, 0x0

    invoke-static {p0, p1}, Ljava/lang/Math;->min(II)I

    move-result p0

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method private detach(Landroid/view/View;)V
    .registers 4

    .line 353
    iget-object v0, p0, Lcom/dofamine/oxide/VirtualOverlay;->manager:Landroid/view/WindowManager;

    if-eqz v0, :cond_16

    if-nez p1, :cond_7

    goto :goto_16

    .line 354
    :cond_7
    :try_start_7
    iget-object v0, p0, Lcom/dofamine/oxide/VirtualOverlay;->manager:Landroid/view/WindowManager;

    invoke-interface {v0, p1}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
    :try_end_c
    .catch Ljava/lang/RuntimeException; {:try_start_7 .. :try_end_c} :catch_d

    goto :goto_15

    :catch_d
    move-exception p1

    const-string v0, "DofamineNonRoot"

    const-string v1, "Menu window already detached"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 355
    :goto_15
    return-void

    .line 353
    :cond_16
    :goto_16
    return-void
.end method

.method private failAndClose(Ljava/lang/Throwable;)V
    .registers 5

    .line 347
    const-string v0, "DofamineNonRoot"

    const-string v1, "Menu callback failed"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 348
    iget-object v0, p0, Lcom/dofamine/oxide/VirtualOverlay;->context:Landroid/content/Context;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "menu_failed:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/dofamine/oxide/StartupTrace;->mark(Landroid/content/Context;Ljava/lang/String;)V

    .line 349
    iget-object v0, p0, Lcom/dofamine/oxide/VirtualOverlay;->context:Landroid/content/Context;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Non Root: \u043c\u0435\u043d\u044e \u043e\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d\u043e ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "). \u0418\u0433\u0440\u0430 \u043c\u043e\u0436\u0435\u0442 \u043f\u0440\u043e\u0434\u043e\u043b\u0436\u0438\u0442\u044c \u0440\u0430\u0431\u043e\u0442\u0443."

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/dofamine/oxide/NonRootRuntime;->status(Landroid/content/Context;Ljava/lang/String;)V

    .line 350
    invoke-direct {p0}, Lcom/dofamine/oxide/VirtualOverlay;->stopAndClose()V

    .line 351
    return-void
.end method

.method private flightTouch(Landroid/view/MotionEvent;)Z
    .registers 9

    .line 254
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v1

    .line 255
    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v2

    .line 256
    const/4 v3, 0x1

    const/4 v4, -0x1

    if-eqz v0, :cond_9d

    const/4 v5, 0x5

    if-ne v0, v5, :cond_15

    goto/16 :goto_9d

    .line 260
    :cond_15
    const/4 v1, 0x2

    if-ne v0, v1, :cond_7e

    .line 261
    iget v0, p0, Lcom/dofamine/oxide/VirtualOverlay;->moveId:I

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    move-result v0

    iget v1, p0, Lcom/dofamine/oxide/VirtualOverlay;->lookId:I

    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    move-result v1

    .line 262
    if-ltz v0, :cond_5d

    .line 263
    iget-object v2, p0, Lcom/dofamine/oxide/VirtualOverlay;->context:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    const/high16 v4, 0x428c0000    # 70.0f

    mul-float/2addr v2, v4

    .line 264
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getX(I)F

    move-result v4

    iget v5, p0, Lcom/dofamine/oxide/VirtualOverlay;->moveStartX:F

    sub-float/2addr v4, v5

    div-float/2addr v4, v2

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-static {v5, v4}, Ljava/lang/Math;->min(FF)F

    move-result v4

    const/high16 v6, -0x40800000    # -1.0f

    invoke-static {v6, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    iput v4, p0, Lcom/dofamine/oxide/VirtualOverlay;->moveX:F

    .line 265
    iget v4, p0, Lcom/dofamine/oxide/VirtualOverlay;->moveStartY:F

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getY(I)F

    move-result v0

    sub-float/2addr v4, v0

    div-float/2addr v4, v2

    invoke-static {v5, v4}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-static {v6, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iput v0, p0, Lcom/dofamine/oxide/VirtualOverlay;->moveY:F

    .line 267
    :cond_5d
    if-ltz v1, :cond_7d

    .line 268
    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getX(I)F

    move-result v0

    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getY(I)F

    move-result p1

    .line 269
    iget v1, p0, Lcom/dofamine/oxide/VirtualOverlay;->lookX:F

    iget v2, p0, Lcom/dofamine/oxide/VirtualOverlay;->lastLookX:F

    sub-float v2, v0, v2

    add-float/2addr v1, v2

    iput v1, p0, Lcom/dofamine/oxide/VirtualOverlay;->lookX:F

    iget v1, p0, Lcom/dofamine/oxide/VirtualOverlay;->lookY:F

    iget v2, p0, Lcom/dofamine/oxide/VirtualOverlay;->lastLookY:F

    sub-float v2, p1, v2

    add-float/2addr v1, v2

    iput v1, p0, Lcom/dofamine/oxide/VirtualOverlay;->lookY:F

    iput v0, p0, Lcom/dofamine/oxide/VirtualOverlay;->lastLookX:F

    iput p1, p0, Lcom/dofamine/oxide/VirtualOverlay;->lastLookY:F

    .line 271
    :cond_7d
    goto :goto_c5

    :cond_7e
    if-eq v0, v3, :cond_8b

    const/4 p1, 0x6

    if-ne v0, p1, :cond_84

    goto :goto_8b

    .line 274
    :cond_84
    const/4 p1, 0x3

    if-ne v0, p1, :cond_c5

    .line 275
    invoke-direct {p0}, Lcom/dofamine/oxide/VirtualOverlay;->resetFlight()V

    goto :goto_c5

    .line 272
    :cond_8b
    :goto_8b
    iget p1, p0, Lcom/dofamine/oxide/VirtualOverlay;->moveId:I

    if-ne v2, p1, :cond_96

    iput v4, p0, Lcom/dofamine/oxide/VirtualOverlay;->moveId:I

    const/4 p1, 0x0

    iput p1, p0, Lcom/dofamine/oxide/VirtualOverlay;->moveY:F

    iput p1, p0, Lcom/dofamine/oxide/VirtualOverlay;->moveX:F

    .line 273
    :cond_96
    iget p1, p0, Lcom/dofamine/oxide/VirtualOverlay;->lookId:I

    if-ne v2, p1, :cond_c5

    iput v4, p0, Lcom/dofamine/oxide/VirtualOverlay;->lookId:I

    goto :goto_c5

    .line 257
    :cond_9d
    :goto_9d
    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getX(I)F

    move-result v0

    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getY(I)F

    move-result p1

    .line 258
    iget v1, p0, Lcom/dofamine/oxide/VirtualOverlay;->screenWidth:I

    int-to-float v1, v1

    const/high16 v5, 0x3f000000    # 0.5f

    mul-float/2addr v1, v5

    cmpg-float v1, v0, v1

    if-gez v1, :cond_ba

    iget v1, p0, Lcom/dofamine/oxide/VirtualOverlay;->moveId:I

    if-ne v1, v4, :cond_ba

    iput v2, p0, Lcom/dofamine/oxide/VirtualOverlay;->moveId:I

    iput v0, p0, Lcom/dofamine/oxide/VirtualOverlay;->moveStartX:F

    iput p1, p0, Lcom/dofamine/oxide/VirtualOverlay;->moveStartY:F

    goto :goto_c4

    .line 259
    :cond_ba
    iget v1, p0, Lcom/dofamine/oxide/VirtualOverlay;->lookId:I

    if-ne v1, v4, :cond_c4

    iput v2, p0, Lcom/dofamine/oxide/VirtualOverlay;->lookId:I

    iput v0, p0, Lcom/dofamine/oxide/VirtualOverlay;->lastLookX:F

    iput p1, p0, Lcom/dofamine/oxide/VirtualOverlay;->lastLookY:F

    .line 260
    :cond_c4
    :goto_c4
    nop

    .line 277
    :cond_c5
    :goto_c5
    iget p1, p0, Lcom/dofamine/oxide/VirtualOverlay;->moveX:F

    iget v0, p0, Lcom/dofamine/oxide/VirtualOverlay;->moveY:F

    iget v1, p0, Lcom/dofamine/oxide/VirtualOverlay;->lookX:F

    iget v2, p0, Lcom/dofamine/oxide/VirtualOverlay;->lookY:F

    invoke-static {p1, v0, v1, v2}, Lcom/dofamine/oxide/LicenseBridge;->virtualFlight(FFFF)V

    .line 278
    return v3
.end method

.method static synthetic lambda$addOpener$0(Landroid/view/View;)V
    .registers 1

    .line 299
    invoke-static {}, Lcom/dofamine/oxide/LicenseBridge;->toggleVirtualMenu()V

    return-void
.end method

.method static synthetic lambda$refreshVisibility$0(Lcom/dofamine/oxide/VirtualOverlay;)V
    .registers 2

    .line 29
    iget-boolean v0, p0, Lcom/dofamine/oxide/VirtualOverlay;->closed:Z

    if-nez v0, :cond_15

    iget-boolean v0, p0, Lcom/dofamine/oxide/VirtualOverlay;->attached:Z

    if-eqz v0, :cond_15

    :try_start_8
    invoke-direct {p0}, Lcom/dofamine/oxide/VirtualOverlay;->applyWindowVisibility()V

    invoke-direct {p0}, Lcom/dofamine/oxide/VirtualOverlay;->refreshNotification()V
    :try_end_e
    .catch Ljava/lang/RuntimeException; {:try_start_8 .. :try_end_e} :catch_11
    .catch Ljava/lang/LinkageError; {:try_start_8 .. :try_end_e} :catch_f

    goto :goto_15

    :catch_f
    move-exception v0

    goto :goto_12

    :catch_11
    move-exception v0

    :goto_12
    invoke-direct {p0, v0}, Lcom/dofamine/oxide/VirtualOverlay;->failAndClose(Ljava/lang/Throwable;)V

    :cond_15
    :goto_15
    return-void
.end method

.method private placeRender(Lcom/dofamine/oxide/VirtualOverlayLayout;)V
    .registers 6

    .line 202
    iget v0, p0, Lcom/dofamine/oxide/VirtualOverlay;->screenWidth:I

    iget v1, p0, Lcom/dofamine/oxide/VirtualOverlay;->screenHeight:I

    iget v2, p1, Lcom/dofamine/oxide/VirtualOverlayLayout;->x:I

    iget v3, p1, Lcom/dofamine/oxide/VirtualOverlayLayout;->y:I

    invoke-static {v0, v1, v2, v3}, Lcom/dofamine/oxide/LicenseBridge;->virtualViewport(IIII)V

    .line 203
    iget-boolean v0, p1, Lcom/dofamine/oxide/VirtualOverlayLayout;->renderVisible:Z

    if-eqz v0, :cond_12

    iget v0, p0, Lcom/dofamine/oxide/VirtualOverlay;->visualAlpha:F

    goto :goto_13

    :cond_12
    const/4 v0, 0x0

    .line 204
    :goto_13
    iget-object v1, p0, Lcom/dofamine/oxide/VirtualOverlay;->params:Landroid/view/WindowManager$LayoutParams;

    iget v1, v1, Landroid/view/WindowManager$LayoutParams;->width:I

    iget v2, p1, Lcom/dofamine/oxide/VirtualOverlayLayout;->width:I

    if-ne v1, v2, :cond_3b

    iget-object v1, p0, Lcom/dofamine/oxide/VirtualOverlay;->params:Landroid/view/WindowManager$LayoutParams;

    iget v1, v1, Landroid/view/WindowManager$LayoutParams;->height:I

    iget v2, p1, Lcom/dofamine/oxide/VirtualOverlayLayout;->height:I

    if-ne v1, v2, :cond_3b

    iget-object v1, p0, Lcom/dofamine/oxide/VirtualOverlay;->params:Landroid/view/WindowManager$LayoutParams;

    iget v1, v1, Landroid/view/WindowManager$LayoutParams;->x:I

    iget v2, p1, Lcom/dofamine/oxide/VirtualOverlayLayout;->x:I

    if-ne v1, v2, :cond_3b

    iget-object v1, p0, Lcom/dofamine/oxide/VirtualOverlay;->params:Landroid/view/WindowManager$LayoutParams;

    iget v1, v1, Landroid/view/WindowManager$LayoutParams;->y:I

    iget v2, p1, Lcom/dofamine/oxide/VirtualOverlayLayout;->y:I

    if-ne v1, v2, :cond_3b

    iget-object v1, p0, Lcom/dofamine/oxide/VirtualOverlay;->params:Landroid/view/WindowManager$LayoutParams;

    iget v1, v1, Landroid/view/WindowManager$LayoutParams;->alpha:F

    cmpl-float v1, v1, v0

    if-eqz v1, :cond_60

    .line 205
    :cond_3b
    iget-object v1, p0, Lcom/dofamine/oxide/VirtualOverlay;->params:Landroid/view/WindowManager$LayoutParams;

    iget v2, p1, Lcom/dofamine/oxide/VirtualOverlayLayout;->width:I

    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->width:I

    iget-object v1, p0, Lcom/dofamine/oxide/VirtualOverlay;->params:Landroid/view/WindowManager$LayoutParams;

    iget v2, p1, Lcom/dofamine/oxide/VirtualOverlayLayout;->height:I

    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->height:I

    iget-object v1, p0, Lcom/dofamine/oxide/VirtualOverlay;->params:Landroid/view/WindowManager$LayoutParams;

    iget v2, p1, Lcom/dofamine/oxide/VirtualOverlayLayout;->x:I

    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->x:I

    iget-object v1, p0, Lcom/dofamine/oxide/VirtualOverlay;->params:Landroid/view/WindowManager$LayoutParams;

    iget p1, p1, Lcom/dofamine/oxide/VirtualOverlayLayout;->y:I

    iput p1, v1, Landroid/view/WindowManager$LayoutParams;->y:I

    iget-object p1, p0, Lcom/dofamine/oxide/VirtualOverlay;->params:Landroid/view/WindowManager$LayoutParams;

    iput v0, p1, Landroid/view/WindowManager$LayoutParams;->alpha:F

    iget-object p1, p0, Lcom/dofamine/oxide/VirtualOverlay;->manager:Landroid/view/WindowManager;

    iget-object v0, p0, Lcom/dofamine/oxide/VirtualOverlay;->view:Landroid/view/TextureView;

    iget-object v1, p0, Lcom/dofamine/oxide/VirtualOverlay;->params:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {p1, v0, v1}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 207
    :cond_60
    return-void
.end method

.method private raiseControls()V
    .registers 7

    .line 211
    const/4 v0, 0x4

    new-array v1, v0, [Landroid/view/View;

    iget-object v2, p0, Lcom/dofamine/oxide/VirtualOverlay;->opener:Landroid/widget/ImageButton;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const/4 v2, 0x1

    iget-object v4, p0, Lcom/dofamine/oxide/VirtualOverlay;->freecam:Landroid/widget/TextView;

    aput-object v4, v1, v2

    const/4 v2, 0x2

    iget-object v4, p0, Lcom/dofamine/oxide/VirtualOverlay;->climb:Landroid/widget/TextView;

    aput-object v4, v1, v2

    const/4 v2, 0x3

    iget-object v4, p0, Lcom/dofamine/oxide/VirtualOverlay;->teleport:Landroid/widget/TextView;

    aput-object v4, v1, v2

    :goto_17
    if-ge v3, v0, :cond_30

    aget-object v2, v1, v3

    if-eqz v2, :cond_2d

    .line 212
    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    check-cast v4, Landroid/view/WindowManager$LayoutParams;

    .line 213
    iget-object v5, p0, Lcom/dofamine/oxide/VirtualOverlay;->manager:Landroid/view/WindowManager;

    invoke-interface {v5, v2}, Landroid/view/WindowManager;->removeViewImmediate(Landroid/view/View;)V

    .line 214
    iget-object v5, p0, Lcom/dofamine/oxide/VirtualOverlay;->manager:Landroid/view/WindowManager;

    invoke-interface {v5, v2, v4}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 211
    :cond_2d
    add-int/lit8 v3, v3, 0x1

    goto :goto_17

    .line 216
    :cond_30
    return-void
.end method

.method private refreshNotification()V
    .registers 5

    .line 30
    iget-object v0, p0, Lcom/dofamine/oxide/VirtualOverlay;->gameActivity:Landroid/app/Activity;

    if-eqz v0, :cond_5

    return-void

    :cond_5
    :try_start_5
    iget-object v0, p0, Lcom/dofamine/oxide/VirtualOverlay;->context:Landroid/content/Context;

    new-instance v1, Landroid/content/Intent;

    iget-object v2, p0, Lcom/dofamine/oxide/VirtualOverlay;->context:Landroid/content/Context;

    const-class v3, Lcom/dofamine/oxide/OverlayService;

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v2, "refresh"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;
    :try_end_19
    .catch Ljava/lang/RuntimeException; {:try_start_5 .. :try_end_19} :catch_1a

    goto :goto_1b

    :catch_1a
    move-exception v0

    :goto_1b
    return-void
.end method

.method private static refreshVisibility()V
    .registers 3

    .line 29
    sget-object v0, Lcom/dofamine/oxide/VirtualOverlay;->current:Lcom/dofamine/oxide/VirtualOverlay;

    if-eqz v0, :cond_e

    iget-object v1, v0, Lcom/dofamine/oxide/VirtualOverlay;->handler:Landroid/os/Handler;

    new-instance v2, Lcom/dofamine/oxide/VirtualOverlay$$ExternalSyntheticLambda1;

    invoke-direct {v2, v0}, Lcom/dofamine/oxide/VirtualOverlay$$ExternalSyntheticLambda1;-><init>(Lcom/dofamine/oxide/VirtualOverlay;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_e
    return-void
.end method

.method private remove()V
    .registers 6

    .line 357
    iget-boolean v0, p0, Lcom/dofamine/oxide/VirtualOverlay;->closed:Z

    if-eqz v0, :cond_5

    return-void

    .line 358
    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/dofamine/oxide/VirtualOverlay;->closed:Z

    .line 359
    sget-object v1, Lcom/dofamine/oxide/VirtualOverlay;->current:Lcom/dofamine/oxide/VirtualOverlay;

    const/4 v2, 0x0

    if-ne v1, p0, :cond_f

    sput-object v2, Lcom/dofamine/oxide/VirtualOverlay;->current:Lcom/dofamine/oxide/VirtualOverlay;

    .line 360
    :cond_f
    iget-object v1, p0, Lcom/dofamine/oxide/VirtualOverlay;->handler:Landroid/os/Handler;

    iget-object v3, p0, Lcom/dofamine/oxide/VirtualOverlay;->sync:Ljava/lang/Runnable;

    invoke-virtual {v1, v3}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 361
    const/4 v1, 0x0

    :try_start_17
    invoke-static {v0, v1}, Lcom/dofamine/oxide/LicenseBridge;->virtualAction(IZ)V

    invoke-static {v0}, Lcom/dofamine/oxide/LicenseBridge;->virtualSuspend(Z)V
    :try_end_1d
    .catch Ljava/lang/LinkageError; {:try_start_17 .. :try_end_1d} :catch_1e

    goto :goto_26

    :catch_1e
    move-exception v0

    const-string v3, "DofamineNonRoot"

    const-string v4, "Native module unavailable during menu cleanup"

    invoke-static {v3, v4, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 362
    :goto_26
    iget-object v0, p0, Lcom/dofamine/oxide/VirtualOverlay;->climb:Landroid/widget/TextView;

    invoke-direct {p0, v0}, Lcom/dofamine/oxide/VirtualOverlay;->detach(Landroid/view/View;)V

    iput-object v2, p0, Lcom/dofamine/oxide/VirtualOverlay;->climb:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/dofamine/oxide/VirtualOverlay;->teleport:Landroid/widget/TextView;

    invoke-direct {p0, v0}, Lcom/dofamine/oxide/VirtualOverlay;->detach(Landroid/view/View;)V

    iput-object v2, p0, Lcom/dofamine/oxide/VirtualOverlay;->teleport:Landroid/widget/TextView;

    .line 363
    iget-boolean v0, p0, Lcom/dofamine/oxide/VirtualOverlay;->touchable:Z

    if-eqz v0, :cond_41

    iget-object v0, p0, Lcom/dofamine/oxide/VirtualOverlay;->inputView:Landroid/view/View;

    invoke-direct {p0, v0}, Lcom/dofamine/oxide/VirtualOverlay;->detach(Landroid/view/View;)V

    iput-boolean v1, p0, Lcom/dofamine/oxide/VirtualOverlay;->touchable:Z

    iput-boolean v1, p0, Lcom/dofamine/oxide/VirtualOverlay;->pointerDown:Z

    .line 364
    :cond_41
    iget-object v0, p0, Lcom/dofamine/oxide/VirtualOverlay;->opener:Landroid/widget/ImageButton;

    invoke-direct {p0, v0}, Lcom/dofamine/oxide/VirtualOverlay;->detach(Landroid/view/View;)V

    iput-object v2, p0, Lcom/dofamine/oxide/VirtualOverlay;->opener:Landroid/widget/ImageButton;

    iget-object v0, p0, Lcom/dofamine/oxide/VirtualOverlay;->freecam:Landroid/widget/TextView;

    invoke-direct {p0, v0}, Lcom/dofamine/oxide/VirtualOverlay;->detach(Landroid/view/View;)V

    iput-object v2, p0, Lcom/dofamine/oxide/VirtualOverlay;->freecam:Landroid/widget/TextView;

    .line 365
    iget-boolean v0, p0, Lcom/dofamine/oxide/VirtualOverlay;->attached:Z

    if-eqz v0, :cond_5a

    iput-boolean v1, p0, Lcom/dofamine/oxide/VirtualOverlay;->attached:Z

    iget-object v0, p0, Lcom/dofamine/oxide/VirtualOverlay;->view:Landroid/view/TextureView;

    invoke-direct {p0, v0}, Lcom/dofamine/oxide/VirtualOverlay;->detach(Landroid/view/View;)V

    .line 366
    :cond_5a
    iget-object v0, p0, Lcom/dofamine/oxide/VirtualOverlay;->gameActivity:Landroid/app/Activity;

    if-nez v0, :cond_6e

    :try_start_5e
    iget-object v0, p0, Lcom/dofamine/oxide/VirtualOverlay;->context:Landroid/content/Context;

    new-instance v1, Landroid/content/Intent;

    iget-object v2, p0, Lcom/dofamine/oxide/VirtualOverlay;->context:Landroid/content/Context;

    const-class v3, Lcom/dofamine/oxide/OverlayService;

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v0, v1}, Landroid/content/Context;->stopService(Landroid/content/Intent;)Z
    :try_end_6c
    .catch Ljava/lang/RuntimeException; {:try_start_5e .. :try_end_6c} :catch_6d

    goto :goto_6e

    :catch_6d
    move-exception v0

    .line 367
    :cond_6e
    :goto_6e
    iget-object v0, p0, Lcom/dofamine/oxide/VirtualOverlay;->ready:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 368
    return-void
.end method

.method private removeFreecam()V
    .registers 3

    .line 246
    iget-object v0, p0, Lcom/dofamine/oxide/VirtualOverlay;->freecam:Landroid/widget/TextView;

    if-eqz v0, :cond_e

    iget-object v0, p0, Lcom/dofamine/oxide/VirtualOverlay;->manager:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/dofamine/oxide/VirtualOverlay;->freecam:Landroid/widget/TextView;

    invoke-interface {v0, v1}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/dofamine/oxide/VirtualOverlay;->freecam:Landroid/widget/TextView;

    .line 247
    :cond_e
    return-void
.end method

.method private removeOpener()V
    .registers 3

    .line 340
    iget-object v0, p0, Lcom/dofamine/oxide/VirtualOverlay;->opener:Landroid/widget/ImageButton;

    if-eqz v0, :cond_e

    iget-object v0, p0, Lcom/dofamine/oxide/VirtualOverlay;->manager:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/dofamine/oxide/VirtualOverlay;->opener:Landroid/widget/ImageButton;

    invoke-interface {v0, v1}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/dofamine/oxide/VirtualOverlay;->opener:Landroid/widget/ImageButton;

    .line 341
    :cond_e
    return-void
.end method

.method private resetFlight()V
    .registers 4

    .line 249
    const/4 v0, -0x1

    iput v0, p0, Lcom/dofamine/oxide/VirtualOverlay;->lookId:I

    iput v0, p0, Lcom/dofamine/oxide/VirtualOverlay;->moveId:I

    .line 250
    const/4 v0, 0x0

    iput v0, p0, Lcom/dofamine/oxide/VirtualOverlay;->moveY:F

    iput v0, p0, Lcom/dofamine/oxide/VirtualOverlay;->moveX:F

    .line 251
    iget v1, p0, Lcom/dofamine/oxide/VirtualOverlay;->lookX:F

    iget v2, p0, Lcom/dofamine/oxide/VirtualOverlay;->lookY:F

    invoke-static {v0, v0, v1, v2}, Lcom/dofamine/oxide/LicenseBridge;->virtualFlight(FFFF)V

    .line 252
    return-void
.end method

.method static setLauncherVisible(Z)V
    .registers 2

    .line 27
    sget-object v0, Lcom/dofamine/oxide/VirtualOverlay;->VISIBILITY:Lcom/dofamine/oxide/OverlayVisibilityPolicy;

    invoke-virtual {v0, p0}, Lcom/dofamine/oxide/OverlayVisibilityPolicy;->launcher(Z)V

    invoke-static {}, Lcom/dofamine/oxide/VirtualOverlay;->refreshVisibility()V

    return-void
.end method

.method private show()V
    .registers 6

    .line 130
    iget-boolean v0, p0, Lcom/dofamine/oxide/VirtualOverlay;->closed:Z

    if-eqz v0, :cond_5

    return-void

    .line 132
    :cond_5
    :try_start_5
    iget-object v0, p0, Lcom/dofamine/oxide/VirtualOverlay;->gameActivity:Landroid/app/Activity;

    const/4 v1, 0x1

    if-eqz v0, :cond_50

    .line 133
    iget-object v0, p0, Lcom/dofamine/oxide/VirtualOverlay;->gameActivity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_48

    iget-object v0, p0, Lcom/dofamine/oxide/VirtualOverlay;->gameActivity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_48

    .line 134
    iget-object v0, p0, Lcom/dofamine/oxide/VirtualOverlay;->gameActivity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object v0

    if-nez v0, :cond_50

    .line 135
    iget v0, p0, Lcom/dofamine/oxide/VirtualOverlay;->attachAttempts:I

    add-int/2addr v0, v1

    iput v0, p0, Lcom/dofamine/oxide/VirtualOverlay;->attachAttempts:I

    const/16 v1, 0xc8

    if-ge v0, v1, :cond_40

    .line 136
    iget-object v0, p0, Lcom/dofamine/oxide/VirtualOverlay;->handler:Landroid/os/Handler;

    new-instance v1, Lcom/dofamine/oxide/VirtualOverlay$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/dofamine/oxide/VirtualOverlay$$ExternalSyntheticLambda0;-><init>(Lcom/dofamine/oxide/VirtualOverlay;)V

    const-wide/16 v2, 0x32

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    .line 135
    :cond_40
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Game window is not attached"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 133
    :cond_48
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Game window closed"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 139
    :cond_50
    iget-object v0, p0, Lcom/dofamine/oxide/VirtualOverlay;->gameActivity:Landroid/app/Activity;

    if-nez v0, :cond_5f

    iget-object v0, p0, Lcom/dofamine/oxide/VirtualOverlay;->context:Landroid/content/Context;

    const-class v2, Landroid/view/WindowManager;

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    goto :goto_65

    :cond_5f
    iget-object v0, p0, Lcom/dofamine/oxide/VirtualOverlay;->gameActivity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v0

    :goto_65
    iput-object v0, p0, Lcom/dofamine/oxide/VirtualOverlay;->manager:Landroid/view/WindowManager;

    .line 140
    iget-object v0, p0, Lcom/dofamine/oxide/VirtualOverlay;->manager:Landroid/view/WindowManager;

    if-eqz v0, :cond_103

    .line 141
    invoke-direct {p0}, Lcom/dofamine/oxide/VirtualOverlay;->updateSize()V

    .line 142
    iget v0, p0, Lcom/dofamine/oxide/VirtualOverlay;->screenWidth:I

    iget v2, p0, Lcom/dofamine/oxide/VirtualOverlay;->screenHeight:I

    const/4 v3, 0x0

    invoke-static {v0, v2, v3, v3}, Lcom/dofamine/oxide/LicenseBridge;->virtualViewport(IIII)V

    .line 143
    iget-object v0, p0, Lcom/dofamine/oxide/VirtualOverlay;->gameActivity:Landroid/app/Activity;

    const/4 v2, 0x0

    if-nez v0, :cond_99

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x1f

    if-lt v0, v4, :cond_99

    .line 144
    iget-object v0, p0, Lcom/dofamine/oxide/VirtualOverlay;->context:Landroid/content/Context;

    const-class v4, Landroid/hardware/input/InputManager;

    invoke-virtual {v0, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/input/InputManager;

    .line 145
    if-nez v0, :cond_8f

    move v0, v2

    goto :goto_97

    :cond_8f
    invoke-virtual {v0}, Landroid/hardware/input/InputManager;->getMaximumObscuringOpacityForTouch()F

    move-result v0

    invoke-static {v0}, Lcom/dofamine/oxide/OverlayOpacity;->renderAlpha(F)F

    move-result v0

    :goto_97
    iput v0, p0, Lcom/dofamine/oxide/VirtualOverlay;->visualAlpha:F

    .line 149
    :cond_99
    new-instance v0, Landroid/view/TextureView;

    iget-object v4, p0, Lcom/dofamine/oxide/VirtualOverlay;->context:Landroid/content/Context;

    invoke-direct {v0, v4}, Landroid/view/TextureView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/dofamine/oxide/VirtualOverlay;->view:Landroid/view/TextureView;

    iget-object v0, p0, Lcom/dofamine/oxide/VirtualOverlay;->view:Landroid/view/TextureView;

    invoke-virtual {v0, v3}, Landroid/view/TextureView;->setOpaque(Z)V

    .line 150
    iget-object v0, p0, Lcom/dofamine/oxide/VirtualOverlay;->view:Landroid/view/TextureView;

    new-instance v3, Lcom/dofamine/oxide/VirtualOverlay$2;

    invoke-direct {v3, p0}, Lcom/dofamine/oxide/VirtualOverlay$2;-><init>(Lcom/dofamine/oxide/VirtualOverlay;)V

    invoke-virtual {v0, v3}, Landroid/view/TextureView;->setSurfaceTextureListener(Landroid/view/TextureView$SurfaceTextureListener;)V

    .line 156
    new-instance v0, Landroid/view/View;

    iget-object v3, p0, Lcom/dofamine/oxide/VirtualOverlay;->context:Landroid/content/Context;

    invoke-direct {v0, v3}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/dofamine/oxide/VirtualOverlay;->inputView:Landroid/view/View;

    .line 157
    iget-object v0, p0, Lcom/dofamine/oxide/VirtualOverlay;->inputView:Landroid/view/View;

    new-instance v3, Lcom/dofamine/oxide/VirtualOverlay$$ExternalSyntheticLambda3;

    invoke-direct {v3, p0}, Lcom/dofamine/oxide/VirtualOverlay$$ExternalSyntheticLambda3;-><init>(Lcom/dofamine/oxide/VirtualOverlay;)V

    invoke-virtual {v0, v3}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 175
    const/16 v0, 0x110

    invoke-direct {p0, v1, v1, v0}, Lcom/dofamine/oxide/VirtualOverlay;->window(III)Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    iput-object v0, p0, Lcom/dofamine/oxide/VirtualOverlay;->params:Landroid/view/WindowManager$LayoutParams;

    .line 177
    iget-object v0, p0, Lcom/dofamine/oxide/VirtualOverlay;->params:Landroid/view/WindowManager$LayoutParams;

    iput v2, v0, Landroid/view/WindowManager$LayoutParams;->alpha:F

    .line 178
    sget-object v0, Lcom/dofamine/oxide/VirtualOverlay;->VISIBILITY:Lcom/dofamine/oxide/OverlayVisibilityPolicy;

    invoke-virtual {v0}, Lcom/dofamine/oxide/OverlayVisibilityPolicy;->hidden()Z

    move-result v0

    invoke-static {v0}, Lcom/dofamine/oxide/LicenseBridge;->virtualSuspend(Z)V

    .line 179
    iget-object v0, p0, Lcom/dofamine/oxide/VirtualOverlay;->manager:Landroid/view/WindowManager;

    iget-object v2, p0, Lcom/dofamine/oxide/VirtualOverlay;->view:Landroid/view/TextureView;

    iget-object v3, p0, Lcom/dofamine/oxide/VirtualOverlay;->params:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v0, v2, v3}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 180
    iput-boolean v1, p0, Lcom/dofamine/oxide/VirtualOverlay;->attached:Z

    .line 181
    iget-object v0, p0, Lcom/dofamine/oxide/VirtualOverlay;->gameActivity:Landroid/app/Activity;

    if-nez v0, :cond_102

    iget-object v0, p0, Lcom/dofamine/oxide/VirtualOverlay;->context:Landroid/content/Context;

    new-instance v1, Landroid/content/Intent;

    iget-object v2, p0, Lcom/dofamine/oxide/VirtualOverlay;->context:Landroid/content/Context;

    const-class v3, Lcom/dofamine/oxide/OverlayService;

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v2, "stop"

    iget-object v3, p0, Lcom/dofamine/oxide/VirtualOverlay;->stop:Ljava/io/File;

    .line 182
    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    .line 181
    invoke-virtual {v0, v1}, Landroid/content/Context;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 183
    :cond_102
    goto :goto_134

    .line 140
    :cond_103
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Android WindowManager unavailable."

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_10b
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_10b} :catch_10d
    .catch Ljava/lang/LinkageError; {:try_start_5 .. :try_end_10b} :catch_10b

    .line 183
    :catch_10b
    move-exception v0

    goto :goto_10e

    :catch_10d
    move-exception v0

    :goto_10e
    new-instance v1, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0441\u043e\u0437\u0434\u0430\u0442\u044c \u043e\u043a\u043d\u043e \u043c\u0435\u043d\u044e: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    iput-object v1, p0, Lcom/dofamine/oxide/VirtualOverlay;->failure:Ljava/lang/Exception;

    iget-object v0, p0, Lcom/dofamine/oxide/VirtualOverlay;->ready:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    invoke-direct {p0}, Lcom/dofamine/oxide/VirtualOverlay;->remove()V

    .line 184
    :goto_134
    return-void
.end method

.method private stopAndClose()V
    .registers 2

    .line 343
    :try_start_0
    iget-object v0, p0, Lcom/dofamine/oxide/VirtualOverlay;->stop:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->createNewFile()Z
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_5} :catch_6

    goto :goto_7

    :catch_6
    move-exception v0

    .line 344
    :goto_7
    invoke-direct {p0}, Lcom/dofamine/oxide/VirtualOverlay;->remove()V

    .line 345
    return-void
.end method

.method private syncInput(ZZ)V
    .registers 11

    .line 186
    invoke-direct {p0}, Lcom/dofamine/oxide/VirtualOverlay;->updateSize()V

    .line 187
    iget-object v0, p0, Lcom/dofamine/oxide/VirtualOverlay;->inputBounds:[I

    invoke-static {v0}, Lcom/dofamine/oxide/LicenseBridge;->virtualInputBounds([I)V

    .line 188
    iget v1, p0, Lcom/dofamine/oxide/VirtualOverlay;->screenWidth:I

    iget v2, p0, Lcom/dofamine/oxide/VirtualOverlay;->screenHeight:I

    iget-boolean v5, p0, Lcom/dofamine/oxide/VirtualOverlay;->fullVisuals:Z

    sget-object v0, Lcom/dofamine/oxide/VirtualOverlay;->VISIBILITY:Lcom/dofamine/oxide/OverlayVisibilityPolicy;

    invoke-virtual {v0}, Lcom/dofamine/oxide/OverlayVisibilityPolicy;->hidden()Z

    move-result v6

    iget-object v7, p0, Lcom/dofamine/oxide/VirtualOverlay;->inputBounds:[I

    move v3, p1

    move v4, p2

    invoke-static/range {v1 .. v7}, Lcom/dofamine/oxide/VirtualOverlayLayout;->render(IIZZZZ[I)Lcom/dofamine/oxide/VirtualOverlayLayout;

    move-result-object p1

    .line 189
    move v2, v3

    move v3, v4

    iget v0, p0, Lcom/dofamine/oxide/VirtualOverlay;->screenWidth:I

    iget v1, p0, Lcom/dofamine/oxide/VirtualOverlay;->screenHeight:I

    sget-object p2, Lcom/dofamine/oxide/VirtualOverlay;->VISIBILITY:Lcom/dofamine/oxide/OverlayVisibilityPolicy;

    invoke-virtual {p2}, Lcom/dofamine/oxide/OverlayVisibilityPolicy;->hidden()Z

    move-result v4

    iget-object v5, p0, Lcom/dofamine/oxide/VirtualOverlay;->inputBounds:[I

    invoke-static/range {v0 .. v5}, Lcom/dofamine/oxide/VirtualOverlayLayout;->input(IIZZZ[I)Lcom/dofamine/oxide/VirtualOverlayLayout;

    move-result-object p2

    .line 190
    invoke-direct {p0, p1}, Lcom/dofamine/oxide/VirtualOverlay;->placeRender(Lcom/dofamine/oxide/VirtualOverlayLayout;)V

    .line 191
    iget p1, p2, Lcom/dofamine/oxide/VirtualOverlayLayout;->x:I

    iget v0, p2, Lcom/dofamine/oxide/VirtualOverlayLayout;->y:I

    iget v1, p2, Lcom/dofamine/oxide/VirtualOverlayLayout;->width:I

    iget v2, p2, Lcom/dofamine/oxide/VirtualOverlayLayout;->height:I

    .line 192
    iget-boolean p2, p2, Lcom/dofamine/oxide/VirtualOverlayLayout;->inputActive:Z

    .line 193
    if-nez p2, :cond_52

    iget-boolean p1, p0, Lcom/dofamine/oxide/VirtualOverlay;->touchable:Z

    if-eqz p1, :cond_51

    iget-object p1, p0, Lcom/dofamine/oxide/VirtualOverlay;->manager:Landroid/view/WindowManager;

    iget-object p2, p0, Lcom/dofamine/oxide/VirtualOverlay;->inputView:Landroid/view/View;

    invoke-interface {p1, p2}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/dofamine/oxide/VirtualOverlay;->touchable:Z

    iput-boolean p1, p0, Lcom/dofamine/oxide/VirtualOverlay;->pointerDown:Z

    const/4 p2, 0x0

    invoke-static {p2, p2, p1}, Lcom/dofamine/oxide/LicenseBridge;->virtualPointer(FFZ)V

    :cond_51
    return-void

    .line 196
    :cond_52
    iget-boolean p2, p0, Lcom/dofamine/oxide/VirtualOverlay;->touchable:Z

    if-nez p2, :cond_7c

    const/16 p2, 0x120

    invoke-direct {p0, v1, v2, p2}, Lcom/dofamine/oxide/VirtualOverlay;->window(III)Landroid/view/WindowManager$LayoutParams;

    move-result-object p2

    iput-object p2, p0, Lcom/dofamine/oxide/VirtualOverlay;->inputParams:Landroid/view/WindowManager$LayoutParams;

    iget-object p2, p0, Lcom/dofamine/oxide/VirtualOverlay;->inputParams:Landroid/view/WindowManager$LayoutParams;

    const/high16 v1, 0x3f800000    # 1.0f

    iput v1, p2, Landroid/view/WindowManager$LayoutParams;->alpha:F

    iget-object p2, p0, Lcom/dofamine/oxide/VirtualOverlay;->inputParams:Landroid/view/WindowManager$LayoutParams;

    iput p1, p2, Landroid/view/WindowManager$LayoutParams;->x:I

    iget-object p1, p0, Lcom/dofamine/oxide/VirtualOverlay;->inputParams:Landroid/view/WindowManager$LayoutParams;

    iput v0, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    iget-object p1, p0, Lcom/dofamine/oxide/VirtualOverlay;->manager:Landroid/view/WindowManager;

    iget-object p2, p0, Lcom/dofamine/oxide/VirtualOverlay;->inputView:Landroid/view/View;

    iget-object v0, p0, Lcom/dofamine/oxide/VirtualOverlay;->inputParams:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {p1, p2, v0}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/dofamine/oxide/VirtualOverlay;->touchable:Z

    invoke-direct {p0}, Lcom/dofamine/oxide/VirtualOverlay;->raiseControls()V

    goto :goto_b1

    .line 199
    :cond_7c
    iget-boolean p2, p0, Lcom/dofamine/oxide/VirtualOverlay;->pointerDown:Z

    if-nez p2, :cond_b1

    iget-object p2, p0, Lcom/dofamine/oxide/VirtualOverlay;->inputParams:Landroid/view/WindowManager$LayoutParams;

    iget p2, p2, Landroid/view/WindowManager$LayoutParams;->x:I

    if-ne p2, p1, :cond_98

    iget-object p2, p0, Lcom/dofamine/oxide/VirtualOverlay;->inputParams:Landroid/view/WindowManager$LayoutParams;

    iget p2, p2, Landroid/view/WindowManager$LayoutParams;->y:I

    if-ne p2, v0, :cond_98

    iget-object p2, p0, Lcom/dofamine/oxide/VirtualOverlay;->inputParams:Landroid/view/WindowManager$LayoutParams;

    iget p2, p2, Landroid/view/WindowManager$LayoutParams;->width:I

    if-ne p2, v1, :cond_98

    iget-object p2, p0, Lcom/dofamine/oxide/VirtualOverlay;->inputParams:Landroid/view/WindowManager$LayoutParams;

    iget p2, p2, Landroid/view/WindowManager$LayoutParams;->height:I

    if-eq p2, v2, :cond_b1

    :cond_98
    iget-object p2, p0, Lcom/dofamine/oxide/VirtualOverlay;->inputParams:Landroid/view/WindowManager$LayoutParams;

    iput p1, p2, Landroid/view/WindowManager$LayoutParams;->x:I

    iget-object p1, p0, Lcom/dofamine/oxide/VirtualOverlay;->inputParams:Landroid/view/WindowManager$LayoutParams;

    iput v0, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    iget-object p1, p0, Lcom/dofamine/oxide/VirtualOverlay;->inputParams:Landroid/view/WindowManager$LayoutParams;

    iput v1, p1, Landroid/view/WindowManager$LayoutParams;->width:I

    iget-object p1, p0, Lcom/dofamine/oxide/VirtualOverlay;->inputParams:Landroid/view/WindowManager$LayoutParams;

    iput v2, p1, Landroid/view/WindowManager$LayoutParams;->height:I

    iget-object p1, p0, Lcom/dofamine/oxide/VirtualOverlay;->manager:Landroid/view/WindowManager;

    iget-object p2, p0, Lcom/dofamine/oxide/VirtualOverlay;->inputView:Landroid/view/View;

    iget-object v0, p0, Lcom/dofamine/oxide/VirtualOverlay;->inputParams:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {p1, p2, v0}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 200
    :cond_b1
    :goto_b1
    return-void
.end method

.method static toggleWindows()V
    .registers 1

    .line 28
    sget-object v0, Lcom/dofamine/oxide/VirtualOverlay;->VISIBILITY:Lcom/dofamine/oxide/OverlayVisibilityPolicy;

    invoke-virtual {v0}, Lcom/dofamine/oxide/OverlayVisibilityPolicy;->toggle()V

    invoke-static {}, Lcom/dofamine/oxide/VirtualOverlay;->refreshVisibility()V

    return-void
.end method

.method private updateSize()V
    .registers 3

    .line 122
    iget-object v0, p0, Lcom/dofamine/oxide/VirtualOverlay;->gameActivity:Landroid/app/Activity;

    if-eqz v0, :cond_2c

    .line 123
    iget-object v0, p0, Lcom/dofamine/oxide/VirtualOverlay;->gameActivity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    .line 124
    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v1

    if-lez v1, :cond_2c

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v1

    if-lez v1, :cond_2c

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v1

    iput v1, p0, Lcom/dofamine/oxide/VirtualOverlay;->screenWidth:I

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v1

    iput v1, p0, Lcom/dofamine/oxide/VirtualOverlay;->screenHeight:I

    iget-object v1, p0, Lcom/dofamine/oxide/VirtualOverlay;->gameOrigin:[I

    invoke-virtual {v0, v1}, Landroid/view/View;->getLocationOnScreen([I)V

    return-void

    .line 126
    :cond_2c
    new-instance v0, Landroid/util/DisplayMetrics;

    invoke-direct {v0}, Landroid/util/DisplayMetrics;-><init>()V

    iget-object v1, p0, Lcom/dofamine/oxide/VirtualOverlay;->manager:Landroid/view/WindowManager;

    invoke-interface {v1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Display;->getRealMetrics(Landroid/util/DisplayMetrics;)V

    .line 127
    iget v1, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    iput v1, p0, Lcom/dofamine/oxide/VirtualOverlay;->screenWidth:I

    iget v0, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    iput v0, p0, Lcom/dofamine/oxide/VirtualOverlay;->screenHeight:I

    .line 128
    return-void
.end method

.method private window(III)Landroid/view/WindowManager$LayoutParams;
    .registers 10

    .line 113
    new-instance v0, Landroid/view/WindowManager$LayoutParams;

    .line 114
    iget-object v1, p0, Lcom/dofamine/oxide/VirtualOverlay;->gameActivity:Landroid/app/Activity;

    if-nez v1, :cond_9

    const/16 v1, 0x7f6

    goto :goto_b

    :cond_9
    const/16 v1, 0x3e8

    :goto_b
    move v3, v1

    const v1, 0x1000008

    or-int v4, p3, v1

    const/4 v5, -0x3

    move v1, p1

    move v2, p2

    invoke-direct/range {v0 .. v5}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    .line 116
    iget-object p1, p0, Lcom/dofamine/oxide/VirtualOverlay;->gameActivity:Landroid/app/Activity;

    if-eqz p1, :cond_2b

    iget-object p1, p0, Lcom/dofamine/oxide/VirtualOverlay;->gameActivity:Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object p1

    iput-object p1, v0, Landroid/view/WindowManager$LayoutParams;->token:Landroid/os/IBinder;

    .line 117
    :cond_2b
    const/16 p1, 0x33

    iput p1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 118
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 p2, 0x1c

    if-lt p1, p2, :cond_38

    const/4 p1, 0x1

    iput p1, v0, Landroid/view/WindowManager$LayoutParams;->layoutInDisplayCutoutMode:I

    .line 119
    :cond_38
    return-object v0
.end method

.method static windowsHidden()Z
    .registers 1

    .line 26
    sget-object v0, Lcom/dofamine/oxide/VirtualOverlay;->VISIBILITY:Lcom/dofamine/oxide/OverlayVisibilityPolicy;

    invoke-virtual {v0}, Lcom/dofamine/oxide/OverlayVisibilityPolicy;->hidden()Z

    move-result v0

    return v0
.end method


# virtual methods
.method awaitSurface()Landroid/view/Surface;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 104
    iget-object v0, p0, Lcom/dofamine/oxide/VirtualOverlay;->handler:Landroid/os/Handler;

    new-instance v1, Lcom/dofamine/oxide/VirtualOverlay$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/dofamine/oxide/VirtualOverlay$$ExternalSyntheticLambda0;-><init>(Lcom/dofamine/oxide/VirtualOverlay;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 105
    iget-object v0, p0, Lcom/dofamine/oxide/VirtualOverlay;->ready:Ljava/util/concurrent/CountDownLatch;

    const-wide/16 v1, 0x14

    sget-object v3, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v0, v1, v2, v3}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    move-result v0

    if-eqz v0, :cond_34

    .line 106
    iget-object v0, p0, Lcom/dofamine/oxide/VirtualOverlay;->failure:Ljava/lang/Exception;

    if-nez v0, :cond_31

    .line 107
    iget-object v0, p0, Lcom/dofamine/oxide/VirtualOverlay;->surface:Landroid/view/Surface;

    if-eqz v0, :cond_29

    iget-object v0, p0, Lcom/dofamine/oxide/VirtualOverlay;->surface:Landroid/view/Surface;

    invoke-virtual {v0}, Landroid/view/Surface;->isValid()Z

    move-result v0

    if-eqz v0, :cond_29

    .line 108
    iget-object v0, p0, Lcom/dofamine/oxide/VirtualOverlay;->surface:Landroid/view/Surface;

    return-object v0

    .line 107
    :cond_29
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Android overlay surface unavailable."

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 106
    :cond_31
    iget-object v0, p0, Lcom/dofamine/oxide/VirtualOverlay;->failure:Ljava/lang/Exception;

    throw v0

    .line 105
    :cond_34
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Game menu surface timed out."

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method close()V
    .registers 3

    .line 111
    iget-object v0, p0, Lcom/dofamine/oxide/VirtualOverlay;->handler:Landroid/os/Handler;

    new-instance v1, Lcom/dofamine/oxide/VirtualOverlay$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0}, Lcom/dofamine/oxide/VirtualOverlay$$ExternalSyntheticLambda4;-><init>(Lcom/dofamine/oxide/VirtualOverlay;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$show$0$com-dofamine-oxide-VirtualOverlay(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 8

    .line 158
    invoke-static {p2}, Landroid/view/MotionEvent;->obtain(Landroid/view/MotionEvent;)Landroid/view/MotionEvent;

    move-result-object p1

    .line 161
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    sub-float/2addr v0, v1

    iget-object v1, p0, Lcom/dofamine/oxide/VirtualOverlay;->gameOrigin:[I

    const/4 v2, 0x0

    aget v1, v1, v2

    int-to-float v1, v1

    sub-float/2addr v0, v1

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result v1

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p2

    sub-float/2addr v1, p2

    iget-object p2, p0, Lcom/dofamine/oxide/VirtualOverlay;->gameOrigin:[I

    const/4 v3, 0x1

    aget p2, p2, v3

    int-to-float p2, p2

    sub-float/2addr v1, p2

    invoke-virtual {p1, v0, v1}, Landroid/view/MotionEvent;->offsetLocation(FF)V

    .line 163
    :try_start_27
    iget-boolean p2, p0, Lcom/dofamine/oxide/VirtualOverlay;->flying:Z

    if-eqz p2, :cond_37

    iget-boolean p2, p0, Lcom/dofamine/oxide/VirtualOverlay;->menuOpen:Z

    if-nez p2, :cond_37

    invoke-direct {p0, p1}, Lcom/dofamine/oxide/VirtualOverlay;->flightTouch(Landroid/view/MotionEvent;)Z

    move-result p2
    :try_end_33
    .catchall {:try_start_27 .. :try_end_33} :catchall_64

    .line 173
    invoke-virtual {p1}, Landroid/view/MotionEvent;->recycle()V

    .line 163
    return p2

    .line 164
    :cond_37
    :try_start_37
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p2

    .line 165
    if-nez p2, :cond_3f

    iput-boolean v3, p0, Lcom/dofamine/oxide/VirtualOverlay;->pointerDown:Z

    .line 166
    :cond_3f
    const/4 v0, 0x3

    if-eq p2, v3, :cond_44

    if-ne p2, v0, :cond_46

    :cond_44
    iput-boolean v2, p0, Lcom/dofamine/oxide/VirtualOverlay;->pointerDown:Z

    .line 167
    :cond_46
    const/4 v1, 0x2

    if-eqz p2, :cond_4f

    if-eq p2, v1, :cond_4f

    if-eq p2, v3, :cond_4f

    if-ne p2, v0, :cond_5f

    .line 169
    :cond_4f
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v4

    if-eqz p2, :cond_5b

    if-ne p2, v1, :cond_5c

    :cond_5b
    move v2, v3

    :cond_5c
    invoke-static {v0, v4, v2}, Lcom/dofamine/oxide/LicenseBridge;->virtualPointer(FFZ)V
    :try_end_5f
    .catchall {:try_start_37 .. :try_end_5f} :catchall_64

    .line 172
    :cond_5f
    nop

    .line 173
    invoke-virtual {p1}, Landroid/view/MotionEvent;->recycle()V

    .line 172
    return v3

    .line 173
    :catchall_64
    move-exception p2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->recycle()V

    throw p2
.end method

.method startInput()V
    .registers 3

    .line 110
    iget-object v0, p0, Lcom/dofamine/oxide/VirtualOverlay;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/dofamine/oxide/VirtualOverlay;->sync:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

###### Class com.dofamine.oxide.VirtualOverlay.AnonymousClass1 (com.dofamine.oxide.VirtualOverlay$1)
.class Lcom/dofamine/oxide/VirtualOverlay$1;
.super Ljava/lang/Object;
.source "VirtualOverlay.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/dofamine/oxide/VirtualOverlay;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/dofamine/oxide/VirtualOverlay;


# direct methods
.method constructor <init>(Lcom/dofamine/oxide/VirtualOverlay;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 66
    iput-object p1, p0, Lcom/dofamine/oxide/VirtualOverlay$1;->this$0:Lcom/dofamine/oxide/VirtualOverlay;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 9

    .line 68
    iget-object v0, p0, Lcom/dofamine/oxide/VirtualOverlay$1;->this$0:Lcom/dofamine/oxide/VirtualOverlay;

    invoke-static {v0}, Lcom/dofamine/oxide/VirtualOverlay;->access$000(Lcom/dofamine/oxide/VirtualOverlay;)Z

    move-result v0

    if-nez v0, :cond_197

    iget-object v0, p0, Lcom/dofamine/oxide/VirtualOverlay$1;->this$0:Lcom/dofamine/oxide/VirtualOverlay;

    invoke-static {v0}, Lcom/dofamine/oxide/VirtualOverlay;->access$100(Lcom/dofamine/oxide/VirtualOverlay;)Z

    move-result v0

    if-nez v0, :cond_12

    goto/16 :goto_197

    .line 70
    :cond_12
    :try_start_12
    invoke-static {}, Lcom/dofamine/oxide/LicenseBridge;->virtualHideRequested()Z

    move-result v0

    if-eqz v0, :cond_2e

    invoke-static {}, Lcom/dofamine/oxide/VirtualOverlay;->access$200()Lcom/dofamine/oxide/OverlayVisibilityPolicy;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dofamine/oxide/OverlayVisibilityPolicy;->hidden()Z

    move-result v0

    if-nez v0, :cond_2e

    invoke-static {}, Lcom/dofamine/oxide/VirtualOverlay;->access$200()Lcom/dofamine/oxide/OverlayVisibilityPolicy;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dofamine/oxide/OverlayVisibilityPolicy;->toggle()V

    iget-object v0, p0, Lcom/dofamine/oxide/VirtualOverlay$1;->this$0:Lcom/dofamine/oxide/VirtualOverlay;

    invoke-static {v0}, Lcom/dofamine/oxide/VirtualOverlay;->access$300(Lcom/dofamine/oxide/VirtualOverlay;)V

    .line 71
    :cond_2e
    iget-object v0, p0, Lcom/dofamine/oxide/VirtualOverlay$1;->this$0:Lcom/dofamine/oxide/VirtualOverlay;

    invoke-static {v0}, Lcom/dofamine/oxide/VirtualOverlay;->access$400(Lcom/dofamine/oxide/VirtualOverlay;)V
    :try_end_33
    .catch Ljava/lang/RuntimeException; {:try_start_12 .. :try_end_33} :catch_190
    .catch Ljava/lang/LinkageError; {:try_start_12 .. :try_end_33} :catch_18e

    .line 72
    nop

    .line 73
    invoke-static {}, Lcom/dofamine/oxide/VirtualOverlay;->access$200()Lcom/dofamine/oxide/OverlayVisibilityPolicy;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dofamine/oxide/OverlayVisibilityPolicy;->hidden()Z

    move-result v0

    if-eqz v0, :cond_4a

    iget-object v0, p0, Lcom/dofamine/oxide/VirtualOverlay$1;->this$0:Lcom/dofamine/oxide/VirtualOverlay;

    invoke-static {v0}, Lcom/dofamine/oxide/VirtualOverlay;->access$600(Lcom/dofamine/oxide/VirtualOverlay;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x3c

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    .line 75
    :cond_4a
    :try_start_4a
    invoke-static {}, Lcom/dofamine/oxide/LicenseBridge;->virtualMenuOpen()Z

    move-result v0

    .line 76
    invoke-static {}, Lcom/dofamine/oxide/LicenseBridge;->virtualFreecamState()I

    move-result v1

    .line 77
    and-int/lit8 v2, v1, 0x2

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v2, :cond_5a

    move v2, v4

    goto :goto_5b

    :cond_5a
    move v2, v3

    .line 78
    :goto_5b
    iget-object v5, p0, Lcom/dofamine/oxide/VirtualOverlay$1;->this$0:Lcom/dofamine/oxide/VirtualOverlay;

    invoke-static {v5}, Lcom/dofamine/oxide/VirtualOverlay;->access$700(Lcom/dofamine/oxide/VirtualOverlay;)Z

    move-result v5

    if-eqz v5, :cond_6a

    if-nez v2, :cond_6a

    iget-object v5, p0, Lcom/dofamine/oxide/VirtualOverlay$1;->this$0:Lcom/dofamine/oxide/VirtualOverlay;

    invoke-static {v5}, Lcom/dofamine/oxide/VirtualOverlay;->access$800(Lcom/dofamine/oxide/VirtualOverlay;)V

    .line 79
    :cond_6a
    iget-object v5, p0, Lcom/dofamine/oxide/VirtualOverlay$1;->this$0:Lcom/dofamine/oxide/VirtualOverlay;

    invoke-static {v5, v2}, Lcom/dofamine/oxide/VirtualOverlay;->access$702(Lcom/dofamine/oxide/VirtualOverlay;Z)Z

    .line 80
    iget-object v2, p0, Lcom/dofamine/oxide/VirtualOverlay$1;->this$0:Lcom/dofamine/oxide/VirtualOverlay;

    invoke-static {v2, v0}, Lcom/dofamine/oxide/VirtualOverlay;->access$902(Lcom/dofamine/oxide/VirtualOverlay;Z)Z

    .line 81
    iget-object v2, p0, Lcom/dofamine/oxide/VirtualOverlay$1;->this$0:Lcom/dofamine/oxide/VirtualOverlay;

    invoke-static {}, Lcom/dofamine/oxide/LicenseBridge;->virtualFullVisuals()Z

    move-result v5

    invoke-static {v2, v5}, Lcom/dofamine/oxide/VirtualOverlay;->access$1002(Lcom/dofamine/oxide/VirtualOverlay;Z)Z

    .line 82
    iget-object v2, p0, Lcom/dofamine/oxide/VirtualOverlay$1;->this$0:Lcom/dofamine/oxide/VirtualOverlay;

    iget-object v5, p0, Lcom/dofamine/oxide/VirtualOverlay$1;->this$0:Lcom/dofamine/oxide/VirtualOverlay;

    invoke-static {v5}, Lcom/dofamine/oxide/VirtualOverlay;->access$700(Lcom/dofamine/oxide/VirtualOverlay;)Z

    move-result v5

    invoke-static {v2, v0, v5}, Lcom/dofamine/oxide/VirtualOverlay;->access$1100(Lcom/dofamine/oxide/VirtualOverlay;ZZ)V

    .line 83
    iget-object v2, p0, Lcom/dofamine/oxide/VirtualOverlay$1;->this$0:Lcom/dofamine/oxide/VirtualOverlay;

    invoke-static {v2}, Lcom/dofamine/oxide/VirtualOverlay;->access$1200(Lcom/dofamine/oxide/VirtualOverlay;)Landroid/widget/ImageButton;

    move-result-object v2

    if-nez v2, :cond_95

    iget-object v2, p0, Lcom/dofamine/oxide/VirtualOverlay$1;->this$0:Lcom/dofamine/oxide/VirtualOverlay;

    invoke-static {v2}, Lcom/dofamine/oxide/VirtualOverlay;->access$1300(Lcom/dofamine/oxide/VirtualOverlay;)V

    .line 84
    :cond_95
    and-int/lit8 v2, v1, 0x1

    if-eqz v2, :cond_a6

    iget-object v5, p0, Lcom/dofamine/oxide/VirtualOverlay$1;->this$0:Lcom/dofamine/oxide/VirtualOverlay;

    invoke-static {v5}, Lcom/dofamine/oxide/VirtualOverlay;->access$1400(Lcom/dofamine/oxide/VirtualOverlay;)Landroid/widget/TextView;

    move-result-object v5

    if-nez v5, :cond_a6

    iget-object v5, p0, Lcom/dofamine/oxide/VirtualOverlay$1;->this$0:Lcom/dofamine/oxide/VirtualOverlay;

    invoke-static {v5}, Lcom/dofamine/oxide/VirtualOverlay;->access$1500(Lcom/dofamine/oxide/VirtualOverlay;)V

    .line 85
    :cond_a6
    if-nez v2, :cond_b5

    iget-object v2, p0, Lcom/dofamine/oxide/VirtualOverlay$1;->this$0:Lcom/dofamine/oxide/VirtualOverlay;

    invoke-static {v2}, Lcom/dofamine/oxide/VirtualOverlay;->access$1400(Lcom/dofamine/oxide/VirtualOverlay;)Landroid/widget/TextView;

    move-result-object v2

    if-eqz v2, :cond_b5

    iget-object v2, p0, Lcom/dofamine/oxide/VirtualOverlay$1;->this$0:Lcom/dofamine/oxide/VirtualOverlay;

    invoke-static {v2}, Lcom/dofamine/oxide/VirtualOverlay;->access$1600(Lcom/dofamine/oxide/VirtualOverlay;)V

    .line 86
    :cond_b5
    and-int/lit8 v2, v1, 0x4

    if-eqz v2, :cond_ce

    iget-object v5, p0, Lcom/dofamine/oxide/VirtualOverlay$1;->this$0:Lcom/dofamine/oxide/VirtualOverlay;

    invoke-static {v5}, Lcom/dofamine/oxide/VirtualOverlay;->access$1700(Lcom/dofamine/oxide/VirtualOverlay;)Landroid/widget/TextView;

    move-result-object v5

    if-nez v5, :cond_ce

    iget-object v5, p0, Lcom/dofamine/oxide/VirtualOverlay$1;->this$0:Lcom/dofamine/oxide/VirtualOverlay;

    iget-object v6, p0, Lcom/dofamine/oxide/VirtualOverlay$1;->this$0:Lcom/dofamine/oxide/VirtualOverlay;

    const-string v7, "UP"

    invoke-static {v6, v7, v4, v4}, Lcom/dofamine/oxide/VirtualOverlay;->access$1800(Lcom/dofamine/oxide/VirtualOverlay;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/dofamine/oxide/VirtualOverlay;->access$1702(Lcom/dofamine/oxide/VirtualOverlay;Landroid/widget/TextView;)Landroid/widget/TextView;

    .line 87
    :cond_ce
    const/4 v5, 0x0

    if-nez v2, :cond_f0

    iget-object v2, p0, Lcom/dofamine/oxide/VirtualOverlay$1;->this$0:Lcom/dofamine/oxide/VirtualOverlay;

    invoke-static {v2}, Lcom/dofamine/oxide/VirtualOverlay;->access$1700(Lcom/dofamine/oxide/VirtualOverlay;)Landroid/widget/TextView;

    move-result-object v2

    if-eqz v2, :cond_f0

    invoke-static {v4, v3}, Lcom/dofamine/oxide/LicenseBridge;->virtualAction(IZ)V

    iget-object v2, p0, Lcom/dofamine/oxide/VirtualOverlay$1;->this$0:Lcom/dofamine/oxide/VirtualOverlay;

    invoke-static {v2}, Lcom/dofamine/oxide/VirtualOverlay;->access$1900(Lcom/dofamine/oxide/VirtualOverlay;)Landroid/view/WindowManager;

    move-result-object v2

    iget-object v3, p0, Lcom/dofamine/oxide/VirtualOverlay$1;->this$0:Lcom/dofamine/oxide/VirtualOverlay;

    invoke-static {v3}, Lcom/dofamine/oxide/VirtualOverlay;->access$1700(Lcom/dofamine/oxide/VirtualOverlay;)Landroid/widget/TextView;

    move-result-object v3

    invoke-interface {v2, v3}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V

    iget-object v2, p0, Lcom/dofamine/oxide/VirtualOverlay$1;->this$0:Lcom/dofamine/oxide/VirtualOverlay;

    invoke-static {v2, v5}, Lcom/dofamine/oxide/VirtualOverlay;->access$1702(Lcom/dofamine/oxide/VirtualOverlay;Landroid/widget/TextView;)Landroid/widget/TextView;

    .line 88
    :cond_f0
    and-int/lit8 v1, v1, 0x8

    if-eqz v1, :cond_10a

    iget-object v2, p0, Lcom/dofamine/oxide/VirtualOverlay$1;->this$0:Lcom/dofamine/oxide/VirtualOverlay;

    invoke-static {v2}, Lcom/dofamine/oxide/VirtualOverlay;->access$2000(Lcom/dofamine/oxide/VirtualOverlay;)Landroid/widget/TextView;

    move-result-object v2

    if-nez v2, :cond_10a

    iget-object v2, p0, Lcom/dofamine/oxide/VirtualOverlay$1;->this$0:Lcom/dofamine/oxide/VirtualOverlay;

    iget-object v3, p0, Lcom/dofamine/oxide/VirtualOverlay$1;->this$0:Lcom/dofamine/oxide/VirtualOverlay;

    const-string v4, "TP"

    const/4 v6, 0x2

    invoke-static {v3, v4, v6, v6}, Lcom/dofamine/oxide/VirtualOverlay;->access$1800(Lcom/dofamine/oxide/VirtualOverlay;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/dofamine/oxide/VirtualOverlay;->access$2002(Lcom/dofamine/oxide/VirtualOverlay;Landroid/widget/TextView;)Landroid/widget/TextView;

    .line 89
    :cond_10a
    if-nez v1, :cond_128

    iget-object v1, p0, Lcom/dofamine/oxide/VirtualOverlay$1;->this$0:Lcom/dofamine/oxide/VirtualOverlay;

    invoke-static {v1}, Lcom/dofamine/oxide/VirtualOverlay;->access$2000(Lcom/dofamine/oxide/VirtualOverlay;)Landroid/widget/TextView;

    move-result-object v1

    if-eqz v1, :cond_128

    iget-object v1, p0, Lcom/dofamine/oxide/VirtualOverlay$1;->this$0:Lcom/dofamine/oxide/VirtualOverlay;

    invoke-static {v1}, Lcom/dofamine/oxide/VirtualOverlay;->access$1900(Lcom/dofamine/oxide/VirtualOverlay;)Landroid/view/WindowManager;

    move-result-object v1

    iget-object v2, p0, Lcom/dofamine/oxide/VirtualOverlay$1;->this$0:Lcom/dofamine/oxide/VirtualOverlay;

    invoke-static {v2}, Lcom/dofamine/oxide/VirtualOverlay;->access$2000(Lcom/dofamine/oxide/VirtualOverlay;)Landroid/widget/TextView;

    move-result-object v2

    invoke-interface {v1, v2}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V

    iget-object v1, p0, Lcom/dofamine/oxide/VirtualOverlay$1;->this$0:Lcom/dofamine/oxide/VirtualOverlay;

    invoke-static {v1, v5}, Lcom/dofamine/oxide/VirtualOverlay;->access$2002(Lcom/dofamine/oxide/VirtualOverlay;Landroid/widget/TextView;)Landroid/widget/TextView;

    .line 90
    :cond_128
    iget-object v1, p0, Lcom/dofamine/oxide/VirtualOverlay$1;->this$0:Lcom/dofamine/oxide/VirtualOverlay;

    invoke-static {v1}, Lcom/dofamine/oxide/VirtualOverlay;->access$1400(Lcom/dofamine/oxide/VirtualOverlay;)Landroid/widget/TextView;

    move-result-object v1

    if-eqz v1, :cond_16b

    iget-object v1, p0, Lcom/dofamine/oxide/VirtualOverlay$1;->this$0:Lcom/dofamine/oxide/VirtualOverlay;

    invoke-static {v1}, Lcom/dofamine/oxide/VirtualOverlay;->access$1400(Lcom/dofamine/oxide/VirtualOverlay;)Landroid/widget/TextView;

    move-result-object v1

    iget-object v2, p0, Lcom/dofamine/oxide/VirtualOverlay$1;->this$0:Lcom/dofamine/oxide/VirtualOverlay;

    invoke-static {v2}, Lcom/dofamine/oxide/VirtualOverlay;->access$700(Lcom/dofamine/oxide/VirtualOverlay;)Z

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setSelected(Z)V

    iget-object v1, p0, Lcom/dofamine/oxide/VirtualOverlay$1;->this$0:Lcom/dofamine/oxide/VirtualOverlay;

    invoke-static {v1}, Lcom/dofamine/oxide/VirtualOverlay;->access$1400(Lcom/dofamine/oxide/VirtualOverlay;)Landroid/widget/TextView;

    move-result-object v1

    iget-object v2, p0, Lcom/dofamine/oxide/VirtualOverlay$1;->this$0:Lcom/dofamine/oxide/VirtualOverlay;

    invoke-static {v2}, Lcom/dofamine/oxide/VirtualOverlay;->access$700(Lcom/dofamine/oxide/VirtualOverlay;)Z

    move-result v2

    if-eqz v2, :cond_150

    const-string v2, "FC ON"

    goto :goto_152

    :cond_150
    const-string v2, "FC"

    :goto_152
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v1, p0, Lcom/dofamine/oxide/VirtualOverlay$1;->this$0:Lcom/dofamine/oxide/VirtualOverlay;

    invoke-static {v1}, Lcom/dofamine/oxide/VirtualOverlay;->access$1400(Lcom/dofamine/oxide/VirtualOverlay;)Landroid/widget/TextView;

    move-result-object v1

    iget-object v2, p0, Lcom/dofamine/oxide/VirtualOverlay$1;->this$0:Lcom/dofamine/oxide/VirtualOverlay;

    invoke-static {v2}, Lcom/dofamine/oxide/VirtualOverlay;->access$700(Lcom/dofamine/oxide/VirtualOverlay;)Z

    move-result v2

    if-eqz v2, :cond_166

    const-string v2, "\u0412\u044b\u043a\u043b\u044e\u0447\u0438\u0442\u044c \u0444\u0440\u0438\u043a\u0430\u043c"

    goto :goto_168

    :cond_166
    const-string v2, "\u0412\u043a\u043b\u044e\u0447\u0438\u0442\u044c \u0444\u0440\u0438\u043a\u0430\u043c"

    :goto_168
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 91
    :cond_16b
    iget-object v1, p0, Lcom/dofamine/oxide/VirtualOverlay$1;->this$0:Lcom/dofamine/oxide/VirtualOverlay;

    invoke-static {v1}, Lcom/dofamine/oxide/VirtualOverlay;->access$600(Lcom/dofamine/oxide/VirtualOverlay;)Landroid/os/Handler;

    move-result-object v1

    if-nez v0, :cond_17f

    iget-object v0, p0, Lcom/dofamine/oxide/VirtualOverlay$1;->this$0:Lcom/dofamine/oxide/VirtualOverlay;

    invoke-static {v0}, Lcom/dofamine/oxide/VirtualOverlay;->access$700(Lcom/dofamine/oxide/VirtualOverlay;)Z

    move-result v0

    if-eqz v0, :cond_17c

    goto :goto_17f

    :cond_17c
    const-wide/16 v2, 0x20

    goto :goto_181

    :cond_17f
    :goto_17f
    const-wide/16 v2, 0x10

    :goto_181
    invoke-virtual {v1, p0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_184
    .catch Ljava/lang/RuntimeException; {:try_start_4a .. :try_end_184} :catch_187
    .catch Ljava/lang/LinkageError; {:try_start_4a .. :try_end_184} :catch_185

    .line 92
    goto :goto_18d

    :catch_185
    move-exception v0

    goto :goto_188

    :catch_187
    move-exception v0

    :goto_188
    iget-object v1, p0, Lcom/dofamine/oxide/VirtualOverlay$1;->this$0:Lcom/dofamine/oxide/VirtualOverlay;

    invoke-static {v1, v0}, Lcom/dofamine/oxide/VirtualOverlay;->access$500(Lcom/dofamine/oxide/VirtualOverlay;Ljava/lang/Throwable;)V

    .line 93
    :goto_18d
    return-void

    .line 72
    :catch_18e
    move-exception v0

    goto :goto_191

    :catch_190
    move-exception v0

    :goto_191
    iget-object v1, p0, Lcom/dofamine/oxide/VirtualOverlay$1;->this$0:Lcom/dofamine/oxide/VirtualOverlay;

    invoke-static {v1, v0}, Lcom/dofamine/oxide/VirtualOverlay;->access$500(Lcom/dofamine/oxide/VirtualOverlay;Ljava/lang/Throwable;)V

    return-void

    .line 68
    :cond_197
    :goto_197
    return-void
.end method

###### Class com.dofamine.oxide.VirtualOverlay.AnonymousClass2 (com.dofamine.oxide.VirtualOverlay$2)
.class Lcom/dofamine/oxide/VirtualOverlay$2;
.super Ljava/lang/Object;
.source "VirtualOverlay.java"

# interfaces
.implements Landroid/view/TextureView$SurfaceTextureListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/dofamine/oxide/VirtualOverlay;->show()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/dofamine/oxide/VirtualOverlay;


# direct methods
.method constructor <init>(Lcom/dofamine/oxide/VirtualOverlay;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 150
    iput-object p1, p0, Lcom/dofamine/oxide/VirtualOverlay$2;->this$0:Lcom/dofamine/oxide/VirtualOverlay;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSurfaceTextureAvailable(Landroid/graphics/SurfaceTexture;II)V
    .registers 4

    .line 151
    iget-object p2, p0, Lcom/dofamine/oxide/VirtualOverlay$2;->this$0:Lcom/dofamine/oxide/VirtualOverlay;

    new-instance p3, Landroid/view/Surface;

    invoke-direct {p3, p1}, Landroid/view/Surface;-><init>(Landroid/graphics/SurfaceTexture;)V

    invoke-static {p2, p3}, Lcom/dofamine/oxide/VirtualOverlay;->access$2102(Lcom/dofamine/oxide/VirtualOverlay;Landroid/view/Surface;)Landroid/view/Surface;

    iget-object p1, p0, Lcom/dofamine/oxide/VirtualOverlay$2;->this$0:Lcom/dofamine/oxide/VirtualOverlay;

    invoke-static {p1}, Lcom/dofamine/oxide/VirtualOverlay;->access$2200(Lcom/dofamine/oxide/VirtualOverlay;)Ljava/util/concurrent/CountDownLatch;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    return-void
.end method

.method public onSurfaceTextureDestroyed(Landroid/graphics/SurfaceTexture;)Z
    .registers 2

    .line 153
    iget-object p1, p0, Lcom/dofamine/oxide/VirtualOverlay$2;->this$0:Lcom/dofamine/oxide/VirtualOverlay;

    invoke-static {p1}, Lcom/dofamine/oxide/VirtualOverlay;->access$000(Lcom/dofamine/oxide/VirtualOverlay;)Z

    move-result p1

    if-nez p1, :cond_d

    iget-object p1, p0, Lcom/dofamine/oxide/VirtualOverlay$2;->this$0:Lcom/dofamine/oxide/VirtualOverlay;

    invoke-static {p1}, Lcom/dofamine/oxide/VirtualOverlay;->access$2300(Lcom/dofamine/oxide/VirtualOverlay;)V

    :cond_d
    const/4 p1, 0x1

    return p1
.end method

.method public onSurfaceTextureSizeChanged(Landroid/graphics/SurfaceTexture;II)V
    .registers 4

    .line 152
    return-void
.end method

.method public onSurfaceTextureUpdated(Landroid/graphics/SurfaceTexture;)V
    .registers 2

    .line 154
    return-void
.end method

###### Class com.dofamine.oxide.VirtualOverlay.AnonymousClass3 (com.dofamine.oxide.VirtualOverlay$3)
.class Lcom/dofamine/oxide/VirtualOverlay$3;
.super Ljava/lang/Object;
.source "VirtualOverlay.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/dofamine/oxide/VirtualOverlay;->addAction(Ljava/lang/String;II)Landroid/widget/TextView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field dragged:Z

.field px:I

.field py:I

.field final synthetic this$0:Lcom/dofamine/oxide/VirtualOverlay;

.field final synthetic val$action:I

.field final synthetic val$button:Landroid/widget/TextView;

.field final synthetic val$p:Landroid/view/WindowManager$LayoutParams;

.field final synthetic val$positions:Landroid/content/SharedPreferences;

.field final synthetic val$size:I

.field final synthetic val$title:Ljava/lang/String;

.field x:F

.field y:F


# direct methods
.method constructor <init>(Lcom/dofamine/oxide/VirtualOverlay;Landroid/view/WindowManager$LayoutParams;IILandroid/widget/TextView;Landroid/content/SharedPreferences;Ljava/lang/String;)V
    .registers 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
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

    .line 225
    iput-object p2, p0, Lcom/dofamine/oxide/VirtualOverlay$3;->val$p:Landroid/view/WindowManager$LayoutParams;

    iput p3, p0, Lcom/dofamine/oxide/VirtualOverlay$3;->val$action:I

    iput p4, p0, Lcom/dofamine/oxide/VirtualOverlay$3;->val$size:I

    iput-object p5, p0, Lcom/dofamine/oxide/VirtualOverlay$3;->val$button:Landroid/widget/TextView;

    iput-object p6, p0, Lcom/dofamine/oxide/VirtualOverlay$3;->val$positions:Landroid/content/SharedPreferences;

    iput-object p7, p0, Lcom/dofamine/oxide/VirtualOverlay$3;->val$title:Ljava/lang/String;

    iput-object p1, p0, Lcom/dofamine/oxide/VirtualOverlay$3;->this$0:Lcom/dofamine/oxide/VirtualOverlay;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 7

    .line 228
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    const/4 v0, 0x0

    const/4 v1, 0x1

    packed-switch p1, :pswitch_data_104

    .line 239
    return v1

    .line 238
    :pswitch_a
    iget p1, p0, Lcom/dofamine/oxide/VirtualOverlay$3;->val$action:I

    if-ne p1, v1, :cond_11

    invoke-static {v1, v0}, Lcom/dofamine/oxide/LicenseBridge;->virtualAction(IZ)V

    :cond_11
    return v1

    .line 231
    :pswitch_12
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    iget v2, p0, Lcom/dofamine/oxide/VirtualOverlay$3;->x:F

    sub-float/2addr p1, v2

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p2

    iget v2, p0, Lcom/dofamine/oxide/VirtualOverlay$3;->y:F

    sub-float/2addr p2, v2

    .line 232
    mul-float v2, p1, p1

    mul-float v3, p2, p2

    add-float/2addr v2, v3

    const/high16 v3, 0x42800000    # 64.0f

    cmpl-float v2, v2, v3

    if-lez v2, :cond_2d

    iput-boolean v1, p0, Lcom/dofamine/oxide/VirtualOverlay$3;->dragged:Z

    .line 233
    :cond_2d
    iget-boolean v2, p0, Lcom/dofamine/oxide/VirtualOverlay$3;->dragged:Z

    if-eqz v2, :cond_75

    iget v2, p0, Lcom/dofamine/oxide/VirtualOverlay$3;->val$action:I

    if-ne v2, v1, :cond_38

    invoke-static {v1, v0}, Lcom/dofamine/oxide/LicenseBridge;->virtualAction(IZ)V

    :cond_38
    iget-object v0, p0, Lcom/dofamine/oxide/VirtualOverlay$3;->val$p:Landroid/view/WindowManager$LayoutParams;

    iget v2, p0, Lcom/dofamine/oxide/VirtualOverlay$3;->px:I

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    add-int/2addr v2, p1

    iget-object p1, p0, Lcom/dofamine/oxide/VirtualOverlay$3;->this$0:Lcom/dofamine/oxide/VirtualOverlay;

    invoke-static {p1}, Lcom/dofamine/oxide/VirtualOverlay;->access$2400(Lcom/dofamine/oxide/VirtualOverlay;)I

    move-result p1

    iget v3, p0, Lcom/dofamine/oxide/VirtualOverlay$3;->val$size:I

    sub-int/2addr p1, v3

    invoke-static {v2, p1}, Lcom/dofamine/oxide/VirtualOverlay;->access$2500(II)I

    move-result p1

    iput p1, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    iget-object p1, p0, Lcom/dofamine/oxide/VirtualOverlay$3;->val$p:Landroid/view/WindowManager$LayoutParams;

    iget v0, p0, Lcom/dofamine/oxide/VirtualOverlay$3;->py:I

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    add-int/2addr v0, p2

    iget-object p2, p0, Lcom/dofamine/oxide/VirtualOverlay$3;->this$0:Lcom/dofamine/oxide/VirtualOverlay;

    invoke-static {p2}, Lcom/dofamine/oxide/VirtualOverlay;->access$2600(Lcom/dofamine/oxide/VirtualOverlay;)I

    move-result p2

    iget v2, p0, Lcom/dofamine/oxide/VirtualOverlay$3;->val$size:I

    sub-int/2addr p2, v2

    invoke-static {v0, p2}, Lcom/dofamine/oxide/VirtualOverlay;->access$2500(II)I

    move-result p2

    iput p2, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    iget-object p1, p0, Lcom/dofamine/oxide/VirtualOverlay$3;->this$0:Lcom/dofamine/oxide/VirtualOverlay;

    invoke-static {p1}, Lcom/dofamine/oxide/VirtualOverlay;->access$1900(Lcom/dofamine/oxide/VirtualOverlay;)Landroid/view/WindowManager;

    move-result-object p1

    iget-object p2, p0, Lcom/dofamine/oxide/VirtualOverlay$3;->val$button:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/dofamine/oxide/VirtualOverlay$3;->val$p:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {p1, p2, v0}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_75
    return v1

    .line 235
    :pswitch_76
    iget p1, p0, Lcom/dofamine/oxide/VirtualOverlay$3;->val$action:I

    if-ne p1, v1, :cond_7d

    invoke-static {v1, v0}, Lcom/dofamine/oxide/LicenseBridge;->virtualAction(IZ)V

    .line 236
    :cond_7d
    iget-object p1, p0, Lcom/dofamine/oxide/VirtualOverlay$3;->val$positions:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/dofamine/oxide/VirtualOverlay$3;->val$title:Ljava/lang/String;

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v2, "x"

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    iget-object v2, p0, Lcom/dofamine/oxide/VirtualOverlay$3;->val$p:Landroid/view/WindowManager$LayoutParams;

    iget v2, v2, Landroid/view/WindowManager$LayoutParams;->x:I

    invoke-interface {p1, p2, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/dofamine/oxide/VirtualOverlay$3;->val$title:Ljava/lang/String;

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v2, "y"

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    iget-object v2, p0, Lcom/dofamine/oxide/VirtualOverlay$3;->val$p:Landroid/view/WindowManager$LayoutParams;

    iget v2, v2, Landroid/view/WindowManager$LayoutParams;->y:I

    invoke-interface {p1, p2, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 237
    iget-boolean p1, p0, Lcom/dofamine/oxide/VirtualOverlay$3;->dragged:Z

    if-nez p1, :cond_e0

    iget p1, p0, Lcom/dofamine/oxide/VirtualOverlay$3;->val$action:I

    if-nez p1, :cond_cc

    invoke-static {}, Lcom/dofamine/oxide/LicenseBridge;->toggleVirtualFreecam()V

    goto :goto_e0

    :cond_cc
    iget p1, p0, Lcom/dofamine/oxide/VirtualOverlay$3;->val$action:I

    const/4 p2, 0x2

    if-ne p1, p2, :cond_e0

    iget-object p1, p0, Lcom/dofamine/oxide/VirtualOverlay$3;->this$0:Lcom/dofamine/oxide/VirtualOverlay;

    invoke-static {p1}, Lcom/dofamine/oxide/VirtualOverlay;->access$2700(Lcom/dofamine/oxide/VirtualOverlay;)Landroid/content/Context;

    move-result-object p1

    const-string p2, "\u0422\u0435\u043b\u0435\u043f\u043e\u0440\u0442 \u00b7 \u0434\u0435\u043c\u043e"

    invoke-static {p1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :cond_e0
    :goto_e0
    return v1

    .line 229
    :pswitch_e1
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    iput p1, p0, Lcom/dofamine/oxide/VirtualOverlay$3;->x:F

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iput p1, p0, Lcom/dofamine/oxide/VirtualOverlay$3;->y:F

    iget-object p1, p0, Lcom/dofamine/oxide/VirtualOverlay$3;->val$p:Landroid/view/WindowManager$LayoutParams;

    iget p1, p1, Landroid/view/WindowManager$LayoutParams;->x:I

    iput p1, p0, Lcom/dofamine/oxide/VirtualOverlay$3;->px:I

    iget-object p1, p0, Lcom/dofamine/oxide/VirtualOverlay$3;->val$p:Landroid/view/WindowManager$LayoutParams;

    iget p1, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    iput p1, p0, Lcom/dofamine/oxide/VirtualOverlay$3;->py:I

    iput-boolean v0, p0, Lcom/dofamine/oxide/VirtualOverlay$3;->dragged:Z

    iget p1, p0, Lcom/dofamine/oxide/VirtualOverlay$3;->val$action:I

    if-ne p1, v1, :cond_102

    invoke-static {v1, v1}, Lcom/dofamine/oxide/LicenseBridge;->virtualAction(IZ)V

    :cond_102
    return v1

    nop

    :pswitch_data_104
    .packed-switch 0x0
        :pswitch_e1
        :pswitch_76
        :pswitch_12
        :pswitch_a
    .end packed-switch
.end method

###### Class com.dofamine.oxide.VirtualOverlay.AnonymousClass4 (com.dofamine.oxide.VirtualOverlay$4)
.class Lcom/dofamine/oxide/VirtualOverlay$4;
.super Ljava/lang/Object;
.source "VirtualOverlay.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/dofamine/oxide/VirtualOverlay;->addOpener()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field downX:F

.field downY:F

.field dragged:Z

.field startX:I

.field startY:I

.field final synthetic this$0:Lcom/dofamine/oxide/VirtualOverlay;

.field final synthetic val$button:Landroid/widget/ImageButton;

.field final synthetic val$p:Landroid/view/WindowManager$LayoutParams;

.field final synthetic val$size:I

.field final synthetic val$slop:I


# direct methods
.method constructor <init>(Lcom/dofamine/oxide/VirtualOverlay;Landroid/view/WindowManager$LayoutParams;Landroid/widget/ImageButton;II)V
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

    .line 306
    iput-object p2, p0, Lcom/dofamine/oxide/VirtualOverlay$4;->val$p:Landroid/view/WindowManager$LayoutParams;

    iput-object p3, p0, Lcom/dofamine/oxide/VirtualOverlay$4;->val$button:Landroid/widget/ImageButton;

    iput p4, p0, Lcom/dofamine/oxide/VirtualOverlay$4;->val$slop:I

    iput p5, p0, Lcom/dofamine/oxide/VirtualOverlay$4;->val$size:I

    iput-object p1, p0, Lcom/dofamine/oxide/VirtualOverlay$4;->this$0:Lcom/dofamine/oxide/VirtualOverlay;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 8

    .line 311
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    const/4 v0, 0x0

    const/4 v1, 0x1

    packed-switch p1, :pswitch_data_da

    .line 331
    return v1

    .line 329
    :pswitch_a
    iget-object p1, p0, Lcom/dofamine/oxide/VirtualOverlay$4;->val$button:Landroid/widget/ImageButton;

    invoke-virtual {p1, v0}, Landroid/widget/ImageButton;->setPressed(Z)V

    .line 330
    return v1

    .line 317
    :pswitch_10
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    iget v2, p0, Lcom/dofamine/oxide/VirtualOverlay$4;->downX:F

    sub-float/2addr p1, v2

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p2

    iget v2, p0, Lcom/dofamine/oxide/VirtualOverlay$4;->downY:F

    sub-float/2addr p2, v2

    .line 318
    iget-boolean v2, p0, Lcom/dofamine/oxide/VirtualOverlay$4;->dragged:Z

    if-nez v2, :cond_32

    mul-float v2, p1, p1

    mul-float v3, p2, p2

    add-float/2addr v2, v3

    iget v3, p0, Lcom/dofamine/oxide/VirtualOverlay$4;->val$slop:I

    iget v4, p0, Lcom/dofamine/oxide/VirtualOverlay$4;->val$slop:I

    mul-int/2addr v3, v4

    int-to-float v3, v3

    cmpg-float v2, v2, v3

    if-gtz v2, :cond_32

    return v1

    .line 319
    :cond_32
    iput-boolean v1, p0, Lcom/dofamine/oxide/VirtualOverlay$4;->dragged:Z

    iget-object v2, p0, Lcom/dofamine/oxide/VirtualOverlay$4;->val$button:Landroid/widget/ImageButton;

    invoke-virtual {v2, v0}, Landroid/widget/ImageButton;->setPressed(Z)V

    .line 320
    iget-object v0, p0, Lcom/dofamine/oxide/VirtualOverlay$4;->val$p:Landroid/view/WindowManager$LayoutParams;

    iget-object v2, p0, Lcom/dofamine/oxide/VirtualOverlay$4;->this$0:Lcom/dofamine/oxide/VirtualOverlay;

    iget v3, p0, Lcom/dofamine/oxide/VirtualOverlay$4;->startX:I

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    add-int/2addr v3, p1

    iget-object p1, p0, Lcom/dofamine/oxide/VirtualOverlay$4;->this$0:Lcom/dofamine/oxide/VirtualOverlay;

    invoke-static {p1}, Lcom/dofamine/oxide/VirtualOverlay;->access$2400(Lcom/dofamine/oxide/VirtualOverlay;)I

    move-result p1

    iget v4, p0, Lcom/dofamine/oxide/VirtualOverlay$4;->val$size:I

    sub-int/2addr p1, v4

    invoke-static {v3, p1}, Lcom/dofamine/oxide/VirtualOverlay;->access$2500(II)I

    move-result p1

    invoke-static {v2, p1}, Lcom/dofamine/oxide/VirtualOverlay;->access$2802(Lcom/dofamine/oxide/VirtualOverlay;I)I

    move-result p1

    iput p1, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 321
    iget-object p1, p0, Lcom/dofamine/oxide/VirtualOverlay$4;->val$p:Landroid/view/WindowManager$LayoutParams;

    iget-object v0, p0, Lcom/dofamine/oxide/VirtualOverlay$4;->this$0:Lcom/dofamine/oxide/VirtualOverlay;

    iget v2, p0, Lcom/dofamine/oxide/VirtualOverlay$4;->startY:I

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    add-int/2addr v2, p2

    iget-object p2, p0, Lcom/dofamine/oxide/VirtualOverlay$4;->this$0:Lcom/dofamine/oxide/VirtualOverlay;

    invoke-static {p2}, Lcom/dofamine/oxide/VirtualOverlay;->access$2600(Lcom/dofamine/oxide/VirtualOverlay;)I

    move-result p2

    iget v3, p0, Lcom/dofamine/oxide/VirtualOverlay$4;->val$size:I

    sub-int/2addr p2, v3

    invoke-static {v2, p2}, Lcom/dofamine/oxide/VirtualOverlay;->access$2500(II)I

    move-result p2

    invoke-static {v0, p2}, Lcom/dofamine/oxide/VirtualOverlay;->access$2902(Lcom/dofamine/oxide/VirtualOverlay;I)I

    move-result p2

    iput p2, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 322
    iget-object p1, p0, Lcom/dofamine/oxide/VirtualOverlay$4;->this$0:Lcom/dofamine/oxide/VirtualOverlay;

    invoke-static {p1}, Lcom/dofamine/oxide/VirtualOverlay;->access$1900(Lcom/dofamine/oxide/VirtualOverlay;)Landroid/view/WindowManager;

    move-result-object p1

    iget-object p2, p0, Lcom/dofamine/oxide/VirtualOverlay$4;->val$button:Landroid/widget/ImageButton;

    iget-object v0, p0, Lcom/dofamine/oxide/VirtualOverlay$4;->val$p:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {p1, p2, v0}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 323
    return v1

    .line 325
    :pswitch_83
    iget-object p1, p0, Lcom/dofamine/oxide/VirtualOverlay$4;->val$button:Landroid/widget/ImageButton;

    invoke-virtual {p1, v0}, Landroid/widget/ImageButton;->setPressed(Z)V

    .line 326
    iget-object p1, p0, Lcom/dofamine/oxide/VirtualOverlay$4;->this$0:Lcom/dofamine/oxide/VirtualOverlay;

    invoke-static {p1}, Lcom/dofamine/oxide/VirtualOverlay;->access$2700(Lcom/dofamine/oxide/VirtualOverlay;)Landroid/content/Context;

    move-result-object p1

    const-string p2, "overlay-positions"

    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget-object p2, p0, Lcom/dofamine/oxide/VirtualOverlay$4;->val$p:Landroid/view/WindowManager$LayoutParams;

    iget p2, p2, Landroid/view/WindowManager$LayoutParams;->x:I

    const-string v0, "open_x"

    invoke-interface {p1, v0, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget-object p2, p0, Lcom/dofamine/oxide/VirtualOverlay$4;->val$p:Landroid/view/WindowManager$LayoutParams;

    iget p2, p2, Landroid/view/WindowManager$LayoutParams;->y:I

    const-string v0, "open_y"

    invoke-interface {p1, v0, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    iget-boolean p1, p0, Lcom/dofamine/oxide/VirtualOverlay$4;->dragged:Z

    if-nez p1, :cond_b8

    iget-object p1, p0, Lcom/dofamine/oxide/VirtualOverlay$4;->val$button:Landroid/widget/ImageButton;

    invoke-virtual {p1}, Landroid/widget/ImageButton;->performClick()Z

    .line 327
    :cond_b8
    return v1

    .line 313
    :pswitch_b9
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    iput p1, p0, Lcom/dofamine/oxide/VirtualOverlay$4;->downX:F

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iput p1, p0, Lcom/dofamine/oxide/VirtualOverlay$4;->downY:F

    .line 314
    iget-object p1, p0, Lcom/dofamine/oxide/VirtualOverlay$4;->val$p:Landroid/view/WindowManager$LayoutParams;

    iget p1, p1, Landroid/view/WindowManager$LayoutParams;->x:I

    iput p1, p0, Lcom/dofamine/oxide/VirtualOverlay$4;->startX:I

    iget-object p1, p0, Lcom/dofamine/oxide/VirtualOverlay$4;->val$p:Landroid/view/WindowManager$LayoutParams;

    iget p1, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    iput p1, p0, Lcom/dofamine/oxide/VirtualOverlay$4;->startY:I

    iput-boolean v0, p0, Lcom/dofamine/oxide/VirtualOverlay$4;->dragged:Z

    iget-object p1, p0, Lcom/dofamine/oxide/VirtualOverlay$4;->val$button:Landroid/widget/ImageButton;

    invoke-virtual {p1, v1}, Landroid/widget/ImageButton;->setPressed(Z)V

    .line 315
    return v1

    nop

    :pswitch_data_da
    .packed-switch 0x0
        :pswitch_b9
        :pswitch_83
        :pswitch_10
        :pswitch_a
    .end packed-switch
.end method

###### Class com.dofamine.oxide.VirtualOverlay$$ExternalSyntheticLambda1 (com.dofamine.oxide.VirtualOverlay$$ExternalSyntheticLambda1)
.class public final synthetic Lcom/dofamine/oxide/VirtualOverlay$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/VirtualOverlay;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/VirtualOverlay;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/VirtualOverlay$$ExternalSyntheticLambda1;->f$0:Lcom/dofamine/oxide/VirtualOverlay;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/VirtualOverlay$$ExternalSyntheticLambda1;->f$0:Lcom/dofamine/oxide/VirtualOverlay;

    invoke-static {v0}, Lcom/dofamine/oxide/VirtualOverlay;->lambda$refreshVisibility$0(Lcom/dofamine/oxide/VirtualOverlay;)V

    return-void
.end method

###### Class com.dofamine.oxide.VirtualOverlay$$ExternalSyntheticLambda2 (com.dofamine.oxide.VirtualOverlay$$ExternalSyntheticLambda2)
.class public final synthetic Lcom/dofamine/oxide/VirtualOverlay$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 2

    .line 0
    invoke-static {p1}, Lcom/dofamine/oxide/VirtualOverlay;->lambda$addOpener$0(Landroid/view/View;)V

    return-void
.end method

###### Class com.dofamine.oxide.VirtualOverlay$$ExternalSyntheticLambda3 (com.dofamine.oxide.VirtualOverlay$$ExternalSyntheticLambda3)
.class public final synthetic Lcom/dofamine/oxide/VirtualOverlay$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/VirtualOverlay;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/VirtualOverlay;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/VirtualOverlay$$ExternalSyntheticLambda3;->f$0:Lcom/dofamine/oxide/VirtualOverlay;

    return-void
.end method


# virtual methods
.method public final onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/VirtualOverlay$$ExternalSyntheticLambda3;->f$0:Lcom/dofamine/oxide/VirtualOverlay;

    invoke-virtual {v0, p1, p2}, Lcom/dofamine/oxide/VirtualOverlay;->lambda$show$0$com-dofamine-oxide-VirtualOverlay(Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

###### Class com.dofamine.oxide.VirtualOverlay$$ExternalSyntheticLambda4 (com.dofamine.oxide.VirtualOverlay$$ExternalSyntheticLambda4)
.class public final synthetic Lcom/dofamine/oxide/VirtualOverlay$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/dofamine/oxide/VirtualOverlay;


# direct methods
.method public synthetic constructor <init>(Lcom/dofamine/oxide/VirtualOverlay;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/VirtualOverlay$$ExternalSyntheticLambda4;->f$0:Lcom/dofamine/oxide/VirtualOverlay;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/dofamine/oxide/VirtualOverlay$$ExternalSyntheticLambda4;->f$0:Lcom/dofamine/oxide/VirtualOverlay;

    invoke-static {v0}, Lcom/dofamine/oxide/VirtualOverlay;->$r8$lambda$vueOTySRmncShjHdmF9A2PgJFJs(Lcom/dofamine/oxide/VirtualOverlay;)V

    return-void
.end method
