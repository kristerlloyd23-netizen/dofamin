package com.dofamine.oxide;

import android.content.Context;
import android.content.pm.PackageInfo;
import android.net.ConnectivityManager;
import android.net.Network;
import android.net.NetworkCapabilities;
import android.os.SystemClock;
import android.security.keystore.KeyGenParameterSpec;
import android.util.Base64;
import androidx.core.app.NotificationCompat;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.URL;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.security.KeyPairGenerator;
import java.security.KeyStore;
import java.security.MessageDigest;
import java.security.PrivateKey;
import java.security.Signature;
import java.security.spec.ECGenParameterSpec;
import java.util.Locale;
import java.util.concurrent.Executors;
import java.util.concurrent.ThreadFactory;
import java.util.concurrent.TimeUnit;
import javax.crypto.Cipher;
import javax.crypto.KeyGenerator;
import javax.crypto.spec.GCMParameterSpec;
import javax.net.ssl.HttpsURLConnection;
import kotlin.UByte;
import org.json.JSONException;
import org.json.JSONObject;
import top.niunaijun.blackbox.utils.ShellUtils;

/* JADX INFO: loaded from: classes3.dex */
final class VipAccess {
    static final String CHANNEL = "https://t.me/fyxod_cpp";
    private static final String DEVICE = "DofaminePanelDeviceV1";
    private static final String ENDPOINT = "https://p1084164.ihc.xyz/connect";
    private static final Object LOCK = new Object();
    private static final Object START_LOCK = new Object();
    private static final String STATE = "DofaminePanelStorageV1";
    private static boolean scheduled;
    private static volatile boolean trusted;
    private static volatile long trustedAt;
    private final Context context;

    private boolean localAccess() {
        if (new KeyAccess(this.context).hasAccess()) {
            return this.context.getSharedPreferences("fyxod_local_vip_v1", 0).getBoolean("active", false);
        }
        return false;
    }

    VipAccess(Context context) {
        this.context = context.getApplicationContext();
        synchronized (START_LOCK) {
            if (!scheduled) {
                scheduled = true;
                Executors.newSingleThreadScheduledExecutor(new ThreadFactory() { // from class: com.dofamine.oxide.VipAccess$$ExternalSyntheticLambda0
                    @Override // java.util.concurrent.ThreadFactory
                    public final Thread newThread(Runnable runnable) {
                        return VipAccess.lambda$new$0(runnable);
                    }
                }).scheduleWithFixedDelay(new Runnable() { // from class: com.dofamine.oxide.VipAccess$$ExternalSyntheticLambda1
                    @Override // java.lang.Runnable
                    public final void run() {
                        this.f$0.m133lambda$new$1$comdofamineoxideVipAccess();
                    }
                }, 1L, 60L, TimeUnit.SECONDS);
            }
        }
    }

    static /* synthetic */ Thread lambda$new$0(Runnable runnable) {
        Thread thread = new Thread(runnable, "dofamine-license-renew");
        thread.setDaemon(true);
        return thread;
    }

    /* JADX INFO: renamed from: lambda$new$1$com-dofamine-oxide-VipAccess, reason: not valid java name */
    /* synthetic */ void m133lambda$new$1$comdofamineoxideVipAccess() {
        try {
            if (stateFile().exists()) {
                prepare();
            }
        } catch (IOException e) {
        }
    }

    File file() {
        return new File(this.context.getFilesDir(), "access-v1.vip");
    }

    private File stateFile() {
        return new File(this.context.getFilesDir(), "panel-key-state-v1");
    }

    private KeyStore keys() throws Exception {
        KeyStore keyStore = KeyStore.getInstance("AndroidKeyStore");
        keyStore.load(null);
        if (!keyStore.containsAlias(DEVICE)) {
            KeyPairGenerator keyPairGenerator = KeyPairGenerator.getInstance("EC", "AndroidKeyStore");
            keyPairGenerator.initialize(new KeyGenParameterSpec.Builder(DEVICE, 12).setAlgorithmParameterSpec(new ECGenParameterSpec("secp256r1")).setDigests("SHA-256").build());
            keyPairGenerator.generateKeyPair();
        }
        if (!keyStore.containsAlias(STATE)) {
            KeyGenerator keyGenerator = KeyGenerator.getInstance("AES", "AndroidKeyStore");
            keyGenerator.init(new KeyGenParameterSpec.Builder(STATE, 3).setBlockModes("GCM").setEncryptionPaddings("NoPadding").build());
            keyGenerator.generateKey();
        }
        return keyStore;
    }

