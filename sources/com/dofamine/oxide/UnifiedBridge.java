package com.dofamine.oxide;

import android.app.Activity;
import android.app.ActivityManager;
import android.content.Context;
import android.content.Intent;
import android.content.pm.ConfigurationInfo;
import android.content.pm.PackageInfo;
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import android.os.IBinder;
import android.os.Looper;
import android.os.Process;
import android.util.AtomicFile;
import android.util.Log;
import androidx.core.app.NotificationCompat;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.lang.reflect.Field;
import java.lang.reflect.InvocationTargetException;
import java.util.Properties;
import java.util.concurrent.FutureTask;
import java.util.concurrent.TimeUnit;
import top.niunaijun.blackbox.utils.ShellUtils;
import top.niunaijun.blackboxa.importer.VirtualDeviceId;

/* JADX INFO: loaded from: classes3.dex */
public final class UnifiedBridge {
    static final String GAME = "com.catsbit.oxidesurvivalisland";
    static final int USER = 0;

    static Object core() throws Exception {
        return Class.forName("top.niunaijun.blackbox.BlackBoxCore").getMethod("get", new Class[0]).invoke(null, new Object[0]);
    }

    static Object call(Object obj, String str, Class<?>[] clsArr, Object... objArr) throws Exception {
        try {
            return obj.getClass().getMethod(str, clsArr).invoke(obj, objArr);
        } catch (InvocationTargetException e) {
            if (e.getCause() instanceof Exception) {
                throw ((Exception) e.getCause());
            }
            throw e;
        }
    }

    static Context host() throws Exception {
        return (Context) Class.forName("top.niunaijun.blackbox.BlackBoxCore").getMethod("getContext", new Class[0]).invoke(null, new Object[0]);
    }

    static File directory(Context context) {
        return new File(context.getFilesDir(), "unified-nonroot");
    }

    static File state(Context context) {
        return new File(directory(context), "session.properties");
    }

    static Properties read(Context context) throws IOException {
        Properties properties = new Properties();
        File fileState = state(context);
        if (fileState.isFile()) {
            FileInputStream fileInputStreamOpenRead = new AtomicFile(fileState).openRead();
            try {
                properties.load(fileInputStreamOpenRead);
                if (fileInputStreamOpenRead != null) {
                    fileInputStreamOpenRead.close();
                }
            } catch (Throwable th) {
                if (fileInputStreamOpenRead != null) {
                    try {
                        fileInputStreamOpenRead.close();
                    } catch (Throwable th2) {
                        th.addSuppressed(th2);
                    }
                }
                throw th;
            }
        }
        return properties;
    }

    static void save(Context context, Properties properties) throws IOException {
        File fileDirectory = directory(context);
        if (!fileDirectory.isDirectory() && !fileDirectory.mkdirs()) {
            throw new IOException("Не удалось подготовить Non Root");
        }
        AtomicFile atomicFile = new AtomicFile(state(context));
        FileOutputStream fileOutputStreamStartWrite = atomicFile.startWrite();
        try {
            properties.store(fileOutputStreamStartWrite, "Non Root session");
            atomicFile.finishWrite(fileOutputStreamStartWrite);
        } catch (IOException e) {
            atomicFile.failWrite(fileOutputStreamStartWrite);
            throw e;
        }
    }

    static boolean installed(String str) throws Exception {
        return ((Boolean) call(core(), "isInstalled", new Class[]{String.class, Integer.TYPE}, str, 0)).booleanValue();
    }

    static PackageInfo gameInfo() throws Exception {
        return (PackageInfo) call(Class.forName("top.niunaijun.blackbox.BlackBoxCore").getMethod("getBPackageManager", new Class[0]).invoke(null, new Object[0]), "getPackageInfo", new Class[]{String.class, Integer.TYPE, Integer.TYPE}, GAME, 0, 0);
    }

    public static String gameStatus() {
        try {
            PackageInfo packageInfoGameInfo = gameInfo();
            return packageInfoGameInfo != null ? "OXIDE · " + packageInfoGameInfo.versionName + " · Non Root" : "Oxide будет добавлена с телефона при запуске";
        } catch (Exception e) {
            return "Oxide будет добавлена с телефона при запуске";
        }
    }

    static void launch(String str) throws Exception {
        Intent intent = (Intent) call(Class.forName("top.niunaijun.blackbox.BlackBoxCore").getMethod("getBPackageManager", new Class[0]).invoke(null, new Object[0]), "getLaunchIntentForPackage", new Class[]{String.class, Integer.TYPE}, str, 0);
        if (intent == null) {
            throw new IOException("Нет экрана запуска в виртуалке: " + str);
        }
        if (intent.getComponent() == null || !str.equals(intent.getComponent().getPackageName())) {
            throw new IOException("Неверный экран запуска: " + str);
        }
        launchIntent(intent);
    }

