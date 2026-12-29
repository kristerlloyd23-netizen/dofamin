package top.niunaijun.blackbox.utils.compat;

import android.content.ContentProviderClient;
import android.content.Context;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.os.RemoteException;
import android.os.SystemClock;

/* JADX INFO: loaded from: classes2.dex */
public class ContentProviderCompat {
    public static Bundle call(Context context, Uri uri, String str, String str2, Bundle bundle, int i) throws IllegalAccessException {
        if (Build.VERSION.SDK_INT < 17) {
            return context.getContentResolver().call(uri, str, str2, bundle);
        }
        ContentProviderClient contentProviderClientAcquireContentProviderClientRetry = acquireContentProviderClientRetry(context, uri, i);
        try {
            try {
                if (contentProviderClientAcquireContentProviderClientRetry == null) {
                    throw new IllegalAccessException();
                }
                Bundle bundleCall = contentProviderClientAcquireContentProviderClientRetry.call(str, str2, bundle);
                releaseQuietly(contentProviderClientAcquireContentProviderClientRetry);
                return bundleCall;
            } catch (RemoteException e) {
                throw new IllegalAccessException(e.getMessage());
            }
        } catch (Throwable th) {
            releaseQuietly(contentProviderClientAcquireContentProviderClientRetry);
            throw th;
        }
    }

    private static ContentProviderClient acquireContentProviderClient(Context context, Uri uri) {
        try {
            if (Build.VERSION.SDK_INT >= 16) {
                return context.getContentResolver().acquireUnstableContentProviderClient(uri);
            }
            return context.getContentResolver().acquireContentProviderClient(uri);
        } catch (SecurityException e) {
            e.printStackTrace();
            return null;
        }
    }

    public static ContentProviderClient acquireContentProviderClientRetry(Context context, Uri uri, int i) {
        ContentProviderClient contentProviderClientAcquireContentProviderClient = acquireContentProviderClient(context, uri);
        if (contentProviderClientAcquireContentProviderClient == null) {
            int i2 = 0;
            while (i2 < i && contentProviderClientAcquireContentProviderClient == null) {
                SystemClock.sleep(400L);
                i2++;
                contentProviderClientAcquireContentProviderClient = acquireContentProviderClient(context, uri);
            }
        }
        return contentProviderClientAcquireContentProviderClient;
    }

    public static ContentProviderClient acquireContentProviderClientRetry(Context context, String str, int i) {
        ContentProviderClient contentProviderClientAcquireContentProviderClient = acquireContentProviderClient(context, str);
        if (contentProviderClientAcquireContentProviderClient == null) {
            int i2 = 0;
            while (i2 < i && contentProviderClientAcquireContentProviderClient == null) {
                SystemClock.sleep(400L);
                i2++;
                contentProviderClientAcquireContentProviderClient = acquireContentProviderClient(context, str);
            }
        }
        return contentProviderClientAcquireContentProviderClient;
    }

    private static ContentProviderClient acquireContentProviderClient(Context context, String str) {
        if (Build.VERSION.SDK_INT >= 16) {
            return context.getContentResolver().acquireUnstableContentProviderClient(str);
        }
        return context.getContentResolver().acquireContentProviderClient(str);
    }

    private static void releaseQuietly(ContentProviderClient contentProviderClient) {
        if (contentProviderClient != null) {
            try {
                if (Build.VERSION.SDK_INT >= 24) {
                    contentProviderClient.close();
                } else {
                    contentProviderClient.release();
                }
            } catch (Exception unused) {
            }
        }
    }
}
