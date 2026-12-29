package org.osmdroid.tileprovider;

import android.graphics.drawable.Drawable;

/* JADX INFO: loaded from: classes.dex */
public interface IMapTileProviderCallback {
    void mapTileRequestCompleted(MapTileRequestState mapTileRequestState, Drawable drawable);

    void mapTileRequestExpiredTile(MapTileRequestState mapTileRequestState, Drawable drawable);

    void mapTileRequestFailed(MapTileRequestState mapTileRequestState);

    void mapTileRequestFailedExceedsMaxQueueSize(MapTileRequestState mapTileRequestState);

    boolean useDataConnection();
}
