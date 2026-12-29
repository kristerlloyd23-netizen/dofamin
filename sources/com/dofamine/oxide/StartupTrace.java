package com.dofamine.oxide;

import android.content.Context;
import android.os.Process;
import android.os.SystemClock;
import android.util.AtomicFile;
import android.util.Log;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.FilenameFilter;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.text.SimpleDateFormat;
import java.util.Arrays;
import java.util.Comparator;
import java.util.Date;
import java.util.Locale;
import java.util.Properties;
import java.util.concurrent.atomic.AtomicBoolean;
import top.niunaijun.blackbox.utils.ShellUtils;

/* JADX INFO: loaded from: classes3.dex */
final class StartupTrace {
    private static boolean installed;
    private static String stage = "not_started";
    private static final AtomicBoolean firstCrash = new AtomicBoolean();

    StartupTrace() {
    }

    static synchronized void mark(Context context, String str) {
        stage = str;
        try {
            File file = new File(UnifiedBridge.directory(context), "startup");
            if (!file.isDirectory() && !file.mkdirs()) {
                return;
            }
            Properties properties = new Properties();
            properties.setProperty("stage", str);
            properties.setProperty("pid", Integer.toString(Process.myPid()));
            properties.setProperty("time", Long.toString(System.currentTimeMillis()));
            properties.setProperty("uptime", Long.toString(SystemClock.elapsedRealtime()));
            AtomicFile atomicFile = new AtomicFile(new File(file, "process-" + Process.myPid() + ".properties"));
            FileOutputStream fileOutputStreamStartWrite = atomicFile.startWrite();
            try {
                properties.store(fileOutputStreamStartWrite, "Non Root startup; local diagnostics only");
                atomicFile.finishWrite(fileOutputStreamStartWrite);
            } catch (IOException e) {
                atomicFile.failWrite(fileOutputStreamStartWrite);
            }
            File[] fileArrListFiles = file.listFiles(new FilenameFilter() { // from class: com.dofamine.oxide.StartupTrace$$ExternalSyntheticLambda0
                @Override // java.io.FilenameFilter
                public final boolean accept(File file2, String str2) {
                    return str2.endsWith(".properties");
                }
            });
            if (fileArrListFiles != null) {
                if (fileArrListFiles.length > 12) {
                    Arrays.sort(fileArrListFiles, Comparator.comparingLong(new StartupTrace$$ExternalSyntheticLambda1()).reversed());
                    for (int i = 12; i < fileArrListFiles.length; i++) {
                        new File(file, fileArrListFiles[i].getName().replace("process-", "java-").replace(".properties", ".txt")).delete();
                        fileArrListFiles[i].delete();
                    }
                }
            }
        } catch (Exception e2) {
            Log.w("DofamineStartup", "Cannot persist startup phase", e2);
        }
        Log.i("DofamineStartup", str);
    }

    static synchronized void install(final Context context) {
        if (installed) {
            return;
        }
        installed = true;
        final Thread.UncaughtExceptionHandler defaultUncaughtExceptionHandler = Thread.getDefaultUncaughtExceptionHandler();
        Thread.setDefaultUncaughtExceptionHandler(new Thread.UncaughtExceptionHandler() { // from class: com.dofamine.oxide.StartupTrace$$ExternalSyntheticLambda3
            @Override // java.lang.Thread.UncaughtExceptionHandler
            public final void uncaughtException(Thread thread, Throwable th) {
                StartupTrace.lambda$install$0(context, defaultUncaughtExceptionHandler, thread, th);
            }
        });
    }

    static /* synthetic */ void lambda$install$0(Context context, Thread.UncaughtExceptionHandler uncaughtExceptionHandler, Thread thread, Throwable th) {
        recordCrash(context, thread, th);
        if (uncaughtExceptionHandler == null) {
            Process.killProcess(Process.myPid());
            System.exit(10);
        } else {
            uncaughtExceptionHandler.uncaughtException(thread, th);
        }
    }

