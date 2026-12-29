package org.osmdroid.util;

import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.io.IOException;
import java.io.InputStream;
import java.io.RandomAccessFile;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Collections;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Set;
import java.util.TreeSet;

/* JADX INFO: loaded from: classes.dex */
public class GEMFFile {
    private static final int FILE_COPY_BUFFER_SIZE = 1024;
    private static final long FILE_SIZE_LIMIT = 1073741824;
    private static final int TILE_SIZE = 256;
    private static final int U32_SIZE = 4;
    private static final int U64_SIZE = 8;
    private static final int VERSION = 4;
    private int mCurrentSource;
    private final List<String> mFileNames;
    private final List<Long> mFileSizes;
    private final List<RandomAccessFile> mFiles;
    private final String mLocation;
    private final List<GEMFRange> mRangeData;
    private boolean mSourceLimited;
    private final LinkedHashMap<Integer, String> mSources;

    public GEMFFile(File file) throws IOException {
        this(file.getAbsolutePath());
    }

    public GEMFFile(String str) throws IOException {
        this.mFiles = new ArrayList();
        this.mFileNames = new ArrayList();
        this.mRangeData = new ArrayList();
        this.mFileSizes = new ArrayList();
        this.mSources = new LinkedHashMap<>();
        this.mSourceLimited = false;
        this.mCurrentSource = 0;
        this.mLocation = str;
        openFiles();
        readHeader();
    }

