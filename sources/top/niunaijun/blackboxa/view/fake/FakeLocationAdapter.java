package top.niunaijun.blackboxa.view.fake;

import android.view.View;
import android.view.ViewGroup;
import android.widget.TextView;
import cbfg.rvadapter.RVHolder;
import cbfg.rvadapter.RVHolderFactory;
import com.othershe.cornerlabelview.CornerLabelView;
import java.util.Arrays;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.StringCompanionObject;
import top.niunaijun.blackbox.entity.location.BLocation;
import top.niunaijun.blackboxa.bean.FakeLocationBean;
import top.niunaijun.blackboxa.databinding.ItemFakeBinding;
import top.niunaijun.blackboxa.util.ResUtilKt;
import top.niunaijun.blackboxa64.importer.R;

/* JADX INFO: compiled from: FakeLocationAdapter.kt */
/* JADX INFO: loaded from: classes2.dex */
@Metadata(bv = {1, 0, 3}, d1 = {"\u0000$\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\u0003\u0018\u00002\u00020\u0001:\u0001\u000bB\u0005¢\u0006\u0002\u0010\u0002J*\u0010\u0003\u001a\n\u0012\u0006\b\u0001\u0012\u00020\u00050\u00042\b\u0010\u0006\u001a\u0004\u0018\u00010\u00072\u0006\u0010\b\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u0005H\u0016¨\u0006\f"}, d2 = {"Ltop/niunaijun/blackboxa/view/fake/FakeLocationAdapter;", "Lcbfg/rvadapter/RVHolderFactory;", "()V", "createViewHolder", "Lcbfg/rvadapter/RVHolder;", "", "parent", "Landroid/view/ViewGroup;", "viewType", "", "item", "FakeLocationVH", "app_BlackBox64Release"}, k = 1, mv = {1, 4, 2})
public final class FakeLocationAdapter extends RVHolderFactory {
    @Override // cbfg.rvadapter.RVHolderFactory
    public RVHolder<? extends Object> createViewHolder(ViewGroup parent, int viewType, Object item) {
        Intrinsics.checkNotNullParameter(item, "item");
        return new FakeLocationVH(inflate(R.layout.item_fake, parent));
    }

    /* JADX INFO: compiled from: FakeLocationAdapter.kt */
    @Metadata(bv = {1, 0, 3}, d1 = {"\u00000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0000\n\u0000\u0018\u00002\b\u0012\u0004\u0012\u00020\u00020\u0001B\r\u0012\u0006\u0010\u0003\u001a\u00020\u0004¢\u0006\u0002\u0010\u0005J\"\u0010\b\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u00022\u0006\u0010\u000b\u001a\u00020\f2\b\u0010\r\u001a\u0004\u0018\u00010\u000eH\u0016R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\u000f"}, d2 = {"Ltop/niunaijun/blackboxa/view/fake/FakeLocationAdapter$FakeLocationVH;", "Lcbfg/rvadapter/RVHolder;", "Ltop/niunaijun/blackboxa/bean/FakeLocationBean;", "itemView", "Landroid/view/View;", "(Landroid/view/View;)V", "binding", "Ltop/niunaijun/blackboxa/databinding/ItemFakeBinding;", "setContent", "", "item", "isSelected", "", "payload", "", "app_BlackBox64Release"}, k = 1, mv = {1, 4, 2})
    public static final class FakeLocationVH extends RVHolder<FakeLocationBean> {
        private final ItemFakeBinding binding;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public FakeLocationVH(View itemView) {
            super(itemView);
            Intrinsics.checkNotNullParameter(itemView, "itemView");
            ItemFakeBinding itemFakeBindingBind = ItemFakeBinding.bind(itemView);
            Intrinsics.checkNotNullExpressionValue(itemFakeBindingBind, "ItemFakeBinding.bind(itemView)");
            this.binding = itemFakeBindingBind;
        }

        @Override // cbfg.rvadapter.RVHolder
        public void setContent(FakeLocationBean item, boolean isSelected, Object payload) {
            Intrinsics.checkNotNullParameter(item, "item");
            this.binding.icon.setImageDrawable(item.getIcon());
            TextView textView = this.binding.name;
            Intrinsics.checkNotNullExpressionValue(textView, "binding.name");
            textView.setText(item.getName());
            if (item.getFakeLocation() == null || item.getFakeLocationPattern() == 0) {
                TextView textView2 = this.binding.fakeLocation;
                Intrinsics.checkNotNullExpressionValue(textView2, "binding.fakeLocation");
                textView2.setText(ResUtilKt.getString(R.string.real_location, new String[0]));
            } else {
                TextView textView3 = this.binding.fakeLocation;
                Intrinsics.checkNotNullExpressionValue(textView3, "binding.fakeLocation");
                StringCompanionObject stringCompanionObject = StringCompanionObject.INSTANCE;
                BLocation fakeLocation = item.getFakeLocation();
                Intrinsics.checkNotNull(fakeLocation);
                BLocation fakeLocation2 = item.getFakeLocation();
                Intrinsics.checkNotNull(fakeLocation2);
                String str = String.format("%f, %f", Arrays.copyOf(new Object[]{Double.valueOf(fakeLocation.getLatitude()), Double.valueOf(fakeLocation2.getLongitude())}, 2));
                Intrinsics.checkNotNullExpressionValue(str, "java.lang.String.format(format, *args)");
                textView3.setText(str);
            }
            CornerLabelView cornerLabelView = this.binding.cornerLabel;
            Intrinsics.checkNotNullExpressionValue(cornerLabelView, "binding.cornerLabel");
            cornerLabelView.setVisibility(0);
        }
    }
}
