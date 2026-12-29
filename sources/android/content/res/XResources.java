package android.content.res;

import android.content.Context;
import android.content.pm.PackageParser;
import android.graphics.Movie;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.util.AttributeSet;
import android.util.DisplayMetrics;
import android.util.Log;
import android.util.SparseArray;
import android.util.TypedValue;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import androidx.core.view.ViewCompat;
import de.robv.android.xposed.XC_MethodHook;
import de.robv.android.xposed.XposedBridge;
import de.robv.android.xposed.XposedHelpers;
import de.robv.android.xposed.callbacks.XC_LayoutInflated;
import de.robv.android.xposed.callbacks.XC_LayoutInflated.Unhook;
import de.robv.android.xposed.callbacks.XCallback;
import java.io.File;
import java.util.Arrays;
import java.util.HashMap;
import java.util.LinkedList;
import java.util.WeakHashMap;
import org.xmlpull.v1.XmlPullParser;
import xposed.dummy.XResourcesSuperClass;

/* JADX INFO: loaded from: classes.dex */
public class XResources extends XResourcesSuperClass {
    private static final String EXTRA_XML_INSTANCE_DETAILS = "xmlInstanceDetails";
    private boolean mIsObjectInited;
    private String mPackageName;
    private byte[] mReplacementsCache;
    private String mResDir;
    private static final SparseArray<HashMap<String, Object>> sReplacements = new SparseArray<>();
    private static final SparseArray<HashMap<String, ResourceNames>> sResourceNames = new SparseArray<>();
    private static final byte[] sSystemReplacementsCache = new byte[256];
    private static final HashMap<String, byte[]> sReplacementsCacheMap = new HashMap<>();
    private static final SparseArray<ColorStateList> sColorStateListCache = new SparseArray<>(0);
    private static final SparseArray<HashMap<String, XposedBridge.CopyOnWriteSortedSet<XC_LayoutInflated>>> sLayoutCallbacks = new SparseArray<>();
    private static final WeakHashMap<XmlResourceParser, XMLInstanceDetails> sXmlInstanceDetails = new WeakHashMap<>();
    private static final ThreadLocal<LinkedList<XC_MethodHook.MethodHookParam>> sIncludedLayouts = new ThreadLocal<LinkedList<XC_MethodHook.MethodHookParam>>() { // from class: android.content.res.XResources.1
        /* JADX INFO: Access modifiers changed from: protected */
        @Override // java.lang.ThreadLocal
        public LinkedList<XC_MethodHook.MethodHookParam> initialValue() {
            return new LinkedList<>();
        }
    };
    private static final HashMap<String, Long> sResDirLastModified = new HashMap<>();
    private static final HashMap<String, String> sResDirPackageNames = new HashMap<>();
    private static ThreadLocal<Object> sLatestResKey = null;

    private static native void rewriteXmlReferencesNative(long j, XResources xResources, Resources resources);

    public XResources(ClassLoader classLoader) {
    }

    public void initObject(String str) {
        if (this.mIsObjectInited) {
            throw new IllegalStateException("Object has already been initialized");
        }
        this.mResDir = str;
        this.mPackageName = getPackageName(str);
        if (str != null) {
            synchronized (sReplacementsCacheMap) {
                byte[] bArr = sReplacementsCacheMap.get(str);
                this.mReplacementsCache = bArr;
                if (bArr == null) {
                    byte[] bArr2 = new byte[128];
                    this.mReplacementsCache = bArr2;
                    sReplacementsCacheMap.put(str, bArr2);
                }
            }
        }
        this.mIsObjectInited = true;
    }

    public boolean isFirstLoad() {
        synchronized (sReplacements) {
            if (this.mResDir == null) {
                return false;
            }
            Long lValueOf = Long.valueOf(new File(this.mResDir).lastModified());
            Long l = sResDirLastModified.get(this.mResDir);
            if (lValueOf.equals(l)) {
                return false;
            }
            sResDirLastModified.put(this.mResDir, lValueOf);
            if (l == null) {
                return true;
            }
            for (int i = 0; i < sReplacements.size(); i++) {
                sReplacements.valueAt(i).remove(this.mResDir);
            }
            Arrays.fill(this.mReplacementsCache, (byte) 0);
            return true;
        }
    }

    public static void setPackageNameForResDir(String str, String str2) {
        synchronized (sResDirPackageNames) {
            sResDirPackageNames.put(str2, str);
        }
    }

    public String getPackageName() {
        return this.mPackageName;
    }

    private static String getPackageName(String str) {
        String str2;
        if (str == null) {
            return "android";
        }
        synchronized (sResDirPackageNames) {
            str2 = sResDirPackageNames.get(str);
        }
        if (str2 != null) {
            return str2;
        }
        try {
            PackageParser.PackageLite packageLite = PackageParser.parsePackageLite(new File(str), 0);
            if (packageLite != null && packageLite.packageName != null) {
                Log.w("PineXposed", "Package name for " + str + " had to be retrieved via parser");
                String str3 = packageLite.packageName;
                setPackageNameForResDir(str3, str);
                return str3;
            }
            throw new IllegalStateException("Could not determine package name for " + str);
        } catch (PackageParser.PackageParserException e) {
            throw new IllegalStateException("Could not determine package name for " + str, e);
        }
    }

