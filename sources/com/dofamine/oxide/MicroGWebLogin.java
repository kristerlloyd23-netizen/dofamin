package com.dofamine.oxide;

import android.app.Activity;
import android.net.Uri;
import android.os.Handler;
import android.os.Looper;
import android.util.Log;
import android.view.View;
import android.view.ViewGroup;
import android.webkit.WebView;
import java.lang.ref.WeakReference;
import java.util.WeakHashMap;

/* JADX INFO: loaded from: classes3.dex */
final class MicroGWebLogin {
    private static final WeakHashMap<Activity, Boolean> attached = new WeakHashMap<>();

    MicroGWebLogin() {
    }

    static synchronized void attach(Activity activity) {
        if (activity.getClass().getName().equals("org.microg.gms.auth.login.LoginActivity") && !attached.containsKey(activity)) {
            attached.put(activity, Boolean.TRUE);
            final WeakReference weakReference = new WeakReference(activity);
            final Handler handler = new Handler(Looper.getMainLooper());
            handler.postDelayed(new Runnable() { // from class: com.dofamine.oxide.MicroGWebLogin.1
                int attempts;

                @Override // java.lang.Runnable
                public void run() {
                    Activity activity2 = (Activity) weakReference.get();
                    if (activity2 != null && !activity2.isFinishing() && !activity2.isDestroyed()) {
                        WebView webViewFind = MicroGWebLogin.find(activity2.getWindow().getDecorView());
                        if (webViewFind != null && webViewFind.getUrl() != null) {
                            Uri uri = Uri.parse(webViewFind.getUrl());
                            if ("https".equals(uri.getScheme()) && "accounts.google.com".equals(uri.getHost()) && webViewFind.getProgress() == 100 && webViewFind.getVisibility() != 0) {
                                webViewFind.setVisibility(0);
                                Log.i("DofamineMicroG", "Displaying completed Google sign-in page");
                                return;
                            }
                        }
                        int i = this.attempts + 1;
                        this.attempts = i;
                        if (i < 180) {
                            handler.postDelayed(this, 500L);
                        }
                    }
                }
            }, 500L);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static WebView find(View view) {
        if (view instanceof WebView) {
            return (WebView) view;
        }
        if (view instanceof ViewGroup) {
            ViewGroup viewGroup = (ViewGroup) view;
            for (int i = 0; i < viewGroup.getChildCount(); i++) {
                WebView webViewFind = find(viewGroup.getChildAt(i));
                if (webViewFind != null) {
                    return webViewFind;
                }
            }
            return null;
        }
        return null;
    }
}
