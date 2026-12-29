package com.dofamine.oxide;

import android.app.ActivityManager;
import android.app.ApplicationExitInfo;
import android.content.Context;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageInfo;
import android.net.ConnectivityManager;
import android.net.Network;
import android.net.NetworkCapabilities;
import android.os.Build;
import android.os.Process;
import android.system.Os;
import android.system.OsConstants;
import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.text.SimpleDateFormat;
import java.util.Arrays;
import java.util.Date;
import java.util.Locale;
import top.niunaijun.blackbox.core.GmsCore;
import top.niunaijun.blackbox.utils.ShellUtils;

/* JADX INFO: loaded from: classes3.dex */
final class RuntimeDiagnostics {
    RuntimeDiagnostics() {
    }

    /* JADX WARN: Unreachable blocks removed: 2, instructions: 3 */
    static String collect() throws Exception {
        Object obj;
        String[] strArr;
        int i;
        int i2;
        String str;
        Context contextHost = UnifiedBridge.host();
        StringBuilder sb = new StringBuilder();
        int i3 = 0;
        try {
            PackageInfo packageInfo = contextHost.getPackageManager().getPackageInfo(contextHost.getPackageName(), 0);
            sb.append("Dofamine ").append(packageInfo.versionName).append(" (code ").append(GameReadiness.code(packageInfo)).append(")\n");
        } catch (Exception e) {
        }
        sb.append(Build.MANUFACTURER).append(" ").append(Build.MODEL).append("\nAndroid ").append(Build.VERSION.RELEASE).append(" / API ").append(Build.VERSION.SDK_INT).append("\nВиртуалка: ").append(Process.is64Bit() ? "64 бит" : "32 бита").append("\nABI телефона: ").append(Arrays.toString(Build.SUPPORTED_ABIS));
        sb.append("\nСтраница памяти: ").append(Os.sysconf(OsConstants._SC_PAGESIZE)).append(" байт");
        long j = 1024;
        sb.append("\nСвободно: ").append((contextHost.getFilesDir().getUsableSpace() / 1024) / 1024).append(" МБ");
        try {
            ActivityManager activityManager = (ActivityManager) contextHost.getSystemService("activity");
            ActivityManager.MemoryInfo memoryInfo = new ActivityManager.MemoryInfo();
            activityManager.getMemoryInfo(memoryInfo);
            sb.append("\nRAM свободно: ").append((memoryInfo.availMem / 1024) / 1024).append(" МБ / ").append((memoryInfo.totalMem / 1024) / 1024).append(" МБ; lowMemory=").append(memoryInfo.lowMemory);
        } catch (RuntimeException e2) {
        }
        sb.append(StartupTrace.report(contextHost));
        try {
            ConnectivityManager connectivityManager = (ConnectivityManager) contextHost.getSystemService("connectivity");
            Network activeNetwork = connectivityManager.getActiveNetwork();
            NetworkCapabilities networkCapabilities = activeNetwork == null ? null : connectivityManager.getNetworkCapabilities(activeNetwork);
            sb.append("\nСеть: ").append(activeNetwork != null ? "доступна" : "не найдена");
            if (networkCapabilities != null) {
                sb.append("; интернет проверен: ").append(networkCapabilities.hasCapability(16)).append("; VPN: ").append(networkCapabilities.hasTransport(4));
            }
        } catch (Exception e3) {
            sb.append("\nПроверка сети: ").append(e3.getClass().getSimpleName());
        }
        Object objInvoke = Class.forName("top.niunaijun.blackbox.BlackBoxCore").getMethod("getBPackageManager", new Class[0]).invoke(null, new Object[0]);
        String[] strArr2 = {"com.catsbit.oxidesurvivalisland", "jp.naver.line.android", "com.discord", "com.vkontakte.android", GmsCore.GMS_PKG, GmsCore.VENDING_PKG};
        int i4 = 0;
        while (i4 < 6) {
            String str2 = strArr2[i4];
            long j2 = j;
            try {
                PackageInfo packageInfo2 = (PackageInfo) UnifiedBridge.call(objInvoke, "getPackageInfo", new Class[]{String.class, Integer.TYPE, Integer.TYPE}, str2, Integer.valueOf(i3), Integer.valueOf(i3));
                sb.append("\n\n").append(str2).append(": ");
                if (packageInfo2 == null) {
                    sb.append("не импортировано");
                    obj = objInvoke;
                    strArr = strArr2;
                    i = i4;
                } else {
                    sb.append(packageInfo2.versionName).append(" (").append(packageInfo2.versionCode).append(")");
                    ApplicationInfo applicationInfo = packageInfo2.applicationInfo;
                    if (applicationInfo == null) {
                        obj = objInvoke;
                        strArr = strArr2;
                        i = i4;
                        i2 = 0;
                    } else {
                        i2 = (applicationInfo.sourceDir == null || !new File(applicationInfo.sourceDir).isFile()) ? 1 : i3;
                        if (applicationInfo.splitSourceDirs != null) {
                            String[] strArr3 = applicationInfo.splitSourceDirs;
                            int length = strArr3.length;
                            while (i3 < length) {
                                int i5 = i3;
                                obj = objInvoke;
                                try {
                                    File file = new File(strArr3[i5]);
                                    StringBuilder sbAppend = sb.append("\n  ").append(file.getName()).append(": ");
                                    if (file.isFile()) {
                                        strArr = strArr2;
                                        i = i4;
                                        try {
                                            str = (file.length() / j2) + " КБ";
                                        } catch (Exception e4) {
                                            e = e4;
                                            sb.append("\nОшибка чтения пакета: ").append(e.getClass().getSimpleName());
                                            i4 = i + 1;
                                            j = j2;
                                            objInvoke = obj;
                                            strArr2 = strArr;
                                            i3 = 0;
                                        }
                                    } else {
                                        strArr = strArr2;
                                        i = i4;
                                        str = "нет файла";
                                    }
                                    sbAppend.append(str);
                                    if (!file.isFile()) {
                                        i2++;
                                    }
                                    i3 = i5 + 1;
                                    objInvoke = obj;
                                    strArr2 = strArr;
                                    i4 = i;
                                } catch (Exception e5) {
                                    e = e5;
                                    strArr = strArr2;
                                    i = i4;
                                    sb.append("\nОшибка чтения пакета: ").append(e.getClass().getSimpleName());
                                    i4 = i + 1;
                                    j = j2;
                                    objInvoke = obj;
                                    strArr2 = strArr;
                                    i3 = 0;
                                }
                            }
                        }
                        obj = objInvoke;
                        strArr = strArr2;
                        i = i4;
                    }
                    if (i2 > 0) {
                        sb.append("\nНеполный импорт: отсутствует файлов ").append(i2);
                    }
                    if ("com.catsbit.oxidesurvivalisland".equals(str2)) {
                        try {
                            PackageInfo packageInfo3 = contextHost.getPackageManager().getPackageInfo(str2, 0);
                            int length2 = packageInfo3.applicationInfo.splitSourceDirs == null ? 0 : packageInfo3.applicationInfo.splitSourceDirs.length;
                            int length3 = (applicationInfo == null || applicationInfo.splitSourceDirs == null) ? 0 : applicationInfo.splitSourceDirs.length;
                            if (packageInfo3.versionCode == packageInfo2.versionCode && length2 > length3) {
                                sb.append("\nНа телефоне больше файлов Oxide. Нажми «Запустить софт» для автоматического восстановления.");
                            }
                        } catch (Exception e6) {
                        }
                    }
                }
            } catch (Exception e7) {
                e = e7;
                obj = objInvoke;
            }
            i4 = i + 1;
            j = j2;
            objInvoke = obj;
            strArr2 = strArr;
            i3 = 0;
        }
        long j3 = j;
        if (Build.VERSION.SDK_INT >= 30) {
            sb.append("\n\nПоследние завершения процессов виртуалки:");
            try {
                try {
                    boolean z = false;
                    for (ApplicationExitInfo applicationExitInfo : ((ActivityManager) contextHost.getSystemService("activity")).getHistoricalProcessExitReasons(contextHost.getPackageName(), 0, 8)) {
                        sb.append(ShellUtils.COMMAND_LINE_END).append(applicationExitInfo.getProcessName()).append(" · PID ").append(applicationExitInfo.getPid()).append(" · ").append(exitReason(applicationExitInfo.getReason())).append(" (").append(applicationExitInfo.getReason()).append(") · status ").append(applicationExitInfo.getStatus()).append(" · ").append(new SimpleDateFormat("dd.MM HH:mm:ss", Locale.ROOT).format(new Date(applicationExitInfo.getTimestamp())));
                        sb.append(" · PSS ").append(applicationExitInfo.getPss() / j3).append(" МБ / RSS ").append(applicationExitInfo.getRss() / j3).append(" МБ");
                        if (applicationExitInfo.getDescription() != null) {
                            sb.append(" · ").append(applicationExitInfo.getDescription().substring(0, Math.min(400, applicationExitInfo.getDescription().length())));
                        }
                        if (applicationExitInfo.getReason() == 13 && applicationExitInfo.getDescription() != null && applicationExitInfo.getDescription().contains("MemoryLimiter:AnonSwap")) {
                            sb.append(" · превышен лимит памяти Android");
                        }
                        if (!z && Build.VERSION.SDK_INT >= 31 && applicationExitInfo.getReason() == 5) {
                            try {
                                InputStream traceInputStream = applicationExitInfo.getTraceInputStream();
                                try {
                                    sb.append(ShellUtils.COMMAND_LINE_END).append(NativeCrashSummary.read(traceInputStream));
                                    if (traceInputStream != null) {
                                        traceInputStream.close();
                                    }
                                } catch (Throwable th) {
                                    if (traceInputStream != null) {
                                        try {
                                            traceInputStream.close();
                                        } catch (Throwable th2) {
                                            th.addSuppressed(th2);
                                        }
                                    }
                                    throw th;
                                }
                            } catch (IOException | RuntimeException e8) {
                                sb.append("\nNative stack недоступен: ").append(e8.getClass().getSimpleName());
                            }
                            z = true;
                        }
                    }
                } catch (RuntimeException e9) {
                    e = e9;
                    sb.append("\nСистемная история недоступна: ").append(e.getClass().getSimpleName());
                }
            } catch (LinkageError e10) {
                e = e10;
                sb.append("\nСистемная история недоступна: ").append(e.getClass().getSimpleName());
            }
        }
        sb.append("\n\nВстроенные Google-сервисы: ").append(MicroGSupport.ready() ? "готовы" : "требуют подготовки перед запуском");
        sb.append("\n\nПри белом значке проверь сеть и полноту импорта. Данные и аккаунты не очищены.");
        sb.append(ShellUtils.COMMAND_LINE_END).append(WebViewBootstrap.diagnostics());
        return sb.toString();
    }

    private static String exitReason(int i) {
        switch (i) {
            case 1:
                return "Процесс завершил себя";
            case 2:
                return "Завершено сигналом";
            case 3:
                return "Завершено системой: нехватка RAM";
            case 4:
                return "Java crash";
            case 5:
                return "Native crash";
            case 6:
                return "ANR — приложение не отвечает";
            case 7:
                return "Ошибка инициализации процесса";
            case 8:
            case 9:
            case 11:
            default:
                return "Системная причина";
            case 10:
                return "Остановлено пользователем или менеджером приложений";
            case 12:
                return "Завершилась зависимость процесса";
        }
    }
}
