package top.niunaijun.blackboxa.importer;

import java.io.BufferedOutputStream;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.Enumeration;
import java.util.HashMap;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import java.util.zip.CRC32;
import java.util.zip.CheckedInputStream;
import java.util.zip.ZipEntry;
import java.util.zip.ZipFile;
import kotlin.UByte;
import kotlinx.coroutines.scheduling.WorkQueueKt;

/* JADX INFO: loaded from: classes3.dex */
public final class ArchivePlan {
    public static final long MAX_BYTES = 25769803776L;
    public static final int MAX_ENTRIES = 100000;
    public File base;
    public long bytes;
    public String packageName;
    public int skippedAbis;
    public final List<File> apks = new ArrayList();
    public final List<String> resourcePaths = new ArrayList();

    public static final class Manifest {
        public String pkg;
        public boolean requiresSplits;
        public int revision;
        public long version;
        public String split = "";
        public String configFor = "";
        public final Set<String> uses = new HashSet();
        public final Set<String> abis = new HashSet();
    }

    public static String safePath(String str) throws IOException {
        if (str == null || str.isEmpty() || str.startsWith("/") || str.contains("\\") || str.contains(":")) {
            throw new IOException("Недопустимый путь в архиве");
        }
        for (String str2 : str.split("/", -1)) {
            if (str2.equals("..") || str2.equals(".") || str2.indexOf(0) >= 0) {
                throw new IOException("Небезопасный путь: " + str);
            }
        }
        return str;
    }

    public static File inside(File file, String str) throws IOException {
        File file2 = new File(file, safePath(str));
        if (!file2.getCanonicalPath().startsWith(file.getCanonicalPath() + File.separator)) {
            throw new IOException("Путь выходит за папку импорта");
        }
        return file2;
    }

    public static void copy(InputStream inputStream, File file, long j) throws IOException {
        File parentFile = file.getParentFile();
        if (!parentFile.isDirectory() && !parentFile.mkdirs()) {
            throw new IOException("Не создать папку: " + parentFile);
        }
        try {
            BufferedOutputStream bufferedOutputStream = new BufferedOutputStream(new FileOutputStream(file));
            try {
                byte[] bArr = new byte[131072];
                long j2 = 0;
                while (true) {
                    int i = inputStream.read(bArr);
                    if (i != -1) {
                        j2 += (long) i;
                        if (j2 > j) {
                            throw new IOException("Превышен лимит размера импорта");
                        }
                        bufferedOutputStream.write(bArr, 0, i);
                    } else {
                        bufferedOutputStream.close();
                        return;
                    }
                    file.delete();
                    throw e;
                }
            } catch (Throwable th) {
                try {
                    bufferedOutputStream.close();
                } catch (Throwable th2) {
                    th.addSuppressed(th2);
                }
                throw th;
            }
        } catch (IOException e) {
            file.delete();
            throw e;
        }
    }

    public static ArchivePlan unpack(File file, File file2) throws IOException {
        String str = "arm64-v8a";
        try {
            if (!((Boolean) Class.forName("android.os.Process").getMethod("is64Bit", new Class[0]).invoke(null, new Object[0])).booleanValue()) {
                str = "armeabi-v7a";
            }
        } catch (Exception e) {
        }
        return unpack(file, file2, str);
    }

