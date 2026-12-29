package top.niunaijun.blackbox.core.system.accounts;

import android.accounts.Account;
import android.accounts.AuthenticatorDescription;
import android.accounts.IAccountAuthenticator;
import android.accounts.IAccountAuthenticatorResponse;
import android.accounts.IAccountManagerResponse;
import android.content.ClipData;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.ServiceConnection;
import android.content.pm.ResolveInfo;
import android.content.pm.ServiceInfo;
import android.content.res.Resources;
import android.content.res.TypedArray;
import android.content.res.XmlResourceParser;
import android.os.Binder;
import android.os.Bundle;
import android.os.Handler;
import android.os.IBinder;
import android.os.Looper;
import android.os.Parcel;
import android.os.Parcelable;
import android.os.RemoteException;
import android.os.SystemClock;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.util.Log;
import android.util.Xml;
import androidx.core.util.AtomicFile;
import androidx.core.util.Preconditions;
import black.com.android.internal.BRRstyleable;
import black.com.android.internal.RstyleableStatic;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashMap;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.LinkedList;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import top.niunaijun.blackbox.BlackBoxCore;
import top.niunaijun.blackbox.core.env.BEnvironment;
import top.niunaijun.blackbox.core.system.BProcessManagerService;
import top.niunaijun.blackbox.core.system.ISystemService;
import top.niunaijun.blackbox.core.system.ProcessRecord;
import top.niunaijun.blackbox.core.system.pm.BPackageManagerService;
import top.niunaijun.blackbox.core.system.pm.PackageMonitor;
import top.niunaijun.blackbox.utils.ArrayUtils;
import top.niunaijun.blackbox.utils.CloseUtils;
import top.niunaijun.blackbox.utils.FileUtils;
import top.niunaijun.blackbox.utils.Slog;
import top.niunaijun.blackbox.utils.compat.AccountManagerCompat;

/* JADX INFO: loaded from: classes2.dex */
public class BAccountManagerService extends IBAccountManagerService.Stub implements ISystemService, PackageMonitor {
    private static final int MESSAGE_COPY_SHARED_ACCOUNT = 4;
    private static final int MESSAGE_TIMED_OUT = 3;
    private static final String TAG = "AccountManagerService";
    private static BAccountManagerService sService = new BAccountManagerService();
    private static final Account[] EMPTY_ACCOUNT_ARRAY = new Account[0];
    private final Map<Integer, BUserAccounts> mUserAccountsMap = new HashMap();
    private final AuthenticatorCache mAuthenticatorCache = new AuthenticatorCache();
    private final LinkedList<TokenCache> mTokenCaches = new LinkedList<>();
    private final LinkedHashMap<String, Session> mSessions = new LinkedHashMap<>();
    private final Handler mHandler = new Handler(Looper.getMainLooper());
    private final Context mContext = BlackBoxCore.getContext();
    private final BPackageManagerService mPms = BPackageManagerService.get();

    @Override // top.niunaijun.blackbox.core.system.accounts.IBAccountManagerService
    public void addAccountAsUser(IAccountManagerResponse iAccountManagerResponse, String str, String str2, String[] strArr, boolean z, Bundle bundle, int i) throws RemoteException {
    }

    @Override // top.niunaijun.blackbox.core.system.accounts.IBAccountManagerService
    public void confirmCredentialsAsUser(IAccountManagerResponse iAccountManagerResponse, Account account, Bundle bundle, boolean z, int i) throws RemoteException {
    }

    @Override // top.niunaijun.blackbox.core.system.accounts.IBAccountManagerService
    public void registerAccountListener(String[] strArr, String str, int i) throws RemoteException {
    }

    @Override // top.niunaijun.blackbox.core.system.accounts.IBAccountManagerService
    public void unregisterAccountListener(String[] strArr, String str, int i) throws RemoteException {
    }

    @Override // top.niunaijun.blackbox.core.system.accounts.IBAccountManagerService
    public void updateAppPermission(Account account, String str, int i, boolean z) throws RemoteException {
    }

    public static BAccountManagerService get() {
        return sService;
    }

    @Override // top.niunaijun.blackbox.core.system.ISystemService
    public void systemReady() throws Throwable {
        loadAccounts();
        loadAuthenticatorCache(null);
        this.mPms.addPackageMonitor(this);
    }

    @Override // top.niunaijun.blackbox.core.system.pm.PackageMonitor
    public void onPackageUninstalled(String str, boolean z, int i) {
        loadAuthenticatorCache(null);
    }

    @Override // top.niunaijun.blackbox.core.system.pm.PackageMonitor
    public void onPackageInstalled(String str, int i) {
        loadAuthenticatorCache(null);
    }

    private void loadAccounts() throws Throwable {
        Throwable th;
        FileInputStream fileInputStream;
        Exception e;
        Parcel parcelObtain = Parcel.obtain();
        try {
            try {
                if (!BEnvironment.getAccountsConf().exists()) {
                    parcelObtain.recycle();
                    CloseUtils.close(null);
                    return;
                }
                fileInputStream = new FileInputStream(BEnvironment.getAccountsConf());
                try {
                    byte[] byteArray = FileUtils.toByteArray(fileInputStream);
                    parcelObtain.unmarshall(byteArray, 0, byteArray.length);
                    parcelObtain.setDataPosition(0);
                    HashMap hashMap = parcelObtain.readHashMap(BUserAccounts.class.getClassLoader());
                    if (hashMap == null) {
                        parcelObtain.recycle();
                        CloseUtils.close(fileInputStream);
                        return;
                    }
                    synchronized (this.mUserAccountsMap) {
                        try {
                            this.mUserAccountsMap.clear();
                            for (Integer num : hashMap.keySet()) {
                                this.mUserAccountsMap.put(num, (BUserAccounts) hashMap.get(num));
                            }
                        } catch (Throwable th2) {
                            throw th2;
                        }
                    }
                    parcelObtain.recycle();
                    CloseUtils.close(fileInputStream);
                    return;
                } catch (Exception e2) {
                    e = e2;
                }
            } catch (Throwable th3) {
                th = th3;
                parcelObtain.recycle();
                CloseUtils.close(null);
                throw th;
            }
        } catch (Exception e3) {
            fileInputStream = null;
            e = e3;
        } catch (Throwable th4) {
            th = th4;
            parcelObtain.recycle();
            CloseUtils.close(null);
            throw th;
        }
        e.printStackTrace();
        parcelObtain.recycle();
        CloseUtils.close(fileInputStream);
    }

    private void saveAllAccounts() {
        synchronized (this.mUserAccountsMap) {
            Parcel parcelObtain = Parcel.obtain();
            AtomicFile atomicFile = new AtomicFile(BEnvironment.getAccountsConf());
            FileOutputStream fileOutputStreamStartWrite = null;
            try {
                parcelObtain.writeMap(this.mUserAccountsMap);
                try {
                    try {
                        fileOutputStreamStartWrite = atomicFile.startWrite();
                        FileUtils.writeParcelToOutput(parcelObtain, fileOutputStreamStartWrite);
                        atomicFile.finishWrite(fileOutputStreamStartWrite);
                        CloseUtils.close(fileOutputStreamStartWrite);
                    } catch (Throwable th) {
                        CloseUtils.close(fileOutputStreamStartWrite);
                        throw th;
                    }
                } catch (IOException e) {
                    e.printStackTrace();
                    atomicFile.failWrite(fileOutputStreamStartWrite);
                    CloseUtils.close(fileOutputStreamStartWrite);
                }
                parcelObtain.recycle();
            } catch (Throwable th2) {
                parcelObtain.recycle();
                throw th2;
            }
        }
    }

    @Override // top.niunaijun.blackbox.core.system.accounts.IBAccountManagerService
    public String getPassword(Account account, int i) throws RemoteException {
        if (Log.isLoggable(TAG, 2)) {
            Log.v(TAG, "getPassword: " + account + ", caller's uid " + Binder.getCallingUid() + ", pid " + Binder.getCallingPid());
        }
        if (account == null) {
            throw new IllegalArgumentException("account is null");
        }
        return readPasswordInternal(getUserAccounts(i), account);
    }

