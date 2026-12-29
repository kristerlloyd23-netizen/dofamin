package android.content.res;

import android.app.AndroidAppHelper;
import android.util.DisplayMetrics;
import black.android.content.res.BRAssetManager;

/* JADX INFO: loaded from: classes.dex */
public class XModuleResources extends Resources {
    private XModuleResources(AssetManager assetManager, DisplayMetrics displayMetrics, Configuration configuration) {
        super(assetManager, displayMetrics, configuration);
    }

    public static XModuleResources createInstance(String str, XResources xResources) {
        XModuleResources xModuleResources;
        if (str == null) {
            throw new IllegalArgumentException("path must not be null");
        }
        AssetManager assetManager = new AssetManager();
        BRAssetManager.get(assetManager).addAssetPath(str);
        if (xResources != null) {
            xModuleResources = new XModuleResources(assetManager, BRAssetManager.get(assetManager).getDisplayMetrics(), BRAssetManager.get(assetManager).getConfiguration());
        } else {
            xModuleResources = new XModuleResources(assetManager, null, null);
        }
        AndroidAppHelper.addActiveResource(str, xModuleResources);
        return xModuleResources;
    }

    public XResForwarder fwd(int i) {
        return new XResForwarder(this, i);
    }
}
