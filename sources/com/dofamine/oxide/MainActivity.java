package com.dofamine.oxide;

import android.R;
import android.app.Activity;
import android.app.ActivityManager;
import android.app.AlertDialog;
import android.app.ApplicationExitInfo;
import android.app.Dialog;
import android.content.ClipData;
import android.content.ClipboardManager;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.SharedPreferences;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.content.res.ColorStateList;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.ColorFilter;
import android.graphics.Insets;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.RippleDrawable;
import android.media.projection.MediaProjectionConfig;
import android.media.projection.MediaProjectionManager;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.os.Process;
import android.os.SystemClock;
import android.system.Os;
import android.util.Log;
import android.view.ContextThemeWrapper;
import android.view.KeyEvent;
import android.view.View;
import android.view.Window;
import android.view.WindowInsets;
import android.view.WindowInsetsController;
import android.view.WindowManager;
import android.view.inputmethod.InputMethodManager;
import android.widget.Button;
import android.widget.CheckedTextView;
import android.widget.CompoundButton;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ListView;
import android.widget.ScrollView;
import android.widget.Switch;
import android.widget.TextView;
import android.widget.Toast;
import androidx.constraintlayout.solver.widgets.analyzer.BasicMeasure;
import androidx.core.app.NotificationCompat;
import androidx.lifecycle.CoroutineLiveDataKt;
import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.lang.ref.WeakReference;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.StandardCopyOption;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.Comparator;
import java.util.Iterator;
import java.util.Objects;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.TimeUnit;
import java.util.function.IntConsumer;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import top.niunaijun.blackbox.core.GmsCore;
import top.niunaijun.blackbox.core.system.pm.Settings;
import top.niunaijun.blackbox.utils.ShellUtils;

/* JADX INFO: loaded from: classes3.dex */
public final class MainActivity extends Activity {
    private static final int CAPTURE_REQUEST = 1440;
    private static final int CHECK = 7;
    private static final int DIAGNOSTICS = 3;
    private static final String GAME = "com.catsbit.oxidesurvivalisland";
    private static final int IMPORT = 6;
    private static final int MIC_REQUEST = 1441;
    private static final int NOTIFICATION_REQUEST = 1443;
    private static final int RESET_ID = 5;
    private static final int ROOT_CHECK = 4;
    private static final String ROOT_DENIED = "DOFAMINE_ROOT_DENIED";
    private static final String ROOT_OK = "DOFAMINE_ROOT_OK";
    private static final int START = 1;
    private static final int STOP = 2;
    private static final int STORAGE_REQUEST = 1442;
    private static volatile Thread virtualWorker;
    private int accent;
    private int bg;
    private long captureDeadline;
    private boolean capturePending;
    private int cardColor;
    private CompanionPanels companion;
    private boolean companionPending;
    private String control;
    private boolean dark;
    private TextView details;
    private boolean english;
    private Dialog gameBuildPicker;
    private Dialog idNotice;
    private int ink;
    private EditText keyInput;
    private int line;
    private int muted;
    private Button openGame;
    private boolean panelResumed;
    private int primary;
    private long recordCompletionBase;
    private Dialog recordDialog;
    private boolean recordUiActive;
    private long recordWaitUntil;
    private int seenSerial;
    private Dialog settings;
    private int softAccent;
    private Button start;
    private TextView status;
    private TextView statusDot;
    private Button stop;
    private boolean vipTab;
    private static final ExecutorService WORKER = Executors.newSingleThreadExecutor();
    private static final Session SESSION = new Session();
    private static volatile String virtualResult = "";
    private String keyDraft = "";
    private boolean systemUiTransition = false;
    private boolean nonRootTab = true;
    private final Runnable recordUiHeartbeat = new Runnable() { // from class: com.dofamine.oxide.MainActivity.1
        @Override // java.lang.Runnable
        public void run() {
            if (MainActivity.this.isDestroyed()) {
                return;
            }
            if (MainActivity.this.capturePending && SystemClock.uptimeMillis() > MainActivity.this.captureDeadline) {
                MainActivity.this.capturePending = false;
            }
            ScreenRecordService.writeUi(MainActivity.this, MainActivity.this.recordUiActive || MainActivity.this.capturePending || MainActivity.this.companionPending);
            if (MainActivity.this.recordUiActive || MainActivity.this.capturePending || MainActivity.this.companionPending) {
                MainActivity.this.recordHandler.postDelayed(this, 1000L);
            }
        }
    };
    private final Handler recordHandler = new Handler(Looper.getMainLooper());
    private final Runnable awaitRecording = new Runnable() { // from class: com.dofamine.oxide.MainActivity.2
        @Override // java.lang.Runnable
        public void run() throws Throwable {
            if (MainActivity.this.isDestroyed() || MainActivity.this.recordWaitUntil == 0) {
                return;
            }
            int iState = ScreenRecordService.SESSION.state();
            if (iState == 2) {
                MainActivity.this.recordWaitUntil = 0L;
                MainActivity.this.launchGame();
                return;
            }
            if (iState == 0 && ScreenRecordService.SESSION.completions() != MainActivity.this.recordCompletionBase) {
                MainActivity.this.recordWaitUntil = 0L;
                MainActivity.this.showRecording();
                return;
            }
            if (iState == 4) {
                MainActivity.this.recordWaitUntil = 0L;
                Toast.makeText(MainActivity.this, MainActivity.this.tx("Запись не началась. Открой подробности.", "Recording failed. Open recording details."), 1).show();
                MainActivity.this.showRecording();
            } else {
                if (SystemClock.uptimeMillis() >= MainActivity.this.recordWaitUntil) {
                    MainActivity.this.recordWaitUntil = 0L;
                    MainActivity.this.startService(new Intent(MainActivity.this, (Class<?>) ScreenRecordService.class).setAction("com.dofamine.oxide.RECORD_STOP"));
                    Toast.makeText(MainActivity.this, MainActivity.this.tx("Подготовка записи заняла слишком много времени.", "Recording setup timed out."), 1).show();
                    MainActivity.this.showRecording();
                    return;
                }
                MainActivity.this.recordHandler.postDelayed(this, 100L);
            }
        }
    };

    /* JADX INFO: Access modifiers changed from: private */
    interface Job {
        String execute() throws Exception;
    }

    void requestLocalStop(int i) {
        new Thread(new LocalStopTask(this, i), "local-access-stop").start();
    }