    public static String getPackageNameDuringConstruction() {
        Object obj;
        ThreadLocal<Object> threadLocal = sLatestResKey;
        if (threadLocal == null || (obj = threadLocal.get()) == null) {
            throw new IllegalStateException("This method can only be called during getTopLevelResources()");
        }
        return getPackageName((String) XposedHelpers.getObjectField(obj, "mResDir"));
    }

    public static void init(ThreadLocal<Object> threadLocal) throws Exception {
        sLatestResKey = threadLocal;
        XposedHelpers.findAndHookMethod(LayoutInflater.class, "inflate", XmlPullParser.class, ViewGroup.class, Boolean.TYPE, new XC_MethodHook() { // from class: android.content.res.XResources.2
            @Override // de.robv.android.xposed.XC_MethodHook
            protected void afterHookedMethod(XC_MethodHook.MethodHookParam methodHookParam) throws Throwable {
                XMLInstanceDetails xMLInstanceDetails;
                if (methodHookParam.hasThrowable()) {
                    return;
                }
                synchronized (XResources.sXmlInstanceDetails) {
                    xMLInstanceDetails = (XMLInstanceDetails) XResources.sXmlInstanceDetails.get(methodHookParam.args[0]);
                }
                if (xMLInstanceDetails != null) {
                    XC_LayoutInflated.LayoutInflatedParam layoutInflatedParam = new XC_LayoutInflated.LayoutInflatedParam(xMLInstanceDetails.callbacks);
                    layoutInflatedParam.view = (View) methodHookParam.getResult();
                    layoutInflatedParam.resNames = xMLInstanceDetails.resNames;
                    layoutInflatedParam.variant = xMLInstanceDetails.variant;
                    layoutInflatedParam.res = xMLInstanceDetails.res;
                    XCallback.callAll(layoutInflatedParam);
                }
            }
        });
        XposedHelpers.findAndHookMethod(LayoutInflater.class, "parseInclude", XmlPullParser.class, Context.class, View.class, AttributeSet.class, new XC_MethodHook() { // from class: android.content.res.XResources.3
            @Override // de.robv.android.xposed.XC_MethodHook
            protected void beforeHookedMethod(XC_MethodHook.MethodHookParam methodHookParam) throws Throwable {
                ((LinkedList) XResources.sIncludedLayouts.get()).push(methodHookParam);
            }

            @Override // de.robv.android.xposed.XC_MethodHook
            protected void afterHookedMethod(XC_MethodHook.MethodHookParam methodHookParam) throws Throwable {
                XMLInstanceDetails xMLInstanceDetails;
                ((LinkedList) XResources.sIncludedLayouts.get()).pop();
                if (methodHookParam.hasThrowable() || (xMLInstanceDetails = (XMLInstanceDetails) methodHookParam.getObjectExtra(XResources.EXTRA_XML_INSTANCE_DETAILS)) == null) {
                    return;
                }
                XC_LayoutInflated.LayoutInflatedParam layoutInflatedParam = new XC_LayoutInflated.LayoutInflatedParam(xMLInstanceDetails.callbacks);
                ViewGroup viewGroup = (ViewGroup) methodHookParam.args[2];
                layoutInflatedParam.view = viewGroup.getChildAt(viewGroup.getChildCount() - 1);
                layoutInflatedParam.resNames = xMLInstanceDetails.resNames;
                layoutInflatedParam.variant = xMLInstanceDetails.variant;
                layoutInflatedParam.res = xMLInstanceDetails.res;
                XCallback.callAll(layoutInflatedParam);
            }
        });
    }

    public static class ResourceNames {
        public final String fullName;
        public final int id;
        public final String name;
        public final String pkg;
        public final String type;

        private ResourceNames(int i, String str, String str2, String str3) {
            this.id = i;
            this.pkg = str;
            this.name = str2;
            this.type = str3;
            this.fullName = str + ":" + str3 + "/" + str2;
        }

        public boolean equals(String str, String str2, String str3, int i) {
            return (str == null || str.equals(this.pkg)) && (str2 == null || str2.equals(this.name)) && ((str3 == null || str3.equals(this.type)) && (i == 0 || i == this.id));
        }
    }

    private ResourceNames getResourceNames(int i) {
        return new ResourceNames(i, getResourcePackageName(i), getResourceTypeName(i), getResourceEntryName(i));
    }

    private static ResourceNames getSystemResourceNames(int i) {
        Resources system = getSystem();
        return new ResourceNames(i, system.getResourcePackageName(i), system.getResourceTypeName(i), system.getResourceEntryName(i));
    }

    private static void putResourceNames(String str, ResourceNames resourceNames) {
        int i = resourceNames.id;
        synchronized (sResourceNames) {
            HashMap<String, ResourceNames> map = sResourceNames.get(i);
            if (map == null) {
                map = new HashMap<>();
                sResourceNames.put(i, map);
            }
            synchronized (map) {
                map.put(str, resourceNames);
            }
        }
    }

