package org.osmdroid.tileprovider.modules;

import java.io.File;
import java.io.InputStream;
import java.util.Set;
import org.osmdroid.tileprovider.tilesource.ITileSource;

/* JADX INFO: loaded from: classes.dex */
public interface IArchiveFile {
    void close();

    InputStream getInputStream(ITileSource iTileSource, long j);

    Set<String> getTileSources();

    void init(File file) throws Exception;

    void setIgnoreTileSource(boolean z);
}
