###### Class com.dofamine.oxide.NonRootCompatibility (com.dofamine.oxide.NonRootCompatibility)
.class final Lcom/dofamine/oxide/NonRootCompatibility;
.super Ljava/lang/Object;
.source "NonRootCompatibility.java"


# direct methods
.method constructor <init>()V
    .registers 1

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static problem(IZ[Ljava/lang/String;I)Ljava/lang/String;
    .registers 8

    .line 6
    const/16 v0, 0x1a

    if-ge p0, v0, :cond_7

    const-string p0, "\u0414\u043b\u044f Non Root \u043d\u0443\u0436\u0435\u043d Android 8.0 \u0438\u043b\u0438 \u043d\u043e\u0432\u0435\u0435."

    return-object p0

    .line 7
    :cond_7
    const/4 p0, 0x0

    if-eqz p2, :cond_1d

    array-length v0, p2

    move v1, p0

    :goto_c
    if-ge p0, v0, :cond_1c

    aget-object v2, p2, p0

    const-string v3, "arm64-v8a"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_19

    const/4 v1, 0x1

    :cond_19
    add-int/lit8 p0, p0, 0x1

    goto :goto_c

    :cond_1c
    move p0, v1

    .line 8
    :cond_1d
    if-nez p0, :cond_22

    const-string p0, "\u041c\u043e\u0434\u0443\u043b\u044c Non Root \u043f\u043e\u0434\u0434\u0435\u0440\u0436\u0438\u0432\u0430\u0435\u0442 ARM64. \u0414\u043b\u044f \u0430\u0440\u0445\u0438\u0442\u0435\u043a\u0442\u0443\u0440\u044b \u044d\u0442\u043e\u0433\u043e \u0443\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u0430 \u0438\u0433\u0440\u043e\u0432\u043e\u0439 \u043c\u043e\u0434\u0443\u043b\u044c \u043f\u043e\u043a\u0430 \u043d\u0435 \u0441\u043e\u0431\u0440\u0430\u043d."

    return-object p0

    .line 9
    :cond_22
    if-nez p1, :cond_27

    const-string p0, "Non Root \u0437\u0430\u043f\u0443\u0449\u0435\u043d \u043a\u0430\u043a 32-\u0431\u0438\u0442\u043d\u044b\u0439 \u043f\u0440\u043e\u0446\u0435\u0441\u0441. \u0414\u043b\u044f \u0438\u0433\u0440\u043e\u0432\u043e\u0433\u043e \u043c\u043e\u0434\u0443\u043b\u044f \u043d\u0443\u0436\u043d\u0430 64-\u0431\u0438\u0442\u043d\u0430\u044f \u0432\u0435\u0440\u0441\u0438\u044f Android \u0438 \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u044f."

    return-object p0

    .line 10
    :cond_27
    if-lez p3, :cond_30

    const/high16 p0, 0x30000

    if-ge p3, p0, :cond_30

    const-string p0, "\u0414\u043b\u044f \u043c\u0435\u043d\u044e Non Root \u043d\u0443\u0436\u0435\u043d OpenGL ES 3.0 \u0438\u043b\u0438 \u043d\u043e\u0432\u0435\u0435."

    return-object p0

    .line 11
    :cond_30
    const/4 p0, 0x0

    return-object p0
.end method
