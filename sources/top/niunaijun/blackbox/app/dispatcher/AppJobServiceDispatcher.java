package top.niunaijun.blackbox.app.dispatcher;

import android.app.job.JobParameters;
import android.app.job.JobService;
import android.content.res.Configuration;
import java.util.HashMap;
import java.util.Map;
import top.niunaijun.blackbox.BlackBoxCore;
import top.niunaijun.blackbox.app.BActivityThread;
import top.niunaijun.blackbox.entity.JobRecord;

/* JADX INFO: loaded from: classes2.dex */
public class AppJobServiceDispatcher {
    private static final AppJobServiceDispatcher sServiceDispatcher = new AppJobServiceDispatcher();
    private final Map<Integer, JobRecord> mJobRecords = new HashMap();

    public void onDestroy() {
    }

    public static AppJobServiceDispatcher get() {
        return sServiceDispatcher;
    }

    public boolean onStartJob(JobParameters jobParameters) {
        try {
            JobService jobService = getJobService(jobParameters.getJobId());
            if (jobService == null) {
                return false;
            }
            return jobService.onStartJob(jobParameters);
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean onStopJob(JobParameters jobParameters) {
        JobService jobService = getJobService(jobParameters.getJobId());
        if (jobService == null) {
            return false;
        }
        boolean zOnStopJob = jobService.onStopJob(jobParameters);
        jobService.onDestroy();
        synchronized (this.mJobRecords) {
            this.mJobRecords.remove(Integer.valueOf(jobParameters.getJobId()));
        }
        return zOnStopJob;
    }

    public void onConfigurationChanged(Configuration configuration) {
        for (JobRecord jobRecord : this.mJobRecords.values()) {
            if (jobRecord.mJobService != null) {
                jobRecord.mJobService.onConfigurationChanged(configuration);
            }
        }
    }

    public void onLowMemory() {
        for (JobRecord jobRecord : this.mJobRecords.values()) {
            if (jobRecord.mJobService != null) {
                jobRecord.mJobService.onLowMemory();
            }
        }
    }

    public void onTrimMemory(int i) {
        for (JobRecord jobRecord : this.mJobRecords.values()) {
            if (jobRecord.mJobService != null) {
                jobRecord.mJobService.onTrimMemory(i);
            }
        }
    }

    JobService getJobService(int i) {
        synchronized (this.mJobRecords) {
            JobRecord jobRecord = this.mJobRecords.get(Integer.valueOf(i));
            if (jobRecord != null && jobRecord.mJobService != null) {
                return jobRecord.mJobService;
            }
            try {
                JobRecord jobRecordQueryJobRecord = BlackBoxCore.getBJobManager().queryJobRecord(BActivityThread.getAppProcessName(), i);
                jobRecordQueryJobRecord.mJobService = BActivityThread.currentActivityThread().createJobService(jobRecordQueryJobRecord.mServiceInfo);
                if (jobRecordQueryJobRecord.mJobService == null) {
                    return null;
                }
                this.mJobRecords.put(Integer.valueOf(i), jobRecordQueryJobRecord);
                return jobRecordQueryJobRecord.mJobService;
            } catch (Throwable th) {
                th.printStackTrace();
                return null;
            }
        }
    }
}
