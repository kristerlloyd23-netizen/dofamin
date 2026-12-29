package top.niunaijun.blackboxa.util;

import android.content.Context;
import android.content.Intent;
import androidx.core.content.pm.ShortcutInfoCompat;
import androidx.core.content.pm.ShortcutManagerCompat;
import androidx.core.graphics.drawable.DrawableKt;
import androidx.core.graphics.drawable.IconCompat;
import com.afollestad.materialdialogs.MaterialDialog;
import com.afollestad.materialdialogs.input.DialogInputExtKt;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import top.niunaijun.blackboxa.app.App;
import top.niunaijun.blackboxa.app.AppManager;
import top.niunaijun.blackboxa.bean.AppInfo;
import top.niunaijun.blackboxa.view.main.ShortcutActivity;
import top.niunaijun.blackboxa64.importer.R;

/* JADX INFO: compiled from: ShortcutUtil.kt */
/* JADX INFO: loaded from: classes2.dex */
@Metadata(bv = {1, 0, 3}, d1 = {"\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\bÆ\u0002\u0018\u00002\u00020\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0002J\u001e\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\b2\u0006\u0010\t\u001a\u00020\nJ\u0010\u0010\u000b\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u0006H\u0002¨\u0006\f"}, d2 = {"Ltop/niunaijun/blackboxa/util/ShortcutUtil;", "", "()V", "createShortcut", "", "context", "Landroid/content/Context;", "userID", "", "info", "Ltop/niunaijun/blackboxa/bean/AppInfo;", "showAllowPermissionDialog", "app_BlackBox64Release"}, k = 1, mv = {1, 4, 2})
public final class ShortcutUtil {
    public static final ShortcutUtil INSTANCE = new ShortcutUtil();

    private ShortcutUtil() {
    }

    public final void createShortcut(final Context context, final int userID, final AppInfo info) {
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(info, "info");
        if (ShortcutManagerCompat.isRequestPinShortcutSupported(context)) {
            final String str = info.getName() + userID;
            final Intent intentPutExtra = new Intent(context, (Class<?>) ShortcutActivity.class).setAction("android.intent.action.MAIN").putExtra("pkg", info.getPackageName()).putExtra("userId", userID);
            Intrinsics.checkNotNullExpressionValue(intentPutExtra, "Intent(context, Shortcut…utExtra(\"userId\", userID)");
            MaterialDialog materialDialog = new MaterialDialog(context, null, 2, null);
            MaterialDialog.title$default(materialDialog, Integer.valueOf(R.string.app_shortcut), null, 2, null);
            DialogInputExtKt.input(materialDialog, (249 & 1) != 0 ? (String) null : null, (249 & 2) != 0 ? (Integer) null : Integer.valueOf(R.string.shortcut_name), (249 & 4) != 0 ? (CharSequence) null : str, (249 & 8) != 0 ? (Integer) null : null, (249 & 16) != 0 ? 1 : 0, (249 & 32) != 0 ? (Integer) null : null, (249 & 64) == 0 ? false : true, (249 & 128) != 0 ? false : false, (249 & 256) != 0 ? (Function2) null : new Function2<MaterialDialog, CharSequence, Unit>() { // from class: top.niunaijun.blackboxa.util.ShortcutUtil$createShortcut$$inlined$show$lambda$1
                /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                {
                    super(2);
                }

                @Override // kotlin.jvm.functions.Function2
                public /* bridge */ /* synthetic */ Unit invoke(MaterialDialog materialDialog2, CharSequence charSequence) {
                    invoke2(materialDialog2, charSequence);
                    return Unit.INSTANCE;
                }

                /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
                public final void invoke2(MaterialDialog materialDialog2, CharSequence input) {
                    Intrinsics.checkNotNullParameter(materialDialog2, "<anonymous parameter 0>");
                    Intrinsics.checkNotNullParameter(input, "input");
                    ShortcutInfoCompat shortcutInfoCompatBuild = new ShortcutInfoCompat.Builder(context, info.getPackageName() + userID).setIntent(intentPutExtra).setShortLabel(input).setLongLabel(input).setIcon(IconCompat.createWithBitmap(DrawableKt.toBitmap$default(info.getIcon(), 0, 0, null, 7, null))).build();
                    Intrinsics.checkNotNullExpressionValue(shortcutInfoCompatBuild, "ShortcutInfoCompat.Build…                 .build()");
                    ShortcutManagerCompat.requestPinShortcut(context, shortcutInfoCompatBuild, null);
                    ShortcutUtil.INSTANCE.showAllowPermissionDialog(context);
                }
            });
            MaterialDialog.positiveButton$default(materialDialog, Integer.valueOf(R.string.done), null, null, 6, null);
            MaterialDialog.negativeButton$default(materialDialog, Integer.valueOf(R.string.cancel), null, null, 6, null);
            materialDialog.show();
            return;
        }
        ToastExKt.toast(R.string.cannot_create_shortcut);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void showAllowPermissionDialog(Context context) {
        if (AppManager.getMBlackBoxLoader().showShortcutPermissionDialog()) {
            MaterialDialog materialDialog = new MaterialDialog(context, null, 2, null);
            MaterialDialog.title$default(materialDialog, Integer.valueOf(R.string.try_add_shortcut), null, 2, null);
            MaterialDialog.message$default(materialDialog, Integer.valueOf(R.string.add_shortcut_fail_msg), null, null, 6, null);
            MaterialDialog.positiveButton$default(materialDialog, Integer.valueOf(R.string.done), null, null, 6, null);
            MaterialDialog.negativeButton$default(materialDialog, Integer.valueOf(R.string.permission_setting), null, new Function1<MaterialDialog, Unit>() { // from class: top.niunaijun.blackboxa.util.ShortcutUtil$showAllowPermissionDialog$1$1
                @Override // kotlin.jvm.functions.Function1
                public /* bridge */ /* synthetic */ Unit invoke(MaterialDialog materialDialog2) {
                    invoke2(materialDialog2);
                    return Unit.INSTANCE;
                }

                /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
                public final void invoke2(MaterialDialog it) {
                    Intrinsics.checkNotNullParameter(it, "it");
                    ContextUtil.INSTANCE.openAppSystemSettings(App.INSTANCE.getContext());
                }
            }, 2, null);
            MaterialDialog.neutralButton$default(materialDialog, Integer.valueOf(R.string.no_reminders), null, new Function1<MaterialDialog, Unit>() { // from class: top.niunaijun.blackboxa.util.ShortcutUtil$showAllowPermissionDialog$1$2
                @Override // kotlin.jvm.functions.Function1
                public /* bridge */ /* synthetic */ Unit invoke(MaterialDialog materialDialog2) {
                    invoke2(materialDialog2);
                    return Unit.INSTANCE;
                }

                /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
                public final void invoke2(MaterialDialog it) {
                    Intrinsics.checkNotNullParameter(it, "it");
                    AppManager.getMBlackBoxLoader().invalidShortcutPermissionDialog(false);
                }
            }, 2, null);
            materialDialog.show();
        }
    }
}
