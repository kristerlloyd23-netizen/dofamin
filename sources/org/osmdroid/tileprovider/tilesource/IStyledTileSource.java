package org.osmdroid.tileprovider.tilesource;

/* JADX INFO: loaded from: classes.dex */
public interface IStyledTileSource<T> {
    T getStyle();

    void setStyle(T t);

    void setStyle(String str);
}
