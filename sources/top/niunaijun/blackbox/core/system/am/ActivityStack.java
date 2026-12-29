package top.niunaijun.blackbox.core.system.am;

import android.app.ActivityManager;
import android.content.ComponentName;
import android.content.Intent;
import android.content.pm.ActivityInfo;
import android.content.pm.ResolveInfo;
import android.content.res.Resources;
import android.content.res.TypedArray;
import android.os.Binder;
import android.os.Bundle;
import android.os.Handler;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Looper;
import android.os.Message;
import android.os.RemoteException;
import android.util.Log;
import black.android.app.BRActivityManagerNative;
import black.android.app.BRIActivityManager;
import black.com.android.internal.BRRstyleable;
import java.util.HashSet;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.LinkedList;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.UUID;
import top.niunaijun.blackbox.BlackBoxCore;
import top.niunaijun.blackbox.core.system.BProcessManagerService;
import top.niunaijun.blackbox.core.system.ProcessRecord;
import top.niunaijun.blackbox.core.system.pm.BPackageManagerService;
import top.niunaijun.blackbox.core.system.pm.PackageManagerCompat;
import top.niunaijun.blackbox.proxy.ProxyActivity;
import top.niunaijun.blackbox.proxy.ProxyManifest;
import top.niunaijun.blackbox.proxy.record.ProxyActivityRecord;
import top.niunaijun.blackbox.utils.ComponentUtils;
import top.niunaijun.blackbox.utils.Slog;

/* JADX INFO: loaded from: classes2.dex */
public class ActivityStack {
    static final /* synthetic */ boolean $assertionsDisabled = false;
    public static final int LAUNCH_TIME_OUT = 0;
    public static final String TAG = "ActivityStack";
    private final Map<Integer, TaskRecord> mTasks = new LinkedHashMap();
    private final Set<ActivityRecord> mLaunchingActivities = new HashSet();
    private final Handler mHandler = new Handler(Looper.getMainLooper()) { // from class: top.niunaijun.blackbox.core.system.am.ActivityStack.1
        @Override // android.os.Handler
        public void handleMessage(Message message) {
            ActivityRecord activityRecord;
            if (message.what == 0 && (activityRecord = (ActivityRecord) message.obj) != null) {
                ActivityStack.this.mLaunchingActivities.remove(activityRecord);
            }
        }
    };
    private final ActivityManager mAms = (ActivityManager) BlackBoxCore.getContext().getSystemService("activity");

    public boolean containsFlag(Intent intent, int i) {
        return (intent.getFlags() & i) != 0;
    }

    public int startActivitiesLocked(int i, Intent[] intentArr, String[] strArr, IBinder iBinder, Bundle bundle) {
        if (intentArr == null) {
            throw new NullPointerException("intents is null");
        }
        if (strArr == null) {
            throw new NullPointerException("resolvedTypes is null");
        }
        if (intentArr.length != strArr.length) {
            throw new IllegalArgumentException("intents are length different than resolvedTypes");
        }
        for (int i2 = 0; i2 < intentArr.length; i2++) {
            startActivityLocked(i, intentArr[i2], strArr[i2], iBinder, null, -1, 0, bundle);
        }
        return 0;
    }

