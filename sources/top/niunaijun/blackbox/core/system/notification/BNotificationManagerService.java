package top.niunaijun.blackbox.core.system.notification;

import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationChannelGroup;
import android.app.NotificationManager;
import android.os.Binder;
import android.os.RemoteException;
import black.android.app.BRNotificationChannel;
import black.android.app.BRNotificationChannelGroup;
import black.android.app.BRNotificationO;
import black.android.app.NotificationChannelContext;
import black.android.app.NotificationChannelGroupContext;
import black.android.app.NotificationOContext;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import top.niunaijun.blackbox.BlackBoxCore;
import top.niunaijun.blackbox.core.system.BProcessManagerService;
import top.niunaijun.blackbox.core.system.ISystemService;
import top.niunaijun.blackbox.core.system.ProcessRecord;
import top.niunaijun.blackbox.utils.compat.BuildCompat;

/* JADX INFO: loaded from: classes2.dex */
public class BNotificationManagerService extends IBNotificationManagerService.Stub implements ISystemService {
    public static final String CHANNEL_BLACK = "@black-";
    public static final String GROUP_BLACK = "@black-group-";
    private static final BNotificationManagerService sService = new BNotificationManagerService();
    private NotificationChannelManager mNotificationChannelManager;
    private final Map<String, NotificationRecord> mNotificationRecords = new HashMap();
    private final NotificationManager mRealNotificationManager = (NotificationManager) BlackBoxCore.getContext().getSystemService("notification");

    public static BNotificationManagerService get() {
        return sService;
    }

    @Override // top.niunaijun.blackbox.core.system.ISystemService
    public void systemReady() {
        this.mNotificationChannelManager = NotificationChannelManager.get();
    }

    private NotificationRecord getNotificationRecord(String str, int i) {
        NotificationRecord notificationRecord;
        String str2 = str + "-" + i;
        synchronized (this.mNotificationRecords) {
            notificationRecord = this.mNotificationRecords.get(str2);
            if (notificationRecord == null) {
                notificationRecord = new NotificationRecord();
                this.mNotificationRecords.put(str2, notificationRecord);
            }
        }
        return notificationRecord;
    }

    private void removeNotificationRecord(String str, int i) {
        String str2 = str + "-" + i;
        synchronized (this.mNotificationRecords) {
            this.mNotificationRecords.remove(str2);
        }
    }

    @Override // top.niunaijun.blackbox.core.system.notification.IBNotificationManagerService
    public NotificationChannel getNotificationChannel(String str, int i) throws RemoteException {
        NotificationChannel notificationChannel;
        ProcessRecord processRecordFindProcessByPid = BProcessManagerService.get().findProcessByPid(getCallingPid());
        if (processRecordFindProcessByPid == null) {
            return null;
        }
        NotificationRecord notificationRecord = getNotificationRecord(processRecordFindProcessByPid.getPackageName(), i);
        synchronized (notificationRecord.mNotificationChannels) {
            notificationChannel = notificationRecord.mNotificationChannels.get(str);
        }
        return notificationChannel;
    }

    @Override // top.niunaijun.blackbox.core.system.notification.IBNotificationManagerService
    public List<NotificationChannel> getNotificationChannels(String str, int i) throws RemoteException {
        ArrayList arrayList;
        NotificationRecord notificationRecord = getNotificationRecord(str, i);
        synchronized (notificationRecord.mNotificationChannels) {
            arrayList = new ArrayList(notificationRecord.mNotificationChannels.values());
        }
        return arrayList;
    }

    @Override // top.niunaijun.blackbox.core.system.notification.IBNotificationManagerService
    public List<NotificationChannelGroup> getNotificationChannelGroups(String str, int i) throws RemoteException {
        ArrayList arrayList;
        NotificationRecord notificationRecord = getNotificationRecord(str, i);
        synchronized (notificationRecord.mNotificationChannelGroups) {
            arrayList = new ArrayList(notificationRecord.mNotificationChannelGroups.values());
        }
        return arrayList;
    }

