###### Class top.niunaijun.blackboxa.view.fake.FollowMyLocationOverlay (top.niunaijun.blackboxa.view.fake.FollowMyLocationOverlay)
.class public final Ltop/niunaijun/blackboxa/view/fake/FollowMyLocationOverlay;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "FollowMyLocationOverlay.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nFollowMyLocationOverlay.kt\nKotlin\n*S Kotlin\n*F\n+ 1 FollowMyLocationOverlay.kt\ntop/niunaijun/blackboxa/view/fake/FollowMyLocationOverlay\n+ 2 ArraysJVM.kt\nkotlin/collections/ArraysKt__ArraysJVMKt\n+ 3 ViewBindingEx.kt\ntop/niunaijun/blackboxa/util/ViewBindingExKt\n*L\n1#1,143:1\n37#2,2:144\n17#3,3:146\n*E\n*S KotlinDebug\n*F\n+ 1 FollowMyLocationOverlay.kt\ntop/niunaijun/blackboxa/view/fake/FollowMyLocationOverlay\n*L\n126#1,2:144\n32#1,3:146\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000H\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010\u0011\n\u0000\n\u0002\u0010\u0015\n\u0002\u0008\u0003\u0018\u00002\u00020\u0001B\u0005\u00a2\u0006\u0002\u0010\u0002J\u0010\u0010\u0015\u001a\u00020\u00162\u0006\u0010\u0017\u001a\u00020\u0010H\u0002J\u0008\u0010\u0018\u001a\u00020\u0016H\u0016J\u0012\u0010\u0019\u001a\u00020\u00162\u0008\u0010\u001a\u001a\u0004\u0018\u00010\u001bH\u0014J\u0008\u0010\u001c\u001a\u00020\u0016H\u0014J-\u0010\u001d\u001a\u00020\u00162\u0006\u0010\u001e\u001a\u00020\u00042\u000e\u0010\u001f\u001a\n\u0012\u0006\u0008\u0001\u0012\u00020\u00060 2\u0006\u0010!\u001a\u00020\"H\u0016\u00a2\u0006\u0002\u0010#J\u0008\u0010$\u001a\u00020\u0016H\u0014R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082D\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0005\u001a\u00020\u0006X\u0086D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0007\u0010\u0008R\u001b\u0010\t\u001a\u00020\n8BX\u0082\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\r\u0010\u000e\u001a\u0004\u0008\u000b\u0010\u000cR\u001a\u0010\u000f\u001a\u00020\u0010X\u0086.\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0011\u0010\u0012\"\u0004\u0008\u0013\u0010\u0014\u00a8\u0006%"
    }
    d2 = {
        "Ltop/niunaijun/blackboxa/view/fake/FollowMyLocationOverlay;",
        "Landroidx/appcompat/app/AppCompatActivity;",
        "()V",
        "REQUEST_PERMISSIONS_REQUEST_CODE",
        "",
        "TAG",
        "",
        "getTAG",
        "()Ljava/lang/String;",
        "binding",
        "Ltop/niunaijun/blackboxa/databinding/ActivityOsmdroidBinding;",
        "getBinding",
        "()Ltop/niunaijun/blackboxa/databinding/ActivityOsmdroidBinding;",
        "binding$delegate",
        "Lkotlin/Lazy;",
        "startPoint",
        "Lorg/osmdroid/util/GeoPoint;",
        "getStartPoint",
        "()Lorg/osmdroid/util/GeoPoint;",
        "setStartPoint",
        "(Lorg/osmdroid/util/GeoPoint;)V",
        "finishWithResult",
        "",
        "geoPoint",
        "onBackPressed",
        "onCreate",
        "savedInstanceState",
        "Landroid/os/Bundle;",
        "onPause",
        "onRequestPermissionsResult",
        "requestCode",
        "permissions",
        "",
        "grantResults",
        "",
        "(I[Ljava/lang/String;[I)V",
        "onResume",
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
.field private final REQUEST_PERMISSIONS_REQUEST_CODE:I

.field private final TAG:Ljava/lang/String;

.field private final binding$delegate:Lkotlin/Lazy;

.field public startPoint:Lorg/osmdroid/util/GeoPoint;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 27
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    const-string v0, "FollowMyLocationOverlay"

    .line 28
    iput-object v0, p0, Ltop/niunaijun/blackboxa/view/fake/FollowMyLocationOverlay;->TAG:Ljava/lang/String;

    const/4 v0, 0x1

    .line 30
    iput v0, p0, Ltop/niunaijun/blackboxa/view/fake/FollowMyLocationOverlay;->REQUEST_PERMISSIONS_REQUEST_CODE:I

    .line 146
    new-instance v0, Ltop/niunaijun/blackboxa/view/fake/FollowMyLocationOverlay$$special$$inlined$inflate$1;

    invoke-direct {v0, p0}, Ltop/niunaijun/blackboxa/view/fake/FollowMyLocationOverlay$$special$$inlined$inflate$1;-><init>(Landroid/app/Activity;)V

    check-cast v0, Lkotlin/jvm/functions/Function0;

    invoke-static {v0}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v0

    .line 148
    iput-object v0, p0, Ltop/niunaijun/blackboxa/view/fake/FollowMyLocationOverlay;->binding$delegate:Lkotlin/Lazy;

    return-void
.end method

.method public static final synthetic access$getBinding$p(Ltop/niunaijun/blackboxa/view/fake/FollowMyLocationOverlay;)Ltop/niunaijun/blackboxa/databinding/ActivityOsmdroidBinding;
    .registers 1

    .line 27
    invoke-direct {p0}, Ltop/niunaijun/blackboxa/view/fake/FollowMyLocationOverlay;->getBinding()Ltop/niunaijun/blackboxa/databinding/ActivityOsmdroidBinding;

    move-result-object p0

    return-object p0
.end method

.method private final finishWithResult(Lorg/osmdroid/util/GeoPoint;)V
    .registers 6

    .line 133
    invoke-virtual {p0}, Ltop/niunaijun/blackboxa/view/fake/FollowMyLocationOverlay;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p1}, Lorg/osmdroid/util/GeoPoint;->getLatitude()D

    move-result-wide v1

    const-string v3, "latitude"

    invoke-virtual {v0, v3, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;D)Landroid/content/Intent;

    .line 134
    invoke-virtual {p0}, Ltop/niunaijun/blackboxa/view/fake/FollowMyLocationOverlay;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p1}, Lorg/osmdroid/util/GeoPoint;->getLongitude()D

    move-result-wide v1

    const-string p1, "longitude"

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;D)Landroid/content/Intent;

    .line 135
    invoke-virtual {p0}, Ltop/niunaijun/blackboxa/view/fake/FollowMyLocationOverlay;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const/4 v0, -0x1

    invoke-virtual {p0, v0, p1}, Ltop/niunaijun/blackboxa/view/fake/FollowMyLocationOverlay;->setResult(ILandroid/content/Intent;)V

    const-string p1, "input_method"

    .line 136
    invoke-virtual {p0, p1}, Ltop/niunaijun/blackboxa/view/fake/FollowMyLocationOverlay;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_42

    check-cast p1, Landroid/view/inputmethod/InputMethodManager;

    .line 137
    invoke-virtual {p0}, Ltop/niunaijun/blackboxa/view/fake/FollowMyLocationOverlay;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->peekDecorView()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_3e

    .line 138
    invoke-virtual {v0}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    .line 140
    :cond_3e
    invoke-virtual {p0}, Ltop/niunaijun/blackboxa/view/fake/FollowMyLocationOverlay;->finish()V

    return-void

    .line 136
    :cond_42
    new-instance p1, Ljava/lang/NullPointerException;

    const-string v0, "null cannot be cast to non-null type android.view.inputmethod.InputMethodManager"

    invoke-direct {p1, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private final getBinding()Ltop/niunaijun/blackboxa/databinding/ActivityOsmdroidBinding;
    .registers 2

    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/fake/FollowMyLocationOverlay;->binding$delegate:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ltop/niunaijun/blackboxa/databinding/ActivityOsmdroidBinding;

    return-object v0
.end method


# virtual methods
.method public final getStartPoint()Lorg/osmdroid/util/GeoPoint;
    .registers 3

    .line 34
    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/fake/FollowMyLocationOverlay;->startPoint:Lorg/osmdroid/util/GeoPoint;

    if-nez v0, :cond_9

    const-string v1, "startPoint"

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    :cond_9
    return-object v0
.end method

.method public final getTAG()Ljava/lang/String;
    .registers 2

    .line 28
    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/fake/FollowMyLocationOverlay;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method public onBackPressed()V
    .registers 3

    .line 91
    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/fake/FollowMyLocationOverlay;->startPoint:Lorg/osmdroid/util/GeoPoint;

    if-nez v0, :cond_9

    const-string v1, "startPoint"

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    :cond_9
    invoke-direct {p0, v0}, Ltop/niunaijun/blackboxa/view/fake/FollowMyLocationOverlay;->finishWithResult(Lorg/osmdroid/util/GeoPoint;)V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 7

    .line 37
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    .line 43
    invoke-static {}, Lorg/osmdroid/config/Configuration;->getInstance()Lorg/osmdroid/config/IConfigurationProvider;

    move-result-object p1

    move-object v0, p0

    check-cast v0, Landroid/content/Context;

    invoke-static {v0}, Landroidx/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Lorg/osmdroid/config/IConfigurationProvider;->load(Landroid/content/Context;Landroid/content/SharedPreferences;)V

    .line 52
    invoke-direct {p0}, Ltop/niunaijun/blackboxa/view/fake/FollowMyLocationOverlay;->getBinding()Ltop/niunaijun/blackboxa/databinding/ActivityOsmdroidBinding;

    move-result-object p1

    invoke-virtual {p1}, Ltop/niunaijun/blackboxa/databinding/ActivityOsmdroidBinding;->getRoot()Landroidx/constraintlayout/widget/ConstraintLayout;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    invoke-virtual {p0, p1}, Ltop/niunaijun/blackboxa/view/fake/FollowMyLocationOverlay;->setContentView(Landroid/view/View;)V

    .line 54
    invoke-virtual {p0}, Ltop/niunaijun/blackboxa/view/fake/FollowMyLocationOverlay;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "location"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Ltop/niunaijun/blackbox/entity/location/BLocation;

    if-nez p1, :cond_3c

    .line 57
    new-instance p1, Lorg/osmdroid/util/GeoPoint;

    const-wide v0, 0x403e460aa64c2f83L    # 30.2736

    const-wide v2, 0x405e0a00d1b71759L    # 120.1563

    invoke-direct {p1, v0, v1, v2, v3}, Lorg/osmdroid/util/GeoPoint;-><init>(DD)V

    goto :goto_4a

    .line 59
    :cond_3c
    new-instance v0, Lorg/osmdroid/util/GeoPoint;

    invoke-virtual {p1}, Ltop/niunaijun/blackbox/entity/location/BLocation;->getLatitude()D

    move-result-wide v1

    invoke-virtual {p1}, Ltop/niunaijun/blackbox/entity/location/BLocation;->getLongitude()D

    move-result-wide v3

    invoke-direct {v0, v1, v2, v3, v4}, Lorg/osmdroid/util/GeoPoint;-><init>(DD)V

    move-object p1, v0

    .line 56
    :goto_4a
    iput-object p1, p0, Ltop/niunaijun/blackboxa/view/fake/FollowMyLocationOverlay;->startPoint:Lorg/osmdroid/util/GeoPoint;

    .line 63
    new-instance p1, Lorg/osmdroid/views/overlay/Marker;

    invoke-direct {p0}, Ltop/niunaijun/blackboxa/view/fake/FollowMyLocationOverlay;->getBinding()Ltop/niunaijun/blackboxa/databinding/ActivityOsmdroidBinding;

    move-result-object v0

    iget-object v0, v0, Ltop/niunaijun/blackboxa/databinding/ActivityOsmdroidBinding;->map:Lorg/osmdroid/views/MapView;

    invoke-direct {p1, v0}, Lorg/osmdroid/views/overlay/Marker;-><init>(Lorg/osmdroid/views/MapView;)V

    .line 64
    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/fake/FollowMyLocationOverlay;->startPoint:Lorg/osmdroid/util/GeoPoint;

    const-string v1, "startPoint"

    if-nez v0, :cond_60

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    :cond_60
    invoke-virtual {p1, v0}, Lorg/osmdroid/views/overlay/Marker;->setPosition(Lorg/osmdroid/util/GeoPoint;)V

    const/high16 v0, 0x3f000000    # 0.5f

    const/high16 v2, 0x3f800000    # 1.0f

    .line 65
    invoke-virtual {p1, v0, v2}, Lorg/osmdroid/views/overlay/Marker;->setAnchor(FF)V

    .line 67
    invoke-direct {p0}, Ltop/niunaijun/blackboxa/view/fake/FollowMyLocationOverlay;->getBinding()Ltop/niunaijun/blackboxa/databinding/ActivityOsmdroidBinding;

    move-result-object v0

    iget-object v0, v0, Ltop/niunaijun/blackboxa/databinding/ActivityOsmdroidBinding;->map:Lorg/osmdroid/views/MapView;

    const-string v2, "binding.map"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Lorg/osmdroid/views/MapView;->getOverlays()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 68
    new-instance v0, Ltop/niunaijun/blackboxa/view/fake/FollowMyLocationOverlay$onCreate$mReceive$1;

    invoke-direct {v0, p0, p1}, Ltop/niunaijun/blackboxa/view/fake/FollowMyLocationOverlay$onCreate$mReceive$1;-><init>(Ltop/niunaijun/blackboxa/view/fake/FollowMyLocationOverlay;Lorg/osmdroid/views/overlay/Marker;)V

    check-cast v0, Lorg/osmdroid/events/MapEventsReceiver;

    .line 82
    invoke-direct {p0}, Ltop/niunaijun/blackboxa/view/fake/FollowMyLocationOverlay;->getBinding()Ltop/niunaijun/blackboxa/databinding/ActivityOsmdroidBinding;

    move-result-object p1

    iget-object p1, p1, Ltop/niunaijun/blackboxa/databinding/ActivityOsmdroidBinding;->map:Lorg/osmdroid/views/MapView;

    invoke-static {p1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Lorg/osmdroid/views/MapView;->getOverlays()Ljava/util/List;

    move-result-object p1

    new-instance v3, Lorg/osmdroid/views/overlay/MapEventsOverlay;

    invoke-direct {v3, v0}, Lorg/osmdroid/views/overlay/MapEventsOverlay;-><init>(Lorg/osmdroid/events/MapEventsReceiver;)V

    invoke-interface {p1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 83
    invoke-direct {p0}, Ltop/niunaijun/blackboxa/view/fake/FollowMyLocationOverlay;->getBinding()Ltop/niunaijun/blackboxa/databinding/ActivityOsmdroidBinding;

    move-result-object p1

    iget-object p1, p1, Ltop/niunaijun/blackboxa/databinding/ActivityOsmdroidBinding;->map:Lorg/osmdroid/views/MapView;

    invoke-static {p1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Lorg/osmdroid/views/MapView;->getController()Lorg/osmdroid/api/IMapController;

    move-result-object p1

    const-wide/high16 v2, 0x4029000000000000L    # 12.5

    .line 84
    invoke-interface {p1, v2, v3}, Lorg/osmdroid/api/IMapController;->setZoom(D)D

    .line 86
    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/fake/FollowMyLocationOverlay;->startPoint:Lorg/osmdroid/util/GeoPoint;

    if-nez v0, :cond_b1

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    :cond_b1
    check-cast v0, Lorg/osmdroid/api/IGeoPoint;

    invoke-interface {p1, v0}, Lorg/osmdroid/api/IMapController;->setCenter(Lorg/osmdroid/api/IGeoPoint;)V

    .line 87
    invoke-direct {p0}, Ltop/niunaijun/blackboxa/view/fake/FollowMyLocationOverlay;->getBinding()Ltop/niunaijun/blackboxa/databinding/ActivityOsmdroidBinding;

    move-result-object p1

    iget-object p1, p1, Ltop/niunaijun/blackboxa/databinding/ActivityOsmdroidBinding;->map:Lorg/osmdroid/views/MapView;

    sget-object v0, Lorg/osmdroid/tileprovider/tilesource/TileSourceFactory;->MAPNIK:Lorg/osmdroid/tileprovider/tilesource/OnlineTileSourceBase;

    check-cast v0, Lorg/osmdroid/tileprovider/tilesource/ITileSource;

    invoke-virtual {p1, v0}, Lorg/osmdroid/views/MapView;->setTileSource(Lorg/osmdroid/tileprovider/tilesource/ITileSource;)V

    return-void
.end method

.method protected onPause()V
    .registers 2

    .line 104
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onPause()V

    .line 109
    invoke-direct {p0}, Ltop/niunaijun/blackboxa/view/fake/FollowMyLocationOverlay;->getBinding()Ltop/niunaijun/blackboxa/databinding/ActivityOsmdroidBinding;

    move-result-object v0

    iget-object v0, v0, Ltop/niunaijun/blackboxa/databinding/ActivityOsmdroidBinding;->map:Lorg/osmdroid/views/MapView;

    invoke-virtual {v0}, Lorg/osmdroid/views/MapView;->onPause()V

    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .registers 7

    const-string p1, "permissions"

    invoke-static {p2, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "grantResults"

    invoke-static {p3, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 117
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 119
    :goto_11
    array-length v2, p3

    if-ge v1, v2, :cond_1c

    .line 120
    aget-object v2, p2, v1

    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_11

    .line 123
    :cond_1c
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p2

    if-lez p2, :cond_3f

    .line 125
    move-object p2, p0

    check-cast p2, Landroid/app/Activity;

    .line 126
    check-cast p1, Ljava/util/Collection;

    new-array p3, v0, [Ljava/lang/String;

    .line 145
    invoke-interface {p1, p3}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_37

    check-cast p1, [Ljava/lang/String;

    .line 127
    iget p3, p0, Ltop/niunaijun/blackboxa/view/fake/FollowMyLocationOverlay;->REQUEST_PERMISSIONS_REQUEST_CODE:I

    .line 124
    invoke-static {p2, p1, p3}, Landroidx/core/app/ActivityCompat;->requestPermissions(Landroid/app/Activity;[Ljava/lang/String;I)V

    goto :goto_3f

    .line 145
    :cond_37
    new-instance p1, Ljava/lang/NullPointerException;

    const-string p2, "null cannot be cast to non-null type kotlin.Array<T>"

    invoke-direct {p1, p2}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_3f
    :goto_3f
    return-void
.end method

.method protected onResume()V
    .registers 2

    .line 95
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onResume()V

    .line 100
    invoke-direct {p0}, Ltop/niunaijun/blackboxa/view/fake/FollowMyLocationOverlay;->getBinding()Ltop/niunaijun/blackboxa/databinding/ActivityOsmdroidBinding;

    move-result-object v0

    iget-object v0, v0, Ltop/niunaijun/blackboxa/databinding/ActivityOsmdroidBinding;->map:Lorg/osmdroid/views/MapView;

    invoke-virtual {v0}, Lorg/osmdroid/views/MapView;->onResume()V

    return-void
.end method

.method public final setStartPoint(Lorg/osmdroid/util/GeoPoint;)V
    .registers 3

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 34
    iput-object p1, p0, Ltop/niunaijun/blackboxa/view/fake/FollowMyLocationOverlay;->startPoint:Lorg/osmdroid/util/GeoPoint;

    return-void
.end method

###### Class top.niunaijun.blackboxa.view.fake.FollowMyLocationOverlay$$special$$inlined$inflate$1 (top.niunaijun.blackboxa.view.fake.FollowMyLocationOverlay$$special$$inlined$inflate$1)
.class public final Ltop/niunaijun/blackboxa/view/fake/FollowMyLocationOverlay$$special$$inlined$inflate$1;
.super Lkotlin/jvm/internal/Lambda;
.source "ViewBindingEx.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ltop/niunaijun/blackboxa/view/fake/FollowMyLocationOverlay;-><init>()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function0<",
        "Ltop/niunaijun/blackboxa/databinding/ActivityOsmdroidBinding;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nViewBindingEx.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ViewBindingEx.kt\ntop/niunaijun/blackboxa/util/ViewBindingExKt$inflate$1\n+ 2 ViewBindingEx.kt\ntop/niunaijun/blackboxa/util/ViewBindingExKt\n*L\n1#1,42:1\n31#2,2:43\n*E\n*S KotlinDebug\n*F\n+ 1 ViewBindingEx.kt\ntop/niunaijun/blackboxa/util/ViewBindingExKt$inflate$1\n*L\n18#1,2:43\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000\u000c\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0010\u0000\u001a\u0002H\u0001\"\n\u0008\u0000\u0010\u0001\u0018\u0001*\u00020\u0002H\n\u00a2\u0006\u0004\u0008\u0003\u0010\u0004\u00a8\u0006\u0005"
    }
    d2 = {
        "<anonymous>",
        "T",
        "Landroidx/viewbinding/ViewBinding;",
        "invoke",
        "()Landroidx/viewbinding/ViewBinding;",
        "top/niunaijun/blackboxa/util/ViewBindingExKt$inflate$1"
    }
    k = 0x3
    mv = {
        0x1,
        0x4,
        0x2
    }
.end annotation


# instance fields
.field final synthetic $this_inflate:Landroid/app/Activity;


# direct methods
.method public constructor <init>(Landroid/app/Activity;)V
    .registers 2

    iput-object p1, p0, Ltop/niunaijun/blackboxa/view/fake/FollowMyLocationOverlay$$special$$inlined$inflate$1;->$this_inflate:Landroid/app/Activity;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Landroidx/viewbinding/ViewBinding;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ltop/niunaijun/blackboxa/databinding/ActivityOsmdroidBinding;"
        }
    .end annotation

    .line 18
    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/fake/FollowMyLocationOverlay$$special$$inlined$inflate$1;->$this_inflate:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const-string v1, "layoutInflater"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 43
    const-class v1, Ltop/niunaijun/blackboxa/databinding/ActivityOsmdroidBinding;

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Class;

    const-class v4, Landroid/view/LayoutInflater;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    const-string v4, "inflate"

    invoke-virtual {v1, v4, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    const-string v3, "T::class.java.getMethod(\u2026youtInflater::class.java)"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    new-array v2, v2, [Ljava/lang/Object;

    aput-object v0, v2, v5

    const/4 v0, 0x0

    .line 44
    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_30

    check-cast v0, Ltop/niunaijun/blackboxa/databinding/ActivityOsmdroidBinding;

    check-cast v0, Landroidx/viewbinding/ViewBinding;

    return-object v0

    :cond_30
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "null cannot be cast to non-null type top.niunaijun.blackboxa.databinding.ActivityOsmdroidBinding"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public bridge synthetic invoke()Ljava/lang/Object;
    .registers 2

    invoke-virtual {p0}, Ltop/niunaijun/blackboxa/view/fake/FollowMyLocationOverlay$$special$$inlined$inflate$1;->invoke()Landroidx/viewbinding/ViewBinding;

    move-result-object v0

    return-object v0
.end method

###### Class top.niunaijun.blackboxa.view.fake.FollowMyLocationOverlay$onCreate$mReceive$1 (top.niunaijun.blackboxa.view.fake.FollowMyLocationOverlay$onCreate$mReceive$1)
.class public final Ltop/niunaijun/blackboxa/view/fake/FollowMyLocationOverlay$onCreate$mReceive$1;
.super Ljava/lang/Object;
.source "FollowMyLocationOverlay.kt"

# interfaces
.implements Lorg/osmdroid/events/MapEventsReceiver;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ltop/niunaijun/blackboxa/view/fake/FollowMyLocationOverlay;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000\u0019\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0010\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016J\u0010\u0010\u0006\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016\u00a8\u0006\u0007"
    }
    d2 = {
        "top/niunaijun/blackboxa/view/fake/FollowMyLocationOverlay$onCreate$mReceive$1",
        "Lorg/osmdroid/events/MapEventsReceiver;",
        "longPressHelper",
        "",
        "p",
        "Lorg/osmdroid/util/GeoPoint;",
        "singleTapConfirmedHelper",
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
.field final synthetic $startMarker:Lorg/osmdroid/views/overlay/Marker;

.field final synthetic this$0:Ltop/niunaijun/blackboxa/view/fake/FollowMyLocationOverlay;


# direct methods
.method constructor <init>(Ltop/niunaijun/blackboxa/view/fake/FollowMyLocationOverlay;Lorg/osmdroid/views/overlay/Marker;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/osmdroid/views/overlay/Marker;",
            ")V"
        }
    .end annotation

    .line 68
    iput-object p1, p0, Ltop/niunaijun/blackboxa/view/fake/FollowMyLocationOverlay$onCreate$mReceive$1;->this$0:Ltop/niunaijun/blackboxa/view/fake/FollowMyLocationOverlay;

    iput-object p2, p0, Ltop/niunaijun/blackboxa/view/fake/FollowMyLocationOverlay$onCreate$mReceive$1;->$startMarker:Lorg/osmdroid/views/overlay/Marker;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public longPressHelper(Lorg/osmdroid/util/GeoPoint;)Z
    .registers 3

    const-string v0, "p"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p1, 0x0

    return p1
.end method

.method public singleTapConfirmedHelper(Lorg/osmdroid/util/GeoPoint;)Z
    .registers 6

    const-string v0, "p"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 70
    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/fake/FollowMyLocationOverlay$onCreate$mReceive$1;->this$0:Ltop/niunaijun/blackboxa/view/fake/FollowMyLocationOverlay;

    invoke-virtual {v0, p1}, Ltop/niunaijun/blackboxa/view/fake/FollowMyLocationOverlay;->setStartPoint(Lorg/osmdroid/util/GeoPoint;)V

    .line 71
    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/fake/FollowMyLocationOverlay$onCreate$mReceive$1;->$startMarker:Lorg/osmdroid/views/overlay/Marker;

    invoke-virtual {v0, p1}, Lorg/osmdroid/views/overlay/Marker;->setPosition(Lorg/osmdroid/util/GeoPoint;)V

    .line 72
    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/fake/FollowMyLocationOverlay$onCreate$mReceive$1;->$startMarker:Lorg/osmdroid/views/overlay/Marker;

    const/high16 v1, 0x3f000000    # 0.5f

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1, v2}, Lorg/osmdroid/views/overlay/Marker;->setAnchor(FF)V

    .line 73
    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/fake/FollowMyLocationOverlay$onCreate$mReceive$1;->this$0:Ltop/niunaijun/blackboxa/view/fake/FollowMyLocationOverlay;

    invoke-static {v0}, Ltop/niunaijun/blackboxa/view/fake/FollowMyLocationOverlay;->access$getBinding$p(Ltop/niunaijun/blackboxa/view/fake/FollowMyLocationOverlay;)Ltop/niunaijun/blackboxa/databinding/ActivityOsmdroidBinding;

    move-result-object v0

    iget-object v0, v0, Ltop/niunaijun/blackboxa/databinding/ActivityOsmdroidBinding;->map:Lorg/osmdroid/views/MapView;

    const-string v1, "binding.map"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Lorg/osmdroid/views/MapView;->getOverlays()Ljava/util/List;

    move-result-object v0

    iget-object v1, p0, Ltop/niunaijun/blackboxa/view/fake/FollowMyLocationOverlay$onCreate$mReceive$1;->$startMarker:Lorg/osmdroid/views/overlay/Marker;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 74
    iget-object v0, p0, Ltop/niunaijun/blackboxa/view/fake/FollowMyLocationOverlay$onCreate$mReceive$1;->this$0:Ltop/niunaijun/blackboxa/view/fake/FollowMyLocationOverlay;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Lorg/osmdroid/util/GeoPoint;->getLatitude()D

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " - "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lorg/osmdroid/util/GeoPoint;->getLongitude()D

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Ltop/niunaijun/blackboxa/util/ToastExKt;->toast(Landroid/content/Context;Ljava/lang/String;)V

    const/4 p1, 0x0

    return p1
.end method