    private String serial(KeyStore keyStore) throws Exception {
        return StableDeviceIdentity.read(this.context);
    }

    private String expectedDevice(KeyStore keyStore) throws Exception {
        return hex(MessageDigest.getInstance("SHA-256").digest(serial(keyStore).getBytes(StandardCharsets.US_ASCII)));
    }

    private static String hex(byte[] bArr) {
        StringBuilder sb = new StringBuilder();
        for (byte b : bArr) {
            sb.append(String.format(Locale.ROOT, "%02x", Integer.valueOf(b & UByte.MAX_VALUE)));
        }
        return sb.toString();
    }

    private String hash(File file) throws Exception {
        FileInputStream fileInputStream = new FileInputStream(file);
        try {
            MessageDigest messageDigest = MessageDigest.getInstance("SHA-512");
            byte[] bArr = new byte[16384];
            while (true) {
                int i = fileInputStream.read(bArr);
                if (i == -1) {
                    String strHex = hex(messageDigest.digest());
                    fileInputStream.close();
                    return strHex;
                }
                messageDigest.update(bArr, 0, i);
            }
        } catch (Throwable th) {
            try {
                fileInputStream.close();
            } catch (Throwable th2) {
                th.addSuppressed(th2);
            }
            throw th;
        }
    }

    /* JADX WARN: Code duplicated, block: B:22:0x0097  */
    private boolean trustedBuild() {
        boolean z;
        long jElapsedRealtime = SystemClock.elapsedRealtime();
        if (jElapsedRealtime - trustedAt >= 30000 || trustedAt == 0) {
            try {
                PackageInfo packageInfo = this.context.getPackageManager().getPackageInfo(this.context.getPackageName(), 64);
                if (packageInfo.signatures != null) {
                    z = true;
                    if (packageInfo.signatures.length != 1 || !"428b549823a4f3010218b270db81b8dea32f9115edcf58898a38839826ed3a5ece86fe792c4e0db47aab7c940e3968220bb16dfcca36052070d6e6ab2c482b96".equals(hex(MessageDigest.getInstance("SHA-512").digest(packageInfo.signatures[0].toByteArray()))) || !"af4f85158fef99d2a7a13fcba95ac35dcda3cd33bc1305e982fc76e93d84544c7333ec3c33a4547de6bb9c7dbf8773d8b443245911452c97c51e0533f24af061".equals(hash(new File(this.context.getApplicationInfo().nativeLibraryDir, "libdofamine_exec.so"))) || !"2e6b6ae892d2865770d0607261968dd90998d38e2371a13f38f12456ddcb5a8f1f935bc2e151ac9148126b35e3c3f909a18bdd975613dd4bc8ca06cd712d8119".equals(hash(new File(this.context.getApplicationInfo().nativeLibraryDir, "libdofamine_license.so"))) || (this.context.getApplicationInfo().flags & 2) != 0) {
                        z = false;
                    }
                } else {
                    z = false;
                }
                trusted = z;
            } catch (Exception e) {
                trusted = false;
            }
            trustedAt = jElapsedRealtime;
        }
        return trusted;
    }

    boolean hasAccess() {
        if (!new KeyAccess(this.context).hasAccess()) {
            return false;
        }
        boolean zLocalAccess = localAccess();
        if (zLocalAccess) {
            return zLocalAccess;
        }
        try {
            if (file().isFile() && file().length() <= 2048 && trustedBuild() && LicenseBridge.available()) {
                String str = new String(Files.readAllBytes(file().toPath()), StandardCharsets.US_ASCII);
                return str.length() <= 2048 && LicenseBridge.panelCheck(str, expectedDevice(keys()), "af4f85158fef99d2a7a13fcba95ac35dcda3cd33bc1305e982fc76e93d84544c7333ec3c33a4547de6bb9c7dbf8773d8b443245911452c97c51e0533f24af061", System.currentTimeMillis() / 1000);
            }
            return false;
        } catch (Exception e) {
            return false;
        }
    }

