package com.dofamine.oxide;

import android.app.Application;
import android.content.pm.PackageInfo;
import android.os.Build;
import android.util.Log;
import android.webkit.WebView;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.util.Locale;
import kotlin.UByte;

/* JADX INFO: loaded from: classes3.dex */
public final class WebViewBootstrap {
    private static boolean attempted;
    private static String result = "не подготовлен";

    static String suffix(String str) throws Exception {
        if (str == null || str.isEmpty()) {
            throw new IllegalArgumentException("Process name unavailable");
        }
        byte[] bArrDigest = MessageDigest.getInstance("SHA-256").digest(str.getBytes(StandardCharsets.UTF_8));
        StringBuilder sb = new StringBuilder("dof_");
        for (int i = 0; i < 12; i++) {
            sb.append(String.format(Locale.ROOT, "%02x", Integer.valueOf(bArrDigest[i] & UByte.MAX_VALUE)));
        }
        return sb.toString();
    }

    public static synchronized void early() {
        try {
            if (!attempted && Build.VERSION.SDK_INT >= 28) {
                attempted = true;
                try {
                    WebView.setDataDirectorySuffix(suffix(Application.getProcessName()));
                    result = "каталог процесса подготовлен";
                } catch (IllegalStateException e) {
                    result = "уже инициализирован";
                    Log.w("DofamineWebView", "WebView was initialized before process setup", e);
                } catch (Exception e2) {
                    e = e2;
                    result = "ошибка подготовки: " + e.getClass().getSimpleName();
                    Log.w("DofamineWebView", "Cannot prepare process WebView directory", e);
                } catch (LinkageError e3) {
                    e = e3;
                    result = "ошибка подготовки: " + e.getClass().getSimpleName();
                    Log.w("DofamineWebView", "Cannot prepare process WebView directory", e);
                }
            }
        } catch (Throwable th) {
            throw th;
        }
    }

    public static void guest(String str) {
        early();
    }

    static String diagnostics() {
        String str;
        try {
            PackageInfo currentWebViewPackage = WebView.getCurrentWebViewPackage();
            str = currentWebViewPackage == null ? "системный компонент не найден" : currentWebViewPackage.packageName + " " + currentWebViewPackage.versionName;
        } catch (LinkageError | RuntimeException e) {
            str = "недоступен: " + e.getClass().getSimpleName();
        }
        return "WebView: " + str + "; " + result;
    }
}
