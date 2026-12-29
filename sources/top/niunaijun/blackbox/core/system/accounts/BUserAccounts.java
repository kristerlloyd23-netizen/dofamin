package top.niunaijun.blackbox.core.system.accounts;

import android.accounts.Account;
import android.os.Parcel;
import android.os.Parcelable;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes2.dex */
public class BUserAccounts implements Parcelable {
    public static final Parcelable.Creator<BUserAccounts> CREATOR = new Parcelable.Creator<BUserAccounts>() { // from class: top.niunaijun.blackbox.core.system.accounts.BUserAccounts.1
        @Override // android.os.Parcelable.Creator
        public BUserAccounts createFromParcel(Parcel parcel) {
            return new BUserAccounts(parcel);
        }

        @Override // android.os.Parcelable.Creator
        public BUserAccounts[] newArray(int i) {
            return new BUserAccounts[i];
        }
    };
    public List<BAccount> accounts;
    public final Object lock;
    public int userId;

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public Account[] toAccounts() {
        ArrayList arrayList = new ArrayList();
        Iterator<BAccount> it = this.accounts.iterator();
        while (it.hasNext()) {
            arrayList.add(it.next().account);
        }
        return (Account[]) arrayList.toArray(new Account[0]);
    }

    public BAccount addAccount(Account account) {
        BAccount bAccount = new BAccount();
        bAccount.account = account;
        this.accounts.add(bAccount);
        return bAccount;
    }

    public BAccount getAccount(Account account) {
        for (BAccount bAccount : this.accounts) {
            if (bAccount.isMatch(account)) {
                return bAccount;
            }
        }
        return null;
    }

    public boolean delAccount(Account account) {
        return this.accounts.remove(getAccount(account));
    }

    public Map<String, Integer> getVisibility(Account account) {
        BAccount account2 = getAccount(account);
        if (account2 == null) {
            return new HashMap();
        }
        return account2.visibility;
    }

    public Map<String, String> getAccountUserData(Account account) {
        BAccount account2 = getAccount(account);
        if (account2 == null) {
            return new HashMap();
        }
        return account2.accountUserData;
    }

    public Map<String, String> getAuthToken(Account account) {
        BAccount account2 = getAccount(account);
        if (account2 == null) {
            return new HashMap();
        }
        return account2.authTokens;
    }

    public Account[] getAccountsByType(String str) {
        ArrayList arrayList = new ArrayList();
        for (BAccount bAccount : this.accounts) {
            if (bAccount.account.type.equals(str)) {
                arrayList.add(bAccount.account);
            }
        }
        return (Account[]) arrayList.toArray(new Account[0]);
    }

    public void updateLastAuthenticatedTime(Account account) {
        BAccount account2 = getAccount(account);
        if (account2 != null) {
            account2.updateLastAuthenticatedTime = System.currentTimeMillis();
        }
    }

    public long findAccountLastAuthenticatedTime(Account account) {
        BAccount account2 = getAccount(account);
        if (account2 != null) {
            return account2.updateLastAuthenticatedTime;
        }
        return -1L;
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        parcel.writeInt(this.userId);
        parcel.writeTypedList(this.accounts);
    }

    public void readFromParcel(Parcel parcel) {
        this.userId = parcel.readInt();
        this.accounts = parcel.createTypedArrayList(BAccount.CREATOR);
    }

    public BUserAccounts() {
        this.lock = new Object();
        this.accounts = new ArrayList();
    }

    protected BUserAccounts(Parcel parcel) {
        this.lock = new Object();
        this.accounts = new ArrayList();
        this.userId = parcel.readInt();
        this.accounts = parcel.createTypedArrayList(BAccount.CREATOR);
    }
}
