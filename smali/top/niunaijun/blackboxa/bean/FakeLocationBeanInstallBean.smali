###### Class top.niunaijun.blackboxa.bean.FakeLocationBeanInstallBean (top.niunaijun.blackboxa.bean.FakeLocationBeanInstallBean)
.class public final Ltop/niunaijun/blackboxa/bean/FakeLocationBeanInstallBean;
.super Ljava/lang/Object;
.source "FakeLocationBean.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000\u001e\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0010\u0008\u0086\u0008\u0018\u00002\u00020\u0001B\u001d\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0002\u0010\u0008J\t\u0010\u000f\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0010\u001a\u00020\u0005H\u00c6\u0003J\t\u0010\u0011\u001a\u00020\u0007H\u00c6\u0003J\'\u0010\u0012\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u0007H\u00c6\u0001J\u0013\u0010\u0013\u001a\u00020\u00052\u0008\u0010\u0014\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0015\u001a\u00020\u0003H\u00d6\u0001J\t\u0010\u0016\u001a\u00020\u0007H\u00d6\u0001R\u0011\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\nR\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u000cR\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000e\u00a8\u0006\u0017"
    }
    d2 = {
        "Ltop/niunaijun/blackboxa/bean/FakeLocationBeanInstallBean;",
        "",
        "userID",
        "",
        "success",
        "",
        "msg",
        "",
        "(IZLjava/lang/String;)V",
        "getMsg",
        "()Ljava/lang/String;",
        "getSuccess",
        "()Z",
        "getUserID",
        "()I",
        "component1",
        "component2",
        "component3",
        "copy",
        "equals",
        "other",
        "hashCode",
        "toString",
        "app_BlackBox64Release"
    }
    k = 0x1
    mv = {
        0x1,
        0x4,
        0x2
    }
.end annotation


# instance fields
.field private final msg:Ljava/lang/String;

.field private final success:Z

.field private final userID:I


# direct methods
.method public constructor <init>(IZLjava/lang/String;)V
    .registers 5

    const-string v0, "msg"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Ltop/niunaijun/blackboxa/bean/FakeLocationBeanInstallBean;->userID:I

    iput-boolean p2, p0, Ltop/niunaijun/blackboxa/bean/FakeLocationBeanInstallBean;->success:Z

    iput-object p3, p0, Ltop/niunaijun/blackboxa/bean/FakeLocationBeanInstallBean;->msg:Ljava/lang/String;

    return-void
.end method

.method public static synthetic copy$default(Ltop/niunaijun/blackboxa/bean/FakeLocationBeanInstallBean;IZLjava/lang/String;ILjava/lang/Object;)Ltop/niunaijun/blackboxa/bean/FakeLocationBeanInstallBean;
    .registers 6

    and-int/lit8 p5, p4, 0x1

    if-eqz p5, :cond_6

    iget p1, p0, Ltop/niunaijun/blackboxa/bean/FakeLocationBeanInstallBean;->userID:I

    :cond_6
    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_c

    iget-boolean p2, p0, Ltop/niunaijun/blackboxa/bean/FakeLocationBeanInstallBean;->success:Z

    :cond_c
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_12

    iget-object p3, p0, Ltop/niunaijun/blackboxa/bean/FakeLocationBeanInstallBean;->msg:Ljava/lang/String;

    :cond_12
    invoke-virtual {p0, p1, p2, p3}, Ltop/niunaijun/blackboxa/bean/FakeLocationBeanInstallBean;->copy(IZLjava/lang/String;)Ltop/niunaijun/blackboxa/bean/FakeLocationBeanInstallBean;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()I
    .registers 2

    iget v0, p0, Ltop/niunaijun/blackboxa/bean/FakeLocationBeanInstallBean;->userID:I

    return v0
.end method

.method public final component2()Z
    .registers 2

    iget-boolean v0, p0, Ltop/niunaijun/blackboxa/bean/FakeLocationBeanInstallBean;->success:Z

    return v0