    public void setReplacement(int i, Object obj) {
        setReplacement(i, obj, this);
    }

    @Deprecated
    public void setReplacement(String str, Object obj) {
        int identifier = getIdentifier(str, null, null);
        if (identifier == 0) {
            throw new Resources.NotFoundException(str);
        }
        setReplacement(identifier, obj, this);
    }

    public void setReplacement(String str, String str2, String str3, Object obj) {
        int identifier = getIdentifier(str3, str2, str);
        if (identifier == 0) {
            throw new Resources.NotFoundException(str + ":" + str2 + "/" + str3);
        }
        setReplacement(identifier, obj, this);
    }

    public static void setSystemWideReplacement(int i, Object obj) {
        setReplacement(i, obj, null);
    }

    @Deprecated
    public static void setSystemWideReplacement(String str, Object obj) {
        int identifier = getSystem().getIdentifier(str, null, null);
        if (identifier == 0) {
            throw new Resources.NotFoundException(str);
        }
        setReplacement(identifier, obj, null);
    }

    public static void setSystemWideReplacement(String str, String str2, String str3, Object obj) {
        int identifier = getSystem().getIdentifier(str3, str2, str);
        if (identifier == 0) {
            throw new Resources.NotFoundException(str + ":" + str2 + "/" + str3);
        }
        setReplacement(identifier, obj, null);
    }

    private static void setReplacement(int i, Object obj, XResources xResources) {
        String str = xResources != null ? xResources.mResDir : null;
        if (i == 0) {
            throw new IllegalArgumentException("id 0 is not an allowed resource identifier");
        }
        if (str == null && i >= 2130706432) {
            throw new IllegalArgumentException("ids >= 0x7f000000 are app specific and cannot be set for the framework");
        }
        if (obj instanceof Drawable) {
            throw new IllegalArgumentException("Drawable replacements are deprecated since Xposed 2.1. Use DrawableLoader instead.");
        }
        if (i < 2130706432) {
            int i2 = ((i & 458752) >> 11) | ((i & 248) >> 3);
            synchronized (sSystemReplacementsCache) {
                byte[] bArr = sSystemReplacementsCache;
                bArr[i2] = (byte) ((1 << (i & 7)) | bArr[i2]);
            }
        } else {
            int i3 = ((i & 458752) >> 12) | ((i & 120) >> 3);
            synchronized (xResources.mReplacementsCache) {
                byte[] bArr2 = xResources.mReplacementsCache;
                bArr2[i3] = (byte) ((1 << (i & 7)) | bArr2[i3]);
            }
        }
        synchronized (sReplacements) {
            HashMap<String, Object> map = sReplacements.get(i);
            if (map == null) {
                map = new HashMap<>();
                sReplacements.put(i, map);
            }
            map.put(str, obj);
        }
    }

    Object getReplacement(int i) {
        HashMap<String, Object> map;
        if (i <= 0) {
            return null;
        }
        if (i < 2130706432) {
            if ((sSystemReplacementsCache[((i & 458752) >> 11) | ((i & 248) >> 3)] & (1 << (i & 7))) == 0) {
                return null;
            }
        } else if (this.mResDir != null) {
            if ((this.mReplacementsCache[((i & 458752) >> 12) | ((i & 120) >> 3)] & (1 << (i & 7))) == 0) {
                return null;
            }
        }
        synchronized (sReplacements) {
            map = sReplacements.get(i);
        }
        if (map == null) {
            return null;
        }
        synchronized (map) {
            Object obj = map.get(this.mResDir);
            if (obj == null && this.mResDir != null) {
                return map.get(null);
            }
            return obj;
        }
    }

    @Override // android.content.res.Resources
    public XmlResourceParser getAnimation(int i) throws Resources.NotFoundException {
        Object replacement = getReplacement(i);
        if (replacement instanceof XResForwarder) {
            XResForwarder xResForwarder = (XResForwarder) replacement;
            Resources resources = xResForwarder.getResources();
            int id = xResForwarder.getId();
            boolean zIsXmlCached = isXmlCached(resources, id);
            XmlResourceParser animation = resources.getAnimation(id);
            if (!zIsXmlCached) {
                rewriteXmlReferencesNative(XposedHelpers.getLongField(animation, "mParseState"), this, resources);
            }
            return animation;
        }
        return super.getAnimation(i);
    }

    @Override // android.content.res.Resources
    public boolean getBoolean(int i) throws Resources.NotFoundException {
        Object replacement = getReplacement(i);
        if (replacement instanceof Boolean) {
            return ((Boolean) replacement).booleanValue();
        }
        if (replacement instanceof XResForwarder) {
            XResForwarder xResForwarder = (XResForwarder) replacement;
            return xResForwarder.getResources().getBoolean(xResForwarder.getId());
        }
        return super.getBoolean(i);
    }

    @Override // android.content.res.Resources
    public int getColor(int i) throws Resources.NotFoundException {
        Object replacement = getReplacement(i);
        if (replacement instanceof Integer) {
            return ((Integer) replacement).intValue();
        }
        if (replacement instanceof XResForwarder) {
            XResForwarder xResForwarder = (XResForwarder) replacement;
            return xResForwarder.getResources().getColor(xResForwarder.getId());
        }
        return super.getColor(i);
    }