    public int startActivityLocked(int i, Intent intent, String str, IBinder iBinder, String str2, int i2, int i3, Bundle bundle) {
        TaskRecord taskRecordFindTaskRecordByTaskAffinityLocked;
        IBinder iBinder2;
        TaskRecord taskRecord;
        boolean z;
        ActivityRecord activityRecord;
        boolean z2;
        IBinder iBinder3;
        ActivityRecord topActivityRecord;
        IBinder iBinder4;
        synchronized (this.mTasks) {
            synchronizeTasks();
        }
        ResolveInfo resolveInfoResolveActivity = BPackageManagerService.get().resolveActivity(intent, 1, str, i);
        if (resolveInfoResolveActivity == null || resolveInfoResolveActivity.activityInfo == null) {
            return 0;
        }
        Log.d(TAG, "startActivityLocked : " + resolveInfoResolveActivity.activityInfo);
        ActivityInfo activityInfo = resolveInfoResolveActivity.activityInfo;
        IBinder iBinder5 = iBinder;
        ActivityRecord activityRecordFindActivityRecordByToken = findActivityRecordByToken(i, iBinder5);
        if (activityRecordFindActivityRecordByToken == null) {
            iBinder5 = null;
        }
        TaskRecord taskRecord2 = activityRecordFindActivityRecordByToken != null ? activityRecordFindActivityRecordByToken.task : null;
        String taskAffinity = ComponentUtils.getTaskAffinity(activityInfo);
        boolean z3 = containsFlag(intent, 536870912) || activityInfo.launchMode == 1;
        boolean zContainsFlag = containsFlag(intent, 268435456);
        boolean zContainsFlag2 = containsFlag(intent, 67108864);
        boolean zContainsFlag3 = containsFlag(intent, 32768);
        int i4 = activityInfo.launchMode;
        if (i4 == 0 || i4 == 1 || i4 == 2) {
            taskRecordFindTaskRecordByTaskAffinityLocked = findTaskRecordByTaskAffinityLocked(i, taskAffinity);
            if (taskRecordFindTaskRecordByTaskAffinityLocked == null && !zContainsFlag) {
                taskRecordFindTaskRecordByTaskAffinityLocked = taskRecord2;
            }
        } else {
            taskRecordFindTaskRecordByTaskAffinityLocked = i4 != 3 ? null : findTaskRecordByTaskAffinityLocked(i, taskAffinity);
        }
        if (taskRecordFindTaskRecordByTaskAffinityLocked == null || taskRecordFindTaskRecordByTaskAffinityLocked.needNewTask()) {
            return startActivityInNewTaskLocked(i, intent, activityInfo, iBinder5, 0);
        }
        this.mAms.moveTaskToFront(taskRecordFindTaskRecordByTaskAffinityLocked.id, 0);
        if (!(zContainsFlag2 || z3 || zContainsFlag3) && ComponentUtils.intentFilterEquals(taskRecordFindTaskRecordByTaskAffinityLocked.rootIntent, intent) && taskRecordFindTaskRecordByTaskAffinityLocked.rootIntent.getFlags() == intent.getFlags()) {
            return 0;
        }
        ActivityRecord topActivityRecord2 = taskRecordFindTaskRecordByTaskAffinityLocked.getTopActivityRecord();
        ActivityRecord activityRecordFindActivityRecordByComponentName = findActivityRecordByComponentName(i, ComponentUtils.toComponentName(activityInfo));
        if (zContainsFlag2 && activityRecordFindActivityRecordByComponentName != null) {
            synchronized (activityRecordFindActivityRecordByComponentName.task.activities) {
                int size = activityRecordFindActivityRecordByComponentName.task.activities.size() - 1;
                while (true) {
                    if (size < 0) {
                        iBinder2 = iBinder5;
                        taskRecord = taskRecord2;
                        z = zContainsFlag;
                    } else {
                        ActivityRecord activityRecord2 = activityRecordFindActivityRecordByComponentName.task.activities.get(size);
                        if (activityRecord2 != activityRecordFindActivityRecordByComponentName) {
                            activityRecord2.finished = true;
                            Log.d(TAG, "makerFinish: " + activityRecord2.component.toString());
                            size += -1;
                            taskRecord2 = taskRecord2;
                            iBinder5 = iBinder5;
                            zContainsFlag = zContainsFlag;
                        } else {
                            iBinder2 = iBinder5;
                            taskRecord = taskRecord2;
                            z = zContainsFlag;
                            if (z3) {
                                activityRecord = activityRecordFindActivityRecordByComponentName;
                                break;
                            }
                            activityRecordFindActivityRecordByComponentName.finished = true;
                        }
                    }
                    activityRecord = null;
                    break;
                }
            }
        } else {
            iBinder2 = iBinder5;
            taskRecord = taskRecord2;
            z = zContainsFlag;
            activityRecord = null;
        }
        if (!z3 || zContainsFlag2) {
            z2 = false;
        } else if (ComponentUtils.intentFilterEquals(topActivityRecord2.intent, intent)) {
            activityRecord = topActivityRecord2;
            z2 = false;
        } else {
            synchronized (this.mLaunchingActivities) {
                z2 = false;
                for (ActivityRecord activityRecord3 : this.mLaunchingActivities) {
                    if (!activityRecord3.finished && activityRecord3.component.equals(intent.getComponent())) {
                        z2 = true;
                    }
                }
            }
        }
        if (activityInfo.launchMode == 2 && !zContainsFlag2) {
            if (ComponentUtils.intentFilterEquals(topActivityRecord2.intent, intent)) {
                activityRecord = topActivityRecord2;
            } else {
                ActivityRecord activityRecordFindActivityRecordByComponentName2 = findActivityRecordByComponentName(i, ComponentUtils.toComponentName(activityInfo));
                if (activityRecordFindActivityRecordByComponentName2 != null) {
                    synchronized (taskRecordFindTaskRecordByTaskAffinityLocked.activities) {
                        boolean z4 = true;
                        int size2 = taskRecordFindTaskRecordByTaskAffinityLocked.activities.size() - 1;
                        while (size2 >= 0) {
                            ActivityRecord activityRecord4 = taskRecordFindTaskRecordByTaskAffinityLocked.activities.get(size2);
                            if (activityRecord4 == activityRecordFindActivityRecordByComponentName2) {
                                break;
                            }
                            activityRecord4.finished = z4;
                            size2--;
                            z4 = true;
                        }
                    }
                    activityRecord = activityRecordFindActivityRecordByComponentName2;
                }
            }
        }
        ActivityRecord activityRecord5 = activityInfo.launchMode == 3 ? topActivityRecord2 : activityRecord;
        if (zContainsFlag3 && z) {
            Iterator<ActivityRecord> it = taskRecordFindTaskRecordByTaskAffinityLocked.activities.iterator();
            while (it.hasNext()) {
                it.next().finished = true;
            }
        }
        finishAllActivity(i);
        if (activityRecord5 != null) {
            deliverNewIntentLocked(activityRecord5, intent);
            return 0;
        }
        if (z2) {
            return 0;
        }
        if (iBinder2 == null) {
            ActivityRecord topActivityRecord3 = taskRecordFindTaskRecordByTaskAffinityLocked.getTopActivityRecord();
            iBinder4 = topActivityRecord3 != null ? topActivityRecord3.token : iBinder2;
        } else {
            if (taskRecord == null || (topActivityRecord = taskRecord.getTopActivityRecord()) == null) {
                iBinder3 = iBinder2;
            } else {
                iBinder4 = topActivityRecord.token;
            }
            return startActivityInSourceTask(intent, str, iBinder3, str2, i2, i3, bundle, i, topActivityRecord2, activityInfo, 0);
        }
        iBinder3 = iBinder4;
        return startActivityInSourceTask(intent, str, iBinder3, str2, i2, i3, bundle, i, topActivityRecord2, activityInfo, 0);
    }