.end method

.method public final component3()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Ltop/niunaijun/blackboxa/bean/FakeLocationBeanInstallBean;->msg:Ljava/lang/String;

    return-object v0
.end method

.method public final copy(IZLjava/lang/String;)Ltop/niunaijun/blackboxa/bean/FakeLocationBeanInstallBean;
    .registers 5

    const-string v0, "msg"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Ltop/niunaijun/blackboxa/bean/FakeLocationBeanInstallBean;

    invoke-direct {v0, p1, p2, p3}, Ltop/niunaijun/blackboxa/bean/FakeLocationBeanInstallBean;-><init>(IZLjava/lang/String;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 4

    if-eq p0, p1, :cond_21

    instance-of v0, p1, Ltop/niunaijun/blackboxa/bean/FakeLocationBeanInstallBean;

    if-eqz v0, :cond_1f

    check-cast p1, Ltop/niunaijun/blackboxa/bean/FakeLocationBeanInstallBean;

    iget v0, p0, Ltop/niunaijun/blackboxa/bean/FakeLocationBeanInstallBean;->userID:I

    iget v1, p1, Ltop/niunaijun/blackboxa/bean/FakeLocationBeanInstallBean;->userID:I

    if-ne v0, v1, :cond_1f

    iget-boolean v0, p0, Ltop/niunaijun/blackboxa/bean/FakeLocationBeanInstallBean;->success:Z

    iget-boolean v1, p1, Ltop/niunaijun/blackboxa/bean/FakeLocationBeanInstallBean;->success:Z

    if-ne v0, v1, :cond_1f

    iget-object v0, p0, Ltop/niunaijun/blackboxa/bean/FakeLocationBeanInstallBean;->msg:Ljava/lang/String;

    iget-object p1, p1, Ltop/niunaijun/blackboxa/bean/FakeLocationBeanInstallBean;->msg:Ljava/lang/String;

    invoke-static {v0, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1f

    goto :goto_21

    :cond_1f
    const/4 p1, 0x0

    return p1

    :cond_21
    :goto_21
    const/4 p1, 0x1

    return p1
.end method

.method public final getMsg()Ljava/lang/String;
    .registers 2

    .line 15
    iget-object v0, p0, Ltop/niunaijun/blackboxa/bean/FakeLocationBeanInstallBean;->msg:Ljava/lang/String;

    return-object v0
.end method

.method public final getSuccess()Z
    .registers 2

    .line 15
    iget-boolean v0, p0, Ltop/niunaijun/blackboxa/bean/FakeLocationBeanInstallBean;->success:Z

    return v0
.end method

.method public final getUserID()I
    .registers 2

    .line 15
    iget v0, p0, Ltop/niunaijun/blackboxa/bean/FakeLocationBeanInstallBean;->userID:I

    return v0
.end method

.method public hashCode()I
    .registers 3

    iget v0, p0, Ltop/niunaijun/blackboxa/bean/FakeLocationBeanInstallBean;->userID:I

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean v1, p0, Ltop/niunaijun/blackboxa/bean/FakeLocationBeanInstallBean;->success:Z

    if-eqz v1, :cond_9

    const/4 v1, 0x1

    :cond_9
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Ltop/niunaijun/blackboxa/bean/FakeLocationBeanInstallBean;->msg:Ljava/lang/String;

    if-eqz v1, :cond_15

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    goto :goto_16

    :cond_15
    const/4 v1, 0x0

    :goto_16
    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "FakeLocationBeanInstallBean(userID="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ltop/niunaijun/blackboxa/bean/FakeLocationBeanInstallBean;->userID:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", success="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Ltop/niunaijun/blackboxa/bean/FakeLocationBeanInstallBean;->success:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", msg="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ltop/niunaijun/blackboxa/bean/FakeLocationBeanInstallBean;->msg:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
