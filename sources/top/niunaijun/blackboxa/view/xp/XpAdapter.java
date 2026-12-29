package top.niunaijun.blackboxa.view.xp;

import android.view.View;
import android.view.ViewGroup;
import android.widget.CheckBox;
import android.widget.CompoundButton;
import android.widget.TextView;
import cbfg.rvadapter.RVHolder;
import cbfg.rvadapter.RVHolderFactory;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;
import top.niunaijun.blackboxa.bean.XpModuleInfo;
import top.niunaijun.blackboxa.databinding.ItemXpBinding;
import top.niunaijun.blackboxa64.importer.R;

/* JADX INFO: compiled from: XpAdapter.kt */
/* JADX INFO: loaded from: classes2.dex */
@Metadata(bv = {1, 0, 3}, d1 = {"\u0000$\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\u0003\u0018\u00002\u00020\u0001:\u0001\u000bB\u0005¢\u0006\u0002\u0010\u0002J*\u0010\u0003\u001a\n\u0012\u0006\b\u0001\u0012\u00020\u00050\u00042\b\u0010\u0006\u001a\u0004\u0018\u00010\u00072\u0006\u0010\b\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u0005H\u0016¨\u0006\f"}, d2 = {"Ltop/niunaijun/blackboxa/view/xp/XpAdapter;", "Lcbfg/rvadapter/RVHolderFactory;", "()V", "createViewHolder", "Lcbfg/rvadapter/RVHolder;", "", "parent", "Landroid/view/ViewGroup;", "viewType", "", "item", "XpVH", "app_BlackBox64Release"}, k = 1, mv = {1, 4, 2})
public final class XpAdapter extends RVHolderFactory {
    @Override // cbfg.rvadapter.RVHolderFactory
    public RVHolder<? extends Object> createViewHolder(ViewGroup parent, int viewType, Object item) {
        Intrinsics.checkNotNullParameter(item, "item");
        return new XpVH(inflate(R.layout.item_xp, parent));
    }

    /* JADX INFO: compiled from: XpAdapter.kt */
    @Metadata(bv = {1, 0, 3}, d1 = {"\u00000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0000\n\u0000\u0018\u00002\b\u0012\u0004\u0012\u00020\u00020\u0001B\r\u0012\u0006\u0010\u0003\u001a\u00020\u0004¢\u0006\u0002\u0010\u0005J\"\u0010\b\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u00022\u0006\u0010\u000b\u001a\u00020\f2\b\u0010\r\u001a\u0004\u0018\u00010\u000eH\u0016R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\u000f"}, d2 = {"Ltop/niunaijun/blackboxa/view/xp/XpAdapter$XpVH;", "Lcbfg/rvadapter/RVHolder;", "Ltop/niunaijun/blackboxa/bean/XpModuleInfo;", "itemView", "Landroid/view/View;", "(Landroid/view/View;)V", "binding", "Ltop/niunaijun/blackboxa/databinding/ItemXpBinding;", "setContent", "", "item", "isSelected", "", "payload", "", "app_BlackBox64Release"}, k = 1, mv = {1, 4, 2})
    public static final class XpVH extends RVHolder<XpModuleInfo> {
        private final ItemXpBinding binding;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public XpVH(View itemView) {
            super(itemView);
            Intrinsics.checkNotNullParameter(itemView, "itemView");
            ItemXpBinding itemXpBindingBind = ItemXpBinding.bind(itemView);
            Intrinsics.checkNotNullExpressionValue(itemXpBindingBind, "ItemXpBinding.bind(itemView)");
            this.binding = itemXpBindingBind;
        }

        @Override // cbfg.rvadapter.RVHolder
        public void setContent(XpModuleInfo item, boolean isSelected, Object payload) {
            Intrinsics.checkNotNullParameter(item, "item");
            this.binding.icon.setImageDrawable(item.getIcon());
            TextView textView = this.binding.name;
            Intrinsics.checkNotNullExpressionValue(textView, "binding.name");
            textView.setText(item.getName());
            TextView textView2 = this.binding.desc;
            Intrinsics.checkNotNullExpressionValue(textView2, "binding.desc");
            textView2.setText(item.getDesc());
            CheckBox checkBox = this.binding.enable;
            Intrinsics.checkNotNullExpressionValue(checkBox, "binding.enable");
            checkBox.setChecked(item.getEnable());
            this.binding.enable.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: top.niunaijun.blackboxa.view.xp.XpAdapter$XpVH$setContent$1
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
