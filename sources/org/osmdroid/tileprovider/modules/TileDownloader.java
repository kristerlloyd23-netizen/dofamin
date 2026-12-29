package org.osmdroid.tileprovider.modules;

import android.graphics.drawable.Drawable;
import android.os.Build;
import android.text.TextUtils;
import android.util.Log;
import java.io.BufferedOutputStream;
import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.io.FileNotFoundException;
import java.io.IOException;
import java.io.InputStream;
import java.net.HttpURLConnection;
import java.net.InetAddress;
import java.net.Socket;
import java.net.URL;
import java.net.UnknownHostException;
import java.util.Arrays;
import java.util.Map;
import javax.net.ssl.HttpsURLConnection;
import javax.net.ssl.SSLSocket;
import javax.net.ssl.SSLSocketFactory;
import org.osmdroid.api.IMapView;
import org.osmdroid.config.Configuration;
import org.osmdroid.tileprovider.tilesource.BitmapTileSourceBase;
import org.osmdroid.tileprovider.tilesource.OnlineTileSourceBase;
import org.osmdroid.tileprovider.util.Counters;
import org.osmdroid.tileprovider.util.StreamUtils;
import org.osmdroid.util.MapTileIndex;

/* JADX INFO: loaded from: classes.dex */
public class TileDownloader {
    private boolean compatibilitySocketFactorySet;

