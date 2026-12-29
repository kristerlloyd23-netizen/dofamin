package com.dofamine.oxide;

import android.content.Context;
import android.content.Intent;
import android.content.pm.PackageInfo;
import android.os.Process;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.lang.ref.WeakReference;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.security.MessageDigest;
import java.util.Arrays;
import java.util.zip.ZipEntry;
import java.util.zip.ZipFile;

/* JADX INFO: loaded from: classes3.dex */
final class KeyAccess {
    static final String CHANNEL = "https://t.me/fyxod_cpp";
    static final String KEY = "@fyxod_cpp";
    static final String RECEIPT = "DofamineAccess 1\n0085fd0bfc0204e3c266961d328d710a2d7371370829882059a1821ac54c5056\n";
    private static WeakReference localActivity;
    private static Context localContext;
    private static volatile int localGeneration;
    private static volatile boolean localRevoked;
    private final Context context;
    private final File file;

    static int generation() {
        return localGeneration;
    }

    private File inputFile() {
        return new File(this.context.getFilesDir(), "local-key-fyxod-v1");
    }

    private boolean inputMatches() {
        try {
            File fileInputFile = inputFile();
            Path path = fileInputFile.toPath();
            if (!Files.isSymbolicLink(path) && fileInputFile.isFile() && fileInputFile.length() == 10) {
                return matches(new String(Files.readAllBytes(path), StandardCharsets.UTF_8));
            }
            return false;
        } catch (Exception e) {
            return false;
        }
    }

    static boolean isCurrentRevocation(int i) {
        if (i == localGeneration) {
            return localRevoked;
        }
        return false;
    }

    static boolean matches(String str) {
        return KEY.equals(str);
    }

    private void revokeSignals() {
        signalDirectory("virtual-runtime");
        signalDirectory("unified-nonroot");
        try {
            this.context.getSharedPreferences("fyxod_local_vip_v1", 0).edit().putBoolean("active", false).commit();
        } catch (Exception e) {
        }
        try {
            Context context = this.context;
            context.stopService(new Intent(context, (Class<?>) OverlayService.class));
            context.stopService(new Intent(context, (Class<?>) ScreenRecordService.class));
        } catch (Exception e2) {
        }
        try {
            WeakReference weakReference = localActivity;
            if (weakReference != null) {
                Object obj = weakReference.get();
                if (obj instanceof MainActivity) {
                    ((MainActivity) obj).requestLocalStop(localGeneration);
                }
            }
        } catch (Exception e3) {
        }
    }

    static boolean runtimeAllowed() {
        Context context = localContext;
        if (context != null) {
            return new KeyAccess(context).hasAccess();
        }
        return false;
    }

    private void saveInput(String str) throws IOException {
        save(inputFile(), str.getBytes(StandardCharsets.UTF_8));
    }

    private void signalDirectory(String str) {
        try {
            File file = new File(this.context.getFilesDir(), str);
            if (file.isDirectory()) {
                new File(file, "stop").createNewFile();
            }
        } catch (Exception e) {
        }
    }

    boolean activate(String str) throws IOException {
        synchronized (KeyAccess.class) {
            try {
                localGeneration++;
                localRevoked = true;
                if (matches(str)) {
                    saveInput(str);
                    save(this.file, RECEIPT.getBytes(StandardCharsets.US_ASCII));
                    localRevoked = false;
                    return true;
                }
                save(this.file, new byte[0]);
                saveInput("");
                revokeSignals();
                return false;
            } catch (Throwable th) {
                revokeSignals();
                throw th;
            }
        }
    }

    KeyAccess(Context context) {
        this.context = context.getApplicationContext();
        this.file = new File(context.getFilesDir(), "access-fyxod-v1");
        localContext = this.context;
        if (context instanceof MainActivity) {
            localActivity = new WeakReference(context);
        }
    }

    File file() {
        return this.file;
    }

    private static String hex(byte[] bArr) {
        StringBuilder sb = new StringBuilder(bArr.length * 2);
        for (byte b : bArr) {
            sb.append("0123456789abcdef".charAt((b >> 4) & 15));
            sb.append("0123456789abcdef".charAt(b & 15));
        }
        return sb.toString();
    }

    private String certificate() {
        try {
            PackageInfo packageInfo = this.context.getPackageManager().getPackageInfo(this.context.getPackageName(), 64);
            if (packageInfo.signatures != null && packageInfo.signatures.length == 1) {
                return hex(MessageDigest.getInstance("SHA-512").digest(packageInfo.signatures[0].toByteArray()));
            }
            return "";
        } catch (Exception e) {
            return "";
        }
    }

