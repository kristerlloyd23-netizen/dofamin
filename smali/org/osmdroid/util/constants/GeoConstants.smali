###### Class org.osmdroid.util.constants.GeoConstants (org.osmdroid.util.constants.GeoConstants)
.class public interface abstract Lorg/osmdroid/util/constants/GeoConstants;
.super Ljava/lang/Object;
.source "GeoConstants.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/osmdroid/util/constants/GeoConstants$UnitOfMeasure;
    }
.end annotation


# static fields
.field public static final EQUATORCIRCUMFENCE:I = 0x2637f08
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final FEET_PER_METER:D = 3.2808399

.field public static final METERS_PER_NAUTICAL_MILE:D = 1852.0

.field public static final METERS_PER_STATUTE_MILE:D = 1609.344

.field public static final RADIUS_EARTH_METERS:I = 0x615299

###### Class org.osmdroid.util.constants.GeoConstants.UnitOfMeasure (org.osmdroid.util.constants.GeoConstants$UnitOfMeasure)
.class public final enum Lorg/osmdroid/util/constants/GeoConstants$UnitOfMeasure;
.super Ljava/lang/Enum;
.source "GeoConstants.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/osmdroid/util/constants/GeoConstants;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "UnitOfMeasure"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/osmdroid/util/constants/GeoConstants$UnitOfMeasure;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lorg/osmdroid/util/constants/GeoConstants$UnitOfMeasure;

.field public static final enum foot:Lorg/osmdroid/util/constants/GeoConstants$UnitOfMeasure;

.field public static final enum kilometer:Lorg/osmdroid/util/constants/GeoConstants$UnitOfMeasure;

.field public static final enum meter:Lorg/osmdroid/util/constants/GeoConstants$UnitOfMeasure;

.field public static final enum nauticalMile:Lorg/osmdroid/util/constants/GeoConstants$UnitOfMeasure;

.field public static final enum statuteMile:Lorg/osmdroid/util/constants/GeoConstants$UnitOfMeasure;


# instance fields
.field private final mConversionFactorToMeters:D

.field private final mStringResId:I


