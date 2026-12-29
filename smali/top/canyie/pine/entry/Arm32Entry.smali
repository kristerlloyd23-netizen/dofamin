###### Class top.canyie.pine.entry.Arm32Entry (top.canyie.pine.entry.Arm32Entry)
.class public final Ltop/canyie/pine/entry/Arm32Entry;
.super Ljava/lang/Object;
.source "Arm32Entry.java"


# static fields
.field private static final CR_SIZE:I = 0x3

.field private static final EMPTY_FLOAT_ARRAY:[F

.field private static final EMPTY_INT_ARRAY:[I

.field private static final FPR_SIZE:I = 0x10

.field private static final USE_HARDFP:Z


# direct methods
.method static constructor <clinit>()V
    .registers 3

    const/4 v0, 0x0

    new-array v1, v0, [I

    .line 14
    sput-object v1, Ltop/canyie/pine/entry/Arm32Entry;->EMPTY_INT_ARRAY:[I

    new-array v1, v0, [F

    .line 15
    sput-object v1, Ltop/canyie/pine/entry/Arm32Entry;->EMPTY_FLOAT_ARRAY:[F

    .line 22
    sget v1, Ltop/canyie/pine/PineConfig;->sdkLevel:I

    const/16 v2, 0x17

    if-lt v1, v2, :cond_10

    const/4 v0, 0x1

    :cond_10
    sput-boolean v0, Ltop/canyie/pine/entry/Arm32Entry;->USE_HARDFP:Z

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static booleanBridge(III)Z
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 47
    invoke-static {p0, p1, p2}, Ltop/canyie/pine/entry/Arm32Entry;->handleBridge(III)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method private static byteBridge(III)B
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 51
    invoke-static {p0, p1, p2}, Ltop/canyie/pine/entry/Arm32Entry;->handleBridge(III)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Byte;

    invoke-virtual {p0}, Ljava/lang/Byte;->byteValue()B

    move-result p0

    return p0
.end method

.method private static charBridge(III)C
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 55
    invoke-static {p0, p1, p2}, Ltop/canyie/pine/entry/Arm32Entry;->handleBridge(III)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Character;

    invoke-virtual {p0}, Ljava/lang/Character;->charValue()C

    move-result p0

    return p0
.end method

.method private static doubleBridge(III)D
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 39
    invoke-static {p0, p1, p2}, Ltop/canyie/pine/entry/Arm32Entry;->handleBridge(III)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Double;

    invoke-virtual {p0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide p0

    return-wide p0
.end method

.method private static floatBridge(III)F
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 43
    invoke-static {p0, p1, p2}, Ltop/canyie/pine/entry/Arm32Entry;->handleBridge(III)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Float;

    invoke-virtual {p0}, Ljava/lang/Float;->floatValue()F

    move-result p0

    return p0
.end method

.method private static getArgs(Ltop/canyie/pine/Pine$HookRecord;II)Ltop/canyie/pine/utils/Three;
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ltop/canyie/pine/Pine$HookRecord;",
            "II)",
            "Ltop/canyie/pine/utils/Three<",
            "[I[I[F>;"
        }
    .end annotation

    .line 212
    iget-boolean v0, p0, Ltop/canyie/pine/Pine$HookRecord;->isStatic:Z

    xor-int/lit8 v0, v0, 0x1

    .line 215
    iget-object p0, p0, Ltop/canyie/pine/Pine$HookRecord;->paramTypes:[Ljava/lang/Class;

    .line 216
    array-length v1, p0

    const/4 v2, 0x0

    move v2, v0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_c
    const/4 v6, 0x3

    if-ge v3, v1, :cond_38

    aget-object v7, p0, v3

    .line 217
    sget-object v8, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    if-ne v7, v8, :cond_1a

    add-int/lit8 v4, v4, 0x1

    add-int/lit8 v2, v2, 0x1

    goto :goto_33

    .line 220
    :cond_1a
    sget-object v8, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    if-ne v7, v8, :cond_21

    add-int/lit8 v5, v5, 0x1

    goto :goto_33

    .line 223
    :cond_21
    sget-object v8, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    if-ne v7, v8, :cond_2f

    if-nez v0, :cond_29

    add-int/lit8 v0, v0, 0x1

    :cond_29
    if-ge v0, v6, :cond_2d

    add-int/lit8 v0, v0, 0x1

    :cond_2d
    add-int/lit8 v2, v2, 0x1

    :cond_2f
    if-ge v0, v6, :cond_33

    add-int/lit8 v0, v0, 0x1

    :cond_33
    :goto_33
    add-int/lit8 v2, v2, 0x1

    add-int/lit8 v3, v3, 0x1

    goto :goto_c

    :cond_38
    mul-int/lit8 v4, v4, 0x2

    add-int/2addr v4, v5

    .line 234
    sget-object p0, Ltop/canyie/pine/entry/Arm32Entry;->EMPTY_FLOAT_ARRAY:[F

    .line 235
    sget-boolean v1, Ltop/canyie/pine/entry/Arm32Entry;->USE_HARDFP:Z

    if-eqz v1, :cond_50

    if-eqz v4, :cond_55

    .line 238
    invoke-static {v4}, Ltop/canyie/pine/utils/Primitives;->evenUp(I)I

    move-result p0

    const/16 v1, 0x10

    invoke-static {p0, v1}, Ljava/lang/Math;->min(II)I

    move-result p0

    new-array p0, p0, [F

    goto :goto_55

    :cond_50
    add-int/2addr v0, v4

    .line 241
    invoke-static {v0, v6}, Ljava/lang/Math;->min(II)I

    move-result v0

    :cond_55
    :goto_55
    if-eqz v0, :cond_5a

    .line 243
    new-array v0, v0, [I

    goto :goto_5c

    :cond_5a
    sget-object v0, Ltop/canyie/pine/entry/Arm32Entry;->EMPTY_INT_ARRAY:[I

    :goto_5c
    if-eqz v2, :cond_61

    .line 244
    new-array v1, v2, [I

    goto :goto_63

    :cond_61
    sget-object v1, Ltop/canyie/pine/entry/Arm32Entry;->EMPTY_INT_ARRAY:[I

    .line 245
    :goto_63
    invoke-static {p1, p2, v0, v1, p0}, Ltop/canyie/pine/Pine;->getArgsArm32(II[I[I[F)V

    .line 246
    new-instance p1, Ltop/canyie/pine/utils/Three;

    invoke-direct {p1, v0, v1, p0}, Ltop/canyie/pine/utils/Three;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p1
.end method

.method private static handleBridge(III)Ljava/lang/Object;
    .registers 23
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    move/from16 v0, p1

    int-to-long v1, v0

    .line 78
    invoke-static {v1, v2}, Ltop/canyie/pine/Pine;->cloneExtras(J)J

    move-result-wide v1

    long-to-int v2, v1

    const/4 v1, 0x4

    new-array v1, v1, [Ljava/lang/Object;

    .line 79
    invoke-static/range {p0 .. p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v1, v4

    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v3, 0x1

    aput-object v0, v1, v3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v5, 0x2

    aput-object v0, v1, v5

    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v6, 0x3

    aput-object v0, v1, v6

    const-string v0, "handleBridge: artMethod=%#x originExtras=%#x extras=%#x sp=%#x"

    invoke-static {v0, v1}, Ltop/canyie/pine/Pine;->log(Ljava/lang/String;[Ljava/lang/Object;)V

    move/from16 v0, p0

    int-to-long v0, v0

    .line 80
    invoke-static {v0, v1}, Ltop/canyie/pine/Pine;->getHookRecord(J)Ltop/canyie/pine/Pine$HookRecord;

    move-result-object v0

    move/from16 v1, p2

    .line 81
    invoke-static {v0, v2, v1}, Ltop/canyie/pine/entry/Arm32Entry;->getArgs(Ltop/canyie/pine/Pine$HookRecord;II)Ltop/canyie/pine/utils/Three;

    move-result-object v1

    .line 82
    iget-object v2, v1, Ltop/canyie/pine/utils/Three;->a:Ljava/lang/Object;

    check-cast v2, [I

    .line 83
    iget-object v7, v1, Ltop/canyie/pine/utils/Three;->b:Ljava/lang/Object;

    check-cast v7, [I

    .line 84
    iget-object v1, v1, Ltop/canyie/pine/utils/Three;->c:Ljava/lang/Object;

    check-cast v1, [F

    .line 85
    invoke-static {}, Ltop/canyie/pine/Pine;->currentArtThread0()J

    move-result-wide v8

    .line 95
    iget-boolean v10, v0, Ltop/canyie/pine/Pine$HookRecord;->isStatic:Z

    if-eqz v10, :cond_51

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    goto :goto_5a

    .line 98
    :cond_51
    aget v10, v2, v4

    int-to-long v10, v10

    invoke-static {v8, v9, v10, v11}, Ltop/canyie/pine/Pine;->getObject(JJ)Ljava/lang/Object;

    move-result-object v10

    const/4 v11, 0x1

    const/4 v12, 0x1

    .line 103
    :goto_5a
    iget v13, v0, Ltop/canyie/pine/Pine$HookRecord;->paramNumber:I

    if-lez v13, :cond_1c9

    .line 104
    iget v13, v0, Ltop/canyie/pine/Pine$HookRecord;->paramNumber:I

    new-array v13, v13, [Ljava/lang/Object;

    const/16 p0, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    .line 105
    :goto_66
    iget v4, v0, Ltop/canyie/pine/Pine$HookRecord;->paramNumber:I

    if-ge v14, v4, :cond_1cb

    .line 106
    iget-object v4, v0, Ltop/canyie/pine/Pine$HookRecord;->paramTypes:[Ljava/lang/Class;

    aget-object v4, v4, v14

    .line 108
    sget-object v6, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    if-ne v4, v6, :cond_c7

    .line 111
    invoke-static/range {p0 .. p0}, Ltop/canyie/pine/utils/Primitives;->evenUp(I)I

    move-result v4

    invoke-static {v15, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    .line 113
    array-length v6, v1

    if-ge v4, v6, :cond_93

    add-int/lit8 v6, v4, 0x1

    .line 114
    aget v4, v1, v4

    add-int/lit8 v15, v6, 0x1

    .line 115
    aget v6, v1, v6

    .line 116
    invoke-static {v4, v6}, Ltop/canyie/pine/utils/Primitives;->floats2Double(FF)D

    move-result-wide v16

    invoke-static/range {v16 .. v17}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v4

    add-int/lit8 v12, v12, 0x1

    :goto_8f
    move/from16 v6, p0

    goto/16 :goto_1bd

    .line 120
    :cond_93
    array-length v6, v2

    if-ge v11, v6, :cond_a4

    sget-boolean v6, Ltop/canyie/pine/entry/Arm32Entry;->USE_HARDFP:Z

    if-nez v6, :cond_a4

    add-int/lit8 v6, v11, 0x1

    .line 121
    aget v11, v2, v11

    move/from16 v19, v11

    move v11, v6

    move/from16 v6, v19

    goto :goto_a6

    .line 123
    :cond_a4
    aget v6, v7, v12

    :goto_a6
    add-int/lit8 v12, v12, 0x1

    .line 126
    array-length v15, v2

    if-ge v11, v15, :cond_b4

    sget-boolean v15, Ltop/canyie/pine/entry/Arm32Entry;->USE_HARDFP:Z

    if-nez v15, :cond_b4

    add-int/lit8 v15, v11, 0x1

    .line 127
    aget v11, v2, v11

    goto :goto_bb

    .line 129
    :cond_b4
    aget v15, v7, v12

    move/from16 v19, v15

    move v15, v11

    move/from16 v11, v19

    .line 131
    :goto_bb
    invoke-static {v6, v11}, Ltop/canyie/pine/utils/Primitives;->ints2Double(II)D

    move-result-wide v16

    invoke-static/range {v16 .. v17}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v6

    move v11, v15

    move v15, v4

    move-object v4, v6

    goto :goto_8f

    .line 133
    :cond_c7
    sget-object v6, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    if-ne v4, v6, :cond_107

    move/from16 v6, p0

    .line 137
    rem-int/lit8 v4, v6, 0x2

    if-nez v4, :cond_d6

    .line 138
    invoke-static {v15, v6}, Ljava/lang/Math;->max(II)I

    move-result v4

    goto :goto_d7

    :cond_d6
    move v4, v6

    .line 142
    :goto_d7
    array-length v6, v1

    if-ge v4, v6, :cond_e4

    add-int/lit8 v6, v4, 0x1

    .line 143
    aget v4, v1, v4

    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    goto/16 :goto_1bd

    .line 146
    :cond_e4
    array-length v6, v2

    if-ge v11, v6, :cond_f0

    sget-boolean v6, Ltop/canyie/pine/entry/Arm32Entry;->USE_HARDFP:Z

    if-nez v6, :cond_f0

    add-int/lit8 v6, v11, 0x1

    .line 147
    aget v11, v2, v11

    goto :goto_f7

    .line 149
    :cond_f0
    aget v6, v7, v12

    move/from16 v19, v11

    move v11, v6

    move/from16 v6, v19

    .line 151
    :goto_f7
    invoke-static {v11}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v11

    invoke-static {v11}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v11

    move/from16 v19, v6

    move v6, v4

    move-object v4, v11

    move/from16 v11, v19

    goto/16 :goto_1bd

    :cond_107
    move/from16 v6, p0

    .line 153
    sget-object v5, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    if-ne v4, v5, :cond_156

    if-nez v11, :cond_12b

    .line 158
    iget-boolean v4, v0, Ltop/canyie/pine/Pine$HookRecord;->isStatic:Z

    if-eqz v4, :cond_12b

    sget-boolean v4, Ltop/canyie/pine/entry/Arm32Entry;->USE_HARDFP:Z

    if-eqz v4, :cond_12b

    .line 160
    aget v4, v2, v3

    const/4 v5, 0x2

    .line 161
    aget v11, v2, v5

    .line 162
    invoke-static {v4, v11}, Ltop/canyie/pine/utils/Primitives;->ints2Long(II)J

    move-result-wide v16

    invoke-static/range {v16 .. v17}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    aput-object v4, v13, v14

    add-int/lit8 v12, v12, 0x2

    const/4 v11, 0x3

    goto/16 :goto_1c1

    :cond_12b
    const/4 v5, 0x2

    .line 167
    array-length v4, v2

    if-ge v11, v4, :cond_139

    add-int/lit8 v4, v11, 0x1

    .line 168
    aget v11, v2, v11

    move/from16 v19, v11

    move v11, v4

    move/from16 v4, v19

    goto :goto_13b

    .line 170
    :cond_139
    aget v4, v7, v12

    :goto_13b
    add-int/lit8 v12, v12, 0x1

    .line 173
    array-length v5, v2

    if-ge v11, v5, :cond_145

    add-int/lit8 v5, v11, 0x1

    .line 174
    aget v11, v2, v11

    goto :goto_14c

    .line 176
    :cond_145
    aget v5, v7, v12

    move/from16 v19, v11

    move v11, v5

    move/from16 v5, v19

    .line 178
    :goto_14c
    invoke-static {v4, v11}, Ltop/canyie/pine/utils/Primitives;->ints2Long(II)J

    move-result-wide v17

    invoke-static/range {v17 .. v18}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    goto/16 :goto_1bc

    .line 180
    :cond_156
    array-length v5, v2

    if-ge v11, v5, :cond_15e

    add-int/lit8 v5, v11, 0x1

    aget v11, v2, v11

    goto :goto_165

    :cond_15e
    aget v5, v7, v12

    move/from16 v19, v11

    move v11, v5

    move/from16 v5, v19

    .line 181
    :goto_165
    invoke-virtual {v4}, Ljava/lang/Class;->isPrimitive()Z

    move-result v17

    if-eqz v17, :cond_1b7

    .line 182
    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    if-ne v4, v3, :cond_174

    .line 183
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    goto :goto_1bc

    .line 184
    :cond_174
    sget-object v3, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    if-ne v4, v3, :cond_182

    if-eqz v11, :cond_17c

    const/4 v3, 0x1

    goto :goto_17d

    :cond_17c
    const/4 v3, 0x0

    .line 185
    :goto_17d
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    goto :goto_1bc

    .line 186
    :cond_182
    sget-object v3, Ljava/lang/Short;->TYPE:Ljava/lang/Class;

    if-ne v4, v3, :cond_18c

    int-to-short v3, v11

    .line 187
    invoke-static {v3}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v4

    goto :goto_1bc

    .line 188
    :cond_18c
    sget-object v3, Ljava/lang/Character;->TYPE:Ljava/lang/Class;

    if-ne v4, v3, :cond_196

    int-to-char v3, v11

    .line 189
    invoke-static {v3}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v4

    goto :goto_1bc

    .line 190
    :cond_196
    sget-object v3, Ljava/lang/Byte;->TYPE:Ljava/lang/Class;

    if-ne v4, v3, :cond_1a0

    int-to-byte v3, v11

    .line 191
    invoke-static {v3}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v4

    goto :goto_1bc

    .line 193
    :cond_1a0
    new-instance v0, Ljava/lang/AssertionError;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unknown primitive type: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw v0

    :cond_1b7
    int-to-long v3, v11

    .line 196
    invoke-static {v8, v9, v3, v4}, Ltop/canyie/pine/Pine;->getObject(JJ)Ljava/lang/Object;

    move-result-object v4

    :goto_1bc
    move v11, v5

    .line 199
    :goto_1bd
    aput-object v4, v13, v14

    const/4 v3, 0x1

    add-int/2addr v12, v3

    :goto_1c1
    add-int/lit8 v14, v14, 0x1

    move/from16 p0, v6

    const/4 v5, 0x2

    const/4 v6, 0x3

    goto/16 :goto_66

    .line 204
    :cond_1c9
    sget-object v13, Ltop/canyie/pine/Pine;->EMPTY_OBJECT_ARRAY:[Ljava/lang/Object;

    .line 207
    :cond_1cb
    invoke-static {v0, v10, v13}, Ltop/canyie/pine/Pine;->handleCall(Ltop/canyie/pine/Pine$HookRecord;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method private static intBridge(III)I
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 31
    invoke-static {p0, p1, p2}, Ltop/canyie/pine/entry/Arm32Entry;->handleBridge(III)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method

.method private static longBridge(III)J
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 35
    invoke-static {p0, p1, p2}, Ltop/canyie/pine/entry/Arm32Entry;->handleBridge(III)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Long;

    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide p0

    return-wide p0
.end method

.method private static objectBridge(III)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 63
    invoke-static {p0, p1, p2}, Ltop/canyie/pine/entry/Arm32Entry;->handleBridge(III)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private static shortBridge(III)S
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 59
    invoke-static {p0, p1, p2}, Ltop/canyie/pine/entry/Arm32Entry;->handleBridge(III)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Short;

    invoke-virtual {p0}, Ljava/lang/Short;->shortValue()S

    move-result p0

    return p0
.end method

.method private static voidBridge(III)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 27
    invoke-static {p0, p1, p2}, Ltop/canyie/pine/entry/Arm32Entry;->handleBridge(III)Ljava/lang/Object;

    return-void
.end method