    @Override // top.niunaijun.blackbox.core.system.accounts.IBAccountManagerService
    public String getUserData(Account account, String str, int i) throws RemoteException {
        if (Log.isLoggable(TAG, 2)) {
            Log.v(TAG, String.format("getUserData( account: %s, key: %s, callerUid: %s, pid: %s", account, str, Integer.valueOf(Binder.getCallingUid()), Integer.valueOf(Binder.getCallingPid())));
        }
        Objects.requireNonNull(account, "account cannot be null");
        Objects.requireNonNull(str, "key cannot be null");
        return readUserDataInternal(getUserAccounts(i), account, str);
    }

    @Override // top.niunaijun.blackbox.core.system.accounts.IBAccountManagerService
    public AuthenticatorDescription[] getAuthenticatorTypes(int i) throws RemoteException {
        BUserAccounts userAccounts = getUserAccounts(i);
        ArrayList arrayList = new ArrayList();
        synchronized (userAccounts.lock) {
            Iterator<BAccount> it = userAccounts.accounts.iterator();
            while (it.hasNext()) {
                AuthenticatorInfo authenticatorInfo = this.mAuthenticatorCache.authenticators.get(it.next().account.type);
                if (authenticatorInfo != null) {
                    arrayList.add(authenticatorInfo.desc);
                }
            }
        }
        return (AuthenticatorDescription[]) arrayList.toArray(new AuthenticatorDescription[0]);
    }

    @Override // top.niunaijun.blackbox.core.system.accounts.IBAccountManagerService
    public Account[] getAccountsForPackage(String str, int i, int i2) throws RemoteException {
        BUserAccounts userAccounts = getUserAccounts(i2);
        ArrayList arrayList = new ArrayList();
        synchronized (userAccounts.lock) {
            for (BAccount bAccount : userAccounts.accounts) {
                Integer num = bAccount.visibility.get(str);
                if (num != null && num.intValue() == 1) {
                    arrayList.add(bAccount.account);
                }
            }
        }
        return (Account[]) arrayList.toArray(new Account[0]);
    }

    @Override // top.niunaijun.blackbox.core.system.accounts.IBAccountManagerService
    public Account[] getAccountsByTypeForPackage(String str, String str2, int i) throws RemoteException {
        Integer num;
        BUserAccounts userAccounts = getUserAccounts(i);
        ArrayList arrayList = new ArrayList();
        synchronized (userAccounts.lock) {
            for (BAccount bAccount : userAccounts.accounts) {
                if (bAccount.account.type.equals(str) && (num = bAccount.visibility.get(str2)) != null && num.intValue() == 1) {
                    arrayList.add(bAccount.account);
                }
            }
        }
        return (Account[]) arrayList.toArray(new Account[0]);
    }

    @Override // top.niunaijun.blackbox.core.system.accounts.IBAccountManagerService
    public Account[] getAccountsAsUser(String str, int i) throws RemoteException {
        BUserAccounts userAccounts = getUserAccounts(i);
        ArrayList arrayList = new ArrayList();
        synchronized (userAccounts.lock) {
            for (BAccount bAccount : userAccounts.accounts) {
                if (bAccount.account.type.equals(str)) {
                    arrayList.add(bAccount.account);
                }
            }
        }
        return (Account[]) arrayList.toArray(new Account[0]);
    }

    @Override // top.niunaijun.blackbox.core.system.accounts.IBAccountManagerService
    public void getAccountByTypeAndFeatures(final IAccountManagerResponse iAccountManagerResponse, String str, String[] strArr, final int i) throws RemoteException {
        if (iAccountManagerResponse == null) {
            throw new IllegalArgumentException("response is null");
        }
        if (str == null) {
            throw new IllegalArgumentException("accountType is null");
        }
        final String callingPackageName = getCallingPackageName();
        BUserAccounts userAccounts = getUserAccounts(i);
        if (ArrayUtils.isEmpty(strArr)) {
            handleGetAccountsResult(iAccountManagerResponse, getAccountsFromCache(userAccounts, str, callingPackageName, true), callingPackageName, i);
        } else {
            new GetAccountsByTypeAndFeatureSession(userAccounts, new IAccountManagerResponse.Stub() { // from class: top.niunaijun.blackbox.core.system.accounts.BAccountManagerService.1
                @Override // android.accounts.IAccountManagerResponse
                public void onError(int i2, String str2) throws RemoteException {
                }

                @Override // android.accounts.IAccountManagerResponse
                public void onResult(Bundle bundle) throws RemoteException {
                    Parcelable[] parcelableArray = bundle.getParcelableArray("accounts");
                    Account[] accountArr = new Account[parcelableArray.length];
                    for (int i2 = 0; i2 < parcelableArray.length; i2++) {
                        accountArr[i2] = (Account) parcelableArray[i2];
                    }
                    BAccountManagerService.this.handleGetAccountsResult(iAccountManagerResponse, accountArr, callingPackageName, i);
                }
            }, str, strArr, i, callingPackageName, true).bind();
        }
    }

    @Override // top.niunaijun.blackbox.core.system.accounts.IBAccountManagerService
    public void getAccountsByFeatures(IAccountManagerResponse iAccountManagerResponse, String str, String[] strArr, int i) throws RemoteException {
        if (iAccountManagerResponse == null) {
            throw new IllegalArgumentException("response is null");
        }
        if (str == null) {
            throw new IllegalArgumentException("accountType is null");
        }
        String callingPackageName = getCallingPackageName();
        BUserAccounts userAccounts = getUserAccounts(i);
        if (strArr == null || strArr.length == 0) {
            Account[] accountsFromCache = getAccountsFromCache(userAccounts, str, callingPackageName, false);
            Bundle bundle = new Bundle();
            bundle.putParcelableArray("accounts", accountsFromCache);
            onResult(iAccountManagerResponse, bundle);
            return;
        }
        new GetAccountsByTypeAndFeatureSession(userAccounts, iAccountManagerResponse, str, strArr, i, callingPackageName, false).bind();
    }

    @Override // top.niunaijun.blackbox.core.system.accounts.IBAccountManagerService
    public boolean addAccountExplicitly(Account account, String str, Bundle bundle, int i) throws RemoteException {
        return addAccountExplicitlyWithVisibility(account, str, bundle, null, i);
    }

    @Override // top.niunaijun.blackbox.core.system.accounts.IBAccountManagerService
    public void removeAccountAsUser(IAccountManagerResponse iAccountManagerResponse, Account account, boolean z, int i) throws RemoteException {
        Preconditions.checkArgument(account != null, "account cannot be null");
        Preconditions.checkArgument(iAccountManagerResponse != null, "response cannot be null");
        new RemoveAccountSession(getUserAccounts(i), iAccountManagerResponse, account, z).bind();
    }

    @Override // top.niunaijun.blackbox.core.system.accounts.IBAccountManagerService
    public boolean removeAccountExplicitly(Account account, int i) throws RemoteException {
        int callingUid = Binder.getCallingUid();
        if (Log.isLoggable(TAG, 2)) {
            Log.v(TAG, "removeAccountExplicitly: " + account + ", caller's uid " + callingUid + ", pid " + Binder.getCallingPid());
        }
        if (account == null) {
            Log.e(TAG, "account is null");
            return false;
        }
        return removeAccountInternal(getUserAccounts(i), account);
    }

    @Override // top.niunaijun.blackbox.core.system.accounts.IBAccountManagerService
    public void copyAccountToUser(final IAccountManagerResponse iAccountManagerResponse, final Account account, final int i, int i2) throws RemoteException {
        BUserAccounts userAccounts = getUserAccounts(i);
        final BUserAccounts userAccounts2 = getUserAccounts(i2);
        if (userAccounts != null && userAccounts2 != null) {
            Slog.d(TAG, "Copying account " + account.toString() + " from user " + i + " to user " + i2);
            new Session(userAccounts, iAccountManagerResponse, account.type, false, false, account.name, false) { // from class: top.niunaijun.blackbox.core.system.accounts.BAccountManagerService.2
                @Override // top.niunaijun.blackbox.core.system.accounts.BAccountManagerService.Session
                protected String toDebugString(long j) {
                    return super.toDebugString(j) + ", getAccountCredentialsForClone, " + account.type;
                }

                @Override // top.niunaijun.blackbox.core.system.accounts.BAccountManagerService.Session
                public void run() throws RemoteException {
                    this.mAuthenticator.getAccountCredentialsForCloning(this, account);
                }

                @Override // top.niunaijun.blackbox.core.system.accounts.BAccountManagerService.Session, android.accounts.IAccountAuthenticatorResponse
                public void onResult(Bundle bundle) {
                    if (bundle != null && bundle.getBoolean("booleanResult", false)) {
                        BAccountManagerService.this.completeCloningAccount(iAccountManagerResponse, bundle, account, userAccounts2, i);
                    } else {
                        super.onResult(bundle);
                    }
                }
            }.bind();
            return;
        }
        if (iAccountManagerResponse != null) {
            Bundle bundle = new Bundle();
            bundle.putBoolean("booleanResult", false);
            try {
                iAccountManagerResponse.onResult(bundle);
            } catch (RemoteException e) {
                Slog.w(TAG, "Failed to report error back to the client." + e);
            }
        }
    }

