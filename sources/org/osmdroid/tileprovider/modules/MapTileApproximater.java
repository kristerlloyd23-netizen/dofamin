package org.osmdroid.tileprovider.modules;

import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.os.Build;
import java.util.Iterator;
import java.util.List;
import java.util.concurrent.CopyOnWriteArrayList;
import org.osmdroid.config.Configuration;
import org.osmdroid.tileprovider.BitmapPool;
import org.osmdroid.tileprovider.ExpirableBitmapDrawable;
import org.osmdroid.tileprovider.ReusableBitmapDrawable;
import org.osmdroid.tileprovider.tilesource.ITileSource;
import org.osmdroid.util.MapTileIndex;
import org.osmdroid.util.TileSystem;

/* JADX INFO: loaded from: classes.dex */
public class MapTileApproximater extends MapTileModuleProviderBase {
    private final List<MapTileModuleProviderBase> mProviders;
    private int minZoomLevel;

    @Override // org.osmdroid.tileprovider.modules.MapTileModuleProviderBase
    protected String getName() {
        return "Offline Tile Approximation Provider";
    }

    @Override // org.osmdroid.tileprovider.modules.MapTileModuleProviderBase
    protected String getThreadGroupName() {
        return "approximater";
    }

    @Override // org.osmdroid.tileprovider.modules.MapTileModuleProviderBase
    public boolean getUsesDataConnection() {
        return false;
    }

    @Override // org.osmdroid.tileprovider.modules.MapTileModuleProviderBase
    @Deprecated
    public void setTileSource(ITileSource iTileSource) {
    }

    public MapTileApproximater() {
        this(Configuration.getInstance().getTileFileSystemThreads(), Configuration.getInstance().getTileFileSystemMaxQueueSize());
    }

    public MapTileApproximater(int i, int i2) {
        super(i, i2);
        this.mProviders = new CopyOnWriteArrayList();
    }

    public void addProvider(MapTileModuleProviderBase mapTileModuleProviderBase) {
        this.mProviders.add(mapTileModuleProviderBase);
        computeZoomLevels();
    }

    private void computeZoomLevels() {
        this.minZoomLevel = 0;
        Iterator<MapTileModuleProviderBase> it = this.mProviders.iterator();
        boolean z = true;
        while (it.hasNext()) {
            int minimumZoomLevel = it.next().getMinimumZoomLevel();
            if (z) {
                this.minZoomLevel = minimumZoomLevel;
                z = false;
            } else {
                this.minZoomLevel = Math.min(this.minZoomLevel, minimumZoomLevel);
            }
        }
    }

    @Override // org.osmdroid.tileprovider.modules.MapTileModuleProviderBase
    public TileLoader getTileLoader() {
        return new TileLoader();
    }

    @Override // org.osmdroid.tileprovider.modules.MapTileModuleProviderBase
    public int getMinimumZoomLevel() {
        return this.minZoomLevel;
    }

    @Override // org.osmdroid.tileprovider.modules.MapTileModuleProviderBase
    public int getMaximumZoomLevel() {
        return TileSystem.getMaximumZoomLevel();
    }

    protected class TileLoader extends MapTileModuleProviderBase.TileLoader {
        protected TileLoader() {
            super();
        }

        @Override // org.osmdroid.tileprovider.modules.MapTileModuleProviderBase.TileLoader
        public Drawable loadTile(long j) {
            Bitmap bitmapApproximateTileFromLowerZoom = MapTileApproximater.this.approximateTileFromLowerZoom(j);
            if (bitmapApproximateTileFromLowerZoom == null) {
                return null;
            }
            BitmapDrawable bitmapDrawable = new BitmapDrawable(bitmapApproximateTileFromLowerZoom);
            ExpirableBitmapDrawable.setState(bitmapDrawable, -3);
            return bitmapDrawable;
        }
    }

    public Bitmap approximateTileFromLowerZoom(long j) {
        for (int i = 1; MapTileIndex.getZoom(j) - i >= 0; i++) {
            Bitmap bitmapApproximateTileFromLowerZoom = approximateTileFromLowerZoom(j, i);
            if (bitmapApproximateTileFromLowerZoom != null) {
                return bitmapApproximateTileFromLowerZoom;
            }
        }
        return null;
    }

