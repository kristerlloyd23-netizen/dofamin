package com.dofamine.oxide;

import android.R;
import android.app.Activity;
import android.app.AlertDialog;
import android.app.Dialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.drawable.GradientDrawable;
import android.net.Uri;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.view.ContextThemeWrapper;
import android.view.View;
import android.widget.Button;
import android.widget.EditText;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.SeekBar;
import android.widget.TextView;
import android.widget.Toast;
import androidx.core.view.ViewCompat;
import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.nio.charset.StandardCharsets;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import org.osmdroid.tileprovider.constants.OpenStreetMapTileProviderConstants;
import top.niunaijun.blackbox.core.system.user.BUserHandle;

/* JADX INFO: loaded from: classes3.dex */
final class CompanionPanels {
    static final int EXPORT = 1731;
    static final int HISTORY_PERMISSION = 1732;
    static final int IMPORT = 1730;
    static final int PLAYER = 1733;
    private final Activity a;
    private int accent;
    private int background;
    private boolean busy;
    private boolean closed;
    private final Command command;
    private final String control;
    private boolean english;
    private int epoch;
    private int ink;
    private int muted;
    private Dialog panel;
    private final ExecutorService io = Executors.newSingleThreadExecutor();
    private final ExecutorService thumbs = Executors.newSingleThreadExecutor();
    private final Handler main = new Handler(Looper.getMainLooper());

    /* JADX INFO: Access modifiers changed from: private */
    interface Changed {
        void set(int i);
    }

    interface Command {
        String run(String str) throws Exception;
    }

    interface Done<T> {
        void accept(T t) throws Exception;
    }

    interface Work<T> {
        T run() throws Exception;
    }

    CompanionPanels(Activity activity, Command command, String str, boolean z, int i, int i2, int i3, int i4) {
        this.a = activity;
        this.command = command;
        this.control = str;
        this.english = z;
        this.background = i;
        this.ink = i2;
        this.muted = i3;
        this.accent = i4;
    }

    void configure(boolean z, int i, int i2, int i3, int i4) {
        this.english = z;
        this.background = i;
        this.ink = i2;
        this.muted = i3;
        this.accent = i4;
    }

    private String t(String str, String str2) {
        return this.english ? str2 : str;
    }

    private int dp(int i) {
        return Math.round(i * this.a.getResources().getDisplayMetrics().density);
    }

    private void toast(String str) {
        Toast.makeText(this.a, str, 1).show();
    }

    private boolean alive() {
        return (this.closed || this.a.isFinishing() || this.a.isDestroyed()) ? false : true;
    }

    private static String q(String str) {
        return "'" + str.replace("'", "'\\''") + "'";
    }

    private GradientDrawable shape(int i) {
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(i);
        gradientDrawable.setCornerRadius(dp(16));
        return gradientDrawable;
    }

    private TextView text(String str, int i, int i2) {
        TextView textView = new TextView(this.a);
        textView.setText(str);
        textView.setTypeface(i >= 17 ? BrandFonts.bold(this.a) : BrandFonts.regular(this.a));
        textView.setTextSize(i);
        textView.setTextColor(i2);
        textView.setPadding(0, dp(6), 0, dp(6));
        return textView;
    }