    @Override // android.content.res.Resources
    public ColorStateList getColorStateList(int i) throws Resources.NotFoundException {
        ColorStateList colorStateListValueOf;
        Object replacement = getReplacement(i);
        if (replacement instanceof ColorStateList) {
            return (ColorStateList) replacement;
        }
        if (replacement instanceof Integer) {
            int iIntValue = ((Integer) replacement).intValue();
            synchronized (sColorStateListCache) {
                colorStateListValueOf = sColorStateListCache.get(iIntValue);
                if (colorStateListValueOf == null) {
                    colorStateListValueOf = ColorStateList.valueOf(iIntValue);
                    sColorStateListCache.put(iIntValue, colorStateListValueOf);
                }
            }
            return colorStateListValueOf;
        }
        if (replacement instanceof XResForwarder) {
            XResForwarder xResForwarder = (XResForwarder) replacement;
            return xResForwarder.getResources().getColorStateList(xResForwarder.getId());
        }
        return super.getColorStateList(i);
    }

    @Override // android.content.res.Resources
    public float getDimension(int i) throws Resources.NotFoundException {
        Object replacement = getReplacement(i);
        if (replacement instanceof DimensionReplacement) {
            return ((DimensionReplacement) replacement).getDimension(getDisplayMetrics());
        }
        if (replacement instanceof XResForwarder) {
            XResForwarder xResForwarder = (XResForwarder) replacement;
            return xResForwarder.getResources().getDimension(xResForwarder.getId());
        }
        return super.getDimension(i);
    }

    @Override // android.content.res.Resources
    public int getDimensionPixelOffset(int i) throws Resources.NotFoundException {
        Object replacement = getReplacement(i);
        if (replacement instanceof DimensionReplacement) {
            return ((DimensionReplacement) replacement).getDimensionPixelOffset(getDisplayMetrics());
        }
        if (replacement instanceof XResForwarder) {
            XResForwarder xResForwarder = (XResForwarder) replacement;
            return xResForwarder.getResources().getDimensionPixelOffset(xResForwarder.getId());
        }
        return super.getDimensionPixelOffset(i);
    }

    @Override // android.content.res.Resources
    public int getDimensionPixelSize(int i) throws Resources.NotFoundException {
        Object replacement = getReplacement(i);
        if (replacement instanceof DimensionReplacement) {
            return ((DimensionReplacement) replacement).getDimensionPixelSize(getDisplayMetrics());
        }
        if (replacement instanceof XResForwarder) {
            XResForwarder xResForwarder = (XResForwarder) replacement;
            return xResForwarder.getResources().getDimensionPixelSize(xResForwarder.getId());
        }
        return super.getDimensionPixelSize(i);
    }

    @Override // android.content.res.Resources
    public Drawable getDrawable(int i) throws Resources.NotFoundException {
        try {
            if (XposedHelpers.incrementMethodDepth("getDrawable") == 1) {
                Object replacement = getReplacement(i);
                if (replacement instanceof DrawableLoader) {
                    try {
                        Drawable drawableNewDrawable = ((DrawableLoader) replacement).newDrawable(this, i);
                        if (drawableNewDrawable != null) {
                            XposedHelpers.decrementMethodDepth("getDrawable");
                            return drawableNewDrawable;
                        }
                    } catch (Throwable th) {
                        XposedBridge.log(th);
                    }
                } else {
                    if (replacement instanceof Integer) {
                        ColorDrawable colorDrawable = new ColorDrawable(((Integer) replacement).intValue());
                        XposedHelpers.decrementMethodDepth("getDrawable");
                        return colorDrawable;
                    }
                    if (replacement instanceof XResForwarder) {
                        Drawable drawable = ((XResForwarder) replacement).getResources().getDrawable(((XResForwarder) replacement).getId());
                        XposedHelpers.decrementMethodDepth("getDrawable");
                        return drawable;
                    }
                }
            }
            Drawable drawable2 = super.getDrawable(i);
            XposedHelpers.decrementMethodDepth("getDrawable");
            return drawable2;
        } catch (Throwable th2) {
            XposedHelpers.decrementMethodDepth("getDrawable");
            throw th2;
        }
    }

