###### Class top.niunaijun.blackboxa.importer.ArchivePlan (top.niunaijun.blackboxa.importer.ArchivePlan)
.class public final Ltop/niunaijun/blackboxa/importer/ArchivePlan;
.super Ljava/lang/Object;
.source "ArchivePlan.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ltop/niunaijun/blackboxa/importer/ArchivePlan$Manifest;
    }
.end annotation


# static fields
.field public static final MAX_BYTES:J = 0x600000000L

.field public static final MAX_ENTRIES:I = 0x186a0


# instance fields
.field public final apks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation
.end field

.field public base:Ljava/io/File;

.field public bytes:J

.field public packageName:Ljava/lang/String;

.field public final resourcePaths:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public skippedAbis:I


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 12
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ltop/niunaijun/blackboxa/importer/ArchivePlan;->apks:Ljava/util/List;

    .line 13
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ltop/niunaijun/blackboxa/importer/ArchivePlan;->resourcePaths:Ljava/util/List;

    return-void
.end method

.method public static binaryManifest([B)Ltop/niunaijun/blackboxa/importer/ArchivePlan$Manifest;
    .registers 28
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 190
    move-object/from16 v0, p0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ltop/niunaijun/blackboxa/importer/ArchivePlan;->u16([BI)I

    move-result v2

    const/4 v3, 0x3

    if-ne v2, v3, :cond_273

    const/4 v2, 0x4

    invoke-static {v0, v2}, Ltop/niunaijun/blackboxa/importer/ArchivePlan;->i32([BI)I

    move-result v2

    array-length v4, v0

    if-ne v2, v4, :cond_273

    .line 191
    new-instance v2, Ltop/niunaijun/blackboxa/importer/ArchivePlan$Manifest;

    invoke-direct {v2}, Ltop/niunaijun/blackboxa/importer/ArchivePlan$Manifest;-><init>()V

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 192
    const/4 v5, 0x2

    invoke-static {v0, v5}, Ltop/niunaijun/blackboxa/importer/ArchivePlan;->u16([BI)I

    move-result v6

    :goto_21
    array-length v7, v0

    if-ge v6, v7, :cond_266

    .line 193
    invoke-static {v0, v6}, Ltop/niunaijun/blackboxa/importer/ArchivePlan;->u16([BI)I

    move-result v7

    add-int/lit8 v8, v6, 0x2

    invoke-static {v0, v8}, Ltop/niunaijun/blackboxa/importer/ArchivePlan;->u16([BI)I

    move-result v8

    add-int/lit8 v9, v6, 0x4

    invoke-static {v0, v9}, Ltop/niunaijun/blackboxa/importer/ArchivePlan;->i32([BI)I

    move-result v9

    .line 194
    if-lt v9, v8, :cond_25e

    const/16 v10, 0x8

    if-lt v9, v10, :cond_25e

    invoke-static {v0, v6, v9}, Ltop/niunaijun/blackboxa/importer/ArchivePlan;->range([BII)V

    .line 195
    const/4 v10, 0x1

    if-ne v7, v10, :cond_ea

    .line 196
    add-int/lit8 v7, v6, 0x8

    invoke-static {v0, v7}, Ltop/niunaijun/blackboxa/importer/ArchivePlan;->i32([BI)I

    move-result v7

    add-int/lit8 v11, v6, 0x10

    invoke-static {v0, v11}, Ltop/niunaijun/blackboxa/importer/ArchivePlan;->i32([BI)I

    move-result v11

    add-int/lit8 v12, v6, 0x14

    invoke-static {v0, v12}, Ltop/niunaijun/blackboxa/importer/ArchivePlan;->i32([BI)I

    move-result v12

    .line 197
    if-ltz v7, :cond_e2

    const v13, 0x186a0

    if-gt v7, v13, :cond_e2

    const/16 v13, 0x1c

    if-lt v8, v13, :cond_e2

    .line 198
    move v13, v1

    :goto_5e
    if-ge v13, v7, :cond_da

    .line 199
    add-int v14, v6, v8

    mul-int/lit8 v15, v13, 0x4

    add-int/2addr v14, v15

    invoke-static {v0, v14}, Ltop/niunaijun/blackboxa/importer/ArchivePlan;->i32([BI)I

    move-result v14

    if-ltz v14, :cond_d2

    if-ltz v12, :cond_d2

    sub-int v15, v9, v12

    if-gt v14, v15, :cond_d2

    .line 200
    add-int v15, v6, v12

    add-int/2addr v15, v14

    .line 201
    and-int/lit16 v14, v11, 0x100

    if-eqz v14, :cond_9c

    invoke-static {v0, v15}, Ltop/niunaijun/blackboxa/importer/ArchivePlan;->length8([BI)[I

    move-result-object v14

    aget v14, v14, v10

    invoke-static {v0, v14}, Ltop/niunaijun/blackboxa/importer/ArchivePlan;->length8([BI)[I

    move-result-object v14

    aget v15, v14, v10

    move/from16 v16, v1

    aget v1, v14, v16

    invoke-static {v0, v15, v1}, Ltop/niunaijun/blackboxa/importer/ArchivePlan;->range([BII)V

    new-instance v1, Ljava/lang/String;

    aget v15, v14, v10

    aget v14, v14, v16

    move/from16 v17, v5

    sget-object v5, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v1, v0, v15, v14, v5}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    invoke-interface {v4, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_c3

    .line 202
    :cond_9c
    move/from16 v16, v1

    move/from16 v17, v5

    invoke-static {v0, v15}, Ltop/niunaijun/blackboxa/importer/ArchivePlan;->length16([BI)[I

    move-result-object v1

    aget v5, v1, v16

    div-int/lit8 v14, v9, 0x2

    if-gt v5, v14, :cond_ca

    aget v5, v1, v10

    aget v14, v1, v16

    mul-int/lit8 v14, v14, 0x2

    invoke-static {v0, v5, v14}, Ltop/niunaijun/blackboxa/importer/ArchivePlan;->range([BII)V

    new-instance v5, Ljava/lang/String;

    aget v14, v1, v10

    aget v1, v1, v16

    mul-int/lit8 v1, v1, 0x2

    sget-object v15, Ljava/nio/charset/StandardCharsets;->UTF_16LE:Ljava/nio/charset/Charset;

    invoke-direct {v5, v0, v14, v1, v15}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 198
    :goto_c3
    add-int/lit8 v13, v13, 0x1

    move/from16 v1, v16

    move/from16 v5, v17

    goto :goto_5e

    .line 202
    :cond_ca
    new-instance v0, Ljava/io/IOException;

    const-string v1, "\u041d\u0435\u0432\u0435\u0440\u043d\u0430\u044f \u0434\u043b\u0438\u043d\u0430 \u0441\u0442\u0440\u043e\u043a\u0438"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 199
    :cond_d2
    new-instance v0, Ljava/io/IOException;

    const-string v1, "\u041d\u0435\u0432\u0435\u0440\u043d\u043e\u0435 \u0441\u043c\u0435\u0449\u0435\u043d\u0438\u0435 XML"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 204
    :cond_da
    move/from16 v16, v1

    move/from16 v17, v5

    move/from16 v22, v6

    goto/16 :goto_253

    .line 197
    :cond_e2
    new-instance v0, Ljava/io/IOException;

    const-string v1, "\u041d\u0435\u0432\u0435\u0440\u043d\u0430\u044f \u0442\u0430\u0431\u043b\u0438\u0446\u0430 \u0441\u0442\u0440\u043e\u043a"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 204
    :cond_ea
    move/from16 v16, v1

    move/from16 v17, v5

    const/16 v1, 0x102

    if-ne v7, v1, :cond_251

    .line 205
    add-int/2addr v8, v6

    add-int/lit8 v1, v8, 0x4

    invoke-static {v0, v1}, Ltop/niunaijun/blackboxa/importer/ArchivePlan;->i32([BI)I

    move-result v1

    invoke-static {v4, v1}, Ltop/niunaijun/blackboxa/importer/ArchivePlan;->str(Ljava/util/List;I)Ljava/lang/String;

    move-result-object v1

    add-int/lit8 v5, v8, 0x8

    invoke-static {v0, v5}, Ltop/niunaijun/blackboxa/importer/ArchivePlan;->u16([BI)I

    move-result v5

    add-int/lit8 v7, v8, 0xa

    invoke-static {v0, v7}, Ltop/niunaijun/blackboxa/importer/ArchivePlan;->u16([BI)I

    move-result v7

    add-int/lit8 v11, v8, 0xc

    invoke-static {v0, v11}, Ltop/niunaijun/blackboxa/importer/ArchivePlan;->u16([BI)I

    move-result v11

    .line 206
    const/16 v12, 0x14

    if-lt v7, v12, :cond_249

    const/16 v13, 0x2710

    if-gt v11, v13, :cond_249

    .line 207
    nop

    .line 208
    const-string v13, ""

    move-object v14, v13

    move/from16 v15, v16

    :goto_11d
    move/from16 v18, v12

    const-string v12, "meta-data"

    if-ge v15, v11, :cond_21d

    .line 209
    add-int v19, v8, v5

    mul-int v20, v15, v7

    add-int v10, v19, v20

    add-int v19, v6, v9

    add-int/lit8 v3, v19, -0x14

    if-gt v10, v3, :cond_215

    .line 210
    add-int/lit8 v3, v10, 0x4

    invoke-static {v0, v3}, Ltop/niunaijun/blackboxa/importer/ArchivePlan;->i32([BI)I

    move-result v3

    invoke-static {v4, v3}, Ltop/niunaijun/blackboxa/importer/ArchivePlan;->str(Ljava/util/List;I)Ljava/lang/String;

    move-result-object v3

    move/from16 v19, v5

    add-int/lit8 v5, v10, 0x8

    invoke-static {v0, v5}, Ltop/niunaijun/blackboxa/importer/ArchivePlan;->i32([BI)I

    move-result v5

    add-int/lit8 v21, v10, 0xf

    move/from16 v22, v6

    aget-byte v6, v0, v21

    and-int/lit16 v6, v6, 0xff

    add-int/lit8 v10, v10, 0x10

    invoke-static {v0, v10}, Ltop/niunaijun/blackboxa/importer/ArchivePlan;->i32([BI)I

    move-result v10

    .line 211
    const/4 v0, -0x1

    if-eq v5, v0, :cond_159

    invoke-static {v4, v5}, Ltop/niunaijun/blackboxa/importer/ArchivePlan;->str(Ljava/util/List;I)Ljava/lang/String;

    move-result-object v0

    move-object v5, v0

    const/4 v0, 0x3

    goto :goto_165

    :cond_159
    const/4 v0, 0x3

    if-ne v6, v0, :cond_161

    invoke-static {v4, v10}, Ltop/niunaijun/blackboxa/importer/ArchivePlan;->str(Ljava/util/List;I)Ljava/lang/String;

    move-result-object v5

    goto :goto_165

    :cond_161
    invoke-static {v10}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v5

    .line 212
    :goto_165
    const-string v6, "manifest"

    invoke-virtual {v1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1d9

    .line 213
    const-string v6, "package"

    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_177

    iput-object v5, v2, Ltop/niunaijun/blackboxa/importer/ArchivePlan$Manifest;->pkg:Ljava/lang/String;

    .line 214
    :cond_177
    const-string v6, "split"

    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_181

    iput-object v5, v2, Ltop/niunaijun/blackboxa/importer/ArchivePlan$Manifest;->split:Ljava/lang/String;

    .line 215
    :cond_181
    const-string v6, "configForSplit"

    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_18b

    iput-object v5, v2, Ltop/niunaijun/blackboxa/importer/ArchivePlan$Manifest;->configFor:Ljava/lang/String;

    .line 216
    :cond_18b
    const-string v5, "versionCode"

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    const-wide v23, 0xffffffffL

    if-eqz v5, :cond_1aa

    iget-wide v5, v2, Ltop/niunaijun/blackboxa/importer/ArchivePlan$Manifest;->version:J

    const-wide v25, -0x100000000L

    and-long v5, v5, v25

    move-object/from16 v20, v1

    int-to-long v0, v10

    and-long v0, v0, v23

    or-long/2addr v0, v5

    iput-wide v0, v2, Ltop/niunaijun/blackboxa/importer/ArchivePlan$Manifest;->version:J

    goto :goto_1ac

    :cond_1aa
    move-object/from16 v20, v1

    .line 217
    :goto_1ac
    const-string v0, "versionCodeMajor"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1bf

    iget-wide v0, v2, Ltop/niunaijun/blackboxa/importer/ArchivePlan$Manifest;->version:J

    and-long v0, v0, v23

    int-to-long v5, v10

    const/16 v12, 0x20

    shl-long/2addr v5, v12

    or-long/2addr v0, v5

    iput-wide v0, v2, Ltop/niunaijun/blackboxa/importer/ArchivePlan$Manifest;->version:J

    .line 218
    :cond_1bf
    const-string v0, "revisionCode"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1c9

    iput v10, v2, Ltop/niunaijun/blackboxa/importer/ArchivePlan$Manifest;->revision:I

    .line 219
    :cond_1c9
    const-string v0, "isSplitRequired"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1d6

    if-eqz v10, :cond_1d6

    const/4 v0, 0x1

    iput-boolean v0, v2, Ltop/niunaijun/blackboxa/importer/ArchivePlan$Manifest;->requiresSplits:Z

    :cond_1d6
    move-object/from16 v1, v20

    goto :goto_207

    .line 220
    :cond_1d9
    move-object/from16 v20, v1

    const-string v0, "uses-split"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v6, "name"

    if-eqz v0, :cond_1f1

    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1f1

    iget-object v0, v2, Ltop/niunaijun/blackboxa/importer/ArchivePlan$Manifest;->uses:Ljava/util/Set;

    invoke-interface {v0, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_207

    .line 221
    :cond_1f1
    invoke-virtual {v1, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_207

    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1fe

    move-object v13, v5

    :cond_1fe
    const-string v0, "value"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_207

    move-object v14, v5

    .line 208
    :cond_207
    :goto_207
    add-int/lit8 v15, v15, 0x1

    move-object/from16 v0, p0

    move/from16 v12, v18

    move/from16 v5, v19

    move/from16 v6, v22

    const/4 v3, 0x3

    const/4 v10, 0x1

    goto/16 :goto_11d

    .line 209
    :cond_215
    new-instance v0, Ljava/io/IOException;

    const-string v1, "\u0410\u0442\u0440\u0438\u0431\u0443\u0442 \u0437\u0430 \u043f\u0440\u0435\u0434\u0435\u043b\u0430\u043c\u0438 XML"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 223
    :cond_21d
    move/from16 v22, v6

    invoke-virtual {v1, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_253

    const-string v0, "com.android.vending.splits.required"

    invoke-virtual {v13, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_253

    const-string v0, "true"

    invoke-virtual {v14, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_245

    const-string v0, "-1"

    invoke-virtual {v14, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_245

    const-string v0, "1"

    invoke-virtual {v14, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_253

    :cond_245
    const/4 v0, 0x1

    iput-boolean v0, v2, Ltop/niunaijun/blackboxa/importer/ArchivePlan$Manifest;->requiresSplits:Z

    goto :goto_253

    .line 206
    :cond_249
    new-instance v0, Ljava/io/IOException;

    const-string v1, "\u041d\u0435\u0432\u0435\u0440\u043d\u044b\u0435 \u0430\u0442\u0440\u0438\u0431\u0443\u0442\u044b XML"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 204
    :cond_251
    move/from16 v22, v6

    .line 225
    :cond_253
    :goto_253
    add-int v6, v22, v9

    .line 226
    move-object/from16 v0, p0

    move/from16 v1, v16

    move/from16 v5, v17

    const/4 v3, 0x3

    goto/16 :goto_21

    .line 194
    :cond_25e
    new-instance v0, Ljava/io/IOException;

    const-string v1, "\u041f\u043e\u0432\u0440\u0435\u0436\u0434\u0451\u043d\u043d\u044b\u0439 XML chunk"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 227
    :cond_266
    iget-object v0, v2, Ltop/niunaijun/blackboxa/importer/ArchivePlan$Manifest;->pkg:Ljava/lang/String;

    if-eqz v0, :cond_26b

    return-object v2

    :cond_26b
    new-instance v0, Ljava/io/IOException;

    const-string v1, "\u0412 \u043c\u0430\u043d\u0438\u0444\u0435\u0441\u0442\u0435 \u043d\u0435\u0442 package"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 190
    :cond_273
    new-instance v0, Ljava/io/IOException;

    const-string v1, "\u041d\u0435 Android binary XML"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method static compatible(Ltop/niunaijun/blackboxa/importer/ArchivePlan$Manifest;)Z
    .registers 2

    .line 153
    const-string v0, "arm64-v8a"

    invoke-static {p0, v0}, Ltop/niunaijun/blackboxa/importer/ArchivePlan;->compatible(Ltop/niunaijun/blackboxa/importer/ArchivePlan$Manifest;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static compatible(Ltop/niunaijun/blackboxa/importer/ArchivePlan$Manifest;Ljava/lang/String;)Z
    .registers 3

    .line 156
    iget-object v0, p0, Ltop/niunaijun/blackboxa/importer/ArchivePlan$Manifest;->abis:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_f

    iget-object p0, p0, Ltop/niunaijun/blackboxa/importer/ArchivePlan$Manifest;->abis:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0

    .line 157
    :cond_f
    iget-object p0, p0, Ltop/niunaijun/blackboxa/importer/ArchivePlan$Manifest;->split:Ljava/lang/String;

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 158
    const-string v0, "x86"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_42

    const-string v0, "mips"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_42

    const-string v0, "arm64-v8a"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_38

    const-string p1, "armeabi"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_40

    goto :goto_42

    :cond_38
    const-string p1, "arm64"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_42

    :cond_40
    const/4 p0, 0x1

    goto :goto_43

    :cond_42
    :goto_42
    const/4 p0, 0x0

    :goto_43
    return p0
.end method

.method public static copy(Ljava/io/InputStream;Ljava/io/File;J)V
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 45
    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    .line 46
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-nez v1, :cond_2a

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    move-result v1

    if-eqz v1, :cond_11

    goto :goto_2a

    :cond_11
    new-instance p0, Ljava/io/IOException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "\u041d\u0435 \u0441\u043e\u0437\u0434\u0430\u0442\u044c \u043f\u0430\u043f\u043a\u0443: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 47
    :cond_2a
    :goto_2a
    nop

    .line 48
    :try_start_2b
    new-instance v0, Ljava/io/BufferedOutputStream;

    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v0, v1}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_35
    .catch Ljava/io/IOException; {:try_start_2b .. :try_end_35} :catch_63

    .line 49
    const/high16 v1, 0x20000

    :try_start_37
    new-array v1, v1, [B

    const-wide/16 v2, 0x0

    .line 51
    :goto_3b
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v4

    const/4 v5, -0x1

    if-eq v4, v5, :cond_55

    .line 52
    int-to-long v5, v4

    add-long/2addr v2, v5

    .line 53
    cmp-long v5, v2, p2

    if-gtz v5, :cond_4d

    .line 54
    const/4 v5, 0x0

    invoke-virtual {v0, v1, v5, v4}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_3b

    .line 53
    :cond_4d
    new-instance p0, Ljava/io/IOException;

    const-string p2, "\u041f\u0440\u0435\u0432\u044b\u0448\u0435\u043d \u043b\u0438\u043c\u0438\u0442 \u0440\u0430\u0437\u043c\u0435\u0440\u0430 \u0438\u043c\u043f\u043e\u0440\u0442\u0430"

    invoke-direct {p0, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_55
    .catchall {:try_start_37 .. :try_end_55} :catchall_59

    .line 56
    :cond_55
    :try_start_55
    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V
    :try_end_58
    .catch Ljava/io/IOException; {:try_start_55 .. :try_end_58} :catch_63

    .line 57
    return-void

    .line 48
    :catchall_59
    move-exception p0

    :try_start_5a
    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V
    :try_end_5d
    .catchall {:try_start_5a .. :try_end_5d} :catchall_5e

    goto :goto_62

    :catchall_5e
    move-exception p2

    :try_start_5f
    invoke-virtual {p0, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_62
    throw p0
    :try_end_63
    .catch Ljava/io/IOException; {:try_start_5f .. :try_end_63} :catch_63

    .line 56
    :catch_63
    move-exception p0

    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    throw p0
.end method

.method static i32([BI)I
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 184
    invoke-static {p0, p1}, Ltop/niunaijun/blackboxa/importer/ArchivePlan;->u16([BI)I

    move-result v0

    add-int/lit8 p1, p1, 0x2

    invoke-static {p0, p1}, Ltop/niunaijun/blackboxa/importer/ArchivePlan;->u16([BI)I

    move-result p0

    shl-int/lit8 p0, p0, 0x10

    or-int/2addr p0, v0

    return p0
.end method

.method public static inside(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 38
    new-instance v0, Ljava/io/File;

    invoke-static {p1}, Ltop/niunaijun/blackboxa/importer/ArchivePlan;->safePath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 39
    invoke-virtual {v0}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-object v1, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_2b

    .line 41
    return-object v0

    .line 40
    :cond_2b
    new-instance p0, Ljava/io/IOException;

    const-string p1, "\u041f\u0443\u0442\u044c \u0432\u044b\u0445\u043e\u0434\u0438\u0442 \u0437\u0430 \u043f\u0430\u043f\u043a\u0443 \u0438\u043c\u043f\u043e\u0440\u0442\u0430"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static length16([BI)[I
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 188
    invoke-static {p0, p1}, Ltop/niunaijun/blackboxa/importer/ArchivePlan;->u16([BI)I

    move-result v0

    add-int/lit8 p1, p1, 0x2

    const v1, 0x8000

    and-int/2addr v1, v0

    if-eqz v1, :cond_17

    and-int/lit16 v0, v0, 0x7fff

    shl-int/lit8 v0, v0, 0x10

    invoke-static {p0, p1}, Ltop/niunaijun/blackboxa/importer/ArchivePlan;->u16([BI)I

    move-result p0

    or-int/2addr v0, p0

    add-int/lit8 p1, p1, 0x2

    :cond_17
    filled-new-array {v0, p1}, [I

    move-result-object p0

    return-object p0
.end method

.method static length8([BI)[I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 187
    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Ltop/niunaijun/blackboxa/importer/ArchivePlan;->range([BII)V

    add-int/lit8 v1, p1, 0x1

    aget-byte p1, p0, p1

    and-int/lit16 p1, p1, 0xff

    and-int/lit16 v2, p1, 0x80

    if-eqz v2, :cond_1d

    invoke-static {p0, v1, v0}, Ltop/niunaijun/blackboxa/importer/ArchivePlan;->range([BII)V

    and-int/lit8 p1, p1, 0x7f

    shl-int/lit8 p1, p1, 0x8

    add-int/lit8 v0, v1, 0x1

    aget-byte p0, p0, v1

    and-int/lit16 p0, p0, 0xff

    or-int/2addr p1, p0

    move v1, v0

    :cond_1d
    filled-new-array {p1, v1}, [I

    move-result-object p0

    return-object p0
.end method

.method public static manifest(Ljava/io/File;)Ltop/niunaijun/blackboxa/importer/ArchivePlan$Manifest;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 163
    new-instance v0, Ljava/util/zip/ZipFile;

    invoke-direct {v0, p0}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V

    .line 164
    :try_start_5
    const-string p0, "AndroidManifest.xml"

    invoke-virtual {v0, p0}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object p0

    .line 165
    if-eqz p0, :cond_95

    invoke-virtual {p0}, Ljava/util/zip/ZipEntry;->getSize()J

    move-result-wide v1

    const-wide/32 v3, 0x800000

    cmp-long v1, v1, v3

    if-gtz v1, :cond_95

    .line 166
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 167
    invoke-virtual {v0, p0}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object p0
    :try_end_21
    .catchall {:try_start_5 .. :try_end_21} :catchall_9d

    .line 168
    const/16 v2, 0x2000

    :try_start_23
    new-array v2, v2, [B

    .line 169
    :goto_25
    invoke-virtual {p0, v2}, Ljava/io/InputStream;->read([B)I

    move-result v3

    const/4 v4, -0x1

    if-eq v3, v4, :cond_41

    const/4 v4, 0x0

    invoke-virtual {v1, v2, v4, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v3

    const/high16 v4, 0x800000

    if-gt v3, v4, :cond_39

    goto :goto_25

    :cond_39
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Manifest \u0441\u043b\u0438\u0448\u043a\u043e\u043c \u0431\u043e\u043b\u044c\u0448\u043e\u0439"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_41
    .catchall {:try_start_23 .. :try_end_41} :catchall_89

    .line 170
    :cond_41
    if-eqz p0, :cond_46

    :try_start_43
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 171
    :cond_46
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    invoke-static {p0}, Ltop/niunaijun/blackboxa/importer/ArchivePlan;->binaryManifest([B)Ltop/niunaijun/blackboxa/importer/ArchivePlan$Manifest;

    move-result-object p0

    .line 172
    invoke-virtual {v0}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    move-result-object v1

    .line 173
    :goto_52
    invoke-interface {v1}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v2

    if-eqz v2, :cond_85

    .line 174
    invoke-interface {v1}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/zip/ZipEntry;

    invoke-virtual {v2}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v2

    .line 175
    const-string v3, "lib/"

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_84

    const-string v3, ".so"

    invoke-virtual {v2, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_84

    .line 176
    const-string v3, "/"

    invoke-virtual {v2, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    array-length v3, v2

    const/4 v4, 0x3

    if-ne v3, v4, :cond_84

    iget-object v3, p0, Ltop/niunaijun/blackboxa/importer/ArchivePlan$Manifest;->abis:Ljava/util/Set;

    const/4 v4, 0x1

    aget-object v2, v2, v4

    invoke-interface {v3, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_84
    .catchall {:try_start_43 .. :try_end_84} :catchall_9d

    .line 178
    :cond_84
    goto :goto_52

    .line 179
    :cond_85
    invoke-virtual {v0}, Ljava/util/zip/ZipFile;->close()V

    .line 180
    return-object p0

    .line 167
    :catchall_89
    move-exception v1

    if-eqz p0, :cond_94

    :try_start_8c
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_8f
    .catchall {:try_start_8c .. :try_end_8f} :catchall_90

    goto :goto_94

    :catchall_90
    move-exception p0

    :try_start_91
    invoke-virtual {v1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_94
    :goto_94
    throw v1

    .line 165
    :cond_95
    new-instance p0, Ljava/io/IOException;

    const-string v1, "\u041d\u0435\u0442 AndroidManifest.xml \u0432 APK"

    invoke-direct {p0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_9d
    .catchall {:try_start_91 .. :try_end_9d} :catchall_9d

    .line 163
    :catchall_9d
    move-exception p0

    :try_start_9e
    invoke-virtual {v0}, Ljava/util/zip/ZipFile;->close()V
    :try_end_a1
    .catchall {:try_start_9e .. :try_end_a1} :catchall_a2

    goto :goto_a6

    :catchall_a2
    move-exception v0

    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_a6
    throw p0
.end method

.method static range([BII)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 185
    if-ltz p1, :cond_9

    if-ltz p2, :cond_9

    array-length p0, p0

    sub-int/2addr p0, p2

    if-gt p1, p0, :cond_9

    return-void

    :cond_9
    new-instance p0, Ljava/io/IOException;

    const-string p1, "\u041f\u043e\u0432\u0440\u0435\u0436\u0434\u0451\u043d\u043d\u044b\u0439 binary XML"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static safePath(Ljava/lang/String;)Ljava/lang/String;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 29
    if-eqz p0, :cond_5f

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_5f

    const-string v0, "/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_5f

    const-string v1, "\\"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_5f

    const-string v1, ":"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_5f

    .line 31
    const/4 v1, -0x1

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_28
    if-ge v3, v1, :cond_5e

    aget-object v4, v0, v3

    .line 32
    const-string v5, ".."

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_45

    const-string v5, "."

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_45

    invoke-virtual {v4, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    if-gez v4, :cond_45

    .line 31
    add-int/lit8 v3, v3, 0x1

    goto :goto_28

    .line 33
    :cond_45
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u041d\u0435\u0431\u0435\u0437\u043e\u043f\u0430\u0441\u043d\u044b\u0439 \u043f\u0443\u0442\u044c: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 34
    :cond_5e
    return-object p0

    .line 30
    :cond_5f
    new-instance p0, Ljava/io/IOException;

    const-string v0, "\u041d\u0435\u0434\u043e\u043f\u0443\u0441\u0442\u0438\u043c\u044b\u0439 \u043f\u0443\u0442\u044c \u0432 \u0430\u0440\u0445\u0438\u0432\u0435"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static str(Ljava/util/List;I)Ljava/lang/String;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;I)",
            "Ljava/lang/String;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 186
    const/4 v0, -0x1

    if-ne p1, v0, :cond_6

    const-string p0, ""

    return-object p0

    :cond_6
    if-ltz p1, :cond_15

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p1, v0, :cond_15

    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0

    :cond_15
    new-instance p0, Ljava/io/IOException;

    const-string p1, "\u041d\u0435\u0432\u0435\u0440\u043d\u044b\u0439 \u0438\u043d\u0434\u0435\u043a\u0441 XML"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static u16([BI)I
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 183
    const/4 v0, 0x2

    invoke-static {p0, p1, v0}, Ltop/niunaijun/blackboxa/importer/ArchivePlan;->range([BII)V

    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 p1, p1, 0x1

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x8

    or-int/2addr p0, v0

    return p0
.end method

.method public static unpack(Ljava/io/File;Ljava/io/File;)Ltop/niunaijun/blackboxa/importer/ArchivePlan;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 60
    const-string v0, "arm64-v8a"

    .line 61
    :try_start_2
    const-string v1, "android.os.Process"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "is64Bit"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v3, [Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-virtual {v1, v3, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-nez v1, :cond_24

    const-string v0, "armeabi-v7a"
    :try_end_22
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_22} :catch_23

    goto :goto_24

    :catch_23
    move-exception v1

    .line 62
    :cond_24
    :goto_24
    invoke-static {p0, p1, v0}, Ltop/niunaijun/blackboxa/importer/ArchivePlan;->unpack(Ljava/io/File;Ljava/io/File;Ljava/lang/String;)Ltop/niunaijun/blackboxa/importer/ArchivePlan;

    move-result-object p0

    return-object p0
.end method

.method public static unpack(Ljava/io/File;Ljava/io/File;Ljava/lang/String;)Ltop/niunaijun/blackboxa/importer/ArchivePlan;
    .registers 31
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 65
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    const-string v3, "Android/obb/"

    const-string v4, ".apk"

    const-string v5, "arm64-v8a"

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_23

    const-string v5, "armeabi-v7a"

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1b

    goto :goto_23

    :cond_1b
    new-instance v0, Ljava/io/IOException;

    const-string v1, "\u041d\u0435\u043f\u043e\u0434\u0434\u0435\u0440\u0436\u0438\u0432\u0430\u0435\u043c\u0430\u044f \u0430\u0440\u0445\u0438\u0442\u0435\u043a\u0442\u0443\u0440\u0430 \u0438\u043c\u043f\u043e\u0440\u0442\u0430"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 66
    :cond_23
    :goto_23
    new-instance v5, Ltop/niunaijun/blackboxa/importer/ArchivePlan;

    invoke-direct {v5}, Ltop/niunaijun/blackboxa/importer/ArchivePlan;-><init>()V

    .line 67
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 68
    new-instance v7, Ljava/util/LinkedHashMap;

    invoke-direct {v7}, Ljava/util/LinkedHashMap;-><init>()V

    .line 69
    new-instance v8, Ljava/util/zip/ZipFile;

    invoke-direct {v8, v0}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V

    .line 70
    :try_start_37
    const-string v9, "AndroidManifest.xml"

    invoke-virtual {v8, v9}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object v9
    :try_end_3d
    .catchall {:try_start_37 .. :try_end_3d} :catchall_4b2

    const-string v10, "/"

    const-string v11, "apk/base.apk"

    const-wide v12, 0x600000000L

    const/4 v15, 0x1

    if-eqz v9, :cond_70

    .line 71
    :try_start_49
    invoke-static {v1, v11}, Ltop/niunaijun/blackboxa/importer/ArchivePlan;->inside(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v3

    .line 72
    new-instance v4, Ljava/io/FileInputStream;

    invoke-direct {v4, v0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_52
    .catchall {:try_start_49 .. :try_end_52} :catchall_6a

    :try_start_52
    invoke-static {v4, v3, v12, v13}, Ltop/niunaijun/blackboxa/importer/ArchivePlan;->copy(Ljava/io/InputStream;Ljava/io/File;J)V
    :try_end_55
    .catchall {:try_start_52 .. :try_end_55} :catchall_5f

    :try_start_55
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V

    .line 73
    invoke-interface {v6, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_5b
    .catchall {:try_start_55 .. :try_end_5b} :catchall_6a

    .line 74
    move-object/from16 v23, v8

    goto/16 :goto_25f

    .line 72
    :catchall_5f
    move-exception v0

    move-object v1, v0

    :try_start_61
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_64
    .catchall {:try_start_61 .. :try_end_64} :catchall_65

    goto :goto_69

    :catchall_65
    move-exception v0

    :try_start_66
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_69
    throw v1
    :try_end_6a
    .catchall {:try_start_66 .. :try_end_6a} :catchall_6a

    .line 69
    :catchall_6a
    move-exception v0

    move-object v1, v0

    move-object/from16 v23, v8

    goto/16 :goto_4b6

    .line 75
    :cond_70
    :try_start_70
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 76
    invoke-virtual {v8}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    move-result-object v9

    .line 77
    const/16 v16, 0x0

    .line 78
    :goto_7b
    invoke-interface {v9}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v17

    if-eqz v17, :cond_25d

    .line 79
    invoke-interface {v9}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v17

    move-wide/from16 v18, v12

    move-object/from16 v12, v17

    check-cast v12, Ljava/util/zip/ZipEntry;

    .line 80
    add-int/lit8 v13, v16, 0x1

    const v14, 0x186a0

    if-gt v13, v14, :cond_250

    .line 81
    invoke-virtual {v12}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v14

    invoke-static {v14}, Ltop/niunaijun/blackboxa/importer/ArchivePlan;->safePath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    .line 82
    invoke-interface {v0, v14}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v17

    if-eqz v17, :cond_235

    .line 83
    invoke-virtual {v12}, Ljava/util/zip/ZipEntry;->isDirectory()Z

    move-result v17

    if-eqz v17, :cond_b2

    move-object/from16 p0, v0

    move-object/from16 v21, v3

    move-object/from16 v20, v4

    move-object/from16 v23, v8

    move-object/from16 v22, v9

    goto/16 :goto_1f6

    .line 85
    :cond_b2
    move/from16 v17, v15

    sget-object v15, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v14, v15}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v15, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v15
    :try_end_be
    .catchall {:try_start_70 .. :try_end_be} :catchall_4b2

    if-eqz v15, :cond_e3

    .line 86
    :try_start_c0
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 p0, v0

    const-string v0, "apk/part-"

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v15

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_dd
    .catchall {:try_start_c0 .. :try_end_dd} :catchall_6a

    move-object/from16 v21, v3

    move-object/from16 v20, v4

    goto/16 :goto_16a

    .line 87
    :cond_e3
    move-object/from16 p0, v0

    :try_start_e5
    const-string v0, "Android/data/"

    invoke-virtual {v14, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0
    :try_end_eb
    .catchall {:try_start_e5 .. :try_end_eb} :catchall_4b2

    const-string v15, "resources/"

    if-nez v0, :cond_155

    :try_start_ef
    invoke-virtual {v14, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_fa

    move-object/from16 v21, v3

    move-object/from16 v20, v4

    goto :goto_159

    .line 91
    :cond_fa
    const/16 v0, 0x2f

    invoke-virtual {v14, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {v14, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 92
    const-string v14, "(?:main|patch)\\.[0-9]+\\.([A-Za-z0-9_]+(?:\\.[A-Za-z0-9_]+)+)\\.obb"

    invoke-static {v14}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v14

    invoke-virtual {v14, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v14

    .line 93
    invoke-virtual {v14}, Ljava/util/regex/Matcher;->matches()Z

    move-result v20

    if-nez v20, :cond_120

    move-object/from16 v21, v3

    move-object/from16 v20, v4

    move-object/from16 v23, v8

    move-object/from16 v22, v9

    goto/16 :goto_1f6

    .line 94
    :cond_120
    move-object/from16 v20, v4

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    move-object/from16 v21, v3

    move/from16 v3, v17

    invoke-virtual {v14, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v4, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    .line 95
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_154
    .catchall {:try_start_ef .. :try_end_154} :catchall_6a

    goto :goto_16a

    .line 87
    :cond_155
    move-object/from16 v21, v3

    move-object/from16 v20, v4

    .line 88
    :goto_159
    :try_start_159
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 97
    :goto_16a
    invoke-static {v1, v0}, Ltop/niunaijun/blackboxa/importer/ArchivePlan;->inside(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v3

    .line 98
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v4

    if-nez v4, :cond_21a

    .line 99
    new-instance v4, Ljava/util/zip/CRC32;

    invoke-direct {v4}, Ljava/util/zip/CRC32;-><init>()V

    .line 100
    new-instance v15, Ljava/util/zip/CheckedInputStream;

    move-object/from16 v22, v9

    invoke-virtual {v8, v12}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v9

    invoke-direct {v15, v9, v4}, Ljava/util/zip/CheckedInputStream;-><init>(Ljava/io/InputStream;Ljava/util/zip/Checksum;)V
    :try_end_184
    .catchall {:try_start_159 .. :try_end_184} :catchall_4b2

    move-object/from16 v23, v8

    :try_start_186
    iget-wide v8, v5, Ltop/niunaijun/blackboxa/importer/ArchivePlan;->bytes:J

    sub-long v8, v18, v8

    invoke-static {v15, v3, v8, v9}, Ltop/niunaijun/blackboxa/importer/ArchivePlan;->copy(Ljava/io/InputStream;Ljava/io/File;J)V
    :try_end_18d
    .catchall {:try_start_186 .. :try_end_18d} :catchall_20f

    :try_start_18d
    invoke-virtual {v15}, Ljava/io/InputStream;->close()V

    .line 101
    invoke-virtual {v12}, Ljava/util/zip/ZipEntry;->getSize()J

    move-result-wide v8

    const-wide/16 v24, 0x0

    cmp-long v8, v8, v24

    if-ltz v8, :cond_1a6

    invoke-virtual {v3}, Ljava/io/File;->length()J

    move-result-wide v8

    invoke-virtual {v12}, Ljava/util/zip/ZipEntry;->getSize()J

    move-result-wide v26

    cmp-long v8, v8, v26

    if-nez v8, :cond_1bb

    :cond_1a6
    invoke-virtual {v12}, Ljava/util/zip/ZipEntry;->getCrc()J

    move-result-wide v8

    cmp-long v8, v8, v24

    if-ltz v8, :cond_1d4

    invoke-virtual {v4}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide v8

    invoke-virtual {v12}, Ljava/util/zip/ZipEntry;->getCrc()J

    move-result-wide v24

    cmp-long v4, v8, v24

    if-nez v4, :cond_1bb

    goto :goto_1d4

    .line 102
    :cond_1bb
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u041f\u043e\u0432\u0440\u0435\u0436\u0434\u0451\u043d\u043d\u044b\u0439 \u0444\u0430\u0439\u043b \u0432 \u0430\u0440\u0445\u0438\u0432\u0435: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 103
    :cond_1d4
    :goto_1d4
    iget-wide v8, v5, Ltop/niunaijun/blackboxa/importer/ArchivePlan;->bytes:J

    invoke-virtual {v3}, Ljava/io/File;->length()J

    move-result-wide v24

    add-long v8, v8, v24

    iput-wide v8, v5, Ltop/niunaijun/blackboxa/importer/ArchivePlan;->bytes:J

    .line 104
    iget-wide v8, v5, Ltop/niunaijun/blackboxa/importer/ArchivePlan;->bytes:J

    cmp-long v4, v8, v18

    if-gtz v4, :cond_207

    .line 105
    const-string v4, "apk/"

    invoke-virtual {v0, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1f0

    invoke-interface {v6, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1f5

    .line 106
    :cond_1f0
    iget-object v0, v5, Ltop/niunaijun/blackboxa/importer/ArchivePlan;->resourcePaths:Ljava/util/List;

    invoke-interface {v0, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 107
    :goto_1f5
    nop

    .line 78
    :goto_1f6
    move-object/from16 v0, p0

    move/from16 v16, v13

    move-wide/from16 v12, v18

    move-object/from16 v4, v20

    move-object/from16 v3, v21

    move-object/from16 v9, v22

    move-object/from16 v8, v23

    const/4 v15, 0x1

    goto/16 :goto_7b

    .line 104
    :cond_207
    new-instance v0, Ljava/io/IOException;

    const-string v1, "\u0410\u0440\u0445\u0438\u0432 \u0441\u043b\u0438\u0448\u043a\u043e\u043c \u0431\u043e\u043b\u044c\u0448\u043e\u0439"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_20f
    .catchall {:try_start_18d .. :try_end_20f} :catchall_25a

    .line 100
    :catchall_20f
    move-exception v0

    move-object v1, v0

    :try_start_211
    invoke-virtual {v15}, Ljava/io/InputStream;->close()V
    :try_end_214
    .catchall {:try_start_211 .. :try_end_214} :catchall_215

    goto :goto_219

    :catchall_215
    move-exception v0

    :try_start_216
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_219
    throw v1

    .line 98
    :cond_21a
    move-object/from16 v23, v8

    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u041f\u043e\u0432\u0442\u043e\u0440\u044f\u044e\u0449\u0438\u0439\u0441\u044f \u0440\u0435\u0441\u0443\u0440\u0441 \u043f\u043e\u0441\u043b\u0435 \u043e\u0431\u0440\u0430\u0431\u043e\u0442\u043a\u0438 XAPK: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 82
    :cond_235
    move-object/from16 v23, v8

    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u041f\u043e\u0432\u0442\u043e\u0440\u044f\u044e\u0449\u0438\u0439\u0441\u044f \u0444\u0430\u0439\u043b: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 80
    :cond_250
    move-object/from16 v23, v8

    new-instance v0, Ljava/io/IOException;

    const-string v1, "\u0421\u043b\u0438\u0448\u043a\u043e\u043c \u043c\u043d\u043e\u0433\u043e \u0444\u0430\u0439\u043b\u043e\u0432 \u0432 \u0430\u0440\u0445\u0438\u0432\u0435"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_25a
    .catchall {:try_start_216 .. :try_end_25a} :catchall_25a

    .line 69
    :catchall_25a
    move-exception v0

    goto/16 :goto_4b5

    .line 78
    :cond_25d
    move-object/from16 v23, v8

    .line 109
    :goto_25f
    invoke-virtual/range {v23 .. v23}, Ljava/util/zip/ZipFile;->close()V

    .line 110
    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_4aa

    .line 111
    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_26c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_280

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/io/File;

    invoke-static {v3}, Ltop/niunaijun/blackboxa/importer/ArchivePlan;->manifest(Ljava/io/File;)Ltop/niunaijun/blackboxa/importer/ArchivePlan$Manifest;

    move-result-object v4

    invoke-interface {v7, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_26c

    .line 113
    :cond_280
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 114
    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_289
    :goto_289
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2b3

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/io/File;

    invoke-interface {v7, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ltop/niunaijun/blackboxa/importer/ArchivePlan$Manifest;

    iget-object v8, v8, Ltop/niunaijun/blackboxa/importer/ArchivePlan$Manifest;->split:Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_289

    invoke-interface {v7, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ltop/niunaijun/blackboxa/importer/ArchivePlan$Manifest;

    invoke-static {v8, v2}, Ltop/niunaijun/blackboxa/importer/ArchivePlan;->compatible(Ltop/niunaijun/blackboxa/importer/ArchivePlan$Manifest;Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_289

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_289

    .line 115
    :cond_2b3
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    const/4 v4, 0x1

    if-ne v3, v4, :cond_48b

    .line 116
    const/4 v3, 0x0

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/io/File;

    .line 117
    invoke-interface {v7, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ltop/niunaijun/blackboxa/importer/ArchivePlan$Manifest;

    .line 118
    iget-object v4, v3, Ltop/niunaijun/blackboxa/importer/ArchivePlan$Manifest;->pkg:Ljava/lang/String;

    iput-object v4, v5, Ltop/niunaijun/blackboxa/importer/ArchivePlan;->packageName:Ljava/lang/String;

    .line 119
    iget-object v4, v5, Ltop/niunaijun/blackboxa/importer/ArchivePlan;->packageName:Ljava/lang/String;

    if-eqz v4, :cond_483

    iget-object v4, v5, Ltop/niunaijun/blackboxa/importer/ArchivePlan;->packageName:Ljava/lang/String;

    const-string v8, "[A-Za-z0-9_]+(\\.[A-Za-z0-9_]+)+"

    invoke-virtual {v4, v8}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_483

    .line 121
    new-instance v4, Ljava/util/HashMap;

    invoke-direct {v4}, Ljava/util/HashMap;-><init>()V

    .line 122
    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_2e2
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_34f

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/io/File;

    .line 123
    invoke-interface {v7, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ltop/niunaijun/blackboxa/importer/ArchivePlan$Manifest;

    .line 124
    iget-object v13, v3, Ltop/niunaijun/blackboxa/importer/ArchivePlan$Manifest;->pkg:Ljava/lang/String;

    iget-object v14, v12, Ltop/niunaijun/blackboxa/importer/ArchivePlan$Manifest;->pkg:Ljava/lang/String;

    invoke-virtual {v13, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_347

    iget-wide v13, v3, Ltop/niunaijun/blackboxa/importer/ArchivePlan$Manifest;->version:J

    move-object v15, v6

    move-object/from16 v18, v7

    iget-wide v6, v12, Ltop/niunaijun/blackboxa/importer/ArchivePlan$Manifest;->version:J

    cmp-long v6, v13, v6

    if-nez v6, :cond_347

    .line 125
    invoke-static {v12, v2}, Ltop/niunaijun/blackboxa/importer/ArchivePlan;->compatible(Ltop/niunaijun/blackboxa/importer/ArchivePlan$Manifest;Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_31b

    iget v6, v5, Ltop/niunaijun/blackboxa/importer/ArchivePlan;->skippedAbis:I

    const/16 v17, 0x1

    add-int/lit8 v6, v6, 0x1

    iput v6, v5, Ltop/niunaijun/blackboxa/importer/ArchivePlan;->skippedAbis:I

    move-object v6, v15

    move-object/from16 v7, v18

    goto :goto_2e2

    .line 126
    :cond_31b
    iget-object v6, v12, Ltop/niunaijun/blackboxa/importer/ArchivePlan$Manifest;->split:Ljava/lang/String;

    invoke-interface {v4, v6, v12}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    if-nez v6, :cond_32c

    .line 127
    iget-object v6, v5, Ltop/niunaijun/blackboxa/importer/ArchivePlan;->apks:Ljava/util/List;

    invoke-interface {v6, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 128
    move-object v6, v15

    move-object/from16 v7, v18

    goto :goto_2e2

    .line 126
    :cond_32c
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u041f\u043e\u0432\u0442\u043e\u0440 split: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, v12, Ltop/niunaijun/blackboxa/importer/ArchivePlan$Manifest;->split:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 124
    :cond_347
    new-instance v0, Ljava/io/IOException;

    const-string v1, "APK \u0440\u0430\u0437\u043d\u044b\u0445 \u043f\u0430\u043a\u0435\u0442\u043e\u0432 \u0438\u043b\u0438 \u0432\u0435\u0440\u0441\u0438\u0439 \u0432 \u043e\u0434\u043d\u043e\u043c \u0430\u0440\u0445\u0438\u0432\u0435"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 129
    :cond_34f
    move-object v15, v6

    invoke-interface {v4}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_358
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_3c3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ltop/niunaijun/blackboxa/importer/ArchivePlan$Manifest;

    .line 130
    iget-object v7, v6, Ltop/niunaijun/blackboxa/importer/ArchivePlan$Manifest;->uses:Ljava/util/Set;

    invoke-interface {v7}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_36a
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_396

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-interface {v4, v8}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_37d

    goto :goto_36a

    :cond_37d
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u041d\u0435 \u0445\u0432\u0430\u0442\u0430\u0435\u0442 split: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 131
    :cond_396
    iget-object v7, v6, Ltop/niunaijun/blackboxa/importer/ArchivePlan$Manifest;->configFor:Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_3c2

    iget-object v7, v6, Ltop/niunaijun/blackboxa/importer/ArchivePlan$Manifest;->configFor:Ljava/lang/String;

    invoke-interface {v4, v7}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_3a7

    goto :goto_3c2

    :cond_3a7
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u041d\u0435 \u0445\u0432\u0430\u0442\u0430\u0435\u0442 feature split: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, v6, Ltop/niunaijun/blackboxa/importer/ArchivePlan$Manifest;->configFor:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 132
    :cond_3c2
    :goto_3c2
    goto :goto_358

    .line 133
    :cond_3c3
    iget-boolean v2, v3, Ltop/niunaijun/blackboxa/importer/ArchivePlan$Manifest;->requiresSplits:Z

    if-eqz v2, :cond_3d9

    iget-object v2, v5, Ltop/niunaijun/blackboxa/importer/ArchivePlan;->apks:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x1

    if-eq v2, v3, :cond_3d1

    goto :goto_3d9

    :cond_3d1
    new-instance v0, Ljava/io/IOException;

    const-string v1, "\u042d\u0442\u043e \u0442\u043e\u043b\u044c\u043a\u043e base APK: \u0434\u043b\u044f \u0438\u0433\u0440\u044b \u043d\u0443\u0436\u043d\u044b split APK. \u0412\u044b\u0431\u0435\u0440\u0438 \u043f\u043e\u043b\u043d\u044b\u0439 APKS/XAPK."

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 134
    :cond_3d9
    :goto_3d9
    invoke-static {v1, v11}, Ltop/niunaijun/blackboxa/importer/ArchivePlan;->inside(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    .line 135
    invoke-virtual {v0, v1}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3fd

    .line 136
    invoke-virtual {v0, v1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v2

    if-eqz v2, :cond_3f5

    .line 137
    iget-object v2, v5, Ltop/niunaijun/blackboxa/importer/ArchivePlan;->apks:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    iget-object v2, v5, Ltop/niunaijun/blackboxa/importer/ArchivePlan;->apks:Ljava/util/List;

    const/4 v3, 0x0

    invoke-interface {v2, v3, v1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    goto :goto_3fd

    .line 136
    :cond_3f5
    new-instance v0, Ljava/io/IOException;

    const-string v1, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u043f\u043e\u0434\u0433\u043e\u0442\u043e\u0432\u0438\u0442\u044c base APK"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 139
    :cond_3fd
    :goto_3fd
    iput-object v1, v5, Ltop/niunaijun/blackboxa/importer/ArchivePlan;->base:Ljava/io/File;

    .line 141
    invoke-interface {v15}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_403
    :goto_403
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_42c

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/io/File;

    invoke-virtual {v3, v0}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_403

    iget-object v4, v5, Ltop/niunaijun/blackboxa/importer/ArchivePlan;->apks:Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_403

    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    move-result v3

    if-eqz v3, :cond_424

    goto :goto_403

    .line 142
    :cond_424
    new-instance v0, Ljava/io/IOException;

    const-string v1, "\u041d\u0435 \u0443\u0434\u0430\u043b\u0438\u0442\u044c \u043d\u0435\u043f\u043e\u0434\u0445\u043e\u0434\u044f\u0449\u0438\u0439 ABI"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 143
    :cond_42c
    iget-object v0, v5, Ltop/niunaijun/blackboxa/importer/ArchivePlan;->resourcePaths:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_432
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_46b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 144
    const/4 v3, 0x4

    invoke-virtual {v2, v10, v3}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v4

    .line 145
    array-length v6, v4

    if-ne v6, v3, :cond_452

    const/4 v3, 0x2

    aget-object v3, v4, v3

    iget-object v4, v5, Ltop/niunaijun/blackboxa/importer/ArchivePlan;->packageName:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_452

    .line 147
    goto :goto_432

    .line 146
    :cond_452
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u0420\u0435\u0441\u0443\u0440\u0441\u044b \u0434\u0440\u0443\u0433\u043e\u0433\u043e \u043f\u0430\u043a\u0435\u0442\u0430: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 148
    :cond_46b
    iget-object v0, v5, Ltop/niunaijun/blackboxa/importer/ArchivePlan;->apks:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v3, 0x1

    if-le v0, v3, :cond_482

    new-instance v0, Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    const-string v2, ".blackbox-cluster"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->createNewFile()Z

    .line 149
    :cond_482
    return-object v5

    .line 120
    :cond_483
    new-instance v0, Ljava/io/IOException;

    const-string v1, "\u041d\u0435\u043a\u043e\u0440\u0440\u0435\u043a\u0442\u043d\u043e\u0435 \u0438\u043c\u044f \u043f\u0430\u043a\u0435\u0442\u0430"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 115
    :cond_48b
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u041d\u0443\u0436\u0435\u043d \u043e\u0434\u0438\u043d base APK. \u042d\u043a\u0441\u043f\u043e\u0440\u0442\u0438\u0440\u0443\u0439 APKS \u0434\u043b\u044f "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", \u0431\u0435\u0437 \u043d\u0435\u0441\u043a\u043e\u043b\u044c\u043a\u0438\u0445 \u0432\u0430\u0440\u0438\u0430\u043d\u0442\u043e\u0432."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 110
    :cond_4aa
    new-instance v0, Ljava/io/IOException;

    const-string v1, "\u0412 \u0430\u0440\u0445\u0438\u0432\u0435 \u043d\u0435\u0442 APK. \u041d\u0443\u0436\u0435\u043d APK \u0438\u043b\u0438 ZIP/APKS/XAPK \u0441 APK \u0432\u043d\u0443\u0442\u0440\u0438."

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 69
    :catchall_4b2
    move-exception v0

    move-object/from16 v23, v8

    :goto_4b5
    move-object v1, v0

    :goto_4b6
    :try_start_4b6
    invoke-virtual/range {v23 .. v23}, Ljava/util/zip/ZipFile;->close()V
    :try_end_4b9
    .catchall {:try_start_4b6 .. :try_end_4b9} :catchall_4ba

    goto :goto_4be

    :catchall_4ba
    move-exception v0

    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_4be
    throw v1
.end method

###### Class top.niunaijun.blackboxa.importer.ArchivePlan.Manifest (top.niunaijun.blackboxa.importer.ArchivePlan$Manifest)
.class public final Ltop/niunaijun/blackboxa/importer/ArchivePlan$Manifest;
.super Ljava/lang/Object;
.source "ArchivePlan.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackboxa/importer/ArchivePlan;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Manifest"
.end annotation


# instance fields
.field public final abis:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public configFor:Ljava/lang/String;

.field public pkg:Ljava/lang/String;

.field public requiresSplits:Z

.field public revision:I

.field public split:Ljava/lang/String;

.field public final uses:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public version:J


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    const-string v0, ""

    iput-object v0, p0, Ltop/niunaijun/blackboxa/importer/ArchivePlan$Manifest;->split:Ljava/lang/String;

    iput-object v0, p0, Ltop/niunaijun/blackboxa/importer/ArchivePlan$Manifest;->configFor:Ljava/lang/String;

    .line 24
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Ltop/niunaijun/blackboxa/importer/ArchivePlan$Manifest;->uses:Ljava/util/Set;

    .line 25
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Ltop/niunaijun/blackboxa/importer/ArchivePlan$Manifest;->abis:Ljava/util/Set;

    return-void
.end method
