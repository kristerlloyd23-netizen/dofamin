package top.canyie.dreamland.utils;

import android.system.ErrnoException;
import android.util.Log;
import java.io.BufferedReader;
import java.io.Closeable;
import java.io.File;
import java.io.FileReader;
import java.io.FileWriter;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.Reader;

/* JADX INFO: loaded from: classes.dex */
public final class IOUtils {
    private static final String TAG = "IOUtils";

    private IOUtils() {
    }

    public static String readAllString(File file) throws IOException {
        return readAllString(new FileReader(file));
    }

    public static String readAllString(InputStream inputStream) throws IOException {
        return readAllString(new InputStreamReader(inputStream));
    }

    public static String readAllString(Reader reader) throws IOException {
        BufferedReader bufferedReader = new BufferedReader(reader);
        try {
            StringBuilder sb = new StringBuilder();
            while (true) {
                String line = bufferedReader.readLine();
                if (line != null) {
                    sb.append(line);
                    sb.append('\n');
                } else {
                    return sb.toString();
                }
            }
        } finally {
            closeQuietly(bufferedReader);
        }
    }

    public static void writeToFile(File file, String str) throws IOException {
        FileWriter fileWriter = new FileWriter(file);
        try {
            fileWriter.write(str);
        } finally {
            closeQuietly(fileWriter);
        }
    }

    public static void closeQuietly(Closeable closeable) {
        if (closeable != null) {
            try {
                closeable.close();
            } catch (IOException e) {
                Log.e(TAG, "Error while closing Closeable " + closeable, e);
            }
        }
    }

    public static File ensureDirectoryExisting(File file) {
        if (file.exists() || file.mkdirs() || file.exists()) {
            return file;
        }
        throw new IllegalStateException("Can't create directory: " + file.getAbsolutePath());
    }

    public static int getErrno(IOException iOException) {
        for (Throwable cause = iOException; cause != null; cause = cause.getCause()) {
            if (cause instanceof ErrnoException) {
                return ((ErrnoException) cause).errno;
            }
        }
        return 0;
    }
}