    public GEMFFile(String str, List<File> list) throws IOException {
        Iterator it;
        Iterator<File> it2;
        File[] fileArr;
        int i;
        File[] fileArr2;
        int i2;
        File[] fileArr3;
        int i3;
        this.mFiles = new ArrayList();
        this.mFileNames = new ArrayList();
        this.mRangeData = new ArrayList();
        this.mFileSizes = new ArrayList();
        this.mSources = new LinkedHashMap<>();
        this.mSourceLimited = false;
        this.mCurrentSource = 0;
        this.mLocation = str;
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        Iterator<File> it3 = list.iterator();
        while (it3.hasNext()) {
            File next = it3.next();
            LinkedHashMap linkedHashMap2 = new LinkedHashMap();
            File[] fileArrListFiles = next.listFiles();
            int length = fileArrListFiles.length;
            int i4 = 0;
            while (i4 < length) {
                File file = fileArrListFiles[i4];
                try {
                    Integer.parseInt(file.getName());
                    LinkedHashMap linkedHashMap3 = new LinkedHashMap();
                    File[] fileArrListFiles2 = file.listFiles();
                    int length2 = fileArrListFiles2.length;
                    int i5 = 0;
                    while (i5 < length2) {
                        File file2 = fileArrListFiles2[i5];
                        try {
                            Integer.parseInt(file2.getName());
                            LinkedHashMap linkedHashMap4 = new LinkedHashMap();
                            File[] fileArrListFiles3 = file2.listFiles();
                            int length3 = fileArrListFiles3.length;
                            int i6 = 0;
                            while (i6 < length3) {
                                int i7 = length3;
                                File file3 = fileArrListFiles3[i6];
                                File[] fileArr4 = fileArrListFiles3;
                                try {
                                    fileArr3 = fileArrListFiles2;
                                    try {
                                        i3 = length2;
                                        try {
                                            Integer.parseInt(file3.getName().substring(0, file3.getName().indexOf(46)));
                                            linkedHashMap4.put(Integer.valueOf(Integer.parseInt(file3.getName().substring(0, file3.getName().indexOf(46)))), file3);
                                        } catch (NumberFormatException unused) {
                                        }
                                    } catch (NumberFormatException unused2) {
                                        i3 = length2;
                                    }
                                } catch (NumberFormatException unused3) {
                                    fileArr3 = fileArrListFiles2;
                                }
                                i6++;
                                length3 = i7;
                                fileArrListFiles3 = fileArr4;
                                fileArrListFiles2 = fileArr3;
                                length2 = i3;
                            }
                            fileArr2 = fileArrListFiles2;
                            i2 = length2;
                            linkedHashMap3.put(new Integer(file2.getName()), linkedHashMap4);
                        } catch (NumberFormatException unused4) {
                            fileArr2 = fileArrListFiles2;
                            i2 = length2;
                        }
                        i5++;
                        it3 = it3;
                        fileArrListFiles = fileArrListFiles;
                        length = length;
                        fileArrListFiles2 = fileArr2;
                        length2 = i2;
                    }
                    it2 = it3;
                    fileArr = fileArrListFiles;
                    i = length;
                    linkedHashMap2.put(Integer.valueOf(Integer.parseInt(file.getName())), linkedHashMap3);
                } catch (NumberFormatException unused5) {
                    it2 = it3;
                    fileArr = fileArrListFiles;
                    i = length;
                }
                i4++;
                it3 = it2;
                fileArrListFiles = fileArr;
                length = i;
            }
            linkedHashMap.put(next.getName(), linkedHashMap2);
        }
        LinkedHashMap linkedHashMap5 = new LinkedHashMap();
        LinkedHashMap linkedHashMap6 = new LinkedHashMap();
        int i8 = 0;
        for (String str2 : linkedHashMap.keySet()) {
            linkedHashMap5.put(str2, new Integer(i8));
            linkedHashMap6.put(new Integer(i8), str2);
            i8++;
        }
        ArrayList<GEMFRange> arrayList = new ArrayList();
        Iterator it4 = linkedHashMap.keySet().iterator();
        while (it4.hasNext()) {
            String str3 = (String) it4.next();
            for (Integer num : ((LinkedHashMap) linkedHashMap.get(str3)).keySet()) {
                LinkedHashMap linkedHashMap7 = new LinkedHashMap();
                for (Integer num2 : new TreeSet(((LinkedHashMap) ((LinkedHashMap) linkedHashMap.get(str3)).get(num)).keySet())) {
                    ArrayList arrayList2 = new ArrayList();
                    Iterator it5 = ((LinkedHashMap) ((LinkedHashMap) ((LinkedHashMap) linkedHashMap.get(str3)).get(num)).get(num2)).keySet().iterator();
                    while (it5.hasNext()) {
                        arrayList2.add((Integer) it5.next());
                    }
                    if (arrayList2.size() != 0) {
                        Collections.sort(arrayList2);
                        if (!linkedHashMap7.containsKey(arrayList2)) {
                            linkedHashMap7.put(arrayList2, new ArrayList());
                        }
                        ((List) linkedHashMap7.get(arrayList2)).add(num2);
                    }
                }
                LinkedHashMap linkedHashMap8 = new LinkedHashMap();
                for (List list2 : linkedHashMap7.keySet()) {
                    TreeSet treeSet = new TreeSet((Collection) linkedHashMap7.get(list2));
                    ArrayList arrayList3 = new ArrayList();
                    int iIntValue = ((Integer) treeSet.first()).intValue();
                    while (true) {
                        it = it4;
                        if (iIntValue >= ((Integer) treeSet.last()).intValue() + 1) {
                            break;
                        }
                        if (treeSet.contains(new Integer(iIntValue))) {
                            arrayList3.add(new Integer(iIntValue));
                        } else if (arrayList3.size() > 0) {
                            linkedHashMap8.put(list2, arrayList3);
                            arrayList3 = new ArrayList();
                        }
                        iIntValue++;
                        it4 = it;
                    }
                    if (arrayList3.size() > 0) {
                        linkedHashMap8.put(list2, arrayList3);
                    }
                    it4 = it;
                }
                Iterator it6 = it4;
                for (List list3 : linkedHashMap8.keySet()) {
                    TreeSet treeSet2 = new TreeSet(list3);
                    TreeSet treeSet3 = new TreeSet((Collection) linkedHashMap7.get(list3));
                    GEMFRange gEMFRange = new GEMFRange();
                    gEMFRange.zoom = num;
                    gEMFRange.sourceIndex = (Integer) linkedHashMap5.get(str3);
                    gEMFRange.xMin = (Integer) treeSet3.first();
                    gEMFRange.xMax = (Integer) treeSet3.last();
                    for (int iIntValue2 = ((Integer) treeSet2.first()).intValue(); iIntValue2 < ((Integer) treeSet2.last()).intValue() + 1; iIntValue2++) {
                        if (treeSet2.contains(new Integer(iIntValue2))) {
                            if (gEMFRange.yMin == null) {
                                gEMFRange.yMin = Integer.valueOf(iIntValue2);
                            }
                            gEMFRange.yMax = Integer.valueOf(iIntValue2);
                        } else if (gEMFRange.yMin != null) {
                            arrayList.add(gEMFRange);
                            gEMFRange = new GEMFRange();
                            gEMFRange.zoom = num;
                            gEMFRange.sourceIndex = (Integer) linkedHashMap5.get(str3);
                            gEMFRange.xMin = (Integer) treeSet3.first();
                            gEMFRange.xMax = (Integer) treeSet3.last();
                        }
                    }
                    if (gEMFRange.yMin != null) {
                        arrayList.add(gEMFRange);
                    }
                }
                it4 = it6;
            }
        }
        Iterator it7 = linkedHashMap5.keySet().iterator();
        int length4 = 0;
        while (it7.hasNext()) {
            length4 += ((String) it7.next()).length() + 8;
        }
        long size = length4 + 12 + (arrayList.size() * 32) + 4;
        for (GEMFRange gEMFRange2 : arrayList) {
            gEMFRange2.offset = Long.valueOf(size);
            for (int iIntValue3 = gEMFRange2.xMin.intValue(); iIntValue3 < gEMFRange2.xMax.intValue() + 1; iIntValue3++) {
                for (int iIntValue4 = gEMFRange2.yMin.intValue(); iIntValue4 < gEMFRange2.yMax.intValue() + 1; iIntValue4++) {
                    size += 12;
                }
            }
        }
        RandomAccessFile randomAccessFile = new RandomAccessFile(str, "rw");
        randomAccessFile.writeInt(4);
        randomAccessFile.writeInt(256);
        randomAccessFile.writeInt(linkedHashMap5.size());
        for (String str4 : linkedHashMap5.keySet()) {
            randomAccessFile.writeInt(((Integer) linkedHashMap5.get(str4)).intValue());
            randomAccessFile.writeInt(str4.length());
            randomAccessFile.write(str4.getBytes());
        }
        randomAccessFile.writeInt(arrayList.size());
        for (GEMFRange gEMFRange3 : arrayList) {
            randomAccessFile.writeInt(gEMFRange3.zoom.intValue());
            randomAccessFile.writeInt(gEMFRange3.xMin.intValue());
            randomAccessFile.writeInt(gEMFRange3.xMax.intValue());
            randomAccessFile.writeInt(gEMFRange3.yMin.intValue());
            randomAccessFile.writeInt(gEMFRange3.yMax.intValue());
            randomAccessFile.writeInt(gEMFRange3.sourceIndex.intValue());
            randomAccessFile.writeLong(gEMFRange3.offset.longValue());
        }
        Iterator it8 = arrayList.iterator();
        long j = size;
        while (it8.hasNext()) {
            GEMFRange gEMFRange4 = (GEMFRange) it8.next();
            for (int iIntValue5 = gEMFRange4.xMin.intValue(); iIntValue5 < gEMFRange4.xMax.intValue() + 1; iIntValue5++) {
                int iIntValue6 = gEMFRange4.yMin.intValue();
                while (iIntValue6 < gEMFRange4.yMax.intValue() + 1) {
                    randomAccessFile.writeLong(j);
                    long length5 = ((File) ((LinkedHashMap) ((LinkedHashMap) ((LinkedHashMap) linkedHashMap.get(linkedHashMap6.get(gEMFRange4.sourceIndex))).get(gEMFRange4.zoom)).get(Integer.valueOf(iIntValue5))).get(Integer.valueOf(iIntValue6))).length();
                    randomAccessFile.writeInt((int) length5);
                    j += length5;
                    iIntValue6++;
                    it8 = it8;
                }
            }
        }
        byte[] bArr = new byte[1024];
        int i9 = 0;
        for (GEMFRange gEMFRange5 : arrayList) {
            for (int iIntValue7 = gEMFRange5.xMin.intValue(); iIntValue7 < gEMFRange5.xMax.intValue() + 1; iIntValue7++) {
                int iIntValue8 = gEMFRange5.yMin.intValue();
                while (iIntValue8 < gEMFRange5.yMax.intValue() + 1) {
                    size += ((File) ((LinkedHashMap) ((LinkedHashMap) ((LinkedHashMap) linkedHashMap.get(linkedHashMap6.get(gEMFRange5.sourceIndex))).get(gEMFRange5.zoom)).get(Integer.valueOf(iIntValue7))).get(Integer.valueOf(iIntValue8))).length();
                    if (size > FILE_SIZE_LIMIT) {
                        randomAccessFile.close();
                        i9++;
                        randomAccessFile = new RandomAccessFile(str + "-" + i9, "rw");
                        size = 0L;
                    }
                    FileInputStream fileInputStream = new FileInputStream((File) ((LinkedHashMap) ((LinkedHashMap) ((LinkedHashMap) linkedHashMap.get(linkedHashMap6.get(gEMFRange5.sourceIndex))).get(gEMFRange5.zoom)).get(Integer.valueOf(iIntValue7))).get(Integer.valueOf(iIntValue8)));
                    LinkedHashMap linkedHashMap9 = linkedHashMap6;
                    for (int i10 = fileInputStream.read(bArr, 0, 1024); i10 != -1; i10 = fileInputStream.read(bArr, 0, 1024)) {
                        randomAccessFile.write(bArr, 0, i10);
                    }
                    fileInputStream.close();
                    iIntValue8++;
                    linkedHashMap6 = linkedHashMap9;
                }
            }
        }
        randomAccessFile.close();
        openFiles();
        readHeader();
    }