    static void preservePendingCrashReports() throws Exception {
        Log.i("DofamineStartup", "Preserved pending Unity native reports: " + UnityCrashReports.quarantine(new File((File) Class.forName("top.niunaijun.blackbox.core.env.BEnvironment").getMethod("getExternalDataFilesDir", String.class, Integer.TYPE).invoke(null, GAME, 0), "Unity")));
    }

    static void launchIntent(Intent intent) throws Exception {
        int iIntValue = ((Integer) call(Class.forName("top.niunaijun.blackbox.BlackBoxCore").getMethod("getBActivityManager", new Class[0]).invoke(null, new Object[0]), "startActivityAms", new Class[]{Integer.TYPE, Intent.class, String.class, IBinder.class, String.class, Integer.TYPE, Integer.TYPE, Bundle.class}, 0, intent, null, null, null, -1, 0, null)).intValue();
        Log.i("DofamineLaunch", "Virtual launch " + intent.getComponent() + " result=" + iIntValue);
        if (iIntValue < 0) {
            throw new IOException("Виртуалка не запустила приложение (код " + iIntValue + ")");
        }
    }

    static void onMain(Runnable runnable) throws Exception {
        if (Looper.myLooper() == Looper.getMainLooper()) {
            runnable.run();
            return;
        }
        FutureTask futureTask = new FutureTask(runnable, null);
        new Handler(Looper.getMainLooper()).post(futureTask);
        futureTask.get(20L, TimeUnit.SECONDS);
    }

    public static void importGame(Activity activity) {
        Intent className = new Intent().setClassName(activity, "top.niunaijun.blackboxa.importer.ImportActivity");
        className.putExtra("userID", 0);
        activity.startActivity(className);
    }

