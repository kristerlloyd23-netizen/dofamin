package com.dofamine.oxide;

import android.R;
import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.app.Service;
import android.content.ContentValues;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.database.Cursor;
import android.hardware.display.VirtualDisplay;
import android.media.MediaCodecInfo;
import android.media.MediaCodecList;
import android.media.MediaMetadataRetriever;
import android.media.MediaRecorder;
import android.media.MediaScannerConnection;
import android.media.projection.MediaProjection;
import android.media.projection.MediaProjectionManager;
import android.net.Uri;
import android.os.Build;
import android.os.Environment;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.IBinder;
import android.os.ParcelFileDescriptor;
import android.os.Process;
import android.os.StatFs;
import android.os.SystemClock;
import android.provider.MediaStore;
import android.util.DisplayMetrics;
import android.util.Log;
import android.view.WindowManager;
import androidx.core.app.NotificationCompat;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.Locale;
import kotlin.time.DurationKt;
import top.niunaijun.blackbox.utils.ShellUtils;

/* JADX INFO: loaded from: classes3.dex */
public final class ScreenRecordService extends Service {
    private static final int NOTIFICATION = 1401;
    static final String PREFS = "recording";
    static final String START = "com.dofamine.oxide.RECORD_START";
    static final String STOP = "com.dofamine.oxide.RECORD_STOP";
    static volatile RecordingProfile actual;
    private boolean closing;
    private VirtualDisplay display;
    private File legacyFile;
    private ParcelFileDescriptor output;
    private MediaProjection projection;
    private MediaRecorder recorder;
    private long startUptime;
    private boolean started;
    private HandlerThread thread;
    private Uri uri;
    private Handler worker;
    static final int[] EDGES = {720, 1080, 0};
    static final int[] RATES = {24, 30, 60};
    static final int[] MBPS = {4, 6, 8, 12, 16, 24, 32};
    static final RecordingSession SESSION = new RecordingSession();
    private final MediaProjection.Callback callback = new MediaProjection.Callback() { // from class: com.dofamine.oxide.ScreenRecordService.1
        @Override // android.media.projection.MediaProjection.Callback
        public void onStop() throws IOException {
            ScreenRecordService.this.m127lambda$onStartCommand$1$comdofamineoxideScreenRecordService(null);
        }
    };
    private final Runnable heartbeat = new Runnable() { // from class: com.dofamine.oxide.ScreenRecordService.2
        @Override // java.lang.Runnable
        public void run() throws IOException {
            if (ScreenRecordService.this.closing) {
                return;
            }
            ScreenRecordService.this.writeStatus();
            ScreenRecordService.this.worker.postDelayed(this, 1000L);
        }
    };

    private SharedPreferences preferences() {
        return getSharedPreferences(PREFS, 0);
    }

    private boolean english() {
        return getSharedPreferences("MainActivity", 0).getInt("language", 0) == 1;
    }

    private String tx(String str, String str2) {
        return english() ? str2 : str;
    }

    static int index(SharedPreferences sharedPreferences, String str, int i, int i2) {
        return Math.max(0, Math.min(i - 1, sharedPreferences.getInt(str, i2)));
    }

    @Override // android.app.Service
    public void onCreate() {
        super.onCreate();
        this.thread = new HandlerThread("DofamineRecorder");
        this.thread.start();
        this.worker = new Handler(this.thread.getLooper());
    }

    @Override // android.app.Service
    public IBinder onBind(Intent intent) {
        return null;
    }

