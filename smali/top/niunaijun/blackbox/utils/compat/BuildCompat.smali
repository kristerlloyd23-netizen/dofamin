###### Class top.niunaijun.blackbox.utils.compat.BuildCompat (top.niunaijun.blackbox.utils.compat.BuildCompat)
.class public Ltop/niunaijun/blackbox/utils/compat/BuildCompat;
.super Ljava/lang/Object;
.source "BuildCompat.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ltop/niunaijun/blackbox/utils/compat/BuildCompat$ROMType;
    }
.end annotation


# static fields
.field private static sRomType:Ltop/niunaijun/blackbox/utils/compat/BuildCompat$ROMType;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getPreviewSDKInt()I
    .registers 2

    .line 8
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-lt v0, v1, :cond_9

    .line 10
    :try_start_6
    sget v0, Landroid/os/Build$VERSION;->PREVIEW_SDK_INT:I
    :try_end_8
    .catchall {:try_start_6 .. :try_end_8} :catchall_9

    return v0

    :catchall_9
    :cond_9
    const/4 v0, 0x0

    return v0
.end method

.method public static getROMType()Ltop/niunaijun/blackbox/utils/compat/BuildCompat$ROMType;
    .registers 1

    .line 105
    sget-object v0, Ltop/niunaijun/blackbox/utils/compat/BuildCompat;->sRomType:Ltop/niunaijun/blackbox/utils/compat/BuildCompat$ROMType;

    if-nez v0, :cond_60

    .line 106
    invoke-static {}, Ltop/niunaijun/blackbox/utils/compat/BuildCompat;->isEMUI()Z

    move-result v0

    if-eqz v0, :cond_f

    .line 107
    sget-object v0, Ltop/niunaijun/blackbox/utils/compat/BuildCompat$ROMType;->EMUI:Ltop/niunaijun/blackbox/utils/compat/BuildCompat$ROMType;

    sput-object v0, Ltop/niunaijun/blackbox/utils/compat/BuildCompat;->sRomType:Ltop/niunaijun/blackbox/utils/compat/BuildCompat$ROMType;

    goto :goto_60

    .line 108
    :cond_f
    invoke-static {}, Ltop/niunaijun/blackbox/utils/compat/BuildCompat;->isMIUI()Z

    move-result v0

    if-eqz v0, :cond_1a

    .line 109
    sget-object v0, Ltop/niunaijun/blackbox/utils/compat/BuildCompat$ROMType;->MIUI:Ltop/niunaijun/blackbox/utils/compat/BuildCompat$ROMType;

    sput-object v0, Ltop/niunaijun/blackbox/utils/compat/BuildCompat;->sRomType:Ltop/niunaijun/blackbox/utils/compat/BuildCompat$ROMType;

    goto :goto_60

    .line 110
    :cond_1a
    invoke-static {}, Ltop/niunaijun/blackbox/utils/compat/BuildCompat;->isFlyme()Z

    move-result v0

    if-eqz v0, :cond_25

    .line 111
    sget-object v0, Ltop/niunaijun/blackbox/utils/compat/BuildCompat$ROMType;->FLYME:Ltop/niunaijun/blackbox/utils/compat/BuildCompat$ROMType;

    sput-object v0, Ltop/niunaijun/blackbox/utils/compat/BuildCompat;->sRomType:Ltop/niunaijun/blackbox/utils/compat/BuildCompat$ROMType;

    goto :goto_60

    .line 112
    :cond_25
    invoke-static {}, Ltop/niunaijun/blackbox/utils/compat/BuildCompat;->isColorOS()Z

    move-result v0

    if-eqz v0, :cond_30

    .line 113
    sget-object v0, Ltop/niunaijun/blackbox/utils/compat/BuildCompat$ROMType;->COLOR_OS:Ltop/niunaijun/blackbox/utils/compat/BuildCompat$ROMType;

    sput-object v0, Ltop/niunaijun/blackbox/utils/compat/BuildCompat;->sRomType:Ltop/niunaijun/blackbox/utils/compat/BuildCompat$ROMType;

    goto :goto_60

    .line 114
    :cond_30
    invoke-static {}, Ltop/niunaijun/blackbox/utils/compat/BuildCompat;->is360UI()Z

    move-result v0

    if-eqz v0, :cond_3b

    .line 115
    sget-object v0, Ltop/niunaijun/blackbox/utils/compat/BuildCompat$ROMType;->_360:Ltop/niunaijun/blackbox/utils/compat/BuildCompat$ROMType;

    sput-object v0, Ltop/niunaijun/blackbox/utils/compat/BuildCompat;->sRomType:Ltop/niunaijun/blackbox/utils/compat/BuildCompat$ROMType;

    goto :goto_60

    .line 116
    :cond_3b
    invoke-static {}, Ltop/niunaijun/blackbox/utils/compat/BuildCompat;->isLetv()Z

    move-result v0

    if-eqz v0, :cond_46

    .line 117
    sget-object v0, Ltop/niunaijun/blackbox/utils/compat/BuildCompat$ROMType;->LETV:Ltop/niunaijun/blackbox/utils/compat/BuildCompat$ROMType;

    sput-object v0, Ltop/niunaijun/blackbox/utils/compat/BuildCompat;->sRomType:Ltop/niunaijun/blackbox/utils/compat/BuildCompat$ROMType;

    goto :goto_60

    .line 118
    :cond_46
    invoke-static {}, Ltop/niunaijun/blackbox/utils/compat/BuildCompat;->isVivo()Z

    move-result v0

    if-eqz v0, :cond_51

    .line 119
    sget-object v0, Ltop/niunaijun/blackbox/utils/compat/BuildCompat$ROMType;->VIVO:Ltop/niunaijun/blackbox/utils/compat/BuildCompat$ROMType;

    sput-object v0, Ltop/niunaijun/blackbox/utils/compat/BuildCompat;->sRomType:Ltop/niunaijun/blackbox/utils/compat/BuildCompat$ROMType;

    goto :goto_60

    .line 120
    :cond_51
    invoke-static {}, Ltop/niunaijun/blackbox/utils/compat/BuildCompat;->isSamsung()Z

    move-result v0

    if-eqz v0, :cond_5c

    .line 121
    sget-object v0, Ltop/niunaijun/blackbox/utils/compat/BuildCompat$ROMType;->SAMSUNG:Ltop/niunaijun/blackbox/utils/compat/BuildCompat$ROMType;

    sput-object v0, Ltop/niunaijun/blackbox/utils/compat/BuildCompat;->sRomType:Ltop/niunaijun/blackbox/utils/compat/BuildCompat$ROMType;

    goto :goto_60

    .line 123
    :cond_5c
    sget-object v0, Ltop/niunaijun/blackbox/utils/compat/BuildCompat$ROMType;->OTHER:Ltop/niunaijun/blackbox/utils/compat/BuildCompat$ROMType;

    sput-object v0, Ltop/niunaijun/blackbox/utils/compat/BuildCompat;->sRomType:Ltop/niunaijun/blackbox/utils/compat/BuildCompat$ROMType;

    .line 126
    :cond_60
    :goto_60
    sget-object v0, Ltop/niunaijun/blackbox/utils/compat/BuildCompat;->sRomType:Ltop/niunaijun/blackbox/utils/compat/BuildCompat$ROMType;

    return-object v0
