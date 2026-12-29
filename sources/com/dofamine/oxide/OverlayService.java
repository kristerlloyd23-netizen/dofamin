package com.dofamine.oxide;

import android.R;
import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.app.Service;
import android.content.Intent;
import android.graphics.drawable.Icon;
import android.os.Build;
import android.os.IBinder;
import androidx.constraintlayout.solver.widgets.analyzer.BasicMeasure;
import java.io.File;
import java.io.IOException;

/* JADX INFO: loaded from: classes3.dex */
public final class OverlayService extends Service {
    private File stop;

    @Override // android.app.Service
    public IBinder onBind(Intent intent) {
        return null;
    }

    @Override // android.app.Service
    public int onStartCommand(Intent intent, int i, int i2) {
        new VipAccess(this);
        if (intent != null && intent.hasExtra("stop")) {
            this.stop = new File(intent.getStringExtra("stop"));
        }
        if (intent != null && "stop".equals(intent.getAction())) {
            requestStop();
            stopSelf();
            return 2;
        }
        if (intent != null && "visibility".equals(intent.getAction())) {
            VirtualOverlay.toggleWindows();
        }
        boolean zWindowsHidden = VirtualOverlay.windowsHidden();
        ((NotificationManager) getSystemService(NotificationManager.class)).createNotificationChannel(new NotificationChannel("nonroot_overlay", "Меню поверх игры", 2));
        PendingIntent activity = PendingIntent.getActivity(this, 0, new Intent(this, (Class<?>) MainActivity.class), 201326592);
        PendingIntent service = PendingIntent.getService(this, 1, new Intent(this, (Class<?>) OverlayService.class).setAction("stop"), 201326592);
        Notification notificationBuild = new Notification.Builder(this, "nonroot_overlay").setSmallIcon(R.drawable.ic_menu_view).setContentTitle("Dofamine · меню активно").setContentText(zWindowsHidden ? "Окна скрыты: системные экраны доступны" : "Перед системными разрешениями скройте окна").setContentIntent(activity).setOngoing(true).addAction(new Notification.Action.Builder((Icon) null, zWindowsHidden ? "Показать окна" : "Скрыть окна", PendingIntent.getService(this, 1, new Intent(this, (Class<?>) OverlayService.class).setAction("visibility"), 201326592)).build()).addAction(new Notification.Action.Builder((Icon) null, "Остановить", service).build()).build();
        if (Build.VERSION.SDK_INT >= 34) {
            startForeground(730, notificationBuild, BasicMeasure.EXACTLY);
        } else {
            startForeground(730, notificationBuild);
        }
        return 2;
    }

    private void requestStop() {
        new VipAccess(this).revokeRuntime();
        if (this.stop != null) {
            try {
                this.stop.createNewFile();
            } catch (IOException e) {
            }
        }
    }

    @Override // android.app.Service
    public void onDestroy() {
        requestStop();
        super.onDestroy();
    }
}
