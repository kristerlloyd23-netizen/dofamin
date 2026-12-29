package com.dofamine.oxide;

import android.content.Context;
import android.provider.Settings;
import java.io.File;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.security.MessageDigest;
import java.util.Locale;
import kotlin.UByte;
import top.niunaijun.blackbox.utils.ShellUtils;

/* JADX INFO: loaded from: classes3.dex */
final class StableDeviceIdentity {
    StableDeviceIdentity() {
    }

    private static File file(Context context) {
        return new File(context.getFilesDir(), "license-device-v2");
    }

    static synchronized void initialize(Context context) throws IOException {
        try {
            String string = Settings.Secure.getString(context.getContentResolver(), "android_id");
            if (string == null || !string.matches("[a-fA-F0-9]{1,16}") || string.matches("0+")) {
                throw new IOException("Android не предоставил постоянный ID устройства.");
            }
            byte[] bArrDigest = MessageDigest.getInstance("SHA-256").digest(("DofamineLicenseDevice 2\n" + context.getPackageName() + ShellUtils.COMMAND_LINE_END + String.format(Locale.ROOT, "%016x", Long.valueOf(Long.parseUnsignedLong(string, 16))) + ShellUtils.COMMAND_LINE_END).getBytes(StandardCharsets.US_ASCII));
            StringBuilder sb = new StringBuilder("D2_");
            for (byte b : bArrDigest) {
                sb.append(String.format(Locale.ROOT, "%02x", Integer.valueOf(b & UByte.MAX_VALUE)));
            }
            File file = file(context);
            if (file.isFile() && !Files.isSymbolicLink(file.toPath()) && file.length() == 67 && sb.toString().equals(read(context))) {
                return;
            }
            VipAccess.atomic(file, sb.toString().getBytes(StandardCharsets.US_ASCII));
        } catch (IOException e) {
            throw e;
        } catch (Exception e2) {
            throw new IOException("Не удалось определить постоянный ID устройства.", e2);
        }
    }

    static String read(Context context) throws IOException {
        File file = file(context);
        if (!file.isFile() || file.length() != 67 || Files.isSymbolicLink(file.toPath())) {
            throw new IOException("Откройте главный экран приложения для настройки привязки устройства.");
        }
        String str = new String(Files.readAllBytes(file.toPath()), StandardCharsets.US_ASCII);
        if (str.matches("D2_[a-f0-9]{64}")) {
            return str;
        }
        throw new IOException("Повреждена привязка устройства. Откройте главный экран приложения.");
    }
}
