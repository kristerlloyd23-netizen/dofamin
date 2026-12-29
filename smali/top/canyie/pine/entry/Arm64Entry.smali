###### Class top.canyie.pine.entry.Arm64Entry (top.canyie.pine.entry.Arm64Entry)
.class public final Ltop/canyie/pine/entry/Arm64Entry;
.super Ljava/lang/Object;
.source "Arm64Entry.java"


# static fields
.field private static final BYTE_BITS:J = 0xffL

.field private static final CR_SIZE:I = 0x7

.field private static final EMPTY_BOOLEAN_ARRAY:[Z

.field private static final EMPTY_DOUBLE_ARRAY:[D

.field private static final EMPTY_LONG_ARRAY:[J

.field private static final FPR_SIZE:I = 0x8

.field private static final INT_BITS:J = 0xffffffffL

.field private static final SHORT_BITS:J = 0xffffL


# direct methods
.method static constructor <clinit>()V
    .registers 2

    const/4 v0, 0x0

    new-array v1, v0, [Z

    .line 10
    sput-object v1, Ltop/canyie/pine/entry/Arm64Entry;->EMPTY_BOOLEAN_ARRAY:[Z

    new-array v1, v0, [J

    .line 11
    sput-object v1, Ltop/canyie/pine/entry/Arm64Entry;->EMPTY_LONG_ARRAY:[J

    new-array v0, v0, [D

    .line 12
    sput-object v0, Ltop/canyie/pine/entry/Arm64Entry;->EMPTY_DOUBLE_ARRAY:[D

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static booleanBridge(JJJJJJJ)Z
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 48
    invoke-static/range {p0 .. p13}, Ltop/canyie/pine/entry/Arm64Entry;->handleBridge(JJJJJJJ)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method private static byteBridge(JJJJJJJ)B
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 58
    invoke-static/range {p0 .. p13}, Ltop/canyie/pine/entry/Arm64Entry;->handleBridge(JJJJJJJ)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Byte;

    invoke-virtual {p0}, Ljava/lang/Byte;->byteValue()B

    move-result p0

    return p0
.end method

.method private static charBridge(JJJJJJJ)C
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 53
    invoke-static/range {p0 .. p13}, Ltop/canyie/pine/entry/Arm64Entry;->handleBridge(JJJJJJJ)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Character;

    invoke-virtual {p0}, Ljava/lang/Character;->charValue()C

    move-result p0

    return p0
.end method

.method private static doubleBridge(JJJJJJJ)D
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 38
    invoke-static/range {p0 .. p13}, Ltop/canyie/pine/entry/Arm64Entry;->handleBridge(JJJJJJJ)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Double;

    invoke-virtual {p0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide p0

    return-wide p0
.end method

.method private static floatBridge(JJJJJJJ)F
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 43
    invoke-static/range {p0 .. p13}, Ltop/canyie/pine/entry/Arm64Entry;->handleBridge(JJJJJJJ)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Float;

    invoke-virtual {p0}, Ljava/lang/Float;->floatValue()F

    move-result p0

    return p0
.end method

.method private static getArgs(Ltop/canyie/pine/Pine$HookRecord;JJJJJJ)Ltop/canyie/pine/utils/Three;
    .registers 28
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ltop/canyie/pine/Pine$HookRecord;",
            "JJJJJJ)",
            "Ltop/canyie/pine/utils/Three<",
            "[J[J[D>;"
        }
    .end annotation

    move-object v0, p0

    .line 169
    iget v1, v0, Ltop/canyie/pine/Pine$HookRecord;->paramNumber:I

    .line 170
    iget-boolean v2, v0, Ltop/canyie/pine/Pine$HookRecord;->isStatic:Z

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-nez v2, :cond_e

    add-int/lit8 v1, v1, 0x1

    const/4 v2, 0x1

    const/4 v5, 0x1

    goto :goto_10

    :cond_e
    const/4 v2, 0x0

    const/4 v5, 0x0

    :goto_10
    const/4 v6, 0x4

    if-eqz v1, :cond_5f

    .line 176
    new-array v1, v1, [Z

    .line 177
    iget-boolean v7, v0, Ltop/canyie/pine/Pine$HookRecord;->isStatic:Z

    if-nez v7, :cond_1b

    .line 178
    aput-boolean v3, v1, v3

    :cond_1b
    const/4 v7, 0x0

    const/4 v8, 0x0

    .line 180
    :goto_1d
    iget v9, v0, Ltop/canyie/pine/Pine$HookRecord;->paramNumber:I

    if-ge v7, v9, :cond_5c

    .line 181
    iget-object v9, v0, Ltop/canyie/pine/Pine$HookRecord;->paramTypes:[Ljava/lang/Class;

    aget-object v9, v9, v7

    .line 184
    sget-object v10, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    if-ne v9, v10, :cond_2c

    const/4 v9, 0x1

    :goto_2a
    const/4 v10, 0x1

    goto :goto_3b

    .line 187
    :cond_2c
    sget-object v10, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    if-ne v9, v10, :cond_33

    const/4 v9, 0x1

    :goto_31
    const/4 v10, 0x0

    goto :goto_3b

    .line 190
    :cond_33
    sget-object v10, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    if-ne v9, v10, :cond_39

    const/4 v9, 0x0

    goto :goto_2a

    :cond_39
    const/4 v9, 0x0

    goto :goto_31

    :goto_3b
    const/16 v11, 0x8

    if-eqz v9, :cond_44

    if-ge v8, v11, :cond_49

    add-int/lit8 v8, v8, 0x1

    goto :goto_49

    :cond_44
    const/4 v9, 0x7

    if-ge v2, v9, :cond_49

    add-int/lit8 v2, v2, 0x1

    :cond_49
    :goto_49
    if-eqz v10, :cond_4c

    goto :goto_4d

    :cond_4c
    const/4 v11, 0x4

    :goto_4d
    add-int/2addr v5, v11

    .line 207
    iget-boolean v9, v0, Ltop/canyie/pine/Pine$HookRecord;->isStatic:Z

    if-eqz v9, :cond_55

    .line 208
    aput-boolean v10, v1, v7

    goto :goto_59

    :cond_55
    add-int/lit8 v9, v7, 0x1

    .line 210
    aput-boolean v10, v1, v9

    :goto_59
    add-int/lit8 v7, v7, 0x1

    goto :goto_1d

    :cond_5c
    move-object v11, v1

    move v3, v8

    goto :goto_62

    .line 213
    :cond_5f
    sget-object v1, Ltop/canyie/pine/entry/Arm64Entry;->EMPTY_BOOLEAN_ARRAY:[Z

    move-object v11, v1

    :goto_62
    if-eqz v2, :cond_67

    .line 216
    new-array v0, v2, [J

    goto :goto_69

    :cond_67
    sget-object v0, Ltop/canyie/pine/entry/Arm64Entry;->EMPTY_LONG_ARRAY:[J

    :goto_69
    if-eqz v5, :cond_6e

    .line 217
    new-array v1, v5, [J

    goto :goto_70

    :cond_6e
    sget-object v1, Ltop/canyie/pine/entry/Arm64Entry;->EMPTY_LONG_ARRAY:[J

    :goto_70
    if-eqz v3, :cond_75

    .line 218
    new-array v3, v3, [D

    goto :goto_77

    :cond_75
    sget-object v3, Ltop/canyie/pine/entry/Arm64Entry;->EMPTY_DOUBLE_ARRAY:[D

    :goto_77
    move-wide/from16 v7, p1

    move-wide/from16 v9, p3

    move-object v12, v0

    move-object v13, v1

    move-object v14, v3

    .line 219
    invoke-static/range {v7 .. v14}, Ltop/canyie/pine/Pine;->getArgsArm64(JJ[Z[J[J[D)V

    if-ge v2, v6, :cond_84

    goto :goto_98

    :cond_84
    const/4 v4, 0x3

    .line 224
    aput-wide p5, v0, v4

    if-ne v2, v6, :cond_8a

    goto :goto_98

    .line 226
    :cond_8a
    aput-wide p7, v0, v6

    const/4 v4, 0x5

    if-ne v2, v4, :cond_90

    goto :goto_98

    .line 228
    :cond_90
    aput-wide p9, v0, v4

    const/4 v4, 0x6

    if-ne v2, v4, :cond_96

    goto :goto_98

    .line 230
    :cond_96
    aput-wide p11, v0, v4

    .line 233
    :goto_98
    new-instance v2, Ltop/canyie/pine/utils/Three;

    invoke-direct {v2, v0, v1, v3}, Ltop/canyie/pine/utils/Three;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v2
.end method

.method private static handleBridge(JJJJJJJ)Ljava/lang/Object;
    .registers 35
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 84
    invoke-static/range {p2 .. p3}, Ltop/canyie/pine/Pine;->cloneExtras(J)J

    move-result-wide v1

    const/4 v0, 0x4

    new-array v0, v0, [Ljava/lang/Object;

    .line 85
    invoke-static/range {p0 .. p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    const/4 v13, 0x0

    aput-object v3, v0, v13

    invoke-static/range {p2 .. p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    const/4 v14, 0x1

    aput-object v3, v0, v14

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    const/4 v4, 0x2

    aput-object v3, v0, v4

    invoke-static/range {p4 .. p5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    const/4 v4, 0x3

    aput-object v3, v0, v4

    const-string v3, "handleBridge: artMethod=%#x originExtras=%#x extras=%#x sp=%#x"

    invoke-static {v3, v0}, Ltop/canyie/pine/Pine;->log(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 86
    invoke-static/range {p0 .. p1}, Ltop/canyie/pine/Pine;->getHookRecord(J)Ltop/canyie/pine/Pine$HookRecord;

    move-result-object v15

    move-object v0, v15

    move-wide/from16 v3, p4

    move-wide/from16 v5, p6

    move-wide/from16 v7, p8

    move-wide/from16 v9, p10

    move-wide/from16 v11, p12

    .line 87
    invoke-static/range {v0 .. v12}, Ltop/canyie/pine/entry/Arm64Entry;->getArgs(Ltop/canyie/pine/Pine$HookRecord;JJJJJJ)Ltop/canyie/pine/utils/Three;

    move-result-object v0

    .line 88
    iget-object v1, v0, Ltop/canyie/pine/utils/Three;->a:Ljava/lang/Object;

    check-cast v1, [J

    .line 89
    iget-object v2, v0, Ltop/canyie/pine/utils/Three;->b:Ljava/lang/Object;

    check-cast v2, [J

    .line 90
    iget-object v0, v0, Ltop/canyie/pine/utils/Three;->c:Ljava/lang/Object;

    check-cast v0, [D

    .line 96
    invoke-static {}, Ltop/canyie/pine/Pine;->currentArtThread0()J

    move-result-wide v3

    .line 98
    iget-boolean v5, v15, Ltop/canyie/pine/Pine$HookRecord;->isStatic:Z

    if-eqz v5, :cond_53

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    goto :goto_5b

    .line 101
    :cond_53
    aget-wide v5, v1, v13

    invoke-static {v3, v4, v5, v6}, Ltop/canyie/pine/Pine;->getObject(JJ)Ljava/lang/Object;

    move-result-object v5

    const/4 v6, 0x1

    const/4 v7, 0x1

    .line 106
    :goto_5b
    iget v8, v15, Ltop/canyie/pine/Pine$HookRecord;->paramNumber:I

    if-lez v8, :cond_140

    .line 107
    iget v8, v15, Ltop/canyie/pine/Pine$HookRecord;->paramNumber:I

    new-array v8, v8, [Ljava/lang/Object;

    const/4 v9, 0x0

    const/4 v10, 0x0

    .line 108
    :goto_65
    iget v11, v15, Ltop/canyie/pine/Pine$HookRecord;->paramNumber:I

    if-ge v9, v11, :cond_142

    .line 109
    iget-object v11, v15, Ltop/canyie/pine/Pine$HookRecord;->paramTypes:[Ljava/lang/Class;

    aget-object v11, v11, v9

    .line 111
    sget-object v12, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    if-ne v11, v12, :cond_8f

    .line 112
    array-length v11, v0

    if-ge v10, v11, :cond_7e

    add-int/lit8 v11, v10, 0x1

    .line 113
    aget-wide v16, v0, v10

    invoke-static/range {v16 .. v17}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v10

    goto/16 :goto_137

    .line 115
    :cond_7e
    aget-wide v11, v2, v7

    invoke-static {v11, v12}, Ljava/lang/Double;->longBitsToDouble(J)D

    move-result-wide v11

    invoke-static {v11, v12}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v11

    :goto_88
    move-object/from16 v20, v11

    move v11, v10

    move-object/from16 v10, v20

    goto/16 :goto_137

    .line 116
    :cond_8f
    sget-object v12, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    const-wide v16, 0xffffffffL

    if-ne v11, v12, :cond_b3

    .line 118
    array-length v11, v0

    if-ge v10, v11, :cond_a5

    add-int/lit8 v11, v10, 0x1

    .line 119
    aget-wide v18, v0, v10

    invoke-static/range {v18 .. v19}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v18

    move v10, v11

    goto :goto_a7

    .line 121
    :cond_a5
    aget-wide v18, v2, v7

    :goto_a7
    and-long v11, v18, v16

    long-to-int v12, v11

    .line 122
    invoke-static {v12}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v11

    invoke-static {v11}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v11

    goto :goto_88

    .line 125
    :cond_b3
    array-length v12, v1

    if-ge v6, v12, :cond_bc

    add-int/lit8 v12, v6, 0x1

    .line 126
    aget-wide v18, v1, v6

    move v6, v12

    goto :goto_be

    .line 128
    :cond_bc
    aget-wide v18, v2, v7

    .line 130
    :goto_be
    invoke-virtual {v11}, Ljava/lang/Class;->isPrimitive()Z

    move-result v12

    if-eqz v12, :cond_12f

    .line 131
    sget-object v12, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    if-ne v11, v12, :cond_d0

    and-long v11, v18, v16

    long-to-int v12, v11

    .line 132
    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    goto :goto_88

    .line 133
    :cond_d0
    sget-object v12, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    if-ne v11, v12, :cond_d9

    .line 134
    invoke-static/range {v18 .. v19}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    goto :goto_88

    .line 135
    :cond_d9
    sget-object v12, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    if-ne v11, v12, :cond_eb

    const-wide/16 v11, 0x0

    cmp-long v16, v18, v11

    if-eqz v16, :cond_e5

    const/4 v11, 0x1

    goto :goto_e6

    :cond_e5
    const/4 v11, 0x0

    .line 136
    :goto_e6
    invoke-static {v11}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v11

    goto :goto_88

    .line 137
    :cond_eb
    sget-object v12, Ljava/lang/Short;->TYPE:Ljava/lang/Class;

    const-wide/32 v16, 0xffff

    if-ne v11, v12, :cond_fb

    and-long v11, v18, v16

    long-to-int v12, v11

    int-to-short v11, v12

    .line 138
    invoke-static {v11}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v11

    goto :goto_88

    .line 139
    :cond_fb
    sget-object v12, Ljava/lang/Character;->TYPE:Ljava/lang/Class;

    if-ne v11, v12, :cond_108

    and-long v11, v18, v16

    long-to-int v12, v11

    int-to-char v11, v12

    .line 140
    invoke-static {v11}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v11

    goto :goto_88

    .line 141
    :cond_108
    sget-object v12, Ljava/lang/Byte;->TYPE:Ljava/lang/Class;

    if-ne v11, v12, :cond_118

    const-wide/16 v11, 0xff

    and-long v11, v18, v11

    long-to-int v12, v11

    int-to-byte v11, v12

    .line 142
    invoke-static {v11}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v11

    goto/16 :goto_88

    .line 144
    :cond_118
    new-instance v0, Ljava/lang/AssertionError;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unknown primitive type: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw v0

    :cond_12f
    and-long v11, v18, v16

    .line 148
    invoke-static {v3, v4, v11, v12}, Ltop/canyie/pine/Pine;->getObject(JJ)Ljava/lang/Object;

    move-result-object v11

    goto/16 :goto_88

    .line 151
    :goto_137
    aput-object v10, v8, v9

    add-int/lit8 v7, v7, 0x1

    add-int/lit8 v9, v9, 0x1

    move v10, v11

    goto/16 :goto_65

    .line 155
    :cond_140
    sget-object v8, Ltop/canyie/pine/Pine;->EMPTY_OBJECT_ARRAY:[Ljava/lang/Object;

    .line 158
    :cond_142
    invoke-static {v15, v5, v8}, Ltop/canyie/pine/Pine;->handleCall(Ltop/canyie/pine/Pine$HookRecord;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method private static intBridge(JJJJJJJ)I
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 28
    invoke-static/range {p0 .. p13}, Ltop/canyie/pine/entry/Arm64Entry;->handleBridge(JJJJJJJ)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method

.method private static longBridge(JJJJJJJ)J
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 33
    invoke-static/range {p0 .. p13}, Ltop/canyie/pine/entry/Arm64Entry;->handleBridge(JJJJJJJ)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Long;

    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide p0

    return-wide p0
.end method

.method private static objectBridge(JJJJJJJ)Ljava/lang/Object;
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 68
    invoke-static/range {p0 .. p13}, Ltop/canyie/pine/entry/Arm64Entry;->handleBridge(JJJJJJJ)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private static shortBridge(JJJJJJJ)S
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 63
    invoke-static/range {p0 .. p13}, Ltop/canyie/pine/entry/Arm64Entry;->handleBridge(JJJJJJJ)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Short;

    invoke-virtual {p0}, Ljava/lang/Short;->shortValue()S

    move-result p0

    return p0
.end method

.method private static voidBridge(JJJJJJJ)V
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 23
    invoke-static/range {p0 .. p13}, Ltop/canyie/pine/entry/Arm64Entry;->handleBridge(JJJJJJJ)Ljava/lang/Object;

    return-void
.end method
