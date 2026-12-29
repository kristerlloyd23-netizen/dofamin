package com.dofamine.oxide;

import android.util.Log;
import android.view.Surface;

/* JADX INFO: loaded from: classes3.dex */
final class LicenseBridge {
    private static final boolean LOADED;
    private static volatile String runtimeError;
    private static volatile boolean runtimeLoaded;

    static native boolean panelCheck(String str, String str2, String str3, long j);

    static native int panelStatus(String str, String str2, String str3, long j);

    private static native String probeVirtual(boolean z);

    private static native int runVirtual(String str, String str2, String str3, Surface surface);

    static native void toggleVirtualFreecam();

    /* JADX INFO: Access modifiers changed from: package-private */
    public static native void toggleVirtualMenu();

    static native void virtualAction(int i, boolean z);

    static native void virtualFlight(float f, float f2, float f3, float f4);

    static native int virtualFreecamState();

    static native boolean virtualFullVisuals();

    static native boolean virtualHideRequested();

    static native void virtualInputBounds(int[] iArr);

    static native boolean virtualMenuOpen();

    static native void virtualPointer(float f, float f2, boolean z);

    static native void virtualSuspend(boolean z);

    static native void virtualViewport(int i, int i2, int i3, int i4);

    LicenseBridge() {
    }

    static {
        boolean z;
        try {
            System.loadLibrary("dofamine_license");
            z = true;
        } catch (LinkageError | SecurityException e) {
            z = false;
        }
        LOADED = z;
        runtimeError = "";
    }

    private static synchronized boolean runtimeAvailable() {
        if (runtimeLoaded) {
            return true;
        }
        try {
            System.loadLibrary("dofamine_runtime");
            runtimeLoaded = true;
            return true;
        } catch (LinkageError | SecurityException e) {
            runtimeError = e.getClass().getSimpleName() + ": " + e.getMessage();
            Log.e("DofamineRuntime", "Native runtime could not load", e);
            return false;
        }
    }

    static boolean available() {
        return LOADED;
    }

    static String virtualProbe(boolean z) {
        if (!LOADED || !runtimeAvailable()) {
            return "JNI module unavailable" + (runtimeError.isEmpty() ? "" : ": " + runtimeError);
        }
        try {
            return probeVirtual(z);
        } catch (LinkageError e) {
            return "JNI probe unavailable: " + e.getMessage();
        }
    }

    static int virtualRun(String str, String str2, String str3, Surface surface) {
        if (!KeyAccess.runtimeAllowed()) {
            return 77;
        }
        if (!LOADED || !runtimeAvailable()) {
            return 75;
        }
        try {
            return runVirtual(str, str2, str3, surface);
        } catch (LinkageError e) {
            return 75;
        }
    }
}