    public static ArchivePlan unpack(File file, File file2, String str) throws Throwable {
        ZipFile zipFile;
        Throwable th;
        ZipFile zipFile2;
        HashSet hashSet;
        String str2;
        Enumeration<? extends ZipEntry> enumeration;
        String str3 = "Android/obb/";
        String str4 = ".apk";
        if (!str.equals("arm64-v8a") && !str.equals("armeabi-v7a")) {
            throw new IOException("Неподдерживаемая архитектура импорта");
        }
        ArchivePlan archivePlan = new ArchivePlan();
        ArrayList<File> arrayList = new ArrayList();
        Map linkedHashMap = new LinkedHashMap();
        ZipFile zipFile3 = new ZipFile(file);
        try {
            ZipEntry entry = zipFile3.getEntry("AndroidManifest.xml");
            long j = MAX_BYTES;
            int i = 1;
            try {
                if (entry != null) {
                    File fileInside = inside(file2, "apk/base.apk");
                    FileInputStream fileInputStream = new FileInputStream(file);
                    try {
                        copy(fileInputStream, fileInside, MAX_BYTES);
                        fileInputStream.close();
                        arrayList.add(fileInside);
                        zipFile2 = zipFile3;
                    } catch (Throwable th2) {
                        try {
                            fileInputStream.close();
                            throw th2;
                        } catch (Throwable th3) {
                            th2.addSuppressed(th3);
                            throw th2;
                        }
                    }
                } else {
                    HashSet hashSet2 = new HashSet();
                    Enumeration<? extends ZipEntry> enumerationEntries = zipFile3.entries();
                    int i2 = 0;
                    while (enumerationEntries.hasMoreElements()) {
                        long j2 = j;
                        ZipEntry zipEntryNextElement = enumerationEntries.nextElement();
                        int i3 = i2 + 1;
                        if (i3 > 100000) {
                            throw new IOException("Слишком много файлов в архиве");
                        }
                        String strSafePath = safePath(zipEntryNextElement.getName());
                        if (!hashSet2.add(strSafePath)) {
                            throw new IOException("Повторяющийся файл: " + strSafePath);
                        }
                        if (zipEntryNextElement.isDirectory()) {
                            hashSet = hashSet2;
                            str3 = str3;
                            str4 = str4;
                            zipFile = zipFile3;
                            enumeration = enumerationEntries;
                        } else {
                            int i4 = i;
                            if (strSafePath.toLowerCase(Locale.ROOT).endsWith(str4)) {
                                hashSet = hashSet2;
                                str2 = "apk/part-" + arrayList.size() + str4;
                                str3 = str3;
                                str4 = str4;
                            } else {
                                hashSet = hashSet2;
                                if (strSafePath.startsWith("Android/data/") || strSafePath.startsWith(str3)) {
                                    str2 = "resources/" + strSafePath;
                                } else {
                                    String strSubstring = strSafePath.substring(strSafePath.lastIndexOf(47) + 1);
                                    Matcher matcher = Pattern.compile("(?:main|patch)\\.[0-9]+\\.([A-Za-z0-9_]+(?:\\.[A-Za-z0-9_]+)+)\\.obb").matcher(strSubstring);
                                    if (matcher.matches()) {
                                        str4 = str4;
                                        str3 = str3;
                                        strSafePath = str3 + matcher.group(i4) + "/" + strSubstring;
                                        str2 = "resources/" + strSafePath;
                                    } else {
                                        str3 = str3;
                                        str4 = str4;
                                        zipFile = zipFile3;
                                        enumeration = enumerationEntries;
                                    }
                                }
                            }
                            File fileInside2 = inside(file2, str2);
                            if (fileInside2.exists()) {
                                throw new IOException("Повторяющийся ресурс после обработки XAPK: " + strSafePath);
                            }
                            CRC32 crc32 = new CRC32();
                            enumeration = enumerationEntries;
                            CheckedInputStream checkedInputStream = new CheckedInputStream(zipFile3.getInputStream(zipEntryNextElement), crc32);
                            zipFile = zipFile3;
                            try {
                                copy(checkedInputStream, fileInside2, j2 - archivePlan.bytes);
                                try {
                                    checkedInputStream.close();
                                    if ((zipEntryNextElement.getSize() >= 0 && fileInside2.length() != zipEntryNextElement.getSize()) || (zipEntryNextElement.getCrc() >= 0 && crc32.getValue() != zipEntryNextElement.getCrc())) {
                                        throw new IOException("Повреждённый файл в архиве: " + strSafePath);
                                    }
                                    archivePlan.bytes += fileInside2.length();
                                    if (archivePlan.bytes > j2) {
                                        throw new IOException("Архив слишком большой");
                                    }
                                    if (str2.startsWith("apk/")) {
                                        arrayList.add(fileInside2);
                                    } else {
                                        archivePlan.resourcePaths.add(strSafePath);
                                    }
                                } catch (Throwable th4) {
                                    th = th4;
                                    th = th;
                                    try {
                                        zipFile.close();
                                        throw th;
                                    } catch (Throwable th5) {
                                        th.addSuppressed(th5);
                                        throw th;
                                    }
                                }
                            } catch (Throwable th6) {
                                try {
                                    checkedInputStream.close();
                                    throw th6;
                                } catch (Throwable th7) {
                                    th6.addSuppressed(th7);
                                    throw th6;
                                }
                            }
                        }
                        hashSet2 = hashSet;
                        i2 = i3;
                        j = j2;
                        str4 = str4;
                        str3 = str3;
                        enumerationEntries = enumeration;
                        zipFile3 = zipFile;
                        i = 1;
                    }
                    zipFile2 = zipFile3;
                }
                zipFile2.close();
                if (arrayList.isEmpty()) {
                    throw new IOException("В архиве нет APK. Нужен APK или ZIP/APKS/XAPK с APK внутри.");
                }
                for (File file3 : arrayList) {
                    linkedHashMap.put(file3, manifest(file3));
                }
                ArrayList arrayList2 = new ArrayList();
                for (File file4 : arrayList) {
                    if (((Manifest) linkedHashMap.get(file4)).split.isEmpty() && compatible((Manifest) linkedHashMap.get(file4), str)) {
                        arrayList2.add(file4);
                    }
                }
                if (arrayList2.size() != 1) {
                    throw new IOException("Нужен один base APK. Экспортируй APKS для " + str + ", без нескольких вариантов.");
                }
                File file5 = (File) arrayList2.get(0);
                Manifest manifest = (Manifest) linkedHashMap.get(file5);
                archivePlan.packageName = manifest.pkg;
                if (archivePlan.packageName == null || !archivePlan.packageName.matches("[A-Za-z0-9_]+(\\.[A-Za-z0-9_]+)+")) {
                    throw new IOException("Некорректное имя пакета");
                }
                HashMap map = new HashMap();
                for (File file6 : arrayList) {
                    Manifest manifest2 = (Manifest) linkedHashMap.get(file6);
                    if (manifest.pkg.equals(manifest2.pkg)) {
                        arrayList = arrayList;
                        linkedHashMap = linkedHashMap;
                        if (manifest.version == manifest2.version) {
                            if (!compatible(manifest2, str)) {
                                archivePlan.skippedAbis++;
                            } else {
                                if (map.put(manifest2.split, manifest2) != null) {
                                    throw new IOException("Повтор split: " + manifest2.split);
                                }
                                archivePlan.apks.add(file6);
                            }
                        }
                    }
                    throw new IOException("APK разных пакетов или версий в одном архиве");
                }
                ArrayList<File> arrayList3 = arrayList;
                for (Manifest manifest3 : map.values()) {
                    for (String str5 : manifest3.uses) {
                        if (!map.containsKey(str5)) {
                            throw new IOException("Не хватает split: " + str5);
                        }
                    }
                    if (!manifest3.configFor.isEmpty() && !map.containsKey(manifest3.configFor)) {
                        throw new IOException("Не хватает feature split: " + manifest3.configFor);
                    }
                }
                if (manifest.requiresSplits && archivePlan.apks.size() == 1) {
                    throw new IOException("Это только base APK: для игры нужны split APK. Выбери полный APKS/XAPK.");
                }
                File fileInside3 = inside(file2, "apk/base.apk");
                if (!file5.equals(fileInside3)) {
                    if (!file5.renameTo(fileInside3)) {
                        throw new IOException("Не удалось подготовить base APK");
                    }
                    archivePlan.apks.remove(file5);
                    archivePlan.apks.add(0, fileInside3);
                }
                archivePlan.base = fileInside3;
                for (File file7 : arrayList3) {
                    if (!file7.equals(file5) && !archivePlan.apks.contains(file7) && !file7.delete()) {
                        throw new IOException("Не удалить неподходящий ABI");
                    }
                }
                for (String str6 : archivePlan.resourcePaths) {
                    String[] strArrSplit = str6.split("/", 4);
                    if (strArrSplit.length != 4 || !strArrSplit[2].equals(archivePlan.packageName)) {
                        throw new IOException("Ресурсы другого пакета: " + str6);
                    }
                }
                if (archivePlan.apks.size() > 1) {
                    new File(fileInside3.getParentFile(), ".blackbox-cluster").createNewFile();
                }
                return archivePlan;
            } catch (Throwable th8) {
                th = th8;
                zipFile = zipFile3;
                zipFile.close();
                throw th;
            }
        } catch (Throwable th9) {
            th = th9;
            zipFile = zipFile3;
        }
    }

