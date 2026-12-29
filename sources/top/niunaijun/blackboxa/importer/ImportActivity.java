package top.niunaijun.blackboxa.importer;

import android.R;
import android.app.Activity;
import android.content.ActivityNotFoundException;
import android.content.Intent;
import android.net.Uri;
import android.os.Bundle;
import android.view.Menu;
import android.view.MenuItem;
import android.view.View;
import android.widget.ArrayAdapter;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.Spinner;
import android.widget.SpinnerAdapter;
import android.widget.TextView;
import android.widget.Toast;
import androidx.core.app.NotificationCompat;
import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.lang.reflect.Field;
import java.lang.reflect.InvocationTargetException;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.UUID;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import top.niunaijun.blackbox.utils.ShellUtils;

/* JADX INFO: loaded from: classes3.dex */
public final class ImportActivity extends Activity {
    private static final int PICK = 7361;
    private volatile boolean busy;
    private Button select;
    private TextView status;
    private int userId;
    private Spinner users;
    private final ArrayList<Integer> ids = new ArrayList<>();
    private final ExecutorService worker = Executors.newSingleThreadExecutor();

    static Object core() throws Exception {
        return Class.forName("top.niunaijun.blackbox.BlackBoxCore").getMethod("get", new Class[0]).invoke(null, new Object[0]);
    }

    static Object invoke(Object obj, String str, Class<?>[] clsArr, Object... objArr) throws Exception {
        return obj.getClass().getMethod(str, clsArr).invoke(obj, objArr);
    }

    public static void addMenu(final Activity activity, Menu menu) {
        menu.add("Установить APK / APKS / XAPK / ZIP").setOnMenuItemClickListener(new MenuItem.OnMenuItemClickListener() { // from class: top.niunaijun.blackboxa.importer.ImportActivity$$ExternalSyntheticLambda2
            @Override // android.view.MenuItem.OnMenuItemClickListener
            public final boolean onMenuItemClick(MenuItem menuItem) {
                return ImportActivity.lambda$addMenu$0(activity, menuItem);
            }
        });
    }

    static /* synthetic */ boolean lambda$addMenu$0(Activity activity, MenuItem menuItem) {
        Intent intent = new Intent(activity, (Class<?>) ImportActivity.class);
        try {
            Field declaredField = activity.getClass().getDeclaredField("currentUser");
            declaredField.setAccessible(true);
            intent.putExtra("userID", declaredField.getInt(activity));
        } catch (Exception e) {
        }
        activity.startActivity(intent);
        return true;
    }