    public Bitmap approximateTileFromLowerZoom(long j, int i) {
        Iterator<MapTileModuleProviderBase> it = this.mProviders.iterator();
        while (it.hasNext()) {
            Bitmap bitmapApproximateTileFromLowerZoom = approximateTileFromLowerZoom(it.next(), j, i);
            if (bitmapApproximateTileFromLowerZoom != null) {
                return bitmapApproximateTileFromLowerZoom;
            }
        }
        return null;
    }

    public static Bitmap approximateTileFromLowerZoom(MapTileModuleProviderBase mapTileModuleProviderBase, long j, int i) {
        int zoom;
        if (i <= 0 || (zoom = MapTileIndex.getZoom(j) - i) < mapTileModuleProviderBase.getMinimumZoomLevel() || zoom > mapTileModuleProviderBase.getMaximumZoomLevel()) {
            return null;
        }
        try {
            Drawable drawableLoadTileIfReachable = mapTileModuleProviderBase.getTileLoader().loadTileIfReachable(MapTileIndex.getTileIndex(zoom, MapTileIndex.getX(j) >> i, MapTileIndex.getY(j) >> i));
            if (drawableLoadTileIfReachable instanceof BitmapDrawable) {
                return approximateTileFromLowerZoom((BitmapDrawable) drawableLoadTileIfReachable, j, i);
            }
            return null;
        } catch (Exception unused) {
            return null;
        }
    }

    /* JADX WARN: Code duplicated, block: B:20:0x0034  */
    /* JADX WARN: Code duplicated, block: B:21:0x0036 A[Catch: all -> 0x002e, TRY_LEAVE, TryCatch #0 {all -> 0x002e, blocks: (B:13:0x0027, B:18:0x0030, B:21:0x0036), top: B:30:0x0027 }] */
    public static Bitmap approximateTileFromLowerZoom(BitmapDrawable bitmapDrawable, long j, int i) {
        int i2;
        if (i <= 0) {
            return null;
        }
        int width = bitmapDrawable.getBitmap().getWidth();
        Bitmap tileBitmap = getTileBitmap(width);
        Canvas canvas = new Canvas(tileBitmap);
        boolean z = bitmapDrawable instanceof ReusableBitmapDrawable;
        ReusableBitmapDrawable reusableBitmapDrawable = z ? (ReusableBitmapDrawable) bitmapDrawable : null;
        if (z) {
            reusableBitmapDrawable.beginUsingDrawable();
        }
        boolean z2 = true;
        if (z) {
            try {
                if (reusableBitmapDrawable.isBitmapValid()) {
                    i2 = width >> i;
                    if (i2 == 0) {
                        z2 = false;
                    } else {
                        int i3 = 1 << i;
                        int x = (MapTileIndex.getX(j) % i3) * i2;
                        int y = (MapTileIndex.getY(j) % i3) * i2;
                        canvas.drawBitmap(bitmapDrawable.getBitmap(), new Rect(x, y, x + i2, i2 + y), new Rect(0, 0, width, width), (Paint) null);
                    }
                } else {
                    z2 = false;
                }
            } catch (Throwable th) {
                if (z) {
                    reusableBitmapDrawable.finishUsingDrawable();
                }
                throw th;
            }
        } else {
            i2 = width >> i;
            if (i2 == 0) {
                z2 = false;
            } else {
                int i4 = 1 << i;
                int x2 = (MapTileIndex.getX(j) % i4) * i2;
                int y2 = (MapTileIndex.getY(j) % i4) * i2;
                canvas.drawBitmap(bitmapDrawable.getBitmap(), new Rect(x2, y2, x2 + i2, i2 + y2), new Rect(0, 0, width, width), (Paint) null);
            }
        }
        if (z) {
            reusableBitmapDrawable.finishUsingDrawable();
        }
        if (z2) {
            return tileBitmap;
        }
        return null;
    }

    public static Bitmap getTileBitmap(int i) {
        Bitmap bitmapObtainSizedBitmapFromPool = BitmapPool.getInstance().obtainSizedBitmapFromPool(i, i);
        if (bitmapObtainSizedBitmapFromPool != null) {
            if (Build.VERSION.SDK_INT >= 12) {
                bitmapObtainSizedBitmapFromPool.setHasAlpha(true);
            }
            bitmapObtainSizedBitmapFromPool.eraseColor(0);
            return bitmapObtainSizedBitmapFromPool;
        }
        return Bitmap.createBitmap(i, i, Bitmap.Config.ARGB_8888);
    }

    @Override // org.osmdroid.tileprovider.modules.MapTileModuleProviderBase
    public void detach() {
        super.detach();
        this.mProviders.clear();
    }
}