    static boolean compatible(Manifest manifest) {
        return compatible(manifest, "arm64-v8a");
    }

    static boolean compatible(Manifest manifest, String str) {
        if (!manifest.abis.isEmpty()) {
            return manifest.abis.contains(str);
        }
        String lowerCase = manifest.split.toLowerCase(Locale.ROOT);
        return (lowerCase.contains("x86") || lowerCase.contains("mips") || (!str.equals("arm64-v8a") ? !lowerCase.contains("arm64") : !lowerCase.contains("armeabi"))) ? false : true;
    }

    public static Manifest manifest(File file) throws IOException {
        ZipFile zipFile = new ZipFile(file);
        try {
            ZipEntry entry = zipFile.getEntry("AndroidManifest.xml");
            if (entry == null || entry.getSize() > 8388608) {
                throw new IOException("Нет AndroidManifest.xml в APK");
            }
            ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
            InputStream inputStream = zipFile.getInputStream(entry);
            try {
                byte[] bArr = new byte[8192];
                do {
                    int i = inputStream.read(bArr);
                    if (i == -1) {
                        if (inputStream != null) {
                            inputStream.close();
                        }
                        Manifest manifestBinaryManifest = binaryManifest(byteArrayOutputStream.toByteArray());
                        Enumeration<? extends ZipEntry> enumerationEntries = zipFile.entries();
                        while (enumerationEntries.hasMoreElements()) {
                            String name = enumerationEntries.nextElement().getName();
                            if (name.startsWith("lib/") && name.endsWith(".so")) {
                                String[] strArrSplit = name.split("/");
                                if (strArrSplit.length == 3) {
                                    manifestBinaryManifest.abis.add(strArrSplit[1]);
                                }
                            }
                        }
                        zipFile.close();
                        return manifestBinaryManifest;
                    }
                    byteArrayOutputStream.write(bArr, 0, i);
                    try {
                        zipFile.close();
                    } catch (Throwable th) {
                        th.addSuppressed(th);
                    }
                    throw th;
                } while (byteArrayOutputStream.size() <= 8388608);
                throw new IOException("Manifest слишком большой");
            } catch (Throwable th2) {
                if (inputStream != null) {
                    try {
                        inputStream.close();
                    } catch (Throwable th3) {
                        th2.addSuppressed(th3);
                    }
                }
                throw th2;
            }
        } catch (Throwable th4) {
            zipFile.close();
            throw th4;
        }
    }