    private String loadKey(KeyStore keyStore) throws Exception {
        if (!stateFile().isFile()) {
            return "";
        }
        FileInputStream fileInputStream = new FileInputStream(stateFile());
        try {
            byte[] bArrBounded = ConfigDocument.bounded(fileInputStream, 1024);
            fileInputStream.close();
            if (bArrBounded.length < 29) {
                throw new IOException("Повреждено состояние ключа.");
            }
            Cipher cipher = Cipher.getInstance("AES/GCM/NoPadding");
            cipher.init(2, keyStore.getKey(STATE, null), new GCMParameterSpec(128, bArrBounded, 0, 12));
            cipher.updateAAD(STATE.getBytes(StandardCharsets.US_ASCII));
            return new String(cipher.doFinal(bArrBounded, 12, bArrBounded.length - 12), StandardCharsets.UTF_8);
        } catch (Throwable th) {
            try {
                fileInputStream.close();
            } catch (Throwable th2) {
                th.addSuppressed(th2);
            }
            throw th;
        }
    }

    private void saveKey(KeyStore keyStore, String str) throws Exception {
        Cipher cipher = Cipher.getInstance("AES/GCM/NoPadding");
        cipher.init(1, keyStore.getKey(STATE, null));
        cipher.updateAAD(STATE.getBytes(StandardCharsets.US_ASCII));
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        byteArrayOutputStream.write(cipher.getIV());
        byteArrayOutputStream.write(cipher.doFinal(str.getBytes(StandardCharsets.UTF_8)));
        atomic(stateFile(), byteArrayOutputStream.toByteArray());
    }

    private boolean vpnActive() {
        try {
            ConnectivityManager connectivityManager = (ConnectivityManager) this.context.getSystemService(ConnectivityManager.class);
            for (Network network : connectivityManager.getAllNetworks()) {
                NetworkCapabilities networkCapabilities = connectivityManager.getNetworkCapabilities(network);
                if (networkCapabilities != null && networkCapabilities.hasTransport(4)) {
                    return true;
                }
            }
        } catch (RuntimeException e) {
        }
        return false;
    }

    private IOException networkError(Exception exc) {
        return new IOException(vpnActive() ? "Не удалось проверить ключ. Обнаружен VPN: выключите VPN и повторите проверку." : "Не удалось связаться с панелью. Проверьте интернет; если включён VPN, выключите его и повторите. Это не означает, что ключ неверный.", exc);
    }

    boolean activate(String str) throws IOException {
        if (str != null && KeyAccess.matches(str)) {
            if (!new KeyAccess(this.context).hasAccess()) {
                throw new IOException("Local access required.");
            }
            if (this.context.getSharedPreferences("fyxod_local_vip_v1", 0).edit().putBoolean("active", true).commit()) {
                return true;
            }
            throw new IOException("Could not save VIP key");
        }
        this.context.getSharedPreferences("fyxod_local_vip_v1", 0).edit().putBoolean("active", false).commit();
        synchronized (LOCK) {
            try {
                KeyStore keyStoreKeys = keys();
                String strTrim = str == null ? "" : str.trim();
                if (strTrim.isEmpty()) {
                    strTrim = loadKey(keyStoreKeys);
                }
                if (!LicenseKey.valid(strTrim)) {
                    throw new IOException("Введите ваш VIP ключ.");
                }
                request(keyStoreKeys, strTrim);
                saveKey(keyStoreKeys, strTrim);
            } catch (IOException e) {
                throw e;
            } catch (Exception e2) {
                throw new IOException("Не удалось защитить ключ на этой установке.", e2);
            }
        }
        return true;
    }

    void prepare() throws IOException {
        if (!new KeyAccess(this.context).hasAccess()) {
            throw new IOException("Local access required.");
        }
        if (localAccess()) {
            return;
        }
        synchronized (LOCK) {
            try {
                KeyStore keyStoreKeys = keys();
                String strLoadKey = loadKey(keyStoreKeys);
                if (strLoadKey.isEmpty()) {
                    throw new IOException("Сначала введите ключ панели.");
                }
                request(keyStoreKeys, strLoadKey);
            } catch (IOException e) {
                throw e;
            } catch (Exception e2) {
                throw new IOException("Не удалось прочитать сохранённый ключ.", e2);
            }
        }
    }