    @Override // android.app.Service
    public int onStartCommand(Intent intent, int i, int i2) {
        if (intent == null) {
            stopSelf();
            return 2;
        }
        if (STOP.equals(intent.getAction())) {
            SESSION.requestStop();
            this.worker.post(new Runnable() { // from class: com.dofamine.oxide.ScreenRecordService$$ExternalSyntheticLambda5
                @Override // java.lang.Runnable
                public final void run() throws IOException {
                    this.f$0.m126lambda$onStartCommand$0$comdofamineoxideScreenRecordService();
                }
            });
            return 2;
        }
        if (!START.equals(intent.getAction()) || !new KeyAccess(this).hasAccess()) {
            stopSelf();
            return 2;
        }
        if (this.closing) {
            SESSION.finish("Recorder is stopping; try again");
            stopSelf();
            return 2;
        }
        if (!SESSION.begin()) {
            return 2;
        }
        actual = null;
        final boolean z = preferences().getBoolean("mic", false);
        try {
            ((NotificationManager) getSystemService("notification")).createNotificationChannel(new NotificationChannel("dofamine_recording", tx("Запись экрана", "Screen recording"), 2));
            int i3 = Build.VERSION.SDK_INT >= 29 ? 32 : 0;
            if (z && Build.VERSION.SDK_INT >= 30) {
                i3 |= 128;
            }
            if (Build.VERSION.SDK_INT >= 29) {
                startForeground(NOTIFICATION, notification(false), i3);
            } else {
                startForeground(NOTIFICATION, notification(false));
            }
            final int intExtra = intent.getIntExtra("resultCode", 0);
            final Intent intent2 = (Intent) intent.getParcelableExtra("consent");
            this.worker.post(new Runnable() { // from class: com.dofamine.oxide.ScreenRecordService$$ExternalSyntheticLambda7
                @Override // java.lang.Runnable
                public final void run() throws IOException {
                    this.f$0.m128lambda$onStartCommand$2$comdofamineoxideScreenRecordService(intExtra, intent2, z);
                }
            });
            return 2;
        } catch (RuntimeException e) {
            this.worker.post(new Runnable() { // from class: com.dofamine.oxide.ScreenRecordService$$ExternalSyntheticLambda6
                @Override // java.lang.Runnable
                public final void run() throws IOException {
                    this.f$0.m127lambda$onStartCommand$1$comdofamineoxideScreenRecordService(e);
                }
            });
            return 2;
        }
    }

    /* JADX INFO: renamed from: lambda$onStartCommand$0$com-dofamine-oxide-ScreenRecordService, reason: not valid java name */
    /* synthetic */ void m126lambda$onStartCommand$0$comdofamineoxideScreenRecordService() throws IOException {
        m127lambda$onStartCommand$1$comdofamineoxideScreenRecordService(null);
    }

    /* JADX INFO: renamed from: lambda$onStartCommand$2$com-dofamine-oxide-ScreenRecordService, reason: not valid java name */
    /* synthetic */ void m128lambda$onStartCommand$2$comdofamineoxideScreenRecordService(int i, Intent intent, boolean z) throws IOException {
        try {
            if (i != -1 || intent == null) {
                throw new IOException("Screen capture consent missing");
            }
            startRecording(i, intent, z);
        } catch (Exception e) {
            m127lambda$onStartCommand$1$comdofamineoxideScreenRecordService(e);
        }
    }

    private Notification notification(boolean z) {
        String str;
        String str2;
        PendingIntent activity = PendingIntent.getActivity(this, NOTIFICATION, new Intent(this, (Class<?>) MainActivity.class).putExtra("recorder_action", "config").addFlags(805306368), 201326592);
        PendingIntent service = PendingIntent.getService(this, 1402, new Intent(this, (Class<?>) ScreenRecordService.class).setAction(STOP), 201326592);
        Notification.Builder contentTitle = new Notification.Builder(this, "dofamine_recording").setSmallIcon(R.drawable.presence_video_online).setContentTitle("Dofamine");
        if (z) {
            str = "Идёт запись экрана";
            str2 = "Recording screen";
        } else {
            str = "Подготовка записи…";
            str2 = "Preparing recording…";
        }
        Notification.Builder builderAddAction = contentTitle.setContentText(tx(str, str2)).setOngoing(true).setCategory(NotificationCompat.CATEGORY_SERVICE).setVisibility(0).setContentIntent(activity).addAction(new Notification.Action.Builder(R.drawable.ic_media_pause, tx("Остановить", "Stop"), service).build());
        if (z) {
            builderAddAction.setUsesChronometer(true).setWhen(System.currentTimeMillis());
        }
        return builderAddAction.build();
    }

