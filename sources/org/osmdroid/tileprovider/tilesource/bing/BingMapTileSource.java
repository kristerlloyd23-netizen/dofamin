package org.osmdroid.tileprovider.tilesource.bing;

import android.content.Context;
import android.util.Log;
import java.io.BufferedOutputStream;
import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.util.Locale;
import java.util.Map;
import org.osmdroid.api.IMapView;
import org.osmdroid.config.Configuration;
import org.osmdroid.tileprovider.tilesource.IStyledTileSource;
import org.osmdroid.tileprovider.tilesource.QuadTreeTileSource;
import org.osmdroid.tileprovider.util.ManifestUtil;
import org.osmdroid.tileprovider.util.StreamUtils;

/* JADX INFO: loaded from: classes.dex */
public class BingMapTileSource extends QuadTreeTileSource implements IStyledTileSource<String> {
    private static final String BASE_URL_PATTERN = "https://dev.virtualearth.net/REST/V1/Imagery/Metadata/%s?mapVersion=v1&output=json&uriScheme=https&key=%s";
    private static final String BING_KEY = "BING_KEY";
    private static final String FILENAME_ENDING = ".jpeg";
    public static final String IMAGERYSET_AERIAL = "Aerial";
    public static final String IMAGERYSET_AERIALWITHLABELS = "AerialWithLabels";
    public static final String IMAGERYSET_ROAD = "Road";
    private static String mBingMapKey = "";
    private String mBaseUrl;
    private ImageryMetaDataResource mImageryData;
    private String mLocale;
    private String mStyle;
    private String mUrl;

    public BingMapTileSource(String str) {
        super("BingMaps", 0, 19, 256, FILENAME_ENDING, null);
        this.mStyle = IMAGERYSET_ROAD;
        this.mImageryData = ImageryMetaDataResource.getDefaultInstance();
        this.mLocale = str;
        if (str == null) {
            this.mLocale = Locale.getDefault().getLanguage() + "-" + Locale.getDefault().getCountry();
        }
    }

    public static void retrieveBingKey(Context context) {
        mBingMapKey = ManifestUtil.retrieveKey(context, BING_KEY);
    }

    public static String getBingKey() {
        return mBingMapKey;
    }

    public static void setBingKey(String str) {
        mBingMapKey = str;
    }

    @Override // org.osmdroid.tileprovider.tilesource.OnlineTileSourceBase
    public String getBaseUrl() {
        if (!this.mImageryData.m_isInitialised) {
            initMetaData();
        }
        return this.mBaseUrl;
    }

    @Override // org.osmdroid.tileprovider.tilesource.QuadTreeTileSource, org.osmdroid.tileprovider.tilesource.OnlineTileSourceBase
    public String getTileURLString(long j) {
        if (!this.mImageryData.m_isInitialised) {
            initMetaData();
        }
        return String.format(this.mUrl, quadTree(j));
    }

    @Override // org.osmdroid.tileprovider.tilesource.BitmapTileSourceBase, org.osmdroid.tileprovider.tilesource.ITileSource
    public int getMinimumZoomLevel() {
        return this.mImageryData.m_zoomMin;
    }

    @Override // org.osmdroid.tileprovider.tilesource.BitmapTileSourceBase, org.osmdroid.tileprovider.tilesource.ITileSource
    public int getMaximumZoomLevel() {
        return this.mImageryData.m_zoomMax;
    }

    @Override // org.osmdroid.tileprovider.tilesource.BitmapTileSourceBase, org.osmdroid.tileprovider.tilesource.ITileSource
    public int getTileSizePixels() {
        return this.mImageryData.m_imageHeight;
    }

    @Override // org.osmdroid.tileprovider.tilesource.BitmapTileSourceBase
    public String pathBase() {
        return this.mName + this.mStyle;
    }

    @Override // org.osmdroid.tileprovider.tilesource.BitmapTileSourceBase, org.osmdroid.tileprovider.tilesource.ITileSource
    public String getCopyrightNotice() {
        return this.mImageryData.copyright;
    }