    @Override // top.niunaijun.blackbox.core.system.notification.IBNotificationManagerService
    public void createNotificationChannel(NotificationChannel notificationChannel, int i) {
        ProcessRecord processRecordFindProcessByPid = BProcessManagerService.get().findProcessByPid(getCallingPid());
        if (processRecordFindProcessByPid == null) {
            return;
        }
        handleNotificationChannel(notificationChannel, i);
        this.mRealNotificationManager.createNotificationChannel(notificationChannel);
        resetNotificationChannel(notificationChannel);
        NotificationRecord notificationRecord = getNotificationRecord(processRecordFindProcessByPid.getPackageName(), i);
        synchronized (notificationRecord.mNotificationChannels) {
            notificationRecord.mNotificationChannels.put(notificationChannel.getId(), notificationChannel);
        }
    }

    @Override // top.niunaijun.blackbox.core.system.notification.IBNotificationManagerService
    public void deleteNotificationChannel(String str, int i) {
        ProcessRecord processRecordFindProcessByPid = BProcessManagerService.get().findProcessByPid(getCallingPid());
        if (processRecordFindProcessByPid == null) {
            return;
        }
        NotificationRecord notificationRecord = getNotificationRecord(processRecordFindProcessByPid.getPackageName(), i);
        synchronized (notificationRecord.mNotificationChannels) {
            NotificationChannel notificationChannelRemove = notificationRecord.mNotificationChannels.remove(str);
            if (notificationChannelRemove != null) {
                this.mRealNotificationManager.deleteNotificationChannel(getBlackChannelId(notificationChannelRemove.getId(), i));
            }
        }
    }

    @Override // top.niunaijun.blackbox.core.system.notification.IBNotificationManagerService
    public void createNotificationChannelGroup(NotificationChannelGroup notificationChannelGroup, int i) {
        ProcessRecord processRecordFindProcessByPid = BProcessManagerService.get().findProcessByPid(getCallingPid());
        if (processRecordFindProcessByPid == null) {
            return;
        }
        handleNotificationGroup(notificationChannelGroup, i);
        this.mRealNotificationManager.createNotificationChannelGroup(notificationChannelGroup);
        resetNotificationGroup(notificationChannelGroup);
        NotificationRecord notificationRecord = getNotificationRecord(processRecordFindProcessByPid.getPackageName(), i);
        synchronized (notificationRecord.mNotificationChannelGroups) {
            notificationRecord.mNotificationChannelGroups.put(notificationChannelGroup.getId(), notificationChannelGroup);
        }
    }

    @Override // top.niunaijun.blackbox.core.system.notification.IBNotificationManagerService
    public void deleteNotificationChannelGroup(String str, int i) {
        ProcessRecord processRecordFindProcessByPid = BProcessManagerService.get().findProcessByPid(getCallingPid());
        if (processRecordFindProcessByPid == null) {
            return;
        }
        NotificationRecord notificationRecord = getNotificationRecord(processRecordFindProcessByPid.getPackageName(), i);
        synchronized (notificationRecord.mNotificationChannelGroups) {
            NotificationChannelGroup notificationChannelGroupRemove = notificationRecord.mNotificationChannelGroups.remove(str);
            if (notificationChannelGroupRemove != null) {
                this.mRealNotificationManager.deleteNotificationChannelGroup(getBlackGroupId(notificationChannelGroupRemove.getId(), i));
            }
        }
    }

    @Override // top.niunaijun.blackbox.core.system.notification.IBNotificationManagerService
    public void enqueueNotificationWithTag(int i, String str, Notification notification, int i2) {
        ProcessRecord processRecordFindProcessByPid = BProcessManagerService.get().findProcessByPid(Binder.getCallingPid());
        if (processRecordFindProcessByPid == null) {
            return;
        }
        int notificationId = getNotificationId(i2, i, processRecordFindProcessByPid.getPackageName());
        if (BuildCompat.isOreo()) {
            NotificationOContext notificationOContext = BRNotificationO.get(notification);
            if (notificationOContext._check_mChannelId() != null) {
                notificationOContext._set_mChannelId(getBlackChannelId(notificationOContext.mChannelId(), i2));
            }
            if (notificationOContext._check_mGroupKey() != null) {
                notificationOContext._set_mGroupKey(getBlackGroupId(notificationOContext.mGroupKey(), i2));
            }
        }
        NotificationRecord notificationRecord = getNotificationRecord(processRecordFindProcessByPid.getPackageName(), i2);
        synchronized (notificationRecord.mIds) {
            notificationRecord.mIds.add(Integer.valueOf(notificationId));
        }
        this.mRealNotificationManager.notify(notificationId, notification);
    }