    @Override // android.content.res.Resources
    public Drawable getDrawable(int i, Resources.Theme theme) throws Resources.NotFoundException {
        try {
            if (XposedHelpers.incrementMethodDepth("getDrawable") == 1) {
                Object replacement = getReplacement(i);
                if (replacement instanceof DrawableLoader) {
                    try {
                        Drawable drawableNewDrawable = ((DrawableLoader) replacement).newDrawable(this, i);
                        if (drawableNewDrawable != null) {
                            XposedHelpers.decrementMethodDepth("getDrawable");
                            return drawableNewDrawable;
                        }
                    } catch (Throwable th) {
                        XposedBridge.log(th);
                    }
                } else {
                    if (replacement instanceof Integer) {
                        ColorDrawable colorDrawable = new ColorDrawable(((Integer) replacement).intValue());
                        XposedHelpers.decrementMethodDepth("getDrawable");
                        return colorDrawable;
                    }
                    if (replacement instanceof XResForwarder) {
                        Drawable drawable = ((XResForwarder) replacement).getResources().getDrawable(((XResForwarder) replacement).getId());
                        XposedHelpers.decrementMethodDepth("getDrawable");
                        return drawable;
                    }
                }
            }
            Drawable drawable2 = super.getDrawable(i, theme);
            XposedHelpers.decrementMethodDepth("getDrawable");
            return drawable2;
        } catch (Throwable th2) {
            XposedHelpers.decrementMethodDepth("getDrawable");
            throw th2;
        }
    }

    @Override // android.content.res.Resources
    public Drawable getDrawableForDensity(int i, int i2) throws Resources.NotFoundException {
        try {
            if (XposedHelpers.incrementMethodDepth("getDrawableForDensity") == 1) {
                Object replacement = getReplacement(i);
                if (replacement instanceof DrawableLoader) {
                    try {
                        Drawable drawableNewDrawableForDensity = ((DrawableLoader) replacement).newDrawableForDensity(this, i, i2);
                        if (drawableNewDrawableForDensity != null) {
                            XposedHelpers.decrementMethodDepth("getDrawableForDensity");
                            return drawableNewDrawableForDensity;
                        }
                    } catch (Throwable th) {
                        XposedBridge.log(th);
                    }
                } else {
                    if (replacement instanceof Integer) {
                        ColorDrawable colorDrawable = new ColorDrawable(((Integer) replacement).intValue());
                        XposedHelpers.decrementMethodDepth("getDrawableForDensity");
                        return colorDrawable;
                    }
                    if (replacement instanceof XResForwarder) {
                        Drawable drawableForDensity = ((XResForwarder) replacement).getResources().getDrawableForDensity(((XResForwarder) replacement).getId(), i2);
                        XposedHelpers.decrementMethodDepth("getDrawableForDensity");
                        return drawableForDensity;
                    }
                }
            }
            Drawable drawableForDensity2 = super.getDrawableForDensity(i, i2);
            XposedHelpers.decrementMethodDepth("getDrawableForDensity");
            return drawableForDensity2;
        } catch (Throwable th2) {
            XposedHelpers.decrementMethodDepth("getDrawableForDensity");
            throw th2;
        }
    }

    @Override // android.content.res.Resources
    public Drawable getDrawableForDensity(int i, int i2, Resources.Theme theme) throws Resources.NotFoundException {
        try {
            if (XposedHelpers.incrementMethodDepth("getDrawableForDensity") == 1) {
                Object replacement = getReplacement(i);
                if (replacement instanceof DrawableLoader) {
                    try {
                        Drawable drawableNewDrawableForDensity = ((DrawableLoader) replacement).newDrawableForDensity(this, i, i2);
                        if (drawableNewDrawableForDensity != null) {
                            XposedHelpers.decrementMethodDepth("getDrawableForDensity");
                            return drawableNewDrawableForDensity;
                        }
                    } catch (Throwable th) {
                        XposedBridge.log(th);
                    }
                } else {
                    if (replacement instanceof Integer) {
                        ColorDrawable colorDrawable = new ColorDrawable(((Integer) replacement).intValue());
                        XposedHelpers.decrementMethodDepth("getDrawableForDensity");
                        return colorDrawable;
                    }
                    if (replacement instanceof XResForwarder) {
                        Drawable drawableForDensity = ((XResForwarder) replacement).getResources().getDrawableForDensity(((XResForwarder) replacement).getId(), i2);
                        XposedHelpers.decrementMethodDepth("getDrawableForDensity");
                        return drawableForDensity;
                    }
                }
            }
            Drawable drawableForDensity2 = super.getDrawableForDensity(i, i2, theme);
            XposedHelpers.decrementMethodDepth("getDrawableForDensity");
            return drawableForDensity2;
        } catch (Throwable th2) {
            XposedHelpers.decrementMethodDepth("getDrawableForDensity");
            throw th2;
        }
    }

    @Override // android.content.res.Resources
    public float getFraction(int i, int i2, int i3) {
        Object replacement = getReplacement(i);
        if (replacement instanceof XResForwarder) {
            XResForwarder xResForwarder = (XResForwarder) replacement;
            return xResForwarder.getResources().getFraction(xResForwarder.getId(), i2, i3);
        }
        return super.getFraction(i, i2, i3);
    }

    @Override // android.content.res.Resources
    public int getInteger(int i) throws Resources.NotFoundException {
        Object replacement = getReplacement(i);
        if (replacement instanceof Integer) {
            return ((Integer) replacement).intValue();
        }
        if (replacement instanceof XResForwarder) {
            XResForwarder xResForwarder = (XResForwarder) replacement;
            return xResForwarder.getResources().getInteger(xResForwarder.getId());
        }
        return super.getInteger(i);
    }