# direct methods
.method static constructor <clinit>()V
    .registers 13

    .line 22
    new-instance v6, Lorg/osmdroid/util/constants/GeoConstants$UnitOfMeasure;

    sget v5, Lorg/osmdroid/library/R$string;->format_distance_only_meter:I

    const-string v1, "meter"

    const/4 v2, 0x0

    const-wide/high16 v3, 0x3ff0000000000000L    # 1.0

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Lorg/osmdroid/util/constants/GeoConstants$UnitOfMeasure;-><init>(Ljava/lang/String;IDI)V

    sput-object v6, Lorg/osmdroid/util/constants/GeoConstants$UnitOfMeasure;->meter:Lorg/osmdroid/util/constants/GeoConstants$UnitOfMeasure;

    .line 23
    new-instance v0, Lorg/osmdroid/util/constants/GeoConstants$UnitOfMeasure;

    sget v12, Lorg/osmdroid/library/R$string;->format_distance_only_kilometer:I

    const-string v8, "kilometer"

    const/4 v9, 0x1

    const-wide v10, 0x408f400000000000L    # 1000.0

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lorg/osmdroid/util/constants/GeoConstants$UnitOfMeasure;-><init>(Ljava/lang/String;IDI)V

    sput-object v0, Lorg/osmdroid/util/constants/GeoConstants$UnitOfMeasure;->kilometer:Lorg/osmdroid/util/constants/GeoConstants$UnitOfMeasure;

    .line 24
    new-instance v0, Lorg/osmdroid/util/constants/GeoConstants$UnitOfMeasure;

    sget v6, Lorg/osmdroid/library/R$string;->format_distance_only_mile:I

    const-string v2, "statuteMile"

    const/4 v3, 0x2

    const-wide v4, 0x409925604189374cL    # 1609.344

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lorg/osmdroid/util/constants/GeoConstants$UnitOfMeasure;-><init>(Ljava/lang/String;IDI)V

    sput-object v0, Lorg/osmdroid/util/constants/GeoConstants$UnitOfMeasure;->statuteMile:Lorg/osmdroid/util/constants/GeoConstants$UnitOfMeasure;

    .line 25
    new-instance v0, Lorg/osmdroid/util/constants/GeoConstants$UnitOfMeasure;

    sget v12, Lorg/osmdroid/library/R$string;->format_distance_only_nautical_mile:I

    const-string v8, "nauticalMile"

    const/4 v9, 0x3

    const-wide v10, 0x409cf00000000000L    # 1852.0

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lorg/osmdroid/util/constants/GeoConstants$UnitOfMeasure;-><init>(Ljava/lang/String;IDI)V

    sput-object v0, Lorg/osmdroid/util/constants/GeoConstants$UnitOfMeasure;->nauticalMile:Lorg/osmdroid/util/constants/GeoConstants$UnitOfMeasure;

    .line 26
    new-instance v0, Lorg/osmdroid/util/constants/GeoConstants$UnitOfMeasure;

    sget v6, Lorg/osmdroid/library/R$string;->format_distance_only_foot:I

    const-string v2, "foot"

    const/4 v3, 0x4

    const-wide v4, 0x3fd381d7db752e6eL    # 0.304799999536704

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lorg/osmdroid/util/constants/GeoConstants$UnitOfMeasure;-><init>(Ljava/lang/String;IDI)V

    sput-object v0, Lorg/osmdroid/util/constants/GeoConstants$UnitOfMeasure;->foot:Lorg/osmdroid/util/constants/GeoConstants$UnitOfMeasure;

    const/4 v1, 0x5

    new-array v1, v1, [Lorg/osmdroid/util/constants/GeoConstants$UnitOfMeasure;

    .line 21
    sget-object v2, Lorg/osmdroid/util/constants/GeoConstants$UnitOfMeasure;->meter:Lorg/osmdroid/util/constants/GeoConstants$UnitOfMeasure;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    sget-object v2, Lorg/osmdroid/util/constants/GeoConstants$UnitOfMeasure;->kilometer:Lorg/osmdroid/util/constants/GeoConstants$UnitOfMeasure;

    const/4 v3, 0x1

    aput-object v2, v1, v3

    sget-object v2, Lorg/osmdroid/util/constants/GeoConstants$UnitOfMeasure;->statuteMile:Lorg/osmdroid/util/constants/GeoConstants$UnitOfMeasure;

    const/4 v3, 0x2

    aput-object v2, v1, v3

    sget-object v2, Lorg/osmdroid/util/constants/GeoConstants$UnitOfMeasure;->nauticalMile:Lorg/osmdroid/util/constants/GeoConstants$UnitOfMeasure;

    const/4 v3, 0x3

    aput-object v2, v1, v3

    const/4 v2, 0x4

    aput-object v0, v1, v2

    sput-object v1, Lorg/osmdroid/util/constants/GeoConstants$UnitOfMeasure;->$VALUES:[Lorg/osmdroid/util/constants/GeoConstants$UnitOfMeasure;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;IDI)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(DI)V"
        }
    .end annotation

    .line 31
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 32
    iput-wide p3, p0, Lorg/osmdroid/util/constants/GeoConstants$UnitOfMeasure;->mConversionFactorToMeters:D

    .line 33
    iput p5, p0, Lorg/osmdroid/util/constants/GeoConstants$UnitOfMeasure;->mStringResId:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/osmdroid/util/constants/GeoConstants$UnitOfMeasure;
    .registers 2

    .line 21
    const-class v0, Lorg/osmdroid/util/constants/GeoConstants$UnitOfMeasure;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/osmdroid/util/constants/GeoConstants$UnitOfMeasure;

    return-object p0
.end method

.method public static values()[Lorg/osmdroid/util/constants/GeoConstants$UnitOfMeasure;
    .registers 1

    .line 21
    sget-object v0, Lorg/osmdroid/util/constants/GeoConstants$UnitOfMeasure;->$VALUES:[Lorg/osmdroid/util/constants/GeoConstants$UnitOfMeasure;

    invoke-virtual {v0}, [Lorg/osmdroid/util/constants/GeoConstants$UnitOfMeasure;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/osmdroid/util/constants/GeoConstants$UnitOfMeasure;

    return-object v0
.end method


# virtual methods
.method public getConversionFactorToMeters()D
    .registers 3

    .line 37
    iget-wide v0, p0, Lorg/osmdroid/util/constants/GeoConstants$UnitOfMeasure;->mConversionFactorToMeters:D

    return-wide v0
.end method

.method public getStringResId()I
    .registers 2

    .line 41
    iget v0, p0, Lorg/osmdroid/util/constants/GeoConstants$UnitOfMeasure;->mStringResId:I

    return v0
.end method
