package top.niunaijun.blackbox.core;

import android.content.Context;
import android.content.pm.ApplicationInfo;
import android.os.Process;
import android.text.TextUtils;
import java.io.File;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.Map;
import java.util.Objects;
import top.niunaijun.blackbox.BlackBoxCore;
import top.niunaijun.blackbox.app.BActivityThread;
import top.niunaijun.blackbox.core.env.BEnvironment;
import top.niunaijun.blackbox.utils.FileUtils;
import top.niunaijun.blackbox.utils.TrieTree;

/* JADX INFO: loaded from: classes2.dex */
public class IOCore {
    public static final String TAG = "IOCore";
    private final Map<String, String> mRedirectMap = new LinkedHashMap();
    private static final IOCore sIOCore = new IOCore();
    private static final TrieTree mTrieTree = new TrieTree();
    private static final TrieTree sBlackTree = new TrieTree();
    private static final Map<String, Map<String, String>> sCachePackageRedirect = new HashMap();

    public static IOCore get() {
        return sIOCore;
    }

    public void addRedirect(String str, String str2) {
        if (TextUtils.isEmpty(str) || TextUtils.isEmpty(str2) || this.mRedirectMap.get(str) != null) {
            return;
        }
        mTrieTree.add(str);
        this.mRedirectMap.put(str, str2);
        if (!new File(str2).exists()) {
            FileUtils.mkdirs(str2);
        }
        NativeCore.addIORule(str, str2);
    }

    public void addBlackRedirect(String str) {
        if (TextUtils.isEmpty(str)) {
            return;
        }
        sBlackTree.add(str);
    }

    public String redirectPath(String str) {
        if (TextUtils.isEmpty(str) || str.contains("/blackbox/")) {
            return str;
        }
        String strSearch = sBlackTree.search(str);
        if (!TextUtils.isEmpty(strSearch)) {
            return strSearch;
        }
        String strSearch2 = mTrieTree.search(str);
        return !TextUtils.isEmpty(strSearch2) ? str.replace(strSearch2, (CharSequence) Objects.requireNonNull(this.mRedirectMap.get(strSearch2))) : str;
    }

    public File redirectPath(File file) {
        if (file == null) {
            return null;
        }
        return new File(redirectPath(file.getAbsolutePath()));
    }

    public String redirectPath(String str, Map<String, String> map) {
        if (TextUtils.isEmpty(str)) {
            return str;
        }
        String strSearch = mTrieTree.search(str);
        return !TextUtils.isEmpty(strSearch) ? str.replace(strSearch, (CharSequence) Objects.requireNonNull(map.get(strSearch))) : str;
    }

    public File redirectPath(File file, Map<String, String> map) {
        if (file == null) {
            return null;
        }
        return new File(redirectPath(file.getAbsolutePath(), map));
    }

    public void enableRedirect(Context context) {
        Map<String, String> linkedHashMap = new LinkedHashMap<>();
        HashSet hashSet = new HashSet();
        String packageName = context.getPackageName();
        try {
            ApplicationInfo applicationInfo = BlackBoxCore.getBPackageManager().getApplicationInfo(packageName, 128, BActivityThread.getUserId());
            int hostUserId = BlackBoxCore.getHostUserId();
            linkedHashMap.put(String.format("/data/data/%s/lib", packageName), applicationInfo.nativeLibraryDir);
            linkedHashMap.put(String.format("/data/user/%d/%s/lib", Integer.valueOf(hostUserId), packageName), applicationInfo.nativeLibraryDir);
            linkedHashMap.put(String.format("/data/data/%s", packageName), applicationInfo.dataDir);
            linkedHashMap.put(String.format("/data/user/%d/%s", Integer.valueOf(hostUserId), packageName), applicationInfo.dataDir);
            if (BlackBoxCore.getContext().getExternalCacheDir() != null && context.getExternalCacheDir() != null) {
                File externalUserDir = BEnvironment.getExternalUserDir(BActivityThread.getUserId());
                linkedHashMap.put("/sdcard", externalUserDir.getAbsolutePath());
                linkedHashMap.put(String.format("/storage/emulated/%d", Integer.valueOf(hostUserId)), externalUserDir.getAbsolutePath());
                hashSet.add("/sdcard/Pictures");
                hashSet.add(String.format("/storage/emulated/%d/Pictures", Integer.valueOf(hostUserId)));
            }
            if (BlackBoxCore.get().isHideRoot()) {
                hideRoot(linkedHashMap);
            }
            proc(linkedHashMap);
        } catch (Exception e) {
            e.printStackTrace();
        }
        for (String str : linkedHashMap.keySet()) {
            get().addRedirect(str, linkedHashMap.get(str));
        }
        Iterator it = hashSet.iterator();
        while (it.hasNext()) {
            get().addBlackRedirect((String) it.next());
        }
        NativeCore.enableIO();
    }

    private void hideRoot(Map<String, String> map) {
        map.put("/system/app/Superuser.apk", "/system/app/Superuser.apk-fake");
        map.put("/sbin/su", "/sbin/su-fake");
        map.put("/system/bin/su", "/system/bin/su-fake");
        map.put("/system/xbin/su", "/system/xbin/su-fake");
        map.put("/data/local/xbin/su", "/data/local/xbin/su-fake");
        map.put("/data/local/bin/su", "/data/local/bin/su-fake");
        map.put("/system/sd/xbin/su", "/system/sd/xbin/su-fake");
        map.put("/system/bin/failsafe/su", "/system/bin/failsafe/su-fake");
        map.put("/data/local/su", "/data/local/su-fake");
        map.put("/su/bin/su", "/su/bin/su-fake");
        map.put("/debug_ramdisk/su", "/debug_ramdisk/su-fake");
        map.put("/system_ext/bin/su", "/system_ext/bin/su-fake");
        map.put("/vendor/bin/su", "/vendor/bin/su-fake");
    }

    private void proc(Map<String, String> map) {
        int appPid = BActivityThread.getAppPid();
        String str = "/proc/" + Process.myPid() + "/";
        String absolutePath = new File(BEnvironment.getProcDir(appPid), "cmdline").getAbsolutePath();
        map.put(str + "cmdline", absolutePath);
        map.put("/proc/self/cmdline", absolutePath);
    }
}
