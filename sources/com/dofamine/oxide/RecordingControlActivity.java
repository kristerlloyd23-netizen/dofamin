package com.dofamine.oxide;

import android.app.Activity;
import android.content.Intent;
import android.os.Bundle;
import androidx.core.app.NotificationCompat;

/* JADX INFO: loaded from: classes3.dex */
public final class RecordingControlActivity extends Activity {
    @Override // android.app.Activity
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        if (!new KeyAccess(this).hasAccess()) {
            finish();
            return;
        }
        if ("stop".equals(getIntent().getStringExtra("action"))) {
            startService(new Intent(this, (Class<?>) ScreenRecordService.class).setAction("com.dofamine.oxide.RECORD_STOP"));
            Intent launchIntentForPackage = getPackageManager().getLaunchIntentForPackage("com.catsbit.oxidesurvivalisland");
            if (launchIntentForPackage != null) {
                try {
                    startActivity(launchIntentForPackage);
                } catch (RuntimeException e) {
                }
            }
        } else {
            String stringExtra = getIntent().getStringExtra("action");
            if (!"profiles".equals(stringExtra) && !"layout".equals(stringExtra) && !"history".equals(stringExtra)) {
                stringExtra = "config";
            }
            getSharedPreferences(NotificationCompat.CATEGORY_NAVIGATION, 0).edit().putString("pending_panel", stringExtra).commit();
            startActivity(new Intent(this, (Class<?>) MainActivity.class).addFlags(603979776).putExtra("recorder_action", stringExtra));
        }
        finish();
    }
}