    private Button button(LinearLayout linearLayout, String str, final Runnable runnable) {
        Button button = new Button(this.a);
        button.setText(str);
        button.setTypeface(BrandFonts.bold(this.a));
        button.setAllCaps(false);
        button.setTextColor(this.accent);
        button.setTextSize(14.0f);
        button.setOnClickListener(new View.OnClickListener() { // from class: com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda21
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                runnable.run();
            }
        });
        linearLayout.addView(button, new LinearLayout.LayoutParams(-1, dp(52)));
        return button;
    }

    private AlertDialog.Builder builder() {
        return new AlertDialog.Builder(new ContextThemeWrapper(this.a, Color.red(this.background) < 90 ? R.style.Theme.Material.Dialog.Alert : R.style.Theme.Material.Light.Dialog.Alert));
    }

    private LinearLayout window(String str) {
        this.epoch++;
        if (this.panel != null) {
            this.panel.dismiss();
        }
        LinearLayout linearLayout = new LinearLayout(this.a);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(dp(20), dp(10), dp(20), dp(18));
        linearLayout.setBackgroundColor(this.background);
        ScrollView scrollView = new ScrollView(this.a);
        scrollView.setFillViewport(true);
        scrollView.addView(linearLayout);
        this.panel = builder().setTitle(str).setView(scrollView).setNegativeButton(t("Готово", "Done"), (DialogInterface.OnClickListener) null).create();
        this.panel.setOnDismissListener(new DialogInterface.OnDismissListener() { // from class: com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda33
            @Override // android.content.DialogInterface.OnDismissListener
            public final void onDismiss(DialogInterface dialogInterface) {
                this.f$0.m49lambda$window$0$comdofamineoxideCompanionPanels(dialogInterface);
            }
        });
        this.panel.show();
        return linearLayout;
    }

    /* JADX INFO: renamed from: lambda$window$0$com-dofamine-oxide-CompanionPanels, reason: not valid java name */
    /* synthetic */ void m49lambda$window$0$comdofamineoxideCompanionPanels(DialogInterface dialogInterface) {
        if (this.panel == dialogInterface) {
            this.epoch++;
            this.panel = null;
        }
    }

    private <T> void run(final Work<T> work, final Done<T> done) {
        if (this.busy) {
            toast(t("Подожди завершения операции", "Wait for the current operation"));
            return;
        }
        this.busy = true;
        final int i = this.epoch;
        this.io.execute(new Runnable() { // from class: com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda27
            @Override // java.lang.Runnable
            public final void run() throws Exception {
                this.f$0.m47lambda$run$0$comdofamineoxideCompanionPanels(work, i, done);
            }
        });
    }

    /* JADX INFO: renamed from: lambda$run$0$com-dofamine-oxide-CompanionPanels, reason: not valid java name */
    /* synthetic */ void m47lambda$run$0$comdofamineoxideCompanionPanels(Work work, final int i, final Done done) throws Exception {
        final Exception exc;
        final Object objRun;
        try {
            objRun = work.run();
            exc = null;
        } catch (Exception e) {
            exc = e;
            objRun = null;
        }
        this.main.post(new Runnable() { // from class: com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda26
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m48lambda$run$1$comdofamineoxideCompanionPanels(i, exc, done, objRun);
            }
        });
    }

    /* JADX INFO: renamed from: lambda$run$1$com-dofamine-oxide-CompanionPanels, reason: not valid java name */
    /* synthetic */ void m48lambda$run$1$comdofamineoxideCompanionPanels(int i, Exception exc, Done done, Object obj) {
        this.busy = false;
        if (alive() && i == this.epoch) {
            try {
                if (exc != null) {
                    throw exc;
                }
                done.accept(obj);
            } catch (Exception e) {
                toast(t("Не удалось выполнить: ", "Could not complete: ") + (e.getMessage() == null ? e.getClass().getSimpleName() : e.getMessage()));
            }
        }
    }

    private ProfileStore store() throws IOException {
        return new ProfileStore(new File(this.a.getFilesDir(), "profiles"));
    }

    private byte[] current() throws Exception {
        byte[] bytes = this.command.run("set -eu; [ -f " + q(this.control + "/oxide.conf") + " ] || { echo 'Start the menu first'; exit 1; }; cat " + q(this.control + "/oxide.conf")).getBytes(StandardCharsets.UTF_8);
        ConfigDocument.parse(bytes);
        return bytes;
    }

    private String apply(byte[] bArr) throws Exception {
        ConfigDocument.parse(bArr);
        File fileCreateTempFile = File.createTempFile("config-import-", ".tmp", this.a.getFilesDir());
        try {
            ProfileStore.atomic(fileCreateTempFile, bArr);
            String strQ = q(this.control + "/config-import.pending");
            String strQ2 = q(this.control + "/oxide.conf");
            String strQ3 = q(this.control + "/oxide.conf.reload");
            String strQ4 = q(this.control + "/Dofamine");
            return this.command.run("set -eu; [ -x " + strQ4 + " ] || { echo 'Start the menu first'; exit 1; }; trap 'rm -f " + strQ + "' EXIT; cp " + q(fileCreateTempFile.getAbsolutePath()) + " " + strQ + "; chmod 600 " + strQ + "; " + strQ4 + " --check-config " + strQ + " || { echo 'Restart the menu with this version'; exit 1; }; mv -f " + strQ + " " + strQ2 + "; touch " + strQ3 + "; if [ -s " + q(this.control + "/ready") + " ]; then n=0; while [ -f " + strQ3 + " ] && [ \"$n\" -lt 20 ]; do sleep 0.1; n=$((n+1)); done; fi; if [ -f " + strQ3 + " ]; then echo SAVED; else echo APPLIED; fi");
        } finally {
            fileCreateTempFile.delete();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void applied(String str) {
        String str2;
        String str3;
        if (str.endsWith("APPLIED")) {
            str2 = "Настройки применены";
            str3 = "Settings applied";
        } else {
            str2 = "Настройки сохранены. Будут применены при запуске меню.";
            str3 = "Settings saved. They will apply when the menu starts.";
        }
        toast(t(str2, str3));
    }

    void show(String str) {
        if (alive()) {
            if (str.equals("profiles")) {
                profiles();
            } else if (str.equals("layout")) {
                layout();
            } else if (str.equals("history")) {
                history();
            }
        }
    }

    private void profiles() {
        final LinearLayout linearLayoutWindow = window(t("Профили настроек", "Settings profiles"));
        button(linearLayoutWindow, t("Сохранить текущие настройки", "Save current settings"), new Runnable() { // from class: com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda34
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m36lambda$profiles$0$comdofamineoxideCompanionPanels();
            }
        });
        button(linearLayoutWindow, t("Импортировать файл", "Import file"), new Runnable() { // from class: com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda35
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m37lambda$profiles$1$comdofamineoxideCompanionPanels();
            }
        });
        final TextView textViewText = text(t("Загрузка…", "Loading…"), 13, this.muted);
        linearLayoutWindow.addView(textViewText);
        run(new Work() { // from class: com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda36
            @Override // com.dofamine.oxide.CompanionPanels.Work
            public final Object run() {
                return this.f$0.m39lambda$profiles$2$comdofamineoxideCompanionPanels();
            }
        }, new Done() { // from class: com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda37
            @Override // com.dofamine.oxide.CompanionPanels.Done
            public final void accept(Object obj) throws Exception {
                this.f$0.m40lambda$profiles$3$comdofamineoxideCompanionPanels(linearLayoutWindow, textViewText, (List) obj);
            }
        });
    }

    /* JADX INFO: renamed from: lambda$profiles$1$com-dofamine-oxide-CompanionPanels, reason: not valid java name */
    /* synthetic */ void m37lambda$profiles$1$comdofamineoxideCompanionPanels() {
        if (this.busy) {
            return;
        }
        try {
            ((MainActivity) this.a).startCompanionIntent(new Intent("android.intent.action.OPEN_DOCUMENT").setType("*/*").addCategory("android.intent.category.OPENABLE"), IMPORT);
        } catch (RuntimeException e) {
            toast(t("Выбор файла недоступен", "File picker unavailable"));
        }
    }

    /* JADX INFO: renamed from: lambda$profiles$2$com-dofamine-oxide-CompanionPanels, reason: not valid java name */
    /* synthetic */ List m39lambda$profiles$2$comdofamineoxideCompanionPanels() throws Exception {
        return store().list();
    }

    /* JADX INFO: renamed from: lambda$profiles$3$com-dofamine-oxide-CompanionPanels, reason: not valid java name */
    /* synthetic */ void m40lambda$profiles$3$comdofamineoxideCompanionPanels(LinearLayout linearLayout, TextView textView, List list) throws Exception {
        linearLayout.removeView(textView);
        if (list.isEmpty()) {
            linearLayout.addView(text(t("Профилей пока нет", "No profiles yet"), 14, this.muted));
        }
        Iterator it = list.iterator();
        while (it.hasNext()) {
            final ProfileStore.Entry entry = (ProfileStore.Entry) it.next();
            LinearLayout linearLayout2 = new LinearLayout(this.a);
            linearLayout2.setOrientation(1);
            linearLayout2.setPadding(dp(12), dp(8), dp(12), dp(8));
            linearLayout2.setBackground(shape(Color.argb(18, 128, 128, 128)));
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
            layoutParams.topMargin = dp(12);
            linearLayout.addView(linearLayout2, layoutParams);
            linearLayout2.addView(text(entry.name, 17, this.ink));
            linearLayout2.addView(text(new SimpleDateFormat("dd.MM.yyyy HH:mm", Locale.getDefault()).format(new Date(entry.modified)), 12, this.muted));
            button(linearLayout2, t("Применить", "Apply"), new Runnable() { // from class: com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda2
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.m41lambda$profiles$4$comdofamineoxideCompanionPanels(entry);
                }
            });
            button(linearLayout2, t("Экспортировать", "Export"), new Runnable() { // from class: com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda3
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.m43lambda$profiles$6$comdofamineoxideCompanionPanels(entry);
                }
            });
            button(linearLayout2, t("Удалить профиль", "Delete profile"), new Runnable() { // from class: com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda4
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.m44lambda$profiles$7$comdofamineoxideCompanionPanels(entry);
                }
            });
        }
    }

    /* JADX INFO: renamed from: lambda$profiles$4$com-dofamine-oxide-CompanionPanels, reason: not valid java name */
    /* synthetic */ void m41lambda$profiles$4$comdofamineoxideCompanionPanels(final ProfileStore.Entry entry) {
        run(new Work() { // from class: com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda16
            @Override // com.dofamine.oxide.CompanionPanels.Work
            public final Object run() {
                return this.f$0.m42lambda$profiles$5$comdofamineoxideCompanionPanels(entry);
            }
        }, new CompanionPanels$$ExternalSyntheticLambda17(this));
    }

    /* JADX INFO: renamed from: lambda$profiles$5$com-dofamine-oxide-CompanionPanels, reason: not valid java name */
    /* synthetic */ String m42lambda$profiles$5$comdofamineoxideCompanionPanels(ProfileStore.Entry entry) throws Exception {
        return apply(entry.config);
    }

    /* JADX INFO: renamed from: lambda$profiles$10$com-dofamine-oxide-CompanionPanels, reason: not valid java name */
    /* synthetic */ void m38lambda$profiles$10$comdofamineoxideCompanionPanels(Boolean bool) throws Exception {
        profiles();
    }

    /* JADX INFO: renamed from: lambda$profiles$7$com-dofamine-oxide-CompanionPanels, reason: not valid java name */
    /* synthetic */ void m44lambda$profiles$7$comdofamineoxideCompanionPanels(final ProfileStore.Entry entry) {
        builder().setTitle(t("Удалить профиль?", "Delete profile?")).setMessage(entry.name).setPositiveButton(t("Удалить", "Delete"), new DialogInterface.OnClickListener() { // from class: com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda31
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                this.f$0.m45lambda$profiles$8$comdofamineoxideCompanionPanels(entry, dialogInterface, i);
            }
        }).setNegativeButton(t("Отмена", "Cancel"), (DialogInterface.OnClickListener) null).show();
    }

    /* JADX INFO: renamed from: lambda$profiles$8$com-dofamine-oxide-CompanionPanels, reason: not valid java name */
    /* synthetic */ void m45lambda$profiles$8$comdofamineoxideCompanionPanels(final ProfileStore.Entry entry, DialogInterface dialogInterface, int i) {
        run(new Work() { // from class: com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda0
            @Override // com.dofamine.oxide.CompanionPanels.Work
            public final Object run() {
                return this.f$0.m46lambda$profiles$9$comdofamineoxideCompanionPanels(entry);
            }
        }, new Done() { // from class: com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda1
            @Override // com.dofamine.oxide.CompanionPanels.Done
            public final void accept(Object obj) throws Exception {
                this.f$0.m38lambda$profiles$10$comdofamineoxideCompanionPanels((Boolean) obj);
            }
        });
    }

    /* JADX INFO: renamed from: lambda$profiles$9$com-dofamine-oxide-CompanionPanels, reason: not valid java name */
    /* synthetic */ Boolean m46lambda$profiles$9$comdofamineoxideCompanionPanels(ProfileStore.Entry entry) throws Exception {
        store().delete(entry);
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: nameProfile, reason: merged with bridge method [inline-methods] */
    public void m36lambda$profiles$0$comdofamineoxideCompanionPanels() {
        if (this.busy) {
            return;
        }
        final EditText editText = new EditText(this.a);
        editText.setSingleLine(true);
        editText.setText(t("Профиль ", "Profile ") + new SimpleDateFormat("dd.MM HH.mm", Locale.getDefault()).format(new Date()));
        builder().setTitle(t("Название профиля", "Profile name")).setView(editText).setPositiveButton(t("Сохранить", "Save"), new DialogInterface.OnClickListener() { // from class: com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda32
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                this.f$0.m33lambda$nameProfile$0$comdofamineoxideCompanionPanels(editText, dialogInterface, i);
            }
        }).setNegativeButton(t("Отмена", "Cancel"), (DialogInterface.OnClickListener) null).show();
    }

    /* JADX INFO: renamed from: lambda$nameProfile$0$com-dofamine-oxide-CompanionPanels, reason: not valid java name */
    /* synthetic */ void m33lambda$nameProfile$0$comdofamineoxideCompanionPanels(EditText editText, DialogInterface dialogInterface, int i) {
        final String string = editText.getText().toString();
        run(new Work() { // from class: com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda12
            @Override // com.dofamine.oxide.CompanionPanels.Work
            public final Object run() {
                return this.f$0.m34lambda$nameProfile$1$comdofamineoxideCompanionPanels(string);
            }
        }, new Done() { // from class: com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda13
            @Override // com.dofamine.oxide.CompanionPanels.Done
            public final void accept(Object obj) throws Exception {
                this.f$0.m35lambda$nameProfile$2$comdofamineoxideCompanionPanels((ProfileStore.Entry) obj);
            }
        });
    }

    /* JADX INFO: renamed from: lambda$nameProfile$1$com-dofamine-oxide-CompanionPanels, reason: not valid java name */
    /* synthetic */ ProfileStore.Entry m34lambda$nameProfile$1$comdofamineoxideCompanionPanels(String str) throws Exception {
        return store().save(str, current(), false);
    }

    /* JADX INFO: renamed from: lambda$nameProfile$2$com-dofamine-oxide-CompanionPanels, reason: not valid java name */
    /* synthetic */ void m35lambda$nameProfile$2$comdofamineoxideCompanionPanels(ProfileStore.Entry entry) throws Exception {
        profiles();
    }

    private File exportFile() {
        return new File(this.a.getFilesDir(), "profile-export.pending");
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: export, reason: merged with bridge method [inline-methods] */
    public void m43lambda$profiles$6$comdofamineoxideCompanionPanels(final ProfileStore.Entry entry) {
        run(new Work() { // from class: com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda6
            @Override // com.dofamine.oxide.CompanionPanels.Work
            public final Object run() {
                return this.f$0.m15lambda$export$0$comdofamineoxideCompanionPanels(entry);
            }
        }, new Done() { // from class: com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda7
            @Override // com.dofamine.oxide.CompanionPanels.Done
            public final void accept(Object obj) throws Exception {
                this.f$0.m16lambda$export$1$comdofamineoxideCompanionPanels((String) obj);
            }
        });
    }

    /* JADX INFO: renamed from: lambda$export$0$com-dofamine-oxide-CompanionPanels, reason: not valid java name */
    /* synthetic */ String m15lambda$export$0$comdofamineoxideCompanionPanels(ProfileStore.Entry entry) throws Exception {
        ProfileStore.atomic(exportFile(), ProfileStore.pack(entry.name, entry.config));
        return entry.name;
    }

    /* JADX INFO: renamed from: lambda$export$1$com-dofamine-oxide-CompanionPanels, reason: not valid java name */
    /* synthetic */ void m16lambda$export$1$comdofamineoxideCompanionPanels(String str) throws Exception {
        try {
            ((MainActivity) this.a).startCompanionIntent(new Intent("android.intent.action.CREATE_DOCUMENT").setType("text/plain").addCategory("android.intent.category.OPENABLE").putExtra("android.intent.extra.TITLE", str + ".dofprofile"), EXPORT);
        } catch (RuntimeException e) {
            exportFile().delete();
            toast(t("Экспорт недоступен", "Export unavailable"));
        }
    }

    boolean activityResult(int i, int i2, Intent intent) {
        if (i == PLAYER) {
            return true;
        }
        if (i != IMPORT && i != EXPORT) {
            return false;
        }
        if (i2 != -1 || intent == null || intent.getData() == null) {
            if (i == EXPORT) {
                exportFile().delete();
            }
            return true;
        }
        final Uri data = intent.getData();
        if (i == IMPORT) {
            run(new Work() { // from class: com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda38
                @Override // com.dofamine.oxide.CompanionPanels.Work
                public final Object run() {
                    return this.f$0.m11lambda$activityResult$0$comdofamineoxideCompanionPanels(data);
                }
            }, new Done() { // from class: com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda39
                @Override // com.dofamine.oxide.CompanionPanels.Done
                public final void accept(Object obj) throws Exception {
                    this.f$0.m12lambda$activityResult$1$comdofamineoxideCompanionPanels((ProfileStore.Entry) obj);
                }
            });
        } else {
            run(new Work() { // from class: com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda40
                @Override // com.dofamine.oxide.CompanionPanels.Work
                public final Object run() {
                    return this.f$0.m13lambda$activityResult$2$comdofamineoxideCompanionPanels(data);
                }
            }, new Done() { // from class: com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda41
                @Override // com.dofamine.oxide.CompanionPanels.Done
                public final void accept(Object obj) throws Exception {
                    this.f$0.m14lambda$activityResult$3$comdofamineoxideCompanionPanels((Boolean) obj);
                }
            });
        }
        return true;
    }

    /* JADX INFO: renamed from: lambda$activityResult$0$com-dofamine-oxide-CompanionPanels, reason: not valid java name */
    /* synthetic */ ProfileStore.Entry m11lambda$activityResult$0$comdofamineoxideCompanionPanels(Uri uri) throws Exception {
        InputStream inputStreamOpenInputStream = this.a.getContentResolver().openInputStream(uri);
        try {
            if (inputStreamOpenInputStream == null) {
                throw new IOException("Cannot open file");
            }
            byte[] bArrBounded = ConfigDocument.bounded(inputStreamOpenInputStream, BUserHandle.AID_CACHE_GID_START);
            if (inputStreamOpenInputStream != null) {
                inputStreamOpenInputStream.close();
            }
            ProfileStore.Entry entryUnpack = ProfileStore.unpack(bArrBounded);
            return store().save(entryUnpack.name, entryUnpack.config, false);
        } catch (Throwable th) {
            if (inputStreamOpenInputStream != null) {
                try {
                    inputStreamOpenInputStream.close();
                } catch (Throwable th2) {
                    th.addSuppressed(th2);
                }
            }
            throw th;
        }
    }

    /* JADX INFO: renamed from: lambda$activityResult$1$com-dofamine-oxide-CompanionPanels, reason: not valid java name */
    /* synthetic */ void m12lambda$activityResult$1$comdofamineoxideCompanionPanels(ProfileStore.Entry entry) throws Exception {
        toast(t("Профиль импортирован", "Profile imported"));
        profiles();
    }

    /* JADX INFO: renamed from: lambda$activityResult$2$com-dofamine-oxide-CompanionPanels, reason: not valid java name */
    /* synthetic */ Boolean m13lambda$activityResult$2$comdofamineoxideCompanionPanels(Uri uri) throws Exception {
        try {
            byte[] bArr = ProfileStore.read(exportFile(), BUserHandle.AID_CACHE_GID_START);
            ProfileStore.unpack(bArr);
            OutputStream outputStreamOpenOutputStream = this.a.getContentResolver().openOutputStream(uri, "wt");
            try {
                if (outputStreamOpenOutputStream == null) {
                    throw new IOException("Cannot write file");
                }
                outputStreamOpenOutputStream.write(bArr);
                outputStreamOpenOutputStream.flush();
                if (outputStreamOpenOutputStream != null) {
                    outputStreamOpenOutputStream.close();
                }
                exportFile().delete();
                return true;
            } catch (Throwable th) {
                if (outputStreamOpenOutputStream != null) {
                    try {
                        outputStreamOpenOutputStream.close();
                    } catch (Throwable th2) {
                        th.addSuppressed(th2);
                    }
                }
                throw th;
            }
        } catch (Throwable th3) {
            exportFile().delete();
            throw th3;
        }
    }

    /* JADX INFO: renamed from: lambda$activityResult$3$com-dofamine-oxide-CompanionPanels, reason: not valid java name */
    /* synthetic */ void m14lambda$activityResult$3$comdofamineoxideCompanionPanels(Boolean bool) throws Exception {
        toast(t("Профиль экспортирован", "Profile exported"));
    }

    private void slider(LinearLayout linearLayout, final String str, int i, final int i2, int i3, final Changed changed) {
        final TextView textViewText = text(str + "  " + i, 14, this.ink);
        linearLayout.addView(textViewText);
        SeekBar seekBar = new SeekBar(this.a);
        int i4 = i3 - i2;
        seekBar.setMax(i4);
        seekBar.setProgress(Math.max(0, Math.min(i4, i - i2)));
        seekBar.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener(this) { // from class: com.dofamine.oxide.CompanionPanels.1
            final /* synthetic */ CompanionPanels this$0;

            {
                this.this$0 = this;
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onProgressChanged(SeekBar seekBar2, int i5, boolean z) {
                int i6 = i5 + i2;
                textViewText.setText(str + "  " + i6);
                changed.set(i6);
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStartTrackingTouch(SeekBar seekBar2) {
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStopTrackingTouch(SeekBar seekBar2) {
            }
        });
        linearLayout.addView(seekBar, new LinearLayout.LayoutParams(-1, dp(44)));
    }

    private void layout() {
        final LinearLayout linearLayoutWindow = window(t("Редактор интерфейса", "Interface editor"));
        final TextView textViewText = text(t("Чтение настроек…", "Reading settings…"), 14, this.muted);
        linearLayoutWindow.addView(textViewText);
        run(new Work() { // from class: com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda14
            @Override // com.dofamine.oxide.CompanionPanels.Work
            public final Object run() {
                return this.f$0.m26lambda$layout$0$comdofamineoxideCompanionPanels();
            }
        }, new Done() { // from class: com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda15
            @Override // com.dofamine.oxide.CompanionPanels.Done
            public final void accept(Object obj) throws Exception {
                this.f$0.m27lambda$layout$1$comdofamineoxideCompanionPanels(linearLayoutWindow, textViewText, (ConfigDocument) obj);
            }
        });
    }

    /* JADX INFO: renamed from: lambda$layout$0$com-dofamine-oxide-CompanionPanels, reason: not valid java name */
    /* synthetic */ ConfigDocument m26lambda$layout$0$comdofamineoxideCompanionPanels() throws Exception {
        return ConfigDocument.parse(current());
    }

    /* JADX INFO: renamed from: lambda$layout$1$com-dofamine-oxide-CompanionPanels, reason: not valid java name */
    /* synthetic */ void m27lambda$layout$1$comdofamineoxideCompanionPanels(LinearLayout linearLayout, TextView textView, final ConfigDocument configDocument) throws Exception {
        linearLayout.removeView(textView);
        final LayoutPreview layoutPreview = new LayoutPreview(this.a, configDocument);
        linearLayout.addView(layoutPreview, new LinearLayout.LayoutParams(-1, dp(190)));
        linearLayout.addView(text(t("Предпросмотр меню на экране", "Menu preview on screen"), 12, this.muted));
        final String[] strArr = {"menu_scale", "menu_opacity", "menu_x", "menu_y"};
        String[] strArr2 = {t("Размер меню (%)", "Menu size (%)"), t("Непрозрачность (%)", "Opacity (%)"), t("Положение X (%)", "Position X (%)"), t("Положение Y (%)", "Position Y (%)")};
        final int[] iArr = {100, 100, 50, 50};
        int[] iArr2 = {70, 50, 0, 0};
        int[] iArr3 = {110, 100, 100, 100};
        for (int i = 0; i < 4; i++) {
            final String str = strArr[i];
            slider(linearLayout, strArr2[i], Math.max(iArr2[i], Math.min(iArr3[i], configDocument.number(str, iArr[i]))), iArr2[i], iArr3[i], new Changed() { // from class: com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda28
                @Override // com.dofamine.oxide.CompanionPanels.Changed
                public final void set(int i2) {
                    CompanionPanels.lambda$layout$2(configDocument, str, layoutPreview, i2);
                }
            });
        }
        button(linearLayout, t("Применить к меню", "Apply to menu"), new Runnable() { // from class: com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda29
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m28lambda$layout$3$comdofamineoxideCompanionPanels(configDocument);
            }
        });
        button(linearLayout, t("Сбросить расположение", "Reset layout"), new Runnable() { // from class: com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda30
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m30lambda$layout$5$comdofamineoxideCompanionPanels(strArr, configDocument, iArr);
            }
        });
    }

    static /* synthetic */ void lambda$layout$2(ConfigDocument configDocument, String str, LayoutPreview layoutPreview, int i) {
        configDocument.setNumber(str, i);
        layoutPreview.invalidate();
    }

    /* JADX INFO: renamed from: lambda$layout$3$com-dofamine-oxide-CompanionPanels, reason: not valid java name */
    /* synthetic */ void m28lambda$layout$3$comdofamineoxideCompanionPanels(final ConfigDocument configDocument) {
        run(new Work() { // from class: com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda18
            @Override // com.dofamine.oxide.CompanionPanels.Work
            public final Object run() {
                return this.f$0.m29lambda$layout$4$comdofamineoxideCompanionPanels(configDocument);
            }
        }, new CompanionPanels$$ExternalSyntheticLambda17(this));
    }

    /* JADX INFO: renamed from: lambda$layout$4$com-dofamine-oxide-CompanionPanels, reason: not valid java name */
    /* synthetic */ String m29lambda$layout$4$comdofamineoxideCompanionPanels(ConfigDocument configDocument) throws Exception {
        return apply(configDocument.bytes());
    }

    /* JADX INFO: renamed from: lambda$layout$5$com-dofamine-oxide-CompanionPanels, reason: not valid java name */
    /* synthetic */ void m30lambda$layout$5$comdofamineoxideCompanionPanels(String[] strArr, final ConfigDocument configDocument, int[] iArr) {
        for (int i = 0; i < strArr.length; i++) {
            configDocument.setNumber(strArr[i], iArr[i]);
        }
        run(new Work() { // from class: com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda19
            @Override // com.dofamine.oxide.CompanionPanels.Work
            public final Object run() {
                return this.f$0.m31lambda$layout$6$comdofamineoxideCompanionPanels(configDocument);
            }
        }, new Done() { // from class: com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda20
            @Override // com.dofamine.oxide.CompanionPanels.Done
            public final void accept(Object obj) throws Exception {
                this.f$0.m32lambda$layout$7$comdofamineoxideCompanionPanels((String) obj);
            }
        });
    }

    /* JADX INFO: renamed from: lambda$layout$6$com-dofamine-oxide-CompanionPanels, reason: not valid java name */
    /* synthetic */ String m31lambda$layout$6$comdofamineoxideCompanionPanels(ConfigDocument configDocument) throws Exception {
        return apply(configDocument.bytes());
    }

    /* JADX INFO: renamed from: lambda$layout$7$com-dofamine-oxide-CompanionPanels, reason: not valid java name */
    /* synthetic */ void m32lambda$layout$7$comdofamineoxideCompanionPanels(String str) throws Exception {
        applied(str);
        layout();
    }

    /* JADX INFO: Access modifiers changed from: private */
    static final class LayoutPreview extends View {
        private final int[] colors;
        private final ConfigDocument doc;
        private final Paint p;

        LayoutPreview(Context context, ConfigDocument configDocument) {
            super(context);
            this.p = new Paint(3);
            this.colors = new int[]{-2087381, -37345, -17887, -5839317, -13710239, -15024223, -14562067, -12548609, -9545227, -5026330, -701005, -2171162};
            this.doc = configDocument;
            this.p.setTypeface(BrandFonts.regular(context));
            setContentDescription("Menu layout preview");
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            super.onDraw(canvas);
            float f = getResources().getDisplayMetrics().density;
            canvas.scale(f, f);
            float width = getWidth() / f;
            float height = getHeight() / f;
            this.p.setColor(-15657699);
            canvas.drawRoundRect(0.0f, 0.0f, width, height, 20.0f, 20.0f, this.p);
            float fMax = Math.max(0.7f, Math.min(1.1f, this.doc.number("menu_scale", 100) / 100.0f));
            float fMin = Math.min(0.94f * width, 0.72f * width * fMax);
            float fMin2 = Math.min(0.92f * height, 0.8f * height * fMax);
            float fMax2 = ((width - fMin) * Math.max(0, Math.min(100, this.doc.number("menu_x", 50)))) / 100.0f;
            float fMax3 = ((height - fMin2) * Math.max(0, Math.min(100, this.doc.number("menu_y", 50)))) / 100.0f;
            int iMax = Math.max(128, Math.min(255, (this.doc.number("menu_opacity", 100) * 255) / 100));
            this.p.setColor(Color.argb(iMax, 36, 38, 48));
            float f2 = fMax2 + fMin;
            float f3 = fMax3 + fMin2;
            canvas.drawRoundRect(fMax2, fMax3, f2, f3, 12.0f, 12.0f, this.p);
            int i = iMax << 24;
            this.p.setColor((this.colors[Math.max(0, Math.min(11, this.doc.number("menu_theme", 0)))] & ViewCompat.MEASURED_SIZE_MASK) | i);
            float f4 = fMax2 + 8.0f;
            float f5 = f2 - 8.0f;
            Canvas canvas2 = canvas;
            canvas2.drawRoundRect(f4, fMax3 + 8.0f, f5, fMax3 + 23.0f, 5.0f, 5.0f, this.p);
            this.p.setTextSize(getResources().getConfiguration().fontScale * 11.0f);
            this.p.setColor(Color.argb(iMax, 245, 245, 250));
            canvas2.drawText("Dofamine · Oxide", fMax2 + 14.0f, fMax3 + 20.0f, this.p);
            for (int i2 = 0; i2 < 3; i2++) {
                this.p.setColor(Color.argb(iMax, 100, 104, 125));
                float f6 = 37.0f + fMax3 + ((i2 * (fMin2 - 64.0f)) / 3.0f);
                canvas2.drawRoundRect(12.0f + fMax2, f6, (0.43f * fMin) + fMax2, 6.0f + f6, 3.0f, 3.0f, this.p);
                this.p.setColor((this.colors[Math.max(0, Math.min(11, this.doc.number("menu_theme", 0)))] & ViewCompat.MEASURED_SIZE_MASK) | i);
                canvas2 = canvas;
                canvas2.drawRoundRect(fMax2 + (0.62f * fMin), f6, f2 - 14.0f, 9.0f + f6, 5.0f, 5.0f, this.p);
            }
            this.p.setColor(Color.argb(iMax, 64, 68, 86));
            canvas.drawRoundRect(f4, f3 - 23.0f, f5, f3 - 7.0f, 5.0f, 5.0f, this.p);
        }
    }

    private void history() {
        if (Build.VERSION.SDK_INT < 29 && this.a.checkSelfPermission("android.permission.WRITE_EXTERNAL_STORAGE") != 0) {
            this.a.requestPermissions(new String[]{"android.permission.WRITE_EXTERNAL_STORAGE"}, HISTORY_PERMISSION);
            return;
        }
        final LinearLayout linearLayoutWindow = window(t("История записей", "Recording history"));
        final TextView textViewText = text(t("Загрузка…", "Loading…"), 14, this.muted);
        linearLayoutWindow.addView(textViewText);
        final int i = this.epoch;
        run(new Work() { // from class: com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda10
            @Override // com.dofamine.oxide.CompanionPanels.Work
            public final Object run() {
                return this.f$0.m17lambda$history$0$comdofamineoxideCompanionPanels();
            }
        }, new Done() { // from class: com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda11
            @Override // com.dofamine.oxide.CompanionPanels.Done
            public final void accept(Object obj) throws Exception {
                this.f$0.m18lambda$history$1$comdofamineoxideCompanionPanels(linearLayoutWindow, textViewText, i, (List) obj);
            }
        });
    }

    /* JADX INFO: renamed from: lambda$history$0$com-dofamine-oxide-CompanionPanels, reason: not valid java name */
    /* synthetic */ List m17lambda$history$0$comdofamineoxideCompanionPanels() throws Exception {
        return VideoCatalog.list(this.a);
    }

    /* JADX INFO: renamed from: lambda$history$1$com-dofamine-oxide-CompanionPanels, reason: not valid java name */
    /* synthetic */ void m18lambda$history$1$comdofamineoxideCompanionPanels(LinearLayout linearLayout, TextView textView, final int i, List list) throws Exception {
        linearLayout.removeView(textView);
        linearLayout.addView(list.isEmpty() ? text(t("Сохранённых записей пока нет", "No saved recordings yet"), 14, this.muted) : text(t("Последние записи: ", "Recent recordings: ") + list.size(), 12, this.muted));
        for (int i2 = 0; i2 < list.size(); i2++) {
            final VideoCatalog.Clip clip = (VideoCatalog.Clip) list.get(i2);
            LinearLayout linearLayout2 = new LinearLayout(this.a);
            linearLayout2.setOrientation(1);
            linearLayout2.setPadding(dp(10), dp(8), dp(10), dp(12));
            linearLayout2.setBackground(shape(Color.argb(18, 128, 128, 128)));
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
            layoutParams.topMargin = dp(12);
            linearLayout.addView(linearLayout2, layoutParams);
            if (i2 < 24) {
                final ImageView imageView = new ImageView(this.a);
                imageView.setScaleType(ImageView.ScaleType.CENTER_CROP);
                imageView.setContentDescription(clip.name);
                linearLayout2.addView(imageView, new LinearLayout.LayoutParams(-1, dp(144)));
                this.thumbs.execute(new Runnable() { // from class: com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda23
                    @Override // java.lang.Runnable
                    public final void run() {
                        this.f$0.m19lambda$history$2$comdofamineoxideCompanionPanels(clip, i, imageView);
                    }
                });
            }
            linearLayout2.addView(text(clip.name, 14, this.ink));
            linearLayout2.addView(text((clip.duration > 0 ? String.format(Locale.ROOT, "%d:%02d · ", Long.valueOf(clip.duration / OpenStreetMapTileProviderConstants.ONE_MINUTE), Long.valueOf((clip.duration / 1000) % 60)) : "") + String.format(Locale.getDefault(), "%.1f MB", Double.valueOf(clip.size / 1000000.0d)) + " · " + new SimpleDateFormat("dd.MM.yyyy HH:mm", Locale.getDefault()).format(new Date(clip.date)), 12, this.muted));
            button(linearLayout2, t("Смотреть", "Play"), new Runnable() { // from class: com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda24
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.m21lambda$history$4$comdofamineoxideCompanionPanels(clip);
                }
            });
            button(linearLayout2, t("Удалить запись", "Delete recording"), new Runnable() { // from class: com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda25
                @Override // java.lang.Runnable
                public final void run() {
                    this.f$0.m22lambda$history$5$comdofamineoxideCompanionPanels(clip);
                }
            });
        }
    }

    /* JADX INFO: renamed from: lambda$history$2$com-dofamine-oxide-CompanionPanels, reason: not valid java name */
    /* synthetic */ void m19lambda$history$2$comdofamineoxideCompanionPanels(VideoCatalog.Clip clip, final int i, final ImageView imageView) {
        final Bitmap bitmapThumbnail;
        try {
            bitmapThumbnail = VideoCatalog.thumbnail(this.a, clip);
        } catch (RuntimeException e) {
            bitmapThumbnail = null;
        }
        this.main.post(new Runnable() { // from class: com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda5
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m20lambda$history$3$comdofamineoxideCompanionPanels(i, bitmapThumbnail, imageView);
            }
        });
    }

    /* JADX INFO: renamed from: lambda$history$3$com-dofamine-oxide-CompanionPanels, reason: not valid java name */
    /* synthetic */ void m20lambda$history$3$comdofamineoxideCompanionPanels(int i, Bitmap bitmap, ImageView imageView) {
        if (alive() && this.epoch == i && bitmap != null) {
            imageView.setImageBitmap(bitmap);
        } else if (bitmap != null) {
            bitmap.recycle();
        }
    }

    /* JADX INFO: renamed from: lambda$history$4$com-dofamine-oxide-CompanionPanels, reason: not valid java name */
    /* synthetic */ void m21lambda$history$4$comdofamineoxideCompanionPanels(VideoCatalog.Clip clip) {
        try {
            ((MainActivity) this.a).startCompanionIntent(new Intent("android.intent.action.VIEW").setDataAndType(clip.uri, "video/mp4").addFlags(1), PLAYER);
        } catch (RuntimeException e) {
            toast(t("Не найден видеоплеер или файл недоступен", "No video player or file unavailable"));
        }
    }

    /* JADX INFO: renamed from: lambda$history$5$com-dofamine-oxide-CompanionPanels, reason: not valid java name */
    /* synthetic */ void m22lambda$history$5$comdofamineoxideCompanionPanels(final VideoCatalog.Clip clip) {
        builder().setTitle(t("Удалить запись?", "Delete recording?")).setMessage(clip.name).setPositiveButton(t("Удалить", "Delete"), new DialogInterface.OnClickListener() { // from class: com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda22
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i) {
                this.f$0.m23lambda$history$6$comdofamineoxideCompanionPanels(clip, dialogInterface, i);
            }
        }).setNegativeButton(t("Отмена", "Cancel"), (DialogInterface.OnClickListener) null).show();
    }

    /* JADX INFO: renamed from: lambda$history$6$com-dofamine-oxide-CompanionPanels, reason: not valid java name */
    /* synthetic */ void m23lambda$history$6$comdofamineoxideCompanionPanels(final VideoCatalog.Clip clip, DialogInterface dialogInterface, int i) {
        run(new Work() { // from class: com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda8
            @Override // com.dofamine.oxide.CompanionPanels.Work
            public final Object run() {
                return this.f$0.m24lambda$history$7$comdofamineoxideCompanionPanels(clip);
            }
        }, new Done() { // from class: com.dofamine.oxide.CompanionPanels$$ExternalSyntheticLambda9
            @Override // com.dofamine.oxide.CompanionPanels.Done
            public final void accept(Object obj) throws Exception {
                this.f$0.m25lambda$history$8$comdofamineoxideCompanionPanels((Boolean) obj);
            }
        });
    }

    /* JADX INFO: renamed from: lambda$history$7$com-dofamine-oxide-CompanionPanels, reason: not valid java name */
    /* synthetic */ Boolean m24lambda$history$7$comdofamineoxideCompanionPanels(VideoCatalog.Clip clip) throws Exception {
        VideoCatalog.delete(this.a, clip);
        return true;
    }

    /* JADX INFO: renamed from: lambda$history$8$com-dofamine-oxide-CompanionPanels, reason: not valid java name */
    /* synthetic */ void m25lambda$history$8$comdofamineoxideCompanionPanels(Boolean bool) throws Exception {
        history();
    }

    void permissionResult(int[] iArr) {
        if (iArr.length <= 0 || iArr[0] != 0) {
            toast(t("Нет доступа к записям", "Recording access denied"));
        } else {
            history();
        }
    }

    void close() {
        this.closed = true;
        this.epoch++;
        if (this.panel != null) {
            this.panel.dismiss();
        }
        this.io.shutdown();
        this.thumbs.shutdownNow();
        this.main.removeCallbacksAndMessages(null);
    }
}
