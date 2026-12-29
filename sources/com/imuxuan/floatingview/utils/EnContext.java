package com.imuxuan.floatingview.utils;

import android.app.Application;

/* JADX INFO: loaded from: classes.dex */
public class EnContext {
    private static final Application INSTANCE;

    static {
        Application application;
        Throwable th;
        try {
            try {
                application = (Application) Class.forName("android.app.AppGlobals").getMethod("getInitialApplication", new Class[0]).invoke(null, new Object[0]);
                if (application == null) {
                    try {
                        throw new IllegalStateException("Static initialization of Applications must be on main thread.");
                    } catch (Exception e) {
                        e = e;
                        e.printStackTrace();
                        try {
                            application = (Application) Class.forName("android.app.ActivityThread").getMethod("currentApplication", new Class[0]).invoke(null, new Object[0]);
                        } catch (Exception unused) {
                            e.printStackTrace();
                        }
                        INSTANCE = application;
                    }
                }
            } catch (Throwable th2) {
                th = th2;
                INSTANCE = application;
                throw th;
            }
        } catch (Exception e2) {
            e = e2;
            application = null;
        } catch (Throwable th3) {
            application = null;
            th = th3;
            INSTANCE = application;
            throw th;
        }
        INSTANCE = application;
    }

    public static Application get() {
        return INSTANCE;
    }
}
