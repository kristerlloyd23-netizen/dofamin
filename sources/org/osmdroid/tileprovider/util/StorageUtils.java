package org.osmdroid.tileprovider.util;

import android.content.Context;
import android.os.Build;
import android.os.Environment;
import android.os.StatFs;
import android.util.Log;
import java.io.File;
import java.io.FileOutputStream;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.Scanner;
import java.util.Set;
import java.util.UUID;

/* JADX INFO: loaded from: classes.dex */
public class StorageUtils {
    public static final String EXTERNAL_SD_CARD = "externalSdCard";
    public static final String SD_CARD = "sdCard";
    private static final String TAG = "StorageUtils";

    public static class StorageInfo {
        public String displayName;
        public final int display_number;
        public long freeSpace;
        public final boolean internal;
        public final String path;
        public boolean readonly;

        public StorageInfo(String str, boolean z, boolean z2, int i) {
            this.freeSpace = 0L;
            this.path = str;
            this.internal = z;
            this.display_number = i;
            if (Build.VERSION.SDK_INT >= 18) {
                this.freeSpace = new StatFs(str).getAvailableBytes();
            } else if (Build.VERSION.SDK_INT >= 9) {
                this.freeSpace = new File(str).getFreeSpace();
            }
            if (!z2) {
                this.readonly = !StorageUtils.isWritable(new File(str));
            }
            StringBuilder sb = new StringBuilder();
            if (z) {
                sb.append("Internal SD card");
            } else if (i > 1) {
                sb.append("SD card ");
                sb.append(i);
            } else {
                sb.append("SD card");
            }
            if (z2) {
                sb.append(" (Read only)");
            }
            this.displayName = sb.toString();
        }

        public String getDisplayName() {
            return this.displayName;
        }

        public void setDisplayName(String str) {
            this.displayName = str;
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (obj == null || getClass() != obj.getClass()) {
                return false;
            }
            StorageInfo storageInfo = (StorageInfo) obj;
            if (this.internal != storageInfo.internal || this.readonly != storageInfo.readonly || this.display_number != storageInfo.display_number || this.freeSpace != storageInfo.freeSpace) {
                return false;
            }
            String str = this.path;
            if (str == null ? storageInfo.path != null : !str.equals(storageInfo.path)) {
                return false;
            }
            String str2 = this.displayName;
            String str3 = storageInfo.displayName;
            if (str2 != null) {
                return str2.equals(str3);
            }
            return str3 == null;
        }

        public int hashCode() {
            String str = this.path;
            int iHashCode = (((((((str != null ? str.hashCode() : 0) * 31) + (this.internal ? 1 : 0)) * 31) + (this.readonly ? 1 : 0)) * 31) + this.display_number) * 31;
            long j = this.freeSpace;
            int i = (iHashCode + ((int) (j ^ (j >>> 32)))) * 31;
            String str2 = this.displayName;
            return i + (str2 != null ? str2.hashCode() : 0);
        }
    }