    @Override // android.content.res.Resources
    public int[] getIntArray(int i) throws Resources.NotFoundException {
        Object replacement = getReplacement(i);
        if (replacement instanceof int[]) {
            return (int[]) replacement;
        }
        if (replacement instanceof XResForwarder) {
            XResForwarder xResForwarder = (XResForwarder) replacement;
            return xResForwarder.getResources().getIntArray(xResForwarder.getId());
        }
        return super.getIntArray(i);
    }

    @Override // android.content.res.Resources
    public XmlResourceParser getLayout(int i) throws Resources.NotFoundException {
        XmlResourceParser layout;
        HashMap<String, XposedBridge.CopyOnWriteSortedSet<XC_LayoutInflated>> map;
        XposedBridge.CopyOnWriteSortedSet<XC_LayoutInflated> copyOnWriteSortedSet;
        Object replacement = getReplacement(i);
        if (replacement instanceof XResForwarder) {
            XResForwarder xResForwarder = (XResForwarder) replacement;
            Resources resources = xResForwarder.getResources();
            int id = xResForwarder.getId();
            boolean zIsXmlCached = isXmlCached(resources, id);
            layout = resources.getLayout(id);
            if (!zIsXmlCached) {
                rewriteXmlReferencesNative(XposedHelpers.getLongField(layout, "mParseState"), this, resources);
            }
        } else {
            layout = super.getLayout(i);
        }
        synchronized (sLayoutCallbacks) {
            map = sLayoutCallbacks.get(i);
        }
        if (map != null) {
            synchronized (map) {
                XposedBridge.CopyOnWriteSortedSet<XC_LayoutInflated> copyOnWriteSortedSet2 = map.get(this.mResDir);
                if (copyOnWriteSortedSet2 == null && this.mResDir != null) {
                    copyOnWriteSortedSet2 = map.get(null);
                }
                copyOnWriteSortedSet = copyOnWriteSortedSet2;
            }
            if (copyOnWriteSortedSet != null) {
                String str = "layout";
                TypedValue typedValue = (TypedValue) XposedHelpers.getObjectField(this, "mTmpValue");
                getValue(i, typedValue, true);
                if (typedValue.type == 3) {
                    String[] strArrSplit = typedValue.string.toString().split("/", 3);
                    if (strArrSplit.length == 3) {
                        str = strArrSplit[1];
                    } else {
                        XposedBridge.log("Unexpected resource path \"" + typedValue.string.toString() + "\" for resource id 0x" + Integer.toHexString(i));
                    }
                } else {
                    XposedBridge.log(new Resources.NotFoundException("Could not find file name for resource id 0x") + Integer.toHexString(i));
                }
                String str2 = str;
                synchronized (sXmlInstanceDetails) {
                    synchronized (sResourceNames) {
                        HashMap<String, ResourceNames> map2 = sResourceNames.get(i);
                        if (map2 != null) {
                            synchronized (map2) {
                                XMLInstanceDetails xMLInstanceDetails = new XMLInstanceDetails(map2.get(this.mResDir), str2, copyOnWriteSortedSet);
                                sXmlInstanceDetails.put(layout, xMLInstanceDetails);
                                XC_MethodHook.MethodHookParam methodHookParamPeek = sIncludedLayouts.get().peek();
                                if (methodHookParamPeek != null) {
                                    methodHookParamPeek.setObjectExtra(EXTRA_XML_INSTANCE_DETAILS, xMLInstanceDetails);
                                }
                            }
                        }
                    }
                }
            }
        }
        return layout;
    }

    @Override // android.content.res.Resources
    public Movie getMovie(int i) throws Resources.NotFoundException {
        Object replacement = getReplacement(i);
        if (replacement instanceof XResForwarder) {
            XResForwarder xResForwarder = (XResForwarder) replacement;
            return xResForwarder.getResources().getMovie(xResForwarder.getId());
        }
        return super.getMovie(i);
    }

    @Override // android.content.res.Resources
    public CharSequence getQuantityText(int i, int i2) throws Resources.NotFoundException {
        Object replacement = getReplacement(i);
        if (replacement instanceof XResForwarder) {
            XResForwarder xResForwarder = (XResForwarder) replacement;
            return xResForwarder.getResources().getQuantityText(xResForwarder.getId(), i2);
        }
        return super.getQuantityText(i, i2);
    }

    @Override // android.content.res.Resources
    public String[] getStringArray(int i) throws Resources.NotFoundException {
        Object replacement = getReplacement(i);
        if (replacement instanceof String[]) {
            return (String[]) replacement;
        }
        if (replacement instanceof XResForwarder) {
            XResForwarder xResForwarder = (XResForwarder) replacement;
            return xResForwarder.getResources().getStringArray(xResForwarder.getId());
        }
        return super.getStringArray(i);
    }

    @Override // android.content.res.Resources
    public CharSequence getText(int i) throws Resources.NotFoundException {
        Object replacement = getReplacement(i);
        if (replacement instanceof CharSequence) {
            return (CharSequence) replacement;
        }
        if (replacement instanceof XResForwarder) {
            XResForwarder xResForwarder = (XResForwarder) replacement;
            return xResForwarder.getResources().getText(xResForwarder.getId());
        }
        return super.getText(i);
    }

