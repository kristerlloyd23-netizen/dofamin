package top.niunaijun.blackboxa.view.setting;

import android.content.Context;
import android.content.Intent;
import android.os.Bundle;
import androidx.preference.Preference;
import androidx.preference.PreferenceFragmentCompat;
import androidx.preference.SwitchPreferenceCompat;
import kotlin.Metadata;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.internal.Intrinsics;
import top.niunaijun.blackbox.BlackBoxCore;
import top.niunaijun.blackboxa.app.AppManager;
import top.niunaijun.blackboxa.util.ToastExKt;
import top.niunaijun.blackboxa.view.gms.GmsManagerActivity;
import top.niunaijun.blackboxa.view.xp.XpActivity;
import top.niunaijun.blackboxa64.importer.R;

/* JADX INFO: compiled from: SettingFragment.kt */
/* JADX INFO: loaded from: classes2.dex */
@Metadata(bv = {1, 0, 3}, d1 = {"\u00004\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\u0018\u00002\u00020\u0001B\u0005¢\u0006\u0002\u0010\u0002J\b\u0010\u0007\u001a\u00020\bH\u0002J\u0016\u0010\t\u001a\u00020\b2\f\u0010\n\u001a\b\u0012\u0004\u0012\u00020\u00060\u000bH\u0002J\u001c\u0010\f\u001a\u00020\b2\b\u0010\r\u001a\u0004\u0018\u00010\u000e2\b\u0010\u000f\u001a\u0004\u0018\u00010\u0010H\u0016R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082.¢\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082.¢\u0006\u0002\n\u0000¨\u0006\u0011"}, d2 = {"Ltop/niunaijun/blackboxa/view/setting/SettingFragment;", "Landroidx/preference/PreferenceFragmentCompat;", "()V", "xpEnable", "Landroidx/preference/SwitchPreferenceCompat;", "xpModule", "Landroidx/preference/Preference;", "initGms", "", "invalidHideState", "block", "Lkotlin/Function0;", "onCreatePreferences", "savedInstanceState", "Landroid/os/Bundle;", "rootKey", "", "app_BlackBox64Release"}, k = 1, mv = {1, 4, 2})
public final class SettingFragment extends PreferenceFragmentCompat {
    private SwitchPreferenceCompat xpEnable;
    private Preference xpModule;

    @Override // androidx.preference.PreferenceFragmentCompat
    public void onCreatePreferences(Bundle savedInstanceState, String rootKey) {
        setPreferencesFromResource(R.xml.setting, rootKey);
        Preference preferenceFindPreference = findPreference("xp_enable");
        Intrinsics.checkNotNull(preferenceFindPreference);
        SwitchPreferenceCompat switchPreferenceCompat = (SwitchPreferenceCompat) preferenceFindPreference;
        this.xpEnable = switchPreferenceCompat;
        if (switchPreferenceCompat == null) {
            Intrinsics.throwUninitializedPropertyAccessException("xpEnable");
        }
        BlackBoxCore blackBoxCore = BlackBoxCore.get();
        Intrinsics.checkNotNullExpressionValue(blackBoxCore, "BlackBoxCore.get()");
        switchPreferenceCompat.setChecked(blackBoxCore.isXPEnable());
        SwitchPreferenceCompat switchPreferenceCompat2 = this.xpEnable;
        if (switchPreferenceCompat2 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("xpEnable");
        }
        switchPreferenceCompat2.setOnPreferenceChangeListener(new Preference.OnPreferenceChangeListener() { // from class: top.niunaijun.blackboxa.view.setting.SettingFragment.onCreatePreferences.1
            @Override // androidx.preference.Preference.OnPreferenceChangeListener
            public final boolean onPreferenceChange(Preference preference, Object obj) {
                BlackBoxCore blackBoxCore2 = BlackBoxCore.get();
                Intrinsics.checkNotNullExpressionValue(blackBoxCore2, "BlackBoxCore.get()");
                blackBoxCore2.setXPEnable(Intrinsics.areEqual(obj, (Object) true));
                return true;
            }
        });
        Preference preferenceFindPreference2 = findPreference("xp_module");
        Intrinsics.checkNotNull(preferenceFindPreference2);
        this.xpModule = preferenceFindPreference2;
        if (preferenceFindPreference2 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("xpModule");
        }
        preferenceFindPreference2.setOnPreferenceClickListener(new Preference.OnPreferenceClickListener() { // from class: top.niunaijun.blackboxa.view.setting.SettingFragment.onCreatePreferences.2
            @Override // androidx.preference.Preference.OnPreferenceClickListener
            public final boolean onPreferenceClick(Preference preference) {
                SettingFragment.this.requireContext().startActivity(new Intent(SettingFragment.this.requireActivity(), (Class<?>) XpActivity.class));
                return true;
            }
        });
        initGms();
        invalidHideState(new Function0<Preference>() { // from class: top.niunaijun.blackboxa.view.setting.SettingFragment.onCreatePreferences.3
            {
                super(0);
            }

            /* JADX WARN: Can't rename method to resolve collision */
            @Override // kotlin.jvm.functions.Function0
            public final Preference invoke() {
                Preference preferenceFindPreference3 = SettingFragment.this.findPreference("xp_hide");
                Intrinsics.checkNotNull(preferenceFindPreference3);
                preferenceFindPreference3.setDefaultValue(Boolean.valueOf(AppManager.getMBlackBoxLoader().hideXposed()));
                return preferenceFindPreference3;
            }
        });
        invalidHideState(new Function0<Preference>() { // from class: top.niunaijun.blackboxa.view.setting.SettingFragment.onCreatePreferences.4
            {
                super(0);
            }

            /* JADX WARN: Can't rename method to resolve collision */
            @Override // kotlin.jvm.functions.Function0
            public final Preference invoke() {
                Preference preferenceFindPreference3 = SettingFragment.this.findPreference("root_hide");
                Intrinsics.checkNotNull(preferenceFindPreference3);
                preferenceFindPreference3.setDefaultValue(Boolean.valueOf(AppManager.getMBlackBoxLoader().hideRoot()));
                return preferenceFindPreference3;
            }
        });
        invalidHideState(new Function0<Preference>() { // from class: top.niunaijun.blackboxa.view.setting.SettingFragment.onCreatePreferences.5
            {
                super(0);
            }

            /* JADX WARN: Can't rename method to resolve collision */
            @Override // kotlin.jvm.functions.Function0
            public final Preference invoke() {
                Preference preferenceFindPreference3 = SettingFragment.this.findPreference("daemon_enable");
                Intrinsics.checkNotNull(preferenceFindPreference3);
                preferenceFindPreference3.setDefaultValue(Boolean.valueOf(AppManager.getMBlackBoxLoader().daemonEnable()));
                return preferenceFindPreference3;
            }
        });
    }