    private void deliverNewIntentLocked(ActivityRecord activityRecord, Intent intent) {
        try {
            activityRecord.processRecord.bActivityThread.handleNewIntent(activityRecord.token, intent);
        } catch (RemoteException e) {
            e.printStackTrace();
        }
    }

    private Intent startActivityProcess(int i, Intent intent, ActivityInfo activityInfo, ActivityRecord activityRecord) {
        ProxyActivityRecord proxyActivityRecord = new ProxyActivityRecord(i, activityInfo, intent, activityRecord);
        ProcessRecord processRecordStartProcessLocked = BProcessManagerService.get().startProcessLocked(activityInfo.packageName, activityInfo.processName, i, -1, Binder.getCallingPid());
        if (processRecordStartProcessLocked == null) {
            throw new RuntimeException("Unable to create process, name:" + activityInfo.name);
        }
        return getStartStubActivityIntentInner(intent, processRecordStartProcessLocked.bpid, i, proxyActivityRecord, activityInfo);
    }

    private int startActivityInNewTaskLocked(int i, Intent intent, ActivityInfo activityInfo, IBinder iBinder, int i2) {
        Intent intentStartActivityProcess = startActivityProcess(i, intent, activityInfo, newActivityRecord(intent, activityInfo, iBinder, i));
        intentStartActivityProcess.addFlags(134217728);
        intentStartActivityProcess.addFlags(524288);
        intentStartActivityProcess.addFlags(268435456);
        intentStartActivityProcess.addFlags(i2);
        BlackBoxCore.getContext().startActivity(intentStartActivityProcess);
        return 0;
    }

