package com.dofamine.oxide;

import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.AtomicMoveNotSupportedException;
import java.nio.file.Files;
import java.nio.file.StandardCopyOption;
import java.text.Normalizer;
import java.util.ArrayList;
import java.util.Base64;
import java.util.Comparator;
import java.util.List;
import java.util.UUID;
import top.niunaijun.blackbox.core.system.user.BUserHandle;
import top.niunaijun.blackbox.utils.ShellUtils;

/* JADX INFO: loaded from: classes3.dex */
final class ProfileStore {
    static final int LIMIT = 32;
    private final File directory;

    static final class Entry {
        final byte[] config;
        final String id;
        final long modified;
        final String name;

        Entry(String str, String str2, byte[] bArr, long j) {
            this.id = str;
            this.name = str2;
            this.config = bArr;
            this.modified = j;
        }
    }

    ProfileStore(File file) throws IOException {
        this.directory = file.getCanonicalFile();
        if (!this.directory.isDirectory() && !this.directory.mkdirs()) {
            throw new IOException("Cannot create profiles");
        }
    }

    static String name(String str) throws IOException {
        String strNormalize = Normalizer.normalize(str == null ? "" : str.trim(), Normalizer.Form.NFKC);
        if (!strNormalize.isEmpty()) {
            if (strNormalize.codePointCount(0, strNormalize.length()) <= 48) {
                for (int i = 0; i < strNormalize.length(); i++) {
                    if (Character.isISOControl(strNormalize.charAt(i)) || strNormalize.charAt(i) == '/' || strNormalize.charAt(i) == '\\') {
                        throw new IOException("Invalid profile name");
                    }
                }
                return strNormalize;
            }
        }
        throw new IOException("Name must contain 1–48 characters");
    }

    static byte[] pack(String str, byte[] bArr) throws IOException {
        ConfigDocument.parse(bArr);
        return ("DofamineProfile 1\n" + Base64.getEncoder().encodeToString(name(str).getBytes(StandardCharsets.UTF_8)) + ShellUtils.COMMAND_LINE_END + new String(bArr, StandardCharsets.UTF_8)).getBytes(StandardCharsets.UTF_8);
    }

    static Entry unpack(byte[] bArr) throws IOException {
        if (bArr.length > 20000) {
            throw new IOException("Profile too large");
        }
        String str = new String(bArr, StandardCharsets.UTF_8);
        int iIndexOf = str.indexOf(10);
        int i = iIndexOf + 1;
        int iIndexOf2 = str.indexOf(10, i);
        if (iIndexOf < 0 || iIndexOf2 < 0 || !str.substring(0, iIndexOf).equals("DofamineProfile 1")) {
            throw new IOException("Invalid profile file");
        }
        try {
            String strName = name(new String(Base64.getDecoder().decode(str.substring(i, iIndexOf2)), StandardCharsets.UTF_8));
            byte[] bytes = str.substring(iIndexOf2 + 1).getBytes(StandardCharsets.UTF_8);
            ConfigDocument.parse(bytes);
            return new Entry("", strName, bytes, 0L);
        } catch (IllegalArgumentException e) {
            throw new IOException("Invalid profile name");
        }
    }

    synchronized List<Entry> list() throws IOException {
        ArrayList arrayList;
        arrayList = new ArrayList();
        File[] fileArrListFiles = this.directory.listFiles();
        if (fileArrListFiles == null) {
            throw new IOException("Cannot list profiles");
        }
        for (File file : fileArrListFiles) {
            if (file.getName().matches("[a-f0-9-]{36}\\.dofprofile") && !Files.isSymbolicLink(file.toPath())) {
                try {
                    Entry entryUnpack = unpack(read(file, BUserHandle.AID_CACHE_GID_START));
                    arrayList.add(new Entry(file.getName(), entryUnpack.name, entryUnpack.config, file.lastModified()));
                } catch (IOException e) {
                }
            }
        }
        arrayList.sort(new Comparator() { // from class: com.dofamine.oxide.ProfileStore$$ExternalSyntheticLambda0
            @Override // java.util.Comparator
            public final int compare(Object obj, Object obj2) {
                return Long.compare(((ProfileStore.Entry) obj2).modified, ((ProfileStore.Entry) obj).modified);
            }
        });
        return arrayList;
    }

    synchronized Entry save(String str, byte[] bArr, boolean z) throws IOException {
        String strName;
        String str2;
        strName = name(str);
        List<Entry> list = list();
        Entry entry = null;
        for (Entry entry2 : list) {
            if (entry2.name.equalsIgnoreCase(strName)) {
                entry = entry2;
            }
        }
        if (entry != null && !z) {
            throw new IOException("A profile with this name already exists");
        }
        if (entry == null && list.size() >= 32) {
            throw new IOException("Profile limit: 32");
        }
        str2 = entry == null ? UUID.randomUUID() + ".dofprofile" : entry.id;
        atomic(new File(this.directory, str2), pack(strName, bArr));
        return new Entry(str2, strName, bArr, System.currentTimeMillis());
    }

    synchronized void delete(Entry entry) throws IOException {
        if (!resolve(entry.id).delete()) {
            throw new IOException("Cannot delete profile");
        }
    }

    private File resolve(String str) throws IOException {
        if (!str.matches("[a-f0-9-]{36}\\.dofprofile")) {
            throw new IOException("Invalid profile id");
        }
        File file = new File(this.directory, str);
        if (Files.isSymbolicLink(file.toPath()) || !this.directory.equals(file.getCanonicalFile().getParentFile())) {
            throw new IOException("Invalid profile path");
        }
        return file;
    }

    static byte[] read(File file, int i) throws IOException {
        FileInputStream fileInputStream = new FileInputStream(file);
        try {
            byte[] bArrBounded = ConfigDocument.bounded(fileInputStream, i);
            fileInputStream.close();
            return bArrBounded;
        } catch (Throwable th) {
            try {
                fileInputStream.close();
            } catch (Throwable th2) {
                th.addSuppressed(th2);
            }
            throw th;
        }
    }

    static void atomic(File file, byte[] bArr) throws IOException {
        File fileCreateTempFile = File.createTempFile("profile-", ".tmp", file.getParentFile());
        try {
            if (!fileCreateTempFile.setReadable(false, false) || !fileCreateTempFile.setWritable(false, false) || !fileCreateTempFile.setReadable(true, true) || !fileCreateTempFile.setWritable(true, true)) {
                throw new IOException("Cannot protect file");
            }
            FileOutputStream fileOutputStream = new FileOutputStream(fileCreateTempFile);
            try {
                fileOutputStream.write(bArr);
                fileOutputStream.getFD().sync();
                fileOutputStream.close();
                try {
                    Files.move(fileCreateTempFile.toPath(), file.toPath(), StandardCopyOption.ATOMIC_MOVE, StandardCopyOption.REPLACE_EXISTING);
                } catch (AtomicMoveNotSupportedException e) {
                    Files.move(fileCreateTempFile.toPath(), file.toPath(), StandardCopyOption.REPLACE_EXISTING);
                }
                fileCreateTempFile.delete();
            } catch (Throwable th) {
                try {
                    fileOutputStream.close();
                } catch (Throwable th2) {
                    th.addSuppressed(th2);
                    throw th;
                }
            }
        } catch (Throwable th3) {
            fileCreateTempFile.delete();
            throw th3;
        }
    }
}
