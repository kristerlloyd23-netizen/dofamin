package com.dofamine.oxide;

/* JADX INFO: loaded from: classes3.dex */
final class LocalStopTask implements Runnable {
    private final MainActivity activity;
    private final int generation;

    LocalStopTask(MainActivity mainActivity, int i) {
        this.activity = mainActivity;
        this.generation = i;
    }

    @Override // java.lang.Runnable
    public void run() {
        this.activity.stopLocalForGeneration(this.generation);
    }
}