.end method

.method public static is360UI()Z
    .registers 2

    const-string v0, "ro.build.uiversion"

    .line 89
    invoke-static {v0}, Ltop/niunaijun/blackbox/utils/compat/SystemPropertiesCompat;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_16

    .line 90
    invoke-virtual {v0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v0

    const-string v1, "360UI"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_16

    const/4 v0, 0x1

    goto :goto_17

    :cond_16
    const/4 v0, 0x0

    :goto_17
    return v0
.end method

.method public static isColorOS()Z
    .registers 1

    const-string v0, "ro.build.version.opporom"

    .line 84
    invoke-static {v0}, Ltop/niunaijun/blackbox/utils/compat/SystemPropertiesCompat;->isExist(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_13

    const-string v0, "ro.rom.different.version"

    .line 85
    invoke-static {v0}, Ltop/niunaijun/blackbox/utils/compat/SystemPropertiesCompat;->isExist(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_11

    goto :goto_13

    :cond_11
    const/4 v0, 0x0

    goto :goto_14

    :cond_13
    :goto_13
    const/4 v0, 0x1

    :goto_14
    return v0
.end method

.method public static isEMUI()Z
    .registers 3

    .line 68
    sget-object v0, Landroid/os/Build;->DISPLAY:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v0

    const-string v1, "EMUI"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_10

    return v1

    :cond_10
    const-string v0, "ro.build.version.emui"

    .line 71
    invoke-static {v0}, Ltop/niunaijun/blackbox/utils/compat/SystemPropertiesCompat;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_21

    const-string v2, "EmotionUI"

    .line 72
    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_21

    goto :goto_22

    :cond_21
    const/4 v1, 0x0

    :goto_22
    return v1
.end method

.method public static isFlyme()Z
    .registers 2

    .line 80
    sget-object v0, Landroid/os/Build;->DISPLAY:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    const-string v1, "flyme"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    return v0
.end method

.method public static isL()Z
    .registers 2

    .line 60
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x15

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    return v0
.end method

.method public static isLetv()Z
    .registers 2

    .line 94
    sget-object v0, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    const-string v1, "Letv"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public static isM()Z
    .registers 2

    .line 55
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    return v0
.end method

.method public static isMIUI()Z
    .registers 2

    const-string v0, "ro.miui.ui.version.code"

    const/4 v1, 0x0

    .line 76
    invoke-static {v0, v1}, Ltop/niunaijun/blackbox/utils/compat/SystemPropertiesCompat;->getInt(Ljava/lang/String;I)I

    move-result v0

    if-lez v0, :cond_a

    const/4 v1, 0x1

    :cond_a
    return v1
.end method

.method public static isN()Z
    .registers 3

    .line 50
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/4 v1, 0x1

    const/16 v2, 0x18

    if-ge v0, v2, :cond_13

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x17

    if-lt v0, v2, :cond_12

    sget v0, Landroid/os/Build$VERSION;->PREVIEW_SDK_INT:I

    if-ne v0, v1, :cond_12

    goto :goto_13

    :cond_12
    const/4 v1, 0x0

    :cond_13
    :goto_13
    return v1
.end method

.method public static isN_MR1()Z
    .registers 3

    .line 45
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/4 v1, 0x1

    const/16 v2, 0x19

    if-ge v0, v2, :cond_13

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x18

    if-lt v0, v2, :cond_12

    sget v0, Landroid/os/Build$VERSION;->PREVIEW_SDK_INT:I

    if-ne v0, v1, :cond_12

    goto :goto_13

    :cond_12
    const/4 v1, 0x0

    :cond_13
    :goto_13
    return v1
.end method

.method public static isOreo()Z
    .registers 3

    .line 40
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/4 v1, 0x1

    const/16 v2, 0x1a

    if-ge v0, v2, :cond_13

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x19

    if-lt v0, v2, :cond_12

    sget v0, Landroid/os/Build$VERSION;->PREVIEW_SDK_INT:I

    if-ne v0, v1, :cond_12

    goto :goto_13

    :cond_12
    const/4 v1, 0x0

    :cond_13
    :goto_13
    return v1
.end method

.method public static isPie()Z
    .registers 3

    .line 35
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/4 v1, 0x1

    const/16 v2, 0x1c

    if-ge v0, v2, :cond_13

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1b

    if-lt v0, v2, :cond_12

    sget v0, Landroid/os/Build$VERSION;->PREVIEW_SDK_INT:I

    if-ne v0, v1, :cond_12

    goto :goto_13

    :cond_12
    const/4 v1, 0x0

    :cond_13
    :goto_13
    return v1
.end method

.method public static isQ()Z
    .registers 3

    .line 30
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/4 v1, 0x1

    const/16 v2, 0x1d

    if-ge v0, v2, :cond_13

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1c

    if-lt v0, v2, :cond_12

    sget v0, Landroid/os/Build$VERSION;->PREVIEW_SDK_INT:I

    if-ne v0, v1, :cond_12

    goto :goto_13

    :cond_12
    const/4 v1, 0x0

    :cond_13
    :goto_13
    return v1
.end method

.method public static isR()Z
    .registers 3

    .line 25
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/4 v1, 0x1

    const/16 v2, 0x1e

    if-ge v0, v2, :cond_13

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1d

    if-lt v0, v2, :cond_12

    sget v0, Landroid/os/Build$VERSION;->PREVIEW_SDK_INT:I

    if-ne v0, v1, :cond_12

    goto :goto_13

    :cond_12
    const/4 v1, 0x0

    :cond_13
    :goto_13
    return v1
.end method

.method public static isS()Z
    .registers 3

    .line 20
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/4 v1, 0x1

    const/16 v2, 0x1f

    if-ge v0, v2, :cond_13

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1e

    if-lt v0, v2, :cond_12

    sget v0, Landroid/os/Build$VERSION;->PREVIEW_SDK_INT:I

    if-ne v0, v1, :cond_12

    goto :goto_13

    :cond_12
    const/4 v1, 0x0

    :cond_13
    :goto_13
    return v1
.end method

.method public static isSamsung()Z
    .registers 2

    .line 64
    sget-object v0, Landroid/os/Build;->BRAND:Ljava/lang/String;

    const-string v1, "samsung"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_15

    sget-object v0, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_13

    goto :goto_15

    :cond_13
    const/4 v0, 0x0

    goto :goto_16

    :cond_15
    :goto_15
    const/4 v0, 0x1

    :goto_16
    return v0
.end method

.method public static isVivo()Z
    .registers 1

    const-string v0, "ro.vivo.os.build.display.id"

    .line 98
    invoke-static {v0}, Ltop/niunaijun/blackbox/utils/compat/SystemPropertiesCompat;->isExist(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

###### Class top.niunaijun.blackbox.utils.compat.BuildCompat.ROMType (top.niunaijun.blackbox.utils.compat.BuildCompat$ROMType)
.class public final enum Ltop/niunaijun/blackbox/utils/compat/BuildCompat$ROMType;
.super Ljava/lang/Enum;
.source "BuildCompat.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/utils/compat/BuildCompat;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "ROMType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Ltop/niunaijun/blackbox/utils/compat/BuildCompat$ROMType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Ltop/niunaijun/blackbox/utils/compat/BuildCompat$ROMType;

.field public static final enum COLOR_OS:Ltop/niunaijun/blackbox/utils/compat/BuildCompat$ROMType;

.field public static final enum EMUI:Ltop/niunaijun/blackbox/utils/compat/BuildCompat$ROMType;

.field public static final enum FLYME:Ltop/niunaijun/blackbox/utils/compat/BuildCompat$ROMType;

.field public static final enum LETV:Ltop/niunaijun/blackbox/utils/compat/BuildCompat$ROMType;

.field public static final enum MIUI:Ltop/niunaijun/blackbox/utils/compat/BuildCompat$ROMType;

.field public static final enum OTHER:Ltop/niunaijun/blackbox/utils/compat/BuildCompat$ROMType;

.field public static final enum SAMSUNG:Ltop/niunaijun/blackbox/utils/compat/BuildCompat$ROMType;

.field public static final enum VIVO:Ltop/niunaijun/blackbox/utils/compat/BuildCompat$ROMType;

.field public static final enum _360:Ltop/niunaijun/blackbox/utils/compat/BuildCompat$ROMType;


# direct methods
.method static constructor <clinit>()V
    .registers 12

    .line 130
    new-instance v0, Ltop/niunaijun/blackbox/utils/compat/BuildCompat$ROMType;

    const-string v1, "EMUI"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ltop/niunaijun/blackbox/utils/compat/BuildCompat$ROMType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ltop/niunaijun/blackbox/utils/compat/BuildCompat$ROMType;->EMUI:Ltop/niunaijun/blackbox/utils/compat/BuildCompat$ROMType;

    .line 131
    new-instance v0, Ltop/niunaijun/blackbox/utils/compat/BuildCompat$ROMType;

    const-string v1, "MIUI"

    const/4 v3, 0x1

    invoke-direct {v0, v1, v3}, Ltop/niunaijun/blackbox/utils/compat/BuildCompat$ROMType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ltop/niunaijun/blackbox/utils/compat/BuildCompat$ROMType;->MIUI:Ltop/niunaijun/blackbox/utils/compat/BuildCompat$ROMType;

    .line 132
    new-instance v0, Ltop/niunaijun/blackbox/utils/compat/BuildCompat$ROMType;

    const-string v1, "FLYME"

    const/4 v4, 0x2

    invoke-direct {v0, v1, v4}, Ltop/niunaijun/blackbox/utils/compat/BuildCompat$ROMType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ltop/niunaijun/blackbox/utils/compat/BuildCompat$ROMType;->FLYME:Ltop/niunaijun/blackbox/utils/compat/BuildCompat$ROMType;

    .line 133
    new-instance v0, Ltop/niunaijun/blackbox/utils/compat/BuildCompat$ROMType;

    const-string v1, "COLOR_OS"

    const/4 v5, 0x3

    invoke-direct {v0, v1, v5}, Ltop/niunaijun/blackbox/utils/compat/BuildCompat$ROMType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ltop/niunaijun/blackbox/utils/compat/BuildCompat$ROMType;->COLOR_OS:Ltop/niunaijun/blackbox/utils/compat/BuildCompat$ROMType;

    .line 134
    new-instance v0, Ltop/niunaijun/blackbox/utils/compat/BuildCompat$ROMType;

    const-string v1, "LETV"

    const/4 v6, 0x4

    invoke-direct {v0, v1, v6}, Ltop/niunaijun/blackbox/utils/compat/BuildCompat$ROMType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ltop/niunaijun/blackbox/utils/compat/BuildCompat$ROMType;->LETV:Ltop/niunaijun/blackbox/utils/compat/BuildCompat$ROMType;

    .line 135
    new-instance v0, Ltop/niunaijun/blackbox/utils/compat/BuildCompat$ROMType;

    const-string v1, "VIVO"

    const/4 v7, 0x5

    invoke-direct {v0, v1, v7}, Ltop/niunaijun/blackbox/utils/compat/BuildCompat$ROMType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ltop/niunaijun/blackbox/utils/compat/BuildCompat$ROMType;->VIVO:Ltop/niunaijun/blackbox/utils/compat/BuildCompat$ROMType;

    .line 136
    new-instance v0, Ltop/niunaijun/blackbox/utils/compat/BuildCompat$ROMType;

    const-string v1, "_360"

    const/4 v8, 0x6

    invoke-direct {v0, v1, v8}, Ltop/niunaijun/blackbox/utils/compat/BuildCompat$ROMType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ltop/niunaijun/blackbox/utils/compat/BuildCompat$ROMType;->_360:Ltop/niunaijun/blackbox/utils/compat/BuildCompat$ROMType;

    .line 137
    new-instance v0, Ltop/niunaijun/blackbox/utils/compat/BuildCompat$ROMType;

    const-string v1, "SAMSUNG"

    const/4 v9, 0x7

    invoke-direct {v0, v1, v9}, Ltop/niunaijun/blackbox/utils/compat/BuildCompat$ROMType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ltop/niunaijun/blackbox/utils/compat/BuildCompat$ROMType;->SAMSUNG:Ltop/niunaijun/blackbox/utils/compat/BuildCompat$ROMType;

    .line 138
    new-instance v0, Ltop/niunaijun/blackbox/utils/compat/BuildCompat$ROMType;

    const-string v1, "OTHER"

    const/16 v10, 0x8

    invoke-direct {v0, v1, v10}, Ltop/niunaijun/blackbox/utils/compat/BuildCompat$ROMType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ltop/niunaijun/blackbox/utils/compat/BuildCompat$ROMType;->OTHER:Ltop/niunaijun/blackbox/utils/compat/BuildCompat$ROMType;

    const/16 v1, 0x9

    new-array v1, v1, [Ltop/niunaijun/blackbox/utils/compat/BuildCompat$ROMType;

    .line 129
    sget-object v11, Ltop/niunaijun/blackbox/utils/compat/BuildCompat$ROMType;->EMUI:Ltop/niunaijun/blackbox/utils/compat/BuildCompat$ROMType;

    aput-object v11, v1, v2

    sget-object v2, Ltop/niunaijun/blackbox/utils/compat/BuildCompat$ROMType;->MIUI:Ltop/niunaijun/blackbox/utils/compat/BuildCompat$ROMType;

    aput-object v2, v1, v3

    sget-object v2, Ltop/niunaijun/blackbox/utils/compat/BuildCompat$ROMType;->FLYME:Ltop/niunaijun/blackbox/utils/compat/BuildCompat$ROMType;

    aput-object v2, v1, v4

    sget-object v2, Ltop/niunaijun/blackbox/utils/compat/BuildCompat$ROMType;->COLOR_OS:Ltop/niunaijun/blackbox/utils/compat/BuildCompat$ROMType;

    aput-object v2, v1, v5

    sget-object v2, Ltop/niunaijun/blackbox/utils/compat/BuildCompat$ROMType;->LETV:Ltop/niunaijun/blackbox/utils/compat/BuildCompat$ROMType;

    aput-object v2, v1, v6

    sget-object v2, Ltop/niunaijun/blackbox/utils/compat/BuildCompat$ROMType;->VIVO:Ltop/niunaijun/blackbox/utils/compat/BuildCompat$ROMType;

    aput-object v2, v1, v7

    sget-object v2, Ltop/niunaijun/blackbox/utils/compat/BuildCompat$ROMType;->_360:Ltop/niunaijun/blackbox/utils/compat/BuildCompat$ROMType;

    aput-object v2, v1, v8

    sget-object v2, Ltop/niunaijun/blackbox/utils/compat/BuildCompat$ROMType;->SAMSUNG:Ltop/niunaijun/blackbox/utils/compat/BuildCompat$ROMType;

    aput-object v2, v1, v9

    aput-object v0, v1, v10

    sput-object v1, Ltop/niunaijun/blackbox/utils/compat/BuildCompat$ROMType;->$VALUES:[Ltop/niunaijun/blackbox/utils/compat/BuildCompat$ROMType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 129
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Ltop/niunaijun/blackbox/utils/compat/BuildCompat$ROMType;
    .registers 2

    .line 129
    const-class v0, Ltop/niunaijun/blackbox/utils/compat/BuildCompat$ROMType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Ltop/niunaijun/blackbox/utils/compat/BuildCompat$ROMType;

    return-object p0
.end method

.method public static values()[Ltop/niunaijun/blackbox/utils/compat/BuildCompat$ROMType;
    .registers 1

    .line 129
    sget-object v0, Ltop/niunaijun/blackbox/utils/compat/BuildCompat$ROMType;->$VALUES:[Ltop/niunaijun/blackbox/utils/compat/BuildCompat$ROMType;

    invoke-virtual {v0}, [Ltop/niunaijun/blackbox/utils/compat/BuildCompat$ROMType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ltop/niunaijun/blackbox/utils/compat/BuildCompat$ROMType;

    return-object v0
.end method
