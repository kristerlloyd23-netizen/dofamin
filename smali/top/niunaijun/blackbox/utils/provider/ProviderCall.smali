###### Class top.niunaijun.blackbox.utils.provider.ProviderCall (top.niunaijun.blackbox.utils.provider.ProviderCall)
.class public Ltop/niunaijun/blackbox/utils/provider/ProviderCall;
.super Ljava/lang/Object;
.source "ProviderCall.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ltop/niunaijun/blackbox/utils/provider/ProviderCall$Builder;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static call(Ljava/lang/String;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;I)Landroid/os/Bundle;
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalAccessException;
        }
    .end annotation

    .line 32
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "content://"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    move-object v0, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move v5, p5

    .line 33
    invoke-static/range {v0 .. v5}, Ltop/niunaijun/blackbox/utils/compat/ContentProviderCompat;->call(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;I)Landroid/os/Bundle;

    move-result-object p0

    return-object p0
.end method

.method public static callSafely(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;
    .registers 10

    .line 24
    :try_start_0
    invoke-static {}, Ltop/niunaijun/blackbox/BlackBoxCore;->getContext()Landroid/content/Context;

    move-result-object v1

    const/4 v5, 0x5

    move-object v0, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    invoke-static/range {v0 .. v5}, Ltop/niunaijun/blackbox/utils/provider/ProviderCall;->call(Ljava/lang/String;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;I)Landroid/os/Bundle;

    move-result-object p0
    :try_end_d
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_d} :catch_e

    return-object p0

    :catch_e
    move-exception p0

    .line 26
    invoke-virtual {p0}, Ljava/lang/IllegalAccessException;->printStackTrace()V

    const/4 p0, 0x0

    return-object p0
.end method

###### Class top.niunaijun.blackbox.utils.provider.ProviderCall.Builder (top.niunaijun.blackbox.utils.provider.ProviderCall$Builder)
.class public final Ltop/niunaijun/blackbox/utils/provider/ProviderCall$Builder;
.super Ljava/lang/Object;
.source "ProviderCall.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ltop/niunaijun/blackbox/utils/provider/ProviderCall;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private arg:Ljava/lang/String;

.field private auth:Ljava/lang/String;

.field private bundle:Landroid/os/Bundle;

.field private context:Landroid/content/Context;

.field private method:Ljava/lang/String;