    @Override // top.niunaijun.blackbox.core.system.notification.IBNotificationManagerService
    public void cancelNotificationWithTag(int i, String str, int i2) throws RemoteException {
        ProcessRecord processRecordFindProcessByPid = BProcessManagerService.get().findProcessByPid(Binder.getCallingPid());
        if (processRecordFindProcessByPid == null) {
            return;
        }
        int notificationId = getNotificationId(i2, i, processRecordFindProcessByPid.getPackageName());
        this.mRealNotificationManager.cancel(notificationId);
        NotificationRecord notificationRecord = getNotificationRecord(processRecordFindProcessByPid.getPackageName(), i2);
        synchronized (notificationRecord.mIds) {
            notificationRecord.mIds.remove(Integer.valueOf(notificationId));
        }
    }

    private void handleNotificationChannel(NotificationChannel notificationChannel, int i) {
        NotificationChannelContext notificationChannelContext = BRNotificationChannel.get(notificationChannel);
        notificationChannelContext._set_mId(getBlackChannelId(notificationChannelContext.mId(), i));
        notificationChannel.setGroup(getBlackGroupId(notificationChannel.getGroup(), i));
    }

    private void resetNotificationChannel(NotificationChannel notificationChannel) {
        NotificationChannelContext notificationChannelContext = BRNotificationChannel.get(notificationChannel);
        notificationChannelContext._set_mId(getRealChannelId(notificationChannelContext.mId()));
    }

    private void handleNotificationGroup(NotificationChannelGroup notificationChannelGroup, int i) {
        NotificationChannelGroupContext notificationChannelGroupContext = BRNotificationChannelGroup.get(notificationChannelGroup);
        notificationChannelGroupContext._set_mId(getBlackGroupId(notificationChannelGroupContext.mId(), i));
        List<NotificationChannel> listMChannels = notificationChannelGroupContext.mChannels();
        if (listMChannels != null) {
            Iterator<NotificationChannel> it = listMChannels.iterator();
            while (it.hasNext()) {
                createNotificationChannel(it.next(), i);
            }
        }
    }

    private void resetNotificationGroup(NotificationChannelGroup notificationChannelGroup) {
        NotificationChannelGroupContext notificationChannelGroupContext = BRNotificationChannelGroup.get(notificationChannelGroup);
        notificationChannelGroupContext._set_mId(getRealGroupId(notificationChannelGroupContext.mId()));
        List<NotificationChannel> listMChannels = notificationChannelGroupContext.mChannels();
        if (listMChannels != null) {
            Iterator<NotificationChannel> it = listMChannels.iterator();
            while (it.hasNext()) {
                resetNotificationChannel(it.next());
            }
        }
    }

    public void deletePackageNotification(String str, int i) {
        NotificationRecord notificationRecord = getNotificationRecord(str, i);
        if (BuildCompat.isOreo()) {
            Iterator<NotificationChannelGroup> it = notificationRecord.mNotificationChannelGroups.values().iterator();
            while (it.hasNext()) {
                this.mRealNotificationManager.deleteNotificationChannelGroup(getBlackGroupId(it.next().getId(), i));
            }
            Iterator<NotificationChannel> it2 = notificationRecord.mNotificationChannels.values().iterator();
            while (it2.hasNext()) {
                this.mRealNotificationManager.deleteNotificationChannel(getBlackChannelId(it2.next().getId(), i));
            }
        }
        Iterator<Integer> it3 = notificationRecord.mIds.iterator();
        while (it3.hasNext()) {
            this.mRealNotificationManager.cancel(it3.next().intValue());
        }
        removeNotificationRecord(str, i);
    }

    private String getBlackChannelId(String str, int i) {
        if (str == null || str.contains(CHANNEL_BLACK)) {
            return str;
        }
        return str + CHANNEL_BLACK + i;
    }

    private String getRealChannelId(String str) {
        return (str == null || !str.contains(CHANNEL_BLACK)) ? str : str.split(CHANNEL_BLACK)[0];
    }

    private String getBlackGroupId(String str, int i) {
        if (str == null || str.contains(GROUP_BLACK)) {
            return str;
        }
        return str + GROUP_BLACK + i;
    }

    private String getRealGroupId(String str) {
        return (str == null || !str.contains(GROUP_BLACK)) ? str : str.split(GROUP_BLACK)[0];
    }

    public static int getNotificationId(int i, int i2, String str) {
        return (str + i + i2).hashCode();
    }
}
