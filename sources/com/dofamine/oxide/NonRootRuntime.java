package com.dofamine.oxide;

import android.app.Activity;
import android.content.Context;
import android.content.pm.PackageInfo;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.system.Os;
import android.util.Log;
import android.view.Surface;
import android.view.View;
import androidx.core.app.NotificationCompat;
import java.io.BufferedReader;
import java.io.File;
import java.io.IOException;
import java.io.InputStreamReader;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.util.Properties;
import java.util.concurrent.TimeUnit;

/* JADX INFO: loaded from: classes3.dex */
final class NonRootRuntime {
    private static final Handler main = new Handler(Looper.getMainLooper());
    private static volatile boolean running;
    private static volatile boolean starting;

    NonRootRuntime() {
    }

    static synchronized void attach(final Activity activity) {
        try {
            try {
                Class<?> cls = Class.forName("top.niunaijun.blackbox.app.BActivityThread");
                if ("com.catsbit.oxidesurvivalisland".equals(cls.getMethod("getAppPackageName", new Class[0]).invoke(null, new Object[0]))) {
                    Integer num = 0;
                    if (num.equals(cls.getMethod("getUserId", new Class[0]).invoke(null, new Object[0]))) {
                        if (activity.getClass().getName().equals("com.catsbit.oxidesurvivalisland.OxideActivity")) {
                            if (!starting && !running) {
                                final Context contextHost = UnifiedBridge.host();
                                Properties properties = UnifiedBridge.read(contextHost);
                                Log.i("DofamineNonRoot", "Oxide ready; requested=" + properties.getProperty("enabled", "false"));
                                boolean z = Boolean.parseBoolean(properties.getProperty("enabled", "false"));
                                StartupTrace.install(contextHost);
                                StartupTrace.mark(contextHost, z ? "guest_activity_created" : "game_only_activity_created");
                                if (z) {
                                    UnifiedBridge.requireNonRootCompatibility(contextHost);
                                    starting = true;
                                    final boolean z2 = Boolean.parseBoolean(properties.getProperty("vip", "false"));
                                    final GameBuild gameBuildFromId = GameBuild.fromId(properties.getProperty("game_build", ""));
                                    PackageInfo packageInfoGameInfo = UnifiedBridge.gameInfo();
                                    if (packageInfoGameInfo == null || !gameBuildFromId.matches(packageInfoGameInfo.versionName, GameReadiness.code(packageInfoGameInfo))) {
                                        throw new IOException("Версия игры изменилась. Повтори запуск и выбери релиз или бету.");
                                    }
                                    new Thread(new Runnable() { // from class: com.dofamine.oxide.NonRootRuntime$$ExternalSyntheticLambda1
                                        @Override // java.lang.Runnable
                                        public final void run() throws Throwable {
                                            NonRootRuntime.run(contextHost, z2, activity, gameBuildFromId);
                                        }
                                    }, "dofamine-nonroot").start();
                                    return;
                                }
                                return;
                            }
                            VirtualOverlay.setLauncherVisible(false);
                        }
                    }
                }
            } catch (Throwable th) {
                throw th;
            }
        } catch (Exception | LinkageError e) {
            Log.e("DofamineNonRoot", "Cannot start runtime", e);
            try {
                status(UnifiedBridge.host(), "Non Root: " + e.getMessage());
            } catch (Exception e2) {
            }
            starting = false;
        }
    }

    static void pause(Activity activity) {
        if ((starting || running) && activity.getClass().getName().equals("com.catsbit.oxidesurvivalisland.OxideActivity")) {
            VirtualOverlay.setLauncherVisible(true);
        }
    }