    public static String openGame() throws Exception {
        GameReadiness.prepare();
        MicroGSupport.ensureReady();
        stop();
        call(core(), "stopPackage", new Class[]{String.class, Integer.TYPE}, GAME, 0);
        StartupTrace.mark(host(), "game_only_launch_requested");
        preservePendingCrashReports();
        onMain(new Runnable() { // from class: com.dofamine.oxide.UnifiedBridge$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                UnifiedBridge.lambda$openGame$0();
            }
        });
        return "Игра открыта в виртуалке";
    }

    static /* synthetic */ void lambda$openGame$0() {
        try {
            StartupNotices.show(host());
            launch(GAME);
        } catch (Exception e) {
            throw new RuntimeException(e);
        }
    }

    static void requireNonRootCompatibility(Context context) throws IOException {
        ActivityManager activityManager = (ActivityManager) context.getSystemService("activity");
        ConfigurationInfo deviceConfigurationInfo = activityManager == null ? null : activityManager.getDeviceConfigurationInfo();
        String strProblem = NonRootCompatibility.problem(Build.VERSION.SDK_INT, Process.is64Bit(), Build.SUPPORTED_64_BIT_ABIS, deviceConfigurationInfo == null ? 0 : deviceConfigurationInfo.reqGlEsVersion);
        if (strProblem != null) {
            throw new IOException(strProblem);
        }
    }

    public static String start(Activity activity, boolean z, GameBuild gameBuild) throws Exception {
        Context contextHost = host();
        if (!new KeyAccess(contextHost).hasAccess()) {
            throw new IOException("Сначала введи ключ доступа");
        }
        requireNonRootCompatibility(contextHost);
        PackageInfo packageInfoPrepare = GameReadiness.prepare(gameBuild);
        MicroGSupport.ensureReady();
        if (!gameBuild.matches(packageInfoPrepare.versionName, Build.VERSION.SDK_INT >= 28 ? packageInfoPrepare.getLongVersionCode() : packageInfoPrepare.versionCode)) {
            throw new IOException("Выбрана Oxide " + gameBuild.version + ", в виртуалке установлена " + packageInfoPrepare.versionName + ". Выбери соответствующую версию.");
        }
        if (z) {
            new VipAccess(contextHost).prepare();
        }
        Properties properties = new Properties();
        properties.setProperty("enabled", "true");
        properties.setProperty("game_build", gameBuild.id);
        properties.setProperty("vip", Boolean.toString(z));
        properties.setProperty(NotificationCompat.CATEGORY_STATUS, "Ожидание запуска игры");
        save(contextHost, properties);
        Log.i("DofamineNonRoot", "Non Root launch requested");
        StartupTrace.mark(contextHost, "launch_requested");
        call(core(), "stopPackage", new Class[]{String.class, Integer.TYPE}, GAME, 0);
        preservePendingCrashReports();
        onMain(new Runnable() { // from class: com.dofamine.oxide.UnifiedBridge$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                UnifiedBridge.lambda$start$0();
            }
        });
        return "Игра запущена с софтом в Non Root";
    }

    static /* synthetic */ void lambda$start$0() {
        try {
            StartupNotices.show(host());
            launch(GAME);
        } catch (Exception e) {
            throw new RuntimeException(e);
        }
    }

    public static String stop() throws Exception {
        Context contextHost = host();
        Properties properties = read(contextHost);
        properties.setProperty("enabled", "false");
        properties.setProperty(NotificationCompat.CATEGORY_STATUS, "Остановлено");
        save(contextHost, properties);
        File file = new File(directory(contextHost), "stop");
        if (file.exists() || file.createNewFile()) {
            return "Софт остановлен";
        }
        throw new IOException("Не удалось остановить софт");
    }

    public static String resetDeviceId() throws Exception {
        GameReadiness.prepare();
        stop();
        call(core(), "stopPackage", new Class[]{String.class, Integer.TYPE}, GAME, 0);
        VirtualDeviceId.rotate(0);
        return "Android ID виртуальной Oxide изменён. Настоящий ID телефона и игровые данные сохранены. Блокировка аккаунта этой операцией не снимается.";
    }

    public static String google() throws Exception {
        return MicroGSupport.start();
    }

    public static String line() throws Exception {
        final String str = "jp.naver.line.android";
        if (!installed("jp.naver.line.android")) {
            if (!InstalledApps.available("jp.naver.line.android")) {
                throw new IOException("LINE не установлен на телефоне. Сначала установи LINE и повтори вход.");
            }
            InstalledApps.importPackage("jp.naver.line.android");
        }
        onMain(new Runnable() { // from class: com.dofamine.oxide.UnifiedBridge$$ExternalSyntheticLambda3
            @Override // java.lang.Runnable
            public final void run() {
                UnifiedBridge.lambda$line$0(str);
            }
        });
        return "Открыт LINE внутри виртуалки. Войди в аккаунт в приложении LINE.";
    }

    static /* synthetic */ void lambda$line$0(String str) {
        try {
            launch(str);
        } catch (Exception e) {
            throw new RuntimeException(e);
        }
    }

    public static String discord() throws Exception {
        final String str = "com.discord";
        if (!installed("com.discord")) {
            if (!InstalledApps.available("com.discord")) {
                throw new IOException("Discord не установлен на телефоне. Сначала установи Discord и повтори вход.");
            }
            InstalledApps.importPackage("com.discord");
        }
        onMain(new Runnable() { // from class: com.dofamine.oxide.UnifiedBridge$$ExternalSyntheticLambda2
            @Override // java.lang.Runnable
            public final void run() {
                UnifiedBridge.lambda$discord$0(str);
            }
        });
        return "Открыт Discord внутри виртуалки. Войди в аккаунт в приложении Discord.";
    }

    static /* synthetic */ void lambda$discord$0(String str) {
        try {
            launch(str);
        } catch (Exception e) {
            throw new RuntimeException(e);
        }
    }

    public static String diagnostics() {
        try {
            return gameStatus() + ShellUtils.COMMAND_LINE_END + read(host()).getProperty(NotificationCompat.CATEGORY_STATUS, "Софт не запущен") + ShellUtils.COMMAND_LINE_END + RuntimeDiagnostics.collect();
        } catch (Exception e) {
            return e.toString();
        }
    }

    public static void attach(Activity activity) {
        if (activity.getClass().getName().equals("org.microg.gms.auth.signin.AuthSignInActivity")) {
            try {
                Field declaredField = Activity.class.getDeclaredField("mToken");
                declaredField.setAccessible(true);
                Log.d("BBLoginCaller", "framework=" + activity.getCallingActivity() + " virtual=" + call(Class.forName("top.niunaijun.blackbox.BlackBoxCore").getMethod("getBActivityManager", new Class[0]).invoke(null, new Object[0]), "getCallingActivity", new Class[]{IBinder.class, Integer.TYPE}, declaredField.get(activity), 0));
            } catch (Exception e) {
                Log.w("BBLoginCaller", "Cannot query caller", e);
            }
        }
        MicroGWebLogin.attach(activity);
        NonRootRuntime.attach(activity);
    }

    public static void pause(Activity activity) {
        NonRootRuntime.pause(activity);
    }

    public static void recordCrash(Thread thread, Throwable th) {
        try {
            StartupTrace.recordCrash(host(), thread, th);
        } catch (Throwable th2) {
        }
    }
}