    private void request(KeyStore keyStore, String str) throws Exception {
        String str2;
        String str3;
        if (!trustedBuild()) {
            throw new IOException("Подпись APK или целостность модулей не совпадает. Установите оригинальную сборку.");
        }
        HttpsURLConnection httpsURLConnection = null;
        try {
            try {
                HttpsURLConnection httpsURLConnection2 = (HttpsURLConnection) new URL(ENDPOINT).openConnection();
                try {
                    httpsURLConnection2.setInstanceFollowRedirects(false);
                    httpsURLConnection2.setConnectTimeout(12000);
                    httpsURLConnection2.setReadTimeout(12000);
                    httpsURLConnection2.setRequestMethod("POST");
                    httpsURLConnection2.setRequestProperty("Content-Type", "application/x-www-form-urlencoded; charset=UTF-8");
                    httpsURLConnection2.setRequestProperty("Accept", "application/json");
                    httpsURLConnection2.setRequestProperty("User-Agent", "DofamineOxide/0.122 Android");
                    httpsURLConnection2.setDoOutput(true);
                    String str4 = "game=OXIDE&user_key=" + URLEncoder.encode(str, "UTF-8") + "&serial=" + serial(keyStore) + "&build=af4f85158fef99d2a7a13fcba95ac35dcda3cd33bc1305e982fc76e93d84544c7333ec3c33a4547de6bb9c7dbf8773d8b443245911452c97c51e0533f24af061";
                    byte[] encoded = keyStore.getCertificate(DEVICE).getPublicKey().getEncoded();
                    Signature signature = Signature.getInstance("SHA256withECDSA");
                    signature.initSign((PrivateKey) keyStore.getKey(DEVICE, null));
                    signature.update(("DofamineDeviceMigration 2\n" + hex(MessageDigest.getInstance("SHA-256").digest(str.getBytes(StandardCharsets.UTF_8))) + ShellUtils.COMMAND_LINE_END + serial(keyStore) + ShellUtils.COMMAND_LINE_END).getBytes(StandardCharsets.US_ASCII));
                    byte[] bytes = (str4 + "&legacy_public=" + URLEncoder.encode(Base64.encodeToString(encoded, 2), "UTF-8") + "&legacy_signature=" + URLEncoder.encode(Base64.encodeToString(signature.sign(), 2), "UTF-8")).getBytes(StandardCharsets.US_ASCII);
                    httpsURLConnection2.setFixedLengthStreamingMode(bytes.length);
                    OutputStream outputStream = httpsURLConnection2.getOutputStream();
                    try {
                        outputStream.write(bytes);
                        if (outputStream != null) {
                            outputStream.close();
                        }
                        int responseCode = httpsURLConnection2.getResponseCode();
                        InputStream inputStream = responseCode < 400 ? httpsURLConnection2.getInputStream() : httpsURLConnection2.getErrorStream();
                        if (inputStream == null) {
                            throw new IOException("No response");
                        }
                        try {
                            String str5 = new String(ConfigDocument.bounded(inputStream, 32768), StandardCharsets.UTF_8);
                            if (inputStream != null) {
                                inputStream.close();
                            }
                            if (httpsURLConnection2 != null) {
                                httpsURLConnection2.disconnect();
                            }
                            try {
                                JSONObject jSONObject = new JSONObject(str5);
                                if (!jSONObject.optBoolean(NotificationCompat.CATEGORY_STATUS, false) || responseCode != 200) {
                                    String strOptString = jSONObject.optString("reason", "");
                                    if (responseCode != 403 && responseCode != 400) {
                                        throw networkError(new IOException("HTTP " + responseCode));
                                    }
                                    file().delete();
                                    if ("EXPIRED KEY".equals(strOptString)) {
                                        str2 = "Срок ключа истёк.";
                                    } else if ("MAX DEVICE REACHED".equals(strOptString)) {
                                        str2 = "Достигнут лимит устройств ключа. Если приложение было удалено до обновления привязки, попросите владельца панели один раз сбросить устройства ключа.";
                                    } else {
                                        str2 = ("USER BLOCKED".equals(strOptString) || strOptString.contains("заблокирован")) ? "Ключ или реселлер заблокирован." : "Панель отклонила ключ: " + strOptString;
                                    }
                                    throw new IOException(str2);
                                }
                                JSONObject jSONObjectOptJSONObject = jSONObject.optJSONObject("data");
                                String strOptString2 = jSONObjectOptJSONObject != null ? jSONObjectOptJSONObject.optString("native_receipt", "") : "";
                                if (strOptString2.isEmpty()) {
                                    throw new IOException("Панель ещё не поддерживает эту сборку. Требуется обновление API.");
                                }
                                int iPanelStatus = LicenseBridge.panelStatus(strOptString2, expectedDevice(keyStore), "af4f85158fef99d2a7a13fcba95ac35dcda3cd33bc1305e982fc76e93d84544c7333ec3c33a4547de6bb9c7dbf8773d8b443245911452c97c51e0533f24af061", System.currentTimeMillis() / 1000);
                                if (iPanelStatus == 0) {
                                    atomic(file(), strOptString2.getBytes(StandardCharsets.US_ASCII));
                                    return;
                                }
                                if (iPanelStatus == 2) {
                                    str3 = "VIP: подпись ответа сервера неверна (P2).";
                                } else if (iPanelStatus == 3) {
                                    str3 = "VIP: допуск выдан другому устройству (P3).";
                                } else if (iPanelStatus == 4) {
                                    str3 = "VIP: допуск выдан другой сборке (P4).";
                                } else if (iPanelStatus != 5) {
                                    str3 = iPanelStatus == 6 ? "VIP: допуск уже истёк по часам телефона (P6). Проверьте автоматическое время и повторите." : "VIP: неверный формат ответа сервера (P1).";
                                } else {
                                    str3 = "VIP: часы телефона отстают от сервера более чем на 30 секунд (P5). Включите автоматическое время.";
                                }
                                throw new IOException(str3);
                            } catch (JSONException e) {
                                throw networkError(e);
                            }
                        } catch (Throwable th) {
                            if (inputStream == null) {
                                throw th;
                            }
                            try {
                                inputStream.close();
                            } catch (Throwable th2) {
                                th.addSuppressed(th2);
                                throw th;
                            }
                        }
                    } catch (Throwable th3) {
                        if (outputStream == null) {
                            throw th3;
                        }
                        try {
                            outputStream.close();
                        } catch (Throwable th4) {
                            th3.addSuppressed(th4);
                        }
                    }
                } catch (IOException e2) {
                    e = e2;
                    httpsURLConnection = httpsURLConnection2;
                    throw networkError(e);
                } catch (Throwable th5) {
                    th = th5;
                    httpsURLConnection = httpsURLConnection2;
                    if (httpsURLConnection != null) {
                        httpsURLConnection.disconnect();
                    }
                    throw th;
                }
            } catch (IOException e3) {
                e = e3;
            }
        } catch (Throwable th6) {
            th = th6;
        }
    }

    static void atomic(File file, byte[] bArr) throws IOException {
        File fileCreateTempFile = File.createTempFile("panel-", ".tmp", file.getParentFile());
        try {
            fileCreateTempFile.setReadable(false, false);
            fileCreateTempFile.setWritable(false, false);
            if (!fileCreateTempFile.setReadable(true, true) || !fileCreateTempFile.setWritable(true, true)) {
                throw new IOException("Не удалось защитить файл допуска.");
            }
            FileOutputStream fileOutputStream = new FileOutputStream(fileCreateTempFile);
            try {
                fileOutputStream.write(bArr);
                fileOutputStream.getFD().sync();
                fileOutputStream.close();
                if (!fileCreateTempFile.renameTo(file)) {
                    throw new IOException("Не удалось сохранить допуск.");
                }
                fileCreateTempFile.delete();
            } catch (Throwable th) {
                try {
                    fileOutputStream.close();
                } catch (Throwable th2) {
                    th.addSuppressed(th2);
                }
            }
        } catch (Throwable th3) {
            fileCreateTempFile.delete();
            throw th3;
        }
    }

    void revokeRuntime() {
        file().delete();
    }

    boolean openChannelOnce(Runnable runnable) throws IOException {
        return false;
    }
}
