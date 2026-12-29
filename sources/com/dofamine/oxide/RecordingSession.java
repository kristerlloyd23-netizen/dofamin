package com.dofamine.oxide;

/* JADX INFO: loaded from: classes3.dex */
final class RecordingSession {
    static final int ERROR = 4;
    static final int IDLE = 0;
    static final int RECORDING = 2;
    static final int STARTING = 1;
    static final int STOPPING = 3;
    private long completions;
    private int state = 0;
    private String error = "";

    RecordingSession() {
    }

    synchronized boolean begin() {
        if (busy()) {
            return false;
        }
        this.state = 1;
        this.error = "";
        return true;
    }

    synchronized boolean markRecording() {
        if (this.state != 1) {
            return false;
        }
        this.state = 2;
        return true;
    }

    synchronized void requestStop() {
        if (busy()) {
            this.state = 3;
        }
    }

    synchronized void finish(String str) {
        if (str == null) {
            str = "";
        }
        try {
            this.error = str;
            this.state = this.error.isEmpty() ? 0 : 4;
            this.completions++;
        } catch (Throwable th) {
            throw th;
        }
    }

    synchronized boolean busy() {
        boolean z;
        z = true;
        if (this.state != 1 && this.state != 2 && this.state != 3) {
            z = false;
        }
        return z;
    }

    synchronized int state() {
        return this.state;
    }

    synchronized long completions() {
        return this.completions;
    }

    synchronized String error() {
        return this.error;
    }
}
