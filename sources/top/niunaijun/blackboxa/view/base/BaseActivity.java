package top.niunaijun.blackboxa.view.base;

import android.view.View;
import androidx.appcompat.app.ActionBar;
import androidx.appcompat.app.AppCompatActivity;
import androidx.appcompat.widget.Toolbar;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: BaseActivity.kt */
/* JADX INFO: loaded from: classes2.dex */
@Metadata(bv = {1, 0, 3}, d1 = {"\u0000,\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000\b\u0016\u0018\u00002\u00020\u0001B\u0005¢\u0006\u0002\u0010\u0002J\b\u0010\u0003\u001a\u00020\u0004H\u0004J4\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\b2\u0006\u0010\t\u001a\u00020\u00042\b\b\u0002\u0010\n\u001a\u00020\u000b2\u0010\b\u0002\u0010\f\u001a\n\u0012\u0004\u0012\u00020\u0006\u0018\u00010\rH\u0004¨\u0006\u000e"}, d2 = {"Ltop/niunaijun/blackboxa/view/base/BaseActivity;", "Landroidx/appcompat/app/AppCompatActivity;", "()V", "currentUserID", "", "initToolbar", "", "toolbar", "Landroidx/appcompat/widget/Toolbar;", "title", "showBack", "", "onBack", "Lkotlin/Function0;", "app_BlackBox64Release"}, k = 1, mv = {1, 4, 2})
public class BaseActivity extends AppCompatActivity {
    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ void initToolbar$default(BaseActivity baseActivity, Toolbar toolbar, int i, boolean z, Function0 function0, int i2, Object obj) {
        if (obj != null) {
            throw new UnsupportedOperationException("Super calls with default arguments not supported in this target, function: initToolbar");
        }
        if ((i2 & 4) != 0) {
            z = false;
        }
        if ((i2 & 8) != 0) {
            function0 = (Function0) null;
        }
        baseActivity.initToolbar(toolbar, i, z, function0);
    }

    protected final void initToolbar(final Toolbar toolbar, int title, boolean showBack, final Function0<Unit> onBack) {
        ActionBar supportActionBar;
        Intrinsics.checkNotNullParameter(toolbar, "toolbar");
        setSupportActionBar(toolbar);
        toolbar.setTitle(title);
        if (!showBack || (supportActionBar = getSupportActionBar()) == null) {
            return;
        }
        supportActionBar.setDisplayHomeAsUpEnabled(true);
        toolbar.setNavigationOnClickListener(new View.OnClickListener() { // from class: top.niunaijun.blackboxa.view.base.BaseActivity$initToolbar$$inlined$let$lambda$1
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                Function0 function0 = onBack;
                if (function0 != null) {
                    function0.invoke();
                }
                this.this$0.finish();
            }
        });
    }

    protected final int currentUserID() {
        return getIntent().getIntExtra("userID", 0);
    }
}