    @Override // top.niunaijun.blackbox.core.system.accounts.IBAccountManagerService
    public void invalidateAuthToken(String str, String str2, int i) throws RemoteException {
        BUserAccounts userAccounts = getUserAccounts(i);
        synchronized (userAccounts.lock) {
            boolean z = false;
            for (BAccount bAccount : userAccounts.accounts) {
                if (bAccount.account.type.equals(str)) {
                    bAccount.accountUserData.values().remove(str2);
                    z = true;
                }
            }
            if (z) {
                saveAllAccounts();
            }
        }
        synchronized (this.mTokenCaches) {
            Iterator<TokenCache> it = this.mTokenCaches.iterator();
            while (it.hasNext()) {
                TokenCache next = it.next();
                if (next.account.type.equals(str) && next.userId == i && next.authToken.equals(str2)) {
                    it.remove();
                }
            }
        }
    }

    @Override // top.niunaijun.blackbox.core.system.accounts.IBAccountManagerService
    public String peekAuthToken(Account account, String str, int i) throws RemoteException {
        String str2;
        Objects.requireNonNull(account, "account cannot be null");
        Objects.requireNonNull(str, "authTokenType cannot be null");
        BUserAccounts userAccounts = getUserAccounts(i);
        if (userAccounts == null) {
            return null;
        }
        synchronized (userAccounts.lock) {
            str2 = userAccounts.getAuthToken(account).get(str);
        }
        return str2;
    }

    @Override // top.niunaijun.blackbox.core.system.accounts.IBAccountManagerService
    public void setAuthToken(Account account, String str, String str2, int i) throws RemoteException {
        Objects.requireNonNull(account, "account cannot be null");
        Objects.requireNonNull(str, "authTokenType cannot be null");
        BUserAccounts userAccounts = getUserAccounts(i);
        if (userAccounts == null) {
            return;
        }
        synchronized (userAccounts.lock) {
            userAccounts.getAuthToken(account).put(str, str2);
            saveAllAccounts();
        }
    }

    @Override // top.niunaijun.blackbox.core.system.accounts.IBAccountManagerService
    public void setPassword(Account account, String str, int i) throws RemoteException {
        Objects.requireNonNull(account, "account cannot be null");
        BUserAccounts userAccounts = getUserAccounts(i);
        if (userAccounts == null) {
            return;
        }
        synchronized (userAccounts.lock) {
            BAccount account2 = userAccounts.getAccount(account);
            account2.password = str;
            account2.authTokens.clear();
            saveAllAccounts();
        }
        synchronized (this.mTokenCaches) {
            Iterator<TokenCache> it = this.mTokenCaches.iterator();
            while (it.hasNext()) {
                TokenCache next = it.next();
                if (next.account.equals(account) && next.userId == i) {
                    it.remove();
                }
            }
        }
    }

    @Override // top.niunaijun.blackbox.core.system.accounts.IBAccountManagerService
    public void clearPassword(Account account, int i) throws RemoteException {
        setPassword(account, null, i);
    }

    @Override // top.niunaijun.blackbox.core.system.accounts.IBAccountManagerService
    public void setUserData(Account account, String str, String str2, int i) throws RemoteException {
        if (str == null) {
            throw new IllegalArgumentException("key is null");
        }
        if (account == null) {
            throw new IllegalArgumentException("account is null");
        }
        BUserAccounts userAccounts = getUserAccounts(i);
        if (userAccounts == null) {
            return;
        }
        synchronized (userAccounts.lock) {
            userAccounts.getAccountUserData(account).put(str, str2);
            saveAllAccounts();
        }
    }

    @Override // top.niunaijun.blackbox.core.system.accounts.IBAccountManagerService
    public void getAuthToken(IAccountManagerResponse iAccountManagerResponse, final Account account, final String str, final boolean z, boolean z2, final Bundle bundle, int i) throws RemoteException {
        String cachedTokenInternal;
        String authTokenInternal;
        Preconditions.checkArgument(iAccountManagerResponse != null, "response cannot be null");
        try {
            if (account == null) {
                Slog.w(TAG, "getAuthToken called with null account");
                iAccountManagerResponse.onError(7, "account is null");
                return;
            }
            if (str == null) {
                Slog.w(TAG, "getAuthToken called with null authTokenType");
                iAccountManagerResponse.onError(7, "authTokenType is null");
                return;
            }
            BUserAccounts userAccounts = getUserAccounts(i);
            AuthenticatorInfo authenticatorInfo = this.mAuthenticatorCache.authenticators.get(account.type);
            final boolean z3 = authenticatorInfo != null && authenticatorInfo.desc.customTokens;
            final String string = bundle.getString(AccountManagerCompat.KEY_ANDROID_PACKAGE_NAME);
            bundle.putInt("callerUid", Binder.getCallingUid());
            bundle.putInt("callerPid", Binder.getCallingPid());
            if (z) {
                bundle.putBoolean(AccountManagerCompat.KEY_NOTIFY_ON_FAILURE, true);
            }
            if (!z3 && (authTokenInternal = readAuthTokenInternal(userAccounts, account, str)) != null) {
                Bundle bundle2 = new Bundle();
                bundle2.putString("authtoken", authTokenInternal);
                bundle2.putString("authAccount", account.name);
                bundle2.putString("accountType", account.type);
                onResult(iAccountManagerResponse, bundle2);
                return;
            }
            if (z3 && (cachedTokenInternal = readCachedTokenInternal(userAccounts, account, str, string)) != null) {
                if (Log.isLoggable(TAG, 2)) {
                    Log.v(TAG, "getAuthToken: cache hit ofr custom token authenticator.");
                }
                Bundle bundle3 = new Bundle();
                bundle3.putString("authtoken", cachedTokenInternal);
                bundle3.putString("authAccount", account.name);
                bundle3.putString("accountType", account.type);
                onResult(iAccountManagerResponse, bundle3);
                return;
            }
            new Session(userAccounts, iAccountManagerResponse, account.type, z2, false, account.name, false) { // from class: top.niunaijun.blackbox.core.system.accounts.BAccountManagerService.3
                @Override // top.niunaijun.blackbox.core.system.accounts.BAccountManagerService.Session
                protected String toDebugString(long j) {
                    Bundle bundle4 = bundle;
                    if (bundle4 != null) {
                        bundle4.keySet();
                    }
                    return super.toDebugString(j) + ", getAuthToken, " + account.toString() + ", authTokenType " + str + ", loginOptions " + bundle + ", notifyOnAuthFailure " + z;
                }

                @Override // top.niunaijun.blackbox.core.system.accounts.BAccountManagerService.Session
                public void run() throws RemoteException {
                    this.mAuthenticator.getAuthToken(this, account, str, bundle);
                }

                @Override // top.niunaijun.blackbox.core.system.accounts.BAccountManagerService.Session, android.accounts.IAccountAuthenticatorResponse
                public void onResult(Bundle bundle4) {
                    if (bundle4 != null) {
                        String string2 = bundle4.getString("authtoken");
                        if (string2 != null) {
                            String string3 = bundle4.getString("authAccount");
                            String string4 = bundle4.getString("accountType");
                            if (TextUtils.isEmpty(string4) || TextUtils.isEmpty(string3)) {
                                onError(5, "the type and name should not be empty");
                                return;
                            }
                            Account account2 = new Account(string3, string4);
                            if (!z3) {
                                BAccountManagerService.this.saveAuthTokenToDatabase(this.mAccounts, account2, str, string2);
                            }
                            long j = bundle4.getLong(AccountManagerCompat.KEY_CUSTOM_TOKEN_EXPIRY, 0L);
                            if (z3 && j > System.currentTimeMillis()) {
                                BAccountManagerService.this.saveCachedToken(this.mAccounts, account, string, str, string2, j);
                            }
                        }
                        if (((Intent) bundle4.getParcelable("intent")) != null) {
                            boolean z4 = z;
                        }
                    }
                    super.onResult(bundle4);
                }
            }.bind();
        } catch (RemoteException e) {
            Slog.w(TAG, "Failed to report error back to the client." + e);
        }
    }

