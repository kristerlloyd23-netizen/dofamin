package top.niunaijun.blackboxa.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.viewbinding.ViewBinding;
import com.othershe.cornerlabelview.CornerLabelView;
import top.niunaijun.blackboxa64.importer.R;

/* JADX INFO: loaded from: classes2.dex */
public final class ItemFakeBinding implements ViewBinding {
    public final CornerLabelView cornerLabel;
    public final TextView fakeLocation;
    public final ImageView icon;
    public final TextView name;
    private final LinearLayout rootView;

    private ItemFakeBinding(LinearLayout linearLayout, CornerLabelView cornerLabelView, TextView textView, ImageView imageView, TextView textView2) {
        this.rootView = linearLayout;
        this.cornerLabel = cornerLabelView;
        this.fakeLocation = textView;
        this.icon = imageView;
        this.name = textView2;
    }

    @Override // androidx.viewbinding.ViewBinding
    public LinearLayout getRoot() {
        return this.rootView;
    }

    public static ItemFakeBinding inflate(LayoutInflater layoutInflater) {
        return inflate(layoutInflater, null, false);
    }

    public static ItemFakeBinding inflate(LayoutInflater layoutInflater, ViewGroup viewGroup, boolean z) {
        View viewInflate = layoutInflater.inflate(R.layout.item_fake, viewGroup, false);
        if (z) {
            viewGroup.addView(viewInflate);
        }
        return bind(viewInflate);
    }

    public static ItemFakeBinding bind(View view) {
        int i = R.id.cornerLabel;
        CornerLabelView cornerLabelView = (CornerLabelView) view.findViewById(R.id.cornerLabel);
        if (cornerLabelView != null) {
            i = R.id.fakeLocation;
            TextView textView = (TextView) view.findViewById(R.id.fakeLocation);
            if (textView != null) {
                i = R.id.icon;
                ImageView imageView = (ImageView) view.findViewById(R.id.icon);
                if (imageView != null) {
                    i = R.id.name;
                    TextView textView2 = (TextView) view.findViewById(R.id.name);
                    if (textView2 != null) {
                        return new ItemFakeBinding((LinearLayout) view, cornerLabelView, textView, imageView, textView2);
                    }
                }
            }
        }
        throw new NullPointerException("Missing required view with ID: ".concat(view.getResources().getResourceName(i)));
    }
}