    /* JADX WARN: Code duplicated, block: B:24:0x005a  */
    private void cleanupOrphan() {
        boolean z;
        SharedPreferences sharedPreferencesPreferences = preferences();
        String string = sharedPreferencesPreferences.getString("pending_uri", "");
        if (!string.isEmpty()) {
            try {
                Uri uri = Uri.parse(string);
                if ("media".equals(uri.getAuthority())) {
                    if (Build.VERSION.SDK_INT >= 29) {
                        Cursor cursorQuery = getContentResolver().query(uri, new String[]{"is_pending"}, null, null, null);
                        if (cursorQuery != null) {
                            try {
                                if (cursorQuery.moveToFirst() && cursorQuery.getInt(0) == 0) {
                                    z = true;
                                } else {
                                    z = false;
                                }
                            } catch (Throwable th) {
                                if (cursorQuery == null) {
                                    throw th;
                                }
                                try {
                                    cursorQuery.close();
                                    throw th;
                                } catch (Throwable th2) {
                                    th.addSuppressed(th2);
                                    throw th;
                                }
                            }
                        } else {
                            z = false;
                        }
                        if (cursorQuery != null) {
                            cursorQuery.close();
                        }
                    } else {
                        z = false;
                    }
                    if (z || validVideo(uri)) {
                        if (!z && Build.VERSION.SDK_INT >= 29) {
                            ContentValues contentValues = new ContentValues();
                            contentValues.put("is_pending", (Integer) 0);
                            getContentResolver().update(uri, contentValues, null, null);
                        }
                        sharedPreferencesPreferences.edit().putString("last_uri", uri.toString()).apply();
                    } else {
                        getContentResolver().delete(uri, null, null);
                    }
                }
            } catch (RuntimeException e) {
                Log.w("DofamineRecorder", "Cannot recover incomplete recording", e);
            }
        }
        String string2 = sharedPreferencesPreferences.getString("pending_path", "");
        if (!string2.isEmpty()) {
            try {
                File canonicalFile = new File(string2).getCanonicalFile();
                if (RecordedVideoProvider.directory().getCanonicalFile().equals(canonicalFile.getParentFile()) && canonicalFile.getName().startsWith("Dofamine_")) {
                    Uri uri2 = RecordedVideoProvider.uri(canonicalFile);
                    if (uri2.toString().equals(sharedPreferencesPreferences.getString("last_uri", "")) || validVideo(uri2)) {
                        sharedPreferencesPreferences.edit().putString("last_uri", uri2.toString()).apply();
                        MediaScannerConnection.scanFile(this, new String[]{canonicalFile.getAbsolutePath()}, new String[]{"video/mp4"}, null);
                    } else {
                        canonicalFile.delete();
                    }
                }
            } catch (IOException e2) {
            }
        }
        sharedPreferencesPreferences.edit().remove("pending_uri").remove("pending_path").apply();
    }

