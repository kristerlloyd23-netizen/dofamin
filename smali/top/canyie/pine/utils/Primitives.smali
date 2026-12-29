###### Class top.canyie.pine.utils.Primitives (top.canyie.pine.utils.Primitives)
.class public final Ltop/canyie/pine/utils/Primitives;
.super Ljava/lang/Object;
.source "Primitives.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "Primitives"

.field private static classAccessFlagsField:Ljava/lang/reflect/Field;

.field private static putObject:Ljava/lang/reflect/Method;

.field private static shadowKlassField:Ljava/lang/reflect/Field;

.field private static superClassField:Ljava/lang/reflect/Field;

.field private static triedGetShadowKlassField:Z

.field private static unsafe:Ljava/lang/Object;

.field private static unsafeClass:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static bytes2Int([B)I
    .registers 3

    const/4 v0, 0x0

    .line 130
    aget-byte v0, p0, v0

    and-int/lit16 v0, v0, 0xff

    const/4 v1, 0x1

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    const/4 v1, 0x2

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr v0, v1

    const/4 v1, 0x3

    aget-byte p0, p0, v1

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x18

    or-int/2addr p0, v0

    return p0
.end method

.method public static currentArtThread()J
    .registers 2

    .line 26
    invoke-static {}, Ltop/canyie/pine/Pine;->ensureInitialized()V

    .line 27
    invoke-static {}, Ltop/canyie/pine/Pine;->currentArtThread0()J

    move-result-wide v0

    return-wide v0
.end method

.method private static ensureUnsafeReady()V
    .registers 3

    .line 178
    sget-object v0, Ltop/canyie/pine/utils/Primitives;->unsafe:Ljava/lang/Object;

    if-eqz v0, :cond_5

    return-void

    :cond_5
    :try_start_5
    const-string v0, "sun.misc.Unsafe"

    .line 180
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    sput-object v0, Ltop/canyie/pine/utils/Primitives;->unsafeClass:Ljava/lang/Class;

    .line 181
    invoke-static {}, Ltop/canyie/pine/utils/Primitives;->getUnsafe()Ljava/lang/Object;

    move-result-object v0

    sput-object v0, Ltop/canyie/pine/utils/Primitives;->unsafe:Ljava/lang/Object;
    :try_end_13
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_13} :catch_14

    return-void

    :catch_14
    move-exception v0

    .line 183
    new-instance v1, Ljava/lang/RuntimeException;

    const-string v2, "Unsafe API is unavailable"

    invoke-direct {v1, v2, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method public static evenUp(I)I
    .registers 3

    and-int/lit8 v0, p0, 0x1

    const/4 v1, 0x1

    if-ne v0, v1, :cond_7

    add-int/lit8 p0, p0, 0x1

    :cond_7
    return p0
.end method

.method public static floats2Double(FF)D
    .registers 2

    .line 146
    invoke-static {p0}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result p0

    invoke-static {p1}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result p1

    invoke-static {p0, p1}, Ltop/canyie/pine/utils/Primitives;->ints2Long(II)J

    move-result-wide p0

    invoke-static {p0, p1}, Ljava/lang/Double;->longBitsToDouble(J)D

    move-result-wide p0

    return-wide p0
.end method

.method public static getFieldOffset(Ljava/lang/reflect/Field;)I
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 v0, 0x1

    .line 78
    :try_start_1
    const-class v1, Ljava/lang/reflect/Field;

    const-string v2, "offset"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 79
    invoke-virtual {v1, v0}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 80
    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result p0
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_10} :catch_11

    return p0

    :catch_11
    const/4 v1, 0x0

    .line 86
    :try_start_12
    const-class v2, Ljava/lang/reflect/Field;

    const-string v3, "getOffset"

    new-array v4, v1, [Ljava/lang/Class;

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 87
    invoke-virtual {v2, v0}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    new-array v3, v1, [Ljava/lang/Object;

    .line 88
    invoke-virtual {v2, p0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result p0
    :try_end_2b
    .catch Ljava/lang/Exception; {:try_start_12 .. :try_end_2b} :catch_2c

    return p0

    .line 94
    :catch_2c
    invoke-static {}, Ltop/canyie/pine/utils/Primitives;->ensureUnsafeReady()V

    .line 95
    sget-object v2, Ltop/canyie/pine/utils/Primitives;->unsafeClass:Ljava/lang/Class;

    new-array v3, v0, [Ljava/lang/Class;

    const-class v4, Ljava/lang/reflect/Field;

    aput-object v4, v3, v1

    const-string v4, "objectFieldOffset"

    invoke-virtual {v2, v4, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 96
    invoke-virtual {v2, v0}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 97
    sget-object v3, Ltop/canyie/pine/utils/Primitives;->unsafe:Ljava/lang/Object;

    new-array v0, v0, [Ljava/lang/Object;

    aput-object p0, v0, v1

    invoke-virtual {v2, v3, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method

.method private static getUnsafe()Ljava/lang/Object;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 159
    :try_start_2
    sget-object v2, Ltop/canyie/pine/utils/Primitives;->unsafeClass:Ljava/lang/Class;

    const-string v3, "getUnsafe"

    const/4 v4, 0x0

    new-array v5, v4, [Ljava/lang/Class;

    invoke-virtual {v2, v3, v5}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 160
    invoke-virtual {v2, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    new-array v3, v4, [Ljava/lang/Object;

    .line 161
    invoke-virtual {v2, v0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_16
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_16} :catch_17

    return-object v0

    .line 168
    :catch_17
    :try_start_17
    sget-object v2, Ltop/canyie/pine/utils/Primitives;->unsafeClass:Ljava/lang/Class;

    const-string v3, "theUnsafe"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2
    :try_end_1f
    .catch Ljava/lang/NoSuchFieldException; {:try_start_17 .. :try_end_1f} :catch_20

    goto :goto_28

    .line 171
    :catch_20
    sget-object v2, Ltop/canyie/pine/utils/Primitives;->unsafeClass:Ljava/lang/Class;

    const-string v3, "THE_ONE"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    .line 173
    :goto_28
    invoke-virtual {v2, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 174
    invoke-virtual {v2, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public static int2Bytes(I)[B
    .registers 4

    const/4 v0, 0x4

    new-array v0, v0, [B

    and-int/lit16 v1, p0, 0xff

    int-to-byte v1, v1

    const/4 v2, 0x0

    aput-byte v1, v0, v2

    shr-int/lit8 v1, p0, 0x8

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    const/4 v2, 0x1

    aput-byte v1, v0, v2

    shr-int/lit8 v1, p0, 0x10

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    const/4 v2, 0x2

    aput-byte v1, v0, v2

    shr-int/lit8 p0, p0, 0x18

    and-int/lit16 p0, p0, 0xff

    int-to-byte p0, p0

    const/4 v1, 0x3

    aput-byte p0, v0, v1

    return-object v0
.end method

.method public static ints2Double(II)D
    .registers 2

    .line 142
    invoke-static {p0, p1}, Ltop/canyie/pine/utils/Primitives;->ints2Long(II)J

    move-result-wide p0

    invoke-static {p0, p1}, Ljava/lang/Double;->longBitsToDouble(J)D

    move-result-wide p0

    return-wide p0
.end method

.method public static ints2Long(II)J
    .registers 6

    int-to-long v0, p1

    const/16 p1, 0x20

    shl-long/2addr v0, p1

    int-to-long p0, p0

    const-wide v2, 0xffffffffL

    and-long/2addr p0, v2

    or-long/2addr p0, v0

    return-wide p0
.end method

.method public static removeClassFinalFlag(Ljava/lang/Class;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)V"
        }
    .end annotation

    .line 101
    invoke-virtual {p0}, Ljava/lang/Class;->getModifiers()I

    move-result v0

    invoke-static {v0}, Ljava/lang/reflect/Modifier;->isFinal(I)Z

    move-result v0

    if-nez v0, :cond_b

    return-void

    .line 102
    :cond_b
    sget-object v0, Ltop/canyie/pine/utils/Primitives;->classAccessFlagsField:Ljava/lang/reflect/Field;

    if-nez v0, :cond_27

    .line 105
    :try_start_f
    const-class v0, Ljava/lang/Class;

    const-string v1, "accessFlags"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Ltop/canyie/pine/utils/Primitives;->classAccessFlagsField:Ljava/lang/reflect/Field;

    const/4 v1, 0x1

    .line 106
    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V
    :try_end_1d
    .catch Ljava/lang/NoSuchFieldException; {:try_start_f .. :try_end_1d} :catch_1e

    goto :goto_27

    :catch_1e
    move-exception p0

    .line 108
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Class.accessFlags not found"

    invoke-direct {v0, v1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0

    .line 112
    :cond_27
    :goto_27
    :try_start_27
    sget-object v0, Ltop/canyie/pine/utils/Primitives;->classAccessFlagsField:Ljava/lang/reflect/Field;

    sget-object v1, Ltop/canyie/pine/utils/Primitives;->classAccessFlagsField:Ljava/lang/reflect/Field;

    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v1

    and-int/lit8 v1, v1, -0x11

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Field;->setInt(Ljava/lang/Object;I)V
    :try_end_34
    .catch Ljava/lang/IllegalAccessException; {:try_start_27 .. :try_end_34} :catch_35

    return-void

    :catch_35
    move-exception p0

    .line 114
    new-instance v0, Ljava/lang/RuntimeException;

    invoke-direct {v0, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method

.method public static setObjectClass(Ljava/lang/Object;Ljava/lang/Class;)V
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/lang/Class<",
            "*>;)V"
        }
    .end annotation

    .line 31
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    if-ne v0, p1, :cond_7

    return-void

    .line 32
    :cond_7
    sget-boolean v0, Ltop/canyie/pine/utils/Primitives;->triedGetShadowKlassField:Z

    const/4 v1, 0x1

    if-nez v0, :cond_24

    .line 33
    sput-boolean v1, Ltop/canyie/pine/utils/Primitives;->triedGetShadowKlassField:Z

    .line 35
    :try_start_e
    const-class v0, Ljava/lang/Object;

    const-string v2, "shadow$_klass_"

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Ltop/canyie/pine/utils/Primitives;->shadowKlassField:Ljava/lang/reflect/Field;

    .line 36
    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V
    :try_end_1b
    .catch Ljava/lang/NoSuchFieldException; {:try_start_e .. :try_end_1b} :catch_1c

    goto :goto_24

    :catch_1c
    move-exception v0

    const-string v2, "Primitives"

    const-string v3, "Object.shadow$_klass_ not found, use Unsafe."

    .line 38
    invoke-static {v2, v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 42
    :cond_24
    :goto_24
    :try_start_24
    sget-object v0, Ltop/canyie/pine/utils/Primitives;->shadowKlassField:Ljava/lang/reflect/Field;

    if-eqz v0, :cond_2e

    .line 43
    sget-object v0, Ltop/canyie/pine/utils/Primitives;->shadowKlassField:Ljava/lang/reflect/Field;

    invoke-virtual {v0, p0, p1}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_68

    .line 45
    :cond_2e
    invoke-static {}, Ltop/canyie/pine/utils/Primitives;->ensureUnsafeReady()V

    .line 46
    sget-object v0, Ltop/canyie/pine/utils/Primitives;->putObject:Ljava/lang/reflect/Method;

    const/4 v2, 0x2

    const/4 v3, 0x0

    const/4 v4, 0x3

    if-nez v0, :cond_53

    .line 47
    sget-object v0, Ltop/canyie/pine/utils/Primitives;->unsafeClass:Ljava/lang/Class;

    const-string v5, "putObject"

    new-array v6, v4, [Ljava/lang/Class;

    const-class v7, Ljava/lang/Object;

    aput-object v7, v6, v3

    sget-object v7, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v7, v6, v1

    const-class v7, Ljava/lang/Object;

    aput-object v7, v6, v2

    invoke-virtual {v0, v5, v6}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Ltop/canyie/pine/utils/Primitives;->putObject:Ljava/lang/reflect/Method;

    .line 48
    invoke-virtual {v0, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 50
    :cond_53
    sget-object v0, Ltop/canyie/pine/utils/Primitives;->putObject:Ljava/lang/reflect/Method;

    sget-object v5, Ltop/canyie/pine/utils/Primitives;->unsafe:Ljava/lang/Object;

    new-array v4, v4, [Ljava/lang/Object;

    aput-object p0, v4, v3

    const-wide/16 v6, 0x0

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    aput-object p0, v4, v1

    aput-object p1, v4, v2

    invoke-virtual {v0, v5, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_68
    .catch Ljava/lang/Exception; {:try_start_24 .. :try_end_68} :catch_69

    :goto_68
    return-void

    :catch_69
    move-exception p0

    .line 53
    new-instance p1, Ljava/lang/RuntimeException;

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method public static setSuperClass(Ljava/lang/Class;Ljava/lang/Class;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/Class<",
            "*>;)V"
        }
    .end annotation

    .line 58
    invoke-virtual {p0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v0

    if-ne v0, p1, :cond_7

    return-void

    .line 59
    :cond_7
    sget-object v0, Ltop/canyie/pine/utils/Primitives;->superClassField:Ljava/lang/reflect/Field;

    if-nez v0, :cond_23

    .line 62
    :try_start_b
    const-class v0, Ljava/lang/Class;

    const-string v1, "superClass"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Ltop/canyie/pine/utils/Primitives;->superClassField:Ljava/lang/reflect/Field;

    const/4 v1, 0x1

    .line 63
    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V
    :try_end_19
    .catch Ljava/lang/NoSuchFieldException; {:try_start_b .. :try_end_19} :catch_1a

    goto :goto_23

    :catch_1a
    move-exception p0

    .line 65
    new-instance p1, Ljava/lang/RuntimeException;

    const-string v0, "Class.superClass not found"

    invoke-direct {p1, v0, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1

    .line 69
    :cond_23
    :goto_23
    :try_start_23
    sget-object v0, Ltop/canyie/pine/utils/Primitives;->superClassField:Ljava/lang/reflect/Field;

    invoke-virtual {v0, p0, p1}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_28
    .catch Ljava/lang/IllegalAccessException; {:try_start_23 .. :try_end_28} :catch_29

    return-void

    :catch_29
    move-exception p0

    .line 71
    new-instance p1, Ljava/lang/RuntimeException;

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method
