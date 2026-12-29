package com.dofamine.oxide;

import android.R;
import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.graphics.SurfaceTexture;
import android.graphics.Typeface;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.hardware.input.InputManager;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.util.DisplayMetrics;
import android.util.Log;
import android.view.MotionEvent;
import android.view.Surface;
import android.view.TextureView;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.WindowManager;
import android.widget.ImageButton;
import android.widget.ImageView;
import android.widget.TextView;
import android.widget.Toast;
import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.TimeUnit;

/* JADX INFO: loaded from: classes3.dex */
final class VirtualOverlay {
    private static final OverlayVisibilityPolicy VISIBILITY = new OverlayVisibilityPolicy();
    private static volatile VirtualOverlay current;
    private int attachAttempts;
    private boolean attached;
    private TextView climb;
    private boolean closed;
    private final Context context;
    private volatile Exception failure;
    private boolean flying;
    private TextView freecam;
    private boolean fullVisuals;
    private final Activity gameActivity;
    private final int[] gameOrigin;
    private final Handler handler;
    private final int[] inputBounds;
    private WindowManager.LayoutParams inputParams;
    private View inputView;
    private float lastLookX;
    private float lastLookY;
    private int lookId;
    private float lookX;
    private float lookY;
    private WindowManager manager;
    private boolean menuOpen;
    private int moveId;
    private float moveStartX;
    private float moveStartY;
    private float moveX;
    private float moveY;
    private ImageButton opener;
    private int openerX;
    private int openerY;
    private WindowManager.LayoutParams params;
    private boolean pointerDown;
    private final CountDownLatch ready;
    private int screenHeight;
    private int screenWidth;
    private final File stop;
    private volatile Surface surface;
    private final Runnable sync;
    private TextView teleport;
    private boolean touchable;
    private TextureView view;
    private float visualAlpha;

    static boolean windowsHidden() {
        return VISIBILITY.hidden();
    }

    static void setLauncherVisible(boolean z) {
        VISIBILITY.launcher(z);
        refreshVisibility();
    }

    static void toggleWindows() {
        VISIBILITY.toggle();
        refreshVisibility();
    }

    static /* synthetic */ void lambda$refreshVisibility$0(VirtualOverlay virtualOverlay) {
        if (virtualOverlay.closed || !virtualOverlay.attached) {
            return;
        }
        try {
            virtualOverlay.applyWindowVisibility();
            virtualOverlay.refreshNotification();
        } catch (LinkageError | RuntimeException e) {
            virtualOverlay.failAndClose(e);
        }
    }