    static synchronized void recordCrash(Context context, Thread thread, Throwable th) {
        if (firstCrash.compareAndSet(false, true)) {
            try {
                String str = stage;
                String str2 = JavaCrashSummary.format(thread == null ? "?" : thread.getName(), str, th);
                File file = new File(UnifiedBridge.directory(context), "startup");
                if (!file.isDirectory() && !file.mkdirs()) {
                    return;
                }
                AtomicFile atomicFile = new AtomicFile(new File(file, "java-" + Process.myPid() + ".txt"));
                FileOutputStream fileOutputStreamStartWrite = atomicFile.startWrite();
                try {
                    fileOutputStreamStartWrite.write(str2.getBytes(StandardCharsets.UTF_8));
                    atomicFile.finishWrite(fileOutputStreamStartWrite);
                } catch (IOException e) {
                    atomicFile.failWrite(fileOutputStreamStartWrite);
                }
                mark(context, "java_crash:" + th.getClass().getSimpleName() + " after " + str);
            } catch (Throwable th2) {
            }
        }
    }

    /* JADX WARN: Code duplicated, block: B:59:0x0127 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:64:0x012f A[SYNTHETIC] */
    static String report(Context context) {
        StringBuilder sb = new StringBuilder("\n\nЭтапы последних запусков Non Root:");
        File file = new File(UnifiedBridge.directory(context), "startup");
        File[] fileArrListFiles = file.listFiles(new FilenameFilter() { // from class: com.dofamine.oxide.StartupTrace$$ExternalSyntheticLambda2
            @Override // java.io.FilenameFilter
            public final boolean accept(File file2, String str) {
                return str.endsWith(".properties");
            }
        });
        if (fileArrListFiles == null || fileArrListFiles.length == 0) {
            return sb.append(" нет записей").toString();
        }
        Arrays.sort(fileArrListFiles, Comparator.comparingLong(new StartupTrace$$ExternalSyntheticLambda1()).reversed());
        int i = 0;
        for (int i2 = 0; i2 < Math.min(6, fileArrListFiles.length); i2++) {
            try {
                FileInputStream fileInputStreamOpenRead = new AtomicFile(fileArrListFiles[i2]).openRead();
                try {
                    Properties properties = new Properties();
                    properties.load(fileInputStreamOpenRead);
                    sb.append("\nPID ").append(properties.getProperty("pid", "?")).append(" · ").append(properties.getProperty("stage", "?")).append(" · ").append(new SimpleDateFormat("dd.MM HH:mm:ss", Locale.ROOT).format(new Date(Long.parseLong(properties.getProperty("time", "0")))));
                    File file2 = new File(file, fileArrListFiles[i2].getName().replace("process-", "java-").replace(".properties", ".txt"));
                    if (i < 2 && file2.isFile() && file2.length() <= 50000) {
                        byte[] bArr = new byte[4096];
                        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
                        FileInputStream fileInputStreamOpenRead2 = new AtomicFile(file2).openRead();
                        while (true) {
                            try {
                                int i3 = fileInputStreamOpenRead2.read(bArr);
                                if (i3 == -1) {
                                    if (fileInputStreamOpenRead2 != null) {
                                        fileInputStreamOpenRead2.close();
                                    }
                                    sb.append(ShellUtils.COMMAND_LINE_END).append(new String(byteArrayOutputStream.toByteArray(), StandardCharsets.UTF_8));
                                    i++;
                                    break;
                                }
                                if (byteArrayOutputStream.size() + i3 > 50000) {
                                    throw new IOException("Java stack size limit");
                                }
                                byteArrayOutputStream.write(bArr, 0, i3);
                            } catch (Throwable th) {
                                if (fileInputStreamOpenRead2 != null) {
                                    try {
                                        fileInputStreamOpenRead2.close();
                                    } catch (Throwable th2) {
                                        th.addSuppressed(th2);
                                    }
                                }
                                throw th;
                            }
                            if (fileInputStreamOpenRead != null) {
                                try {
                                    fileInputStreamOpenRead.close();
                                } catch (Throwable th3) {
                                    th.addSuppressed(th3);
                                }
                            }
                            throw th;
                        }
                    }
                    if (fileInputStreamOpenRead != null) {
                        fileInputStreamOpenRead.close();
                    }
                } catch (Throwable th4) {
                    if (fileInputStreamOpenRead != null) {
                        fileInputStreamOpenRead.close();
                    }
                    throw th4;
                }
            } catch (Exception e) {
            }
        }
        return sb.toString();
    }
}
