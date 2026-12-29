package top.niunaijun.blackboxa.view.gms;

import android.view.View;
import android.view.ViewGroup;
import android.widget.CompoundButton;
import android.widget.Switch;
import android.widget.TextView;
import cbfg.rvadapter.RVHolder;
import cbfg.rvadapter.RVHolderFactory;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;
import top.niunaijun.blackboxa.bean.GmsBean;
import top.niunaijun.blackboxa.databinding.ItemGmsBinding;
import top.niunaijun.blackboxa64.importer.R;

/* JADX INFO: compiled from: GmsAdapter.kt */
/* JADX INFO: loaded from: classes2.dex */
@Metadata(bv = {1, 0, 3}, d1 = {"\u0000$\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\u0003\u0018\u00002\u00020\u0001:\u0001\u000bB\u0005¢\u0006\u0002\u0010\u0002J*\u0010\u0003\u001a\n\u0012\u0006\b\u0001\u0012\u00020\u00050\u00042\b\u0010\u0006\u001a\u0004\u0018\u00010\u00072\u0006\u0010\b\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u0005H\u0016¨\u0006\f"}, d2 = {"Ltop/niunaijun/blackboxa/view/gms/GmsAdapter;", "Lcbfg/rvadapter/RVHolderFactory;", "()V", "createViewHolder", "Lcbfg/rvadapter/RVHolder;", "", "parent", "Landroid/view/ViewGroup;", "viewType", "", "item", "GmsVH", "app_BlackBox64Release"}, k = 1, mv = {1, 4, 2})
public final class GmsAdapter extends RVHolderFactory {
    @Override // cbfg.rvadapter.RVHolderFactory
    public RVHolder<? extends Object> createViewHolder(ViewGroup parent, int viewType, Object item) {
        Intrinsics.checkNotNullParameter(item, "item");
        return new GmsVH(inflate(R.layout.item_gms, parent));
    }

    /* JADX INFO: compiled from: GmsAdapter.kt */
    @Metadata(bv = {1, 0, 3}, d1 = {"\u00000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0000\n\u0000\u0018\u00002\b\u0012\u0004\u0012\u00020\u00020\u0001B\r\u0012\u0006\u0010\u0003\u001a\u00020\u0004¢\u0006\u0002\u0010\u0005J\"\u0010\b\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u00022\u0006\u0010\u000b\u001a\u00020\f2\b\u0010\r\u001a\u0004\u0018\u00010\u000eH\u0016R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\u000f"}, d2 = {"Ltop/niunaijun/blackboxa/view/gms/GmsAdapter$GmsVH;", "Lcbfg/rvadapter/RVHolder;", "Ltop/niunaijun/blackboxa/bean/GmsBean;", "itemView", "Landroid/view/View;", "(Landroid/view/View;)V", "binding", "Ltop/niunaijun/blackboxa/databinding/ItemGmsBinding;", "setContent", "", "item", "isSelected", "", "payload", "", "app_BlackBox64Release"}, k = 1, mv = {1, 4, 2})
    public static final class GmsVH extends RVHolder<GmsBean> {
        private final ItemGmsBinding binding;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public GmsVH(View itemView) {
            super(itemView);
            Intrinsics.checkNotNullParameter(itemView, "itemView");
            ItemGmsBinding itemGmsBindingBind = ItemGmsBinding.bind(itemView);
            Intrinsics.checkNotNullExpressionValue(itemGmsBindingBind, "ItemGmsBinding.bind(itemView)");
            this.binding = itemGmsBindingBind;
        }

        @Override // cbfg.rvadapter.RVHolder
        public void setContent(GmsBean item, boolean isSelected, Object payload) {
            Intrinsics.checkNotNullParameter(item, "item");
            TextView textView = this.binding.tvTitle;
            Intrinsics.checkNotNullExpressionValue(textView, "binding.tvTitle");
            textView.setText(item.getUserName());
            Switch r2 = this.binding.checkbox;
            Intrinsics.checkNotNullExpressionValue(r2, "binding.checkbox");
            r2.setChecked(item.isInstalledGms());
            this.binding.checkbox.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: top.niunaijun.blackboxa.view.gms.GmsAdapter$GmsVH$setContent$1
                @Override // android.widget.CompoundButton.OnCheckedChangeListener
                public final void onCheckedChanged(CompoundButton buttonView, boolean z) {
                    Intrinsics.checkNotNullExpressionValue(buttonView, "buttonView");
                    if (buttonView.isPressed()) {
                        this.this$0.binding.getRoot().performClick();
                    }
                }
            });
        }
    }
}