    void stopLocalForGeneration(int i) {
        if (KeyAccess.isCurrentRevocation(i)) {
            try {
                m103lambda$showRoot$7$comdofamineoxideMainActivity();
            } catch (Exception e) {
            }
            if (KeyAccess.isCurrentRevocation(i)) {
                try {
                    UnifiedBridge.stop();
                } catch (Exception e2) {
                }
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    static final class Session {
        boolean busy;
        int completed;
        String detail;
        boolean failed;
        WeakReference<MainActivity> observer;
        int operation;
        int serial;

        private Session() {
            this.detail = "";
            this.observer = new WeakReference<>(null);
        }

        synchronized boolean begin(int i) {
            if (this.busy) {
                return false;
            }
            this.busy = true;
            this.failed = false;
            this.operation = i;
            return true;
        }

        synchronized void finish(String str, boolean z) {
            this.detail = str;
            this.failed = z;
            this.busy = false;
            this.completed = this.operation;
            this.serial++;
            final MainActivity mainActivity = this.observer.get();
            if (mainActivity != null) {
                Objects.requireNonNull(mainActivity);
                mainActivity.runOnUiThread(new Runnable() { // from class: com.dofamine.oxide.MainActivity$Session$$ExternalSyntheticLambda0
                    @Override // java.lang.Runnable
                    public final void run() throws Throwable {
                        mainActivity.renderSession();
                    }
                });
            }
        }

        synchronized void attach(MainActivity mainActivity) {
            this.observer = new WeakReference<>(mainActivity);
        }

        synchronized void detach(MainActivity mainActivity) {
            if (this.observer.get() == mainActivity) {
                this.observer.clear();
            }
        }
    }

    private void beforeSystemUi() {
        this.systemUiTransition = true;
        VirtualOverlay.setLauncherVisible(true);
    }

    private void openOutside(Intent intent) {
        beforeSystemUi();
        startActivity(intent);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public String tx(String str, String str2) {
        return LocaleStrings.text(str, str2, prefs().getInt("language", 9));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public int dp(int i) {
        return Math.round(i * getResources().getDisplayMetrics().density);
    }

    private SharedPreferences prefs() {
        return getPreferences(0);
    }

    private void palette() {
        boolean z = true;
        this.english = LocaleStrings.selected(prefs().getInt("language", 9)) != 0;
        int i = prefs().getInt("theme", 2);
        if (i != 2 && (i != 0 || (getResources().getConfiguration().uiMode & 48) != 32)) {
            z = false;
        }
        this.dark = z;
        int iMax = Math.max(0, Math.min(3, prefs().getInt("accent", 0)));
        this.primary = new int[]{-8822051, -10006364, -14394443, -15500434}[iMax];
        this.accent = this.dark ? new int[]{-4741889, -3953921, -6504449, -8202555}[iMax] : this.primary;
        this.bg = this.dark ? -16053230 : -526342;
        this.cardColor = this.dark ? -15263709 : -1;
        this.ink = this.dark ? -723720 : -14671833;
        this.muted = this.dark ? -5720372 : -9276800;
        this.line = this.dark ? -13619132 : -1710612;
        this.softAccent = blend(this.cardColor, this.accent, this.dark ? 0.12f : 0.07f);
    }

    private static int blend(int i, int i2, float f) {
        float f2 = 1.0f - f;
        return Color.rgb((int) ((Color.red(i) * f2) + (Color.red(i2) * f)), (int) ((Color.green(i) * f2) + (Color.green(i2) * f)), (int) ((Color.blue(i) * f2) + (Color.blue(i2) * f)));
    }

    @Override // android.app.Activity
    public void onCreate(Bundle bundle) throws Throwable {
        super.onCreate(bundle);
        try {
            StableDeviceIdentity.initialize(this);
        } catch (IOException e) {
            Log.w("DofamineLicense", "Stable device identity unavailable", e);
        }
        this.control = "/data/local/tmp/dofamine-" + Process.myUid();
        if (bundle != null) {
            this.seenSerial = bundle.getInt("seenSerial", 0);
            this.capturePending = bundle.getBoolean("capturePending", false);
            this.captureDeadline = bundle.getLong("captureDeadline", 0L);
            this.companionPending = bundle.getBoolean("companionPending", false);
        }
        initializeIdPrompt();
        refreshPage();
        if (!handlePanelIntent(getIntent(), true) && bundle == null && hasAccess()) {
            getWindow().getDecorView().post(new Runnable() { // from class: com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda61
                @Override // java.lang.Runnable
                public final void run() throws Throwable {
                    this.f$0.openActivationChannel();
                }
            });
        }
    }

    @Override // android.app.Activity
    protected void onStart() throws Throwable {
        super.onStart();
        this.recordUiActive = true;
        this.recordHandler.removeCallbacks(this.recordUiHeartbeat);
        this.recordUiHeartbeat.run();
        SESSION.attach(this);
        renderSession();
    }

    @Override // android.app.Activity
    protected void onStop() {
        this.recordUiActive = false;
        syncRecordUi();
        this.recordWaitUntil = 0L;
        this.recordHandler.removeCallbacks(this.awaitRecording);
        SESSION.detach(this);
        super.onStop();
    }

    @Override // android.app.Activity
    protected void onSaveInstanceState(Bundle bundle) {
        bundle.putInt("seenSerial", this.seenSerial);
        bundle.putBoolean("capturePending", this.capturePending);
        bundle.putLong("captureDeadline", this.captureDeadline);
        bundle.putBoolean("companionPending", this.companionPending);
        super.onSaveInstanceState(bundle);
    }

    @Override // android.app.Activity
    protected void onDestroy() {
        this.recordHandler.removeCallbacks(this.recordUiHeartbeat);
        ScreenRecordService.writeUi(this, isChangingConfigurations() && (this.capturePending || this.companionPending));
        this.recordHandler.removeCallbacks(this.awaitRecording);
        if (this.recordDialog != null) {
            this.recordDialog.dismiss();
        }
        if (this.settings != null) {
            this.settings.dismiss();
        }
        if (this.gameBuildPicker != null) {
            this.gameBuildPicker.dismiss();
        }
        if (this.companion != null) {
            this.companion.close();
        }
        if (this.idNotice != null) {
            this.idNotice.dismiss();
        }
        super.onDestroy();
    }

    private KeyAccess keyAccess() {
        return new KeyAccess(this);
    }

    private File accessFile() {
        return keyAccess().file();
    }

    private boolean hasAccess() {
        return keyAccess().hasAccess();
    }

    private void refreshPage() throws Throwable {
        palette();
        if (hasAccess()) {
            showMainScreen();
        } else {
            showKeyScreen();
        }
    }

    private void tap(View view) {
        view.setHapticFeedbackEnabled(false);
    }

    private GradientDrawable surface(int i, int i2, int i3) {
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(i);
        gradientDrawable.setCornerRadius(dp(i2));
        if (i3 != 0) {
            gradientDrawable.setStroke(dp(1), i3);
        }
        return gradientDrawable;
    }

    private GradientDrawable gradient(int i, int i2, int i3, int i4) {
        GradientDrawable gradientDrawable = new GradientDrawable(GradientDrawable.Orientation.TL_BR, new int[]{i, i2});
        gradientDrawable.setCornerRadius(dp(i3));
        if (i4 != 0) {
            gradientDrawable.setStroke(dp(1), i4);
        }
        return gradientDrawable;
    }

    private TextView text(String str, int i, int i2) {
        TextView textView = new TextView(this);
        textView.setText(str);
        textView.setTextSize(i);
        textView.setTextColor(i2);
        textView.setFontFeatureSettings("kern");
        textView.setTypeface(BrandFonts.regular(this));
        textView.setIncludeFontPadding(false);
        return textView;
    }

    private LinearLayout.LayoutParams lp(int i, int i2, int i3) {
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(i, i2);
        layoutParams.topMargin = dp(i3);
        return layoutParams;
    }

    private void space(LinearLayout linearLayout, int i) {
        linearLayout.addView(new View(this), new LinearLayout.LayoutParams(1, dp(i)));
    }

    private void centered(LinearLayout linearLayout, View view, int i) {
        LinearLayout.LayoutParams layoutParamsLp = lp(-2, -2, i);
        layoutParamsLp.gravity = 1;
        linearLayout.addView(view, layoutParamsLp);
    }

    private void systemBars() {
        WindowInsetsController insetsController;
        getWindow().setStatusBarColor(this.bg);
        getWindow().setNavigationBarColor(this.bg);
        if (Build.VERSION.SDK_INT >= 29) {
            getWindow().setStatusBarContrastEnforced(false);
            getWindow().setNavigationBarContrastEnforced(false);
        }
        getWindow().getDecorView().setSystemUiVisibility(!this.dark ? 10000 : 1792);
        if (Build.VERSION.SDK_INT >= 30 && (insetsController = getWindow().getInsetsController()) != null) {
            insetsController.setSystemBarsAppearance(this.dark ? 0 : 24, 24);
        }
        getWindow().setSoftInputMode(16);
    }

    private LinearLayout page(boolean z) {
        if (this.keyInput != null) {
            this.keyDraft = this.keyInput.getText().toString();
        }
        this.keyInput = null;
        this.status = null;
        this.statusDot = null;
        this.details = null;
        this.openGame = null;
        this.stop = null;
        this.start = null;
        systemBars();
        ScrollView scrollView = new ScrollView(this);
        if (Build.VERSION.SDK_INT >= 29) {
            scrollView.setForceDarkAllowed(false);
        }
        scrollView.setFillViewport(true);
        scrollView.setVerticalScrollBarEnabled(false);
        scrollView.setClipToPadding(false);
        LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(dp(24), dp(12), dp(24), dp(24));
        LinearLayout linearLayout2 = new LinearLayout(this);
        linearLayout2.setOrientation(1);
        linearLayout2.setGravity(1);
        linearLayout2.addView(linearLayout, new LinearLayout.LayoutParams(Math.min(getResources().getDisplayMetrics().widthPixels - dp(12), dp(480)), -1));
        scrollView.addView(linearLayout2);
        FrameLayout frameLayout = new FrameLayout(this);
        frameLayout.setBackground(gradient(blend(this.bg, this.accent, this.dark ? 0.08f : 0.04f), this.bg, 0, 0));
        frameLayout.addView(scrollView, new FrameLayout.LayoutParams(-1, -1));
        setContentView(frameLayout);
        scrollView.setOnApplyWindowInsetsListener(new View.OnApplyWindowInsetsListener() { // from class: com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda23
            @Override // android.view.View.OnApplyWindowInsetsListener
            public final WindowInsets onApplyWindowInsets(View view, WindowInsets windowInsets) {
                return MainActivity.lambda$page$0(view, windowInsets);
            }
        });
        scrollView.requestApplyInsets();
        LinearLayout linearLayout3 = new LinearLayout(this);
        linearLayout3.setGravity(16);
        linearLayout3.addView(new View(this), new LinearLayout.LayoutParams(0, dp(44), 1.0f));
        View viewIcon = icon("settings", tx("Настройки", Settings.TAG), new View.OnClickListener() { // from class: com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda24
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.m59lambda$page$1$comdofamineoxideMainActivity(view);
            }
        });
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(dp(44), dp(44));
        layoutParams.leftMargin = dp(8);
        linearLayout3.addView(viewIcon, layoutParams);
        linearLayout.addView(linearLayout3);
        space(linearLayout, 16);
        OrbitHeader orbitHeader = new OrbitHeader();
        orbitHeader.setContentDescription("Dofamine");
        linearLayout.addView(orbitHeader, new LinearLayout.LayoutParams(-1, dp(154)));
        linearLayout.setAlpha(0.0f);
        linearLayout.animate().alpha(1.0f).setDuration(180L).start();
        return linearLayout;
    }

    static /* synthetic */ WindowInsets lambda$page$0(View view, WindowInsets windowInsets) {
        if (Build.VERSION.SDK_INT < 30) {
            view.setPadding(windowInsets.getSystemWindowInsetLeft(), windowInsets.getSystemWindowInsetTop(), windowInsets.getSystemWindowInsetRight(), windowInsets.getSystemWindowInsetBottom());
            return windowInsets.consumeSystemWindowInsets();
        }
        Insets insets = windowInsets.getInsets(WindowInsets.Type.systemBars() | WindowInsets.Type.displayCutout());
        view.setPadding(insets.left, insets.top, insets.right, insets.bottom);
        return windowInsets;
    }

    /* JADX INFO: renamed from: lambda$page$1$com-dofamine-oxide-MainActivity, reason: not valid java name */
    /* synthetic */ void m59lambda$page$1$comdofamineoxideMainActivity(View view) {
        tap(view);
        showSettings();
    }

    private final class OrbitHeader extends View {
        private final Paint imagePaint;
        private final Bitmap logo;

        /* JADX WARN: Code duplicated, block: B:20:0x0034  */
        /* JADX WARN: Code duplicated, block: B:22:0x004a A[LOOP:0: B:21:0x0048->B:22:0x004a, LOOP_END] */
        OrbitHeader() {
            Bitmap bitmap;
            int i;
            int[] iArr;
            int i2;
            super(MainActivity.this);
            this.imagePaint = new Paint(3);
            Bitmap bitmapDecodeStream = null;
            try {
                InputStream inputStreamOpen = MainActivity.this.getAssets().open("dofamine_logo.png");
                try {
                    bitmapDecodeStream = BitmapFactory.decodeStream(inputStreamOpen);
                    if (inputStreamOpen != null) {
                        inputStreamOpen.close();
                    }
                } catch (Throwable th) {
                    if (inputStreamOpen == null) {
                        throw th;
                    }
                    try {
                        inputStreamOpen.close();
                        throw th;
                    } catch (Throwable th2) {
                        th.addSuppressed(th2);
                        throw th;
                    }
                    bitmap = bitmapDecodeStream;
                    if (bitmap != null) {
                        int width = bitmap.getWidth();
                        int height = bitmap.getHeight();
                        i = width * height;
                        iArr = new int[i];
                        bitmap.getPixels(iArr, 0, width, 0, 0, width, height);
                        for (i2 = 0; i2 < i; i2++) {
                            int i3 = iArr[i2];
                            iArr[i2] = Color.argb((Color.alpha(i3) * Math.max(Color.red(i3), Math.max(Color.green(i3), Color.blue(i3)))) / 255, 255, 255, 255);
                        }
                        Bitmap bitmapCreateBitmap = Bitmap.createBitmap(iArr, width, height, Bitmap.Config.ARGB_8888);
                        bitmap.recycle();
                        bitmap = bitmapCreateBitmap;
                    }
                    this.logo = bitmap;
                }
            } catch (IOException e) {
            }
            bitmap = bitmapDecodeStream;
            if (bitmap != null) {
                int width2 = bitmap.getWidth();
                int height2 = bitmap.getHeight();
                i = width2 * height2;
                iArr = new int[i];
                bitmap.getPixels(iArr, 0, width2, 0, 0, width2, height2);
                while (i2 < i) {
                    int i4 = iArr[i2];
                    iArr[i2] = Color.argb((Color.alpha(i4) * Math.max(Color.red(i4), Math.max(Color.green(i4), Color.blue(i4)))) / 255, 255, 255, 255);
                }
                Bitmap bitmapCreateBitmap2 = Bitmap.createBitmap(iArr, width2, height2, Bitmap.Config.ARGB_8888);
                bitmap.recycle();
                bitmap = bitmapCreateBitmap2;
            }
            this.logo = bitmap;
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            super.onDraw(canvas);
            if (this.logo == null) {
                return;
            }
            Rect rect = new Rect(Math.round(this.logo.getWidth() * 0.028f), Math.round(this.logo.getHeight() * 0.25f), Math.round(this.logo.getWidth() * 0.972f), Math.round(this.logo.getHeight() * 0.735f));
            float fMin = Math.min((Math.min(getWidth() - MainActivity.this.dp(24), MainActivity.this.dp(300)) * rect.height()) / rect.width(), getHeight() - MainActivity.this.dp(8));
            float fWidth = (rect.width() * fMin) / rect.height();
            canvas.drawBitmap(this.logo, rect, new RectF((getWidth() - fWidth) * 0.5f, (getHeight() - fMin) * 0.5f, (getWidth() + fWidth) * 0.5f, (getHeight() + fMin) * 0.5f), this.imagePaint);
        }
    }

    private final class SnowView extends View {
        private final Paint snowPaint;

        SnowView() {
            super(MainActivity.this);
            this.snowPaint = new Paint(1);
            setImportantForAccessibility(2);
            this.snowPaint.setStrokeCap(Paint.Cap.ROUND);
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            super.onDraw(canvas);
            int width = getWidth();
            int height = getHeight();
            if (width <= 0 || height <= 0) {
                return;
            }
            float fUptimeMillis = (SystemClock.uptimeMillis() % 120000) / 1000.0f;
            int i = 0;
            while (true) {
                int i2 = 32;
                if (i >= 32) {
                    break;
                }
                float fSin = (width * ((i * 73) % 101) * 0.01f) + (((float) Math.sin((0.7f * fUptimeMillis) + i)) * MainActivity.this.dp(9));
                float fDp = ((MainActivity.this.dp(((i % 7) * 3) + 12) * fUptimeMillis) + ((i * height) * 0.37f)) % height;
                float fDp2 = MainActivity.this.dp(2) + (i % 3);
                this.snowPaint.setColor(MainActivity.this.dark ? -1 : -12098929);
                Paint paint = this.snowPaint;
                if (MainActivity.this.dark) {
                    i2 = 65;
                }
                paint.setAlpha(i2 + ((i % 4) * 8));
                this.snowPaint.setStrokeWidth(Math.max(1, MainActivity.this.dp(1)));
                canvas.drawLine(fSin - fDp2, fDp, fSin + fDp2, fDp, this.snowPaint);
                canvas.drawLine(fSin, fDp - fDp2, fSin, fDp + fDp2, this.snowPaint);
                float f = fDp2 * 0.65f;
                float f2 = fSin - f;
                float f3 = fDp - f;
                float f4 = fSin + f;
                float f5 = fDp + f;
                canvas.drawLine(f2, f3, f4, f5, this.snowPaint);
                canvas.drawLine(f2, f5, f4, f3, this.snowPaint);
                i++;
            }
            if (isShown() && getWindowVisibility() == 0) {
                postInvalidateDelayed(33L);
            }
        }
    }

    private View icon(String str, String str2, View.OnClickListener onClickListener) {
        ImageView imageView = new ImageView(this);
        imageView.setImageDrawable(new Glyph(str, this.ink, 20));
        imageView.setPadding(dp(12), dp(12), dp(12), dp(12));
        imageView.setBackground(new RippleDrawable(ColorStateList.valueOf(blend(this.cardColor, this.ink, 0.12f)), surface(this.cardColor, 14, this.line), null));
        imageView.setContentDescription(str2);
        imageView.setFocusable(true);
        imageView.setLayoutParams(new LinearLayout.LayoutParams(dp(44), dp(44)));
        imageView.setOnClickListener(onClickListener);
        return imageView;
    }

    private LinearLayout card(LinearLayout linearLayout) {
        LinearLayout linearLayout2 = new LinearLayout(this);
        linearLayout2.setOrientation(1);
        linearLayout2.setPadding(dp(20), dp(20), dp(20), dp(20));
        GradientDrawable gradientDrawableGradient = gradient(blend(this.cardColor, this.accent, this.dark ? 0.1f : 0.04f), this.cardColor, 24, this.line);
        if (this.dark) {
            gradientDrawableGradient.setAlpha(218);
        }
        linearLayout2.setBackground(gradientDrawableGradient);
        linearLayout.addView(linearLayout2, lp(-1, -2, 24));
        return linearLayout2;
    }

    private void styleButton(Button button, int i, int i2, int i3) {
        button.setTextColor(new ColorStateList(new int[][]{new int[]{-16842910}, new int[0]}, new int[]{this.muted, i2}));
        button.setBackground(new RippleDrawable(ColorStateList.valueOf(578846848), gradient(blend(i, -1, this.dark ? 0.07f : 0.04f), i, 20, i3), null));
    }

    private Button button(LinearLayout linearLayout, String str, boolean z, final View.OnClickListener onClickListener) {
        Button button = new Button(this);
        button.setText(str);
        button.setAllCaps(false);
        button.setTextSize(16.0f);
        button.setTypeface(BrandFonts.bold(this));
        button.setStateListAnimator(null);
        button.setMinHeight(0);
        button.setMinimumHeight(0);
        button.setPadding(dp(16), 0, dp(16), 0);
        styleButton(button, z ? this.primary : this.cardColor, z ? -1 : this.ink, z ? 0 : this.line);
        linearLayout.addView(button, lp(-1, dp(56), 12));
        button.setOnClickListener(new View.OnClickListener() { // from class: com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda14
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.m51lambda$button$0$comdofamineoxideMainActivity(onClickListener, view);
            }
        });
        return button;
    }

    /* JADX INFO: renamed from: lambda$button$0$com-dofamine-oxide-MainActivity, reason: not valid java name */
    /* synthetic */ void m51lambda$button$0$comdofamineoxideMainActivity(View.OnClickListener onClickListener, View view) {
        tap(view);
        onClickListener.onClick(view);
    }

    private void pill(LinearLayout linearLayout, String str) {
        TextView textViewText = text(str, 11, this.muted);
        textViewText.setLetterSpacing(0.06f);
        textViewText.setGravity(17);
        textViewText.setPadding(dp(12), dp(7), dp(12), dp(7));
        textViewText.setBackground(surface(this.cardColor, 30, this.line));
        centered(linearLayout, textViewText, 12);
    }

    private void showKeyScreen() {
        LinearLayout linearLayoutPage = page(true);
        pill(linearLayoutPage, tx("ДОСТУП", "ACCESS"));
        LinearLayout linearLayoutCard = card(linearLayoutPage);
        linearLayoutCard.addView(text(tx("Общественный ключ доступа", "Public access key"), 14, this.muted));
        space(linearLayoutCard, 12);
        final EditText editText = new EditText(this);
        this.keyInput = editText;
        editText.setText(this.keyDraft);
        editText.setSelection(editText.length());
        editText.setSingleLine(true);
        editText.setTextColor(this.ink);
        editText.setTypeface(BrandFonts.regular(this));
        editText.setTextSize(16.0f);
        editText.setHintTextColor(this.muted);
        editText.setHint(tx("Введите общественный ключ", "Enter public key"));
        editText.setPadding(dp(16), 0, dp(16), 0);
        editText.setBackground(surface(this.bg, 14, this.line));
        editText.setInputType(17);
        editText.setImeOptions(6);
        linearLayoutCard.addView(editText, new LinearLayout.LayoutParams(-1, dp(56)));
        linearLayoutCard.addView(text(tx("Здесь вводится общественный ключ, не VIP. VIP-ключ активируется отдельно в разделе VIP.", "Enter the public key here, not a VIP key. Activate VIP keys separately in the VIP section."), 13, this.muted), lp(-1, -2, 12));
        final TextView textViewText = text("", 13, this.dark ? -26715 : -5427391);
        textViewText.setVisibility(8);
        linearLayoutCard.addView(textViewText, lp(-1, -2, 12));
        final Runnable runnable = new Runnable() { // from class: com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda25
            @Override // java.lang.Runnable
            public final void run() throws Throwable {
                this.f$0.m74lambda$showKeyScreen$0$comdofamineoxideMainActivity(editText, textViewText);
            }
        };
        button(linearLayoutCard, tx("Продолжить", "Continue"), true, new View.OnClickListener() { // from class: com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda26
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                runnable.run();
            }
        });
        editText.setOnEditorActionListener(new TextView.OnEditorActionListener() { // from class: com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda27
            @Override // android.widget.TextView.OnEditorActionListener
            public final boolean onEditorAction(TextView textView, int i, KeyEvent keyEvent) {
                return MainActivity.lambda$showKeyScreen$2(runnable, textView, i, keyEvent);
            }
        });
        footer(linearLayoutPage);
    }

    /* JADX INFO: renamed from: lambda$showKeyScreen$0$com-dofamine-oxide-MainActivity, reason: not valid java name */
    /* synthetic */ void m74lambda$showKeyScreen$0$comdofamineoxideMainActivity(EditText editText, TextView textView) throws Throwable {
        try {
            if (!keyAccess().activate(editText.getText().toString())) {
                textView.setVisibility(0);
                textView.setText(tx("Введите общественный бесплатный ключ!", "Enter the free public key!"));
                return;
            }
            InputMethodManager inputMethodManager = (InputMethodManager) getSystemService("input_method");
            if (inputMethodManager != null) {
                inputMethodManager.hideSoftInputFromWindow(editText.getWindowToken(), 0);
            }
            this.keyDraft = "";
            this.keyInput = null;
            showMainScreen();
            if (maybeOfferInitialIdReset()) {
                return;
            }
            openActivationChannel();
        } catch (IOException e) {
            textView.setVisibility(0);
            textView.setText(tx("Не удалось сохранить доступ.", "Could not save access."));
        }
    }

    static /* synthetic */ boolean lambda$showKeyScreen$2(Runnable runnable, TextView textView, int i, KeyEvent keyEvent) {
        if (i != 6) {
            return false;
        }
        runnable.run();
        return true;
    }

    private void showVipActivation() {
        LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(dp(20), dp(8), dp(20), dp(8));
        final EditText editText = new EditText(this);
        editText.setHint(tx("Введите ваш VIP ключ", "Enter your VIP key"));
        editText.setSingleLine(true);
        editText.setInputType(524289);
        linearLayout.addView(editText);
        final TextView textViewText = text(tx("Ключ @fyxod_cpp работает без сети. Другие VIP-ключи проверяются через интернет.", "@fyxod_cpp works offline. Other VIP keys require internet."), 13, this.muted);
        linearLayout.addView(textViewText);
        final AlertDialog alertDialogCreate = new AlertDialog.Builder(this).setTitle(tx("Активация VIP", "VIP activation")).setView(linearLayout).setNegativeButton(tx("Отмена", "Cancel"), (DialogInterface.OnClickListener) null).setPositiveButton(tx("Активировать", "Activate"), (DialogInterface.OnClickListener) null).create();
        alertDialogCreate.setOnShowListener(new DialogInterface.OnShowListener() { // from class: com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda88
            @Override // android.content.DialogInterface.OnShowListener
            public final void onShow(DialogInterface dialogInterface) {
                this.f$0.m117lambda$showVipActivation$0$comdofamineoxideMainActivity(alertDialogCreate, editText, textViewText, dialogInterface);
            }
        });
        alertDialogCreate.show();
    }

    /* JADX INFO: renamed from: lambda$showVipActivation$0$com-dofamine-oxide-MainActivity, reason: not valid java name */
    /* synthetic */ void m117lambda$showVipActivation$0$comdofamineoxideMainActivity(final AlertDialog alertDialog, final EditText editText, final TextView textView, DialogInterface dialogInterface) {
        alertDialog.getButton(-1).setOnClickListener(new View.OnClickListener() { // from class: com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda39
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.m118lambda$showVipActivation$1$comdofamineoxideMainActivity(editText, alertDialog, textView, view);
            }
        });
    }

    /* JADX INFO: renamed from: lambda$showVipActivation$1$com-dofamine-oxide-MainActivity, reason: not valid java name */
    /* synthetic */ void m118lambda$showVipActivation$1$comdofamineoxideMainActivity(EditText editText, final AlertDialog alertDialog, final TextView textView, View view) {
        final String string = editText.getText().toString();
        alertDialog.getButton(-1).setEnabled(false);
        textView.setText(tx("Проверка ключа…", "Checking key…"));
        WORKER.execute(new Runnable() { // from class: com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m119lambda$showVipActivation$2$comdofamineoxideMainActivity(string, alertDialog, textView);
            }
        });
    }

    static /* synthetic */ void lambda$showVipActivation$4(TextView textView, Exception exc, AlertDialog alertDialog) {
        textView.setText(exc.getMessage());
        alertDialog.getButton(-1).setEnabled(true);
    }

    /* JADX INFO: renamed from: lambda$showVipActivation$2$com-dofamine-oxide-MainActivity, reason: not valid java name */
    /* synthetic */ void m119lambda$showVipActivation$2$comdofamineoxideMainActivity(String str, final AlertDialog alertDialog, final TextView textView) {
        try {
            new VipAccess(this).activate(str);
            runOnUiThread(new Runnable() { // from class: com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda58
                @Override // java.lang.Runnable
                public final void run() throws Throwable {
                    this.f$0.m120lambda$showVipActivation$3$comdofamineoxideMainActivity(alertDialog);
                }
            });
        } catch (Exception e) {
            runOnUiThread(new Runnable() { // from class: com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda59
                @Override // java.lang.Runnable
                public final void run() {
                    MainActivity.lambda$showVipActivation$4(textView, e, alertDialog);
                }
            });
        }
    }

    /* JADX INFO: renamed from: lambda$showVipActivation$3$com-dofamine-oxide-MainActivity, reason: not valid java name */
    /* synthetic */ void m120lambda$showVipActivation$3$comdofamineoxideMainActivity(AlertDialog alertDialog) throws Throwable {
        alertDialog.dismiss();
        showMainScreen();
    }

