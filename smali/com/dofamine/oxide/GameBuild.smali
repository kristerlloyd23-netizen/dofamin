###### Class com.dofamine.oxide.GameBuild (com.dofamine.oxide.GameBuild)
.class final Lcom/dofamine/oxide/GameBuild;
.super Ljava/lang/Object;
.source "GameBuild.java"


# static fields
.field static final BETA:Lcom/dofamine/oxide/GameBuild;

.field static final CURRENT:Lcom/dofamine/oxide/GameBuild;


# instance fields
.field final code:J

.field final id:Ljava/lang/String;

.field final version:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 5

    .line 8
    new-instance v0, Lcom/dofamine/oxide/GameBuild;

    const-string v1, "1.22.12070"

    const-wide/16 v2, 0x2f26

    const-string v4, "current"

    invoke-direct {v0, v4, v1, v2, v3}, Lcom/dofamine/oxide/GameBuild;-><init>(Ljava/lang/String;Ljava/lang/String;J)V

    sput-object v0, Lcom/dofamine/oxide/GameBuild;->CURRENT:Lcom/dofamine/oxide/GameBuild;

    .line 9
    new-instance v0, Lcom/dofamine/oxide/GameBuild;

    const-string v1, "1.22.12069"

    const-wide/16 v2, 0x2f25

    const-string v4, "beta"

    invoke-direct {v0, v4, v1, v2, v3}, Lcom/dofamine/oxide/GameBuild;-><init>(Ljava/lang/String;Ljava/lang/String;J)V

    sput-object v0, Lcom/dofamine/oxide/GameBuild;->BETA:Lcom/dofamine/oxide/GameBuild;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;Ljava/lang/String;J)V
    .registers 5

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dofamine/oxide/GameBuild;->id:Ljava/lang/String;

    iput-object p2, p0, Lcom/dofamine/oxide/GameBuild;->version:Ljava/lang/String;

    iput-wide p3, p0, Lcom/dofamine/oxide/GameBuild;->code:J

    return-void
.end method

.method static fromId(Ljava/lang/String;)Lcom/dofamine/oxide/GameBuild;
    .registers 2

    .line 13
    const-string v0, "current"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    sget-object p0, Lcom/dofamine/oxide/GameBuild;->CURRENT:Lcom/dofamine/oxide/GameBuild;

    return-object p0

    :cond_b
    const-string v0, "beta"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_16

    sget-object p0, Lcom/dofamine/oxide/GameBuild;->BETA:Lcom/dofamine/oxide/GameBuild;

    return-object p0

    :cond_16
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Unknown game build"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static supported(Ljava/lang/String;J)Z
    .registers 4

    .line 10
    sget-object v0, Lcom/dofamine/oxide/GameBuild;->CURRENT:Lcom/dofamine/oxide/GameBuild;

    invoke-virtual {v0, p0, p1, p2}, Lcom/dofamine/oxide/GameBuild;->matches(Ljava/lang/String;J)Z

    move-result v0

    if-nez v0, :cond_13

    sget-object v0, Lcom/dofamine/oxide/GameBuild;->BETA:Lcom/dofamine/oxide/GameBuild;

    invoke-virtual {v0, p0, p1, p2}, Lcom/dofamine/oxide/GameBuild;->matches(Ljava/lang/String;J)Z

    move-result p0

    if-eqz p0, :cond_11

    goto :goto_13

    :cond_11
    const/4 p0, 0x0

    goto :goto_14

    :cond_13
    :goto_13
    const/4 p0, 0x1

    :goto_14
    return p0
.end method

.method static supportedVersions()Ljava/lang/String;
    .registers 2

    .line 11
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/dofamine/oxide/GameBuild;->CURRENT:Lcom/dofamine/oxide/GameBuild;

    iget-object v1, v1, Lcom/dofamine/oxide/GameBuild;->version:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " (\u0440\u0435\u043b\u0438\u0437) / "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lcom/dofamine/oxide/GameBuild;->BETA:Lcom/dofamine/oxide/GameBuild;

    iget-object v1, v1, Lcom/dofamine/oxide/GameBuild;->version:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " (\u0431\u0435\u0442\u0430)"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method matches(Ljava/lang/String;J)Z
    .registers 6

    .line 12
    iget-object v0, p0, Lcom/dofamine/oxide/GameBuild;->version:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_10

    iget-wide v0, p0, Lcom/dofamine/oxide/GameBuild;->code:J

    cmp-long p1, v0, p2

    if-nez p1, :cond_10

    const/4 p1, 0x1

    goto :goto_11

    :cond_10
    const/4 p1, 0x0

    :goto_11
    return p1
.end method
