###### Class com.dofamine.oxide.NativeCrashSummary (com.dofamine.oxide.NativeCrashSummary)
.class final Lcom/dofamine/oxide/NativeCrashSummary;
.super Ljava/lang/Object;
.source "NativeCrashSummary.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/dofamine/oxide/NativeCrashSummary$Reader;,
        Lcom/dofamine/oxide/NativeCrashSummary$Field;
    }
.end annotation


# static fields
.field private static final LIMIT:I = 0x200000


# direct methods
.method constructor <init>()V
    .registers 1

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static read(Ljava/io/InputStream;)Ljava/lang/String;
    .registers 17
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 32
    move-object/from16 v0, p0

    if-nez v0, :cond_7

    const-string v0, "Native stack: \u0441\u0438\u0441\u0442\u0435\u043c\u043d\u044b\u0439 \u0436\u0443\u0440\u043d\u0430\u043b \u0443\u0436\u0435 \u043d\u0435\u0434\u043e\u0441\u0442\u0443\u043f\u0435\u043d"

    return-object v0

    .line 33
    :cond_7
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v2, 0x2000

    new-array v2, v2, [B

    .line 34
    :goto_10
    invoke-virtual {v0, v2}, Ljava/io/InputStream;->read([B)I

    move-result v3

    const/4 v4, -0x1

    const/4 v5, 0x0

    if-eq v3, v4, :cond_2d

    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v4

    add-int/2addr v4, v3

    const/high16 v6, 0x200000

    if-gt v4, v6, :cond_25

    invoke-virtual {v1, v2, v5, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_10

    :cond_25
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Tombstone exceeds size limit"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 35
    :cond_2d
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    new-instance v1, Lcom/dofamine/oxide/NativeCrashSummary$Reader;

    array-length v2, v0

    invoke-direct {v1, v0, v5, v2}, Lcom/dofamine/oxide/NativeCrashSummary$Reader;-><init>([BII)V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 36
    const-string v4, ""

    move-object v6, v4

    move-object v10, v6

    move-object v11, v10

    move v7, v5

    const-wide/16 v8, 0x0

    const-wide/16 v12, 0x0

    .line 37
    :goto_46
    invoke-virtual {v1}, Lcom/dofamine/oxide/NativeCrashSummary$Reader;->next()Lcom/dofamine/oxide/NativeCrashSummary$Field;

    move-result-object v14

    const/4 v15, 0x6

    const/4 v2, 0x4

    const/4 v3, 0x2

    if-eqz v14, :cond_e9

    .line 38
    iget v5, v14, Lcom/dofamine/oxide/NativeCrashSummary$Field;->number:I

    if-ne v5, v15, :cond_59

    iget v5, v14, Lcom/dofamine/oxide/NativeCrashSummary$Field;->wire:I

    if-nez v5, :cond_59

    iget-wide v12, v14, Lcom/dofamine/oxide/NativeCrashSummary$Field;->value:J

    .line 39
    :cond_59
    iget v5, v14, Lcom/dofamine/oxide/NativeCrashSummary$Field;->number:I

    const/16 v15, 0xa

    if-ne v5, v15, :cond_99

    iget-object v5, v14, Lcom/dofamine/oxide/NativeCrashSummary$Field;->bytes:Lcom/dofamine/oxide/NativeCrashSummary$Reader;

    if-eqz v5, :cond_99

    :goto_63
    iget-object v5, v14, Lcom/dofamine/oxide/NativeCrashSummary$Field;->bytes:Lcom/dofamine/oxide/NativeCrashSummary$Reader;

    invoke-virtual {v5}, Lcom/dofamine/oxide/NativeCrashSummary$Reader;->next()Lcom/dofamine/oxide/NativeCrashSummary$Field;

    move-result-object v5

    if-eqz v5, :cond_99

    .line 40
    iget v15, v5, Lcom/dofamine/oxide/NativeCrashSummary$Field;->number:I

    if-ne v15, v3, :cond_79

    iget-object v15, v5, Lcom/dofamine/oxide/NativeCrashSummary$Field;->bytes:Lcom/dofamine/oxide/NativeCrashSummary$Reader;

    if-eqz v15, :cond_79

    iget-object v6, v5, Lcom/dofamine/oxide/NativeCrashSummary$Field;->bytes:Lcom/dofamine/oxide/NativeCrashSummary$Reader;

    invoke-virtual {v6}, Lcom/dofamine/oxide/NativeCrashSummary$Reader;->text()Ljava/lang/String;

    move-result-object v6

    .line 41
    :cond_79
    iget v15, v5, Lcom/dofamine/oxide/NativeCrashSummary$Field;->number:I

    const/4 v3, 0x3

    if-ne v15, v3, :cond_87

    iget v3, v5, Lcom/dofamine/oxide/NativeCrashSummary$Field;->wire:I

    if-nez v3, :cond_87

    iget-wide v7, v5, Lcom/dofamine/oxide/NativeCrashSummary$Field;->value:J

    long-to-int v3, v7

    int-to-long v8, v3

    const/4 v7, 0x1

    .line 42
    :cond_87
    iget v3, v5, Lcom/dofamine/oxide/NativeCrashSummary$Field;->number:I

    if-ne v3, v2, :cond_97

    iget-object v3, v5, Lcom/dofamine/oxide/NativeCrashSummary$Field;->bytes:Lcom/dofamine/oxide/NativeCrashSummary$Reader;

    if-eqz v3, :cond_97

    iget-object v3, v5, Lcom/dofamine/oxide/NativeCrashSummary$Field;->bytes:Lcom/dofamine/oxide/NativeCrashSummary$Reader;

    invoke-virtual {v3}, Lcom/dofamine/oxide/NativeCrashSummary$Reader;->text()Ljava/lang/String;

    move-result-object v10

    const/4 v3, 0x2

    goto :goto_63

    .line 39
    :cond_97
    const/4 v3, 0x2

    goto :goto_63

    .line 44
    :cond_99
    iget v2, v14, Lcom/dofamine/oxide/NativeCrashSummary$Field;->number:I

    const/16 v3, 0xf

    if-ne v2, v3, :cond_cf

    iget-object v2, v14, Lcom/dofamine/oxide/NativeCrashSummary$Field;->bytes:Lcom/dofamine/oxide/NativeCrashSummary$Reader;

    if-eqz v2, :cond_cf

    :cond_a3
    :goto_a3
    iget-object v2, v14, Lcom/dofamine/oxide/NativeCrashSummary$Field;->bytes:Lcom/dofamine/oxide/NativeCrashSummary$Reader;

    invoke-virtual {v2}, Lcom/dofamine/oxide/NativeCrashSummary$Reader;->next()Lcom/dofamine/oxide/NativeCrashSummary$Field;

    move-result-object v2

    if-eqz v2, :cond_cf

    iget v3, v2, Lcom/dofamine/oxide/NativeCrashSummary$Field;->number:I

    const/4 v5, 0x1

    if-ne v3, v5, :cond_a3

    iget-object v3, v2, Lcom/dofamine/oxide/NativeCrashSummary$Field;->bytes:Lcom/dofamine/oxide/NativeCrashSummary$Reader;

    if-eqz v3, :cond_a3

    .line 45
    const-string v3, "seccomp prevented call to disallowed [a-zA-Z0-9_-]+ system call [0-9]+"

    invoke-static {v3}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v3

    iget-object v2, v2, Lcom/dofamine/oxide/NativeCrashSummary$Field;->bytes:Lcom/dofamine/oxide/NativeCrashSummary$Reader;

    invoke-virtual {v2}, Lcom/dofamine/oxide/NativeCrashSummary$Reader;->text()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v2

    .line 46
    invoke-virtual {v2}, Ljava/util/regex/Matcher;->find()Z

    move-result v3

    if-eqz v3, :cond_ce

    invoke-virtual {v2}, Ljava/util/regex/Matcher;->group()Ljava/lang/String;

    move-result-object v11

    .line 47
    :cond_ce
    goto :goto_a3

    .line 48
    :cond_cf
    iget v2, v14, Lcom/dofamine/oxide/NativeCrashSummary$Field;->number:I

    const/16 v3, 0x10

    if-ne v2, v3, :cond_e6

    iget-object v2, v14, Lcom/dofamine/oxide/NativeCrashSummary$Field;->bytes:Lcom/dofamine/oxide/NativeCrashSummary$Reader;

    if-eqz v2, :cond_e6

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    const/16 v3, 0x200

    if-ge v2, v3, :cond_e6

    iget-object v2, v14, Lcom/dofamine/oxide/NativeCrashSummary$Field;->bytes:Lcom/dofamine/oxide/NativeCrashSummary$Reader;

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 37
    :cond_e6
    const/4 v5, 0x0

    goto/16 :goto_46

    .line 50
    :cond_e9
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "Native stack: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 51
    if-eqz v7, :cond_ff

    const-string v3, " \u00b7 code "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 52
    :cond_ff
    invoke-virtual {v10}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_114

    const-string v3, " ("

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, ")"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 53
    :cond_114
    invoke-virtual {v11}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_123

    const-string v3, "\nCause: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 54
    :cond_123
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_127
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_201

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/dofamine/oxide/NativeCrashSummary$Reader;

    const/4 v5, 0x0

    const-wide/16 v6, 0x0

    :cond_136
    :goto_136
    invoke-virtual {v3}, Lcom/dofamine/oxide/NativeCrashSummary$Reader;->next()Lcom/dofamine/oxide/NativeCrashSummary$Field;

    move-result-object v8

    if-eqz v8, :cond_153

    iget v9, v8, Lcom/dofamine/oxide/NativeCrashSummary$Field;->number:I

    const/4 v10, 0x1

    if-ne v9, v10, :cond_147

    iget v9, v8, Lcom/dofamine/oxide/NativeCrashSummary$Field;->wire:I

    if-nez v9, :cond_147

    iget-wide v6, v8, Lcom/dofamine/oxide/NativeCrashSummary$Field;->value:J

    :cond_147
    iget v9, v8, Lcom/dofamine/oxide/NativeCrashSummary$Field;->number:I

    const/4 v10, 0x2

    if-ne v9, v10, :cond_136

    iget-object v9, v8, Lcom/dofamine/oxide/NativeCrashSummary$Field;->bytes:Lcom/dofamine/oxide/NativeCrashSummary$Reader;

    if-eqz v9, :cond_136

    iget-object v5, v8, Lcom/dofamine/oxide/NativeCrashSummary$Field;->bytes:Lcom/dofamine/oxide/NativeCrashSummary$Reader;

    goto :goto_136

    .line 55
    :cond_153
    cmp-long v3, v6, v12

    if-nez v3, :cond_1fd

    if-nez v5, :cond_15a

    goto :goto_127

    .line 56
    :cond_15a
    const/4 v0, 0x0

    .line 57
    :goto_15b
    invoke-virtual {v5}, Lcom/dofamine/oxide/NativeCrashSummary$Reader;->next()Lcom/dofamine/oxide/NativeCrashSummary$Field;

    move-result-object v3

    if-eqz v3, :cond_201

    .line 58
    iget v6, v3, Lcom/dofamine/oxide/NativeCrashSummary$Field;->number:I

    const/4 v10, 0x2

    if-ne v6, v10, :cond_179

    iget-object v6, v3, Lcom/dofamine/oxide/NativeCrashSummary$Field;->bytes:Lcom/dofamine/oxide/NativeCrashSummary$Reader;

    if-eqz v6, :cond_179

    const-string v6, " \u00b7 \u043f\u043e\u0442\u043e\u043a "

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v7, v3, Lcom/dofamine/oxide/NativeCrashSummary$Field;->bytes:Lcom/dofamine/oxide/NativeCrashSummary$Reader;

    invoke-virtual {v7}, Lcom/dofamine/oxide/NativeCrashSummary$Reader;->text()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 59
    :cond_179
    iget v6, v3, Lcom/dofamine/oxide/NativeCrashSummary$Field;->number:I

    if-ne v6, v2, :cond_1fa

    iget-object v6, v3, Lcom/dofamine/oxide/NativeCrashSummary$Field;->bytes:Lcom/dofamine/oxide/NativeCrashSummary$Reader;

    if-eqz v6, :cond_1fa

    const/16 v6, 0xc

    if-lt v0, v6, :cond_187

    const/4 v11, 0x1

    goto :goto_15b

    .line 60
    :cond_187
    move-object v6, v4

    move-object v9, v6

    const-wide/16 v7, 0x0

    .line 61
    :cond_18b
    :goto_18b
    iget-object v11, v3, Lcom/dofamine/oxide/NativeCrashSummary$Field;->bytes:Lcom/dofamine/oxide/NativeCrashSummary$Reader;

    invoke-virtual {v11}, Lcom/dofamine/oxide/NativeCrashSummary$Reader;->next()Lcom/dofamine/oxide/NativeCrashSummary$Field;

    move-result-object v11

    if-eqz v11, :cond_1bb

    iget v12, v11, Lcom/dofamine/oxide/NativeCrashSummary$Field;->number:I

    const/4 v13, 0x1

    if-ne v12, v13, :cond_19e

    iget v12, v11, Lcom/dofamine/oxide/NativeCrashSummary$Field;->wire:I

    if-nez v12, :cond_19e

    iget-wide v7, v11, Lcom/dofamine/oxide/NativeCrashSummary$Field;->value:J

    :cond_19e
    iget v12, v11, Lcom/dofamine/oxide/NativeCrashSummary$Field;->number:I

    if-ne v12, v2, :cond_1ac

    iget-object v12, v11, Lcom/dofamine/oxide/NativeCrashSummary$Field;->bytes:Lcom/dofamine/oxide/NativeCrashSummary$Reader;

    if-eqz v12, :cond_1ac

    iget-object v9, v11, Lcom/dofamine/oxide/NativeCrashSummary$Field;->bytes:Lcom/dofamine/oxide/NativeCrashSummary$Reader;

    invoke-virtual {v9}, Lcom/dofamine/oxide/NativeCrashSummary$Reader;->text()Ljava/lang/String;

    move-result-object v9

    :cond_1ac
    iget v12, v11, Lcom/dofamine/oxide/NativeCrashSummary$Field;->number:I

    if-ne v12, v15, :cond_18b

    iget-object v12, v11, Lcom/dofamine/oxide/NativeCrashSummary$Field;->bytes:Lcom/dofamine/oxide/NativeCrashSummary$Reader;

    if-eqz v12, :cond_18b

    iget-object v6, v11, Lcom/dofamine/oxide/NativeCrashSummary$Field;->bytes:Lcom/dofamine/oxide/NativeCrashSummary$Reader;

    invoke-virtual {v6}, Lcom/dofamine/oxide/NativeCrashSummary$Reader;->text()Ljava/lang/String;

    move-result-object v6

    goto :goto_18b

    .line 63
    :cond_1bb
    const/16 v3, 0x2f

    invoke-virtual {v6, v3}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v3

    const/4 v11, 0x1

    add-int/2addr v3, v11

    invoke-virtual {v6, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    .line 64
    const-string v6, "\n  #"

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    add-int/lit8 v12, v0, 0x1

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, " "

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " +0x"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {v7, v8}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 65
    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1f7

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 66
    :cond_1f7
    move v0, v12

    goto/16 :goto_15b

    .line 59
    :cond_1fa
    const/4 v11, 0x1

    goto/16 :goto_15b

    .line 55
    :cond_1fd
    const/4 v10, 0x2

    const/4 v11, 0x1

    goto/16 :goto_127

    .line 69
    :cond_201
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class com.dofamine.oxide.NativeCrashSummary.AnonymousClass1 (com.dofamine.oxide.NativeCrashSummary$1)
.class synthetic Lcom/dofamine/oxide/NativeCrashSummary$1;
.super Ljava/lang/Object;
.source "NativeCrashSummary.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/dofamine/oxide/NativeCrashSummary;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation

###### Class com.dofamine.oxide.NativeCrashSummary.Field (com.dofamine.oxide.NativeCrashSummary$Field)
.class final Lcom/dofamine/oxide/NativeCrashSummary$Field;
.super Ljava/lang/Object;
.source "NativeCrashSummary.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/dofamine/oxide/NativeCrashSummary;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Field"
.end annotation


# instance fields
.field bytes:Lcom/dofamine/oxide/NativeCrashSummary$Reader;

.field number:I

.field value:J

.field wire:I


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/dofamine/oxide/NativeCrashSummary$1;)V
    .registers 2

    .line 11
    invoke-direct {p0}, Lcom/dofamine/oxide/NativeCrashSummary$Field;-><init>()V

    return-void
.end method

###### Class com.dofamine.oxide.NativeCrashSummary.Reader (com.dofamine.oxide.NativeCrashSummary$Reader)
.class final Lcom/dofamine/oxide/NativeCrashSummary$Reader;
.super Ljava/lang/Object;
.source "NativeCrashSummary.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/dofamine/oxide/NativeCrashSummary;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Reader"
.end annotation


# instance fields
.field final data:[B

.field final end:I

.field pos:I


# direct methods
.method constructor <init>([BII)V
    .registers 4

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/NativeCrashSummary$Reader;->data:[B

    iput p2, p0, Lcom/dofamine/oxide/NativeCrashSummary$Reader;->pos:I

    iput p3, p0, Lcom/dofamine/oxide/NativeCrashSummary$Reader;->end:I

    return-void
.end method


# virtual methods
.method next()Lcom/dofamine/oxide/NativeCrashSummary$Field;
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 21
    iget v0, p0, Lcom/dofamine/oxide/NativeCrashSummary$Reader;->pos:I

    iget v1, p0, Lcom/dofamine/oxide/NativeCrashSummary$Reader;->end:I

    const/4 v2, 0x0

    if-ne v0, v1, :cond_8

    return-object v2

    :cond_8
    invoke-virtual {p0}, Lcom/dofamine/oxide/NativeCrashSummary$Reader;->varint()J

    move-result-wide v0

    const-wide/16 v3, 0x0

    cmp-long v5, v0, v3

    if-lez v5, :cond_a7

    const-wide v5, 0xffffffffL

    cmp-long v5, v0, v5

    if-gtz v5, :cond_a7

    .line 22
    new-instance v5, Lcom/dofamine/oxide/NativeCrashSummary$Field;

    invoke-direct {v5, v2}, Lcom/dofamine/oxide/NativeCrashSummary$Field;-><init>(Lcom/dofamine/oxide/NativeCrashSummary$1;)V

    const/4 v2, 0x3

    ushr-long v6, v0, v2

    long-to-int v2, v6

    iput v2, v5, Lcom/dofamine/oxide/NativeCrashSummary$Field;->number:I

    const-wide/16 v6, 0x7

    and-long/2addr v0, v6

    long-to-int v0, v0

    iput v0, v5, Lcom/dofamine/oxide/NativeCrashSummary$Field;->wire:I

    iget v0, v5, Lcom/dofamine/oxide/NativeCrashSummary$Field;->number:I

    if-eqz v0, :cond_9f

    .line 23
    iget v0, v5, Lcom/dofamine/oxide/NativeCrashSummary$Field;->wire:I

    if-nez v0, :cond_3b

    invoke-virtual {p0}, Lcom/dofamine/oxide/NativeCrashSummary$Reader;->varint()J

    move-result-wide v0

    iput-wide v0, v5, Lcom/dofamine/oxide/NativeCrashSummary$Field;->value:J

    goto :goto_96

    .line 24
    :cond_3b
    iget v0, v5, Lcom/dofamine/oxide/NativeCrashSummary$Field;->wire:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_6f

    invoke-virtual {p0}, Lcom/dofamine/oxide/NativeCrashSummary$Reader;->varint()J

    move-result-wide v0

    cmp-long v2, v0, v3

    if-ltz v2, :cond_67

    iget v2, p0, Lcom/dofamine/oxide/NativeCrashSummary$Reader;->end:I

    iget v3, p0, Lcom/dofamine/oxide/NativeCrashSummary$Reader;->pos:I

    sub-int/2addr v2, v3

    int-to-long v2, v2

    cmp-long v2, v0, v2

    if-gtz v2, :cond_67

    new-instance v2, Lcom/dofamine/oxide/NativeCrashSummary$Reader;

    iget-object v3, p0, Lcom/dofamine/oxide/NativeCrashSummary$Reader;->data:[B

    iget v4, p0, Lcom/dofamine/oxide/NativeCrashSummary$Reader;->pos:I

    iget v6, p0, Lcom/dofamine/oxide/NativeCrashSummary$Reader;->pos:I

    long-to-int v0, v0

    add-int/2addr v6, v0

    invoke-direct {v2, v3, v4, v6}, Lcom/dofamine/oxide/NativeCrashSummary$Reader;-><init>([BII)V

    iput-object v2, v5, Lcom/dofamine/oxide/NativeCrashSummary$Field;->bytes:Lcom/dofamine/oxide/NativeCrashSummary$Reader;

    iget v1, p0, Lcom/dofamine/oxide/NativeCrashSummary$Reader;->pos:I

    add-int/2addr v1, v0

    iput v1, p0, Lcom/dofamine/oxide/NativeCrashSummary$Reader;->pos:I

    goto :goto_96

    :cond_67
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Invalid length"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 25
    :cond_6f
    iget v0, v5, Lcom/dofamine/oxide/NativeCrashSummary$Field;->wire:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_82

    iget v0, v5, Lcom/dofamine/oxide/NativeCrashSummary$Field;->wire:I

    const/4 v2, 0x5

    if-ne v0, v2, :cond_7a

    goto :goto_82

    .line 26
    :cond_7a
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Unsupported wire type"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 25
    :cond_82
    :goto_82
    iget v0, v5, Lcom/dofamine/oxide/NativeCrashSummary$Field;->wire:I

    if-ne v0, v1, :cond_89

    const/16 v0, 0x8

    goto :goto_8a

    :cond_89
    const/4 v0, 0x4

    :goto_8a
    iget v1, p0, Lcom/dofamine/oxide/NativeCrashSummary$Reader;->end:I

    iget v2, p0, Lcom/dofamine/oxide/NativeCrashSummary$Reader;->pos:I

    sub-int/2addr v1, v2

    if-lt v1, v0, :cond_97

    iget v1, p0, Lcom/dofamine/oxide/NativeCrashSummary$Reader;->pos:I

    add-int/2addr v1, v0

    iput v1, p0, Lcom/dofamine/oxide/NativeCrashSummary$Reader;->pos:I

    .line 27
    :goto_96
    return-object v5

    .line 25
    :cond_97
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Truncated fixed field"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 22
    :cond_9f
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Invalid number"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 21
    :cond_a7
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Invalid field"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method text()Ljava/lang/String;
    .registers 6

    .line 29
    new-instance v0, Ljava/lang/String;

    iget-object v1, p0, Lcom/dofamine/oxide/NativeCrashSummary$Reader;->data:[B

    iget v2, p0, Lcom/dofamine/oxide/NativeCrashSummary$Reader;->pos:I

    iget v3, p0, Lcom/dofamine/oxide/NativeCrashSummary$Reader;->end:I

    iget v4, p0, Lcom/dofamine/oxide/NativeCrashSummary$Reader;->pos:I

    sub-int/2addr v3, v4

    const/16 v4, 0xf0

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v0, v1, v2, v3, v4}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    const/16 v1, 0xa

    const/16 v2, 0x20

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0xd

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method varint()J
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 16
    nop

    .line 17
    const-wide/16 v0, 0x0

    const/4 v2, 0x0

    :goto_4
    const/16 v3, 0x40

    if-ge v2, v3, :cond_40

    iget v3, p0, Lcom/dofamine/oxide/NativeCrashSummary$Reader;->pos:I

    iget v4, p0, Lcom/dofamine/oxide/NativeCrashSummary$Reader;->end:I

    if-ge v3, v4, :cond_38

    iget-object v3, p0, Lcom/dofamine/oxide/NativeCrashSummary$Reader;->data:[B

    iget v4, p0, Lcom/dofamine/oxide/NativeCrashSummary$Reader;->pos:I

    add-int/lit8 v5, v4, 0x1

    iput v5, p0, Lcom/dofamine/oxide/NativeCrashSummary$Reader;->pos:I

    aget-byte v3, v3, v4

    and-int/lit16 v3, v3, 0xff

    const/16 v4, 0x3f

    if-ne v2, v4, :cond_2b

    and-int/lit16 v4, v3, 0xfe

    if-nez v4, :cond_23

    goto :goto_2b

    :cond_23
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Varint overflow"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2b
    :goto_2b
    and-int/lit8 v4, v3, 0x7f

    int-to-long v4, v4

    shl-long/2addr v4, v2

    or-long/2addr v0, v4

    and-int/lit16 v3, v3, 0x80

    if-nez v3, :cond_35

    return-wide v0

    :cond_35
    add-int/lit8 v2, v2, 0x7

    goto :goto_4

    :cond_38
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Truncated varint"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 18
    :cond_40
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Invalid varint"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
