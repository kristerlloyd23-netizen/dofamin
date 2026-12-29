package cbfg.rvadapter;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: RVHolderFactory.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u00000\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0002\b&\u0018\u00002\u00020\u0001B\u0005¢\u0006\u0002\u0010\u0002J*\u0010\t\u001a\n\u0012\u0006\b\u0001\u0012\u00020\u00010\n2\b\u0010\u000b\u001a\u0004\u0018\u00010\f2\u0006\u0010\r\u001a\u00020\u000e2\u0006\u0010\u000f\u001a\u00020\u0001H&J\u0018\u0010\u0010\u001a\u00020\u000e2\u0006\u0010\u0011\u001a\u00020\u000e2\u0006\u0010\u000f\u001a\u00020\u0001H\u0016J\u001c\u0010\u0012\u001a\u00020\u00132\b\b\u0001\u0010\u0014\u001a\u00020\u000e2\b\u0010\u000b\u001a\u0004\u0018\u00010\fH\u0004R\u001a\u0010\u0003\u001a\u00020\u0004X\u0080.¢\u0006\u000e\n\u0000\u001a\u0004\b\u0005\u0010\u0006\"\u0004\b\u0007\u0010\b¨\u0006\u0015"}, d2 = {"Lcbfg/rvadapter/RVHolderFactory;", "", "()V", "inflater", "Landroid/view/LayoutInflater;", "getInflater$adapter_release", "()Landroid/view/LayoutInflater;", "setInflater$adapter_release", "(Landroid/view/LayoutInflater;)V", "createViewHolder", "Lcbfg/rvadapter/RVHolder;", "parent", "Landroid/view/ViewGroup;", "viewType", "", "item", "getItemViewType", "position", "inflate", "Landroid/view/View;", "layoutRes", "adapter_release"}, k = 1, mv = {1, 5, 1}, xi = 48)
public abstract class RVHolderFactory {
    public LayoutInflater inflater;

    public abstract RVHolder<? extends Object> createViewHolder(ViewGroup parent, int viewType, Object item);

    public int getItemViewType(int position, Object item) {
        Intrinsics.checkNotNullParameter(item, "item");
        return -1;
    }

    public final LayoutInflater getInflater$adapter_release() {
        LayoutInflater layoutInflater = this.inflater;
        if (layoutInflater != null) {
            return layoutInflater;
        }
        Intrinsics.throwUninitializedPropertyAccessException("inflater");
        throw null;
    }

    public final void setInflater$adapter_release(LayoutInflater layoutInflater) {
        Intrinsics.checkNotNullParameter(layoutInflater, "<set-?>");
        this.inflater = layoutInflater;
    }

    protected final View inflate(int layoutRes, ViewGroup parent) {
        View viewInflate = getInflater$adapter_release().inflate(layoutRes, parent, false);
        Intrinsics.checkNotNullExpressionValue(viewInflate, "inflater.inflate(layoutRes, parent, false)");
        return viewInflate;
    }
}