    @Override // top.niunaijun.blackbox.core.system.accounts.IBAccountManagerService
    public void addAccount(IAccountManagerResponse iAccountManagerResponse, final String str, final String str2, final String[] strArr, boolean z, Bundle bundle, int i) throws RemoteException {
        if (iAccountManagerResponse == null) {
            throw new IllegalArgumentException("response is null");
        }
        if (str == null) {
            throw new IllegalArgumentException("accountType is null");
        }
        final Bundle bundle2 = bundle == null ? new Bundle() : bundle;
        new Session(getUserAccounts(i), iAccountManagerResponse, str, z, true, null, false, true) { // from class: top.niunaijun.blackbox.core.system.accounts.BAccountManagerService.4
            @Override // top.niunaijun.blackbox.core.system.accounts.BAccountManagerService.Session
            public void run() throws RemoteException {
                this.mAuthenticator.addAccount(this, this.mAccountType, str2, strArr, bundle2);
            }

            @Override // top.niunaijun.blackbox.core.system.accounts.BAccountManagerService.Session
            protected String toDebugString(long j) {
                return super.toDebugString(j) + ", addAccount, accountType " + str + ", requiredFeatures " + Arrays.toString(strArr);
            }
        }.bind();
    }

    @Override // top.niunaijun.blackbox.core.system.accounts.IBAccountManagerService
    public void updateCredentials(IAccountManagerResponse iAccountManagerResponse, final Account account, final String str, boolean z, final Bundle bundle, int i) throws RemoteException {
        if (iAccountManagerResponse == null) {
            throw new IllegalArgumentException("response is null");
        }
        if (account == null) {
            throw new IllegalArgumentException("account is null");
        }
        clearCallingIdentity();
        new Session(getUserAccounts(i), iAccountManagerResponse, account.type, z, true, account.name, false, true) { // from class: top.niunaijun.blackbox.core.system.accounts.BAccountManagerService.5
            @Override // top.niunaijun.blackbox.core.system.accounts.BAccountManagerService.Session
            public void run() throws RemoteException {
                this.mAuthenticator.updateCredentials(this, account, str, bundle);
            }

            @Override // top.niunaijun.blackbox.core.system.accounts.BAccountManagerService.Session
            protected String toDebugString(long j) {
                Bundle bundle2 = bundle;
                if (bundle2 != null) {
                    bundle2.keySet();
                }
                return super.toDebugString(j) + ", updateCredentials, " + account.toString() + ", authTokenType " + str + ", loginOptions " + bundle;
            }
        }.bind();
    }

    @Override // top.niunaijun.blackbox.core.system.accounts.IBAccountManagerService
    public void editProperties(IAccountManagerResponse iAccountManagerResponse, final String str, boolean z, int i) throws RemoteException {
        if (iAccountManagerResponse == null) {
            throw new IllegalArgumentException("response is null");
        }
        if (str == null) {
            throw new IllegalArgumentException("accountType is null");
        }
        new Session(getUserAccounts(i), iAccountManagerResponse, str, z, true, null, false) { // from class: top.niunaijun.blackbox.core.system.accounts.BAccountManagerService.6
            @Override // top.niunaijun.blackbox.core.system.accounts.BAccountManagerService.Session
            public void run() throws RemoteException {
                this.mAuthenticator.editProperties(this, this.mAccountType);
            }

            @Override // top.niunaijun.blackbox.core.system.accounts.BAccountManagerService.Session
            protected String toDebugString(long j) {
                return super.toDebugString(j) + ", editProperties, accountType " + str;
            }
        }.bind();
    }

    @Override // top.niunaijun.blackbox.core.system.accounts.IBAccountManagerService
    public boolean accountAuthenticated(Account account, int i) throws RemoteException {
        Objects.requireNonNull(account, "account cannot be null");
        BUserAccounts userAccounts = getUserAccounts(i);
        if (userAccounts == null) {
            return false;
        }
        return updateLastAuthenticatedTime(userAccounts, account);
    }

    @Override // top.niunaijun.blackbox.core.system.accounts.IBAccountManagerService
    public void getAuthTokenLabel(IAccountManagerResponse iAccountManagerResponse, final String str, final String str2, int i) throws RemoteException {
        Preconditions.checkArgument(str != null, "accountType cannot be null");
        Preconditions.checkArgument(str2 != null, "authTokenType cannot be null");
        new Session(getUserAccounts(i), iAccountManagerResponse, str, false, false, null, false) { // from class: top.niunaijun.blackbox.core.system.accounts.BAccountManagerService.7
            @Override // top.niunaijun.blackbox.core.system.accounts.BAccountManagerService.Session
            protected String toDebugString(long j) {
                return super.toDebugString(j) + ", getAuthTokenLabel, " + str + ", authTokenType " + str2;
            }

            @Override // top.niunaijun.blackbox.core.system.accounts.BAccountManagerService.Session
            public void run() throws RemoteException {
                this.mAuthenticator.getAuthTokenLabel(this, str2);
            }

            @Override // top.niunaijun.blackbox.core.system.accounts.BAccountManagerService.Session, android.accounts.IAccountAuthenticatorResponse
            public void onResult(Bundle bundle) {
                if (bundle != null) {
                    String string = bundle.getString("authTokenLabelKey");
                    Bundle bundle2 = new Bundle();
                    bundle2.putString("authTokenLabelKey", string);
                    super.onResult(bundle2);
                    return;
                }
                super.onResult(bundle);
            }
        }.bind();
    }

    @Override // top.niunaijun.blackbox.core.system.accounts.IBAccountManagerService
    public Map getPackagesAndVisibilityForAccount(Account account, int i) throws RemoteException {
        return new HashMap();
    }

    protected void saveCachedToken(BUserAccounts bUserAccounts, Account account, String str, String str2, String str3, long j) {
        if (account == null || str2 == null || str == null) {
            return;
        }
        TokenCache tokenCache = new TokenCache(bUserAccounts.userId, account, str, str2, str3, j);
        synchronized (this.mTokenCaches) {
            this.mTokenCaches.add(tokenCache);
        }
    }

    protected void saveAuthTokenToDatabase(BUserAccounts bUserAccounts, Account account, String str, String str2) {
        if (bUserAccounts == null) {
            return;
        }
        synchronized (bUserAccounts.lock) {
            bUserAccounts.getAuthToken(account).put(str, str2);
            saveAllAccounts();
        }
    }

    protected String readCachedTokenInternal(BUserAccounts bUserAccounts, Account account, String str, String str2) {
        long jCurrentTimeMillis = System.currentTimeMillis();
        synchronized (this.mTokenCaches) {
            Iterator<TokenCache> it = this.mTokenCaches.iterator();
            while (true) {
                if (!it.hasNext()) {
                    return null;
                }
                TokenCache next = it.next();
                if (next.userId == bUserAccounts.userId && next.account.equals(account) && next.authTokenType.equals(str) && next.packageName.equals(str2)) {
                    if (next.expiryEpochMillis > jCurrentTimeMillis) {
                        return next.authToken;
                    }
                    it.remove();
                }
            }
        }
    }

