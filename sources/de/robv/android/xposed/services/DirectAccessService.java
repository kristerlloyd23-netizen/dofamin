package de.robv.android.xposed.services;

import java.io.BufferedInputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.InputStream;

/* JADX INFO: loaded from: classes.dex */
public final class DirectAccessService extends BaseService {
    @Override // de.robv.android.xposed.services.BaseService
    public boolean hasDirectFileAccess() {
        return true;
    }

    @Override // de.robv.android.xposed.services.BaseService
    public boolean checkFileAccess(String str, int i) {
        File file = new File(str);
        if (i == 0 && !file.exists()) {
            return false;
        }
        if ((i & 4) != 0 && !file.canRead()) {
            return false;
        }
        if ((i & 2) == 0 || file.canWrite()) {
            return (i & 1) == 0 || file.canExecute();
        }
        return false;
    }

    @Override // de.robv.android.xposed.services.BaseService
    public boolean checkFileExists(String str) {
        return new File(str).exists();
    }

    @Override // de.robv.android.xposed.services.BaseService
    public FileResult statFile(String str) throws IOException {
        File file = new File(str);
        return new FileResult(file.length(), file.lastModified());
    }

    @Override // de.robv.android.xposed.services.BaseService
    public byte[] readFile(String str) throws IOException {
        File file = new File(str);
        byte[] bArr = new byte[(int) file.length()];
        FileInputStream fileInputStream = new FileInputStream(file);
        fileInputStream.read(bArr);
        fileInputStream.close();
        return bArr;
    }

    @Override // de.robv.android.xposed.services.BaseService
    public FileResult readFile(String str, long j, long j2) throws IOException {
        File file = new File(str);
        long length = file.length();
        long jLastModified = file.lastModified();
        if (j == length && j2 == jLastModified) {
            return new FileResult(length, jLastModified);
        }
        return new FileResult(readFile(str), length, jLastModified);
    }

    @Override // de.robv.android.xposed.services.BaseService
    public FileResult readFile(String str, int i, int i2, long j, long j2) throws IOException {
        File file = new File(str);
        long length = file.length();
        long jLastModified = file.lastModified();
        if (j == length && j2 == jLastModified) {
            return new FileResult(length, jLastModified);
        }
        if (i <= 0 && i2 <= 0) {
            return new FileResult(readFile(str), length, jLastModified);
        }
        if (i > 0 && i >= length) {
            throw new IllegalArgumentException("Offset " + i + " is out of range for " + str);
        }
        if (i < 0) {
            i = 0;
        }
        if (i2 > 0 && i + i2 > length) {
            throw new IllegalArgumentException("Length " + i2 + " is out of range for " + str);
        }
        if (i2 <= 0) {
            i2 = (int) (length - ((long) i));
        }
        byte[] bArr = new byte[i2];
        FileInputStream fileInputStream = new FileInputStream(file);
        fileInputStream.skip(i);
        fileInputStream.read(bArr);
        fileInputStream.close();
        return new FileResult(bArr, length, jLastModified);
    }

    @Override // de.robv.android.xposed.services.BaseService
    public InputStream getFileInputStream(String str) throws IOException {
        return new BufferedInputStream(new FileInputStream(str), 16384);
    }

    @Override // de.robv.android.xposed.services.BaseService
    public FileResult getFileInputStream(String str, long j, long j2) throws IOException {
        File file = new File(str);
        long length = file.length();
        long jLastModified = file.lastModified();
        if (j == length && j2 == jLastModified) {
            return new FileResult(length, jLastModified);
        }
        return new FileResult(new BufferedInputStream(new FileInputStream(str), 16384), length, jLastModified);
    }
}
