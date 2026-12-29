###### Class com.dofamine.oxide.LicenseKey (com.dofamine.oxide.LicenseKey)
.class final Lcom/dofamine/oxide/LicenseKey;
.super Ljava/lang/Object;
.source "LicenseKey.java"


# direct methods
.method constructor <init>()V
    .registers 1

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static valid(Ljava/lang/String;)Z
    .registers 5

    .line 5
    const/4 v0, 0x0

    if-eqz p0, :cond_53

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_53

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_53

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->codePointCount(II)I

    move-result v1

    const/16 v2, 0x80

    if-le v1, v2, :cond_20

    goto :goto_53

    .line 6
    :cond_20
    move v1, v0

    :goto_21
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_51

    .line 7
    invoke-virtual {p0, v1}, Ljava/lang/String;->codePointAt(I)I

    move-result v2

    .line 8
    const/16 v3, 0x20

    if-lt v2, v3, :cond_50

    const/16 v3, 0x7f

    if-lt v2, v3, :cond_37

    const/16 v3, 0x9f

    if-le v2, v3, :cond_50

    :cond_37
    const/16 v3, 0x2028

    if-eq v2, v3, :cond_50

    const/16 v3, 0x2029

    if-eq v2, v3, :cond_50

    const v3, 0xd800

    if-lt v2, v3, :cond_4a

    const v3, 0xdfff

    if-gt v2, v3, :cond_4a

    goto :goto_50

    .line 9
    :cond_4a
    invoke-static {v2}, Ljava/lang/Character;->charCount(I)I

    move-result v2

    add-int/2addr v1, v2

    .line 10
    goto :goto_21

    .line 8
    :cond_50
    :goto_50
    return v0

    .line 11
    :cond_51
    const/4 p0, 0x1

    return p0

    .line 5
    :cond_53
    :goto_53
    return v0
.end method
