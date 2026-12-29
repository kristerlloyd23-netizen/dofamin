package cbfg.rvadapter;

import android.view.View;
import androidx.recyclerview.widget.RecyclerView;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: RVHolder.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u00004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u0002\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\b&\u0018\u0000*\b\b\u0000\u0010\u0001*\u00020\u00022\u00020\u0003B\r\u0012\u0006\u0010\u0004\u001a\u00020\u0005¢\u0006\u0002\u0010\u0006J)\u0010\u0007\u001a\u00020\b2\u0006\u0010\t\u001a\u00028\u00002\u0006\u0010\n\u001a\u00020\u000b2\n\b\u0002\u0010\f\u001a\u0004\u0018\u00010\u0002H&¢\u0006\u0002\u0010\rJ\u001c\u0010\u000e\u001a\u00020\b2\b\u0010\u000f\u001a\u0004\u0018\u00010\u00102\b\u0010\u0011\u001a\u0004\u0018\u00010\u0012H\u0016¨\u0006\u0013"}, d2 = {"Lcbfg/rvadapter/RVHolder;", "T", "", "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;", "itemView", "Landroid/view/View;", "(Landroid/view/View;)V", "setContent", "", "item", "isSelected", "", "payload", "(Ljava/lang/Object;ZLjava/lang/Object;)V", "setListeners", "itemClickListener", "Landroid/view/View$OnClickListener;", "itemLongClickListener", "Landroid/view/View$OnLongClickListener;", "adapter_release"}, k = 1, mv = {1, 5, 1}, xi = 48)
public abstract class RVHolder<T> extends RecyclerView.ViewHolder {
    public abstract void setContent(T item, boolean isSelected, Object payload);

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public RVHolder(View itemView) {
        super(itemView);
        Intrinsics.checkNotNullParameter(itemView, "itemView");
    }

    public static /* synthetic */ void setContent$default(RVHolder rVHolder, Object obj, boolean z, Object obj2, int i, Object obj3) {
        if (obj3 != null) {
            throw new UnsupportedOperationException("Super calls with default arguments not supported in this target, function: setContent");
        }
        if ((i & 4) != 0) {
            obj2 = null;
        }
        rVHolder.setContent(obj, z, obj2);
    }

    public void setListeners(View.OnClickListener itemClickListener, View.OnLongClickListener itemLongClickListener) {
        this.itemView.setOnClickListener(itemClickListener);
        this.itemView.setOnLongClickListener(itemLongClickListener);
    }
}