    @Override // org.osmdroid.tileprovider.tilesource.IStyledTileSource
    public void setStyle(String str) {
        if (!str.equals(this.mStyle)) {
            synchronized (this.mStyle) {
                this.mUrl = null;
                this.mBaseUrl = null;
                this.mImageryData.m_isInitialised = false;
            }
        }
        this.mStyle = str;
        this.mName = pathBase();
    }

    @Override // org.osmdroid.tileprovider.tilesource.IStyledTileSource
    public String getStyle() {
        return this.mStyle;
    }

    public ImageryMetaDataResource initMetaData() {
        ImageryMetaDataResource metaData;
        if (!this.mImageryData.m_isInitialised) {
            synchronized (this) {
                if (!this.mImageryData.m_isInitialised && (metaData = getMetaData()) != null) {
                    this.mImageryData = metaData;
                    updateBaseUrl();
                }
            }
        }
        return this.mImageryData;
    }

    /* JADX WARN: Code duplicated, block: B:107:0x0165 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:109:0x0151 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:111:0x016f A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:113:0x018d A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:117:0x015b A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:119:0x0197 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:123:0x0183 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:129:0x01a1 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r5v20 */
    /* JADX WARN: Type inference failed for: r5v4, types: [java.io.ByteArrayOutputStream] */
    /* JADX WARN: Type inference failed for: r5v40 */
    /* JADX WARN: Type inference failed for: r5v41 */
    /* JADX WARN: Type inference failed for: r5v42 */
    /* JADX WARN: Type inference failed for: r5v6 */
    /* JADX WARN: Type inference failed for: r6v10 */
    /* JADX WARN: Type inference failed for: r6v12 */
    /* JADX WARN: Type inference failed for: r6v14 */
    /* JADX WARN: Type inference failed for: r6v21 */
    /* JADX WARN: Type inference failed for: r6v22 */
    /* JADX WARN: Type inference failed for: r6v23 */
    /* JADX WARN: Type inference failed for: r6v3, types: [java.io.BufferedOutputStream] */
    /* JADX WARN: Type inference failed for: r6v4, types: [java.io.ByteArrayOutputStream] */
    /* JADX WARN: Type inference failed for: r6v5 */
    /* JADX WARN: Type inference failed for: r6v9 */
    /* JADX WARN: Type inference failed for: r7v0 */
    /* JADX WARN: Type inference failed for: r7v1, types: [java.io.BufferedOutputStream] */
    /* JADX WARN: Type inference failed for: r7v11 */
    /* JADX WARN: Type inference failed for: r7v4 */
    private ImageryMetaDataResource getMetaData() throws Exception {
        Object obj;
        InputStream inputStream;
        HttpURLConnection httpURLConnection;
        InputStream inputStream2;
        Throwable th;
        InputStream inputStream3;
        ?? r7;
        ?? r6;
        ?? r5;
        ?? r8;
        InputStream inputStream4;
        BufferedOutputStream bufferedOutputStream;
        ImageryMetaDataResource instanceFromJSON;
        BufferedOutputStream bufferedOutputStream2;
        ByteArrayOutputStream byteArrayOutputStream;
        Log.d(IMapView.LOGTAG, "getMetaData");
        HttpURLConnection httpURLConnection2 = null;
        InputStream inputStream5 = null;
        try {
            httpURLConnection = (HttpURLConnection) new URL(String.format(BASE_URL_PATTERN, this.mStyle, mBingMapKey)).openConnection();
            try {
                Log.d(IMapView.LOGTAG, "make request " + httpURLConnection.getURL().toString().toString());
                httpURLConnection.setRequestProperty(Configuration.getInstance().getUserAgentHttpHeader(), Configuration.getInstance().getUserAgentValue());
                for (Map.Entry<String, String> entry : Configuration.getInstance().getAdditionalHttpRequestProperties().entrySet()) {
                    httpURLConnection.setRequestProperty(entry.getKey(), entry.getValue());
                }
                httpURLConnection.connect();
                if (httpURLConnection.getResponseCode() != 200) {
                    Log.e(IMapView.LOGTAG, "Cannot get response for url " + httpURLConnection.getURL().toString() + " " + httpURLConnection.getResponseMessage());
                    instanceFromJSON = null;
                    byteArrayOutputStream = null;
                    bufferedOutputStream2 = null;
                } else {
                    InputStream inputStream6 = httpURLConnection.getInputStream();
                    try {
                        ByteArrayOutputStream byteArrayOutputStream2 = new ByteArrayOutputStream();
                        try {
                            BufferedOutputStream bufferedOutputStream3 = new BufferedOutputStream(byteArrayOutputStream2, 8192);
                            try {
                                StreamUtils.copy(inputStream6, bufferedOutputStream3);
                                bufferedOutputStream3.flush();
                                instanceFromJSON = ImageryMetaData.getInstanceFromJSON(byteArrayOutputStream2.toString());
                                inputStream5 = inputStream6;
                                byteArrayOutputStream = byteArrayOutputStream2;
                                bufferedOutputStream2 = bufferedOutputStream3;
                            } catch (Exception e) {
                                e = e;
                                bufferedOutputStream = bufferedOutputStream3;
                                r8 = byteArrayOutputStream2;
                                inputStream4 = inputStream6;
                                r7 = bufferedOutputStream;
                                try {
                                    Log.e(IMapView.LOGTAG, "Error getting imagery meta data", e);
                                    if (httpURLConnection != null) {
                                        try {
                                            httpURLConnection.disconnect();
                                        } catch (Exception e2) {
                                            Log.d(IMapView.LOGTAG, "end getMetaData", e2);
                                        }
                                    }
                                    if (inputStream4 != null) {
                                        try {
                                            inputStream4.close();
                                        } catch (Exception e3) {
                                            Log.d(IMapView.LOGTAG, "end getMetaData", e3);
                                        }
                                    }
                                    if (r8 != 0) {
                                        try {
                                            r8.close();
                                        } catch (Exception e4) {
                                            Log.d(IMapView.LOGTAG, "end getMetaData", e4);
                                        }
                                    }
                                    if (r7 != 0) {
                                        try {
                                            r7.close();
                                        } catch (Exception e5) {
                                            Log.d(IMapView.LOGTAG, "end getMetaData", e5);
                                        }
                                    }
                                    Log.d(IMapView.LOGTAG, "end getMetaData");
                                    return null;
                                } catch (Throwable th2) {
                                    httpURLConnection2 = httpURLConnection;
                                    th = th2;
                                    inputStream3 = inputStream4;
                                    r5 = r8;
                                    r6 = r7;
                                    if (httpURLConnection2 != null) {
                                        try {
                                            httpURLConnection2.disconnect();
                                        } catch (Exception e6) {
                                            Log.d(IMapView.LOGTAG, "end getMetaData", e6);
                                        }
                                    }
                                    if (inputStream3 != null) {
                                        try {
                                            inputStream3.close();
                                        } catch (Exception e7) {
                                            Log.d(IMapView.LOGTAG, "end getMetaData", e7);
                                        }
                                    }
                                    if (r5 != 0) {
                                        try {
                                            r5.close();
                                        } catch (Exception e8) {
                                            Log.d(IMapView.LOGTAG, "end getMetaData", e8);
                                        }
                                    }
                                    if (r6 != 0) {
                                        try {
                                            r6.close();
                                        } catch (Exception e9) {
                                            Log.d(IMapView.LOGTAG, "end getMetaData", e9);
                                        }
                                    }
                                    Log.d(IMapView.LOGTAG, "end getMetaData");
                                    throw th;
                                }
                            } catch (Throwable th3) {
                                th = th3;
                                httpURLConnection2 = httpURLConnection;
                                inputStream3 = inputStream6;
                                r5 = byteArrayOutputStream2;
                                r6 = bufferedOutputStream3;
                                if (httpURLConnection2 != null) {
                                    httpURLConnection2.disconnect();
                                }
                                if (inputStream3 != null) {
                                    inputStream3.close();
                                }
                                if (r5 != 0) {
                                    r5.close();
                                }
                                if (r6 != 0) {
                                    r6.close();
                                }
                                Log.d(IMapView.LOGTAG, "end getMetaData");
                                throw th;
                            }
                        } catch (Exception e10) {
                            bufferedOutputStream = null;
                            e = e10;
                        } catch (Throwable th4) {
                            r6 = 0;
                            httpURLConnection2 = httpURLConnection;
                            th = th4;
                            inputStream3 = inputStream6;
                            r5 = byteArrayOutputStream2;
                        }
                    } catch (Exception e11) {
                        r8 = 0;
                        r7 = 0;
                        inputStream4 = inputStream6;
                        e = e11;
                    } catch (Throwable th5) {
                        r6 = 0;
                        httpURLConnection2 = httpURLConnection;
                        th = th5;
                        r5 = 0;
                        inputStream3 = inputStream6;
                    }
                }
                if (httpURLConnection != null) {
                    try {
                        httpURLConnection.disconnect();
                    } catch (Exception e12) {
                        Log.d(IMapView.LOGTAG, "end getMetaData", e12);
                    }
                }
                if (inputStream5 != null) {
                    try {
                        inputStream5.close();
                    } catch (Exception e13) {
                        Log.d(IMapView.LOGTAG, "end getMetaData", e13);
                    }
                }
                if (byteArrayOutputStream != null) {
                    try {
                        byteArrayOutputStream.close();
                    } catch (Exception e14) {
                        Log.d(IMapView.LOGTAG, "end getMetaData", e14);
                    }
                }
                if (bufferedOutputStream2 != null) {
                    try {
                        bufferedOutputStream2.close();
                    } catch (Exception e15) {
                        Log.d(IMapView.LOGTAG, "end getMetaData", e15);
                    }
                }
                Log.d(IMapView.LOGTAG, "end getMetaData");
                return instanceFromJSON;
            } catch (Exception e16) {
                e = e16;
                inputStream2 = null;
                InputStream inputStream7 = inputStream2;
                r7 = inputStream7;
                inputStream4 = inputStream2;
                r8 = inputStream7;
                Log.e(IMapView.LOGTAG, "Error getting imagery meta data", e);
                if (httpURLConnection != null) {
                    httpURLConnection.disconnect();
                }
                if (inputStream4 != null) {
                    inputStream4.close();
                }
                if (r8 != 0) {
                    r8.close();
                }
                if (r7 != 0) {
                    r7.close();
                }
                Log.d(IMapView.LOGTAG, "end getMetaData");
                return null;
            } catch (Throwable th6) {
                th = th6;
                obj = null;
                inputStream = null;
                httpURLConnection2 = httpURLConnection;
                th = th;
                inputStream3 = inputStream;
                r5 = obj;
                r6 = inputStream;
                if (httpURLConnection2 != null) {
                    httpURLConnection2.disconnect();
                }
                if (inputStream3 != null) {
                    inputStream3.close();
                }
                if (r5 != 0) {
                    r5.close();
                }
                if (r6 != 0) {
                    r6.close();
                }
                Log.d(IMapView.LOGTAG, "end getMetaData");
                throw th;
            }
        } catch (Exception e17) {
            e = e17;
            httpURLConnection = null;
            inputStream2 = null;
        } catch (Throwable th7) {
            th = th7;
            obj = null;
            inputStream = null;
        }
    }

    protected void updateBaseUrl() {
        Log.d(IMapView.LOGTAG, "updateBaseUrl");
        String subDomain = this.mImageryData.getSubDomain();
        int iLastIndexOf = this.mImageryData.m_imageUrl.lastIndexOf("/");
        if (iLastIndexOf > 0) {
            this.mBaseUrl = this.mImageryData.m_imageUrl.substring(0, iLastIndexOf);
        } else {
            this.mBaseUrl = this.mImageryData.m_imageUrl;
        }
        this.mUrl = this.mImageryData.m_imageUrl;
        if (subDomain != null) {
            this.mBaseUrl = String.format(this.mBaseUrl, subDomain);
            this.mUrl = String.format(this.mUrl, subDomain, "%s", this.mLocale);
        }
        Log.d(IMapView.LOGTAG, "updated url = " + this.mUrl);
        Log.d(IMapView.LOGTAG, "end updateBaseUrl");
    }
}