    protected String readAuthTokenInternal(BUserAccounts bUserAccounts, Account account, String str) {
        String str2;
        if (bUserAccounts == null) {
            return null;
        }
        synchronized (bUserAccounts.lock) {
            str2 = bUserAccounts.getAuthToken(account).get(str);
        }
        return str2;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void completeCloningAccount(IAccountManagerResponse iAccountManagerResponse, final Bundle bundle, final Account account, BUserAccounts bUserAccounts, final int i) {
        new Session(bUserAccounts, iAccountManagerResponse, account.type, false, false, account.name, false) { // from class: top.niunaijun.blackbox.core.system.accounts.BAccountManagerService.8
            @Override // top.niunaijun.blackbox.core.system.accounts.BAccountManagerService.Session
            protected String toDebugString(long j) {
                return super.toDebugString(j) + ", getAccountCredentialsForClone, " + account.type;
            }

            @Override // top.niunaijun.blackbox.core.system.accounts.BAccountManagerService.Session
            public void run() throws RemoteException {
                BAccountManagerService bAccountManagerService = BAccountManagerService.this;
                for (Account account2 : bAccountManagerService.getAccounts(i, bAccountManagerService.mContext.getPackageName())) {
                    if (account2.equals(account)) {
                        this.mAuthenticator.addAccountFromCredentials(this, account, bundle);
                        return;
                    }
                }
            }

            @Override // top.niunaijun.blackbox.core.system.accounts.BAccountManagerService.Session, android.accounts.IAccountAuthenticatorResponse
            public void onResult(Bundle bundle2) {
                super.onResult(bundle2);
            }

            @Override // top.niunaijun.blackbox.core.system.accounts.BAccountManagerService.Session, android.accounts.IAccountAuthenticatorResponse
            public void onError(int i2, String str) {
                super.onError(i2, str);
            }
        }.bind();
    }

    public Account[] getAccounts(int i, String str) {
        return (Account[]) getUserAccounts(i).accounts.toArray(new Account[0]);
    }

    @Override // top.niunaijun.blackbox.core.system.accounts.IBAccountManagerService
    public boolean addAccountExplicitlyWithVisibility(Account account, String str, Bundle bundle, Map map, int i) {
        return addAccountInternal(getUserAccounts(i), account, str, bundle, map);
    }

    @Override // top.niunaijun.blackbox.core.system.accounts.IBAccountManagerService
    public boolean setAccountVisibility(Account account, String str, int i, int i2) throws RemoteException {
        Objects.requireNonNull(account, "account cannot be null");
        Objects.requireNonNull(str, "packageName cannot be null");
        BUserAccounts userAccounts = getUserAccounts(i2);
        if (userAccounts == null) {
            return false;
        }
        return setAccountVisibility(account, str, i, userAccounts);
    }

    @Override // top.niunaijun.blackbox.core.system.accounts.IBAccountManagerService
    public int getAccountVisibility(Account account, String str, int i) throws RemoteException {
        Objects.requireNonNull(account, "account cannot be null");
        Objects.requireNonNull(str, "packageName cannot be null");
        BUserAccounts userAccounts = getUserAccounts(i);
        if ("android:accounts:key_legacy_visible".equals(str)) {
            int accountVisibilityFromCache = getAccountVisibilityFromCache(account, str, userAccounts);
            if (accountVisibilityFromCache != 0) {
                return accountVisibilityFromCache;
            }
            return 2;
        }
        if ("android:accounts:key_legacy_not_visible".equals(str)) {
            int accountVisibilityFromCache2 = getAccountVisibilityFromCache(account, str, userAccounts);
            if (accountVisibilityFromCache2 != 0) {
                return accountVisibilityFromCache2;
            }
            return 4;
        }
        return resolveAccountVisibility(account, str, userAccounts).intValue();
    }

    @Override // top.niunaijun.blackbox.core.system.accounts.IBAccountManagerService
    public Map getAccountsAndVisibilityForPackage(String str, String str2, int i) throws RemoteException {
        Integer num;
        HashMap map = new HashMap();
        BUserAccounts userAccounts = getUserAccounts(i);
        synchronized (userAccounts.lock) {
            for (BAccount bAccount : userAccounts.accounts) {
                if (bAccount.account.type.equals(str2) && (num = userAccounts.getVisibility(bAccount.account).get(str)) != null) {
                    map.put(bAccount.account, num);
                }
            }
        }
        return map;
    }

    private boolean addAccountInternal(BUserAccounts bUserAccounts, Account account, String str, Bundle bundle, Map<String, Integer> map) {
        if (bUserAccounts == null) {
            bUserAccounts = new BUserAccounts();
        }
        synchronized (bUserAccounts.lock) {
            if (bUserAccounts.getAccount(account) != null) {
                Slog.d(TAG, "skipping since insertExtra failed for key " + account);
                return false;
            }
            BAccount bAccountAddAccount = bUserAccounts.addAccount(account);
            bAccountAddAccount.password = str;
            if (bundle != null) {
                for (String str2 : bundle.keySet()) {
                    bAccountAddAccount.insertExtra(str2, bundle.getString(str2));
                }
            }
            if (map != null) {
                for (Map.Entry<String, Integer> entry : map.entrySet()) {
                    setAccountVisibility(account, entry.getKey(), entry.getValue().intValue(), bUserAccounts);
                }
            }
            saveAllAccounts();
            return true;
        }
    }

    private boolean setAccountVisibility(Account account, String str, int i, BUserAccounts bUserAccounts) {
        synchronized (bUserAccounts.lock) {
            BAccount account2 = bUserAccounts.getAccount(account);
            if (account2 == null) {
                return false;
            }
            account2.visibility.put(str, Integer.valueOf(i));
            return true;
        }
    }

    protected Account[] getAccountsFromCache(BUserAccounts bUserAccounts, String str, String str2, boolean z) {
        Account[] accountsByType;
        if (str != null) {
            synchronized (bUserAccounts.lock) {
                accountsByType = bUserAccounts.getAccountsByType(str);
            }
            if (accountsByType == null) {
                return EMPTY_ACCOUNT_ARRAY;
            }
            return filterAccounts(bUserAccounts, (Account[]) Arrays.copyOf(accountsByType, accountsByType.length), str2, z);
        }
        synchronized (this.mUserAccountsMap) {
            Iterator<BUserAccounts> it = this.mUserAccountsMap.values().iterator();
            int length = 0;
            while (it.hasNext()) {
                length += it.next().toAccounts().length;
            }
            if (length == 0) {
                return EMPTY_ACCOUNT_ARRAY;
            }
            Account[] accountArr = new Account[length];
            Iterator<BUserAccounts> it2 = this.mUserAccountsMap.values().iterator();
            int length2 = 0;
            while (it2.hasNext()) {
                Account[] accounts = it2.next().toAccounts();
                System.arraycopy(accounts, 0, accountArr, length2, accounts.length);
                length2 += accounts.length;
            }
            return filterAccounts(bUserAccounts, accountArr, str2, z);
        }
    }

    private Account[] filterAccounts(BUserAccounts bUserAccounts, Account[] accountArr, String str, boolean z) {
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        for (Account account : accountArr) {
            int iIntValue = resolveAccountVisibility(account, str, bUserAccounts).intValue();
            if (iIntValue == 1 || iIntValue == 2 || (z && iIntValue == 4)) {
                linkedHashMap.put(account, Integer.valueOf(iIntValue));
            }
        }
        return (Account[]) linkedHashMap.keySet().toArray(new Account[0]);
    }

    private Integer resolveAccountVisibility(Account account, String str, BUserAccounts bUserAccounts) {
        int accountVisibilityFromCache;
        if (bUserAccounts == null || bUserAccounts.getAccount(account) == null || (accountVisibilityFromCache = getAccountVisibilityFromCache(account, str, bUserAccounts)) == 0) {
            return 3;
        }
        return Integer.valueOf(accountVisibilityFromCache);
    }

    private int getAccountVisibilityFromCache(Account account, String str, BUserAccounts bUserAccounts) {
        int iIntValue;
        synchronized (bUserAccounts.lock) {
            Integer num = getPackagesAndVisibilityForAccountLocked(account, bUserAccounts).get(str);
            iIntValue = num != null ? num.intValue() : 0;
        }
        return iIntValue;
    }

    private Map<String, Integer> getPackagesAndVisibilityForAccountLocked(Account account, BUserAccounts bUserAccounts) {
        return bUserAccounts.getVisibility(account);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void handleGetAccountsResult(IAccountManagerResponse iAccountManagerResponse, Account[] accountArr, String str, int i) {
        if (needToStartChooseAccountActivity(accountArr, str, i)) {
            return;
        }
        if (accountArr.length == 1) {
            Bundle bundle = new Bundle();
            bundle.putString("authAccount", accountArr[0].name);
            bundle.putString("accountType", accountArr[0].type);
            onResult(iAccountManagerResponse, bundle);
            return;
        }
        onResult(iAccountManagerResponse, new Bundle());
    }

    private boolean needToStartChooseAccountActivity(Account[] accountArr, String str, int i) {
        if (accountArr.length < 1) {
            return false;
        }
        return accountArr.length > 1 || resolveAccountVisibility(accountArr[0], str, getUserAccounts(i)).intValue() == 4;
    }

    private String readUserDataInternal(BUserAccounts bUserAccounts, Account account, String str) {
        String str2;
        if (bUserAccounts == null) {
            return null;
        }
        synchronized (bUserAccounts.lock) {
            str2 = bUserAccounts.getAccountUserData(account).get(str);
        }
        return str2;
    }

    public String readPasswordInternal(BUserAccounts bUserAccounts, Account account) {
        if (bUserAccounts == null) {
            return null;
        }
        synchronized (bUserAccounts.lock) {
            BAccount account2 = bUserAccounts.getAccount(account);
            if (account2 == null) {
                return null;
            }
            return account2.password;
        }
    }

    public BUserAccounts getUserAccounts(int i) {
        BUserAccounts bUserAccounts;
        synchronized (this.mUserAccountsMap) {
            if (this.mUserAccountsMap.get(Integer.valueOf(i)) == null) {
                this.mUserAccountsMap.put(Integer.valueOf(i), new BUserAccounts());
            }
            bUserAccounts = this.mUserAccountsMap.get(Integer.valueOf(i));
        }
        return bUserAccounts;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean isAccountPresentForCaller(String str, String str2, int i) {
        BUserAccounts userAccounts = getUserAccounts(i);
        return (userAccounts == null || userAccounts.getAccount(new Account(str, str2)) == null) ? false : true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean removeAccountInternal(BUserAccounts bUserAccounts, Account account) {
        boolean zDelAccount;
        synchronized (bUserAccounts.lock) {
            zDelAccount = bUserAccounts.delAccount(account);
            if (zDelAccount) {
                saveAllAccounts();
            }
        }
        return zDelAccount;
    }

    private class RemoveAccountSession extends Session {
        final Account mAccount;

        public RemoveAccountSession(BUserAccounts bUserAccounts, IAccountManagerResponse iAccountManagerResponse, Account account, boolean z) {
            super(BAccountManagerService.this, bUserAccounts, iAccountManagerResponse, account.type, z, true, account.name, false);
            this.mAccount = account;
        }

        @Override // top.niunaijun.blackbox.core.system.accounts.BAccountManagerService.Session
        protected String toDebugString(long j) {
            return super.toDebugString(j) + ", removeAccount, account " + this.mAccount;
        }

        @Override // top.niunaijun.blackbox.core.system.accounts.BAccountManagerService.Session
        public void run() throws RemoteException {
            this.mAuthenticator.getAccountRemovalAllowed(this, this.mAccount);
        }

        @Override // top.niunaijun.blackbox.core.system.accounts.BAccountManagerService.Session, android.accounts.IAccountAuthenticatorResponse
        public void onResult(Bundle bundle) {
            if (bundle != null && bundle.containsKey("booleanResult") && !bundle.containsKey("intent")) {
                if (bundle.getBoolean("booleanResult")) {
                    BAccountManagerService.this.removeAccountInternal(this.mAccounts, this.mAccount);
                }
                IAccountManagerResponse responseAndClose = getResponseAndClose();
                if (responseAndClose != null) {
                    if (Log.isLoggable(BAccountManagerService.TAG, 2)) {
                        Log.v(BAccountManagerService.TAG, getClass().getSimpleName() + " calling onResult() on response " + responseAndClose);
                    }
                    try {
                        responseAndClose.onResult(bundle);
                    } catch (RemoteException e) {
                        Slog.e(BAccountManagerService.TAG, "Error calling onResult()", e);
                    }
                }
            }
            super.onResult(bundle);
        }
    }

    private class GetAccountsByTypeAndFeatureSession extends Session {
        private volatile Account[] mAccountsOfType;
        private volatile ArrayList<Account> mAccountsWithFeatures;
        private volatile int mCurrentAccount;
        private final String[] mFeatures;
        private final boolean mIncludeManagedNotVisible;
        private final String mPackageName;
        private final int mUserId;

        public GetAccountsByTypeAndFeatureSession(BUserAccounts bUserAccounts, IAccountManagerResponse iAccountManagerResponse, String str, String[] strArr, int i, String str2, boolean z) {
            super(BAccountManagerService.this, bUserAccounts, iAccountManagerResponse, str, false, true, null, false);
            this.mAccountsOfType = null;
            this.mAccountsWithFeatures = null;
            this.mCurrentAccount = 0;
            this.mUserId = i;
            this.mFeatures = strArr;
            this.mPackageName = str2;
            this.mIncludeManagedNotVisible = z;
        }

        @Override // top.niunaijun.blackbox.core.system.accounts.BAccountManagerService.Session
        public void run() throws RemoteException {
            this.mAccountsOfType = BAccountManagerService.this.getAccountsFromCache(this.mAccounts, this.mAccountType, this.mPackageName, this.mIncludeManagedNotVisible);
            this.mAccountsWithFeatures = new ArrayList<>(this.mAccountsOfType.length);
            this.mCurrentAccount = 0;
            checkAccount();
        }

        public void checkAccount() {
            if (this.mCurrentAccount >= this.mAccountsOfType.length) {
                sendResult();
                return;
            }
            IAccountAuthenticator iAccountAuthenticator = this.mAuthenticator;
            if (iAccountAuthenticator == null) {
                if (Log.isLoggable(BAccountManagerService.TAG, 2)) {
                    Log.v(BAccountManagerService.TAG, "checkAccount: aborting session since we are no longer connected to the authenticator, " + toDebugString());
                    return;
                }
                return;
            }
            try {
                iAccountAuthenticator.hasFeatures(this, this.mAccountsOfType[this.mCurrentAccount], this.mFeatures);
            } catch (RemoteException unused) {
                onError(1, "remote exception");
            }
        }

        @Override // top.niunaijun.blackbox.core.system.accounts.BAccountManagerService.Session, android.accounts.IAccountAuthenticatorResponse
        public void onResult(Bundle bundle) {
            this.mNumResults++;
            if (bundle == null) {
                onError(5, "null bundle");
                return;
            }
            if (bundle.getBoolean("booleanResult", false)) {
                this.mAccountsWithFeatures.add(this.mAccountsOfType[this.mCurrentAccount]);
            }
            this.mCurrentAccount++;
            checkAccount();
        }

        public void sendResult() {
            IAccountManagerResponse responseAndClose = getResponseAndClose();
            if (responseAndClose != null) {
                try {
                    int size = this.mAccountsWithFeatures.size();
                    Account[] accountArr = new Account[size];
                    for (int i = 0; i < size; i++) {
                        accountArr[i] = this.mAccountsWithFeatures.get(i);
                    }
                    if (Log.isLoggable(BAccountManagerService.TAG, 2)) {
                        Log.v(BAccountManagerService.TAG, getClass().getSimpleName() + " calling onResult() on response " + responseAndClose);
                    }
                    Bundle bundle = new Bundle();
                    bundle.putParcelableArray("accounts", accountArr);
                    responseAndClose.onResult(bundle);
                } catch (RemoteException e) {
                    if (Log.isLoggable(BAccountManagerService.TAG, 2)) {
                        Log.v(BAccountManagerService.TAG, "failure while notifying response", e);
                    }
                }
            }
        }

        @Override // top.niunaijun.blackbox.core.system.accounts.BAccountManagerService.Session
        protected String toDebugString(long j) {
            StringBuilder sb = new StringBuilder();
            sb.append(super.toDebugString(j));
            sb.append(", getAccountsByTypeAndFeatures, ");
            String[] strArr = this.mFeatures;
            sb.append(strArr != null ? TextUtils.join(",", strArr) : null);
            return sb.toString();
        }
    }

    private static final class AuthenticatorInfo {
        final AuthenticatorDescription desc;
        final ServiceInfo serviceInfo;

        AuthenticatorInfo(AuthenticatorDescription authenticatorDescription, ServiceInfo serviceInfo) {
            this.desc = authenticatorDescription;
            this.serviceInfo = serviceInfo;
        }
    }

    private static final class AuthenticatorCache {
        final Map<String, AuthenticatorInfo> authenticators;

        private AuthenticatorCache() {
            this.authenticators = new HashMap();
        }
    }

    private static AuthenticatorDescription parseAuthenticatorDescription(Resources resources, String str, AttributeSet attributeSet) {
        RstyleableStatic rstyleableStatic = BRRstyleable.get();
        TypedArray typedArrayObtainAttributes = resources.obtainAttributes(attributeSet, rstyleableStatic.AccountAuthenticator());
        try {
            String string = typedArrayObtainAttributes.getString(rstyleableStatic.AccountAuthenticator_accountType().intValue());
            int resourceId = typedArrayObtainAttributes.getResourceId(rstyleableStatic.AccountAuthenticator_label().intValue(), 0);
            int resourceId2 = typedArrayObtainAttributes.getResourceId(rstyleableStatic.AccountAuthenticator_icon().intValue(), 0);
            int resourceId3 = typedArrayObtainAttributes.getResourceId(rstyleableStatic.AccountAuthenticator_smallIcon().intValue(), 0);
            int resourceId4 = typedArrayObtainAttributes.getResourceId(rstyleableStatic.AccountAuthenticator_accountPreferences().intValue(), 0);
            boolean z = typedArrayObtainAttributes.getBoolean(rstyleableStatic.AccountAuthenticator_customTokens().intValue(), false);
            if (!TextUtils.isEmpty(string)) {
                return new AuthenticatorDescription(string, str, resourceId, resourceId2, resourceId3, resourceId4, z);
            }
            return null;
        } finally {
            typedArrayObtainAttributes.recycle();
        }
    }

    public void loadAuthenticatorCache(String str) {
        this.mAuthenticatorCache.authenticators.clear();
        Intent intent = new Intent("android.accounts.AccountAuthenticator");
        if (str != null) {
            intent.setPackage(str);
        }
        generateServicesMap(this.mPms.queryIntentServices(intent, 128, -1), this.mAuthenticatorCache.authenticators, new RegisteredServicesParser());
    }

    private void generateServicesMap(List<ResolveInfo> list, Map<String, AuthenticatorInfo> map, RegisteredServicesParser registeredServicesParser) {
        int next;
        AuthenticatorDescription authenticatorDescription;
        for (ResolveInfo resolveInfo : list) {
            XmlResourceParser parser = registeredServicesParser.getParser(this.mContext, resolveInfo.serviceInfo, "android.accounts.AccountAuthenticator");
            if (parser != null) {
                try {
                    AttributeSet attributeSetAsAttributeSet = Xml.asAttributeSet(parser);
                    do {
                        next = parser.next();
                        if (next == 1) {
                            break;
                        }
                    } while (next != 2);
                    if ("account-authenticator".equals(parser.getName()) && (authenticatorDescription = parseAuthenticatorDescription(registeredServicesParser.getResources(this.mContext, resolveInfo.serviceInfo.applicationInfo), resolveInfo.serviceInfo.packageName, attributeSetAsAttributeSet)) != null) {
                        map.put(authenticatorDescription.type, new AuthenticatorInfo(authenticatorDescription, resolveInfo.serviceInfo));
                    }
                } catch (Exception e) {
                    e.printStackTrace();
                }
            }
        }
    }

    private abstract class Session extends IAccountAuthenticatorResponse.Stub implements IBinder.DeathRecipient, ServiceConnection {
        final String mAccountName;
        final String mAccountType;
        protected final BUserAccounts mAccounts;
        final boolean mAuthDetailsRequired;
        IAccountAuthenticator mAuthenticator;
        final long mCreationTime;
        final boolean mExpectActivityLaunch;
        private int mNumErrors;
        private int mNumRequestContinued;
        public int mNumResults;
        IAccountManagerResponse mResponse;
        private final boolean mStripAuthTokenFromResult;
        final boolean mUpdateLastAuthenticatedTime;

        public abstract void run() throws RemoteException;

        public Session(BAccountManagerService bAccountManagerService, BUserAccounts bUserAccounts, IAccountManagerResponse iAccountManagerResponse, String str, boolean z, boolean z2, String str2, boolean z3) {
            this(bUserAccounts, iAccountManagerResponse, str, z, z2, str2, z3, false);
        }

        public Session(BUserAccounts bUserAccounts, IAccountManagerResponse iAccountManagerResponse, String str, boolean z, boolean z2, String str2, boolean z3, boolean z4) {
            this.mNumResults = 0;
            this.mNumRequestContinued = 0;
            this.mNumErrors = 0;
            this.mAuthenticator = null;
            if (str == null) {
                throw new IllegalArgumentException("accountType is null");
            }
            this.mAccounts = bUserAccounts;
            this.mStripAuthTokenFromResult = z2;
            this.mResponse = iAccountManagerResponse;
            this.mAccountType = str;
            this.mExpectActivityLaunch = z;
            this.mCreationTime = SystemClock.elapsedRealtime();
            this.mAccountName = str2;
            this.mAuthDetailsRequired = z3;
            this.mUpdateLastAuthenticatedTime = z4;
            synchronized (BAccountManagerService.this.mSessions) {
                BAccountManagerService.this.mSessions.put(toString(), this);
            }
            if (iAccountManagerResponse != null) {
                try {
                    iAccountManagerResponse.asBinder().linkToDeath(this, 0);
                } catch (RemoteException unused) {
                    this.mResponse = null;
                    binderDied();
                }
            }
        }

        IAccountManagerResponse getResponseAndClose() {
            IAccountManagerResponse iAccountManagerResponse = this.mResponse;
            if (iAccountManagerResponse == null) {
                return null;
            }
            close();
            return iAccountManagerResponse;
        }

        protected boolean checkKeyIntent(int i, Intent intent) {
            if (intent.getClipData() == null) {
                intent.setClipData(ClipData.newPlainText(null, null));
            }
            intent.setFlags(intent.getFlags() & (-196));
            long jClearCallingIdentity = Binder.clearCallingIdentity();
            try {
                if (BAccountManagerService.this.mPms.resolveActivity(intent, 0, null, this.mAccounts.userId) == null) {
                    Binder.restoreCallingIdentity(jClearCallingIdentity);
                    return false;
                }
                Binder.restoreCallingIdentity(jClearCallingIdentity);
                return true;
            } catch (Throwable th) {
                Binder.restoreCallingIdentity(jClearCallingIdentity);
                throw th;
            }
        }

        private void close() {
            synchronized (BAccountManagerService.this.mSessions) {
                if (BAccountManagerService.this.mSessions.remove(toString()) == null) {
                    return;
                }
                IAccountManagerResponse iAccountManagerResponse = this.mResponse;
                if (iAccountManagerResponse != null) {
                    iAccountManagerResponse.asBinder().unlinkToDeath(this, 0);
                    this.mResponse = null;
                }
                cancelTimeout();
                unbind();
            }
        }

        @Override // android.os.IBinder.DeathRecipient
        public void binderDied() {
            this.mResponse = null;
            close();
        }

        protected String toDebugString() {
            return toDebugString(SystemClock.elapsedRealtime());
        }

        protected String toDebugString(long j) {
            StringBuilder sb = new StringBuilder();
            sb.append("Session: expectLaunch ");
            sb.append(this.mExpectActivityLaunch);
            sb.append(", connected ");
            sb.append(this.mAuthenticator != null);
            sb.append(", stats (");
            sb.append(this.mNumResults);
            sb.append("/");
            sb.append(this.mNumRequestContinued);
            sb.append("/");
            sb.append(this.mNumErrors);
            sb.append("), lifetime ");
            sb.append((j - this.mCreationTime) / 1000.0d);
            return sb.toString();
        }

        void bind() {
            if (Log.isLoggable(BAccountManagerService.TAG, 2)) {
                Log.v(BAccountManagerService.TAG, "initiating bind to authenticator type " + this.mAccountType);
            }
            if (bindToAuthenticator(this.mAccountType)) {
                return;
            }
            Log.d(BAccountManagerService.TAG, "bind attempt failed for " + toDebugString());
            onError(1, "bind failure");
        }

        private void unbind() {
            if (this.mAuthenticator != null) {
                this.mAuthenticator = null;
                BAccountManagerService.this.mContext.unbindService(this);
            }
        }

        public void cancelTimeout() {
            BAccountManagerService.this.mHandler.removeMessages(3, this);
        }

        @Override // android.content.ServiceConnection
        public void onServiceConnected(ComponentName componentName, IBinder iBinder) {
            this.mAuthenticator = IAccountAuthenticator.Stub.asInterface(iBinder);
            try {
                run();
            } catch (RemoteException unused) {
                onError(1, "remote exception");
            }
        }

        @Override // android.content.ServiceConnection
        public void onServiceDisconnected(ComponentName componentName) {
            this.mAuthenticator = null;
            IAccountManagerResponse responseAndClose = getResponseAndClose();
            if (responseAndClose != null) {
                try {
                    responseAndClose.onError(1, "disconnected");
                } catch (RemoteException e) {
                    if (Log.isLoggable(BAccountManagerService.TAG, 2)) {
                        Log.v(BAccountManagerService.TAG, "Session.onServiceDisconnected: caught RemoteException while responding", e);
                    }
                }
            }
        }

        public void onTimedOut() {
            IAccountManagerResponse responseAndClose = getResponseAndClose();
            if (responseAndClose != null) {
                try {
                    responseAndClose.onError(1, "timeout");
                } catch (RemoteException e) {
                    if (Log.isLoggable(BAccountManagerService.TAG, 2)) {
                        Log.v(BAccountManagerService.TAG, "Session.onTimedOut: caught RemoteException while responding", e);
                    }
                }
            }
        }

        public void onResult(Bundle bundle) {
            Intent intent;
            IAccountManagerResponse responseAndClose;
            boolean z = true;
            this.mNumResults++;
            if (bundle != null) {
                boolean z2 = bundle.getBoolean("booleanResult", false);
                boolean z3 = bundle.containsKey("authAccount") && bundle.containsKey("accountType");
                if (!this.mUpdateLastAuthenticatedTime || (!z2 && !z3)) {
                    z = false;
                }
                if (z || this.mAuthDetailsRequired) {
                    boolean zIsAccountPresentForCaller = BAccountManagerService.this.isAccountPresentForCaller(this.mAccountName, this.mAccountType, this.mAccounts.userId);
                    if (z && zIsAccountPresentForCaller) {
                        BAccountManagerService.this.updateLastAuthenticatedTime(this.mAccounts, new Account(this.mAccountName, this.mAccountType));
                    }
                    if (this.mAuthDetailsRequired) {
                        bundle.putLong(AccountManagerCompat.KEY_LAST_AUTHENTICATED_TIME, zIsAccountPresentForCaller ? this.mAccounts.findAccountLastAuthenticatedTime(new Account(this.mAccountName, this.mAccountType)) : -1L);
                    }
                }
            }
            if (bundle != null) {
                intent = (Intent) bundle.getParcelable("intent");
                if (intent != null && !checkKeyIntent(Binder.getCallingUid(), intent)) {
                    onError(5, "invalid intent in bundle returned");
                    return;
                }
            } else {
                intent = null;
            }
            if (bundle != null && !TextUtils.isEmpty(bundle.getString("authtoken"))) {
                String string = bundle.getString("authAccount");
                String string2 = bundle.getString("accountType");
                if (!TextUtils.isEmpty(string) && !TextUtils.isEmpty(string2)) {
                    new Account(string, string2);
                }
            }
            if (this.mExpectActivityLaunch && bundle != null && bundle.containsKey("intent")) {
                responseAndClose = this.mResponse;
            } else {
                responseAndClose = getResponseAndClose();
            }
            if (responseAndClose != null) {
                try {
                    if (bundle == null) {
                        if (Log.isLoggable(BAccountManagerService.TAG, 2)) {
                            Log.v(BAccountManagerService.TAG, getClass().getSimpleName() + " calling onError() on response " + responseAndClose);
                        }
                        responseAndClose.onError(5, "null bundle returned");
                        return;
                    }
                    if (this.mStripAuthTokenFromResult) {
                        bundle.remove("authtoken");
                    }
                    if (Log.isLoggable(BAccountManagerService.TAG, 2)) {
                        Log.v(BAccountManagerService.TAG, getClass().getSimpleName() + " calling onResult() on response " + responseAndClose);
                    }
                    if (bundle.getInt("errorCode", -1) > 0 && intent == null) {
                        responseAndClose.onError(bundle.getInt("errorCode"), bundle.getString("errorMessage"));
                    } else {
                        responseAndClose.onResult(bundle);
                    }
                } catch (RemoteException e) {
                    if (Log.isLoggable(BAccountManagerService.TAG, 2)) {
                        Log.v(BAccountManagerService.TAG, "failure while notifying response", e);
                    }
                }
            }
        }

        @Override // android.accounts.IAccountAuthenticatorResponse
        public void onRequestContinued() {
            this.mNumRequestContinued++;
        }

        public void onError(int i, String str) {
            this.mNumErrors++;
            IAccountManagerResponse responseAndClose = getResponseAndClose();
            if (responseAndClose != null) {
                if (Log.isLoggable(BAccountManagerService.TAG, 2)) {
                    Log.v(BAccountManagerService.TAG, getClass().getSimpleName() + " calling onError() on response " + responseAndClose);
                }
                try {
                    responseAndClose.onError(i, str);
                    return;
                } catch (RemoteException e) {
                    if (Log.isLoggable(BAccountManagerService.TAG, 2)) {
                        Log.v(BAccountManagerService.TAG, "Session.onError: caught RemoteException while responding", e);
                        return;
                    }
                    return;
                }
            }
            if (Log.isLoggable(BAccountManagerService.TAG, 2)) {
                Log.v(BAccountManagerService.TAG, "Session.onError: already closed");
            }
        }

        private boolean bindToAuthenticator(String str) {
            AuthenticatorInfo authenticatorInfo = BAccountManagerService.this.mAuthenticatorCache.authenticators.get(str);
            if (authenticatorInfo == null) {
                if (Log.isLoggable(BAccountManagerService.TAG, 2)) {
                    Log.v(BAccountManagerService.TAG, "there is no authenticator for " + str + ", bailing out");
                }
                return false;
            }
            Intent intent = new Intent();
            intent.setAction("android.accounts.AccountAuthenticator");
            ComponentName componentName = new ComponentName(authenticatorInfo.serviceInfo.packageName, authenticatorInfo.serviceInfo.name);
            intent.setComponent(componentName);
            intent.putExtra("_B_|_UserId", this.mAccounts.userId);
            if (Log.isLoggable(BAccountManagerService.TAG, 2)) {
                Log.v(BAccountManagerService.TAG, "performing bindService to " + componentName);
            }
            if (BAccountManagerService.this.mContext.bindService(intent, this, 1)) {
                return true;
            }
            if (Log.isLoggable(BAccountManagerService.TAG, 2)) {
                Log.v(BAccountManagerService.TAG, "bindService to " + componentName + " failed");
            }
            return false;
        }
    }

    private void onResult(IAccountManagerResponse iAccountManagerResponse, Bundle bundle) {
        if (bundle == null) {
            Log.e(TAG, "the result is unexpectedly null", new Exception());
        }
        if (Log.isLoggable(TAG, 2)) {
            Log.v(TAG, getClass().getSimpleName() + " calling onResult() on response " + iAccountManagerResponse);
        }
        try {
            iAccountManagerResponse.onResult(bundle);
        } catch (RemoteException e) {
            if (Log.isLoggable(TAG, 2)) {
                Log.v(TAG, "failure while notifying response", e);
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean updateLastAuthenticatedTime(BUserAccounts bUserAccounts, Account account) {
        bUserAccounts.updateLastAuthenticatedTime(account);
        return true;
    }

    private String getCallingPackageName() {
        int callingPid = Binder.getCallingPid();
        ProcessRecord processRecordFindProcessByPid = BProcessManagerService.get().findProcessByPid(callingPid);
        if (processRecordFindProcessByPid == null) {
            throw new IllegalArgumentException("ProcessRecord is null, PID: " + callingPid);
        }
        return processRecordFindProcessByPid.getPackageName();
    }
}
