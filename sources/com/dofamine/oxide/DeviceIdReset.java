package com.dofamine.oxide;

import android.content.Context;
import android.os.Process;
import android.system.Os;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.security.SecureRandom;
import java.util.Locale;
import java.util.UUID;

/* JADX INFO: loaded from: classes3.dex */
final class DeviceIdReset {

    interface Root {
        String execute(String str) throws Exception;
    }

    DeviceIdReset() {
    }

    private static String q(String str) {
        return "'" + str.replace("'", "'\\''") + "'";
    }

    private static String randomId() {
        byte[] bArr = new byte[8];
        new SecureRandom().nextBytes(bArr);
        StringBuilder sb = new StringBuilder(16);
        for (int i = 0; i < 8; i++) {
            byte b = bArr[i];
            sb.append("0123456789abcdef".charAt((b >>> 4) & 15));
            sb.append("0123456789abcdef".charAt(b & 15));
        }
        return sb.toString();
    }

    static String physical(Context context, Root root) throws Exception {
        int iMyUid = Process.myUid() / 100000;
        File file = new File(context.getCacheDir(), "ssaid-" + UUID.randomUUID());
        if (!file.mkdir()) {
            throw new IOException("Не удалось создать приватный каталог смены ID");
        }
        Os.chmod(file.getAbsolutePath(), 448);
        File file2 = new File(file, "original.abx");
        File file3 = new File(file, "original.xml");
        File file4 = new File(file, "updated.xml");
        int i = 0;
        try {
            File[] fileArr = {file2, file3, file4};
            for (int i2 = 0; i2 < 3; i2++) {
                File file5 = fileArr[i2];
                if (!file5.createNewFile()) {
                    throw new IOException("Каталог занят");
                }
                Os.chmod(file5.getAbsolutePath(), 384);
            }
            String str = "/data/system/users/" + iMyUid + "/settings_ssaid.xml";
            String lowerCase = null;
            for (String str2 : root.execute("set -eu; [ \"$(id -u)\" = 0 ]; command -v abx2xml >/dev/null; command -v xml2abx >/dev/null; command -v restorecon >/dev/null; f=" + q(str) + "; [ -f \"$f\" ] && [ ! -L \"$f\" ]; cat \"$f\" > " + q(file2.getAbsolutePath()) + "; abx2xml " + q(file2.getAbsolutePath()) + " " + q(file3.getAbsolutePath()) + "; sha256sum " + q(file2.getAbsolutePath())).split("\\r?\\n")) {
                String str3 = str2.trim().split("\\s+")[0];
                if (str3.matches("[0-9a-fA-F]{64}")) {
                    lowerCase = str3.toLowerCase(Locale.ROOT);
                }
            }
            if (lowerCase == null) {
                throw new IOException("Не удалось проверить снимок SSAID");
            }
            if (file3.length() > 4194304) {
                throw new IOException("Файл SSAID слишком большой");
            }
            String strChange = SsaidXml.change(new String(Files.readAllBytes(file3.toPath()), StandardCharsets.UTF_8), randomId());
            FileOutputStream fileOutputStream = new FileOutputStream(file4);
            try {
                fileOutputStream.write(strChange.getBytes(StandardCharsets.UTF_8));
                fileOutputStream.getFD().sync();
                fileOutputStream.close();
                String string = UUID.randomUUID().toString();
                root.execute("set -eu; [ \"$(id -u)\" = 0 ]; f=" + q(str) + "; b=" + q(str + ".dofamine-backup-" + string) + "; t=" + q(str + ".dofamine-" + string + ".tmp") + "; [ -f \"$f\" ] && [ ! -L \"$f\" ]; [ ! -e \"$b\" ] && [ ! -L \"$b\" ]; [ ! -e \"$t\" ] && [ ! -L \"$t\" ]; actual=$(sha256sum \"$f\"); actual=${actual%% *}; [ \"$actual\" = " + q(lowerCase) + " ] || { echo 'SSAID changed concurrently; retry'; exit 1; }; trap 'rm -f \"$t\"' EXIT; cp -p \"$f\" \"$b\"; xml2abx " + q(file4.getAbsolutePath()) + " \"$t\"; [ -s \"$t\" ]; chown 1000:1000 \"$t\"; chmod 600 \"$t\"; am force-stop --user " + iMyUid + " com.catsbit.oxidesurvivalisland; mv \"$t\" \"$f\"; if ! restorecon \"$f\"; then cp -p \"$b\" \"$f\"; restorecon \"$f\"; exit 1; fi; echo 'Oxide Android ID changed; backup saved'");
                File[] fileArr2 = {file2, file3, file4};
                while (i < 3) {
                    fileArr2[i].delete();
                    i++;
                }
                file.delete();
                return "Android ID Oxide изменён. Резервная копия сохранена. Может потребоваться перезагрузка телефона. Блокировка аккаунта этой операцией не снимается.";
            } catch (Throwable th) {
                try {
                    fileOutputStream.close();
                } catch (Throwable th2) {
                    th.addSuppressed(th2);
                }
                throw th;
            }
        } catch (Throwable th3) {
            File[] fileArr3 = {file2, file3, file4};
            while (i < 3) {
                fileArr3[i].delete();
                i++;
            }
            file.delete();
            throw th3;
        }
    }
}