    @Override // android.content.res.Resources
    public CharSequence getText(int i, CharSequence charSequence) {
        Object replacement = getReplacement(i);
        if (replacement instanceof CharSequence) {
            return (CharSequence) replacement;
        }
        if (replacement instanceof XResForwarder) {
            XResForwarder xResForwarder = (XResForwarder) replacement;
            return xResForwarder.getResources().getText(xResForwarder.getId(), charSequence);
        }
        return super.getText(i, charSequence);
    }

    @Override // android.content.res.Resources
    public CharSequence[] getTextArray(int i) throws Resources.NotFoundException {
        Object replacement = getReplacement(i);
        if (replacement instanceof CharSequence[]) {
            return (CharSequence[]) replacement;
        }
        if (replacement instanceof XResForwarder) {
            XResForwarder xResForwarder = (XResForwarder) replacement;
            return xResForwarder.getResources().getTextArray(xResForwarder.getId());
        }
        return super.getTextArray(i);
    }

    @Override // android.content.res.Resources
    public XmlResourceParser getXml(int i) throws Resources.NotFoundException {
        Object replacement = getReplacement(i);
        if (replacement instanceof XResForwarder) {
            XResForwarder xResForwarder = (XResForwarder) replacement;
            Resources resources = xResForwarder.getResources();
            int id = xResForwarder.getId();
            boolean zIsXmlCached = isXmlCached(resources, id);
            XmlResourceParser xml = resources.getXml(id);
            if (!zIsXmlCached) {
                rewriteXmlReferencesNative(XposedHelpers.getLongField(xml, "mParseState"), this, resources);
            }
            return xml;
        }
        return super.getXml(i);
    }

    private static boolean isXmlCached(Resources resources, int i) {
        int[] iArr = (int[]) XposedHelpers.getObjectField(XposedHelpers.getObjectField(resources, "mResourcesImpl"), "mCachedXmlBlockCookies");
        synchronized (iArr) {
            int length = iArr.length;
            int i2 = 0;
            while (true) {
                if (i2 >= length) {
                    return false;
                }
                if (iArr[i2] == i) {
                    return true;
                }
                i2++;
            }
        }
    }

    private static int translateResId(int i, XResources xResources, Resources resources) {
        int fakeResId;
        boolean z;
        try {
            String resourceEntryName = resources.getResourceEntryName(i);
            String resourceTypeName = resources.getResourceTypeName(i);
            try {
                fakeResId = xResources.getIdentifier(resourceEntryName, resourceTypeName, xResources.mPackageName);
            } catch (Resources.NotFoundException unused) {
                fakeResId = 0;
            }
            try {
                TypedValue typedValue = new TypedValue();
                resources.getValue(i, typedValue, false);
                z = (typedValue.type == 18 && typedValue.data == 0) ? false : true;
            } catch (Resources.NotFoundException unused2) {
            }
            if (!z && fakeResId == 0 && !resourceTypeName.equals("id")) {
                XposedBridge.log(resourceTypeName + "/" + resourceEntryName + " is neither defined in module nor in original resources");
                return 0;
            }
            if (fakeResId == 0) {
                fakeResId = getFakeResId(resources, i);
            }
            if (z && !resourceTypeName.equals("id")) {
                xResources.setReplacement(fakeResId, new XResForwarder(resources, i));
            }
            return fakeResId;
        } catch (Exception e) {
            XposedBridge.log(e);
            return i;
        }
    }

    public static int getFakeResId(String str) {
        return (str.hashCode() & ViewCompat.MEASURED_SIZE_MASK) | 2113929216;
    }

    public static int getFakeResId(Resources resources, int i) {
        return getFakeResId(resources.getResourceName(i));
    }

    public int addResource(Resources resources, int i) {
        int fakeResId = getFakeResId(resources, i);
        synchronized (sReplacements) {
            if (sReplacements.indexOfKey(fakeResId) < 0) {
                setReplacement(fakeResId, new XResForwarder(resources, i));
            }
        }
        return fakeResId;
    }

    private static int translateAttrId(String str, XResources xResources) {
        try {
            return xResources.getIdentifier(str, "attr", xResources.mPackageName);
        } catch (Resources.NotFoundException unused) {
            XposedBridge.log("Attribute " + str + " not found in original resources");
            return 0;
        }
    }

    public static abstract class DrawableLoader {
        public abstract Drawable newDrawable(XResources xResources, int i) throws Throwable;

        public Drawable newDrawableForDensity(XResources xResources, int i, int i2) throws Throwable {
            return newDrawable(xResources, i);
        }
    }

    public static class DimensionReplacement {
        private final int mUnit;
        private final float mValue;

        public DimensionReplacement(float f, int i) {
            this.mValue = f;
            this.mUnit = i;
        }

        public float getDimension(DisplayMetrics displayMetrics) {
            return TypedValue.applyDimension(this.mUnit, this.mValue, displayMetrics);
        }

        public int getDimensionPixelOffset(DisplayMetrics displayMetrics) {
            return (int) TypedValue.applyDimension(this.mUnit, this.mValue, displayMetrics);
        }