    /* JADX WARN: Code duplicated, block: B:27:0x008b  */
    private RecordingProfile profile(DisplayMetrics displayMetrics) {
        SharedPreferences sharedPreferencesPreferences = preferences();
        int i = 0;
        int i2 = EDGES[index(sharedPreferencesPreferences, "quality", EDGES.length, 0)];
        int i3 = RATES[index(sharedPreferencesPreferences, "fps", RATES.length, 1)];
        int i4 = MBPS[index(sharedPreferencesPreferences, "bitrate", MBPS.length, 2)] * DurationKt.NANOS_IN_MILLIS;
        boolean z = sharedPreferencesPreferences.getInt("orientation", 0) == 0;
        MediaCodecInfo[] codecInfos = new MediaCodecList(0).getCodecInfos();
        int length = codecInfos.length;
        RuntimeException e = null;
        int i5 = 0;
        while (i5 < length) {
            MediaCodecInfo mediaCodecInfo = codecInfos[i5];
            if (mediaCodecInfo.isEncoder()) {
                String[] supportedTypes = mediaCodecInfo.getSupportedTypes();
                int length2 = supportedTypes.length;
                int i6 = i;
                int i7 = i6;
                while (i6 < length2) {
                    if ("video/avc".equalsIgnoreCase(supportedTypes[i6])) {
                        i7 = 1;
                    }
                    i6++;
                }
                if (i7 != 0) {
                    try {
                        MediaCodecInfo.CodecCapabilities capabilitiesForType = mediaCodecInfo.getCapabilitiesForType("video/avc");
                        boolean z2 = false;
                        for (int i8 : capabilitiesForType.colorFormats) {
                            if (i8 == 2130708361) {
                                z2 = true;
                            }
                        }
                        if (z2) {
                            final MediaCodecInfo.VideoCapabilities videoCapabilities = capabilitiesForType.getVideoCapabilities();
                            try {
                                return RecordingProfile.choose(displayMetrics.widthPixels, displayMetrics.heightPixels, i2, i3, i4, z, new RecordingProfile.Limits(this) { // from class: com.dofamine.oxide.ScreenRecordService.3
                                    final /* synthetic */ ScreenRecordService this$0;

                                    {
                                        this.this$0 = this;
                                    }

                                    @Override // com.dofamine.oxide.RecordingProfile.Limits
                                    public int heightAlignment() {
                                        return videoCapabilities.getHeightAlignment();
                                    }

                                    @Override // com.dofamine.oxide.RecordingProfile.Limits
                                    public int maxBitrate() {
                                        return ((Integer) videoCapabilities.getBitrateRange().getUpper()).intValue();
                                    }

                                    @Override // com.dofamine.oxide.RecordingProfile.Limits
                                    public int minBitrate() {
                                        return ((Integer) videoCapabilities.getBitrateRange().getLower()).intValue();
                                    }

                                    @Override // com.dofamine.oxide.RecordingProfile.Limits
                                    public boolean supports(int i9, int i10, int i11) {
                                        return videoCapabilities.areSizeAndRateSupported(i9, i10, i11);
                                    }

                                    @Override // com.dofamine.oxide.RecordingProfile.Limits
                                    public int widthAlignment() {
                                        return videoCapabilities.getWidthAlignment();
                                    }
                                });
                            } catch (RuntimeException e2) {
                                e = e2;
                            }
                        }
                    } catch (RuntimeException e3) {
                        e = e3;
                    }
                }
            }
            i5++;
            i = 0;
        }
        throw new IllegalStateException("No supported H.264 encoder", e);
    }

    private void openOutput() throws IOException {
        String str = "Dofamine_" + new SimpleDateFormat("yyyyMMdd_HHmmss_SSS", Locale.US).format(new Date()) + ".mp4";
        if (Build.VERSION.SDK_INT >= 29) {
            ContentValues contentValues = new ContentValues();
            contentValues.put("_display_name", str);
            contentValues.put("mime_type", "video/mp4");
            contentValues.put("relative_path", Environment.DIRECTORY_MOVIES + "/Dofamine");
            contentValues.put("is_pending", (Integer) 1);
            this.uri = getContentResolver().insert(MediaStore.Video.Media.EXTERNAL_CONTENT_URI, contentValues);
            if (this.uri == null) {
                throw new IOException("Cannot create recording");
            }
            if (!preferences().edit().putString("pending_uri", this.uri.toString()).commit()) {
                throw new IOException("Cannot track recording output");
            }
            this.output = getContentResolver().openFileDescriptor(this.uri, "rw");
        } else {
            File fileDirectory = RecordedVideoProvider.directory();
            if (!fileDirectory.isDirectory() && !fileDirectory.mkdirs()) {
                throw new IOException("Cannot create Movies/Dofamine");
            }
            this.legacyFile = new File(fileDirectory, str);
            this.uri = RecordedVideoProvider.uri(this.legacyFile);
            if (!preferences().edit().putString("pending_path", this.legacyFile.getAbsolutePath()).commit()) {
                throw new IOException("Cannot track recording output");
            }
            this.output = ParcelFileDescriptor.open(this.legacyFile, 1006632960);
        }
        if (this.output == null) {
            throw new IOException("Recording output is unavailable");
        }
    }

