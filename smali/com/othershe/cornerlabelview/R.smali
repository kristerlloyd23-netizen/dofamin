###### Class com.othershe.cornerlabelview.R (com.othershe.cornerlabelview.R)
.class public final Lcom/othershe/cornerlabelview/R;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/othershe/cornerlabelview/R$attr;,
        Lcom/othershe/cornerlabelview/R$id;,
        Lcom/othershe/cornerlabelview/R$string;,
        Lcom/othershe/cornerlabelview/R$styleable;
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

###### Class com.othershe.cornerlabelview.R.attr (com.othershe.cornerlabelview.R$attr)
.class public final Lcom/othershe/cornerlabelview/R$attr;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/othershe/cornerlabelview/R;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "attr"
.end annotation


# static fields
.field public static final bg_color:I = 0x7f03005f

.field public static final margin_lean_side:I = 0x7f030243

.field public static final position:I = 0x7f0302c6

.field public static final side_length:I = 0x7f03030e

.field public static final text:I = 0x7f030365

.field public static final text_color:I = 0x7f030384

.field public static final text_size:I = 0x7f030385


# direct methods
.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

###### Class com.othershe.cornerlabelview.R.id (com.othershe.cornerlabelview.R$id)
.class public final Lcom/othershe/cornerlabelview/R$id;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/othershe/cornerlabelview/R;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "id"
.end annotation


# static fields
.field public static final left_bottom:I = 0x7f0800ea

.field public static final left_top:I = 0x7f0800eb

.field public static final right_bottom:I = 0x7f080168

.field public static final right_top:I = 0x7f08016b


# direct methods
.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

###### Class com.othershe.cornerlabelview.R.string (com.othershe.cornerlabelview.R$string)
.class public final Lcom/othershe/cornerlabelview/R$string;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/othershe/cornerlabelview/R;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "string"
.end annotation


# static fields
.field public static final app_name:I = 0x7f0f0023


# direct methods
.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

###### Class com.othershe.cornerlabelview.R.styleable (com.othershe.cornerlabelview.R$styleable)
.class public final Lcom/othershe/cornerlabelview/R$styleable;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/othershe/cornerlabelview/R;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "styleable"
.end annotation


# static fields
.field public static final CornerLabelView:[I

.field public static final CornerLabelView_bg_color:I = 0x0

.field public static final CornerLabelView_margin_lean_side:I = 0x1

.field public static final CornerLabelView_position:I = 0x2

.field public static final CornerLabelView_side_length:I = 0x3

.field public static final CornerLabelView_text:I = 0x4

.field public static final CornerLabelView_text_color:I = 0x5

.field public static final CornerLabelView_text_size:I = 0x6


# direct methods
.method public static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x7

    new-array v0, v0, [I

    fill-array-data v0, :array_a

    sput-object v0, Lcom/othershe/cornerlabelview/R$styleable;->CornerLabelView:[I

    return-void

    nop

    :array_a
    .array-data 4
        0x7f03005f
        0x7f030243
        0x7f0302c6
        0x7f03030e
        0x7f030365
        0x7f030384
        0x7f030385
    .end array-data
.end method

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
