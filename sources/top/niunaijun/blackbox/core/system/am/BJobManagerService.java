package top.niunaijun.blackbox.core.system.am;

import android.app.job.JobInfo;
import android.content.ComponentName;
import android.content.Intent;
import android.content.pm.ResolveInfo;
import android.content.pm.ServiceInfo;
import android.os.Binder;
import android.os.RemoteException;
import android.text.TextUtils;
import black.android.app.job.BRJobInfo;
import java.util.HashMap;
import java.util.Map;
import top.niunaijun.blackbox.BlackBoxCore;
import top.niunaijun.blackbox.core.system.BProcessManagerService;
import top.niunaijun.blackbox.core.system.ISystemService;
import top.niunaijun.blackbox.core.system.ProcessRecord;
import top.niunaijun.blackbox.core.system.pm.BPackageManagerService;
import top.niunaijun.blackbox.entity.JobRecord;
import top.niunaijun.blackbox.proxy.ProxyManifest;

/* JADX INFO: loaded from: classes2.dex */
public class BJobManagerService extends IBJobManagerService.Stub implements ISystemService {
    private static final BJobManagerService sService = new BJobManagerService();
    private final Map<String, JobRecord> mJobRecords = new HashMap();

    @Override // top.niunaijun.blackbox.core.system.am.IBJobManagerService
    public int cancel(String str, int i, int i2) throws RemoteException {
        return i;
    }

    @Override // top.niunaijun.blackbox.core.system.ISystemService
    public void systemReady() {
    }

    public static BJobManagerService get() {
        return sService;
    }

    @Override // top.niunaijun.blackbox.core.system.am.IBJobManagerService
    public JobInfo schedule(JobInfo jobInfo, int i) throws RemoteException {
        ComponentName service = jobInfo.getService();
        Intent intent = new Intent();
        intent.setComponent(service);
        ResolveInfo resolveInfoResolveService = BPackageManagerService.get().resolveService(intent, 128, null, i);
        if (resolveInfoResolveService == null) {
            return jobInfo;
        }
        ServiceInfo serviceInfo = resolveInfoResolveService.serviceInfo;
        ProcessRecord processRecordFindProcessRecord = BProcessManagerService.get().findProcessRecord(serviceInfo.packageName, serviceInfo.processName, i);
        if (processRecordFindProcessRecord == null && (processRecordFindProcessRecord = BProcessManagerService.get().startProcessLocked(serviceInfo.packageName, serviceInfo.processName, i, -1, Binder.getCallingPid())) == null) {
            throw new RuntimeException("Unable to create Process " + serviceInfo.processName);
        }
        return scheduleJob(processRecordFindProcessRecord, jobInfo, serviceInfo);
    }

    @Override // top.niunaijun.blackbox.core.system.am.IBJobManagerService
    public JobRecord queryJobRecord(String str, int i, int i2) throws RemoteException {
        return this.mJobRecords.get(formatKey(str, i));
    }

    public JobInfo scheduleJob(ProcessRecord processRecord, JobInfo jobInfo, ServiceInfo serviceInfo) {
        JobRecord jobRecord = new JobRecord();
        jobRecord.mJobInfo = jobInfo;
        jobRecord.mServiceInfo = serviceInfo;
        this.mJobRecords.put(formatKey(processRecord.processName, jobInfo.getId()), jobRecord);
        BRJobInfo.get(jobInfo)._set_service(new ComponentName(BlackBoxCore.getHostPkg(), ProxyManifest.getProxyJobService(processRecord.bpid)));
        return jobInfo;
    }

    @Override // top.niunaijun.blackbox.core.system.am.IBJobManagerService
    public void cancelAll(String str, int i) throws RemoteException {
        if (TextUtils.isEmpty(str)) {
            return;
        }
        for (String str2 : this.mJobRecords.keySet()) {
            if (str2.startsWith(str + "_")) {
                this.mJobRecords.get(str2);
            }
        }
    }

    private String formatKey(String str, int i) {
        return str + "_" + i;
    }
}