    public void close() throws IOException {
        Iterator<RandomAccessFile> it = this.mFiles.iterator();
        while (it.hasNext()) {
            it.next().close();
        }
    }

    private void openFiles() throws FileNotFoundException {
        File file = new File(this.mLocation);
        this.mFiles.add(new RandomAccessFile(file, "r"));
        this.mFileNames.add(file.getPath());
        int i = 0;
        while (true) {
            i++;
            File file2 = new File(this.mLocation + "-" + i);
            if (!file2.exists()) {
                return;
            }
            this.mFiles.add(new RandomAccessFile(file2, "r"));
            this.mFileNames.add(file2.getPath());
        }
    }

    private void readHeader() throws IOException {
        RandomAccessFile randomAccessFile = this.mFiles.get(0);
        Iterator<RandomAccessFile> it = this.mFiles.iterator();
        while (it.hasNext()) {
            this.mFileSizes.add(Long.valueOf(it.next().length()));
        }
        int i = randomAccessFile.readInt();
        if (i != 4) {
            throw new IOException("Bad file version: " + i);
        }
        int i2 = randomAccessFile.readInt();
        if (i2 != 256) {
            throw new IOException("Bad tile size: " + i2);
        }
        int i3 = randomAccessFile.readInt();
        for (int i4 = 0; i4 < i3; i4++) {
            int i5 = randomAccessFile.readInt();
            int i6 = randomAccessFile.readInt();
            byte[] bArr = new byte[i6];
            randomAccessFile.read(bArr, 0, i6);
            this.mSources.put(new Integer(i5), new String(bArr));
        }
        int i7 = randomAccessFile.readInt();
        for (int i8 = 0; i8 < i7; i8++) {
            GEMFRange gEMFRange = new GEMFRange();
            gEMFRange.zoom = Integer.valueOf(randomAccessFile.readInt());
            gEMFRange.xMin = Integer.valueOf(randomAccessFile.readInt());
            gEMFRange.xMax = Integer.valueOf(randomAccessFile.readInt());
            gEMFRange.yMin = Integer.valueOf(randomAccessFile.readInt());
            gEMFRange.yMax = Integer.valueOf(randomAccessFile.readInt());
            gEMFRange.sourceIndex = Integer.valueOf(randomAccessFile.readInt());
            gEMFRange.offset = Long.valueOf(randomAccessFile.readLong());
            this.mRangeData.add(gEMFRange);
        }
    }