    private static void refreshVisibility() {
        final VirtualOverlay virtualOverlay = current;
        if (virtualOverlay != null) {
            virtualOverlay.handler.post(new Runnable() { // from class: com.dofamine.oxide.VirtualOverlay$$ExternalSyntheticLambda1
                @Override // java.lang.Runnable
                public final void run() {
                    VirtualOverlay.lambda$refreshVisibility$0(this.f$0);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void refreshNotification() {
        if (this.gameActivity != null) {
            return;
        }
        try {
            this.context.startService(new Intent(this.context, (Class<?>) OverlayService.class).setAction("refresh"));
        } catch (RuntimeException e) {
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void applyWindowVisibility() {
        boolean zHidden = VISIBILITY.hidden();
        LicenseBridge.virtualSuspend(zHidden);
        if (zHidden) {
            LicenseBridge.virtualAction(1, false);
        }
        if (zHidden && this.params != null && this.view != null) {
            placeRender(VirtualOverlayLayout.render(this.screenWidth, this.screenHeight, false, false, false, true, null));
        }
        if (zHidden && this.touchable) {
            this.manager.removeView(this.inputView);
            this.touchable = false;
            this.pointerDown = false;
            LicenseBridge.virtualPointer(0.0f, 0.0f, false);
            resetFlight();
        }
        View[] viewArr = {this.opener, this.freecam, this.climb, this.teleport};
        for (int i = 0; i < 4; i++) {
            View view = viewArr[i];
            if (view != null) {
                WindowManager.LayoutParams layoutParams = (WindowManager.LayoutParams) view.getLayoutParams();
                float f = zHidden ? 0.0f : 1.0f;
                int i2 = layoutParams.flags;
                int i3 = zHidden ? i2 | 16 : i2 & (-17);
                if (layoutParams.alpha != f || layoutParams.flags != i3) {
                    layoutParams.alpha = f;
                    layoutParams.flags = i3;
                    this.manager.updateViewLayout(view, layoutParams);
                }
            }
        }
    }

    VirtualOverlay(Context context, File file) {
        this(context, file, null);
    }

    VirtualOverlay(Context context, File file, Activity activity) {
        this.gameOrigin = new int[2];
        this.handler = new Handler(Looper.getMainLooper());
        this.ready = new CountDownLatch(1);
        this.visualAlpha = 1.0f;
        this.inputBounds = new int[4];
        this.moveId = -1;
        this.lookId = -1;
        this.openerX = -1;
        this.openerY = -1;
        this.sync = new Runnable() { // from class: com.dofamine.oxide.VirtualOverlay.1
            @Override // java.lang.Runnable
            public void run() {
                if (VirtualOverlay.this.closed || !VirtualOverlay.this.attached) {
                    return;
                }
                try {
                    if (LicenseBridge.virtualHideRequested() && !VirtualOverlay.VISIBILITY.hidden()) {
                        VirtualOverlay.VISIBILITY.toggle();
                        VirtualOverlay.this.refreshNotification();
                    }
                    VirtualOverlay.this.applyWindowVisibility();
                    if (VirtualOverlay.VISIBILITY.hidden()) {
                        VirtualOverlay.this.handler.postDelayed(this, 60L);
                        return;
                    }
                    try {
                        boolean zVirtualMenuOpen = LicenseBridge.virtualMenuOpen();
                        int iVirtualFreecamState = LicenseBridge.virtualFreecamState();
                        boolean z = (iVirtualFreecamState & 2) != 0;
                        if (VirtualOverlay.this.flying && !z) {
                            VirtualOverlay.this.resetFlight();
                        }
                        VirtualOverlay.this.flying = z;
                        VirtualOverlay.this.menuOpen = zVirtualMenuOpen;
                        VirtualOverlay.this.fullVisuals = LicenseBridge.virtualFullVisuals();
                        VirtualOverlay.this.syncInput(zVirtualMenuOpen, VirtualOverlay.this.flying);
                        if (VirtualOverlay.this.opener == null) {
                            VirtualOverlay.this.addOpener();
                        }
                        int i = iVirtualFreecamState & 1;
                        if (i != 0 && VirtualOverlay.this.freecam == null) {
                            VirtualOverlay.this.addFreecam();
                        }
                        if (i == 0 && VirtualOverlay.this.freecam != null) {
                            VirtualOverlay.this.removeFreecam();
                        }
                        int i2 = iVirtualFreecamState & 4;
                        if (i2 != 0 && VirtualOverlay.this.climb == null) {
                            VirtualOverlay.this.climb = VirtualOverlay.this.addAction("UP", 1, 1);
                        }
                        if (i2 == 0 && VirtualOverlay.this.climb != null) {
                            LicenseBridge.virtualAction(1, false);
                            VirtualOverlay.this.manager.removeView(VirtualOverlay.this.climb);
                            VirtualOverlay.this.climb = null;
                        }
                        int i3 = iVirtualFreecamState & 8;
                        if (i3 != 0 && VirtualOverlay.this.teleport == null) {
                            VirtualOverlay.this.teleport = VirtualOverlay.this.addAction("TP", 2, 2);
                        }
                        if (i3 == 0 && VirtualOverlay.this.teleport != null) {
                            VirtualOverlay.this.manager.removeView(VirtualOverlay.this.teleport);
                            VirtualOverlay.this.teleport = null;
                        }
                        if (VirtualOverlay.this.freecam != null) {
                            VirtualOverlay.this.freecam.setSelected(VirtualOverlay.this.flying);
                            VirtualOverlay.this.freecam.setText(VirtualOverlay.this.flying ? "FC ON" : "FC");
                            VirtualOverlay.this.freecam.setContentDescription(VirtualOverlay.this.flying ? "Выключить фрикам" : "Включить фрикам");
                        }
                        VirtualOverlay.this.handler.postDelayed(this, (zVirtualMenuOpen || VirtualOverlay.this.flying) ? 16L : 32L);
                    } catch (LinkageError | RuntimeException e) {
                        VirtualOverlay.this.failAndClose(e);
                    }
                } catch (LinkageError | RuntimeException e2) {
                    VirtualOverlay.this.failAndClose(e2);
                }
            }
        };
        this.context = context.getApplicationContext();
        current = this;
        this.gameActivity = activity;
        this.stop = file;
    }

    Surface awaitSurface() throws Exception {
        this.handler.post(new VirtualOverlay$$ExternalSyntheticLambda0(this));
        if (!this.ready.await(20L, TimeUnit.SECONDS)) {
            throw new IOException("Game menu surface timed out.");
        }
        if (this.failure != null) {
            throw this.failure;
        }
        if (this.surface == null || !this.surface.isValid()) {
            throw new IOException("Android overlay surface unavailable.");
        }
        return this.surface;
    }

    void startInput() {
        this.handler.post(this.sync);
    }

    void close() {
        this.handler.post(new Runnable() { // from class: com.dofamine.oxide.VirtualOverlay$$ExternalSyntheticLambda4
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.remove();
            }
        });
    }

    private WindowManager.LayoutParams window(int i, int i2, int i3) {
        WindowManager.LayoutParams layoutParams = new WindowManager.LayoutParams(i, i2, this.gameActivity == null ? 2038 : 1000, i3 | 16777224, -3);
        if (this.gameActivity != null) {
            layoutParams.token = this.gameActivity.getWindow().getDecorView().getWindowToken();
        }
        layoutParams.gravity = 51;
        if (Build.VERSION.SDK_INT >= 28) {
            layoutParams.layoutInDisplayCutoutMode = 1;
        }
        return layoutParams;
    }

    private void updateSize() {
        if (this.gameActivity != null) {
            View decorView = this.gameActivity.getWindow().getDecorView();
            if (decorView.getWidth() > 0 && decorView.getHeight() > 0) {
                this.screenWidth = decorView.getWidth();
                this.screenHeight = decorView.getHeight();
                decorView.getLocationOnScreen(this.gameOrigin);
                return;
            }
        }
        DisplayMetrics displayMetrics = new DisplayMetrics();
        this.manager.getDefaultDisplay().getRealMetrics(displayMetrics);
        this.screenWidth = displayMetrics.widthPixels;
        this.screenHeight = displayMetrics.heightPixels;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void show() {
        if (this.closed) {
            return;
        }
        try {
            if (this.gameActivity != null) {
                if (this.gameActivity.isFinishing() || this.gameActivity.isDestroyed()) {
                    throw new IOException("Game window closed");
                }
                if (this.gameActivity.getWindow().getDecorView().getWindowToken() == null) {
                    int i = this.attachAttempts + 1;
                    this.attachAttempts = i;
                    if (i >= 200) {
                        throw new IOException("Game window is not attached");
                    }
                    this.handler.postDelayed(new VirtualOverlay$$ExternalSyntheticLambda0(this), 50L);
                    return;
                }
            }
            this.manager = this.gameActivity == null ? (WindowManager) this.context.getSystemService(WindowManager.class) : this.gameActivity.getWindowManager();
            if (this.manager == null) {
                throw new IOException("Android WindowManager unavailable.");
            }
            updateSize();
            LicenseBridge.virtualViewport(this.screenWidth, this.screenHeight, 0, 0);
            if (this.gameActivity == null && Build.VERSION.SDK_INT >= 31) {
                InputManager inputManager = (InputManager) this.context.getSystemService(InputManager.class);
                this.visualAlpha = inputManager == null ? 0.0f : OverlayOpacity.renderAlpha(inputManager.getMaximumObscuringOpacityForTouch());
            }
            this.view = new TextureView(this.context);
            this.view.setOpaque(false);
            this.view.setSurfaceTextureListener(new TextureView.SurfaceTextureListener() { // from class: com.dofamine.oxide.VirtualOverlay.2
                @Override // android.view.TextureView.SurfaceTextureListener
                public void onSurfaceTextureAvailable(SurfaceTexture surfaceTexture, int i2, int i3) {
                    VirtualOverlay.this.surface = new Surface(surfaceTexture);
                    VirtualOverlay.this.ready.countDown();
                }

                @Override // android.view.TextureView.SurfaceTextureListener
                public void onSurfaceTextureSizeChanged(SurfaceTexture surfaceTexture, int i2, int i3) {
                }

                @Override // android.view.TextureView.SurfaceTextureListener
                public boolean onSurfaceTextureDestroyed(SurfaceTexture surfaceTexture) {
                    if (VirtualOverlay.this.closed) {
                        return true;
                    }
                    VirtualOverlay.this.stopAndClose();
                    return true;
                }

                @Override // android.view.TextureView.SurfaceTextureListener
                public void onSurfaceTextureUpdated(SurfaceTexture surfaceTexture) {
                }
            });
            this.inputView = new View(this.context);
            this.inputView.setOnTouchListener(new View.OnTouchListener() { // from class: com.dofamine.oxide.VirtualOverlay$$ExternalSyntheticLambda3
                @Override // android.view.View.OnTouchListener
                public final boolean onTouch(View view, MotionEvent motionEvent) {
                    return this.f$0.m136lambda$show$0$comdofamineoxideVirtualOverlay(view, motionEvent);
                }
            });
            this.params = window(1, 1, 272);
            this.params.alpha = 0.0f;
            LicenseBridge.virtualSuspend(VISIBILITY.hidden());
            this.manager.addView(this.view, this.params);
            this.attached = true;
            if (this.gameActivity == null) {
                this.context.startForegroundService(new Intent(this.context, (Class<?>) OverlayService.class).putExtra("stop", this.stop.getAbsolutePath()));
            }
        } catch (Exception | LinkageError e) {
            this.failure = new IOException("Не удалось создать окно меню: " + e.getMessage(), e);
            this.ready.countDown();
            remove();
        }
    }

    /* JADX INFO: renamed from: lambda$show$0$com-dofamine-oxide-VirtualOverlay, reason: not valid java name */
    /* synthetic */ boolean m136lambda$show$0$comdofamineoxideVirtualOverlay(View view, MotionEvent motionEvent) {
        MotionEvent motionEventObtain = MotionEvent.obtain(motionEvent);
        motionEventObtain.offsetLocation((motionEvent.getRawX() - motionEvent.getX()) - this.gameOrigin[0], (motionEvent.getRawY() - motionEvent.getY()) - this.gameOrigin[1]);
        try {
            if (this.flying && !this.menuOpen) {
                return flightTouch(motionEventObtain);
            }
            int actionMasked = motionEventObtain.getActionMasked();
            if (actionMasked == 0) {
                this.pointerDown = true;
            }
            if (actionMasked == 1 || actionMasked == 3) {
                this.pointerDown = false;
            }
            if (actionMasked == 0 || actionMasked == 2 || actionMasked == 1 || actionMasked == 3) {
                LicenseBridge.virtualPointer(motionEventObtain.getX(), motionEventObtain.getY(), actionMasked == 0 || actionMasked == 2);
            }
            return true;
        } finally {
            motionEventObtain.recycle();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void syncInput(boolean z, boolean z2) {
        updateSize();
        LicenseBridge.virtualInputBounds(this.inputBounds);
        VirtualOverlayLayout virtualOverlayLayoutRender = VirtualOverlayLayout.render(this.screenWidth, this.screenHeight, z, z2, this.fullVisuals, VISIBILITY.hidden(), this.inputBounds);
        VirtualOverlayLayout virtualOverlayLayoutInput = VirtualOverlayLayout.input(this.screenWidth, this.screenHeight, z, z2, VISIBILITY.hidden(), this.inputBounds);
        placeRender(virtualOverlayLayoutRender);
        int i = virtualOverlayLayoutInput.x;
        int i2 = virtualOverlayLayoutInput.y;
        int i3 = virtualOverlayLayoutInput.width;
        int i4 = virtualOverlayLayoutInput.height;
        if (!virtualOverlayLayoutInput.inputActive) {
            if (this.touchable) {
                this.manager.removeView(this.inputView);
                this.touchable = false;
                this.pointerDown = false;
                LicenseBridge.virtualPointer(0.0f, 0.0f, false);
                return;
            }
            return;
        }
        if (this.touchable) {
            if (this.pointerDown) {
                return;
            }
            if (this.inputParams.x != i || this.inputParams.y != i2 || this.inputParams.width != i3 || this.inputParams.height != i4) {
                this.inputParams.x = i;
                this.inputParams.y = i2;
                this.inputParams.width = i3;
                this.inputParams.height = i4;
                this.manager.updateViewLayout(this.inputView, this.inputParams);
                return;
            }
            return;
        }
        this.inputParams = window(i3, i4, 288);
        this.inputParams.alpha = 1.0f;
        this.inputParams.x = i;
        this.inputParams.y = i2;
        this.manager.addView(this.inputView, this.inputParams);
        this.touchable = true;
        raiseControls();
    }

    private void placeRender(VirtualOverlayLayout virtualOverlayLayout) {
        LicenseBridge.virtualViewport(this.screenWidth, this.screenHeight, virtualOverlayLayout.x, virtualOverlayLayout.y);
        float f = virtualOverlayLayout.renderVisible ? this.visualAlpha : 0.0f;
        if (this.params.width != virtualOverlayLayout.width || this.params.height != virtualOverlayLayout.height || this.params.x != virtualOverlayLayout.x || this.params.y != virtualOverlayLayout.y || this.params.alpha != f) {
            this.params.width = virtualOverlayLayout.width;
            this.params.height = virtualOverlayLayout.height;
            this.params.x = virtualOverlayLayout.x;
            this.params.y = virtualOverlayLayout.y;
            this.params.alpha = f;
            this.manager.updateViewLayout(this.view, this.params);
        }
    }

    private void raiseControls() {
        View[] viewArr = {this.opener, this.freecam, this.climb, this.teleport};
        for (int i = 0; i < 4; i++) {
            View view = viewArr[i];
            if (view != null) {
                WindowManager.LayoutParams layoutParams = (WindowManager.LayoutParams) view.getLayoutParams();
                this.manager.removeViewImmediate(view);
                this.manager.addView(view, layoutParams);
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void addFreecam() {
        this.freecam = addAction("FC", 0, 0);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public TextView addAction(final String str, final int i, int i2) {
        final TextView textView = new TextView(this.context);
        textView.setText(str);
        textView.setTextColor(-856577);
        textView.setTextSize(12.0f);
        textView.setTypeface(Typeface.DEFAULT_BOLD);
        textView.setGravity(17);
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(-300345564);
        gradientDrawable.setCornerRadius(18.0f);
        gradientDrawable.setStroke(2, -6651659);
        textView.setBackground(gradientDrawable);
        final int iRound = Math.round(Math.max(56.0f, Math.min(80.0f, (this.screenWidth * 64.0f) / 1920.0f)));
        final WindowManager.LayoutParams layoutParamsWindow = window(iRound, iRound, 32);
        final SharedPreferences sharedPreferences = this.context.getSharedPreferences("overlay-positions", 0);
        layoutParamsWindow.x = clamp(sharedPreferences.getInt(str + "x", this.screenWidth - (iRound * 2)), this.screenWidth - iRound);
        layoutParamsWindow.y = clamp(sharedPreferences.getInt(str + "y", ((i2 * 2) + 2) * iRound), this.screenHeight - iRound);
        textView.setOnTouchListener(new View.OnTouchListener(this) { // from class: com.dofamine.oxide.VirtualOverlay.3
            boolean dragged;
            int px;
            int py;
            final /* synthetic */ VirtualOverlay this$0;
            float x;
            float y;

            {
                this.this$0 = this;
            }

            @Override // android.view.View.OnTouchListener
            public boolean onTouch(View view, MotionEvent motionEvent) {
                switch (motionEvent.getActionMasked()) {
                    case 0:
                        this.x = motionEvent.getRawX();
                        this.y = motionEvent.getRawY();
                        this.px = layoutParamsWindow.x;
                        this.py = layoutParamsWindow.y;
                        this.dragged = false;
                        if (i == 1) {
                            LicenseBridge.virtualAction(1, true);
                        }
                        break;
                    case 1:
                        if (i == 1) {
                            LicenseBridge.virtualAction(1, false);
                        }
                        sharedPreferences.edit().putInt(str + "x", layoutParamsWindow.x).putInt(str + "y", layoutParamsWindow.y).apply();
                        if (!this.dragged) {
                            if (i == 0) {
                                LicenseBridge.toggleVirtualFreecam();
                            } else if (i == 2) {
                                Toast.makeText(this.this$0.context, "Телепорт · демо", 0).show();
                            }
                        }
                        break;
                    case 2:
                        float rawX = motionEvent.getRawX() - this.x;
                        float rawY = motionEvent.getRawY() - this.y;
                        if ((rawX * rawX) + (rawY * rawY) > 64.0f) {
                            this.dragged = true;
                        }
                        if (this.dragged) {
                            if (i == 1) {
                                LicenseBridge.virtualAction(1, false);
                            }
                            layoutParamsWindow.x = VirtualOverlay.clamp(this.px + Math.round(rawX), this.this$0.screenWidth - iRound);
                            layoutParamsWindow.y = VirtualOverlay.clamp(this.py + Math.round(rawY), this.this$0.screenHeight - iRound);
                            this.this$0.manager.updateViewLayout(textView, layoutParamsWindow);
                        }
                        break;
                    case 3:
                        if (i == 1) {
                            LicenseBridge.virtualAction(1, false);
                        }
                        break;
                }
                return true;
            }
        });
        this.manager.addView(textView, layoutParamsWindow);
        return textView;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void removeFreecam() {
        if (this.freecam != null) {
            this.manager.removeView(this.freecam);
            this.freecam = null;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void resetFlight() {
        this.lookId = -1;
        this.moveId = -1;
        this.moveY = 0.0f;
        this.moveX = 0.0f;
        LicenseBridge.virtualFlight(0.0f, 0.0f, this.lookX, this.lookY);
    }

    private boolean flightTouch(MotionEvent motionEvent) {
        int actionMasked = motionEvent.getActionMasked();
        int actionIndex = motionEvent.getActionIndex();
        int pointerId = motionEvent.getPointerId(actionIndex);
        if (actionMasked == 0 || actionMasked == 5) {
            float x = motionEvent.getX(actionIndex);
            float y = motionEvent.getY(actionIndex);
            if (x < this.screenWidth * 0.5f && this.moveId == -1) {
                this.moveId = pointerId;
                this.moveStartX = x;
                this.moveStartY = y;
            } else if (this.lookId == -1) {
                this.lookId = pointerId;
                this.lastLookX = x;
                this.lastLookY = y;
            }
        } else if (actionMasked != 2) {
            if (actionMasked == 1 || actionMasked == 6) {
                if (pointerId == this.moveId) {
                    this.moveId = -1;
                    this.moveY = 0.0f;
                    this.moveX = 0.0f;
                }
                if (pointerId == this.lookId) {
                    this.lookId = -1;
                }
            } else if (actionMasked == 3) {
                resetFlight();
            }
        } else {
            int iFindPointerIndex = motionEvent.findPointerIndex(this.moveId);
            int iFindPointerIndex2 = motionEvent.findPointerIndex(this.lookId);
            if (iFindPointerIndex >= 0) {
                float f = this.context.getResources().getDisplayMetrics().density * 70.0f;
                this.moveX = Math.max(-1.0f, Math.min(1.0f, (motionEvent.getX(iFindPointerIndex) - this.moveStartX) / f));
                this.moveY = Math.max(-1.0f, Math.min(1.0f, (this.moveStartY - motionEvent.getY(iFindPointerIndex)) / f));
            }
            if (iFindPointerIndex2 >= 0) {
                float x2 = motionEvent.getX(iFindPointerIndex2);
                float y2 = motionEvent.getY(iFindPointerIndex2);
                this.lookX += x2 - this.lastLookX;
                this.lookY += y2 - this.lastLookY;
                this.lastLookX = x2;
                this.lastLookY = y2;
            }
        }
        LicenseBridge.virtualFlight(this.moveX, this.moveY, this.lookX, this.lookY);
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void addOpener() {
        final ImageButton imageButton = new ImageButton(this.context);
        imageButton.setContentDescription("Dofamine");
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setShape(1);
        gradientDrawable.setColor(-15658735);
        imageButton.setBackgroundTintList(null);
        imageButton.setBackground(gradientDrawable);
        imageButton.setImageTintList(null);
        imageButton.setImageAlpha(255);
        imageButton.setAlpha(1.0f);
        imageButton.setStateListAnimator(null);
        imageButton.setHapticFeedbackEnabled(false);
        imageButton.setClipToOutline(true);
        imageButton.setPadding(0, 0, 0, 0);
        imageButton.setScaleType(ImageView.ScaleType.CENTER_CROP);
        try {
            InputStream inputStreamOpen = this.context.getAssets().open("dofamine_logo.png");
            try {
                imageButton.setImageDrawable(Drawable.createFromStream(inputStreamOpen, null));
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
            }
        } catch (IOException e) {
            imageButton.setImageResource(R.drawable.ic_menu_view);
        }
        imageButton.setOnClickListener(new View.OnClickListener() { // from class: com.dofamine.oxide.VirtualOverlay$$ExternalSyntheticLambda2
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                LicenseBridge.toggleVirtualMenu();
            }
        });
        final int iRound = Math.round(Math.max(72.0f, Math.min(112.0f, (this.screenWidth * 80.0f) / 1920.0f)));
        final WindowManager.LayoutParams layoutParamsWindow = window(iRound, iRound, 32);
        layoutParamsWindow.alpha = 1.0f;
        layoutParamsWindow.x = clamp(this.openerX < 0 ? this.context.getSharedPreferences("overlay-positions", 0).getInt("open_x", iRound / 4) : this.openerX, this.screenWidth - iRound);
        layoutParamsWindow.y = clamp(this.openerY < 0 ? this.context.getSharedPreferences("overlay-positions", 0).getInt("open_y", iRound) : this.openerY, this.screenHeight - iRound);
        final int scaledTouchSlop = ViewConfiguration.get(this.context).getScaledTouchSlop();
        imageButton.setOnTouchListener(new View.OnTouchListener(this) { // from class: com.dofamine.oxide.VirtualOverlay.4
            float downX;
            float downY;
            boolean dragged;
            int startX;
            int startY;
            final /* synthetic */ VirtualOverlay this$0;

            {
                this.this$0 = this;
            }

            @Override // android.view.View.OnTouchListener
            public boolean onTouch(View view, MotionEvent motionEvent) {
                switch (motionEvent.getActionMasked()) {
                    case 0:
                        this.downX = motionEvent.getRawX();
                        this.downY = motionEvent.getRawY();
                        this.startX = layoutParamsWindow.x;
                        this.startY = layoutParamsWindow.y;
                        this.dragged = false;
                        imageButton.setPressed(true);
                        break;
                    case 1:
                        imageButton.setPressed(false);
                        this.this$0.context.getSharedPreferences("overlay-positions", 0).edit().putInt("open_x", layoutParamsWindow.x).putInt("open_y", layoutParamsWindow.y).apply();
                        if (!this.dragged) {
                            imageButton.performClick();
                        }
                        break;
                    case 2:
                        float rawX = motionEvent.getRawX() - this.downX;
                        float rawY = motionEvent.getRawY() - this.downY;
                        if (this.dragged || (rawX * rawX) + (rawY * rawY) > scaledTouchSlop * scaledTouchSlop) {
                            this.dragged = true;
                            imageButton.setPressed(false);
                            layoutParamsWindow.x = this.this$0.openerX = VirtualOverlay.clamp(this.startX + Math.round(rawX), this.this$0.screenWidth - iRound);
                            layoutParamsWindow.y = this.this$0.openerY = VirtualOverlay.clamp(this.startY + Math.round(rawY), this.this$0.screenHeight - iRound);
                            this.this$0.manager.updateViewLayout(imageButton, layoutParamsWindow);
                        }
                        break;
                    case 3:
                        imageButton.setPressed(false);
                        break;
                }
                return true;
            }
        });
        this.manager.addView(imageButton, layoutParamsWindow);
        this.opener = imageButton;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static int clamp(int i, int i2) {
        return Math.max(0, Math.min(i, i2));
    }

    private void removeOpener() {
        if (this.opener != null) {
            this.manager.removeView(this.opener);
            this.opener = null;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void stopAndClose() {
        try {
            this.stop.createNewFile();
        } catch (IOException e) {
        }
        remove();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void failAndClose(Throwable th) {
        Log.e("DofamineNonRoot", "Menu callback failed", th);
        StartupTrace.mark(this.context, "menu_failed:" + th.getClass().getSimpleName());
        NonRootRuntime.status(this.context, "Non Root: меню остановлено (" + th.getClass().getSimpleName() + "). Игра может продолжить работу.");
        stopAndClose();
    }

    private void detach(View view) {
        if (this.manager == null || view == null) {
            return;
        }
        try {
            this.manager.removeView(view);
        } catch (RuntimeException e) {
            Log.w("DofamineNonRoot", "Menu window already detached", e);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void remove() {
        if (this.closed) {
            return;
        }
        this.closed = true;
        if (current == this) {
            current = null;
        }
        this.handler.removeCallbacks(this.sync);
        try {
            LicenseBridge.virtualAction(1, false);
            LicenseBridge.virtualSuspend(true);
        } catch (LinkageError e) {
            Log.w("DofamineNonRoot", "Native module unavailable during menu cleanup", e);
        }
        detach(this.climb);
        this.climb = null;
        detach(this.teleport);
        this.teleport = null;
        if (this.touchable) {
            detach(this.inputView);
            this.touchable = false;
            this.pointerDown = false;
        }
        detach(this.opener);
        this.opener = null;
        detach(this.freecam);
        this.freecam = null;
        if (this.attached) {
            this.attached = false;
            detach(this.view);
        }
        if (this.gameActivity == null) {
            try {
                this.context.stopService(new Intent(this.context, (Class<?>) OverlayService.class));
            } catch (RuntimeException e2) {
            }
        }
        this.ready.countDown();
    }
}