    private final void initGms() {
        Preference preferenceFindPreference = findPreference("gms_manager");
        Intrinsics.checkNotNull(preferenceFindPreference);
        BlackBoxCore blackBoxCore = BlackBoxCore.get();
        Intrinsics.checkNotNullExpressionValue(blackBoxCore, "BlackBoxCore.get()");
        if (blackBoxCore.isSupportGms()) {
            preferenceFindPreference.setOnPreferenceClickListener(new Preference.OnPreferenceClickListener() { // from class: top.niunaijun.blackboxa.view.setting.SettingFragment.initGms.1
                @Override // androidx.preference.Preference.OnPreferenceClickListener
                public final boolean onPreferenceClick(Preference preference) {
                    GmsManagerActivity.Companion companion = GmsManagerActivity.INSTANCE;
                    Context contextRequireContext = SettingFragment.this.requireContext();
                    Intrinsics.checkNotNullExpressionValue(contextRequireContext, "requireContext()");
                    companion.start(contextRequireContext);
                    return true;
                }
            });
        } else {
            preferenceFindPreference.setSummary(getString(R.string.no_gms));
            preferenceFindPreference.setEnabled(false);
        }
    }

    private final void invalidHideState(Function0<? extends Preference> block) {
        block.invoke().setOnPreferenceChangeListener(new Preference.OnPreferenceChangeListener() { // from class: top.niunaijun.blackboxa.view.setting.SettingFragment.invalidHideState.1
            @Override // androidx.preference.Preference.OnPreferenceChangeListener
            public final boolean onPreferenceChange(Preference preference, Object obj) {
                boolean zAreEqual = Intrinsics.areEqual(obj, (Object) true);
                Intrinsics.checkNotNullExpressionValue(preference, "preference");
                String key = preference.getKey();
                if (key != null) {
                    int iHashCode = key.hashCode();
                    if (iHashCode != -1871306199) {
                        if (iHashCode == -867347841) {
                            if (key.equals("root_hide")) {
                                AppManager.getMBlackBoxLoader().invalidHideRoot(zAreEqual);
                            }
                        } else if (iHashCode == 393244574 && key.equals("daemon_enable")) {
                            AppManager.getMBlackBoxLoader().invalidDaemonEnable(zAreEqual);
                        }
                    } else if (key.equals("xp_hide")) {
                        AppManager.getMBlackBoxLoader().invalidHideXposed(zAreEqual);
                    }
                }
                ToastExKt.toast(R.string.restart_module);
                return true;
            }
        });
    }
}