    static int u16(byte[] bArr, int i) throws IOException {
        range(bArr, i, 2);
        return ((bArr[i + 1] & UByte.MAX_VALUE) << 8) | (bArr[i] & UByte.MAX_VALUE);
    }

    static int i32(byte[] bArr, int i) throws IOException {
        return (u16(bArr, i + 2) << 16) | u16(bArr, i);
    }

    static void range(byte[] bArr, int i, int i2) throws IOException {
        if (i < 0 || i2 < 0 || i > bArr.length - i2) {
            throw new IOException("Повреждённый binary XML");
        }
    }

    static String str(List<String> list, int i) throws IOException {
        if (i == -1) {
            return "";
        }
        if (i < 0 || i >= list.size()) {
            throw new IOException("Неверный индекс XML");
        }
        return list.get(i);
    }

    static int[] length8(byte[] bArr, int i) throws IOException {
        range(bArr, i, 1);
        int i2 = i + 1;
        int i3 = bArr[i] & 255;
        if ((i3 & 128) != 0) {
            range(bArr, i2, 1);
            i3 = ((i3 & WorkQueueKt.MASK) << 8) | (bArr[i2] & 255);
            i2++;
        }
        return new int[]{i3, i2};
    }

    static int[] length16(byte[] bArr, int i) throws IOException {
        int iU16 = u16(bArr, i);
        int i2 = i + 2;
        if ((32768 & iU16) != 0) {
            iU16 = ((iU16 & 32767) << 16) | u16(bArr, i2);
            i2 += 2;
        }
        return new int[]{iU16, i2};
    }