    @Override // android.app.Activity
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setTitle("Импорт APK / APKS / XAPK");
        LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setOrientation(1);
        int i = (int) (getResources().getDisplayMetrics().density * 20.0f);
        linearLayout.setPadding(i, i, i, i);
        ScrollView scrollView = new ScrollView(this);
        scrollView.addView(linearLayout);
        setContentView(scrollView);
        TextView textView = new TextView(this);
        textView.setText("Выбери файл игры из Загрузок. Поддерживаются APK и архивы APKS/XAPK/ZIP с base и split APK.\n\nOBB и внешние данные внутри архива должны лежать в Android/obb/<пакет>/ и Android/data/<пакет>/.\n\nУстановка только новой игры: существующие игры и их данные не перезаписываются. Нужен запас места для распаковки и установки. Это не обновление совместимости движка BlackBox с Android 15.");
        linearLayout.addView(textView);
        this.users = new Spinner(this);
        linearLayout.addView(this.users);
        int intExtra = getIntent().getIntExtra("userID", 0);
        if (bundle != null) {
            intExtra = bundle.getInt("userID", intExtra);
        }
        try {
            for (Object obj : (List) invoke(core(), "getUsers", new Class[0], new Object[0])) {
                int i2 = obj.getClass().getField("id").getInt(obj);
                if (i2 >= 0) {
                    this.ids.add(Integer.valueOf(i2));
                }
            }
        } catch (Exception e) {
            show("Не получить пользователей: " + message(e));
        }
        if (!this.ids.contains(Integer.valueOf(intExtra))) {
            this.ids.add(Integer.valueOf(intExtra));
        }
        if (this.ids.isEmpty()) {
            this.ids.add(0);
        }
        ArrayList arrayList = new ArrayList();
        Iterator<Integer> it = this.ids.iterator();
        while (it.hasNext()) {
            arrayList.add("Виртуальный пользователь " + it.next().intValue());
        }
        this.users.setAdapter((SpinnerAdapter) new ArrayAdapter(this, R.layout.simple_spinner_dropdown_item, arrayList));
        this.users.setSelection(this.ids.indexOf(Integer.valueOf(intExtra)));
        this.userId = intExtra;
        this.select = new Button(this);
        this.select.setText("Выбрать APK / APKS / XAPK");
        linearLayout.addView(this.select);
        this.select.setOnClickListener(new View.OnClickListener() { // from class: top.niunaijun.blackboxa.importer.ImportActivity$$ExternalSyntheticLambda1
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.m1578lambda$onCreate$0$topniunaijunblackboxaimporterImportActivity(view);
            }
        });
        this.status = new TextView(this);
        this.status.setTextIsSelectable(true);
        linearLayout.addView(this.status);
        if (bundle != null) {
            this.status.setText(bundle.getString(NotificationCompat.CATEGORY_STATUS, ""));
        }
    }

    /* JADX INFO: renamed from: lambda$onCreate$0$top-niunaijun-blackboxa-importer-ImportActivity, reason: not valid java name */
    /* synthetic */ void m1578lambda$onCreate$0$topniunaijunblackboxaimporterImportActivity(View view) {
        this.userId = this.ids.get(this.users.getSelectedItemPosition()).intValue();
        Intent intent = new Intent("android.intent.action.OPEN_DOCUMENT");
        intent.addCategory("android.intent.category.OPENABLE");
        intent.setType("*/*");
        intent.addFlags(1);
        try {
            startActivityForResult(intent, PICK);
        } catch (ActivityNotFoundException e) {
            show("Не найден системный выбор файлов");
        }
    }

    @Override // android.app.Activity
    protected void onSaveInstanceState(Bundle bundle) {
        bundle.putInt("userID", this.userId);
        bundle.putString(NotificationCompat.CATEGORY_STATUS, this.status.getText().toString());
        super.onSaveInstanceState(bundle);
    }

    @Override // android.app.Activity
    public void onBackPressed() {
        if (this.busy) {
            Toast.makeText(this, "Дождись завершения импорта", 0).show();
        } else {
            super.onBackPressed();
        }
    }

    @Override // android.app.Activity
    protected void onDestroy() {
        this.worker.shutdown();
        super.onDestroy();
    }

    @Override // android.app.Activity
    protected void onActivityResult(int i, int i2, Intent intent) {
        super.onActivityResult(i, i2, intent);
        if (i != PICK || i2 != -1 || intent == null || intent.getData() == null) {
            return;
        }
        final Uri data = intent.getData();
        this.busy = true;
        this.select.setEnabled(false);
        this.users.setEnabled(false);
        show("Читаю выбранный файл…");
        this.worker.execute(new Runnable() { // from class: top.niunaijun.blackboxa.importer.ImportActivity$$ExternalSyntheticLambda3
            @Override // java.lang.Runnable
            public final void run() throws Throwable {
                this.f$0.m1576lambda$onActivityResult$0$topniunaijunblackboxaimporterImportActivity(data);
            }
        });
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r1v0 */
    /* JADX WARN: Type inference failed for: r1v1 */
    /* JADX WARN: Type inference failed for: r1v3, types: [java.io.File] */
    /* JADX WARN: Type inference failed for: r1v4 */
    /* JADX WARN: Type inference failed for: r1v46 */
    /* JADX WARN: Type inference failed for: r1v47 */
    /* JADX WARN: Type inference failed for: r1v6 */
    /* JADX INFO: renamed from: lambda$onActivityResult$0$top-niunaijun-blackboxa-importer-ImportActivity, reason: not valid java name */
    /* synthetic */ void m1576lambda$onActivityResult$0$topniunaijunblackboxaimporterImportActivity(Uri uri) throws Throwable {
        Runnable runnable;
        int i;
        ?? r1 = 0;
        File file = null;
        try {
            try {
                File file2 = new File(getCacheDir(), "game-import-" + UUID.randomUUID());
                try {
                    try {
                        if (!file2.mkdirs()) {
                            throw new IOException("Не создать папку импорта");
                        }
                        File file3 = new File(file2, "input.zip");
                        InputStream inputStreamOpenInputStream = getContentResolver().openInputStream(uri);
                        try {
                            if (inputStreamOpenInputStream == null) {
                                throw new IOException("Файл недоступен");
                            }
                            ArchivePlan.copy(inputStreamOpenInputStream, file3, ArchivePlan.MAX_BYTES);
                            if (inputStreamOpenInputStream != null) {
                                inputStreamOpenInputStream.close();
                            }
                            show("Проверяю и распаковываю APK, split и ресурсы…");
                            ArchivePlan archivePlanUnpack = ArchivePlan.unpack(file3, file2);
                            file3.delete();
                            String stringExtra = getIntent().getStringExtra("expectedPackage");
                            if (stringExtra != null && !stringExtra.equals(archivePlanUnpack.packageName)) {
                                throw new IOException("Выбран не APK Oxide: " + archivePlanUnpack.packageName);
                            }
                            Object objCore = core();
                            for (Object obj : (List) invoke(objCore, "getUsers", new Class[0], new Object[0])) {
                                if (((Boolean) invoke(objCore, "isInstalled", new Class[]{String.class, Integer.TYPE}, archivePlanUnpack.packageName, Integer.valueOf(obj.getClass().getField("id").getInt(obj)))).booleanValue()) {
                                    throw new IOException("Игра уже установлена в виртуалке. Для чистой установки используй отдельную установку BlackBox или сначала удали её через меню, сохранив нужные данные.");
                                }
                            }
                            File file4 = (File) Class.forName("top.niunaijun.blackbox.core.env.BEnvironment").getMethod("getExternalUserDir", Integer.TYPE).invoke(null, Integer.valueOf(this.userId));
                            String[] strArr = {"data", "obb"};
                            for (int i2 = 0; i2 < 2; i2++) {
                                File fileInside = ArchivePlan.inside(file4, "Android/" + strArr[i2] + "/" + archivePlanUnpack.packageName);
                                String[] list = fileInside.list();
                                if (fileInside.exists() && (list == null || list.length != 0)) {
                                    throw new IOException("Папка ресурсов уже содержит данные: " + fileInside);
                                }
                            }
                            show("Устанавливаю " + archivePlanUnpack.packageName + " (APK: " + archivePlanUnpack.apks.size() + ")…");
                            Object objInvoke = invoke(objCore, "installPackageAsUser", new Class[]{File.class, Integer.TYPE}, archivePlanUnpack.base, Integer.valueOf(this.userId));
                            if (!((Boolean) objInvoke.getClass().getField("success").get(objInvoke)).booleanValue()) {
                                throw new IOException("BlackBox: " + objInvoke.getClass().getField(NotificationCompat.CATEGORY_MESSAGE).get(objInvoke));
                            }
                            if (!archivePlanUnpack.packageName.equals(objInvoke.getClass().getField("packageName").get(objInvoke))) {
                                throw new IOException("Установлен неожиданный пакет");
                            }
                            try {
                                i = 0;
                                for (String str : archivePlanUnpack.resourcePaths) {
                                    try {
                                        File fileInside2 = ArchivePlan.inside(new File(file2, "resources"), str);
                                        File fileInside3 = ArchivePlan.inside(file4, str);
                                        if (fileInside3.exists()) {
                                            throw new IOException("Ресурс уже существует: " + str);
                                        }
                                        File file5 = new File(fileInside3.getParentFile(), fileInside3.getName() + ".import-part");
                                        FileInputStream fileInputStream = new FileInputStream(fileInside2);
                                        try {
                                            ArchivePlan.copy(fileInputStream, file5, ArchivePlan.MAX_BYTES);
                                            fileInputStream.close();
                                            if (!file5.renameTo(fileInside3)) {
                                                file5.delete();
                                                throw new IOException("Не сохранить ресурс: " + str);
                                            }
                                            i++;
                                        } catch (Throwable th) {
                                            try {
                                                fileInputStream.close();
                                            } catch (Throwable th2) {
                                                th.addSuppressed(th2);
                                            }
                                            throw th;
                                        }
                                    } catch (Exception e) {
                                        e = e;
                                        throw new IOException("APK установлен, ресурсы скопированы частично (" + i + "). Не запускай игру: удали эту новую установку через BlackBox и повтори импорт. Причина: " + message(e), e);
                                    }
                                }
                                String str2 = "\nВернись в Non Root: игра готова к запуску.";
                                show("Готово: " + archivePlanUnpack.packageName + "\nПользователь: " + this.userId + "\nAPK: " + archivePlanUnpack.apks.size() + "\nФайлов OBB/данных: " + i + ShellUtils.COMMAND_LINE_END + (i == 0 ? "В выбранном файле нет OBB/внешних данных. Игра скачает недостающие ресурсы сама." : "Ресурсы скопированы в хранилище виртуального пользователя.") + "\nВернись в Non Root: игра готова к запуску.");
                                delete(file2);
                                this.busy = false;
                                runnable = new Runnable() { // from class: top.niunaijun.blackboxa.importer.ImportActivity$$ExternalSyntheticLambda4
                                    @Override // java.lang.Runnable
                                    public final void run() {
                                        this.f$0.m1577lambda$onActivityResult$1$topniunaijunblackboxaimporterImportActivity();
                                    }
                                };
                                r1 = str2;
                                runOnUiThread(runnable);
                            } catch (Exception e2) {
                                e = e2;
                                i = 0;
                            }
                        } catch (Throwable th3) {
                            if (inputStreamOpenInputStream != null) {
                                try {
                                    inputStreamOpenInputStream.close();
                                } catch (Throwable th4) {
                                    th3.addSuppressed(th4);
                                }
                            }
                            throw th3;
                        }
                    } catch (Throwable th5) {
                        th = th5;
                        r1 = file2;
                        if (r1 != 0) {
                            delete(r1);
                        }
                        this.busy = false;
                        runOnUiThread(new Runnable() { // from class: top.niunaijun.blackboxa.importer.ImportActivity$$ExternalSyntheticLambda4
                            @Override // java.lang.Runnable
                            public final void run() {
                                this.f$0.m1577lambda$onActivityResult$1$topniunaijunblackboxaimporterImportActivity();
                            }
                        });
                        throw th;
                    }
                } catch (Exception e3) {
                    e = e3;
                    file = file2;
                    show("Импорт не завершён: " + message(e));
                    if (file != null) {
                        delete(file);
                    }
                    this.busy = false;
                    runnable = new Runnable() { // from class: top.niunaijun.blackboxa.importer.ImportActivity$$ExternalSyntheticLambda4
                        @Override // java.lang.Runnable
                        public final void run() {
                            this.f$0.m1577lambda$onActivityResult$1$topniunaijunblackboxaimporterImportActivity();
                        }
                    };
                    r1 = file;
                }
            } catch (Throwable th6) {
                th = th6;
            }
        } catch (Exception e4) {
            e = e4;
        }
    }

    /* JADX INFO: renamed from: lambda$onActivityResult$1$top-niunaijun-blackboxa-importer-ImportActivity, reason: not valid java name */
    /* synthetic */ void m1577lambda$onActivityResult$1$topniunaijunblackboxaimporterImportActivity() {
        if (isFinishing()) {
            return;
        }
        this.select.setEnabled(true);
        this.users.setEnabled(true);
    }

    static String message(Throwable th) {
        while ((th instanceof InvocationTargetException) && th.getCause() != null) {
            th = th.getCause();
        }
        return th.getMessage() == null ? th.toString() : th.getMessage();
    }

    private void show(final String str) {
        runOnUiThread(new Runnable() { // from class: top.niunaijun.blackboxa.importer.ImportActivity$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.m1579lambda$show$0$topniunaijunblackboxaimporterImportActivity(str);
            }
        });
    }

    /* JADX INFO: renamed from: lambda$show$0$top-niunaijun-blackboxa-importer-ImportActivity, reason: not valid java name */
    /* synthetic */ void m1579lambda$show$0$topniunaijunblackboxaimporterImportActivity(String str) {
        if (this.status == null || isFinishing()) {
            return;
        }
        this.status.setText(str);
    }

    static void delete(File file) {
        File[] fileArrListFiles = file.listFiles();
        if (fileArrListFiles != null) {
            for (File file2 : fileArrListFiles) {
                delete(file2);
            }
        }
        file.delete();
    }
}
