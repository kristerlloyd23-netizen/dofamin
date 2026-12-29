package com.dofamine.oxide;

import top.niunaijun.blackbox.utils.ShellUtils;

/* JADX INFO: loaded from: classes3.dex */
final class JavaCrashSummary {
    JavaCrashSummary() {
    }

    static String format(String str, String str2, Throwable th) {
        StringBuilder sb = new StringBuilder();
        append(sb, "Java crash · поток " + str + " · этап " + str2 + ShellUtils.COMMAND_LINE_END);
        Throwable[] thArr = new Throwable[5];
        int i = 0;
        while (th != null && i < 5) {
            for (int i2 = 0; i2 < i; i2++) {
                if (thArr[i2] == th) {
                    append(sb, "[повторная причина]\n");
                    return sb.toString();
                }
            }
            int i3 = i + 1;
            thArr[i] = th;
            append(sb, (i3 == 1 ? "" : "Caused by: ") + th.getClass().getName() + ": " + String.valueOf(th.getMessage()) + ShellUtils.COMMAND_LINE_END);
            StackTraceElement[] stackTrace = th.getStackTrace();
            for (int i4 = 0; i4 < Math.min(24, stackTrace.length); i4++) {
                append(sb, "  at " + stackTrace[i4] + ShellUtils.COMMAND_LINE_END);
            }
            if (stackTrace.length > 24) {
                append(sb, "  [... стек сокращён]\n");
            }
            th = th.getCause();
            i = i3;
        }
        if (th != null) {
            append(sb, "[цепочка причин сокращена]\n");
        }
        return sb.toString();
    }

    private static void append(StringBuilder sb, String str) {
        int length = 12000 - sb.length();
        if (length > 0) {
            sb.append((CharSequence) str, 0, Math.min(length, str.length()));
        }
    }
}