    private int startActivityInSourceTask(Intent intent, String str, IBinder iBinder, String str2, int i, int i2, Bundle bundle, int i3, ActivityRecord activityRecord, ActivityInfo activityInfo, int i4) {
        Intent intentStartActivityProcess = startActivityProcess(i3, intent, activityInfo, newActivityRecord(intent, activityInfo, iBinder, i3));
        intentStartActivityProcess.setAction(UUID.randomUUID().toString());
        intentStartActivityProcess.addFlags(i4);
        if (iBinder == null) {
            intentStartActivityProcess.addFlags(268435456);
        }
        return realStartActivityLocked(activityRecord.processRecord.appThread, intentStartActivityProcess, str, iBinder, str2, i, i2, bundle);
    }

    private int realStartActivityLocked(IInterface iInterface, Intent intent, String str, IBinder iBinder, String str2, int i, int i2, Bundle bundle) {
        try {
            BRIActivityManager.get(BRActivityManagerNative.get().getDefault()).startActivity(iInterface, BlackBoxCore.getHostPkg(), intent, str, iBinder, str2, i, i2 & (-3) & (-9) & (-5), null, bundle);
            return 0;
        } catch (Throwable th) {
            th.printStackTrace();
            return 0;
        }
    }

    private ActivityRecord getTopActivityRecord() {
        synchronized (this.mTasks) {
            synchronizeTasks();
        }
        LinkedList linkedList = new LinkedList(this.mTasks.values());
        if (linkedList.isEmpty()) {
            return null;
        }
        return ((TaskRecord) linkedList.get(linkedList.size() - 1)).getTopActivityRecord();
    }

    /* JADX WARN: Code duplicated, block: B:17:0x0091 A[PHI: r0
      0x0091: PHI (r0v2 android.content.res.TypedArray) = (r0v1 android.content.res.TypedArray), (r0v3 android.content.res.TypedArray) binds: [B:16:0x008f, B:12:0x0078] A[DONT_GENERATE, DONT_INLINE]] */
    private Intent getStartStubActivityIntentInner(Intent intent, int i, int i2, ProxyActivityRecord proxyActivityRecord, ActivityInfo activityInfo) {
        int i3;
        Intent intent2 = new Intent();
        TypedArray typedArrayObtainStyledAttributes = null;
        try {
            Resources resources = PackageManagerCompat.getResources(BlackBoxCore.getContext(), activityInfo.applicationInfo);
            if (activityInfo.theme != 0) {
                i3 = activityInfo.theme;
            } else {
                i3 = activityInfo.applicationInfo.theme;
            }
            typedArrayObtainStyledAttributes = resources.newTheme().obtainStyledAttributes(i3, BRRstyleable.get().Window());
            boolean z = typedArrayObtainStyledAttributes.getBoolean(BRRstyleable.get().Window_windowIsTranslucent().intValue(), false);
            if (z) {
                intent2.setComponent(new ComponentName(BlackBoxCore.getHostPkg(), ProxyManifest.TransparentProxyActivity(i)));
            } else {
                intent2.setComponent(new ComponentName(BlackBoxCore.getHostPkg(), ProxyManifest.getProxyActivity(i)));
            }
            Slog.d(TAG, activityInfo + ", windowIsTranslucent: " + z);
            if (typedArrayObtainStyledAttributes != null) {
                typedArrayObtainStyledAttributes.recycle();
            }
        } catch (Throwable th) {
            try {
                th.printStackTrace();
                intent2.setComponent(new ComponentName(BlackBoxCore.getHostPkg(), ProxyManifest.getProxyActivity(i)));
                if (typedArrayObtainStyledAttributes != null) {
                    typedArrayObtainStyledAttributes.recycle();
                }
            } catch (Throwable th2) {
                if (typedArrayObtainStyledAttributes != null) {
                    typedArrayObtainStyledAttributes.recycle();
                }
                throw th2;
            }
        }
        ProxyActivityRecord.saveStub(intent2, intent, proxyActivityRecord.mActivityInfo, proxyActivityRecord.mActivityRecord, proxyActivityRecord.mUserId);
        return intent2;
    }