    private void showMainScreen() throws Throwable {
        if (this.vipTab) {
            showVipScreen();
            return;
        }
        LinearLayout linearLayoutPage = page(false);
        LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setOrientation(0);
        linearLayoutPage.addView(linearLayout, lp(-1, -2, 20));
        Button button = button(linearLayout, "Non Root", this.nonRootTab, new View.OnClickListener() { // from class: com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda48
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) throws Throwable {
                this.f$0.m75lambda$showMainScreen$0$comdofamineoxideMainActivity(view);
            }
        });
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, dp(48), 1.0f);
        layoutParams.setMargins(dp(4), 0, dp(4), dp(8));
        button.setLayoutParams(layoutParams);
        button.setSelected(this.nonRootTab);
        button.setSingleLine(true);
        button.setTextSize(13.0f);
        button.setPadding(dp(4), 0, dp(4), 0);
        addEditionTab(linearLayout, "Root", false);
        addEditionTab(linearLayout, "VIP", true);
        if (this.nonRootTab) {
            showNonRoot(linearLayoutPage);
        } else {
            showRoot(linearLayoutPage);
        }
    }

    /* JADX INFO: renamed from: lambda$showMainScreen$0$com-dofamine-oxide-MainActivity, reason: not valid java name */
    /* synthetic */ void m75lambda$showMainScreen$0$comdofamineoxideMainActivity(View view) throws Throwable {
        tap(view);
        this.nonRootTab = true;
        this.vipTab = false;
        showMainScreen();
    }

    private void showRoot(LinearLayout linearLayout) throws Throwable {
        String str;
        boolean z;
        String strTx;
        String str2;
        String str3;
        try {
            PackageInfo packageInfo = getPackageManager().getPackageInfo(GAME, 0);
            str = packageInfo.versionName == null ? "" : packageInfo.versionName;
            z = true;
        } catch (Exception e) {
            str = "";
            z = false;
        }
        if (z) {
            strTx = "OXIDE" + (str.isEmpty() ? "" : "  ·  " + str);
        } else {
            strTx = tx("OXIDE НЕ НАЙДЕНА", "OXIDE NOT FOUND");
        }
        pill(linearLayout, strTx);
        LinearLayout linearLayoutCard = card(linearLayout);
        LinearLayout linearLayout2 = new LinearLayout(this);
        linearLayout2.setGravity(16);
        this.statusDot = text("●", 13, this.muted);
        linearLayout2.addView(this.statusDot, new LinearLayout.LayoutParams(dp(22), -2));
        this.status = text(tx("Готово к запуску", "Ready"), 14, this.ink);
        this.status.setTypeface(BrandFonts.bold(this));
        linearLayout2.addView(this.status, new LinearLayout.LayoutParams(0, -2, 1.0f));
        this.details = text(tx("Подробнее", "Details"), 12, this.accent);
        this.details.setPadding(dp(8), dp(8), 0, dp(8));
        this.details.setVisibility(8);
        this.details.setOnClickListener(new View.OnClickListener() { // from class: com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda29
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.m96lambda$showRoot$0$comdofamineoxideMainActivity(view);
            }
        });
        linearLayout2.addView(this.details);
        linearLayoutCard.addView(linearLayout2);
        space(linearLayoutCard, 8);
        if (this.vipTab) {
            button(linearLayoutCard, tx("Активировать / изменить VIP-ключ", "Activate / change VIP key"), false, new View.OnClickListener() { // from class: com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda30
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    this.f$0.m97lambda$showRoot$1$comdofamineoxideMainActivity(view);
                }
            });
        }
        button(linearLayoutCard, "Сбросить бан ID", false, new View.OnClickListener() { // from class: com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda31
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.m98lambda$showRoot$2$comdofamineoxideMainActivity(view);
            }
        });
        if (this.vipTab) {
            str2 = "Запустить VIP";
            str3 = "Start VIP";
        } else {
            str2 = "Запустить софт";
            str3 = "Start software";
        }
        this.start = button(linearLayoutCard, tx(str2, str3), true, new View.OnClickListener() { // from class: com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda32
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) throws Throwable {
                this.f$0.m99lambda$showRoot$3$comdofamineoxideMainActivity(view);
            }
        });
        this.start.setCompoundDrawablePadding(dp(12));
        this.start.setCompoundDrawablesWithIntrinsicBounds(new Glyph("play", -1, 18), (Drawable) null, (Drawable) null, (Drawable) null);
        this.openGame = button(linearLayoutCard, tx("Открыть игру", "Open game"), false, new View.OnClickListener() { // from class: com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda33
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) throws Throwable {
                this.f$0.m101lambda$showRoot$5$comdofamineoxideMainActivity(view);
            }
        });
        this.stop = button(linearLayoutCard, tx("Остановить меню", "Stop menu"), false, new View.OnClickListener() { // from class: com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda34
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) throws Throwable {
                this.f$0.m102lambda$showRoot$6$comdofamineoxideMainActivity(view);
            }
        });
        styleButton(this.stop, this.dark ? -13295319 : -201747, this.dark ? -26715 : -5427391, 0);
        if (prefs().getBoolean("virtual_mode", false)) {
            button(linearLayout, tx("Показать / скрыть окна Android", "Show / hide Android overlays"), false, new View.OnClickListener() { // from class: com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda35
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    this.f$0.m104lambda$showRoot$8$comdofamineoxideMainActivity(view);
                }
            });
        }
        this.status.setContentDescription(tx("Статус. Удерживайте для копирования диагностики.", "Status. Long press to copy diagnostics."));
        this.status.setOnLongClickListener(new View.OnLongClickListener() { // from class: com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda36
            @Override // android.view.View.OnLongClickListener
            public final boolean onLongClick(View view) {
                return this.f$0.m105lambda$showRoot$9$comdofamineoxideMainActivity(view);
            }
        });
        footer(linearLayout);
        renderSession();
    }

    /* JADX INFO: renamed from: lambda$showRoot$0$com-dofamine-oxide-MainActivity, reason: not valid java name */
    /* synthetic */ void m96lambda$showRoot$0$comdofamineoxideMainActivity(View view) {
        tap(view);
        showDetails();
    }

    /* JADX INFO: renamed from: lambda$showRoot$1$com-dofamine-oxide-MainActivity, reason: not valid java name */
    /* synthetic */ void m97lambda$showRoot$1$comdofamineoxideMainActivity(View view) {
        showVipActivation();
    }

    /* JADX INFO: renamed from: lambda$showRoot$2$com-dofamine-oxide-MainActivity, reason: not valid java name */
    /* synthetic */ void m98lambda$showRoot$2$comdofamineoxideMainActivity(View view) {
        showDeviceIdReset();
    }

    /* JADX INFO: renamed from: lambda$showRoot$3$com-dofamine-oxide-MainActivity, reason: not valid java name */
    /* synthetic */ void m99lambda$showRoot$3$comdofamineoxideMainActivity(View view) throws Throwable {
        if (!Process.is64Bit()) {
            localError("Root-модуль софта пока доступен только на ARM64. На этом устройстве используй Non Root для запуска виртуалки.");
        } else if (!this.vipTab || new VipAccess(this).hasAccess()) {
            runTask(4, new Job() { // from class: com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda22
                @Override // com.dofamine.oxide.MainActivity.Job
                public final String execute() {
                    return this.f$0.m100lambda$showRoot$4$comdofamineoxideMainActivity();
                }
            });
        } else {
            showVipActivation();
        }
    }

    /* JADX INFO: renamed from: lambda$showRoot$4$com-dofamine-oxide-MainActivity, reason: not valid java name */
    /* synthetic */ String m100lambda$showRoot$4$comdofamineoxideMainActivity() throws Exception {
        return root("true", 60, true);
    }

    /* JADX INFO: renamed from: lambda$showRoot$5$com-dofamine-oxide-MainActivity, reason: not valid java name */
    /* synthetic */ void m101lambda$showRoot$5$comdofamineoxideMainActivity(View view) throws Throwable {
        launchGame();
    }

    /* JADX INFO: renamed from: lambda$showRoot$6$com-dofamine-oxide-MainActivity, reason: not valid java name */
    /* synthetic */ void m102lambda$showRoot$6$comdofamineoxideMainActivity(View view) throws Throwable {
        runTask(2, new Job() { // from class: com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda5
            @Override // com.dofamine.oxide.MainActivity.Job
            public final String execute() {
                return this.f$0.m103lambda$showRoot$7$comdofamineoxideMainActivity();
            }
        });
    }

    /* JADX INFO: renamed from: lambda$showRoot$8$com-dofamine-oxide-MainActivity, reason: not valid java name */
    /* synthetic */ void m104lambda$showRoot$8$comdofamineoxideMainActivity(View view) {
        tap(view);
        VirtualOverlay.toggleWindows();
    }

    /* JADX INFO: renamed from: lambda$showRoot$9$com-dofamine-oxide-MainActivity, reason: not valid java name */
    /* synthetic */ boolean m105lambda$showRoot$9$comdofamineoxideMainActivity(View view) {
        String str;
        tap(view);
        synchronized (SESSION) {
            str = SESSION.detail;
        }
        if (str.isEmpty()) {
            return false;
        }
        copy(str);
        return true;
    }

    private void showNonRoot(LinearLayout linearLayout) throws Throwable {
        pill(linearLayout, UnifiedBridge.gameStatus());
        LinearLayout linearLayoutCard = card(linearLayout);
        LinearLayout linearLayout2 = new LinearLayout(this);
        linearLayout2.setGravity(16);
        this.statusDot = text("●", 13, this.muted);
        linearLayout2.addView(this.statusDot, new LinearLayout.LayoutParams(dp(22), -2));
        this.status = text("Готово к запуску", 14, this.ink);
        linearLayout2.addView(this.status, new LinearLayout.LayoutParams(0, -2, 1.0f));
        this.details = text("Подробнее", 12, this.accent);
        this.details.setVisibility(8);
        this.details.setOnClickListener(new View.OnClickListener() { // from class: com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda73
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.m76lambda$showNonRoot$0$comdofamineoxideMainActivity(view);
            }
        });
        linearLayout2.addView(this.details);
        linearLayoutCard.addView(linearLayout2);
        button(linearLayoutCard, "Сбросить бан ID", false, new View.OnClickListener() { // from class: com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda74
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.m77lambda$showNonRoot$1$comdofamineoxideMainActivity(view);
            }
        });
        this.start = button(linearLayoutCard, this.vipTab ? "Запустить VIP" : "Запустить софт", true, new View.OnClickListener() { // from class: com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda75
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) throws Throwable {
                this.f$0.m78lambda$showNonRoot$2$comdofamineoxideMainActivity(view);
            }
        });
        this.openGame = button(linearLayoutCard, tx("Запустить игру без софта", "Launch game without software"), false, new View.OnClickListener() { // from class: com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda76
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) throws Throwable {
                this.f$0.m79lambda$showNonRoot$3$comdofamineoxideMainActivity(view);
            }
        });
        if (this.vipTab) {
            button(linearLayoutCard, "Активировать / изменить VIP-ключ", false, new View.OnClickListener() { // from class: com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda77
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    this.f$0.m80lambda$showNonRoot$4$comdofamineoxideMainActivity(view);
                }
            });
        }
        LinearLayout linearLayoutCard2 = card(linearLayout);
        TextView textViewText = text("Вход в аккаунт", 16, this.ink);
        textViewText.setTypeface(BrandFonts.bold(this));
        linearLayoutCard2.addView(textViewText);
        button(linearLayoutCard2, "Войти через Google", false, new View.OnClickListener() { // from class: com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda78
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) throws Throwable {
                this.f$0.m81lambda$showNonRoot$5$comdofamineoxideMainActivity(view);
            }
        });
        button(linearLayoutCard2, "Создать профиль Play Games", false, new View.OnClickListener() { // from class: com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda79
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.m82lambda$showNonRoot$6$comdofamineoxideMainActivity(view);
            }
        });
        button(linearLayoutCard2, "Войти через LINE", false, new View.OnClickListener() { // from class: com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda80
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) throws Throwable {
                this.f$0.m83lambda$showNonRoot$7$comdofamineoxideMainActivity(view);
            }
        });
        button(linearLayoutCard2, "Войти через Discord", false, new View.OnClickListener() { // from class: com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda81
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) throws Throwable {
                this.f$0.m84lambda$showNonRoot$8$comdofamineoxideMainActivity(view);
            }
        });
        this.stop = button(linearLayoutCard, "Остановить софт", false, new View.OnClickListener() { // from class: com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda82
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) throws Throwable {
                this.f$0.m85lambda$showNonRoot$9$comdofamineoxideMainActivity(view);
            }
        });
        styleButton(this.stop, this.dark ? -13295319 : -201747, this.dark ? -26715 : -5427391, 0);
        footer(linearLayout);
        renderSession();
    }

    /* JADX INFO: renamed from: lambda$showNonRoot$0$com-dofamine-oxide-MainActivity, reason: not valid java name */
    /* synthetic */ void m76lambda$showNonRoot$0$comdofamineoxideMainActivity(View view) {
        showDetails();
    }

    /* JADX INFO: renamed from: lambda$showNonRoot$1$com-dofamine-oxide-MainActivity, reason: not valid java name */
    /* synthetic */ void m77lambda$showNonRoot$1$comdofamineoxideMainActivity(View view) {
        showDeviceIdReset();
    }

    /* JADX INFO: renamed from: lambda$showNonRoot$2$com-dofamine-oxide-MainActivity, reason: not valid java name */
    /* synthetic */ void m78lambda$showNonRoot$2$comdofamineoxideMainActivity(View view) throws Throwable {
        if (!this.vipTab || new VipAccess(this).hasAccess()) {
            showGameBuildChoice(true);
        } else {
            showVipActivation();
        }
    }

    /* JADX INFO: renamed from: lambda$showNonRoot$3$com-dofamine-oxide-MainActivity, reason: not valid java name */
    /* synthetic */ void m79lambda$showNonRoot$3$comdofamineoxideMainActivity(View view) throws Throwable {
        runTask(1, new MainActivity$$ExternalSyntheticLambda70());
    }

    /* JADX INFO: renamed from: lambda$showNonRoot$4$com-dofamine-oxide-MainActivity, reason: not valid java name */
    /* synthetic */ void m80lambda$showNonRoot$4$comdofamineoxideMainActivity(View view) {
        showVipActivation();
    }

    /* JADX INFO: renamed from: lambda$showNonRoot$5$com-dofamine-oxide-MainActivity, reason: not valid java name */
    /* synthetic */ void m81lambda$showNonRoot$5$comdofamineoxideMainActivity(View view) throws Throwable {
        showMicroGLogin();
    }

    /* JADX INFO: renamed from: lambda$showNonRoot$6$com-dofamine-oxide-MainActivity, reason: not valid java name */
    /* synthetic */ void m82lambda$showNonRoot$6$comdofamineoxideMainActivity(View view) {
        showPlayGamesProfile();
    }

    /* JADX INFO: renamed from: lambda$showNonRoot$7$com-dofamine-oxide-MainActivity, reason: not valid java name */
    /* synthetic */ void m83lambda$showNonRoot$7$comdofamineoxideMainActivity(View view) throws Throwable {
        runTask(1, new Job() { // from class: com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda0
            @Override // com.dofamine.oxide.MainActivity.Job
            public final String execute() {
                return UnifiedBridge.line();
            }
        });
    }

    /* JADX INFO: renamed from: lambda$showNonRoot$8$com-dofamine-oxide-MainActivity, reason: not valid java name */
    /* synthetic */ void m84lambda$showNonRoot$8$comdofamineoxideMainActivity(View view) throws Throwable {
        runTask(1, new Job() { // from class: com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda92
            @Override // com.dofamine.oxide.MainActivity.Job
            public final String execute() {
                return UnifiedBridge.discord();
            }
        });
    }

    /* JADX INFO: renamed from: lambda$showNonRoot$9$com-dofamine-oxide-MainActivity, reason: not valid java name */
    /* synthetic */ void m85lambda$showNonRoot$9$comdofamineoxideMainActivity(View view) throws Throwable {
        runTask(2, new Job() { // from class: com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda57
            @Override // com.dofamine.oxide.MainActivity.Job
            public final String execute() {
                return UnifiedBridge.stop();
            }
        });
    }

    private void showVipScreen() throws Throwable {
        final boolean z;
        LinearLayout linearLayoutPage = page(false);
        button(linearLayoutPage, "‹ Назад", false, new View.OnClickListener() { // from class: com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda2
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) throws Throwable {
                this.f$0.m121lambda$showVipScreen$0$comdofamineoxideMainActivity(view);
            }
        });
        pill(linearLayoutPage, "VIP");
        LinearLayout linearLayout = new LinearLayout(this);
        linearLayoutPage.addView(linearLayout, lp(-1, -2, 16));
        for (int i = 0; i < 2; i++) {
            boolean z2 = true;
            if (i != 1) {
                z = false;
            } else {
                z = true;
            }
            String str = z ? "Non Root" : "Root";
            if (this.nonRootTab != z) {
                z2 = false;
            }
            Button button = button(linearLayout, str, z2, new View.OnClickListener() { // from class: com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda3
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) throws Throwable {
                    this.f$0.m122lambda$showVipScreen$1$comdofamineoxideMainActivity(z, view);
                }
            });
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, dp(48), 1.0f);
            layoutParams.setMargins(dp(4), 0, dp(4), 0);
            button.setLayoutParams(layoutParams);
        }
        if (this.nonRootTab) {
            showNonRoot(linearLayoutPage);
        } else {
            showRoot(linearLayoutPage);
        }
    }

    /* JADX INFO: renamed from: lambda$showVipScreen$0$com-dofamine-oxide-MainActivity, reason: not valid java name */
    /* synthetic */ void m121lambda$showVipScreen$0$comdofamineoxideMainActivity(View view) throws Throwable {
        this.vipTab = false;
        showMainScreen();
    }

    /* JADX INFO: renamed from: lambda$showVipScreen$1$com-dofamine-oxide-MainActivity, reason: not valid java name */
    /* synthetic */ void m122lambda$showVipScreen$1$comdofamineoxideMainActivity(boolean z, View view) throws Throwable {
        this.nonRootTab = z;
        showMainScreen();
    }

    private void showPlayGamesProfile() {
        dialogBuilder().setTitle("Игровой профиль Google").setMessage("Откроется официальный Google Play Games на телефоне. Выбери тот же Google-аккаунт, который добавлен в виртуалку, и заверши создание игрового профиля. Затем вернись в лоадер и повтори вход в Oxide.\n\nДобавление аккаунта в microG само по себе не создаёт игровой профиль. Если профиль уже есть, причина ошибки требует отдельной проверки.").setNegativeButton("Отмена", (DialogInterface.OnClickListener) null).setPositiveButton("Открыть Play Games", new DialogInterface.OnClickListener() { // from class: com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda52
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) throws Throwable {
                this.f$0.m86lambda$showPlayGamesProfile$0$comdofamineoxideMainActivity(dialogInterface, i);
            }
        }).show();
    }

    /* JADX INFO: renamed from: lambda$showPlayGamesProfile$0$com-dofamine-oxide-MainActivity, reason: not valid java name */
    /* synthetic */ void m86lambda$showPlayGamesProfile$0$comdofamineoxideMainActivity(DialogInterface dialogInterface, int i) throws Throwable {
        Intent launchIntentForPackage = getPackageManager().getLaunchIntentForPackage("com.google.android.play.games");
        if (launchIntentForPackage == null) {
            launchIntentForPackage = new Intent("android.intent.action.VIEW", Uri.parse("market://details?id=com.google.android.play.games")).setPackage(GmsCore.VENDING_PKG);
        }
        try {
            openOutside(launchIntentForPackage);
        } catch (RuntimeException e) {
            try {
                openOutside(new Intent("android.intent.action.VIEW", Uri.parse("https://play.google.com/store/apps/details?id=com.google.android.play.games")));
            } catch (RuntimeException e2) {
                localError("Не удалось открыть Play Games. Открой приложение Google Play Games на телефоне.");
            }
        }
    }

    private void showMicroGLogin() throws Throwable {
        runTask(1, new Job() { // from class: com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda60
            @Override // com.dofamine.oxide.MainActivity.Job
            public final String execute() {
                return UnifiedBridge.google();
            }
        });
    }

    private void showInstalledImports() {
        final ArrayList arrayList = new ArrayList();
        for (ApplicationInfo applicationInfo : getPackageManager().getInstalledApplications(0)) {
            if (!applicationInfo.packageName.equals(getPackageName())) {
                if ((GAME.equals(applicationInfo.packageName) || Arrays.asList(InstalledApps.PACKAGES).contains(applicationInfo.packageName)) || (applicationInfo.flags & 1) == 0) {
                    arrayList.add(applicationInfo);
                }
            }
        }
        Collections.sort(arrayList, new Comparator() { // from class: com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda84
            @Override // java.util.Comparator
            public final int compare(Object obj, Object obj2) {
                return this.f$0.m70lambda$showInstalledImports$0$comdofamineoxideMainActivity((ApplicationInfo) obj, (ApplicationInfo) obj2);
            }
        });
        int size = arrayList.size();
        String[] strArr = new String[size];
        final boolean[] zArr = new boolean[size];
        for (int i = 0; i < size; i++) {
            ApplicationInfo applicationInfo2 = (ApplicationInfo) arrayList.get(i);
            strArr[i] = ((Object) applicationInfo2.loadLabel(getPackageManager())) + ShellUtils.COMMAND_LINE_END + applicationInfo2.packageName;
        }
        final AlertDialog alertDialogCreate = dialogBuilder().setTitle("Импорт файлов · приложения телефона").setMultiChoiceItems(strArr, zArr, new DialogInterface.OnMultiChoiceClickListener() { // from class: com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda85
            @Override // android.content.DialogInterface.OnMultiChoiceClickListener
            public final void onClick(DialogInterface dialogInterface, int i2, boolean z) {
                MainActivity.lambda$showInstalledImports$1(zArr, dialogInterface, i2, z);
            }
        }).setNegativeButton("Отмена", (DialogInterface.OnClickListener) null).setNeutralButton("APK / APKS / XAPK", new DialogInterface.OnClickListener() { // from class: com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda86
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i2) {
                this.f$0.m71lambda$showInstalledImports$2$comdofamineoxideMainActivity(dialogInterface, i2);
            }
        }).setPositiveButton("Импортировать", (DialogInterface.OnClickListener) null).create();
        alertDialogCreate.setOnShowListener(new DialogInterface.OnShowListener() { // from class: com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda87
            @Override // android.content.DialogInterface.OnShowListener
            public final void onShow(DialogInterface dialogInterface) {
                this.f$0.m72lambda$showInstalledImports$3$comdofamineoxideMainActivity(alertDialogCreate, zArr, arrayList, dialogInterface);
            }
        });
        alertDialogCreate.show();
        polishDialog(alertDialogCreate);
    }

    /* JADX INFO: renamed from: lambda$showInstalledImports$0$com-dofamine-oxide-MainActivity, reason: not valid java name */
    /* synthetic */ int m70lambda$showInstalledImports$0$comdofamineoxideMainActivity(ApplicationInfo applicationInfo, ApplicationInfo applicationInfo2) {
        int i;
        int i2 = 1;
        if (GAME.equals(applicationInfo.packageName)) {
            i = 0;
        } else {
            i = Arrays.asList(InstalledApps.PACKAGES).contains(applicationInfo.packageName) ? 1 : 2;
        }
        if (GAME.equals(applicationInfo2.packageName)) {
            i2 = 0;
        } else if (!Arrays.asList(InstalledApps.PACKAGES).contains(applicationInfo2.packageName)) {
            i2 = 2;
        }
        return i != i2 ? Integer.compare(i, i2) : applicationInfo.loadLabel(getPackageManager()).toString().compareToIgnoreCase(applicationInfo2.loadLabel(getPackageManager()).toString());
    }

    static /* synthetic */ void lambda$showInstalledImports$1(boolean[] zArr, DialogInterface dialogInterface, int i, boolean z) {
        zArr[i] = z;
    }

    /* JADX INFO: renamed from: lambda$showInstalledImports$2$com-dofamine-oxide-MainActivity, reason: not valid java name */
    /* synthetic */ void m71lambda$showInstalledImports$2$comdofamineoxideMainActivity(DialogInterface dialogInterface, int i) {
        UnifiedBridge.importGame(this);
    }

    /* JADX INFO: renamed from: lambda$showInstalledImports$3$com-dofamine-oxide-MainActivity, reason: not valid java name */
    /* synthetic */ void m72lambda$showInstalledImports$3$comdofamineoxideMainActivity(final AlertDialog alertDialog, final boolean[] zArr, final ArrayList arrayList, DialogInterface dialogInterface) {
        alertDialog.getButton(-1).setOnClickListener(new View.OnClickListener() { // from class: com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda67
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) throws Throwable {
                this.f$0.m73lambda$showInstalledImports$4$comdofamineoxideMainActivity(zArr, arrayList, alertDialog, view);
            }
        });
    }

    /* JADX INFO: renamed from: lambda$showInstalledImports$4$com-dofamine-oxide-MainActivity, reason: not valid java name */
    /* synthetic */ void m73lambda$showInstalledImports$4$comdofamineoxideMainActivity(boolean[] zArr, ArrayList arrayList, AlertDialog alertDialog, View view) throws Throwable {
        final ArrayList arrayList2 = new ArrayList();
        for (int i = 0; i < zArr.length; i++) {
            if (zArr[i]) {
                arrayList2.add(((ApplicationInfo) arrayList.get(i)).packageName);
            }
        }
        if (arrayList2.isEmpty()) {
            Toast.makeText(this, "Выбери приложения для импорта", 0).show();
        } else {
            alertDialog.dismiss();
            runTask(6, new Job() { // from class: com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda56
                @Override // com.dofamine.oxide.MainActivity.Job
                public final String execute() {
                    return MainActivity.lambda$showInstalledImports$5(arrayList2);
                }
            });
        }
    }

    static /* synthetic */ String lambda$showInstalledImports$5(ArrayList arrayList) throws Exception {
        StringBuilder sb = new StringBuilder();
        Iterator it = arrayList.iterator();
        int i = 0;
        while (it.hasNext()) {
            String str = (String) it.next();
            try {
                sb.append(InstalledApps.importPackage(str));
            } catch (Exception e) {
                i++;
                sb.append(str).append(": ").append(e.getMessage());
            }
            sb.append(ShellUtils.COMMAND_LINE_END);
        }
        sb.append("\nВ аккаунты нужно войти внутри виртуалки.");
        if (i > 0) {
            throw new IOException(sb.toString());
        }
        return sb.toString();
    }

    private void initializeIdPrompt() {
        if (!prefs().contains("initial_id_prompt_seen")) {
            prefs().edit().putBoolean("initial_id_prompt_seen", hasAccess()).apply();
        }
    }

    private boolean maybeOfferInitialIdReset() {
        if (!hasAccess() || isFinishing() || isDestroyed() || prefs().getBoolean("initial_id_prompt_seen", true)) {
            return false;
        }
        if (this.idNotice != null && this.idNotice.isShowing()) {
            return true;
        }
        AlertDialog alertDialogCreate = dialogBuilder().setTitle("Первый запуск").setMessage("Хотите обновить идентификатор Oxide? Выберите режим. После сброса в Non Root нужно перезапустить софт, в Root — перезагрузить телефон.").setPositiveButton("Non Root", new DialogInterface.OnClickListener() { // from class: com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda16
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) throws Throwable {
                this.f$0.m54lambda$maybeOfferInitialIdReset$0$comdofamineoxideMainActivity(dialogInterface, i);
            }
        }).setNeutralButton("Root", new DialogInterface.OnClickListener() { // from class: com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda17
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) throws Throwable {
                this.f$0.m55lambda$maybeOfferInitialIdReset$1$comdofamineoxideMainActivity(dialogInterface, i);
            }
        }).setNegativeButton("Позже", new DialogInterface.OnClickListener() { // from class: com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda18
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                this.f$0.m56lambda$maybeOfferInitialIdReset$2$comdofamineoxideMainActivity(dialogInterface, i);
            }
        }).create();
        alertDialogCreate.setCanceledOnTouchOutside(false);
        alertDialogCreate.setOnCancelListener(new DialogInterface.OnCancelListener() { // from class: com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda19
            @Override // android.content.DialogInterface.OnCancelListener
            public final void onCancel(DialogInterface dialogInterface) {
                this.f$0.m57lambda$maybeOfferInitialIdReset$3$comdofamineoxideMainActivity(dialogInterface);
            }
        });
        this.idNotice = alertDialogCreate;
        alertDialogCreate.show();
        polishDialog(alertDialogCreate);
        return true;
    }

    /* JADX INFO: renamed from: lambda$maybeOfferInitialIdReset$0$com-dofamine-oxide-MainActivity, reason: not valid java name */
    /* synthetic */ void m54lambda$maybeOfferInitialIdReset$0$comdofamineoxideMainActivity(DialogInterface dialogInterface, int i) throws Throwable {
        prefs().edit().putBoolean("initial_id_prompt_seen", true).apply();
        this.nonRootTab = true;
        this.vipTab = false;
        showMainScreen();
        showDeviceIdReset();
    }

    /* JADX INFO: renamed from: lambda$maybeOfferInitialIdReset$1$com-dofamine-oxide-MainActivity, reason: not valid java name */
    /* synthetic */ void m55lambda$maybeOfferInitialIdReset$1$comdofamineoxideMainActivity(DialogInterface dialogInterface, int i) throws Throwable {
        prefs().edit().putBoolean("initial_id_prompt_seen", true).apply();
        this.nonRootTab = false;
        this.vipTab = false;
        showMainScreen();
        showDeviceIdReset();
    }

    /* JADX INFO: renamed from: lambda$maybeOfferInitialIdReset$2$com-dofamine-oxide-MainActivity, reason: not valid java name */
    /* synthetic */ void m56lambda$maybeOfferInitialIdReset$2$comdofamineoxideMainActivity(DialogInterface dialogInterface, int i) {
        prefs().edit().putBoolean("initial_id_prompt_seen", true).apply();
    }

    /* JADX INFO: renamed from: lambda$maybeOfferInitialIdReset$3$com-dofamine-oxide-MainActivity, reason: not valid java name */
    /* synthetic */ void m57lambda$maybeOfferInitialIdReset$3$comdofamineoxideMainActivity(DialogInterface dialogInterface) {
        prefs().edit().putBoolean("initial_id_prompt_seen", true).apply();
    }

    private void showRestartAfterIdReset() {
        String string = prefs().getString("id_restart_pending", "");
        if (string.isEmpty() || isFinishing() || isDestroyed()) {
            return;
        }
        if (this.idNotice != null && this.idNotice.isShowing()) {
            return;
        }
        AlertDialog alertDialogCreate = dialogBuilder().setTitle("Сброс завершён").setMessage("phone".equals(string) ? "Идентификатор игры обновлён. Перезагрузите телефон." : "Идентификатор игры обновлён. Перезапустите софт.").setPositiveButton("Понятно", new DialogInterface.OnClickListener() { // from class: com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda69
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                this.f$0.m95lambda$showRestartAfterIdReset$0$comdofamineoxideMainActivity(dialogInterface, i);
            }
        }).create();
        alertDialogCreate.setCancelable(false);
        this.idNotice = alertDialogCreate;
        alertDialogCreate.show();
        polishDialog(alertDialogCreate);
    }

    /* JADX INFO: renamed from: lambda$showRestartAfterIdReset$0$com-dofamine-oxide-MainActivity, reason: not valid java name */
    /* synthetic */ void m95lambda$showRestartAfterIdReset$0$comdofamineoxideMainActivity(DialogInterface dialogInterface, int i) {
        prefs().edit().remove("id_restart_pending").apply();
    }

    private void showDeviceIdReset() {
        final boolean z = this.nonRootTab;
        dialogBuilder().setTitle("Сбросить бан ID").setMessage(z ? "Обновить Android ID Oxide внутри виртуалки? Игра будет остановлена. После сброса перезапустите софт." : "Обновить Android ID Oxide через root? После сброса перезагрузите телефон.").setNegativeButton("Отмена", (DialogInterface.OnClickListener) null).setPositiveButton("Сбросить", new DialogInterface.OnClickListener() { // from class: com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda49
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) throws Throwable {
                this.f$0.m65lambda$showDeviceIdReset$0$comdofamineoxideMainActivity(z, dialogInterface, i);
            }
        }).show();
    }

    /* JADX INFO: renamed from: lambda$showDeviceIdReset$0$com-dofamine-oxide-MainActivity, reason: not valid java name */
    /* synthetic */ void m65lambda$showDeviceIdReset$0$comdofamineoxideMainActivity(final boolean z, DialogInterface dialogInterface, int i) throws Throwable {
        runTask(5, new Job() { // from class: com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda83
            @Override // com.dofamine.oxide.MainActivity.Job
            public final String execute() {
                return this.f$0.m66lambda$showDeviceIdReset$1$comdofamineoxideMainActivity(z);
            }
        });
    }

    /* JADX INFO: renamed from: lambda$showDeviceIdReset$1$com-dofamine-oxide-MainActivity, reason: not valid java name */
    /* synthetic */ String m66lambda$showDeviceIdReset$1$comdofamineoxideMainActivity(boolean z) throws Exception {
        String strResetDeviceId = z ? UnifiedBridge.resetDeviceId() : DeviceIdReset.physical(this, new DeviceIdReset.Root() { // from class: com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda37
            @Override // com.dofamine.oxide.DeviceIdReset.Root
            public final String execute(String str) {
                return this.f$0.root(str);
            }
        });
        prefs().edit().putString("id_restart_pending", z ? "software" : "phone").commit();
        return strResetDeviceId;
    }

    private void addEditionTab(LinearLayout linearLayout, String str, final boolean z) {
        boolean z2 = this.vipTab;
        if (!z) {
            z2 = (z2 || this.nonRootTab) ? false : true;
        }
        Button button = button(linearLayout, str, z2, new View.OnClickListener() { // from class: com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda63
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) throws Throwable {
                this.f$0.m50lambda$addEditionTab$0$comdofamineoxideMainActivity(z, view);
            }
        });
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, dp(48), 1.0f);
        layoutParams.setMargins(dp(4), 0, dp(4), dp(8));
        button.setLayoutParams(layoutParams);
        boolean z3 = this.vipTab;
        if (!z) {
            z3 = (z3 || this.nonRootTab) ? false : true;
        }
        button.setSelected(z3);
        button.setSingleLine(true);
        button.setTextSize(13.0f);
        button.setPadding(dp(4), 0, dp(4), 0);
    }

    /* JADX INFO: renamed from: lambda$addEditionTab$0$com-dofamine-oxide-MainActivity, reason: not valid java name */
    /* synthetic */ void m50lambda$addEditionTab$0$comdofamineoxideMainActivity(boolean z, View view) throws Throwable {
        boolean z2;
        tap(view);
        if (z) {
            z2 = true;
        } else {
            z2 = false;
            this.nonRootTab = false;
        }
        this.vipTab = z2;
        showMainScreen();
    }

    private void footer(LinearLayout linearLayout) {
        space(linearLayout, 24);
        Button button = button(linearLayout, tx("Канал Telegram", "Telegram channel"), false, new View.OnClickListener() { // from class: com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda54
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) throws Throwable {
                this.f$0.m53lambda$footer$0$comdofamineoxideMainActivity(view);
            }
        });
        button.setCompoundDrawablesWithIntrinsicBounds(new Glyph("telegram", this.accent, 18), (Drawable) null, (Drawable) null, (Drawable) null);
        button.setCompoundDrawablePadding(dp(10));
        centered(linearLayout, text("0.185 · Dofamine Oxide", 11, this.muted), 12);
    }

    /* JADX INFO: renamed from: lambda$footer$0$com-dofamine-oxide-MainActivity, reason: not valid java name */
    /* synthetic */ void m53lambda$footer$0$comdofamineoxideMainActivity(View view) throws Throwable {
        tap(view);
        openChannelSafely();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void launchGame() throws Throwable {
        if (this.nonRootTab) {
            runTask(1, new MainActivity$$ExternalSyntheticLambda70());
            return;
        }
        Intent launchIntentForPackage = getPackageManager().getLaunchIntentForPackage(GAME);
        if (launchIntentForPackage == null) {
            localError(tx("Oxide не установлена.", "Oxide is not installed."));
            return;
        }
        try {
            this.systemUiTransition = false;
            VirtualOverlay.setLauncherVisible(false);
            startActivity(launchIntentForPackage);
        } catch (RuntimeException e) {
            localError(e.getMessage());
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void openActivationChannel() throws Throwable {
        if (isFinishing() || isDestroyed()) {
            return;
        }
        try {
            keyAccess().openChannelOnce(new Runnable() { // from class: com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda71
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.openChannel();
                }
            });
        } catch (IOException | RuntimeException e) {
            localError(tx("Ключ принят. Не удалось открыть канал — нажми «Сообщество».", "Key accepted. Could not open the channel — tap Community."));
        }
    }

    private void openChannelSafely() throws Throwable {
        try {
            openChannel();
        } catch (RuntimeException e) {
            localError(tx("Не удалось открыть сообщество.", "Could not open community."));
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void openChannel() {
        openOutside(new Intent("android.intent.action.VIEW", Uri.parse("https://t.me/fyxod_cpp")));
    }

    private void localError(String str) throws Throwable {
        synchronized (SESSION) {
            if (!SESSION.busy) {
                SESSION.failed = true;
                Session session = SESSION;
                if (str == null) {
                    str = tx("Неизвестная ошибка", "Unknown error");
                }
                session.detail = str;
            }
        }
        renderSession();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void renderSession() throws Throwable {
        boolean z;
        boolean z2;
        int i;
        int i2;
        String str;
        String str2;
        String str3;
        int i3;
        if (this.status == null || isDestroyed()) {
            return;
        }
        synchronized (SESSION) {
            z = SESSION.busy;
            z2 = SESSION.failed;
            i = z ? SESSION.operation : SESSION.completed;
            i2 = SESSION.serial;
            str = SESSION.detail;
        }
        TextView textView = this.status;
        if (z) {
            if (i == 4) {
                str2 = "Запрашиваем root…";
                str3 = "Requesting root…";
            } else {
                str2 = "Выполняется…";
                str3 = "Working…";
            }
        } else if (z2) {
            if (i == 4) {
                str2 = "Не удалось получить root";
                str3 = "Could not obtain root";
            } else {
                str2 = "Нужна проверка";
                str3 = "Check required";
            }
        } else if (i == 7) {
            str2 = "Проверка завершена";
            str3 = "Check completed";
        } else if (i == 6) {
            str2 = "Импорт завершён";
            str3 = "Import completed";
        } else if (i == 1) {
            str2 = "Запуск подтверждён";
            str3 = "Launch confirmed";
        } else if (i == 2) {
            str2 = "Меню остановлено";
            str3 = "Menu stopped";
        } else if (i == 5) {
            str2 = "Android ID обновлён";
            str3 = "Android ID updated";
        } else {
            str2 = "Готово к запуску";
            str3 = "Ready";
        }
        textView.setText(tx(str2, str3));
        TextView textView2 = this.statusDot;
        if (z) {
            i3 = this.dark ? -1722517 : -5871084;
        } else if (z2) {
            i3 = this.dark ? -26715 : -5427391;
        } else if (i == 1) {
            i3 = this.dark ? -8202572 : -15109297;
        } else {
            i3 = this.muted;
        }
        textView2.setTextColor(i3);
        this.details.setVisibility(((z2 || i == 5 || i == 6 || i == 7) && !str.isEmpty()) ? 0 : 8);
        this.start.setEnabled(!z);
        this.stop.setEnabled(!z);
        if (this.openGame != null) {
            this.openGame.setEnabled(!z);
        }
        this.start.setAlpha(z ? 0.55f : 1.0f);
        this.stop.setAlpha(z ? 0.55f : 1.0f);
        if (this.openGame != null) {
            this.openGame.setAlpha(z ? 0.55f : 1.0f);
        }
        if (i2 > this.seenSerial) {
            this.seenSerial = i2;
            if (!z && !z2) {
                if (i == 3) {
                    copy(str);
                }
                if (i == 4 && !isFinishing()) {
                    showGameBuildChoice(false);
                }
                if (i == 5) {
                    showRestartAfterIdReset();
                }
            }
        }
    }

    private AlertDialog.Builder dialogBuilder() {
        return new AlertDialog.Builder(new ContextThemeWrapper(this, this.dark ? R.style.Theme.Material.Dialog.Alert : R.style.Theme.Material.Light.Dialog.Alert));
    }

    static /* synthetic */ void lambda$showDetails$1(AlertDialog alertDialog, DialogInterface dialogInterface) {
        TextView textView = (TextView) alertDialog.findViewById(R.id.message);
        if (textView != null) {
            textView.setTextIsSelectable(true);
        }
    }

    private void showDetails() {
        final String strTx;
        synchronized (SESSION) {
            strTx = SESSION.detail;
        }
        if (strTx.isEmpty()) {
            strTx = tx("Пока нет данных.", "No details yet.");
        }
        final AlertDialog alertDialogCreate = dialogBuilder().setTitle(tx("Подробности", "Details")).setMessage(strTx).setPositiveButton(tx("Скопировать", "Copy"), new DialogInterface.OnClickListener() { // from class: com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda64
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                this.f$0.m64lambda$showDetails$0$comdofamineoxideMainActivity(strTx, dialogInterface, i);
            }
        }).setNegativeButton(tx("Готово", "Done"), (DialogInterface.OnClickListener) null).create();
        alertDialogCreate.setOnShowListener(new DialogInterface.OnShowListener() { // from class: com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda65
            @Override // android.content.DialogInterface.OnShowListener
            public final void onShow(DialogInterface dialogInterface) {
                MainActivity.lambda$showDetails$1(alertDialogCreate, dialogInterface);
            }
        });
        alertDialogCreate.show();
        polishDialog(alertDialogCreate);
    }

    /* JADX INFO: renamed from: lambda$showDetails$0$com-dofamine-oxide-MainActivity, reason: not valid java name */
    /* synthetic */ void m64lambda$showDetails$0$comdofamineoxideMainActivity(String str, DialogInterface dialogInterface, int i) {
        copy(str);
    }

    private void copy(String str) {
        ClipboardManager clipboardManager = (ClipboardManager) getSystemService("clipboard");
        if (clipboardManager != null) {
            clipboardManager.setPrimaryClip(ClipData.newPlainText("Dofamine diagnostics", str));
            Toast.makeText(this, tx("Скопировано", "Copied"), 0).show();
        }
    }

    private void settingRow(LinearLayout linearLayout, String str, String str2, final View.OnClickListener onClickListener) {
        LinearLayout linearLayout2 = new LinearLayout(this);
        linearLayout2.setGravity(16);
        linearLayout2.setPadding(dp(4), dp(16), dp(4), dp(16));
        linearLayout2.addView(text(str, 15, this.ink), new LinearLayout.LayoutParams(0, -2, 1.0f));
        linearLayout2.addView(text(str2 + "  ›", 13, this.muted));
        linearLayout2.setBackground(new RippleDrawable(ColorStateList.valueOf(blend(this.cardColor, this.accent, 0.12f)), null, surface(-1, 12, 0)));
        linearLayout2.setOnClickListener(new View.OnClickListener() { // from class: com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda28
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.m63lambda$settingRow$0$comdofamineoxideMainActivity(onClickListener, view);
            }
        });
        linearLayout.addView(linearLayout2, new LinearLayout.LayoutParams(-1, dp(56)));
    }

    /* JADX INFO: renamed from: lambda$settingRow$0$com-dofamine-oxide-MainActivity, reason: not valid java name */
    /* synthetic */ void m63lambda$settingRow$0$comdofamineoxideMainActivity(View.OnClickListener onClickListener, View view) {
        tap(view);
        onClickListener.onClick(view);
    }

    private void choose(String str, String[] strArr, int i, final IntConsumer intConsumer) {
        AlertDialog alertDialogCreate = dialogBuilder().setTitle(str).setSingleChoiceItems(strArr, i, new DialogInterface.OnClickListener() { // from class: com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda66
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i2) throws Throwable {
                this.f$0.m52lambda$choose$0$comdofamineoxideMainActivity(intConsumer, dialogInterface, i2);
            }
        }).setNegativeButton(tx("Отмена", "Cancel"), (DialogInterface.OnClickListener) null).create();
        alertDialogCreate.show();
        polishDialog(alertDialogCreate);
    }

    /* JADX INFO: renamed from: lambda$choose$0$com-dofamine-oxide-MainActivity, reason: not valid java name */
    /* synthetic */ void m52lambda$choose$0$comdofamineoxideMainActivity(IntConsumer intConsumer, DialogInterface dialogInterface, int i) throws Throwable {
        intConsumer.accept(i);
        dialogInterface.dismiss();
        if (this.settings != null) {
            this.settings.dismiss();
        }
        refreshPage();
    }

    private void polishDialog(AlertDialog alertDialog) {
        int[] iArr = {-1, -2, -3};
        for (int i = 0; i < 3; i++) {
            Button button = alertDialog.getButton(iArr[i]);
            if (button != null) {
                button.setTextColor(this.accent);
            }
        }
        final ListView listView = alertDialog.getListView();
        if (listView != null) {
            listView.post(new Runnable() { // from class: com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda68
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.m60lambda$polishDialog$0$comdofamineoxideMainActivity(listView);
                }
            });
        }
    }

    /* JADX INFO: renamed from: lambda$polishDialog$0$com-dofamine-oxide-MainActivity, reason: not valid java name */
    /* synthetic */ void m60lambda$polishDialog$0$comdofamineoxideMainActivity(ListView listView) {
        for (int i = 0; i < listView.getChildCount(); i++) {
            View childAt = listView.getChildAt(i);
            if (childAt instanceof CheckedTextView) {
                CheckedTextView checkedTextView = (CheckedTextView) childAt;
                checkedTextView.setTextColor(this.ink);
                checkedTextView.setCheckMarkTintList(ColorStateList.valueOf(this.accent));
            }
        }
    }

    private CompanionPanels tools() {
        MainActivity mainActivity;
        if (this.companion == null) {
            mainActivity = this;
            mainActivity.companion = new CompanionPanels(mainActivity, new CompanionPanels.Command() { // from class: com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda89
                @Override // com.dofamine.oxide.CompanionPanels.Command
                public final String run(String str) {
                    return this.f$0.root(str);
                }
            }, this.control, this.english, this.cardColor, this.ink, this.muted, this.accent);
        } else {
            mainActivity = this;
        }
        mainActivity.companion.configure(mainActivity.english, mainActivity.cardColor, mainActivity.ink, mainActivity.muted, mainActivity.accent);
        return mainActivity.companion;
    }

    private boolean handlePanelIntent(Intent intent, boolean z) {
        String stringExtra = intent.getStringExtra("recorder_action");
        if (!"config".equals(stringExtra) && !"profiles".equals(stringExtra) && !"layout".equals(stringExtra) && !"history".equals(stringExtra)) {
            return false;
        }
        intent.removeExtra("recorder_action");
        getSharedPreferences(NotificationCompat.CATEGORY_NAVIGATION, 0).edit().putString("pending_panel", stringExtra).commit();
        getWindow().getDecorView().post(new MainActivity$$ExternalSyntheticLambda90(this));
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void openPendingPanel() {
        if (!this.panelResumed || isFinishing() || isDestroyed() || !hasAccess()) {
            return;
        }
        SharedPreferences sharedPreferences = getSharedPreferences(NotificationCompat.CATEGORY_NAVIGATION, 0);
        String string = sharedPreferences.getString("pending_panel", "");
        if (string.isEmpty()) {
            return;
        }
        sharedPreferences.edit().remove("pending_panel").commit();
        if ("config".equals(string)) {
            showRecording();
            return;
        }
        if ("profiles".equals(string) || "layout".equals(string) || "history".equals(string)) {
            if (this.settings == null || !this.settings.isShowing()) {
                showSettings();
            }
            tools().show(string);
        }
    }

    /* JADX INFO: renamed from: lambda$onResume$0$com-dofamine-oxide-MainActivity, reason: not valid java name */
    /* synthetic */ void m58lambda$onResume$0$comdofamineoxideMainActivity() {
        showRestartAfterIdReset();
        maybeOfferInitialIdReset();
    }

    @Override // android.app.Activity
    protected void onResume() {
        super.onResume();
        this.systemUiTransition = false;
        VirtualOverlay.setLauncherVisible(true);
        this.panelResumed = true;
        getWindow().getDecorView().post(new MainActivity$$ExternalSyntheticLambda90(this));
        getWindow().getDecorView().post(new Runnable() { // from class: com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda91
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m58lambda$onResume$0$comdofamineoxideMainActivity();
            }
        });
    }

    @Override // android.app.Activity
    protected void onPause() {
        if (!this.systemUiTransition) {
            VirtualOverlay.setLauncherVisible(false);
        }
        this.panelResumed = false;
        super.onPause();
    }

    private void showSettings() {
        if (this.settings == null || !this.settings.isShowing()) {
            this.settings = new Dialog(new ContextThemeWrapper(this, this.dark ? R.style.Theme.Material.Dialog : R.style.Theme.Material.Light.Dialog));
            this.settings.requestWindowFeature(1);
            LinearLayout linearLayout = new LinearLayout(this);
            linearLayout.setOrientation(1);
            if (Build.VERSION.SDK_INT >= 29) {
                linearLayout.setForceDarkAllowed(false);
            }
            linearLayout.setPadding(dp(24), dp(24), dp(24), dp(32));
            GradientDrawable gradientDrawableSurface = surface(this.cardColor, 28, 0);
            gradientDrawableSurface.setCornerRadii(new float[]{dp(28), dp(28), dp(28), dp(28), 0.0f, 0.0f, 0.0f, 0.0f});
            linearLayout.setBackground(gradientDrawableSurface);
            LinearLayout linearLayout2 = new LinearLayout(this);
            linearLayout2.setGravity(16);
            TextView textViewText = text(tx("Настройки", Settings.TAG), 24, this.ink);
            textViewText.setTypeface(BrandFonts.bold(this));
            linearLayout2.addView(textViewText, new LinearLayout.LayoutParams(0, -2, 1.0f));
            linearLayout2.addView(icon("close", tx("Готово", "Done"), new View.OnClickListener() { // from class: com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda6
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    this.f$0.m106lambda$showSettings$0$comdofamineoxideMainActivity(view);
                }
            }));
            linearLayout.addView(linearLayout2);
            space(linearLayout, 16);
            final String[] strArr = {tx("Системная", "System"), tx("Светлая", "Light"), tx("Тёмная", "Dark")};
            final int iMax = Math.max(0, Math.min(2, prefs().getInt("theme", 2)));
            settingRow(linearLayout, tx("Тема", "Theme"), strArr[iMax], new View.OnClickListener() { // from class: com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda7
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    this.f$0.m107lambda$showSettings$1$comdofamineoxideMainActivity(strArr, iMax, view);
                }
            });
            final String[] strArr2 = {tx("Красный", "Red"), tx("Сиреневый", "Violet"), tx("Синий", "Blue"), tx("Мятный", "Mint")};
            final int iMax2 = Math.max(0, Math.min(3, prefs().getInt("accent", 0)));
            settingRow(linearLayout, tx("Акцент", "Accent"), strArr2[iMax2], new View.OnClickListener() { // from class: com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda8
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    this.f$0.m110lambda$showSettings$3$comdofamineoxideMainActivity(strArr2, iMax2, view);
                }
            });
            settingRow(linearLayout, tx("Язык", "Language"), LocaleStrings.NAMES[Math.max(0, Math.min(9, prefs().getInt("language", 9)))], new View.OnClickListener() { // from class: com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda9
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    this.f$0.m112lambda$showSettings$5$comdofamineoxideMainActivity(view);
                }
            });
            View view = new View(this);
            view.setBackgroundColor(this.line);
            linearLayout.addView(view, lp(-1, dp(1), 16));
            settingRow(linearLayout, tx("Профили настроек", "Settings profiles"), tx("Открыть", "Open"), new View.OnClickListener() { // from class: com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda10
                @Override // android.view.View.OnClickListener
                public final void onClick(View view2) {
                    this.f$0.m114lambda$showSettings$7$comdofamineoxideMainActivity(view2);
                }
            });
            settingRow(linearLayout, tx("Редактор интерфейса", "Interface editor"), tx("Предпросмотр", "Preview"), new View.OnClickListener() { // from class: com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda11
                @Override // android.view.View.OnClickListener
                public final void onClick(View view2) {
                    this.f$0.m115lambda$showSettings$8$comdofamineoxideMainActivity(view2);
                }
            });
            settingRow(linearLayout, tx("История записей", "Recording history"), tx("Смотреть", "Browse"), new View.OnClickListener() { // from class: com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda12
                @Override // android.view.View.OnClickListener
                public final void onClick(View view2) {
                    this.f$0.m116lambda$showSettings$9$comdofamineoxideMainActivity(view2);
                }
            });
            settingRow(linearLayout, tx("Запись экрана", "Screen recording"), ScreenRecordService.SESSION.busy() ? tx("REC", "REC") : tx("Настроить", "Configure"), new View.OnClickListener() { // from class: com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda13
                @Override // android.view.View.OnClickListener
                public final void onClick(View view2) {
                    this.f$0.m108lambda$showSettings$10$comdofamineoxideMainActivity(view2);
                }
            });
            ScrollView scrollView = new ScrollView(this);
            scrollView.setVerticalScrollBarEnabled(false);
            scrollView.addView(linearLayout);
            this.settings.setContentView(scrollView);
            Window window = this.settings.getWindow();
            if (window != null) {
                window.setBackgroundDrawableResource(R.color.transparent);
                window.addFlags(2);
                WindowManager.LayoutParams attributes = window.getAttributes();
                attributes.dimAmount = 0.45f;
                attributes.gravity = 80;
                window.setAttributes(attributes);
            }
            this.settings.show();
            if (window != null) {
                int i = (int) (getResources().getDisplayMetrics().heightPixels * 0.85f);
                linearLayout.measure(View.MeasureSpec.makeMeasureSpec(getResources().getDisplayMetrics().widthPixels, BasicMeasure.EXACTLY), View.MeasureSpec.makeMeasureSpec(0, 0));
                window.setLayout(-1, Math.min(linearLayout.getMeasuredHeight(), i));
                window.setNavigationBarColor(this.cardColor);
            }
        }
    }

    /* JADX INFO: renamed from: lambda$showSettings$0$com-dofamine-oxide-MainActivity, reason: not valid java name */
    /* synthetic */ void m106lambda$showSettings$0$comdofamineoxideMainActivity(View view) {
        tap(view);
        this.settings.dismiss();
    }

    /* JADX INFO: renamed from: lambda$showSettings$1$com-dofamine-oxide-MainActivity, reason: not valid java name */
    /* synthetic */ void m107lambda$showSettings$1$comdofamineoxideMainActivity(String[] strArr, int i, View view) {
        choose(tx("Тема", "Theme"), strArr, i, new IntConsumer() { // from class: com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda4
            @Override // java.util.function.IntConsumer
            public final void accept(int i2) {
                this.f$0.m109lambda$showSettings$2$comdofamineoxideMainActivity(i2);
            }
        });
    }

    /* JADX INFO: renamed from: lambda$showSettings$2$com-dofamine-oxide-MainActivity, reason: not valid java name */
    /* synthetic */ void m109lambda$showSettings$2$comdofamineoxideMainActivity(int i) {
        prefs().edit().putInt("theme", i).apply();
    }

    /* JADX INFO: renamed from: lambda$showSettings$3$com-dofamine-oxide-MainActivity, reason: not valid java name */
    /* synthetic */ void m110lambda$showSettings$3$comdofamineoxideMainActivity(String[] strArr, int i, View view) {
        choose(tx("Акцент", "Accent"), strArr, i, new IntConsumer() { // from class: com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda53
            @Override // java.util.function.IntConsumer
            public final void accept(int i2) {
                this.f$0.m111lambda$showSettings$4$comdofamineoxideMainActivity(i2);
            }
        });
    }

    /* JADX INFO: renamed from: lambda$showSettings$4$com-dofamine-oxide-MainActivity, reason: not valid java name */
    /* synthetic */ void m111lambda$showSettings$4$comdofamineoxideMainActivity(int i) {
        prefs().edit().putInt("accent", i).apply();
    }

    /* JADX INFO: renamed from: lambda$showSettings$5$com-dofamine-oxide-MainActivity, reason: not valid java name */
    /* synthetic */ void m112lambda$showSettings$5$comdofamineoxideMainActivity(View view) {
        choose(tx("Язык", "Language"), LocaleStrings.NAMES, prefs().getInt("language", 9), new IntConsumer() { // from class: com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda15
            @Override // java.util.function.IntConsumer
            public final void accept(int i) {
                this.f$0.m113lambda$showSettings$6$comdofamineoxideMainActivity(i);
            }
        });
    }

    /* JADX INFO: renamed from: lambda$showSettings$6$com-dofamine-oxide-MainActivity, reason: not valid java name */
    /* synthetic */ void m113lambda$showSettings$6$comdofamineoxideMainActivity(int i) {
        prefs().edit().putInt("language", i).apply();
    }

    /* JADX INFO: renamed from: lambda$showSettings$7$com-dofamine-oxide-MainActivity, reason: not valid java name */
    /* synthetic */ void m114lambda$showSettings$7$comdofamineoxideMainActivity(View view) {
        tools().show("profiles");
    }

    /* JADX INFO: renamed from: lambda$showSettings$8$com-dofamine-oxide-MainActivity, reason: not valid java name */
    /* synthetic */ void m115lambda$showSettings$8$comdofamineoxideMainActivity(View view) {
        tools().show("layout");
    }

    /* JADX INFO: renamed from: lambda$showSettings$9$com-dofamine-oxide-MainActivity, reason: not valid java name */
    /* synthetic */ void m116lambda$showSettings$9$comdofamineoxideMainActivity(View view) {
        tools().show("history");
    }

    /* JADX INFO: renamed from: lambda$showSettings$10$com-dofamine-oxide-MainActivity, reason: not valid java name */
    /* synthetic */ void m108lambda$showSettings$10$comdofamineoxideMainActivity(View view) {
        this.settings.dismiss();
        showRecording();
    }

    private void runTask(final int i, final Job job) throws Throwable {
        if (!hasAccess()) {
            showKeyScreen();
        } else if (SESSION.begin(i)) {
            renderSession();
            WORKER.execute(new Runnable() { // from class: com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda72
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.m62lambda$runTask$0$comdofamineoxideMainActivity(job, i);
                }
            });
        }
    }

    /* JADX INFO: renamed from: lambda$runTask$0$com-dofamine-oxide-MainActivity, reason: not valid java name */
    /* synthetic */ void m62lambda$runTask$0$comdofamineoxideMainActivity(Job job, int i) {
        String strExecute;
        boolean z = true;
        try {
            strExecute = job.execute();
            boolean z2 = (i != 1 || this.nonRootTab || strExecute.contains("меню запущено") || strExecute.contains("Меню уже запущено") || strExecute.equals(tx("Виртуальный модуль запущен в лоадере.", "Virtual module started inside the launcher."))) ? false : true;
            if (i != 2 || !strExecute.contains("ещё не подтверждено")) {
                z = z2;
            }
        } catch (Exception e) {
            strExecute = tx("Ошибка: ", "Error: ") + e.getMessage();
        }
        SESSION.finish(strExecute, z);
    }

    private final class Glyph extends Drawable {
        private final int color;
        private final int size;
        private final String type;
        private int alpha = 255;
        private final Paint p = new Paint(1);

        Glyph(String str, int i, int i2) {
            this.type = str;
            this.color = i;
            this.size = MainActivity.this.dp(i2);
        }

        @Override // android.graphics.drawable.Drawable
        public int getIntrinsicHeight() {
            return this.size;
        }

        @Override // android.graphics.drawable.Drawable
        public int getIntrinsicWidth() {
            return this.size;
        }

        @Override // android.graphics.drawable.Drawable
        public void draw(Canvas canvas) {
            Canvas canvas2 = canvas;
            Rect bounds = getBounds();
            canvas2.save();
            canvas2.translate(bounds.left, bounds.top);
            canvas2.scale(bounds.width() / 24.0f, bounds.height() / 24.0f);
            this.p.setColor(this.color);
            this.p.setAlpha(this.alpha);
            this.p.setStrokeWidth(1.7f);
            this.p.setStrokeCap(Paint.Cap.ROUND);
            this.p.setStrokeJoin(Paint.Join.ROUND);
            this.p.setStyle(Paint.Style.STROKE);
            if (this.type.equals("play")) {
                this.p.setStyle(Paint.Style.FILL);
                Path path = new Path();
                path.moveTo(8.0f, 4.0f);
                path.lineTo(20.0f, 12.0f);
                path.lineTo(8.0f, 20.0f);
                path.close();
                canvas2.drawPath(path, this.p);
            } else if (this.type.equals("telegram")) {
                Path path2 = new Path();
                path2.moveTo(2.0f, 10.0f);
                path2.lineTo(22.0f, 3.0f);
                path2.lineTo(18.0f, 21.0f);
                path2.lineTo(12.0f, 16.0f);
                path2.lineTo(8.0f, 19.0f);
                path2.lineTo(7.0f, 13.0f);
                path2.close();
                canvas2.drawPath(path2, this.p);
                canvas2.drawLine(7.0f, 13.0f, 18.0f, 7.0f, this.p);
                canvas2 = canvas;
                canvas2.drawLine(12.0f, 16.0f, 18.0f, 7.0f, this.p);
            } else if (this.type.equals("close")) {
                canvas2 = canvas;
                canvas2.drawLine(6.0f, 6.0f, 18.0f, 18.0f, this.p);
                canvas2.drawLine(18.0f, 6.0f, 6.0f, 18.0f, this.p);
            } else {
                canvas2 = canvas;
                if (this.type.equals("sun")) {
                    canvas2.drawCircle(12.0f, 12.0f, 4.0f, this.p);
                    for (int i = 0; i < 8; i++) {
                        double d = (((double) i) * 3.141592653589793d) / 4.0d;
                        canvas2.drawLine((((float) Math.cos(d)) * 8.0f) + 12.0f, (((float) Math.sin(d)) * 8.0f) + 12.0f, (((float) Math.cos(d)) * 10.0f) + 12.0f, (((float) Math.sin(d)) * 10.0f) + 12.0f, this.p);
                    }
                } else if (this.type.equals("moon")) {
                    Path path3 = new Path();
                    path3.moveTo(19.6f, 15.3f);
                    path3.cubicTo(8.0f, 19.0f, 4.0f, 8.0f, 11.0f, 3.0f);
                    path3.cubicTo(1.0f, 4.0f, 0.0f, 17.0f, 9.0f, 21.0f);
                    path3.cubicTo(14.0f, 23.0f, 18.0f, 20.0f, 19.6f, 15.3f);
                    canvas2.drawPath(path3, this.p);
                } else {
                    Path path4 = new Path();
                    for (int i2 = 0; i2 < 32; i2++) {
                        double d2 = ((((double) i2) * 3.141592653589793d) / 16.0d) - 1.5707963267948966d;
                        int i3 = i2 % 4;
                        float f = (i3 == 1 || i3 == 2) ? 10.0f : 8.0f;
                        float fCos = (((float) Math.cos(d2)) * f) + 12.0f;
                        float fSin = (((float) Math.sin(d2)) * f) + 12.0f;
                        if (i2 == 0) {
                            path4.moveTo(fCos, fSin);
                        } else {
                            path4.lineTo(fCos, fSin);
                        }
                    }
                    path4.close();
                    canvas2.drawPath(path4, this.p);
                    canvas2.drawCircle(12.0f, 12.0f, 3.2f, this.p);
                }
            }
            canvas2.restore();
        }

        @Override // android.graphics.drawable.Drawable
        public int getOpacity() {
            return -3;
        }

        @Override // android.graphics.drawable.Drawable
        public void setAlpha(int i) {
            this.alpha = i;
            invalidateSelf();
        }

        @Override // android.graphics.drawable.Drawable
        public void setColorFilter(ColorFilter colorFilter) {
            this.p.setColorFilter(colorFilter);
        }
    }

    private void syncRecordUi() {
        this.recordHandler.removeCallbacks(this.recordUiHeartbeat);
        if (this.recordUiActive || this.capturePending || this.companionPending) {
            this.recordUiHeartbeat.run();
        } else {
            ScreenRecordService.writeUi(this, false);
        }
    }

    void startCompanionIntent(Intent intent, int i) {
        if (this.companionPending) {
            return;
        }
        this.companionPending = true;
        syncRecordUi();
        try {
            startActivityForResult(intent, i);
        } catch (RuntimeException e) {
            this.companionPending = false;
            syncRecordUi();
            throw e;
        }
    }

    private void requestRecording() {
        if (this.capturePending) {
            return;
        }
        this.capturePending = true;
        this.captureDeadline = SystemClock.uptimeMillis() + 300000;
        syncRecordUi();
        continueRecordingRequest();
    }

    private SharedPreferences recordingPrefs() {
        return getSharedPreferences("recording", 0);
    }

    private void recordingChoice(final String str, String str2, String[] strArr, int i) {
        AlertDialog alertDialogCreate = dialogBuilder().setTitle(str2).setSingleChoiceItems(strArr, ScreenRecordService.index(recordingPrefs(), str, strArr.length, i), new DialogInterface.OnClickListener() { // from class: com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda55
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i2) {
                this.f$0.m61lambda$recordingChoice$0$comdofamineoxideMainActivity(str, dialogInterface, i2);
            }
        }).setNegativeButton(tx("Отмена", "Cancel"), (DialogInterface.OnClickListener) null).create();
        alertDialogCreate.show();
        polishDialog(alertDialogCreate);
    }

    /* JADX INFO: renamed from: lambda$recordingChoice$0$com-dofamine-oxide-MainActivity, reason: not valid java name */
    /* synthetic */ void m61lambda$recordingChoice$0$comdofamineoxideMainActivity(String str, DialogInterface dialogInterface, int i) {
        recordingPrefs().edit().putInt(str, i).apply();
        dialogInterface.dismiss();
        if (this.recordDialog != null) {
            this.recordDialog.dismiss();
        }
        showRecording();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void showRecording() {
        String str;
        String str2;
        String str3;
        String str4;
        if (!hasAccess()) {
            showKeyScreen();
            return;
        }
        palette();
        if (this.recordDialog != null) {
            this.recordDialog.dismiss();
        }
        LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(dp(20), dp(8), dp(20), dp(16));
        final SharedPreferences sharedPreferencesRecordingPrefs = recordingPrefs();
        final boolean zBusy = ScreenRecordService.SESSION.busy();
        final String[] strArr = {"720p", "1080p", tx("Исходное", "Native")};
        final String[] strArr2 = {"24 FPS", "30 FPS", "60 FPS"};
        final String[] strArr3 = {"4 Mbps", "6 Mbps", "8 Mbps", "12 Mbps", "16 Mbps", "24 Mbps", "32 Mbps"};
        final String[] strArr4 = {tx("Альбомная · для игры", "Landscape · game"), tx("Как экран", "Match display")};
        if (!zBusy) {
            settingRow(linearLayout, tx("Качество", "Quality"), strArr[ScreenRecordService.index(sharedPreferencesRecordingPrefs, "quality", 3, 0)], new View.OnClickListener() { // from class: com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda40
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    this.f$0.m87lambda$showRecording$0$comdofamineoxideMainActivity(strArr, view);
                }
            });
            settingRow(linearLayout, "FPS", strArr2[ScreenRecordService.index(sharedPreferencesRecordingPrefs, "fps", 3, 1)], new View.OnClickListener() { // from class: com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda41
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    this.f$0.m88lambda$showRecording$1$comdofamineoxideMainActivity(strArr2, view);
                }
            });
            settingRow(linearLayout, tx("Битрейт", "Bitrate"), strArr3[ScreenRecordService.index(sharedPreferencesRecordingPrefs, "bitrate", 7, 2)], new View.OnClickListener() { // from class: com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda42
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    this.f$0.m89lambda$showRecording$2$comdofamineoxideMainActivity(strArr3, view);
                }
            });
            settingRow(linearLayout, tx("Ориентация", "Orientation"), strArr4[ScreenRecordService.index(sharedPreferencesRecordingPrefs, "orientation", 2, 0)], new View.OnClickListener() { // from class: com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda43
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    this.f$0.m90lambda$showRecording$3$comdofamineoxideMainActivity(strArr4, view);
                }
            });
            LinearLayout linearLayout2 = new LinearLayout(this);
            linearLayout2.setGravity(16);
            TextView textViewText = text(tx("Микрофон", "Microphone"), 15, this.ink);
            linearLayout2.addView(textViewText, new LinearLayout.LayoutParams(0, dp(52), 1.0f));
            textViewText.setGravity(16);
            Switch r7 = new Switch(this);
            r7.setContentDescription(textViewText.getText());
            r7.setChecked(sharedPreferencesRecordingPrefs.getBoolean("mic", false));
            r7.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda44
                @Override // android.widget.CompoundButton.OnCheckedChangeListener
                public final void onCheckedChanged(CompoundButton compoundButton, boolean z) {
                    sharedPreferencesRecordingPrefs.edit().putBoolean("mic", z).apply();
                }
            });
            linearLayout2.addView(r7);
            linearLayout.addView(linearLayout2);
            TextView textViewText2 = text(tx("Видео всего экрана с оверлеем. Без микрофона — без звука. Если кодек не поддерживает режим, параметры будут снижены.", "Full screen video with overlay. Audio is off unless microphone is enabled. Unsupported encoder settings are reduced."), 12, this.muted);
            textViewText2.setPadding(0, dp(8), 0, dp(8));
            linearLayout.addView(textViewText2);
        } else {
            if (ScreenRecordService.SESSION.state() == 2) {
                str = "Идёт запись";
                str2 = "Recording";
            } else {
                str = "Подготовка / сохранение…";
                str2 = "Preparing / saving…";
            }
            linearLayout.addView(text(tx(str, str2), 18, this.accent));
            RecordingProfile recordingProfile = ScreenRecordService.actual;
            if (recordingProfile != null) {
                linearLayout.addView(text(recordingProfile.width + " × " + recordingProfile.height + " · " + recordingProfile.fps + " FPS · " + (recordingProfile.bitrate / 1000000.0f) + " Mbps", 13, this.muted), lp(-1, -2, 12));
            }
        }
        String strError = ScreenRecordService.SESSION.error();
        if (strError.isEmpty()) {
            strError = sharedPreferencesRecordingPrefs.getString("last_error", "");
        }
        if (!strError.isEmpty()) {
            TextView textViewText3 = text(strError, 12, this.dark ? -26715 : -5427391);
            textViewText3.setTextIsSelectable(true);
            linearLayout.addView(textViewText3, lp(-1, -2, 12));
        }
        button(linearLayout, tx("История записей", "Recording history"), false, new View.OnClickListener() { // from class: com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda45
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.m91lambda$showRecording$5$comdofamineoxideMainActivity(view);
            }
        });
        final String string = sharedPreferencesRecordingPrefs.getString("last_uri", "");
        if (!string.isEmpty()) {
            button(linearLayout, tx("Последняя запись ↗", "Last recording ↗"), false, new View.OnClickListener() { // from class: com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda46
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    this.f$0.m92lambda$showRecording$6$comdofamineoxideMainActivity(string, view);
                }
            });
        }
        ScrollView scrollView = new ScrollView(this);
        scrollView.addView(linearLayout);
        AlertDialog.Builder negativeButton = dialogBuilder().setTitle(tx("Запись экрана", "Screen recording")).setView(scrollView).setNegativeButton(tx("Готово", "Done"), (DialogInterface.OnClickListener) null);
        if (zBusy) {
            str3 = "Остановить";
            str4 = "Stop";
        } else {
            str3 = "Начать запись";
            str4 = "Start recording";
        }
        final AlertDialog alertDialogCreate = negativeButton.setPositiveButton(tx(str3, str4), (DialogInterface.OnClickListener) null).create();
        this.recordDialog = alertDialogCreate;
        alertDialogCreate.setOnShowListener(new DialogInterface.OnShowListener() { // from class: com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda47
            @Override // android.content.DialogInterface.OnShowListener
            public final void onShow(DialogInterface dialogInterface) {
                this.f$0.m93lambda$showRecording$7$comdofamineoxideMainActivity(alertDialogCreate, zBusy, dialogInterface);
            }
        });
        alertDialogCreate.show();
    }

    /* JADX INFO: renamed from: lambda$showRecording$0$com-dofamine-oxide-MainActivity, reason: not valid java name */
    /* synthetic */ void m87lambda$showRecording$0$comdofamineoxideMainActivity(String[] strArr, View view) {
        recordingChoice("quality", tx("Качество", "Quality"), strArr, 0);
    }

    /* JADX INFO: renamed from: lambda$showRecording$1$com-dofamine-oxide-MainActivity, reason: not valid java name */
    /* synthetic */ void m88lambda$showRecording$1$comdofamineoxideMainActivity(String[] strArr, View view) {
        recordingChoice("fps", "FPS", strArr, 1);
    }

    /* JADX INFO: renamed from: lambda$showRecording$2$com-dofamine-oxide-MainActivity, reason: not valid java name */
    /* synthetic */ void m89lambda$showRecording$2$comdofamineoxideMainActivity(String[] strArr, View view) {
        recordingChoice("bitrate", tx("Битрейт", "Bitrate"), strArr, 2);
    }

    /* JADX INFO: renamed from: lambda$showRecording$3$com-dofamine-oxide-MainActivity, reason: not valid java name */
    /* synthetic */ void m90lambda$showRecording$3$comdofamineoxideMainActivity(String[] strArr, View view) {
        recordingChoice("orientation", tx("Ориентация", "Orientation"), strArr, 0);
    }

    /* JADX INFO: renamed from: lambda$showRecording$5$com-dofamine-oxide-MainActivity, reason: not valid java name */
    /* synthetic */ void m91lambda$showRecording$5$comdofamineoxideMainActivity(View view) {
        if (this.recordDialog != null) {
            this.recordDialog.dismiss();
        }
        tools().show("history");
    }

    /* JADX INFO: renamed from: lambda$showRecording$6$com-dofamine-oxide-MainActivity, reason: not valid java name */
    /* synthetic */ void m92lambda$showRecording$6$comdofamineoxideMainActivity(String str, View view) {
        try {
            openOutside(new Intent("android.intent.action.VIEW").setDataAndType(Uri.parse(str), "video/mp4").addFlags(1));
        } catch (RuntimeException e) {
            Toast.makeText(this, tx("Не удалось открыть видео", "Cannot open video"), 1).show();
        }
    }

    /* JADX INFO: renamed from: lambda$showRecording$7$com-dofamine-oxide-MainActivity, reason: not valid java name */
    /* synthetic */ void m93lambda$showRecording$7$comdofamineoxideMainActivity(final AlertDialog alertDialog, final boolean z, DialogInterface dialogInterface) {
        polishDialog(alertDialog);
        alertDialog.getButton(-1).setOnClickListener(new View.OnClickListener() { // from class: com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda38
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.m94lambda$showRecording$8$comdofamineoxideMainActivity(alertDialog, z, view);
            }
        });
    }

    /* JADX INFO: renamed from: lambda$showRecording$8$com-dofamine-oxide-MainActivity, reason: not valid java name */
    /* synthetic */ void m94lambda$showRecording$8$comdofamineoxideMainActivity(AlertDialog alertDialog, boolean z, View view) {
        tap(view);
        alertDialog.dismiss();
        if (z) {
            startService(new Intent(this, (Class<?>) ScreenRecordService.class).setAction("com.dofamine.oxide.RECORD_STOP"));
        } else {
            requestRecording();
        }
    }

    private void continueRecordingRequest() {
        if (!hasAccess() || ScreenRecordService.SESSION.busy()) {
            this.capturePending = false;
            syncRecordUi();
            return;
        }
        if (Build.VERSION.SDK_INT < 29 && checkSelfPermission("android.permission.WRITE_EXTERNAL_STORAGE") != 0) {
            beforeSystemUi();
            requestPermissions(new String[]{"android.permission.WRITE_EXTERNAL_STORAGE"}, STORAGE_REQUEST);
            return;
        }
        if (recordingPrefs().getBoolean("mic", false) && checkSelfPermission("android.permission.RECORD_AUDIO") != 0) {
            beforeSystemUi();
            requestPermissions(new String[]{"android.permission.RECORD_AUDIO"}, MIC_REQUEST);
            return;
        }
        if (Build.VERSION.SDK_INT >= 33 && checkSelfPermission("android.permission.POST_NOTIFICATIONS") != 0 && !recordingPrefs().getBoolean("notification_asked", false)) {
            recordingPrefs().edit().putBoolean("notification_asked", true).apply();
            beforeSystemUi();
            requestPermissions(new String[]{"android.permission.POST_NOTIFICATIONS"}, NOTIFICATION_REQUEST);
            return;
        }
        MediaProjectionManager mediaProjectionManager = (MediaProjectionManager) getSystemService("media_projection");
        try {
            Intent intentCreateScreenCaptureIntent = Build.VERSION.SDK_INT >= 34 ? mediaProjectionManager.createScreenCaptureIntent(MediaProjectionConfig.createConfigForDefaultDisplay()) : mediaProjectionManager.createScreenCaptureIntent();
            beforeSystemUi();
            startActivityForResult(intentCreateScreenCaptureIntent, CAPTURE_REQUEST);
        } catch (RuntimeException e) {
            this.capturePending = false;
            syncRecordUi();
            Toast.makeText(this, tx("Запись экрана недоступна", "Screen capture unavailable"), 1).show();
        }
    }

    @Override // android.app.Activity
    public void onRequestPermissionsResult(int i, String[] strArr, int[] iArr) {
        super.onRequestPermissionsResult(i, strArr, iArr);
        if (i == 1732) {
            tools().permissionResult(iArr);
            return;
        }
        if ((i == MIC_REQUEST || i == STORAGE_REQUEST || i == NOTIFICATION_REQUEST) && this.capturePending) {
            if (i == NOTIFICATION_REQUEST || (iArr.length > 0 && iArr[0] == 0)) {
                continueRecordingRequest();
                return;
            }
            this.capturePending = false;
            syncRecordUi();
            Toast.makeText(this, tx("Разрешение не выдано", "Permission denied"), 1).show();
        }
    }

    @Override // android.app.Activity
    protected void onActivityResult(int i, int i2, Intent intent) {
        super.onActivityResult(i, i2, intent);
        if (i == 1730 || i == 1731 || i == 1733) {
            this.companionPending = false;
            syncRecordUi();
        }
        if (!tools().activityResult(i, i2, intent) && i == CAPTURE_REQUEST && this.capturePending) {
            this.capturePending = false;
            syncRecordUi();
            if (i2 != -1 || intent == null) {
                Toast.makeText(this, tx("Запись отменена", "Recording canceled"), 0).show();
                return;
            }
            if (ScreenRecordService.SESSION.busy()) {
                return;
            }
            try {
                this.recordCompletionBase = ScreenRecordService.SESSION.completions();
                startForegroundService(new Intent(this, (Class<?>) ScreenRecordService.class).setAction("com.dofamine.oxide.RECORD_START").putExtra("resultCode", i2).putExtra("consent", intent));
                this.recordWaitUntil = SystemClock.uptimeMillis() + 15000;
                this.recordHandler.post(this.awaitRecording);
            } catch (RuntimeException e) {
                Toast.makeText(this, tx("Не удалось запустить запись", "Could not start recording"), 1).show();
            }
        }
    }

    @Override // android.app.Activity
    protected void onNewIntent(Intent intent) {
        super.onNewIntent(intent);
        setIntent(intent);
        handlePanelIntent(intent, false);
    }

    private static String q(String str) {
        return "'" + str.replace("'", "'\\''") + "'";
    }

    private Process startSu(String str, File file, boolean z) throws IOException {
        String[] strArr = {ShellUtils.COMMAND_SU, "/system/bin/su", "/system/xbin/su"};
        IOException iOException = null;
        for (int i = 0; i < 3; i++) {
            String str2 = strArr[i];
            try {
                return (z ? new ProcessBuilder(str2) : new ProcessBuilder(str2, "-c", str)).redirectErrorStream(true).redirectOutput(file).start();
            } catch (IOException e) {
                if (iOException == null) {
                    iOException = e;
                } else {
                    iOException.addSuppressed(e);
                }
            }
        }
        throw new IOException(tx("Не удалось запустить su. Проверь доступ Dofamine в Magisk или KernelSU.", "Could not start su. Check Dofamine access in Magisk or KernelSU."), iOException);
    }

    private String rootDiagnostics() throws Exception {
        return root("if [ -f " + q(this.control + "/overlay.log") + " ]; then tail -n 100 " + q(this.control + "/overlay.log") + "; fi; echo 'Android touch feedback:'; settings --user current get system haptic_feedback_enabled; echo 'Recent vibration requests:'; dumpsys vibrator_manager 2>/dev/null | tail -n 100; echo 'Legacy vibrator:'; dumpsys vibrator 2>/dev/null | tail -n 40");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public String root(String str) throws Exception {
        return root(str, 30, false);
    }

    private String root(String str, int i, boolean z) throws Exception {
        if (this.nonRootTab) {
            throw new IOException("Root-команды недоступны в Non Root");
        }
        File fileCreateTempFile = File.createTempFile("dofamine-su-", ".txt", getCacheDir());
        Process process = null;
        iOException = null;
        iOException = null;
        IOException iOException = null;
        try {
            String str2 = "uid=$(/system/bin/id -u) || exit 78; if [ \"$uid\" != 0 ]; then printf '%s\\n' DOFAMINE_ROOT_DENIED; exit 77; fi; printf '%s\\n' DOFAMINE_ROOT_OK; " + str;
            Process processStartSu = startSu(str2, fileCreateTempFile, z);
            if (z) {
                try {
                    try {
                        OutputStream outputStream = processStartSu.getOutputStream();
                        try {
                            outputStream.write((str2 + "\nexit\n").getBytes(StandardCharsets.UTF_8));
                            if (outputStream != null) {
                                outputStream.close();
                            }
                        } catch (Throwable th) {
                            if (outputStream != null) {
                                try {
                                    outputStream.close();
                                } catch (Throwable th2) {
                                    th.addSuppressed(th2);
                                }
                            }
                            throw th;
                        }
                    } catch (Throwable th3) {
                        th = th3;
                        process = processStartSu;
                        if (process != null && process.isAlive()) {
                            process.destroyForcibly();
                        }
                        fileCreateTempFile.delete();
                        throw th;
                    }
                } catch (IOException e) {
                    iOException = e;
                }
            }
            if (!processStartSu.waitFor(i, TimeUnit.SECONDS)) {
                throw new IOException(tx("Истекло время ожидания root (с): ", "Root request timed out (s): ") + i);
            }
            FileInputStream fileInputStream = new FileInputStream(fileCreateTempFile);
            try {
                byte[] bArr = new byte[24000];
                int i2 = 0;
                while (i2 < 24000) {
                    int i3 = fileInputStream.read(bArr, i2, 24000 - i2);
                    if (i3 <= 0) {
                        break;
                    }
                    i2 += i3;
                }
                String strTrim = new String(bArr, 0, i2, StandardCharsets.UTF_8).trim();
                fileInputStream.close();
                Matcher matcher = Pattern.compile("(?m)^(DOFAMINE_ROOT_OK|DOFAMINE_ROOT_DENIED)\\r?$").matcher(strTrim);
                if (!matcher.find()) {
                    throw new IOException(tx("Root не выдан. Проверь разрешение Dofamine в Magisk или KernelSU. ", "Root access was not granted. Check Dofamine permissions in Magisk or KernelSU. ") + tx("Код ", "Exit code ") + processStartSu.exitValue() + ": " + strTrim, iOException);
                }
                if (matcher.group(1).equals(ROOT_DENIED)) {
                    throw new IOException(tx("Команда su запустилась без UID 0.", "The su command started without UID 0."));
                }
                String strTrim2 = (strTrim.substring(0, matcher.start()) + strTrim.substring(matcher.end())).trim();
                if (processStartSu.exitValue() != 0) {
                    throw new IOException(tx("Root подтверждён. Ошибка команды, код ", "Root confirmed. Command failed, exit code ") + processStartSu.exitValue() + ": " + strTrim2);
                }
                if (processStartSu != null && processStartSu.isAlive()) {
                    processStartSu.destroyForcibly();
                }
                fileCreateTempFile.delete();
                return strTrim2;
            } catch (Throwable th4) {
                try {
                    fileInputStream.close();
                } catch (Throwable th5) {
                    th4.addSuppressed(th5);
                }
                throw th4;
            }
        } catch (Throwable th6) {
            th = th6;
        }
    }

    /*  JADX ERROR: JadxRuntimeException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxRuntimeException: Can't find top splitter block for handler:B:50:0x012a
        	at jadx.core.utils.BlockUtils.getTopSplitterForHandler(BlockUtils.java:1478)
        	at jadx.core.dex.visitors.regions.maker.ExcHandlersRegionMaker.collectHandlerRegions(ExcHandlersRegionMaker.java:53)
        	at jadx.core.dex.visitors.regions.maker.ExcHandlersRegionMaker.process(ExcHandlersRegionMaker.java:38)
        	at jadx.core.dex.visitors.regions.RegionMakerVisitor.visit(RegionMakerVisitor.java:27)
        */
    private void showGameBuildChoice(final boolean r15) throws java.lang.Throwable {
        /*
            Method dump skipped, instruction units count: 300
            To view this dump change 'Code comments level' option to 'DEBUG'
        */
        throw new UnsupportedOperationException("Method not decompiled: com.dofamine.oxide.MainActivity.showGameBuildChoice(boolean):void");
    }

    /* JADX INFO: renamed from: lambda$showGameBuildChoice$0$com-dofamine-oxide-MainActivity, reason: not valid java name */
    /* synthetic */ void m67lambda$showGameBuildChoice$0$comdofamineoxideMainActivity(Dialog dialog, final GameBuild gameBuild, final boolean z, final boolean z2, View view) throws Throwable {
        tap(view);
        dialog.dismiss();
        prefs().edit().putString("game_build", gameBuild.id).apply();
        runTask(1, new Job() { // from class: com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda62
            @Override // com.dofamine.oxide.MainActivity.Job
            public final String execute() {
                return this.f$0.m68lambda$showGameBuildChoice$1$comdofamineoxideMainActivity(z, z2, gameBuild);
            }
        });
    }

    /* JADX INFO: renamed from: lambda$showGameBuildChoice$1$com-dofamine-oxide-MainActivity, reason: not valid java name */
    /* synthetic */ String m68lambda$showGameBuildChoice$1$comdofamineoxideMainActivity(boolean z, boolean z2, GameBuild gameBuild) throws Exception {
        return z ? UnifiedBridge.start(this, z2, gameBuild) : startOverlay(gameBuild, false, z2);
    }

    /* JADX INFO: renamed from: lambda$showGameBuildChoice$2$com-dofamine-oxide-MainActivity, reason: not valid java name */
    /* synthetic */ void m69lambda$showGameBuildChoice$2$comdofamineoxideMainActivity(Dialog dialog, DialogInterface dialogInterface) {
        if (this.gameBuildPicker == dialog) {
            this.gameBuildPicker = null;
        }
    }

    private String startOverlay(GameBuild gameBuild, boolean z, boolean z2) throws Exception {
        int iGeneration = KeyAccess.generation();
        if (hasAccess()) {
            if (z2) {
                new VipAccess(this).prepare();
            }
            if (KeyAccess.generation() == iGeneration && hasAccess()) {
                startForegroundService(new Intent(this, (Class<?>) OverlayService.class));
                try {
                    PackageInfo packageInfo = getPackageManager().getPackageInfo(GAME, 0);
                    if (!gameBuild.matches(packageInfo.versionName, Build.VERSION.SDK_INT >= 28 ? packageInfo.getLongVersionCode() : packageInfo.versionCode)) {
                        throw new IOException(tx("Выбран профиль ", "Selected profile ") + gameBuild.version + tx(", установлена ", ", installed ") + packageInfo.versionName + tx(". Выбери соответствующую версию.", ". Select the matching version."));
                    }
                    boolean z3 = false;
                    for (String str : Build.SUPPORTED_ABIS) {
                        if ("arm64-v8a".equals(str)) {
                            z3 = true;
                        }
                    }
                    if (!z3) {
                        throw new IOException(tx("нужен ARM64 Android", "ARM64 Android is required"));
                    }
                    File file = new File(getApplicationInfo().nativeLibraryDir, "libdofamine_exec.so");
                    if (!file.isFile()) {
                        throw new IOException(tx("ARM64-модуль отсутствует в APK", "ARM64 module is missing from the APK"));
                    }
                    if (z) {
                        return startVirtual(gameBuild, z2);
                    }
                    File file2 = new File(getFilesDir(), "root-vibration-session.sh");
                    InputStream inputStreamOpen = getAssets().open("root-vibration-session.sh");
                    try {
                        Files.copy(inputStreamOpen, file2.toPath(), StandardCopyOption.REPLACE_EXISTING);
                        if (inputStreamOpen != null) {
                            inputStreamOpen.close();
                        }
                        if (virtualWorker != null && virtualWorker.isAlive()) {
                            throw new IOException(tx("Сначала останови режим виртуалки.", "Stop virtual mode first."));
                        }
                        prefs().edit().putBoolean("virtual_mode", false).apply();
                        String str2 = gameBuild.id + (z2 ? "-vip" : "");
                        String strQ = q(this.control);
                        String strQ2 = q(this.control + "/ready");
                        String strQ3 = q(this.control + "/Dofamine");
                        String strQ4 = q(this.control + "/overlay.log");
                        String strQ5 = q(this.control + "/vibration-session.sh");
                        return root("set -eu; [ ! -L " + strQ + " ] || exit 1; mkdir -p " + strQ + "; [ \"$(stat -c %u " + strQ + ")\" = 0 ] || exit 1; chmod 700 " + strQ + "; if [ -f " + strQ2 + " ]; then pid=$(cat " + strQ2 + "); case \"$pid\" in ''|*[!0-9]*) ;; *) if kill -0 \"$pid\" 2>/dev/null; then if cmp -s " + q(file.getAbsolutePath()) + " \"/proc/$pid/exe\" && [ \"$(cat " + q(this.control + "/game.profile") + " 2>/dev/null)\" = " + q(str2) + " ]; then echo 'Меню уже запущено'; exit 0; fi; touch " + q(this.control + "/stop") + "; n=0; while kill -0 \"$pid\" 2>/dev/null && [ \"$n\" -lt 8 ]; do sleep 1; n=$((n+1)); done; if kill -0 \"$pid\" 2>/dev/null; then echo 'Старая версия не завершилась'; exit 1; fi; fi ;; esac; fi; n=0; while [ -f " + q(this.control + "/vibration.guard.pid") + " ] && [ \"$n\" -lt 5 ]; do sleep 1; n=$((n+1)); done; cp " + q(file.getAbsolutePath()) + " " + strQ3 + ".new; chmod 700 " + strQ3 + ".new; mv -f " + strQ3 + ".new " + strQ3 + "; cp " + q(file2.getAbsolutePath()) + " " + strQ5 + "; chmod 700 " + strQ5 + "; rm -f " + q(this.control + "/stop") + " " + strQ2 + "; printf '%s\\n' " + q(str2) + " > " + q(this.control + "/game.profile") + "; nohup /system/bin/sh " + strQ5 + " " + strQ + " " + strQ3 + " --live " + (z2 ? "--vip " : "") + "--game-build " + q(gameBuild.id) + " --game-package " + q(GAME) + " --apk-path " + q(getApplicationInfo().sourceDir) + " --control-dir " + strQ + " --access-file " + q(accessFile().getAbsolutePath()) + " --record-state-file " + q(new File(getFilesDir(), "recording.status").getAbsolutePath()) + " > " + strQ4 + " 2>&1 < /dev/null & child=$!; n=0; while [ \"$n\" -lt 10 ]; do if [ -s " + strQ2 + " ] && kill -0 \"$child\" 2>/dev/null; then echo 'Dofamine: меню запущено. Профиль Oxide подключён.'; exit 0; fi; if ! kill -0 \"$child\" 2>/dev/null; then tail -n 30 " + strQ4 + "; exit 1; fi; sleep 1; n=$((n+1)); done; touch " + q(this.control + "/stop") + "; echo 'Меню не подтвердило запуск за 10 секунд. Остановка запрошена.'; tail -n 30 " + strQ4 + "; exit 1");
                    } catch (Throwable th) {
                        if (inputStreamOpen == null) {
                            throw th;
                        }
                        try {
                            inputStreamOpen.close();
                            throw th;
                        } catch (Throwable th2) {
                            th.addSuppressed(th2);
                            throw th;
                        }
                    }
                } catch (PackageManager.NameNotFoundException e) {
                    throw new IOException(tx("Не найден пакет игры: ", "Game package not found: ") + GAME);
                }
            }
        }
        throw new IOException(tx("Сначала введи ключ", "Enter the key first"));
    }

    private File virtualDir() {
        return new File(getFilesDir(), "virtual-runtime");
    }

    private String virtualLog() {
        StringBuilder sb = new StringBuilder(virtualResult == null ? "" : virtualResult);
        if (Build.VERSION.SDK_INT >= 30) {
            try {
                ActivityManager activityManager = (ActivityManager) getSystemService(ActivityManager.class);
                sb.append("\nAndroid process exits:\n");
                for (ApplicationExitInfo applicationExitInfo : activityManager.getHistoricalProcessExitReasons(null, 0, 5)) {
                    sb.append(applicationExitInfo.getTimestamp()).append(" ").append(applicationExitInfo.getProcessName()).append(" reason=").append(applicationExitInfo.getReason()).append(" status=").append(applicationExitInfo.getStatus()).append(" pss_kb=").append(applicationExitInfo.getPss()).append(" ").append(applicationExitInfo.getDescription()).append(ShellUtils.COMMAND_LINE_END);
                }
            } catch (RuntimeException e) {
                sb.append("\nExit history unavailable: ").append(e.getClass().getSimpleName());
            }
        }
        return sb.toString();
    }

    /* JADX WARN: Code restructure failed: missing block: B:16:0x0056, code lost:
    
        if (android.system.OsConstants.S_ISREG(r3.st_mode) == false) goto L17;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct code enable 'Show inconsistent code' option in preferences
    */
    private java.lang.String nativePath(java.io.File r9, boolean r10) {
        /*
            r8 = this;
            java.lang.String r9 = r9.getAbsolutePath()
            int r0 = android.system.OsConstants.O_RDONLY
            int r1 = android.system.OsConstants.O_CLOEXEC
            r0 = r0 | r1
            int r1 = android.system.OsConstants.O_NOFOLLOW
            r0 = r0 | r1
            r1 = 0
            java.io.FileDescriptor r0 = android.system.Os.open(r9, r0, r1)     // Catch: android.system.ErrnoException -> L9a java.io.IOException -> L9c
            android.os.ParcelFileDescriptor r1 = android.os.ParcelFileDescriptor.dup(r0)     // Catch: java.lang.Throwable -> L95
            java.lang.StringBuilder r2 = new java.lang.StringBuilder     // Catch: java.lang.Throwable -> L89
            r2.<init>()     // Catch: java.lang.Throwable -> L89
            java.lang.String r3 = "/proc/self/fd/"
            java.lang.StringBuilder r2 = r2.append(r3)     // Catch: java.lang.Throwable -> L89
            int r3 = r1.getFd()     // Catch: java.lang.Throwable -> L89
            java.lang.StringBuilder r2 = r2.append(r3)     // Catch: java.lang.Throwable -> L89
            java.lang.String r2 = r2.toString()     // Catch: java.lang.Throwable -> L89
            java.lang.String r2 = android.system.Os.readlink(r2)     // Catch: java.lang.Throwable -> L89
            java.lang.String r3 = "/"
            boolean r3 = r2.startsWith(r3)     // Catch: java.lang.Throwable -> L89
            if (r3 == 0) goto L80
            java.lang.String r3 = " (deleted)"
            boolean r3 = r2.endsWith(r3)     // Catch: java.lang.Throwable -> L89
            if (r3 == 0) goto L41
            goto L80
        L41:
            android.system.StructStat r3 = android.system.Os.fstat(r0)     // Catch: java.lang.Throwable -> L89
            if (r10 == 0) goto L50
            int r10 = r3.st_mode     // Catch: java.lang.Throwable -> L89
            boolean r10 = android.system.OsConstants.S_ISDIR(r10)     // Catch: java.lang.Throwable -> L89
            if (r10 != 0) goto L61
            goto L58
        L50:
            int r10 = r3.st_mode     // Catch: java.lang.Throwable -> L89
            boolean r10 = android.system.OsConstants.S_ISREG(r10)     // Catch: java.lang.Throwable -> L89
            if (r10 != 0) goto L61
        L58:
            if (r1 == 0) goto L5d
            r1.close()     // Catch: java.lang.Throwable -> L95
        L5d:
            android.system.Os.close(r0)     // Catch: android.system.ErrnoException -> L9a java.io.IOException -> L9c
            return r9
        L61:
            android.system.StructStat r10 = android.system.Os.lstat(r2)     // Catch: java.lang.Throwable -> L89
            long r4 = r3.st_dev     // Catch: java.lang.Throwable -> L89
            long r6 = r10.st_dev     // Catch: java.lang.Throwable -> L89
            int r4 = (r4 > r6 ? 1 : (r4 == r6 ? 0 : -1))
            if (r4 != 0) goto L76
            long r3 = r3.st_ino     // Catch: java.lang.Throwable -> L89
            long r5 = r10.st_ino     // Catch: java.lang.Throwable -> L89
            int r10 = (r3 > r5 ? 1 : (r3 == r5 ? 0 : -1))
            if (r10 != 0) goto L76
            goto L77
        L76:
            r2 = r9
        L77:
            if (r1 == 0) goto L7c
            r1.close()     // Catch: java.lang.Throwable -> L95
        L7c:
            android.system.Os.close(r0)     // Catch: android.system.ErrnoException -> L9a java.io.IOException -> L9c
            return r2
        L80:
            if (r1 == 0) goto L85
            r1.close()     // Catch: java.lang.Throwable -> L95
        L85:
            android.system.Os.close(r0)     // Catch: android.system.ErrnoException -> L9a java.io.IOException -> L9c
            return r9
        L89:
            r10 = move-exception
            if (r1 == 0) goto L94
            r1.close()     // Catch: java.lang.Throwable -> L90
            goto L94
        L90:
            r1 = move-exception
            r10.addSuppressed(r1)     // Catch: java.lang.Throwable -> L95
        L94:
            throw r10     // Catch: java.lang.Throwable -> L95
        L95:
            r10 = move-exception
            android.system.Os.close(r0)     // Catch: android.system.ErrnoException -> L9a java.io.IOException -> L9c
            throw r10     // Catch: android.system.ErrnoException -> L9a java.io.IOException -> L9c
        L9a:
            r10 = move-exception
            goto L9d
        L9c:
            r10 = move-exception
        L9d:
            return r9
        */
        throw new UnsupportedOperationException("Method not decompiled: com.dofamine.oxide.MainActivity.nativePath(java.io.File, boolean):java.lang.String");
    }

    private String startVirtual(final GameBuild gameBuild, final boolean z) throws Exception {
        if (!hasAccess()) {
            throw new IOException("Local access required.");
        }
        if (!android.provider.Settings.canDrawOverlays(this)) {
            runOnUiThread(new Runnable() { // from class: com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda20
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.m123lambda$startVirtual$0$comdofamineoxideMainActivity();
                }
            });
            throw new IOException(tx("Разреши показ поверх других приложений и повтори запуск.", "Allow display over other apps and start again."));
        }
        Thread thread = virtualWorker;
        if (thread != null && thread.isAlive()) {
            throw new IOException(tx("Виртуальный модуль уже запущен.", "The virtual module is already running."));
        }
        File fileVirtualDir = virtualDir();
        if (!fileVirtualDir.mkdir() && !fileVirtualDir.isDirectory()) {
            throw new IOException(tx("Не удалось создать каталог виртуального режима.", "Could not create the virtual runtime directory."));
        }
        Os.chmod(fileVirtualDir.getAbsolutePath(), 448);
        File file = new File(fileVirtualDir, "ready");
        File file2 = new File(fileVirtualDir, "stop");
        Files.deleteIfExists(file.toPath());
        Files.deleteIfExists(file2.toPath());
        prefs().edit().putBoolean("virtual_mode", true).apply();
        final String strNativePath = nativePath(fileVirtualDir, true);
        final String strNativePath2 = nativePath(accessFile(), false);
        virtualResult = "";
        final VirtualOverlay virtualOverlay = new VirtualOverlay(this, file2);
        Thread thread2 = new Thread(new Runnable() { // from class: com.dofamine.oxide.MainActivity$$ExternalSyntheticLambda21
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m124lambda$startVirtual$1$comdofamineoxideMainActivity(gameBuild, z, strNativePath, strNativePath2, virtualOverlay);
            }
        }, "dofamine-virtual");
        virtualWorker = thread2;
        thread2.start();
        for (int i = 0; i < 40; i++) {
            thread2.join(250L);
            if (!thread2.isAlive()) {
                throw new IOException(virtualResult);
            }
            if (file.isFile() && file.length() > 0) {
                virtualOverlay.startInput();
                return tx("Виртуальный модуль запущен в лоадере.", "Virtual module started inside the launcher.");
            }
        }
        file2.createNewFile();
        virtualOverlay.close();
        throw new IOException(tx("JNI-модуль не подтвердил запуск. Остановка запрошена.", "JNI module did not confirm startup. Stop requested."));
    }

    /* JADX INFO: renamed from: lambda$startVirtual$0$com-dofamine-oxide-MainActivity, reason: not valid java name */
    /* synthetic */ void m123lambda$startVirtual$0$comdofamineoxideMainActivity() {
        try {
            openOutside(new Intent("android.settings.action.MANAGE_OVERLAY_PERMISSION", Uri.parse("package:" + getPackageName())));
        } catch (RuntimeException e) {
        }
    }

    /* JADX INFO: renamed from: lambda$startVirtual$1$com-dofamine-oxide-MainActivity, reason: not valid java name */
    /* synthetic */ void m124lambda$startVirtual$1$comdofamineoxideMainActivity(GameBuild gameBuild, boolean z, String str, String str2, VirtualOverlay virtualOverlay) {
        String strTx;
        try {
            try {
                int iVirtualRun = LicenseBridge.virtualRun(gameBuild.id + (z ? "-vip" : ""), str, str2, virtualOverlay.awaitSurface());
                virtualOverlay.close();
                switch (iVirtualRun) {
                    case 64:
                        strTx = tx("Приватный каталог недоступен из JNI.", "Private directory unavailable from JNI.");
                        break;
                    case 65:
                    case 66:
                    case 67:
                    case 68:
                    case 69:
                    case 76:
                    default:
                        strTx = tx("Модуль завершился.", "Module stopped.");
                        break;
                    case 70:
                        strTx = tx("Не удалось создать поверхность оверлея.", "Could not create the overlay surface.");
                        break;
                    case 71:
                        strTx = tx("Недоступен ввод через /dev/input.", "Input through /dev/input is unavailable.");
                        break;
                    case 72:
                        strTx = LicenseBridge.virtualProbe(gameBuild == GameBuild.BETA);
                        if ("Oxide PID not visible".equals(strTx)) {
                            virtualResult = tx("Oxide не запущен, запустите игру", "Oxide is not running. Launch the game.");
                            return;
                        }
                        break;
                    case 73:
                        strTx = tx("Каталог занят или недоступен для записи.", "The runtime directory is busy or not writable.");
                        break;
                    case 74:
                        strTx = tx("Графический интерфейс системы недоступен процессу лоадера.", "System graphics interface unavailable to the launcher process.");
                        break;
                    case 75:
                        strTx = tx("JNI-модуль не загрузился.", "JNI module did not load.");
                        break;
                    case 77:
                        strTx = tx("JNI-модуль не смог прочитать активацию.", "JNI module could not read the activation receipt.");
                        break;
                }
                virtualResult = tx("JNI, код ", "JNI, code ") + iVirtualRun + ". " + strTx;
            } catch (Exception e) {
                virtualResult = "Android overlay: " + e;
                virtualOverlay.close();
            }
        } catch (Throwable th) {
            virtualOverlay.close();
            throw th;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: stopOverlay, reason: merged with bridge method [inline-methods] */
    public String m103lambda$showRoot$7$comdofamineoxideMainActivity() throws Exception {
        if (prefs().getBoolean("virtual_mode", false)) {
            File fileVirtualDir = virtualDir();
            Thread thread = virtualWorker;
            if (fileVirtualDir.isDirectory()) {
                new File(fileVirtualDir, "stop").createNewFile();
            }
            if (thread != null) {
                thread.join(CoroutineLiveDataKt.DEFAULT_TIMEOUT);
                if (thread.isAlive()) {
                    return tx("Остановка запрошена.", "Stop requested.");
                }
            }
            return tx("Виртуальный модуль остановлен.", "Virtual module stopped.");
        }
        return root("set -eu; if [ ! -d " + q(this.control) + " ]; then echo 'Меню не запущено'; exit 0; fi; touch " + q(this.control + "/stop") + "; n=0; while [ -f " + q(this.control + "/ready") + " ] && [ \"$n\" -lt 5 ]; do sleep 1; n=$((n+1)); done; if [ -f " + q(this.control + "/ready") + " ]; then echo 'Остановка запрошена; завершение ещё не подтверждено.'; else n=0; while [ -f " + q(this.control + "/vibration.guard.pid") + " ] && [ \"$n\" -lt 5 ]; do sleep 1; n=$((n+1)); done; if [ -f " + q(this.control + "/vibration-session.sh") + " ]; then /system/bin/sh " + q(this.control + "/vibration-session.sh") + " --restore " + q(this.control) + "; fi; echo 'Меню остановлено'; fi");
    }
}