    static void status(Context context, String str) {
        try {
            Properties properties = UnifiedBridge.read(context);
            properties.setProperty(NotificationCompat.CATEGORY_STATUS, str);
            UnifiedBridge.save(context, properties);
        } catch (IOException e) {
        }
        Log.i("DofamineNonRoot", str);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:58:0x01a2  */
    public static void run(final Context context, boolean z, Activity activity, GameBuild gameBuild) throws Throwable {
        File fileDirectory = UnifiedBridge.directory(context);
        final File file = new File(fileDirectory, "stop");
        final File file2 = new File(fileDirectory, "ready");
        VirtualOverlay virtualOverlay = null;
        try {
            try {
                Os.chmod(fileDirectory.getAbsolutePath(), 448);
                Files.deleteIfExists(file.toPath());
                Files.deleteIfExists(file2.toPath());
                if (!new KeyAccess(context).hasAccess()) {
                    throw new IOException("Ключ доступа не активирован");
                }
                if (z) {
                    new VipAccess(context).prepare();
                }
                StartupTrace.mark(context, "waiting_for_game_window");
                awaitGameWindow(activity, context, file);
                StartupTrace.mark(context, "checking_process_vm");
                verifyProcessVm(context);
                StartupTrace.mark(context, "checking_native_profile");
                int i = 0;
                for (int i2 = 0; i2 < 120; i2++) {
                    if (!file.exists() && Boolean.parseBoolean(UnifiedBridge.read(context).getProperty("enabled", "false"))) {
                        String strVirtualProbe = LicenseBridge.virtualProbe(gameBuild == GameBuild.BETA);
                        if ("Oxide memory read and profile verified".equals(strVirtualProbe)) {
                            i++;
                            if (i >= 2) {
                                break;
                            }
                        } else {
                            i = 0;
                        }
                        if (strVirtualProbe.startsWith("JNI ")) {
                            throw new IOException(strVirtualProbe);
                        }
                        if (i2 == 119) {
                            throw new IOException("Профиль игры не подключился: " + strVirtualProbe);
                        }
                        Thread.sleep(500L);
                    }
                    starting = false;
                    running = false;
                    return;
                }
                StartupTrace.mark(context, "creating_menu_surface");
                final VirtualOverlay virtualOverlay2 = new VirtualOverlay(context, file, activity);
                try {
                    VirtualOverlay.setLauncherVisible(false);
                    new Thread(new Runnable() { // from class: com.dofamine.oxide.NonRootRuntime$$ExternalSyntheticLambda2
                        @Override // java.lang.Runnable
                        public final void run() {
                            NonRootRuntime.lambda$run$0(file2, context, virtualOverlay2, file);
                        }
                    }, "dofamine-ready").start();
                    Surface surfaceAwaitSurface = virtualOverlay2.awaitSurface();
                    StartupTrace.mark(context, "entering_native_runtime");
                    int iVirtualRun = LicenseBridge.virtualRun(gameBuild.id + (z ? "-vip" : ""), fileDirectory.getAbsolutePath(), new KeyAccess(context).file().getAbsolutePath(), surfaceAwaitSurface);
                    StartupTrace.mark(context, "runtime_returned_" + iVirtualRun);
                    status(context, "Софт завершён, код " + iVirtualRun);
                    virtualOverlay2.close();
                } catch (Exception e) {
                    e = e;
                    virtualOverlay = virtualOverlay2;
                    StartupTrace.mark(context, "startup_failed:" + e.getClass().getSimpleName());
                    Log.e("DofamineNonRoot", "Runtime startup failed", e);
                    status(context, "Non Root: " + e.getMessage());
                    if (virtualOverlay != null) {
                        virtualOverlay.close();
                    }
                } catch (LinkageError e2) {
                    e = e2;
                    virtualOverlay = virtualOverlay2;
                    StartupTrace.mark(context, "startup_failed:" + e.getClass().getSimpleName());
                    Log.e("DofamineNonRoot", "Runtime startup failed", e);
                    status(context, "Non Root: " + e.getMessage());
                    if (virtualOverlay != null) {
                        virtualOverlay.close();
                    }
                } catch (Throwable th) {
                    th = th;
                    virtualOverlay = virtualOverlay2;
                    if (virtualOverlay != null) {
                        virtualOverlay.close();
                    }
                    starting = false;
                    running = false;
                    throw th;
                }
                starting = false;
                running = false;
            } catch (Throwable th2) {
                th = th2;
            }
        } catch (Exception e3) {
            e = e3;
        } catch (LinkageError e4) {
            e = e4;
        }
    }

    static /* synthetic */ void lambda$run$0(File file, Context context, VirtualOverlay virtualOverlay, File file2) {
        for (int i = 0; i < 450 && starting; i++) {
            if (file.isFile()) {
                running = true;
                starting = false;
                StartupTrace.mark(context, "runtime_ready");
                virtualOverlay.startInput();
                status(context, "Софт запущен внутри Oxide · Non Root");
                return;
            }
            try {
                Thread.sleep(100L);
            } catch (InterruptedException e) {
                return;
            }
        }
        if (starting) {
            try {
                file2.createNewFile();
            } catch (IOException e2) {
            }
            status(context, "Non Root: меню не успело запуститься, повтори запуск");
            starting = false;
        }
    }

    private static void verifyProcessVm(Context context) throws Exception {
        File file = new File(context.getApplicationInfo().nativeLibraryDir, "libdofamine_vmprobe.so");
        if (!file.isFile() || !file.canExecute()) {
            throw new IOException("Проверка process_vm недоступна: переустанови APK");
        }
        Process processStart = new ProcessBuilder(file.getAbsolutePath()).redirectErrorStream(true).start();
        try {
            if (!processStart.waitFor(3L, TimeUnit.SECONDS)) {
                throw new IOException("Проверка process_vm превысила время ожидания");
            }
            BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(processStart.getInputStream(), StandardCharsets.UTF_8));
            try {
                String line = bufferedReader.readLine();
                bufferedReader.close();
                if (processStart.exitValue() != 0 || line == null || !line.startsWith("VM_SELF_OK ")) {
                    throw new IOException("process_vm_readv/writev недоступны: " + (line == null ? "код " + processStart.exitValue() : line.substring(0, Math.min(line.length(), 256))));
                }
                if (processStart.isAlive()) {
                    processStart.destroyForcibly();
                }
            } catch (Throwable th) {
                try {
                    bufferedReader.close();
                } catch (Throwable th2) {
                    th.addSuppressed(th2);
                }
                throw th;
            }
        } catch (Throwable th3) {
            if (processStart.isAlive()) {
                processStart.destroyForcibly();
            }
            throw th3;
        }
    }