    private void startRecording(int i, Intent intent, boolean z) throws Exception {
        if (SESSION.state() != 1) {
            m127lambda$onStartCommand$1$comdofamineoxideScreenRecordService(null);
            return;
        }
        cleanupOrphan();
        DisplayMetrics displayMetrics = new DisplayMetrics();
        ((WindowManager) getSystemService("window")).getDefaultDisplay().getRealMetrics(displayMetrics);
        actual = profile(displayMetrics);
        long availableBytes = new StatFs(Environment.getExternalStorageDirectory().getAbsolutePath()).getAvailableBytes() - 67108864;
        if (availableBytes < 33554432) {
            throw new IOException(tx("Недостаточно свободного места", "Not enough free space"));
        }
        openOutput();
        this.recorder = Build.VERSION.SDK_INT >= 31 ? new MediaRecorder(this) : new MediaRecorder();
        if (z) {
            this.recorder.setAudioSource(1);
        }
        this.recorder.setVideoSource(2);
        this.recorder.setOutputFormat(2);
        this.recorder.setVideoEncoder(2);
        this.recorder.setVideoSize(actual.width, actual.height);
        this.recorder.setVideoFrameRate(actual.fps);
        this.recorder.setVideoEncodingBitRate(actual.bitrate);
        if (z) {
            this.recorder.setAudioEncoder(3);
            this.recorder.setAudioSamplingRate(44100);
            this.recorder.setAudioChannels(1);
            this.recorder.setAudioEncodingBitRate(128000);
        }
        this.recorder.setOutputFile(this.output.getFileDescriptor());
        this.recorder.setMaxFileSize(Math.min(availableBytes, 4294967295L));
        this.recorder.setOnErrorListener(new MediaRecorder.OnErrorListener() { // from class: com.dofamine.oxide.ScreenRecordService$$ExternalSyntheticLambda0
            @Override // android.media.MediaRecorder.OnErrorListener
            public final void onError(MediaRecorder mediaRecorder, int i2, int i3) {
                this.f$0.m129lambda$startRecording$0$comdofamineoxideScreenRecordService(mediaRecorder, i2, i3);
            }
        });
        this.recorder.setOnInfoListener(new MediaRecorder.OnInfoListener() { // from class: com.dofamine.oxide.ScreenRecordService$$ExternalSyntheticLambda1
            @Override // android.media.MediaRecorder.OnInfoListener
            public final void onInfo(MediaRecorder mediaRecorder, int i2, int i3) {
                this.f$0.m131lambda$startRecording$2$comdofamineoxideScreenRecordService(mediaRecorder, i2, i3);
            }
        });
        this.recorder.prepare();
        this.projection = ((MediaProjectionManager) getSystemService("media_projection")).getMediaProjection(i, intent);
        if (this.projection == null) {
            throw new IOException("Screen capture unavailable");
        }
        this.projection.registerCallback(this.callback, this.worker);
        this.display = this.projection.createVirtualDisplay("Dofamine recording", actual.width, actual.height, displayMetrics.densityDpi, 16, this.recorder.getSurface(), null, this.worker);
        if (this.display == null) {
            throw new IOException("Capture display unavailable");
        }
        if (SESSION.state() != 1) {
            m127lambda$onStartCommand$1$comdofamineoxideScreenRecordService(null);
            return;
        }
        this.recorder.start();
        this.started = true;
        this.startUptime = SystemClock.uptimeMillis();
        if (!SESSION.markRecording()) {
            m127lambda$onStartCommand$1$comdofamineoxideScreenRecordService(null);
            return;
        }
        preferences().edit().putInt("actual_width", actual.width).putInt("actual_height", actual.height).putInt("actual_fps", actual.fps).putInt("actual_bitrate", actual.bitrate).remove("last_error").apply();
        ((NotificationManager) getSystemService("notification")).notify(NOTIFICATION, notification(true));
        this.heartbeat.run();
    }