    public Drawable downloadTile(long j, IFilesystemCache iFilesystemCache, OnlineTileSourceBase onlineTileSourceBase) throws CantContinueException {
        return downloadTile(j, 0, onlineTileSourceBase.getTileURLString(j), iFilesystemCache, onlineTileSourceBase);
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r10v0, types: [java.net.HttpURLConnection] */
    /* JADX WARN: Type inference failed for: r10v1 */
    /* JADX WARN: Type inference failed for: r10v2 */
    /* JADX WARN: Type inference failed for: r10v3 */
    /* JADX WARN: Type inference failed for: r1v0, types: [int] */
    /* JADX WARN: Type inference failed for: r1v10 */
    /* JADX WARN: Type inference failed for: r1v13, types: [java.io.Closeable] */
    /* JADX WARN: Type inference failed for: r1v47 */
    /* JADX WARN: Type inference failed for: r1v48 */
    /* JADX WARN: Type inference failed for: r1v49 */
    /* JADX WARN: Type inference failed for: r1v50 */
    /* JADX WARN: Type inference failed for: r1v57 */
    /* JADX WARN: Type inference failed for: r1v6 */
    /* JADX WARN: Type inference failed for: r1v8, types: [java.io.Closeable] */
    /* JADX WARN: Type inference failed for: r25v0, types: [org.osmdroid.tileprovider.modules.IFilesystemCache] */
    /* JADX WARN: Type inference failed for: r26v0, types: [org.osmdroid.tileprovider.tilesource.ITileSource, org.osmdroid.tileprovider.tilesource.OnlineTileSourceBase] */
    /* JADX WARN: Type inference failed for: r2v0, types: [java.lang.String] */
    /* JADX WARN: Type inference failed for: r2v12, types: [java.io.Closeable] */
    /* JADX WARN: Type inference failed for: r2v39, types: [java.lang.StringBuilder] */
    /* JADX WARN: Type inference failed for: r2v46 */
    /* JADX WARN: Type inference failed for: r2v47 */
    /* JADX WARN: Type inference failed for: r2v48 */
    /* JADX WARN: Type inference failed for: r2v49 */
    /* JADX WARN: Type inference failed for: r2v57 */
    /* JADX WARN: Type inference failed for: r2v58 */
    /* JADX WARN: Type inference failed for: r2v6 */
    /* JADX WARN: Type inference failed for: r2v8, types: [java.io.Closeable] */
    /* JADX WARN: Type inference failed for: r3v0, types: [java.lang.String] */
    /* JADX WARN: Type inference failed for: r3v12, types: [java.io.Closeable] */
    /* JADX WARN: Type inference failed for: r3v36, types: [java.lang.StringBuilder] */
    /* JADX WARN: Type inference failed for: r3v37, types: [java.lang.StringBuilder] */
    /* JADX WARN: Type inference failed for: r3v44, types: [java.lang.String] */
    /* JADX WARN: Type inference failed for: r3v50 */
    /* JADX WARN: Type inference failed for: r3v51 */
    /* JADX WARN: Type inference failed for: r3v55 */
    /* JADX WARN: Type inference failed for: r3v56 */
    /* JADX WARN: Type inference failed for: r3v57 */
    /* JADX WARN: Type inference failed for: r3v58 */
    /* JADX WARN: Type inference failed for: r3v6 */
    /* JADX WARN: Type inference failed for: r3v66 */
    /* JADX WARN: Type inference failed for: r3v67 */
    /* JADX WARN: Type inference failed for: r3v8, types: [java.io.Closeable] */
    /* JADX WARN: Type inference failed for: r5v49, types: [java.lang.StringBuilder] */
    /* JADX WARN: Type inference failed for: r7v0 */
    /* JADX WARN: Type inference failed for: r7v1 */
    /* JADX WARN: Type inference failed for: r7v10 */
    /* JADX WARN: Type inference failed for: r7v11, types: [java.io.Closeable] */
    /* JADX WARN: Type inference failed for: r7v12 */
    /* JADX WARN: Type inference failed for: r7v13 */
    /* JADX WARN: Type inference failed for: r7v14 */
    /* JADX WARN: Type inference failed for: r7v15 */
    /* JADX WARN: Type inference failed for: r7v16 */
    /* JADX WARN: Type inference failed for: r7v17 */
    /* JADX WARN: Type inference failed for: r7v18 */
    /* JADX WARN: Type inference failed for: r7v19 */
    /* JADX WARN: Type inference failed for: r7v2 */
    /* JADX WARN: Type inference failed for: r7v20 */
    /* JADX WARN: Type inference failed for: r7v21 */
    /* JADX WARN: Type inference failed for: r7v22 */
    /* JADX WARN: Type inference failed for: r7v23 */
    /* JADX WARN: Type inference failed for: r7v24 */
    /* JADX WARN: Type inference failed for: r7v25, types: [java.io.ByteArrayInputStream, java.io.Closeable, java.io.InputStream] */
    /* JADX WARN: Type inference failed for: r7v3 */
    /* JADX WARN: Type inference failed for: r7v32 */
    /* JADX WARN: Type inference failed for: r7v33 */
    /* JADX WARN: Type inference failed for: r7v34 */
    /* JADX WARN: Type inference failed for: r7v35 */
    /* JADX WARN: Type inference failed for: r7v36 */
    /* JADX WARN: Type inference failed for: r7v37 */
    /* JADX WARN: Type inference failed for: r7v38 */
    /* JADX WARN: Type inference failed for: r7v39 */
    /* JADX WARN: Type inference failed for: r7v4 */
    /* JADX WARN: Type inference failed for: r7v40 */
    /* JADX WARN: Type inference failed for: r7v41 */
    /* JADX WARN: Type inference failed for: r7v42 */
    /* JADX WARN: Type inference failed for: r7v6 */
    /* JADX WARN: Type inference failed for: r7v7, types: [java.io.Closeable] */
    /* JADX WARN: Type inference failed for: r7v8 */
    /* JADX WARN: Type inference failed for: r7v9 */
    public Drawable downloadTile(long j, int i, String str, IFilesystemCache iFilesystemCache, OnlineTileSourceBase onlineTileSourceBase) throws Throwable {
        Throwable th;
        InputStream inputStream;
        Object obj;
        BufferedOutputStream bufferedOutputStream;
        ?? r7;
        HttpURLConnection httpURLConnection;
        BitmapTileSourceBase.LowMemoryException lowMemoryException;
        ByteArrayOutputStream byteArrayOutputStream;
        BufferedOutputStream bufferedOutputStream2;
        ?? r8;
        IOException iOException;
        InputStream inputStream2;
        Object obj2;
        BufferedOutputStream bufferedOutputStream3;
        ?? r9;
        UnknownHostException unknownHostException;
        InputStream inputStream3;
        Object obj3;
        BufferedOutputStream bufferedOutputStream4;
        ?? r10;
        FileNotFoundException fileNotFoundException;
        InputStream inputStream4;
        Object obj4;
        BufferedOutputStream bufferedOutputStream5;
        ?? r11;
        Throwable th2;
        ?? r12;
        ?? r3;
        ?? r2;
        ?? r1;
        ?? r13;
        InputStream inputStream5;
        BufferedOutputStream bufferedOutputStream6;
        InputStream inputStream6;
        BufferedOutputStream bufferedOutputStream7;
        InputStream inputStream7;
        BufferedOutputStream bufferedOutputStream8;
        InputStream inputStream8;
        BufferedOutputStream bufferedOutputStream9;
        BufferedOutputStream bufferedOutputStream10;
        BufferedOutputStream bufferedOutputStream11;
        BufferedOutputStream bufferedOutputStream12;
        BufferedOutputStream bufferedOutputStream13;
        Object obj5;
        InputStream inputStream9;
        Object obj6;
        InputStream inputStream10;
        Object obj7;
        InputStream inputStream11;
        Object obj8;
        InputStream inputStream12;
        ByteArrayOutputStream byteArrayOutputStream2;
        BufferedOutputStream bufferedOutputStream14;
        ?? byteArrayInputStream;
        String string;
        ?? r4 = i;
        ?? r5 = str;
        ?? r6 = "https://";
        ?? r14 = 0;
        r14 = 0;
        if (r4 > 3) {
            return null;
        }
        String normalizedUserAgent = onlineTileSourceBase.getTileSourcePolicy().normalizesUserAgent() ? Configuration.getInstance().getNormalizedUserAgent() : null;
        if (normalizedUserAgent == null) {
            normalizedUserAgent = Configuration.getInstance().getUserAgentValue();
        }
        if (!onlineTileSourceBase.getTileSourcePolicy().acceptsUserAgent(normalizedUserAgent)) {
            Log.e(IMapView.LOGTAG, "Please configure a relevant user agent; current value is: " + normalizedUserAgent);
            return null;
        }
        try {
            try {
                if (Configuration.getInstance().isDebugMode()) {
                    Log.d(IMapView.LOGTAG, "Downloading Maptile from url: " + r5);
                }
                if (TextUtils.isEmpty(str)) {
                    StreamUtils.closeStream(null);
                    StreamUtils.closeStream(null);
                    StreamUtils.closeStream(null);
                    StreamUtils.closeStream(null);
                    try {
                        r14.disconnect();
                    } catch (Exception unused) {
                    }
                    return null;
                }
                if (Build.VERSION.SDK_INT < 20 && !this.compatibilitySocketFactorySet) {
                    HttpsURLConnection.setDefaultSSLSocketFactory(new CompatibilitySocketFactory(HttpsURLConnection.getDefaultSSLSocketFactory()));
                    this.compatibilitySocketFactorySet = true;
                }
                httpURLConnection = Configuration.getInstance().getHttpProxy() != null ? (HttpURLConnection) new URL(r5).openConnection(Configuration.getInstance().getHttpProxy()) : (HttpURLConnection) new URL(r5).openConnection();
                try {
                    httpURLConnection.setUseCaches(true);
                    httpURLConnection.setRequestProperty(Configuration.getInstance().getUserAgentHttpHeader(), normalizedUserAgent);
                    for (Map.Entry<String, String> entry : Configuration.getInstance().getAdditionalHttpRequestProperties().entrySet()) {
                        httpURLConnection.setRequestProperty(entry.getKey(), entry.getValue());
                    }
                    httpURLConnection.connect();
                    if (httpURLConnection.getResponseCode() != 200) {
                        int responseCode = httpURLConnection.getResponseCode();
                        if ((responseCode != 301 && responseCode != 302 && responseCode != 307 && responseCode != 308) || !Configuration.getInstance().isMapTileDownloaderFollowRedirects()) {
                            Log.w(IMapView.LOGTAG, "Problem downloading MapTile: " + MapTileIndex.toString(j) + " HTTP response: " + httpURLConnection.getResponseMessage());
                            if (Configuration.getInstance().isDebugMapTileDownloader()) {
                                Log.d(IMapView.LOGTAG, r5);
                            }
                            Counters.tileDownloadErrors++;
                            StreamUtils.closeStream(httpURLConnection.getErrorStream());
                            StreamUtils.closeStream(null);
                            StreamUtils.closeStream(null);
                            StreamUtils.closeStream(null);
                            try {
                                httpURLConnection.disconnect();
                            } catch (Exception unused2) {
                            }
                            return null;
                        }
                        String headerField = httpURLConnection.getHeaderField("Location");
                        if (headerField != null) {
                            if (headerField.startsWith("/")) {
                                URL url = new URL(r5);
                                int port = url.getPort();
                                boolean zStartsWith = str.toLowerCase().startsWith("https://");
                                if (port == -1) {
                                    port = str.toLowerCase().startsWith("http://") ? 80 : 443;
                                }
                                ?? sb = new StringBuilder();
                                sb.append(zStartsWith ? r6 : "http");
                                sb.append(url.getHost());
                                sb.append(":");
                                sb.append(port);
                                sb.append(headerField);
                                string = sb.toString();
                            } else {
                                string = headerField;
                            }
                            Log.i(IMapView.LOGTAG, "Http redirect for MapTile: " + MapTileIndex.toString(j) + " HTTP response: " + httpURLConnection.getResponseMessage() + " to url " + string);
                            Drawable drawableDownloadTile = downloadTile(j, r4 + 1, string, iFilesystemCache, onlineTileSourceBase);
                            StreamUtils.closeStream(null);
                            StreamUtils.closeStream(null);
                            StreamUtils.closeStream(null);
                            StreamUtils.closeStream(null);
                            try {
                                httpURLConnection.disconnect();
                            } catch (Exception unused3) {
                            }
                            return drawableDownloadTile;
                        }
                    }
                    String headerField2 = httpURLConnection.getHeaderField("Content-Type");
                    if (Configuration.getInstance().isDebugMapTileDownloader()) {
                        Log.d(IMapView.LOGTAG, r5 + " success, mime is " + headerField2);
                    }
                    if (headerField2 != null && !headerField2.toLowerCase().contains("image")) {
                        Log.w(IMapView.LOGTAG, r5 + " success, however the mime type does not appear to be an image " + headerField2);
                    }
                    InputStream inputStream13 = httpURLConnection.getInputStream();
                    try {
                        byteArrayOutputStream2 = new ByteArrayOutputStream();
                        try {
                            bufferedOutputStream14 = new BufferedOutputStream(byteArrayOutputStream2, 8192);
                            try {
                                long jComputeExpirationTime = onlineTileSourceBase.getTileSourcePolicy().computeExpirationTime(httpURLConnection, System.currentTimeMillis());
                                StreamUtils.copy(inputStream13, bufferedOutputStream14);
                                bufferedOutputStream14.flush();
                                byteArrayInputStream = new ByteArrayInputStream(byteArrayOutputStream2.toByteArray());
                                if (iFilesystemCache != 0) {
                                    try {
                                        iFilesystemCache.saveFile(onlineTileSourceBase, j, byteArrayInputStream, Long.valueOf(jComputeExpirationTime));
                                        byteArrayInputStream.reset();
                                    } catch (FileNotFoundException e) {
                                        fileNotFoundException = e;
                                        inputStream4 = inputStream13;
                                        obj4 = byteArrayOutputStream2;
                                        bufferedOutputStream5 = bufferedOutputStream14;
                                        r11 = byteArrayInputStream;
                                        Counters.tileDownloadErrors++;
                                        Log.w(IMapView.LOGTAG, "Tile not found: " + MapTileIndex.toString(j) + " : " + fileNotFoundException);
                                        r4 = inputStream4;
                                        r5 = obj4;
                                        r6 = bufferedOutputStream5;
                                        r13 = r11;
                                        StreamUtils.closeStream(r4);
                                        StreamUtils.closeStream(r6);
                                        StreamUtils.closeStream(r13);
                                        StreamUtils.closeStream(r5);
                                        try {
                                            httpURLConnection.disconnect();
                                        } catch (Exception unused4) {
                                        }
                                        return null;
                                    } catch (UnknownHostException e2) {
                                        unknownHostException = e2;
                                        inputStream3 = inputStream13;
                                        obj3 = byteArrayOutputStream2;
                                        bufferedOutputStream4 = bufferedOutputStream14;
                                        r10 = byteArrayInputStream;
                                        Log.w(IMapView.LOGTAG, "UnknownHostException downloading MapTile: " + MapTileIndex.toString(j) + " : " + unknownHostException);
                                        Counters.tileDownloadErrors = Counters.tileDownloadErrors + 1;
                                        r4 = inputStream3;
                                        r5 = obj3;
                                        r6 = bufferedOutputStream4;
                                        r13 = r10;
                                        StreamUtils.closeStream(r4);
                                        StreamUtils.closeStream(r6);
                                        StreamUtils.closeStream(r13);
                                        StreamUtils.closeStream(r5);
                                        httpURLConnection.disconnect();
                                        return null;
                                    } catch (IOException e3) {
                                        iOException = e3;
                                        inputStream2 = inputStream13;
                                        obj2 = byteArrayOutputStream2;
                                        bufferedOutputStream3 = bufferedOutputStream14;
                                        r9 = byteArrayInputStream;
                                        Counters.tileDownloadErrors++;
                                        Log.w(IMapView.LOGTAG, "IOException downloading MapTile: " + MapTileIndex.toString(j) + " : " + iOException);
                                        r4 = inputStream2;
                                        r5 = obj2;
                                        r6 = bufferedOutputStream3;
                                        r13 = r9;
                                        StreamUtils.closeStream(r4);
                                        StreamUtils.closeStream(r6);
                                        StreamUtils.closeStream(r13);
                                        StreamUtils.closeStream(r5);
                                        httpURLConnection.disconnect();
                                        return null;
                                    } catch (BitmapTileSourceBase.LowMemoryException e4) {
                                        e = e4;
                                        r14 = inputStream13;
                                        lowMemoryException = e;
                                        byteArrayOutputStream = byteArrayOutputStream2;
                                        bufferedOutputStream2 = bufferedOutputStream14;
                                        r8 = byteArrayInputStream;
                                        try {
                                            Counters.countOOM++;
                                            Log.w(IMapView.LOGTAG, "LowMemoryException downloading MapTile: " + MapTileIndex.toString(j) + " : " + lowMemoryException);
                                            throw new CantContinueException(lowMemoryException);
                                        } catch (Throwable th3) {
                                            th2 = th3;
                                            r1 = r14;
                                            r2 = byteArrayOutputStream;
                                            r3 = bufferedOutputStream2;
                                            r12 = r8;
                                            StreamUtils.closeStream(r1);
                                            StreamUtils.closeStream(r3);
                                            StreamUtils.closeStream(r12);
                                            StreamUtils.closeStream(r2);
                                            try {
                                                httpURLConnection.disconnect();
                                                throw th2;
                                            } catch (Exception unused5) {
                                                throw th2;
                                            }
                                        }
                                    } catch (Throwable th4) {
                                        th = th4;
                                        inputStream = inputStream13;
                                        obj = byteArrayOutputStream2;
                                        bufferedOutputStream = bufferedOutputStream14;
                                        r7 = byteArrayInputStream;
                                        Counters.tileDownloadErrors++;
                                        Log.e(IMapView.LOGTAG, "Error downloading MapTile: " + MapTileIndex.toString(j), th);
                                        r4 = inputStream;
                                        r5 = obj;
                                        r6 = bufferedOutputStream;
                                        r13 = r7;
                                        StreamUtils.closeStream(r4);
                                        StreamUtils.closeStream(r6);
                                        StreamUtils.closeStream(r13);
                                        StreamUtils.closeStream(r5);
                                        httpURLConnection.disconnect();
                                        return null;
                                    }
                                }
                                Drawable drawable = onlineTileSourceBase.getDrawable(byteArrayInputStream);
                                StreamUtils.closeStream(inputStream13);
                                StreamUtils.closeStream(bufferedOutputStream14);
                                StreamUtils.closeStream(byteArrayInputStream);
                                StreamUtils.closeStream(byteArrayOutputStream2);
                                try {
                                    httpURLConnection.disconnect();
                                } catch (Exception unused6) {
                                }
                                return drawable;
                            } catch (FileNotFoundException e5) {
                                fileNotFoundException = e5;
                                r11 = 0;
                                inputStream4 = inputStream13;
                                obj4 = byteArrayOutputStream2;
                                bufferedOutputStream5 = bufferedOutputStream14;
                            } catch (UnknownHostException e6) {
                                unknownHostException = e6;
                                r10 = 0;
                                inputStream3 = inputStream13;
                                obj3 = byteArrayOutputStream2;
                                bufferedOutputStream4 = bufferedOutputStream14;
                            } catch (IOException e7) {
                                iOException = e7;
                                r9 = 0;
                                inputStream2 = inputStream13;
                                obj2 = byteArrayOutputStream2;
                                bufferedOutputStream3 = bufferedOutputStream14;
                            } catch (BitmapTileSourceBase.LowMemoryException e8) {
                                e = e8;
                                byteArrayInputStream = 0;
                            } catch (Throwable th5) {
                                th = th5;
                                r7 = 0;
                                inputStream = inputStream13;
                                obj = byteArrayOutputStream2;
                                bufferedOutputStream = bufferedOutputStream14;
                            }
                        } catch (FileNotFoundException e9) {
                            fileNotFoundException = e9;
                            bufferedOutputStream13 = null;
                            inputStream12 = inputStream13;
                            obj8 = byteArrayOutputStream2;
                            r11 = bufferedOutputStream13;
                            inputStream4 = inputStream12;
                            obj4 = obj8;
                            bufferedOutputStream5 = bufferedOutputStream13;
                            Counters.tileDownloadErrors++;
                            Log.w(IMapView.LOGTAG, "Tile not found: " + MapTileIndex.toString(j) + " : " + fileNotFoundException);
                            r4 = inputStream4;
                            r5 = obj4;
                            r6 = bufferedOutputStream5;
                            r13 = r11;
                            StreamUtils.closeStream(r4);
                            StreamUtils.closeStream(r6);
                            StreamUtils.closeStream(r13);
                            StreamUtils.closeStream(r5);
                            httpURLConnection.disconnect();
                            return null;
                        } catch (UnknownHostException e10) {
                            unknownHostException = e10;
                            bufferedOutputStream12 = null;
                            inputStream11 = inputStream13;
                            obj7 = byteArrayOutputStream2;
                            r10 = bufferedOutputStream12;
                            inputStream3 = inputStream11;
                            obj3 = obj7;
                            bufferedOutputStream4 = bufferedOutputStream12;
                            Log.w(IMapView.LOGTAG, "UnknownHostException downloading MapTile: " + MapTileIndex.toString(j) + " : " + unknownHostException);
                            Counters.tileDownloadErrors = Counters.tileDownloadErrors + 1;
                            r4 = inputStream3;
                            r5 = obj3;
                            r6 = bufferedOutputStream4;
                            r13 = r10;
                            StreamUtils.closeStream(r4);
                            StreamUtils.closeStream(r6);
                            StreamUtils.closeStream(r13);
                            StreamUtils.closeStream(r5);
                            httpURLConnection.disconnect();
                            return null;
                        } catch (IOException e11) {
                            iOException = e11;
                            bufferedOutputStream11 = null;
                            inputStream10 = inputStream13;
                            obj6 = byteArrayOutputStream2;
                            r9 = bufferedOutputStream11;
                            inputStream2 = inputStream10;
                            obj2 = obj6;
                            bufferedOutputStream3 = bufferedOutputStream11;
                            Counters.tileDownloadErrors++;
                            Log.w(IMapView.LOGTAG, "IOException downloading MapTile: " + MapTileIndex.toString(j) + " : " + iOException);
                            r4 = inputStream2;
                            r5 = obj2;
                            r6 = bufferedOutputStream3;
                            r13 = r9;
                            StreamUtils.closeStream(r4);
                            StreamUtils.closeStream(r6);
                            StreamUtils.closeStream(r13);
                            StreamUtils.closeStream(r5);
                            httpURLConnection.disconnect();
                            return null;
                        } catch (BitmapTileSourceBase.LowMemoryException e12) {
                            e = e12;
                            bufferedOutputStream14 = null;
                            byteArrayOutputStream2 = byteArrayOutputStream2;
                            byteArrayInputStream = bufferedOutputStream14;
                            r14 = inputStream13;
                            lowMemoryException = e;
                            byteArrayOutputStream = byteArrayOutputStream2;
                            bufferedOutputStream2 = bufferedOutputStream14;
                            r8 = byteArrayInputStream;
                            Counters.countOOM++;
                            Log.w(IMapView.LOGTAG, "LowMemoryException downloading MapTile: " + MapTileIndex.toString(j) + " : " + lowMemoryException);
                            throw new CantContinueException(lowMemoryException);
                        } catch (Throwable th6) {
                            th = th6;
                            bufferedOutputStream10 = null;
                            inputStream9 = inputStream13;
                            obj5 = byteArrayOutputStream2;
                            r7 = bufferedOutputStream10;
                            inputStream = inputStream9;
                            obj = obj5;
                            bufferedOutputStream = bufferedOutputStream10;
                            Counters.tileDownloadErrors++;
                            Log.e(IMapView.LOGTAG, "Error downloading MapTile: " + MapTileIndex.toString(j), th);
                            r4 = inputStream;
                            r5 = obj;
                            r6 = bufferedOutputStream;
                            r13 = r7;
                            StreamUtils.closeStream(r4);
                            StreamUtils.closeStream(r6);
                            StreamUtils.closeStream(r13);
                            StreamUtils.closeStream(r5);
                            httpURLConnection.disconnect();
                            return null;
                        }
                    } catch (FileNotFoundException e13) {
                        fileNotFoundException = e13;
                        bufferedOutputStream9 = null;
                        inputStream8 = inputStream13;
                        bufferedOutputStream13 = bufferedOutputStream9;
                        inputStream12 = inputStream8;
                        obj8 = bufferedOutputStream9;
                        r11 = bufferedOutputStream13;
                        inputStream4 = inputStream12;
                        obj4 = obj8;
                        bufferedOutputStream5 = bufferedOutputStream13;
                        Counters.tileDownloadErrors++;
                        Log.w(IMapView.LOGTAG, "Tile not found: " + MapTileIndex.toString(j) + " : " + fileNotFoundException);
                        r4 = inputStream4;
                        r5 = obj4;
                        r6 = bufferedOutputStream5;
                        r13 = r11;
                        StreamUtils.closeStream(r4);
                        StreamUtils.closeStream(r6);
                        StreamUtils.closeStream(r13);
                        StreamUtils.closeStream(r5);
                        httpURLConnection.disconnect();
                        return null;
                    } catch (UnknownHostException e14) {
                        unknownHostException = e14;
                        bufferedOutputStream8 = null;
                        inputStream7 = inputStream13;
                        bufferedOutputStream12 = bufferedOutputStream8;
                        inputStream11 = inputStream7;
                        obj7 = bufferedOutputStream8;
                        r10 = bufferedOutputStream12;
                        inputStream3 = inputStream11;
                        obj3 = obj7;
                        bufferedOutputStream4 = bufferedOutputStream12;
                        Log.w(IMapView.LOGTAG, "UnknownHostException downloading MapTile: " + MapTileIndex.toString(j) + " : " + unknownHostException);
                        Counters.tileDownloadErrors = Counters.tileDownloadErrors + 1;
                        r4 = inputStream3;
                        r5 = obj3;
                        r6 = bufferedOutputStream4;
                        r13 = r10;
                        StreamUtils.closeStream(r4);
                        StreamUtils.closeStream(r6);
                        StreamUtils.closeStream(r13);
                        StreamUtils.closeStream(r5);
                        httpURLConnection.disconnect();
                        return null;
                    } catch (IOException e15) {
                        iOException = e15;
                        bufferedOutputStream7 = null;
                        inputStream6 = inputStream13;
                        bufferedOutputStream11 = bufferedOutputStream7;
                        inputStream10 = inputStream6;
                        obj6 = bufferedOutputStream7;
                        r9 = bufferedOutputStream11;
                        inputStream2 = inputStream10;
                        obj2 = obj6;
                        bufferedOutputStream3 = bufferedOutputStream11;
                        Counters.tileDownloadErrors++;
                        Log.w(IMapView.LOGTAG, "IOException downloading MapTile: " + MapTileIndex.toString(j) + " : " + iOException);
                        r4 = inputStream2;
                        r5 = obj2;
                        r6 = bufferedOutputStream3;
                        r13 = r9;
                        StreamUtils.closeStream(r4);
                        StreamUtils.closeStream(r6);
                        StreamUtils.closeStream(r13);
                        StreamUtils.closeStream(r5);
                        httpURLConnection.disconnect();
                        return null;
                    } catch (BitmapTileSourceBase.LowMemoryException e16) {
                        e = e16;
                        byteArrayOutputStream2 = null;
                        bufferedOutputStream14 = null;
                    } catch (Throwable th7) {
                        th = th7;
                        bufferedOutputStream6 = null;
                        inputStream5 = inputStream13;
                        bufferedOutputStream10 = bufferedOutputStream6;
                        inputStream9 = inputStream5;
                        obj5 = bufferedOutputStream6;
                        r7 = bufferedOutputStream10;
                        inputStream = inputStream9;
                        obj = obj5;
                        bufferedOutputStream = bufferedOutputStream10;
                        Counters.tileDownloadErrors++;
                        Log.e(IMapView.LOGTAG, "Error downloading MapTile: " + MapTileIndex.toString(j), th);
                        r4 = inputStream;
                        r5 = obj;
                        r6 = bufferedOutputStream;
                        r13 = r7;
                        StreamUtils.closeStream(r4);
                        StreamUtils.closeStream(r6);
                        StreamUtils.closeStream(r13);
                        StreamUtils.closeStream(r5);
                        httpURLConnection.disconnect();
                        return null;
                    }
                } catch (FileNotFoundException e17) {
                    fileNotFoundException = e17;
                    inputStream8 = null;
                    bufferedOutputStream9 = null;
                } catch (UnknownHostException e18) {
                    unknownHostException = e18;
                    inputStream7 = null;
                    bufferedOutputStream8 = null;
                } catch (IOException e19) {
                    iOException = e19;
                    inputStream6 = null;
                    bufferedOutputStream7 = null;
                } catch (BitmapTileSourceBase.LowMemoryException e20) {
                    lowMemoryException = e20;
                    byteArrayOutputStream = null;
                    bufferedOutputStream2 = null;
                    r8 = 0;
                } catch (Throwable th8) {
                    th = th8;
                    inputStream5 = null;
                    bufferedOutputStream6 = null;
                }
            } catch (Throwable th9) {
                th2 = th9;
                r1 = r4;
                r2 = r5;
                r3 = r6;
                r12 = r13;
                StreamUtils.closeStream(r1);
                StreamUtils.closeStream(r3);
                StreamUtils.closeStream(r12);
                StreamUtils.closeStream(r2);
                httpURLConnection.disconnect();
                throw th2;
            }
        } catch (FileNotFoundException e21) {
            fileNotFoundException = e21;
            inputStream4 = null;
            obj4 = null;
            bufferedOutputStream5 = null;
            r11 = 0;
            httpURLConnection = null;
        } catch (UnknownHostException e22) {
            unknownHostException = e22;
            inputStream3 = null;
            obj3 = null;
            bufferedOutputStream4 = null;
            r10 = 0;
            httpURLConnection = null;
        } catch (IOException e23) {
            iOException = e23;
            inputStream2 = null;
            obj2 = null;
            bufferedOutputStream3 = null;
            r9 = 0;
            httpURLConnection = null;
        } catch (BitmapTileSourceBase.LowMemoryException e24) {
            lowMemoryException = e24;
            byteArrayOutputStream = null;
            bufferedOutputStream2 = null;
            r8 = 0;
            httpURLConnection = null;
        } catch (Throwable th10) {
            th = th10;
            inputStream = null;
            obj = null;
            bufferedOutputStream = null;
            r7 = 0;
            httpURLConnection = null;
        }
    }

    @Deprecated
    public Long getHttpExpiresTime(String str) {
        if (str == null || str.length() <= 0) {
            return null;
        }
        try {
            return Long.valueOf(Configuration.getInstance().getHttpHeaderDateTimeFormat().parse(str).getTime());
        } catch (Exception e) {
            if (!Configuration.getInstance().isDebugMapTileDownloader()) {
                return null;
            }
            Log.d(IMapView.LOGTAG, "Unable to parse expiration tag for tile, server returned " + str, e);
            return null;
        }
    }

    @Deprecated
    public Long getHttpCacheControlDuration(String str) {
        if (str == null || str.length() <= 0) {
            return null;
        }
        try {
            for (String str2 : str.split(", ")) {
                if (str2.indexOf("max-age=") == 0) {
                    return Long.valueOf(str2.substring(8));
                }
            }
            return null;
        } catch (Exception e) {
            if (!Configuration.getInstance().isDebugMapTileDownloader()) {
                return null;
            }
            Log.d(IMapView.LOGTAG, "Unable to parse cache control tag for tile, server returned " + str, e);
            return null;
        }
    }

    @Deprecated
    public long computeExpirationTime(String str, String str2, long j) {
        Long expirationOverrideDuration = Configuration.getInstance().getExpirationOverrideDuration();
        if (expirationOverrideDuration != null) {
            return j + expirationOverrideDuration.longValue();
        }
        long expirationExtendedDuration = Configuration.getInstance().getExpirationExtendedDuration();
        Long httpCacheControlDuration = getHttpCacheControlDuration(str2);
        if (httpCacheControlDuration != null) {
            return j + (httpCacheControlDuration.longValue() * 1000) + expirationExtendedDuration;
        }
        Long httpExpiresTime = getHttpExpiresTime(str);
        return httpExpiresTime != null ? httpExpiresTime.longValue() + expirationExtendedDuration : j + 604800000 + expirationExtendedDuration;
    }

    private static class CompatibilitySocketFactory extends SSLSocketFactory {
        SSLSocketFactory sslSocketFactory;

        CompatibilitySocketFactory(SSLSocketFactory sSLSocketFactory) {
            this.sslSocketFactory = sSLSocketFactory;
        }

        @Override // javax.net.ssl.SSLSocketFactory
        public String[] getDefaultCipherSuites() {
            return this.sslSocketFactory.getDefaultCipherSuites();
        }

        @Override // javax.net.ssl.SSLSocketFactory
        public String[] getSupportedCipherSuites() {
            return this.sslSocketFactory.getSupportedCipherSuites();
        }

        @Override // javax.net.SocketFactory
        public Socket createSocket() throws IOException {
            return upgradeTlsAndRemoveSsl((SSLSocket) this.sslSocketFactory.createSocket());
        }

        @Override // javax.net.ssl.SSLSocketFactory
        public Socket createSocket(Socket socket, String str, int i, boolean z) throws IOException {
            return upgradeTlsAndRemoveSsl((SSLSocket) this.sslSocketFactory.createSocket(socket, str, i, z));
        }

        @Override // javax.net.SocketFactory
        public Socket createSocket(String str, int i) throws IOException {
            return upgradeTlsAndRemoveSsl((SSLSocket) this.sslSocketFactory.createSocket(str, i));
        }

        @Override // javax.net.SocketFactory
        public Socket createSocket(String str, int i, InetAddress inetAddress, int i2) throws IOException {
            return upgradeTlsAndRemoveSsl((SSLSocket) this.sslSocketFactory.createSocket(str, i, inetAddress, i2));
        }

        @Override // javax.net.SocketFactory
        public Socket createSocket(InetAddress inetAddress, int i) throws IOException {
            return upgradeTlsAndRemoveSsl((SSLSocket) this.sslSocketFactory.createSocket(inetAddress, i));
        }

        @Override // javax.net.SocketFactory
        public Socket createSocket(InetAddress inetAddress, int i, InetAddress inetAddress2, int i2) throws IOException {
            return upgradeTlsAndRemoveSsl((SSLSocket) this.sslSocketFactory.createSocket(inetAddress, i, inetAddress2, i2));
        }

        private SSLSocket upgradeTlsAndRemoveSsl(SSLSocket sSLSocket) {
            String[] supportedProtocols = sSLSocket.getSupportedProtocols();
            String[] enabledProtocols = sSLSocket.getEnabledProtocols();
            if (Arrays.binarySearch(supportedProtocols, "TLSv1.2") >= 0) {
                enabledProtocols = new String[]{"TLSv1.2"};
            } else {
                int iBinarySearch = Arrays.binarySearch(enabledProtocols, "SSLv3");
                if (iBinarySearch >= 0) {
                    int length = enabledProtocols.length - 1;
                    String[] strArr = new String[length];
                    System.arraycopy(enabledProtocols, 0, strArr, 0, iBinarySearch);
                    if (length > iBinarySearch) {
                        System.arraycopy(enabledProtocols, iBinarySearch + 1, strArr, iBinarySearch, length - iBinarySearch);
                    }
                    enabledProtocols = strArr;
                }
            }
            sSLSocket.setEnabledProtocols(enabledProtocols);
            return sSLSocket;
        }
    }
}
