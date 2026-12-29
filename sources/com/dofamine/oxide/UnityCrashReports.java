package com.dofamine.oxide;

import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;

/* JADX INFO: loaded from: classes3.dex */
final class UnityCrashReports {
    UnityCrashReports() {
    }

    static int quarantine(File file) throws IOException {
        if (!file.exists()) {
            return 0;
        }
        File[] fileArrListFiles = file.listFiles();
        if (fileArrListFiles == null) {
            throw new IOException("Не удалось прочитать отчёты Unity");
        }
        String str = file.getCanonicalPath() + File.separator;
        int i = 0;
        for (File file2 : fileArrListFiles) {
            if (file2.isDirectory()) {
                File file3 = new File(file2, "PerformanceReporting/active_report");
                if (file3.isFile() && file3.getCanonicalPath().startsWith(str)) {
                    FileInputStream fileInputStream = new FileInputStream(file3);
                    try {
                        if (fileInputStream.read() != 85 || fileInputStream.read() != 78 || fileInputStream.read() != 67) {
                            fileInputStream.close();
                        } else {
                            fileInputStream.close();
                            File fileCreateTempFile = File.createTempFile("native-report-", ".backup", file3.getParentFile());
                            if (!fileCreateTempFile.delete() || !file3.renameTo(fileCreateTempFile)) {
                                throw new IOException("Не удалось сохранить предыдущий отчёт о сбое Unity");
                            }
                            i++;
                        }
                    } catch (Throwable th) {
                        try {
                            fileInputStream.close();
                        } catch (Throwable th2) {
                            th.addSuppressed(th2);
                        }
                        throw th;
                    }
                }
            }
        }
        return i;
    }
}