    private static void awaitGameWindow(final Activity activity, Context context, File file) throws Exception {
        long jElapsedRealtime = SystemClock.elapsedRealtime() + 30000;
        while (SystemClock.elapsedRealtime() < jElapsedRealtime) {
            if (file.exists() || !Boolean.parseBoolean(UnifiedBridge.read(context).getProperty("enabled", "false"))) {
                throw new IOException("Запуск остановлен");
            }
            final boolean[] zArr = new boolean[2];
            UnifiedBridge.onMain(new Runnable() { // from class: com.dofamine.oxide.NonRootRuntime$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    NonRootRuntime.lambda$awaitGameWindow$0(zArr, activity);
                }
            });
            if (zArr[0]) {
                throw new IOException("Игра закрыла окно до запуска модуля");
            }
            if (zArr[1]) {
                return;
            } else {
                Thread.sleep(100L);
            }
        }
        throw new IOException("Окно игры не стало готово за 30 секунд. Открой игру на переднем плане и повтори запуск.");
    }

    static /* synthetic */ void lambda$awaitGameWindow$0(boolean[] zArr, Activity activity) {
        boolean z = false;
        zArr[0] = activity.isFinishing() || activity.isDestroyed();
        View decorView = activity.getWindow().getDecorView();
        if (!zArr[0] && decorView.isAttachedToWindow() && decorView.isShown() && decorView.hasWindowFocus() && decorView.getWidth() > 0 && decorView.getHeight() > 0) {
            z = true;
        }
        zArr[1] = z;
    }
}
