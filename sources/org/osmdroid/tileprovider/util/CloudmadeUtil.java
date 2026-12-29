package org.osmdroid.tileprovider.util;

import android.content.Context;
import android.content.SharedPreferences;
import android.preference.PreferenceManager;
import android.provider.Settings;
import android.util.Log;
import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStreamReader;
import java.net.HttpURLConnection;
import java.net.URL;
import java.util.Map;
import org.osmdroid.api.IMapView;
import org.osmdroid.config.Configuration;

/* JADX INFO: loaded from: classes.dex */
public class CloudmadeUtil {
    private static final String CLOUDMADE_ID = "CLOUDMADE_ID";
    private static final String CLOUDMADE_KEY = "CLOUDMADE_KEY";
    private static final String CLOUDMADE_TOKEN = "CLOUDMADE_TOKEN";
    public static boolean DEBUGMODE = false;
    private static String mAndroidId = "android_id";
    private static String mKey = "";
    private static SharedPreferences.Editor mPreferenceEditor = null;
    private static String mToken = "";

    public static void retrieveCloudmadeKey(Context context) {
        mAndroidId = Settings.Secure.getString(context.getContentResolver(), "android_id");
        mKey = ManifestUtil.retrieveKey(context, CLOUDMADE_KEY);
        SharedPreferences defaultSharedPreferences = PreferenceManager.getDefaultSharedPreferences(context);
        mPreferenceEditor = defaultSharedPreferences.edit();
        if (defaultSharedPreferences.getString(CLOUDMADE_ID, "").equals(mAndroidId)) {
            String string = defaultSharedPreferences.getString(CLOUDMADE_TOKEN, "");
            mToken = string;
            if (string.length() > 0) {
                mPreferenceEditor = null;
                return;
            }
            return;
        }
        mPreferenceEditor.putString(CLOUDMADE_ID, mAndroidId);
        mPreferenceEditor.commit();
    }

    public static String getCloudmadeKey() {
        return mKey;
    }

    public static void setCloudmadeKey(String str) {
        mKey = str;
    }