    /* JADX INFO: renamed from: lambda$startRecording$0$com-dofamine-oxide-ScreenRecordService, reason: not valid java name */
    /* synthetic */ void m129lambda$startRecording$0$comdofamineoxideScreenRecordService(MediaRecorder mediaRecorder, final int i, final int i2) {
        this.worker.post(new Runnable() { // from class: com.dofamine.oxide.ScreenRecordService$$ExternalSyntheticLambda3
            @Override // java.lang.Runnable
            public final void run() throws IOException {
                this.f$0.m130lambda$startRecording$1$comdofamineoxideScreenRecordService(i, i2);
            }
        });
    }

    /* JADX INFO: renamed from: lambda$startRecording$1$com-dofamine-oxide-ScreenRecordService, reason: not valid java name */
    /* synthetic */ void m130lambda$startRecording$1$comdofamineoxideScreenRecordService(int i, int i2) throws IOException {
        m127lambda$onStartCommand$1$comdofamineoxideScreenRecordService(new IOException("MediaRecorder error " + i + "/" + i2));
    }

    /* JADX INFO: renamed from: lambda$startRecording$2$com-dofamine-oxide-ScreenRecordService, reason: not valid java name */
    /* synthetic */ void m131lambda$startRecording$2$comdofamineoxideScreenRecordService(MediaRecorder mediaRecorder, int i, int i2) {
        if (i == 801) {
            this.worker.post(new Runnable() { // from class: com.dofamine.oxide.ScreenRecordService$$ExternalSyntheticLambda4
                @Override // java.lang.Runnable
                public final void run() throws IOException {
                    this.f$0.m132lambda$startRecording$3$comdofamineoxideScreenRecordService();
                }
            });
        }
    }

    /* JADX INFO: renamed from: lambda$startRecording$3$com-dofamine-oxide-ScreenRecordService, reason: not valid java name */
    /* synthetic */ void m132lambda$startRecording$3$comdofamineoxideScreenRecordService() throws IOException {
        m127lambda$onStartCommand$1$comdofamineoxideScreenRecordService(null);
    }

    private boolean validVideo() {
        return validVideo(this.uri);
    }