        public int getDimensionPixelSize(DisplayMetrics displayMetrics) {
            int iApplyDimension = (int) (TypedValue.applyDimension(this.mUnit, this.mValue, displayMetrics) + 0.5f);
            if (iApplyDimension != 0) {
                return iApplyDimension;
            }
            float f = this.mValue;
            if (f == 0.0f) {
                return 0;
            }
            return f > 0.0f ? 1 : -1;
        }
    }

    private class XMLInstanceDetails {
        public final XposedBridge.CopyOnWriteSortedSet<XC_LayoutInflated> callbacks;
        public final XResources res;
        public final ResourceNames resNames;
        public final String variant;

        private XMLInstanceDetails(ResourceNames resourceNames, String str, XposedBridge.CopyOnWriteSortedSet<XC_LayoutInflated> copyOnWriteSortedSet) {
            this.res = XResources.this;
            this.resNames = resourceNames;
            this.variant = str;
            this.callbacks = copyOnWriteSortedSet;
        }
    }

    public XC_LayoutInflated.Unhook hookLayout(int i, XC_LayoutInflated xC_LayoutInflated) {
        return hookLayoutInternal(this.mResDir, i, getResourceNames(i), xC_LayoutInflated);
    }

    @Deprecated
    public XC_LayoutInflated.Unhook hookLayout(String str, XC_LayoutInflated xC_LayoutInflated) {
        int identifier = getIdentifier(str, null, null);
        if (identifier == 0) {
            throw new Resources.NotFoundException(str);
        }
        return hookLayout(identifier, xC_LayoutInflated);
    }

    public XC_LayoutInflated.Unhook hookLayout(String str, String str2, String str3, XC_LayoutInflated xC_LayoutInflated) {
        int identifier = getIdentifier(str3, str2, str);
        if (identifier == 0) {
            throw new Resources.NotFoundException(str + ":" + str2 + "/" + str3);
        }
        return hookLayout(identifier, xC_LayoutInflated);
    }

    public static XC_LayoutInflated.Unhook hookSystemWideLayout(int i, XC_LayoutInflated xC_LayoutInflated) {
        if (i >= 2130706432) {
            throw new IllegalArgumentException("ids >= 0x7f000000 are app specific and cannot be set for the framework");
        }
        return hookLayoutInternal(null, i, getSystemResourceNames(i), xC_LayoutInflated);
    }

    @Deprecated
    public static XC_LayoutInflated.Unhook hookSystemWideLayout(String str, XC_LayoutInflated xC_LayoutInflated) {
        int identifier = getSystem().getIdentifier(str, null, null);
        if (identifier == 0) {
            throw new Resources.NotFoundException(str);
        }
        return hookSystemWideLayout(identifier, xC_LayoutInflated);
    }

    public static XC_LayoutInflated.Unhook hookSystemWideLayout(String str, String str2, String str3, XC_LayoutInflated xC_LayoutInflated) {
        int identifier = getSystem().getIdentifier(str3, str2, str);
        if (identifier == 0) {
            throw new Resources.NotFoundException(str + ":" + str2 + "/" + str3);
        }
        return hookSystemWideLayout(identifier, xC_LayoutInflated);
    }

    private static XC_LayoutInflated.Unhook hookLayoutInternal(String str, int i, ResourceNames resourceNames, XC_LayoutInflated xC_LayoutInflated) {
        HashMap<String, XposedBridge.CopyOnWriteSortedSet<XC_LayoutInflated>> map;
        XposedBridge.CopyOnWriteSortedSet<XC_LayoutInflated> copyOnWriteSortedSet;
        if (i == 0) {
            throw new IllegalArgumentException("id 0 is not an allowed resource identifier");
        }
        synchronized (sLayoutCallbacks) {
            map = sLayoutCallbacks.get(i);
            if (map == null) {
                map = new HashMap<>();
                sLayoutCallbacks.put(i, map);
            }
        }
        synchronized (map) {
            copyOnWriteSortedSet = map.get(str);
            if (copyOnWriteSortedSet == null) {
                copyOnWriteSortedSet = new XposedBridge.CopyOnWriteSortedSet<>();
                map.put(str, copyOnWriteSortedSet);
            }
        }
        copyOnWriteSortedSet.add(xC_LayoutInflated);
        putResourceNames(str, resourceNames);
        xC_LayoutInflated.getClass();
        return xC_LayoutInflated.new Unhook(str, i);
    }

    public static void unhookLayout(String str, int i, XC_LayoutInflated xC_LayoutInflated) {
        synchronized (sLayoutCallbacks) {
            HashMap<String, XposedBridge.CopyOnWriteSortedSet<XC_LayoutInflated>> map = sLayoutCallbacks.get(i);
            if (map == null) {
                return;
            }
            synchronized (map) {
                XposedBridge.CopyOnWriteSortedSet<XC_LayoutInflated> copyOnWriteSortedSet = map.get(str);
                if (copyOnWriteSortedSet == null) {
                    return;
                }
                copyOnWriteSortedSet.remove(xC_LayoutInflated);
            }
        }
    }
}