    public String getName() {
        return this.mLocation;
    }

    public LinkedHashMap<Integer, String> getSources() {
        return this.mSources;
    }

    public void selectSource(int i) {
        if (this.mSources.containsKey(new Integer(i))) {
            this.mSourceLimited = true;
            this.mCurrentSource = i;
        }
    }

    public void acceptAnySource() {
        this.mSourceLimited = false;
    }

    public Set<Integer> getZoomLevels() {
        TreeSet treeSet = new TreeSet();
        Iterator<GEMFRange> it = this.mRangeData.iterator();
        while (it.hasNext()) {
            treeSet.add(it.next().zoom);
        }
        return treeSet;
    }

    /* JADX WARN: Code duplicated, block: B:134:? A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:91:0x0166 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:99:0x015c A[EXC_TOP_SPLITTER, SYNTHETIC] */
    public InputStream getInputStream(int i, int i2, int i3) throws Throwable {
        ByteArrayOutputStream byteArrayOutputStream;
        GEMFRange next;
        GEMFInputStream gEMFInputStream;
        ByteArrayOutputStream byteArrayOutputStream2;
        long j;
        int i4;
        Iterator<GEMFRange> it = this.mRangeData.iterator();
        while (true) {
            byteArrayOutputStream = null;
            if (!it.hasNext()) {
                next = null;
                break;
            }
            next = it.next();
            if (i3 == next.zoom.intValue() && i >= next.xMin.intValue() && i <= next.xMax.intValue() && i2 >= next.yMin.intValue() && i2 <= next.yMax.intValue() && (!this.mSourceLimited || next.sourceIndex.intValue() == this.mCurrentSource)) {
                break;
            }
        }
        if (next == null) {
            return null;
        }
        try {
            long jIntValue = (((long) (((i - next.xMin.intValue()) * ((next.yMax.intValue() + 1) - next.yMin.intValue())) + (i2 - next.yMin.intValue()))) * 12) + next.offset.longValue();
            RandomAccessFile randomAccessFile = this.mFiles.get(0);
            randomAccessFile.seek(jIntValue);
            long jLongValue = randomAccessFile.readLong();
            int i5 = randomAccessFile.readInt();
            RandomAccessFile randomAccessFile2 = this.mFiles.get(0);
            if (jLongValue > this.mFileSizes.get(0).longValue()) {
                int size = this.mFileSizes.size();
                i4 = 0;
                while (i4 < size - 1 && jLongValue > this.mFileSizes.get(i4).longValue()) {
                    jLongValue -= this.mFileSizes.get(i4).longValue();
                    i4++;
                }
                randomAccessFile2 = this.mFiles.get(i4);
                j = jLongValue;
            } else {
                j = jLongValue;
                i4 = 0;
            }
            randomAccessFile2.seek(j);
            GEMFInputStream gEMFInputStream2 = new GEMFInputStream(this.mFileNames.get(i4), j, i5);
            try {
                ByteArrayOutputStream byteArrayOutputStream3 = new ByteArrayOutputStream();
                try {
                    byte[] bArr = new byte[1024];
                    while (gEMFInputStream2.available() > 0) {
                        int i6 = gEMFInputStream2.read(bArr);
                        if (i6 > 0) {
                            byteArrayOutputStream3.write(bArr, 0, i6);
                        }
                    }
                    ByteArrayInputStream byteArrayInputStream = new ByteArrayInputStream(byteArrayOutputStream3.toByteArray());
                    try {
                        byteArrayOutputStream3.close();
                    } catch (IOException e) {
                        e.printStackTrace();
                    }
                    try {
                        gEMFInputStream2.close();
                    } catch (IOException e2) {
                        e2.printStackTrace();
                    }
                    return byteArrayInputStream;
                } catch (IOException e3) {
                    gEMFInputStream = gEMFInputStream2;
                    e = e3;
                    byteArrayOutputStream2 = byteArrayOutputStream3;
                    try {
                        e.printStackTrace();
                        if (byteArrayOutputStream2 != null) {
                            try {
                                byteArrayOutputStream2.close();
                            } catch (IOException e4) {
                                e4.printStackTrace();
                            }
                        }
                        if (gEMFInputStream == null) {
                            return null;
                        }
                        try {
                            gEMFInputStream.close();
                            return null;
                        } catch (IOException e5) {
                            e5.printStackTrace();
                            return null;
                        }
                    } catch (Throwable th) {
                        th = th;
                        byteArrayOutputStream = byteArrayOutputStream2;
                        if (byteArrayOutputStream != null) {
                            try {
                                byteArrayOutputStream.close();
                            } catch (IOException e6) {
                                e6.printStackTrace();
                            }
                        }
                        if (gEMFInputStream != null) {
                            try {
                                gEMFInputStream.close();
                                throw th;
                            } catch (IOException e7) {
                                e7.printStackTrace();
                                throw th;
                            }
                        }
                        throw th;
                    }
                } catch (Throwable th2) {
                    byteArrayOutputStream = byteArrayOutputStream3;
                    gEMFInputStream = gEMFInputStream2;
                    th = th2;
                    if (byteArrayOutputStream != null) {
                        byteArrayOutputStream.close();
                    }
                    if (gEMFInputStream != null) {
                        gEMFInputStream.close();
                        throw th;
                    }
                    throw th;
                }
            } catch (IOException e8) {
                byteArrayOutputStream2 = null;
                gEMFInputStream = gEMFInputStream2;
                e = e8;
            } catch (Throwable th3) {
                gEMFInputStream = gEMFInputStream2;
                th = th3;
            }
        } catch (IOException e9) {
            e = e9;
            gEMFInputStream = null;
            byteArrayOutputStream2 = null;
        } catch (Throwable th4) {
            th = th4;
            gEMFInputStream = null;
        }
    }