    private void finishAllActivity(int i) {
        Iterator<TaskRecord> it = this.mTasks.values().iterator();
        while (it.hasNext()) {
            for (ActivityRecord activityRecord : it.next().activities) {
                if (activityRecord.userId == i && activityRecord.finished) {
                    try {
                        activityRecord.processRecord.bActivityThread.finishActivity(activityRecord.token);
                    } catch (RemoteException unused) {
                    }
                }
            }
        }
    }

    ActivityRecord newActivityRecord(Intent intent, ActivityInfo activityInfo, IBinder iBinder, int i) {
        ActivityRecord activityRecordCreate = ActivityRecord.create(intent, activityInfo, iBinder, i);
        synchronized (this.mLaunchingActivities) {
            this.mLaunchingActivities.add(activityRecordCreate);
            this.mHandler.sendMessageDelayed(Message.obtain(this.mHandler, 0, activityRecordCreate), 2000L);
        }
        return activityRecordCreate;
    }

    private ActivityRecord findActivityRecordByComponentName(int i, ComponentName componentName) {
        ActivityRecord activityRecord = null;
        for (TaskRecord taskRecord : this.mTasks.values()) {
            if (i == taskRecord.userId) {
                for (ActivityRecord activityRecord2 : taskRecord.activities) {
                    if (activityRecord2.component.equals(componentName)) {
                        activityRecord = activityRecord2;
                        break;
                    }
                }
            }
        }
        return activityRecord;
    }

    private ActivityRecord findActivityRecordByToken(int i, IBinder iBinder) {
        ActivityRecord activityRecord = null;
        if (iBinder != null) {
            for (TaskRecord taskRecord : this.mTasks.values()) {
                if (i == taskRecord.userId) {
                    for (ActivityRecord activityRecord2 : taskRecord.activities) {
                        if (activityRecord2.token == iBinder) {
                            activityRecord = activityRecord2;
                            break;
                        }
                    }
                }
            }
        }
        return activityRecord;
    }

    private TaskRecord findTaskRecordByTaskAffinityLocked(int i, String str) {
        synchronized (this.mTasks) {
            Iterator<TaskRecord> it = this.mTasks.values().iterator();
            while (true) {
                if (!it.hasNext()) {
                    return null;
                }
                TaskRecord next = it.next();
                if (i == next.userId && next.taskAffinity.equals(str)) {
                    return next;
                }
            }
        }
    }

    private TaskRecord findTaskRecordByTokenLocked(int i, IBinder iBinder) {
        synchronized (this.mTasks) {
            Iterator<TaskRecord> it = this.mTasks.values().iterator();
            while (true) {
                if (!it.hasNext()) {
                    return null;
                }
                TaskRecord next = it.next();
                if (i == next.userId) {
                    Iterator<ActivityRecord> it2 = next.activities.iterator();
                    while (it2.hasNext()) {
                        if (it2.next().token == iBinder) {
                            return next;
                        }
                    }
                }
            }
        }
    }

    public void onActivityCreated(ProcessRecord processRecord, int i, IBinder iBinder, ActivityRecord activityRecord) {
        synchronized (this.mLaunchingActivities) {
            this.mLaunchingActivities.remove(activityRecord);
            this.mHandler.removeMessages(0, activityRecord);
        }
        synchronized (this.mTasks) {
            synchronizeTasks();
            TaskRecord taskRecord = this.mTasks.get(Integer.valueOf(i));
            if (taskRecord == null) {
                taskRecord = new TaskRecord(i, activityRecord.userId, ComponentUtils.getTaskAffinity(activityRecord.info));
                taskRecord.rootIntent = activityRecord.intent;
                this.mTasks.put(Integer.valueOf(i), taskRecord);
            }
            activityRecord.token = iBinder;
            activityRecord.processRecord = processRecord;
            activityRecord.task = taskRecord;
            taskRecord.addTopActivity(activityRecord);
            Log.d(TAG, "onActivityCreated : " + activityRecord.component.toString());
        }
    }

