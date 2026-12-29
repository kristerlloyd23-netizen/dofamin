package com.dofamine.oxide;

/* JADX INFO: loaded from: classes3.dex */
final class GameBuild {
    final long code;
    final String id;
    final String version;
    static final GameBuild CURRENT = new GameBuild("current", "1.22.12070", 12070);
    static final GameBuild BETA = new GameBuild("beta", "1.22.12069", 12069);

    private GameBuild(String str, String str2, long j) {
        this.id = str;
        this.version = str2;
        this.code = j;
    }

    static boolean supported(String str, long j) {
        return CURRENT.matches(str, j) || BETA.matches(str, j);
    }

    static String supportedVersions() {
        return CURRENT.version + " (релиз) / " + BETA.version + " (бета)";
    }

    boolean matches(String str, long j) {
        return this.version.equals(str) && this.code == j;
    }

    static GameBuild fromId(String str) {
        if ("current".equals(str)) {
            return CURRENT;
        }
        if ("beta".equals(str)) {
            return BETA;
        }
        throw new IllegalArgumentException("Unknown game build");
    }
}