    /* JADX WARN: Code duplicated, block: B:100:0x0172 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:104:0x0179 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:106:0x0160 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:108:0x0133 A[EXC_TOP_SPLITTER, PHI: r3
      0x0133: PHI (r3v8 java.io.InputStreamReader) = (r3v7 java.io.InputStreamReader), (r3v24 java.io.InputStreamReader) binds: [B:70:0x016c, B:48:0x0131] A[DONT_GENERATE, DONT_INLINE], SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:110:0x0180 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:120:? A[Catch: all -> 0x0186, SYNTHETIC, TRY_ENTER, TryCatch #2 {, blocks: (B:6:0x000b, B:8:0x0013, B:41:0x0125, B:45:0x012c, B:49:0x0133, B:74:0x0172, B:78:0x0179, B:82:0x0180, B:83:0x0183, B:63:0x0160, B:67:0x0167, B:84:0x0184), top: B:97:0x000b }] */
    /* JADX WARN: Code duplicated, block: B:95:0x0167 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    public static String getCloudmadeToken() {
        Throwable th;
        InputStreamReader inputStreamReader;
        IOException iOException;
        if (mToken.length() == 0) {
            synchronized (mToken) {
                if (mToken.length() == 0) {
                    HttpURLConnection httpURLConnection = null;
                    bufferedReader = null;
                    BufferedReader bufferedReader = null;
                    BufferedReader bufferedReader2 = null;
                    httpURLConnection = null;
                    try {
                        HttpURLConnection httpURLConnection2 = (HttpURLConnection) new URL("https://auth.cloudmade.com/token/" + mKey + "?userid=" + mAndroidId).openConnection();
                        try {
                            httpURLConnection2.setDoOutput(true);
                            httpURLConnection2.setRequestMethod("POST");
                            httpURLConnection2.setRequestProperty("Content-Type", "application/x-www-form-urlencoded");
                            httpURLConnection2.setRequestProperty(Configuration.getInstance().getUserAgentHttpHeader(), Configuration.getInstance().getUserAgentValue());
                            for (Map.Entry<String, String> entry : Configuration.getInstance().getAdditionalHttpRequestProperties().entrySet()) {
                                httpURLConnection2.setRequestProperty(entry.getKey(), entry.getValue());
                            }
                            httpURLConnection2.connect();
                            if (DEBUGMODE) {
                                Log.d(IMapView.LOGTAG, "Response from Cloudmade auth: " + httpURLConnection2.getResponseMessage());
                            }
                            if (httpURLConnection2.getResponseCode() == 200) {
                                inputStreamReader = new InputStreamReader(httpURLConnection2.getInputStream(), "UTF-8");
                                try {
                                    bufferedReader = new BufferedReader(inputStreamReader, 8192);
                                    try {
                                        String line = bufferedReader.readLine();
                                        if (DEBUGMODE) {
                                            Log.d(IMapView.LOGTAG, "First line from Cloudmade auth: " + line);
                                        }
                                        String strTrim = line.trim();
                                        mToken = strTrim;
                                        if (strTrim.length() > 0) {
                                            mPreferenceEditor.putString(CLOUDMADE_TOKEN, mToken);
                                            mPreferenceEditor.commit();
                                            mPreferenceEditor = null;
                                        } else {
                                            Log.e(IMapView.LOGTAG, "No authorization token received from Cloudmade");
                                        }
                                        bufferedReader2 = bufferedReader;
                                    } catch (IOException e) {
                                        httpURLConnection = httpURLConnection2;
                                        iOException = e;
                                        try {
                                            Log.e(IMapView.LOGTAG, "No authorization token received from Cloudmade: " + iOException);
                                            if (httpURLConnection != null) {
                                                try {
                                                    httpURLConnection.disconnect();
                                                } catch (Exception unused) {
                                                }
                                            }
                                            if (bufferedReader != null) {
                                                try {
                                                    bufferedReader.close();
                                                } catch (Exception unused2) {
                                                }
                                            }
                                            if (inputStreamReader != null) {
                                            }
                                            return mToken;
                                        } catch (Throwable th2) {
                                            th = th2;
                                            if (httpURLConnection != null) {
                                                try {
                                                    httpURLConnection.disconnect();
                                                } catch (Exception unused3) {
                                                }
                                            }
                                            if (bufferedReader != null) {
                                                try {
                                                    bufferedReader.close();
                                                } catch (Exception unused4) {
                                                }
                                            }
                                            if (inputStreamReader != null) {
                                                try {
                                                    inputStreamReader.close();
                                                    throw th;
                                                } catch (Exception unused5) {
                                                    throw th;
                                                }
                                            }
                                            throw th;
                                        }
                                    } catch (Throwable th3) {
                                        httpURLConnection = httpURLConnection2;
                                        th = th3;
                                        if (httpURLConnection != null) {
                                            httpURLConnection.disconnect();
                                        }
                                        if (bufferedReader != null) {
                                            bufferedReader.close();
                                        }
                                        if (inputStreamReader != null) {
                                            inputStreamReader.close();
                                            throw th;
                                        }
                                        throw th;
                                    }
                                } catch (IOException e2) {
                                    httpURLConnection = httpURLConnection2;
                                    iOException = e2;
                                    bufferedReader = null;
                                } catch (Throwable th4) {
                                    httpURLConnection = httpURLConnection2;
                                    th = th4;
                                    bufferedReader = null;
                                }
                            } else {
                                inputStreamReader = null;
                            }
                            if (httpURLConnection2 != null) {
                                try {
                                    httpURLConnection2.disconnect();
                                } catch (Exception unused6) {
                                }
                            }
                            if (bufferedReader2 != null) {
                                try {
                                    bufferedReader2.close();
                                } catch (Exception unused7) {
                                }
                            }
                            if (inputStreamReader != null) {
                                try {
                                    inputStreamReader.close();
                                } catch (Exception unused8) {
                                }
                            }
                        } catch (IOException e3) {
                            e = e3;
                            httpURLConnection = httpURLConnection2;
                            iOException = e;
                            inputStreamReader = null;
                            Log.e(IMapView.LOGTAG, "No authorization token received from Cloudmade: " + iOException);
                            if (httpURLConnection != null) {
                                httpURLConnection.disconnect();
                            }
                            if (bufferedReader != null) {
                                bufferedReader.close();
                            }
                            if (inputStreamReader != null) {
                                inputStreamReader.close();
                            }
                            return mToken;
                        } catch (Throwable th5) {
                            th = th5;
                            httpURLConnection = httpURLConnection2;
                            th = th;
                            inputStreamReader = null;
                            if (httpURLConnection != null) {
                                httpURLConnection.disconnect();
                            }
                            if (bufferedReader != null) {
                                bufferedReader.close();
                            }
                            if (inputStreamReader != null) {
                                inputStreamReader.close();
                                throw th;
                            }
                            throw th;
                        }
                    } catch (IOException e4) {
                        e = e4;
                    } catch (Throwable th6) {
                        th = th6;
                    }
                }
            }
        }
        return mToken;
    }
}