    public void onActivityResumed(int i, IBinder iBinder) {
        synchronized (this.mTasks) {
            synchronizeTasks();
            ActivityRecord activityRecordFindActivityRecordByToken = findActivityRecordByToken(i, iBinder);
            if (activityRecordFindActivityRecordByToken == null) {
                return;
            }
            Log.d(TAG, "onActivityResumed : " + activityRecordFindActivityRecordByToken.component.toString());
            activityRecordFindActivityRecordByToken.task.removeActivity(activityRecordFindActivityRecordByToken);
            activityRecordFindActivityRecordByToken.task.addTopActivity(activityRecordFindActivityRecordByToken);
        }
    }

    public void onActivityDestroyed(int i, IBinder iBinder) {
        synchronized (this.mTasks) {
            synchronizeTasks();
            ActivityRecord activityRecordFindActivityRecordByToken = findActivityRecordByToken(i, iBinder);
            if (activityRecordFindActivityRecordByToken == null) {
                return;
            }
            activityRecordFindActivityRecordByToken.finished = true;
            Log.d(TAG, "onActivityDestroyed : " + activityRecordFindActivityRecordByToken.component.toString());
            activityRecordFindActivityRecordByToken.task.removeActivity(activityRecordFindActivityRecordByToken);
        }
    }

    public void onFinishActivity(int i, IBinder iBinder) {
        synchronized (this.mTasks) {
            synchronizeTasks();
            ActivityRecord activityRecordFindActivityRecordByToken = findActivityRecordByToken(i, iBinder);
            if (activityRecordFindActivityRecordByToken == null) {
                return;
            }
            activityRecordFindActivityRecordByToken.finished = true;
            Log.d(TAG, "onFinishActivity : " + activityRecordFindActivityRecordByToken.component.toString());
        }
    }

    public String getCallingPackage(IBinder iBinder, int i) {
        ActivityRecord activityRecordFindActivityRecordByToken;
        synchronized (this.mTasks) {
            synchronizeTasks();
            ActivityRecord activityRecordFindActivityRecordByToken2 = findActivityRecordByToken(i, iBinder);
            if (activityRecordFindActivityRecordByToken2 != null && (activityRecordFindActivityRecordByToken = findActivityRecordByToken(i, activityRecordFindActivityRecordByToken2.resultTo)) != null) {
                return activityRecordFindActivityRecordByToken.info.packageName;
            }
            return BlackBoxCore.getHostPkg();
        }
    }

    public ComponentName getCallingActivity(IBinder iBinder, int i) {
        ActivityRecord activityRecordFindActivityRecordByToken;
        synchronized (this.mTasks) {
            synchronizeTasks();
            ActivityRecord activityRecordFindActivityRecordByToken2 = findActivityRecordByToken(i, iBinder);
            if (activityRecordFindActivityRecordByToken2 != null && (activityRecordFindActivityRecordByToken = findActivityRecordByToken(i, activityRecordFindActivityRecordByToken2.resultTo)) != null) {
                return activityRecordFindActivityRecordByToken.component;
            }
            return new ComponentName(BlackBoxCore.getHostPkg(), ProxyActivity.P0.class.getName());
        }
    }

    private void synchronizeTasks() {
        List<ActivityManager.RecentTaskInfo> recentTasks = this.mAms.getRecentTasks(100, 0);
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        for (int size = recentTasks.size() - 1; size >= 0; size--) {
            ActivityManager.RecentTaskInfo recentTaskInfo = recentTasks.get(size);
            TaskRecord taskRecord = this.mTasks.get(Integer.valueOf(recentTaskInfo.id));
            if (taskRecord != null) {
                linkedHashMap.put(Integer.valueOf(recentTaskInfo.id), taskRecord);
            }
        }
        this.mTasks.clear();
        this.mTasks.putAll(linkedHashMap);
    }
}
