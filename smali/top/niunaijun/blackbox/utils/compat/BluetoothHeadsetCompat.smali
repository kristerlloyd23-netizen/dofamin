###### Class top.niunaijun.blackbox.utils.compat.BluetoothHeadsetCompat (top.niunaijun.blackbox.utils.compat.BluetoothHeadsetCompat)
.class public Ltop/niunaijun/blackbox/utils/compat/BluetoothHeadsetCompat;
.super Ljava/lang/Object;
.source "BluetoothHeadsetCompat.java"


# static fields
.field public static final MESSAGE_HEADSET_SERVICE_CONNECTED:I

.field public static final MESSAGE_HEADSET_SERVICE_DISCONNECTED:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 9
    invoke-static {}, Lblack/android/bluetooth/BRBluetoothHeadset;->get()Lblack/android/bluetooth/BluetoothHeadsetStatic;

    move-result-object v0

    invoke-interface {v0}, Lblack/android/bluetooth/BluetoothHeadsetStatic;->MESSAGE_HEADSET_SERVICE_CONNECTED()Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_17

    .line 10
    invoke-static {}, Lblack/android/bluetooth/BRBluetoothHeadset;->get()Lblack/android/bluetooth/BluetoothHeadsetStatic;

    move-result-object v0

    invoke-interface {v0}, Lblack/android/bluetooth/BluetoothHeadsetStatic;->MESSAGE_HEADSET_SERVICE_CONNECTED()Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    goto :goto_19

    :cond_17
    const/16 v0, 0x64

    :goto_19
    sput v0, Ltop/niunaijun/blackbox/utils/compat/BluetoothHeadsetCompat;->MESSAGE_HEADSET_SERVICE_CONNECTED:I

    .line 12
    invoke-static {}, Lblack/android/bluetooth/BRBluetoothHeadset;->get()Lblack/android/bluetooth/BluetoothHeadsetStatic;

    move-result-object v0

    invoke-interface {v0}, Lblack/android/bluetooth/BluetoothHeadsetStatic;->MESSAGE_HEADSET_SERVICE_DISCONNECTED()Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_32

    .line 13
    invoke-static {}, Lblack/android/bluetooth/BRBluetoothHeadset;->get()Lblack/android/bluetooth/BluetoothHeadsetStatic;

    move-result-object v0

    invoke-interface {v0}, Lblack/android/bluetooth/BluetoothHeadsetStatic;->MESSAGE_HEADSET_SERVICE_DISCONNECTED()Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    goto :goto_34

    :cond_32
    const/16 v0, 0x65

    :goto_34
    sput v0, Ltop/niunaijun/blackbox/utils/compat/BluetoothHeadsetCompat;->MESSAGE_HEADSET_SERVICE_DISCONNECTED:I

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