.field private retryCount:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .registers 4

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 40
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    iput-object v0, p0, Ltop/niunaijun/blackbox/utils/provider/ProviderCall$Builder;->bundle:Landroid/os/Bundle;

    const/4 v0, 0x5

    .line 45
    iput v0, p0, Ltop/niunaijun/blackbox/utils/provider/ProviderCall$Builder;->retryCount:I

    .line 48
    iput-object p1, p0, Ltop/niunaijun/blackbox/utils/provider/ProviderCall$Builder;->context:Landroid/content/Context;

    .line 49
    iput-object p2, p0, Ltop/niunaijun/blackbox/utils/provider/ProviderCall$Builder;->auth:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public addArg(Ljava/lang/String;Ljava/lang/Object;)Ltop/niunaijun/blackbox/utils/provider/ProviderCall$Builder;
    .registers 5

    if-eqz p2, :cond_81

    .line 64
    instance-of v0, p2, Ljava/lang/Boolean;

    if-eqz v0, :cond_13

    .line 65
    iget-object v0, p0, Ltop/niunaijun/blackbox/utils/provider/ProviderCall$Builder;->bundle:Landroid/os/Bundle;

    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    invoke-virtual {v0, p1, p2}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    goto/16 :goto_81

    .line 66
    :cond_13
    instance-of v0, p2, Ljava/lang/Integer;

    if-eqz v0, :cond_23

    .line 67
    iget-object v0, p0, Ltop/niunaijun/blackbox/utils/provider/ProviderCall$Builder;->bundle:Landroid/os/Bundle;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    invoke-virtual {v0, p1, p2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    goto :goto_81

    .line 68
    :cond_23
    instance-of v0, p2, Ljava/lang/String;

    if-eqz v0, :cond_2f

    .line 69
    iget-object v0, p0, Ltop/niunaijun/blackbox/utils/provider/ProviderCall$Builder;->bundle:Landroid/os/Bundle;

    check-cast p2, Ljava/lang/String;

    invoke-virtual {v0, p1, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_81

    .line 70
    :cond_2f
    instance-of v0, p2, Ljava/io/Serializable;

    if-eqz v0, :cond_3b

    .line 71
    iget-object v0, p0, Ltop/niunaijun/blackbox/utils/provider/ProviderCall$Builder;->bundle:Landroid/os/Bundle;

    check-cast p2, Ljava/io/Serializable;

    invoke-virtual {v0, p1, p2}, Landroid/os/Bundle;->putSerializable(Ljava/lang/String;Ljava/io/Serializable;)V

    goto :goto_81

    .line 72
    :cond_3b
    instance-of v0, p2, Landroid/os/Bundle;

    if-eqz v0, :cond_47

    .line 73
    iget-object v0, p0, Ltop/niunaijun/blackbox/utils/provider/ProviderCall$Builder;->bundle:Landroid/os/Bundle;

    check-cast p2, Landroid/os/Bundle;

    invoke-virtual {v0, p1, p2}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    goto :goto_81

    .line 74
    :cond_47
    instance-of v0, p2, Landroid/os/Parcelable;

    if-eqz v0, :cond_53

    .line 75
    iget-object v0, p0, Ltop/niunaijun/blackbox/utils/provider/ProviderCall$Builder;->bundle:Landroid/os/Bundle;

    check-cast p2, Landroid/os/Parcelable;

    invoke-virtual {v0, p1, p2}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    goto :goto_81

    .line 76
    :cond_53
    instance-of v0, p2, [I

    if-eqz v0, :cond_61

    .line 77
    iget-object v0, p0, Ltop/niunaijun/blackbox/utils/provider/ProviderCall$Builder;->bundle:Landroid/os/Bundle;

    check-cast p2, [I

    check-cast p2, [I

    invoke-virtual {v0, p1, p2}, Landroid/os/Bundle;->putIntArray(Ljava/lang/String;[I)V

    goto :goto_81

    .line 79
    :cond_61
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Unknown type "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p2, " in Bundle."

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_81
    :goto_81
    return-object p0
.end method

.method public arg(Ljava/lang/String;)Ltop/niunaijun/blackbox/utils/provider/ProviderCall$Builder;
    .registers 2

    .line 58
    iput-object p1, p0, Ltop/niunaijun/blackbox/utils/provider/ProviderCall$Builder;->arg:Ljava/lang/String;

    return-object p0
.end method

.method public call()Landroid/os/Bundle;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalAccessException;
        }
    .end annotation

    .line 91
    iget-object v0, p0, Ltop/niunaijun/blackbox/utils/provider/ProviderCall$Builder;->auth:Ljava/lang/String;

    iget-object v1, p0, Ltop/niunaijun/blackbox/utils/provider/ProviderCall$Builder;->context:Landroid/content/Context;

    iget-object v2, p0, Ltop/niunaijun/blackbox/utils/provider/ProviderCall$Builder;->method:Ljava/lang/String;

    iget-object v3, p0, Ltop/niunaijun/blackbox/utils/provider/ProviderCall$Builder;->arg:Ljava/lang/String;

    iget-object v4, p0, Ltop/niunaijun/blackbox/utils/provider/ProviderCall$Builder;->bundle:Landroid/os/Bundle;

    iget v5, p0, Ltop/niunaijun/blackbox/utils/provider/ProviderCall$Builder;->retryCount:I

    invoke-static/range {v0 .. v5}, Ltop/niunaijun/blackbox/utils/provider/ProviderCall;->call(Ljava/lang/String;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;I)Landroid/os/Bundle;

    move-result-object v0

    return-object v0
.end method

.method public callSafely()Landroid/os/Bundle;
    .registers 2

    .line 96
    :try_start_0
    invoke-virtual {p0}, Ltop/niunaijun/blackbox/utils/provider/ProviderCall$Builder;->call()Landroid/os/Bundle;

    move-result-object v0
    :try_end_4
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_4} :catch_5

    return-object v0

    :catch_5
    move-exception v0

    .line 98
    invoke-virtual {v0}, Ljava/lang/IllegalAccessException;->printStackTrace()V

    const/4 v0, 0x0

    return-object v0
.end method

.method public methodName(Ljava/lang/String;)Ltop/niunaijun/blackbox/utils/provider/ProviderCall$Builder;
    .registers 2

    .line 53
    iput-object p1, p0, Ltop/niunaijun/blackbox/utils/provider/ProviderCall$Builder;->method:Ljava/lang/String;

    return-object p0
.end method

.method public retry(I)Ltop/niunaijun/blackbox/utils/provider/ProviderCall$Builder;
    .registers 2

    .line 86
    iput p1, p0, Ltop/niunaijun/blackbox/utils/provider/ProviderCall$Builder;->retryCount:I

    return-object p0
.end method
