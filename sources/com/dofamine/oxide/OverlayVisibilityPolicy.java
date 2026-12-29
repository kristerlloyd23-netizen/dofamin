package com.dofamine.oxide;

/* JADX INFO: loaded from: classes3.dex */
final class OverlayVisibilityPolicy {
    private boolean launcherVisible;
    private boolean userHidden;

    OverlayVisibilityPolicy() {
    }

    synchronized boolean hidden() {
        return this.launcherVisible || this.userHidden;
    }

    synchronized void launcher(boolean z) {
        this.launcherVisible = z;
    }

    synchronized void toggle() {
        if (hidden()) {
            this.launcherVisible = false;
            this.userHidden = false;
        } else {
            this.userHidden = true;
        }
    }
}