    private boolean moduleMatches() {
        if (!Process.is64Bit()) {
            try {
                ZipFile zipFile = new ZipFile(this.context.getApplicationInfo().sourceDir);
                try {
                    ZipEntry entry = zipFile.getEntry("lib/arm64-v8a/libdofamine_exec.so");
                    if (entry != null && entry.getSize() > 0 && entry.getSize() <= 33554432) {
                        InputStream inputStream = zipFile.getInputStream(entry);
                        try {
                            MessageDigest messageDigest = MessageDigest.getInstance("SHA-512");
                            byte[] bArr = new byte[16384];
                            while (true) {
                                int i = inputStream.read(bArr);
                                if (i == -1) {
                                    break;
                                }
                                messageDigest.update(bArr, 0, i);
                                try {
                                    zipFile.close();
                                } catch (Throwable th) {
                                    th.addSuppressed(th);
                                }
                                throw th;
                            }
                            boolean zEquals = "af4f85158fef99d2a7a13fcba95ac35dcda3cd33bc1305e982fc76e93d84544c7333ec3c33a4547de6bb9c7dbf8773d8b443245911452c97c51e0533f24af061".equals(hex(messageDigest.digest()));
                            if (inputStream != null) {
                                inputStream.close();
                            }
                            zipFile.close();
                            return zEquals;
                        } catch (Throwable th2) {
                            if (inputStream != null) {
                                try {
                                    inputStream.close();
                                } catch (Throwable th3) {
                                    th2.addSuppressed(th3);
                                }
                            }
                            throw th2;
                        }
                    }
                    zipFile.close();
                    return false;
                } catch (Throwable th4) {
                    zipFile.close();
                    throw th4;
                }
            } catch (Exception e) {
                return false;
            }
        }
        File file = new File(this.context.getApplicationInfo().nativeLibraryDir, "libdofamine_exec.so");
        if (!file.isFile() || file.length() <= 0 || file.length() > 33554432) {
            return false;
        }
        try {
            FileInputStream fileInputStream = new FileInputStream(file);
            try {
                MessageDigest messageDigest2 = MessageDigest.getInstance("SHA-512");
                byte[] bArr2 = new byte[16384];
                while (true) {
                    int i2 = fileInputStream.read(bArr2);
                    if (i2 == -1) {
                        boolean zEquals2 = "af4f85158fef99d2a7a13fcba95ac35dcda3cd33bc1305e982fc76e93d84544c7333ec3c33a4547de6bb9c7dbf8773d8b443245911452c97c51e0533f24af061".equals(hex(messageDigest2.digest()));
                        fileInputStream.close();
                        return zEquals2;
                    }
                    messageDigest2.update(bArr2, 0, i2);
                    return false;
                }
            } catch (Throwable th5) {
                try {
                    fileInputStream.close();
                } catch (Throwable th6) {
                    th5.addSuppressed(th6);
                }
                throw th5;
            }
        } catch (Exception e2) {
            return false;
        }
    }

    private boolean trustedBuild() {
        return "428b549823a4f3010218b270db81b8dea32f9115edcf58898a38839826ed3a5ece86fe792c4e0db47aab7c940e3968220bb16dfcca36052070d6e6ab2c482b96".equals(certificate()) && moduleMatches();
    }

    boolean hasAccess() {
        if (localRevoked || !inputMatches()) {
            return false;
        }
        byte[] bytes = RECEIPT.getBytes(StandardCharsets.US_ASCII);
        try {
            return !Files.isSymbolicLink(this.file.toPath()) && this.file.isFile() && this.file.length() == ((long) bytes.length) && Arrays.equals(Files.readAllBytes(this.file.toPath()), bytes);
        } catch (IOException | RuntimeException e) {
            return false;
        }
    }

    synchronized boolean openChannelOnce(Runnable runnable) throws IOException {
        if (!hasAccess()) {
            return false;
        }
        File file = new File(this.file.getParentFile(), "channel-opened-fyxod-v1");
        if (!Files.isSymbolicLink(file.toPath()) && file.isFile() && file.length() == 1) {
            return false;
        }
        save(file, new byte[]{1});
        try {
            runnable.run();
            return true;
        } catch (RuntimeException e) {
            file.delete();
            throw e;
        }
    }

    private static void save(File file, byte[] bArr) throws IOException {
        File fileCreateTempFile = File.createTempFile("access-", ".tmp", file.getParentFile());
        try {
            if (!fileCreateTempFile.setReadable(false, false) || !fileCreateTempFile.setWritable(false, false) || !fileCreateTempFile.setReadable(true, true) || !fileCreateTempFile.setWritable(true, true)) {
                throw new IOException("Cannot protect license");
            }
            FileOutputStream fileOutputStream = new FileOutputStream(fileCreateTempFile);
            try {
                fileOutputStream.write(bArr);
                fileOutputStream.getFD().sync();
                fileOutputStream.close();
                if (!fileCreateTempFile.renameTo(file)) {
                    throw new IOException("Cannot save license");
                }
                fileCreateTempFile.delete();
            } catch (Throwable th) {
                try {
                    fileOutputStream.close();
                } catch (Throwable th2) {
                    th.addSuppressed(th2);
                }
            }
        } catch (Throwable th3) {
            fileCreateTempFile.delete();
            throw th3;
        }
    }
}