    public static List<StorageInfo> getStorageList() {
        return getStorageList(null);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static List<StorageInfo> getStorageList(Context context) {
        List storageListPreApi19;
        List list;
        List storageListPreApi110;
        if (Build.VERSION.SDK_INT >= 29) {
            if (context != null) {
                return getStorageListApi19(context);
            }
            return getStorageListPreApi19();
        }
        if (Build.VERSION.SDK_INT >= 19) {
            storageListPreApi110 = getStorageListPreApi19();
            if (context != null) {
                list = storageListPreApi110;
                List storageListApi19 = getStorageListApi19(context);
                storageListApi19.removeAll(storageListPreApi110);
                storageListPreApi110.addAll(storageListApi19);
                list = storageListPreApi110;
            }
        } else {
            storageListPreApi19 = getStorageListPreApi19();
            if (storageListPreApi19.size() == 0 && context != null) {
                String strReplace = context.getDatabasePath("temp.sqlite").getAbsolutePath().replace("temp.sqlite", "");
                list = storageListPreApi19;
                if (isWritable(new File(strReplace))) {
                    storageListPreApi19.add(new StorageInfo(strReplace, true, false, -1));
                    list = storageListPreApi19;
                }
            }
        }
        list = storageListPreApi19;
        list = storageListPreApi19;
        list = storageListPreApi110;
        return list;
    }

    private static List<StorageInfo> getStorageListPreApi19() {
        boolean z;
        ArrayList arrayList = new ArrayList();
        StorageInfo primarySharedStorage = getPrimarySharedStorage();
        if (primarySharedStorage != null) {
            arrayList.add(primarySharedStorage);
        }
        arrayList.addAll(tryToFindOtherVoIdManagedStorages(primarySharedStorage != null ? primarySharedStorage.path : ""));
        for (File file : getAllWritableStorageLocations()) {
            Iterator it = arrayList.iterator();
            while (true) {
                if (!it.hasNext()) {
                    z = false;
                    break;
                }
                if (((StorageInfo) it.next()).path.equals(file.getAbsolutePath())) {
                    z = true;
                    break;
                }
            }
            if (!z) {
                arrayList.add(new StorageInfo(file.getAbsolutePath(), false, false, -1));
            }
        }
        return arrayList;
    }

    private static List<StorageInfo> getStorageListApi19(Context context) {
        ArrayList arrayList = new ArrayList();
        arrayList.add(new StorageInfo(context.getFilesDir().getAbsolutePath(), true, false, -1));
        ArrayList arrayList2 = new ArrayList();
        for (File file : context.getExternalFilesDirs(null)) {
            if (file != null && "mounted".equals(Environment.getStorageState(file))) {
                arrayList2.add(file);
            }
        }
        Iterator it = arrayList2.iterator();
        while (it.hasNext()) {
            arrayList.add(new StorageInfo(((File) it.next()).getAbsolutePath(), false, false, -1));
        }
        return arrayList;
    }

    @Deprecated
    public static File getStorage() {
        return getStorage(null);
    }

    public static StorageInfo getBestWritableStorage() {
        return getBestWritableStorage(null);
    }

    @Deprecated
    public static File getStorage(Context context) {
        StorageInfo bestWritableStorage = getBestWritableStorage(context);
        if (bestWritableStorage != null) {
            return new File(bestWritableStorage.path);
        }
        return null;
    }

    public static StorageInfo getBestWritableStorage(Context context) {
        List<StorageInfo> storageList = getStorageList(context);
        StorageInfo storageInfo = null;
        for (int i = 0; i < storageList.size(); i++) {
            StorageInfo storageInfo2 = storageList.get(i);
            if (!storageInfo2.readonly && isWritable(new File(storageInfo2.path)) && (storageInfo == null || storageInfo.freeSpace < storageInfo2.freeSpace)) {
                storageInfo = storageInfo2;
            }
        }
        return storageInfo;
    }

    @Deprecated
    public static boolean isAvailable() {
        return isPrimarySharedStorageAvailable();
    }

    private static boolean isPrimarySharedStorageAvailable() {
        String externalStorageState = Environment.getExternalStorageState();
        return "mounted".equals(externalStorageState) || "mounted_ro".equals(externalStorageState);
    }

    @Deprecated
    public static String getSdCardPath() {
        return Environment.getExternalStorageDirectory().getPath() + "/";
    }

    @Deprecated
    public static boolean isWritable() {
        return "mounted".equals(Environment.getExternalStorageState());
    }

    public static boolean isWritable(File file) {
        try {
            File file2 = new File(file.getAbsolutePath() + File.separator + UUID.randomUUID().toString());
            FileOutputStream fileOutputStream = new FileOutputStream(file2);
            fileOutputStream.write("hi".getBytes());
            fileOutputStream.close();
            file2.delete();
            Log.i(TAG, file.getAbsolutePath() + " is writable");
            return true;
        } catch (Throwable unused) {
            Log.i(TAG, file.getAbsolutePath() + " is NOT writable");
            return false;
        }
    }

    public static Map<String, File> getAllStorageLocations() {
        HashMap map = new HashMap(10);
        map.putAll(tryToGetMountedStoragesFromFilesystem());
        if (!map.containsValue(Environment.getExternalStorageDirectory())) {
            map.put(SD_CARD, Environment.getExternalStorageDirectory());
        }
        for (File file : tryToGetStorageFromSystemEnv()) {
            if (file.exists() && !map.containsValue(file)) {
                map.put(SD_CARD, file);
            }
        }
        return map;
    }

    private static Set<File> getAllWritableStorageLocations() {
        HashSet hashSet = new HashSet();
        for (File file : tryToGetStorageFromSystemEnv()) {
            if (isWritable(file)) {
                hashSet.add(file);
            }
        }
        if (Environment.getExternalStorageDirectory() != null) {
            File externalStorageDirectory = Environment.getExternalStorageDirectory();
            if (isWritable(externalStorageDirectory)) {
                hashSet.add(externalStorageDirectory);
            }
        }
        for (File file2 : tryToGetMountedStoragesFromFilesystem().values()) {
            if (isWritable(file2)) {
                hashSet.add(file2);
            }
        }
        return hashSet;
    }

    private static StorageInfo getPrimarySharedStorage() {
        boolean z;
        String path = "";
        try {
            if (Environment.getExternalStorageDirectory() != null) {
                path = Environment.getExternalStorageDirectory().getPath();
            }
        } catch (Throwable th) {
            th.printStackTrace();
        }
        boolean zEquals = true;
        boolean zIsPrimarySharedStorageAvailable = false;
        try {
            z = Build.VERSION.SDK_INT >= 9 ? !Environment.isExternalStorageRemovable() : false;
        } catch (Throwable th2) {
            th2.printStackTrace();
        }
        try {
            zIsPrimarySharedStorageAvailable = isPrimarySharedStorageAvailable();
        } catch (Throwable th3) {
            th3.printStackTrace();
        }
        try {
            zEquals = Environment.getExternalStorageState().equals("mounted_ro");
        } catch (Throwable th4) {
            th4.printStackTrace();
        }
        if (zIsPrimarySharedStorageAvailable) {
            return new StorageInfo(path, z, zEquals, -1);
        }
        return null;
    }

    /* JADX WARN: Code restructure failed: missing block: B:45:0x00dc, code lost:
    
        if (r3 != null) goto L46;
     */
    /* JADX WARN: Code restructure failed: missing block: B:46:0x00de, code lost:
    
        r3.close();
        r3 = r3;
     */
    /* JADX WARN: Code restructure failed: missing block: B:50:0x00e6, code lost:
    
        if (r3 != null) goto L46;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct code enable 'Show inconsistent code' option in preferences
    */
    private static java.util.List<org.osmdroid.tileprovider.util.StorageUtils.StorageInfo> tryToFindOtherVoIdManagedStorages(java.lang.String r10) throws java.lang.Throwable {
        /*
            Method dump skipped, instruction units count: 240
            To view this dump change 'Code comments level' option to 'DEBUG'
        */
        throw new UnsupportedOperationException("Method not decompiled: org.osmdroid.tileprovider.util.StorageUtils.tryToFindOtherVoIdManagedStorages(java.lang.String):java.util.List");
    }

    /* JADX WARN: Code duplicated, block: B:104:0x0058 A[EXC_TOP_SPLITTER, PHI: r10
      0x0058: PHI (r10v3 java.util.Scanner) = (r10v2 java.util.Scanner), (r10v17 java.util.Scanner) binds: [B:25:0x0064, B:17:0x0056] A[DONT_GENERATE, DONT_INLINE], SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:109:0x00b6 A[EXC_TOP_SPLITTER, PHI: r7
      0x00b6: PHI (r7v5 java.util.Scanner) = (r7v12 java.util.Scanner), (r7v13 java.util.Scanner) binds: [B:54:0x00c1, B:47:0x00b4] A[DONT_GENERATE, DONT_INLINE], SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:99:0x018a A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Not initialized variable reg: 10, insn: 0x0187: MOVE (r7 I:??[OBJECT, ARRAY]) = (r10 I:??[OBJECT, ARRAY]), block:B:91:0x0187 */
    private static Map<String, File> tryToGetMountedStoragesFromFilesystem() throws Throwable {
        Scanner scanner;
        Scanner scanner2;
        HashMap map = new HashMap();
        ArrayList arrayList = new ArrayList(10);
        ArrayList arrayList2 = new ArrayList(10);
        arrayList.add("/mnt/sdcard");
        arrayList2.add("/mnt/sdcard");
        Scanner scanner3 = null;
        try {
            try {
                File file = new File("/proc/mounts");
                if (file.exists()) {
                    scanner = new Scanner(file);
                    while (scanner.hasNext()) {
                        try {
                            String strNextLine = scanner.nextLine();
                            if (strNextLine.startsWith("/dev/block/vold/")) {
                                String str = strNextLine.split(" ")[1];
                                if (str.equals("/mnt/sdcard")) {
                                    continue;
                                } else {
                                    arrayList.add(str);
                                }
                            }
                        } catch (Exception e) {
                            e = e;
                            e.printStackTrace();
                            if (scanner != null) {
                                try {
                                    scanner.close();
                                } catch (Exception unused) {
                                }
                            }
                        }
                    }
                } else {
                    scanner = null;
                }
                if (scanner != null) {
                    scanner.close();
                }
            } catch (Throwable th) {
                th = th;
                scanner3 = scanner2;
                if (scanner3 != null) {
                    try {
                        scanner3.close();
                    } catch (Exception unused2) {
                    }
                }
                throw th;
            }
        } catch (Exception e2) {
            e = e2;
            scanner = null;
        } catch (Throwable th2) {
            th = th2;
            if (scanner3 != null) {
                scanner3.close();
            }
            throw th;
        }
        try {
            try {
                File file2 = new File("/system/etc/vold.fstab");
                if (file2.exists()) {
                    Scanner scanner4 = new Scanner(file2);
                    while (scanner4.hasNext()) {
                        try {
                            String strNextLine2 = scanner4.nextLine();
                            if (strNextLine2.startsWith("dev_mount")) {
                                String strSubstring = strNextLine2.split(" ")[2];
                                if (strSubstring.contains(":")) {
                                    strSubstring = strSubstring.substring(0, strSubstring.indexOf(":"));
                                }
                                if (!strSubstring.equals("/mnt/sdcard")) {
                                    arrayList2.add(strSubstring);
                                }
                            }
                        } catch (Exception e3) {
                            e = e3;
                            scanner3 = scanner4;
                            e.printStackTrace();
                            if (scanner3 != null) {
                                try {
                                    scanner3.close();
                                } catch (Exception unused3) {
                                }
                            }
                        } catch (Throwable th3) {
                            th = th3;
                            scanner3 = scanner4;
                            if (scanner3 != null) {
                                try {
                                    scanner3.close();
                                } catch (Exception unused4) {
                                }
                            }
                            throw th;
                        }
                    }
                    scanner3 = scanner4;
                }
                if (scanner3 != null) {
                    scanner3.close();
                }
            } catch (Exception e4) {
                e = e4;
            }
            int i = 0;
            while (i < arrayList.size()) {
                if (!arrayList2.contains((String) arrayList.get(i))) {
                    arrayList.remove(i);
                    i--;
                }
                i++;
            }
            arrayList2.clear();
            ArrayList arrayList3 = new ArrayList(10);
            Iterator it = arrayList.iterator();
            while (it.hasNext()) {
                File file3 = new File((String) it.next());
                if (file3.exists() && file3.isDirectory() && file3.canWrite()) {
                    File[] fileArrListFiles = file3.listFiles();
                    StringBuilder sb = new StringBuilder("[");
                    if (fileArrListFiles != null) {
                        for (File file4 : fileArrListFiles) {
                            sb.append(file4.getName().hashCode());
                            sb.append(":");
                            sb.append(file4.length());
                            sb.append(", ");
                        }
                    }
                    sb.append("]");
                    if (!arrayList3.contains(sb.toString())) {
                        String str2 = "sdCard_" + map.size();
                        if (map.size() == 0) {
                            str2 = SD_CARD;
                        } else if (map.size() == 1) {
                            str2 = EXTERNAL_SD_CARD;
                        }
                        arrayList3.add(sb.toString());
                        map.put(str2, file3);
                    }
                }
            }
            return map;
        } catch (Throwable th4) {
            th = th4;
        }
    }

    private static Set<File> tryToGetStorageFromSystemEnv() {
        HashSet hashSet = new HashSet();
        String str = System.getenv("EXTERNAL_STORAGE");
        if (str != null) {
            hashSet.add(new File(str + File.separator));
        }
        String str2 = System.getenv("SECONDARY_STORAGE");
        if (str2 != null) {
            for (String str3 : str2.split(File.pathSeparator)) {
                hashSet.add(new File(str3 + File.separator));
            }
        }
        return hashSet;
    }
}