    public static Manifest binaryManifest(byte[] bArr) throws IOException {
        int i;
        char c;
        int i2;
        String str;
        int i3;
        byte[] bArr2 = bArr;
        int i4 = 0;
        if (u16(bArr2, 0) != 3 || i32(bArr2, 4) != bArr2.length) {
            throw new IOException("Не Android binary XML");
        }
        Manifest manifest = new Manifest();
        ArrayList arrayList = new ArrayList();
        char c2 = 2;
        int iU16 = u16(bArr2, 2);
        while (iU16 < bArr2.length) {
            int iU17 = u16(bArr2, iU16);
            int iU18 = u16(bArr2, iU16 + 2);
            int iI32 = i32(bArr2, iU16 + 4);
            if (iI32 < iU18 || iI32 < 8) {
                throw new IOException("Повреждённый XML chunk");
            }
            range(bArr2, iU16, iI32);
            if (iU17 == 1) {
                int iI33 = i32(bArr2, iU16 + 8);
                int iI34 = i32(bArr2, iU16 + 16);
                int iI35 = i32(bArr2, iU16 + 20);
                if (iI33 < 0 || iI33 > 100000 || iU18 < 28) {
                    throw new IOException("Неверная таблица строк");
                }
                int i5 = i4;
                while (i5 < iI33) {
                    int iI36 = i32(bArr2, iU16 + iU18 + (i5 * 4));
                    if (iI36 < 0 || iI35 < 0 || iI36 > iI32 - iI35) {
                        throw new IOException("Неверное смещение XML");
                    }
                    int i6 = iU16 + iI35 + iI36;
                    if ((iI34 & 256) != 0) {
                        int[] iArrLength8 = length8(bArr2, length8(bArr2, i6)[1]);
                        i3 = i4;
                        range(bArr2, iArrLength8[1], iArrLength8[i3]);
                        arrayList.add(new String(bArr2, iArrLength8[1], iArrLength8[i3], StandardCharsets.UTF_8));
                    } else {
                        i3 = i4;
                        int[] iArrLength16 = length16(bArr2, i6);
                        if (iArrLength16[i3] <= iI32 / 2) {
                            range(bArr2, iArrLength16[1], iArrLength16[i3] * 2);
                            arrayList.add(new String(bArr2, iArrLength16[1], iArrLength16[i3] * 2, StandardCharsets.UTF_16LE));
                        } else {
                            throw new IOException("Неверная длина строки");
                        }
                    }
                    i5++;
                    i4 = i3;
                    c2 = c2;
                }
                i = i4;
                c = c2;
                i2 = iU16;
            } else {
                i = i4;
                c = c2;
                if (iU17 != 258) {
                    i2 = iU16;
                } else {
                    int i7 = iU18 + iU16;
                    String str2 = str(arrayList, i32(bArr2, i7 + 4));
                    int iU19 = u16(bArr2, i7 + 8);
                    int iU110 = u16(bArr2, i7 + 10);
                    int iU111 = u16(bArr2, i7 + 12);
                    char c3 = 20;
                    if (iU110 < 20 || iU111 > 10000) {
                        throw new IOException("Неверные атрибуты XML");
                    }
                    String str3 = "";
                    String str4 = "";
                    int i8 = i;
                    while (true) {
                        char c4 = c3;
                        if (i8 < iU111) {
                            int i9 = i7 + iU19 + (i8 * iU110);
                            if (i9 > (iU16 + iI32) - 20) {
                                throw new IOException("Атрибут за пределами XML");
                            }
                            String str5 = str(arrayList, i32(bArr2, i9 + 4));
                            int i10 = iU19;
                            int iI37 = i32(bArr2, i9 + 8);
                            int i11 = iU16;
                            int i12 = bArr2[i9 + 15] & UByte.MAX_VALUE;
                            int iI38 = i32(bArr2, i9 + 16);
                            if (iI37 != -1) {
                                str = str(arrayList, iI37);
                            } else {
                                str = i12 == 3 ? str(arrayList, iI38) : Integer.toString(iI38);
                            }
                            if (str2.equals("manifest")) {
                                if (str5.equals("package")) {
                                    manifest.pkg = str;
                                }
                                if (str5.equals("split")) {
                                    manifest.split = str;
                                }
                                if (str5.equals("configForSplit")) {
                                    manifest.configFor = str;
                                }
                                if (str5.equals("versionCode")) {
                                    manifest.version = (((long) iI38) & 4294967295L) | (manifest.version & (-4294967296L));
                                }
                                if (str5.equals("versionCodeMajor")) {
                                    manifest.version = (manifest.version & 4294967295L) | (((long) iI38) << 32);
                                }
                                if (str5.equals("revisionCode")) {
                                    manifest.revision = iI38;
                                }
                                if (str5.equals("isSplitRequired") && iI38 != 0) {
                                    manifest.requiresSplits = true;
                                }
                                str2 = str2;
                            } else if (str2.equals("uses-split") && str5.equals("name")) {
                                manifest.uses.add(str);
                            } else if (str2.equals("meta-data")) {
                                if (str5.equals("name")) {
                                    str3 = str;
                                }
                                if (str5.equals("value")) {
                                    str4 = str;
                                }
                            }
                            i8++;
                            bArr2 = bArr;
                            c3 = c4;
                            iU19 = i10;
                            iU16 = i11;
                        } else {
                            i2 = iU16;
                            if (!str2.equals("meta-data") || !str3.equals("com.android.vending.splits.required") || (!str4.equals("true") && !str4.equals("-1") && !str4.equals("1"))) {
                                break;
                            }
                            manifest.requiresSplits = true;
                            break;
                        }
                    }
                }
            }
            iU16 = i2 + iI32;
            bArr2 = bArr;
            i4 = i;
            c2 = c;
        }
        if (manifest.pkg != null) {
            return manifest;
        }
        throw new IOException("В манифесте нет package");
    }
}