    private class GEMFRange {
        Long offset;
        Integer sourceIndex;
        Integer xMax;
        Integer xMin;
        Integer yMax;
        Integer yMin;
        Integer zoom;

        private GEMFRange() {
        }

        public String toString() {
            return String.format("GEMF Range: source=%d, zoom=%d, x=%d-%d, y=%d-%d, offset=0x%08X", this.sourceIndex, this.zoom, this.xMin, this.xMax, this.yMin, this.yMax, this.offset);
        }
    }

    class GEMFInputStream extends InputStream {
        RandomAccessFile raf;
        int remainingBytes;

        @Override // java.io.InputStream
        public boolean markSupported() {
            return false;
        }

        @Override // java.io.InputStream
        public long skip(long j) {
            return 0L;
        }

        GEMFInputStream(String str, long j, int i) throws IOException {
            RandomAccessFile randomAccessFile = new RandomAccessFile(str, "r");
            this.raf = randomAccessFile;
            randomAccessFile.seek(j);
            this.remainingBytes = i;
        }

        @Override // java.io.InputStream
        public int available() {
            return this.remainingBytes;
        }

        @Override // java.io.InputStream, java.io.Closeable, java.lang.AutoCloseable
        public void close() throws IOException {
            this.raf.close();
        }

        @Override // java.io.InputStream
        public int read(byte[] bArr, int i, int i2) throws IOException {
            RandomAccessFile randomAccessFile = this.raf;
            int i3 = this.remainingBytes;
            if (i2 > i3) {
                i2 = i3;
            }
            int i4 = randomAccessFile.read(bArr, i, i2);
            this.remainingBytes -= i4;
            return i4;
        }

        @Override // java.io.InputStream
        public int read() throws IOException {
            int i = this.remainingBytes;
            if (i > 0) {
                this.remainingBytes = i - 1;
                return this.raf.read();
            }
            throw new IOException("End of stream");
        }
    }
}