    private boolean validVideo(Uri uri) {
        boolean z = false;
        if (uri == null) {
            return false;
        }
        MediaMetadataRetriever mediaMetadataRetriever = new MediaMetadataRetriever();
        try {
            mediaMetadataRetriever.setDataSource(this, uri);
            String strExtractMetadata = mediaMetadataRetriever.extractMetadata(17);
            String strExtractMetadata2 = mediaMetadataRetriever.extractMetadata(9);
            if ("yes".equals(strExtractMetadata) && strExtractMetadata2 != null && Long.parseLong(strExtractMetadata2) > 0) {
                z = true;
            }
            return z;
        } catch (RuntimeException e) {
            return false;
        } finally {
            try {
                mediaMetadataRetriever.release();
            } catch (IOException e2) {
            } catch (RuntimeException e3) {
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: finish, reason: merged with bridge method [inline-methods] */
    public void m127lambda$onStartCommand$1$comdofamineoxideScreenRecordService(Throwable th) throws IOException {
        Throwable e;
        if (this.closing) {
            return;
        }
        this.closing = true;
        SESSION.requestStop();
        this.worker.removeCallbacks(this.heartbeat);
        writeStatus();
        if (this.started && this.recorder != null) {
            try {
                this.recorder.stop();
            } catch (RuntimeException e2) {
                e = e2;
            }
        }
        e = null;
        if (this.display != null) {
            try {
                this.display.release();
            } catch (RuntimeException e3) {
            }
            this.display = null;
        }
        if (this.recorder != null) {
            try {
                this.recorder.release();
            } catch (RuntimeException e4) {
            }
            this.recorder = null;
        }
        if (this.projection != null) {
            try {
                this.projection.unregisterCallback(this.callback);
                this.projection.stop();
            } catch (RuntimeException e5) {
            }
            this.projection = null;
        }
        if (this.output != null) {
            try {
                this.output.close();
            } catch (IOException e6) {
            }
            this.output = null;
        }
        boolean z = false;
        boolean zValidVideo = this.started && validVideo();
        if (this.started && !zValidVideo) {
            for (int i = 0; i < 3 && !zValidVideo; i++) {
                try {
                    Thread.sleep(150L);
                    zValidVideo = validVideo();
                } catch (InterruptedException e7) {
                    Thread.currentThread().interrupt();
                }
            }
        }
        try {
            if (zValidVideo) {
                if (Build.VERSION.SDK_INT >= 29) {
                    ContentValues contentValues = new ContentValues();
                    contentValues.put("is_pending", (Integer) 0);
                    if (getContentResolver().update(this.uri, contentValues, null, null) != 1) {
                        throw new IOException("Cannot publish recording");
                    }
                } else {
                    MediaScannerConnection.scanFile(this, new String[]{this.legacyFile.getAbsolutePath()}, new String[]{"video/mp4"}, null);
                }
                preferences().edit().putString("last_uri", this.uri.toString()).apply();
            } else if (this.uri != null) {
                if (Build.VERSION.SDK_INT >= 29) {
                    getContentResolver().delete(this.uri, null, null);
                } else if (this.legacyFile != null) {
                    this.legacyFile.delete();
                }
            }
            z = zValidVideo;
        } catch (Exception e8) {
            if (th == null) {
                th = e8;
            }
        }
        if (this.started && !z && th == null) {
            if (e == null) {
                e = new IOException(tx("Нет корректных видеокадров", "No valid video frames"));
            }
            th = e;
        }
        if (!z && this.uri != null) {
            try {
                if (Build.VERSION.SDK_INT >= 29) {
                    getContentResolver().delete(this.uri, null, null);
                } else if (this.legacyFile != null) {
                    this.legacyFile.delete();
                }
            } catch (RuntimeException e9) {
            }
        }
        String str = th == null ? "" : th.getClass().getSimpleName() + ": " + String.valueOf(th.getMessage());
        SESSION.finish(str);
        preferences().edit().remove("pending_uri").remove("pending_path").putString("last_error", str).apply();
        writeStatus();
        stopForeground(1);
        stopSelf();
    }

    static void writeUi(Context context, boolean z) {
        File fileCreateTempFile = null;
        try {
            try {
                File file = new File(context.getFilesDir(), "recording.ui");
                fileCreateTempFile = File.createTempFile("record-ui-", ".tmp", context.getFilesDir());
                if (!fileCreateTempFile.setReadable(false, false) || !fileCreateTempFile.setWritable(false, false) || !fileCreateTempFile.setReadable(true, true) || !fileCreateTempFile.setWritable(true, true)) {
                    throw new IOException("Cannot protect UI state");
                }
                String str = "DofamineCaptureUi 1\n" + Process.myPid() + " " + SystemClock.uptimeMillis() + " " + (z ? 1 : 0) + ShellUtils.COMMAND_LINE_END;
                FileOutputStream fileOutputStream = new FileOutputStream(fileCreateTempFile);
                try {
                    fileOutputStream.write(str.getBytes(StandardCharsets.US_ASCII));
                    fileOutputStream.close();
                    if (!fileCreateTempFile.renameTo(file)) {
                        throw new IOException("Cannot save UI state");
                    }
                    if (fileCreateTempFile != null) {
                        fileCreateTempFile.delete();
                    }
                } catch (Throwable th) {
                    try {
                        fileOutputStream.close();
                    } catch (Throwable th2) {
                        th.addSuppressed(th2);
                    }
                }
            } catch (IOException e) {
                Log.w("DofamineRecorder", "UI state update failed", e);
                if (fileCreateTempFile == null) {
                }
            }
        } catch (Throwable th3) {
            if (fileCreateTempFile != null) {
                fileCreateTempFile.delete();
            }
            throw th3;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void writeStatus() throws IOException {
        File fileCreateTempFile = null;
        try {
            try {
                File file = new File(getFilesDir(), "recording.status");
                fileCreateTempFile = File.createTempFile("record-", ".tmp", getFilesDir());
                int i = 0;
                if (!fileCreateTempFile.setReadable(false, false) || !fileCreateTempFile.setWritable(false, false) || !fileCreateTempFile.setReadable(true, true) || !fileCreateTempFile.setWritable(true, true)) {
                    throw new IOException("Cannot protect recorder state");
                }
                RecordingProfile recordingProfile = actual;
                StringBuilder sbAppend = new StringBuilder().append("DofamineRecording 1\n").append(SESSION.state()).append(" ").append(Process.myPid()).append(" ").append(SystemClock.uptimeMillis()).append(" ").append(this.startUptime).append(" ").append(recordingProfile == null ? 0 : recordingProfile.width).append(" ").append(recordingProfile == null ? 0 : recordingProfile.height).append(" ").append(recordingProfile == null ? 0 : recordingProfile.fps).append(" ");
                if (recordingProfile != null) {
                    i = recordingProfile.bitrate;
                }
                String string = sbAppend.append(i).append(ShellUtils.COMMAND_LINE_END).toString();
                FileOutputStream fileOutputStream = new FileOutputStream(fileCreateTempFile);
                try {
                    fileOutputStream.write(string.getBytes(StandardCharsets.US_ASCII));
                    fileOutputStream.getFD().sync();
                    fileOutputStream.close();
                    if (!fileCreateTempFile.renameTo(file)) {
                        throw new IOException("Cannot save recorder state");
                    }
                    if (fileCreateTempFile != null) {
                        fileCreateTempFile.delete();
                    }
                } catch (Throwable th) {
                    try {
                        fileOutputStream.close();
                    } catch (Throwable th2) {
                        th.addSuppressed(th2);
                    }
                }
            } catch (Throwable th3) {
                if (fileCreateTempFile != null) {
                    fileCreateTempFile.delete();
                }
                throw th3;
            }
        } catch (IOException e) {
            Log.w("DofamineRecorder", "Recorder state update failed", e);
            if (fileCreateTempFile == null) {
            }
        }
    }

    /* JADX INFO: renamed from: lambda$onDestroy$0$com-dofamine-oxide-ScreenRecordService, reason: not valid java name */
    /* synthetic */ void m125lambda$onDestroy$0$comdofamineoxideScreenRecordService() throws IOException {
        m127lambda$onStartCommand$1$comdofamineoxideScreenRecordService(null);
    }

    @Override // android.app.Service
    public void onDestroy() {
        if (this.worker != null) {
            this.worker.post(new Runnable() { // from class: com.dofamine.oxide.ScreenRecordService$$ExternalSyntheticLambda2
                @Override // java.lang.Runnable
                public final void run() throws IOException {
                    this.f$0.m125lambda$onDestroy$0$comdofamineoxideScreenRecordService();
                }
            });
            this.thread.quitSafely();
        }
        super.onDestroy();
    }
}
