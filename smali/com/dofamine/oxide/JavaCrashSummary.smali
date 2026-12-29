###### Class com.dofamine.oxide.JavaCrashSummary (com.dofamine.oxide.JavaCrashSummary)
.class final Lcom/dofamine/oxide/JavaCrashSummary;
.super Ljava/lang/Object;
.source "JavaCrashSummary.java"


# direct methods
.method constructor <init>()V
    .registers 1

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static append(Ljava/lang/StringBuilder;Ljava/lang/String;)V
    .registers 4

    .line 22
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    rsub-int v0, v0, 0x2ee0

    if-lez v0, :cond_14

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p0, p1, v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuilder;

    .line 23
    :cond_14
    return-void
.end method

.method static format(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)Ljava/lang/String;
    .registers 11

    .line 6
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 7
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Java crash \u00b7 \u043f\u043e\u0442\u043e\u043a "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, " \u00b7 \u044d\u0442\u0430\u043f "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "\n"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/dofamine/oxide/JavaCrashSummary;->append(Ljava/lang/StringBuilder;Ljava/lang/String;)V

    .line 8
    const/4 p0, 0x5

    new-array v1, p0, [Ljava/lang/Throwable;

    const/4 v2, 0x0

    move v3, v2

    .line 9
    :goto_30
    if-eqz p2, :cond_c2

    if-ge v3, p0, :cond_c2

    .line 10
    move v4, v2

    :goto_35
    if-ge v4, v3, :cond_48

    aget-object v5, v1, v4

    if-ne v5, p2, :cond_45

    const-string p0, "[\u043f\u043e\u0432\u0442\u043e\u0440\u043d\u0430\u044f \u043f\u0440\u0438\u0447\u0438\u043d\u0430]\n"

    invoke-static {v0, p0}, Lcom/dofamine/oxide/JavaCrashSummary;->append(Ljava/lang/StringBuilder;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_45
    add-int/lit8 v4, v4, 0x1

    goto :goto_35

    .line 11
    :cond_48
    add-int/lit8 v4, v3, 0x1

    aput-object p2, v1, v3

    .line 12
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v5, 0x1

    if-ne v4, v5, :cond_57

    const-string v5, ""

    goto :goto_59

    :cond_57
    const-string v5, "Caused by: "

    :goto_59
    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, ": "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {p2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/dofamine/oxide/JavaCrashSummary;->append(Ljava/lang/StringBuilder;Ljava/lang/String;)V

    .line 13
    invoke-virtual {p2}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v3

    .line 14
    move v5, v2

    :goto_8b
    array-length v6, v3

    const/16 v7, 0x18

    invoke-static {v7, v6}, Ljava/lang/Math;->min(II)I

    move-result v6

    if-ge v5, v6, :cond_b3

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "  at "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    aget-object v7, v3, v5

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v0, v6}, Lcom/dofamine/oxide/JavaCrashSummary;->append(Ljava/lang/StringBuilder;Ljava/lang/String;)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_8b

    .line 15
    :cond_b3
    array-length v3, v3

    if-le v3, v7, :cond_bb

    const-string v3, "  [... \u0441\u0442\u0435\u043a \u0441\u043e\u043a\u0440\u0430\u0449\u0451\u043d]\n"

    invoke-static {v0, v3}, Lcom/dofamine/oxide/JavaCrashSummary;->append(Ljava/lang/StringBuilder;Ljava/lang/String;)V

    .line 16
    :cond_bb
    invoke-virtual {p2}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object p2

    .line 17
    move v3, v4

    goto/16 :goto_30

    .line 18
    :cond_c2
    if-eqz p2, :cond_c9

    const-string p0, "[\u0446\u0435\u043f\u043e\u0447\u043a\u0430 \u043f\u0440\u0438\u0447\u0438\u043d \u0441\u043e\u043a\u0440\u0430\u0449\u0435\u043d\u0430]\n"

    invoke-static {v0, p0}, Lcom/dofamine/oxide/JavaCrashSummary;->append(Ljava/lang/StringBuilder;Ljava/lang/String;)V

    .line 19
    :cond_c9
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
