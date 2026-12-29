package top.niunaijun.blackboxa.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.CheckBox;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.constraintlayout.widget.ConstraintLayout;
import androidx.viewbinding.ViewBinding;
import top.niunaijun.blackboxa64.importer.R;

/* JADX INFO: loaded from: classes2.dex */
public final class ItemXpBinding implements ViewBinding {
    public final TextView desc;
    public final CheckBox enable;
    public final ImageView icon;
    public final TextView name;
    private final ConstraintLayout rootView;
    public final LinearLayout textLayout;

    private ItemXpBinding(ConstraintLayout constraintLayout, TextView textView, CheckBox checkBox, ImageView imageView, TextView textView2, LinearLayout linearLayout) {
        this.rootView = constraintLayout;
        this.desc = textView;
        this.enable = checkBox;
        this.icon = imageView;
        this.name = textView2;
        this.textLayout = linearLayout;
    }

    @Override // androidx.viewbinding.ViewBinding
    public ConstraintLayout getRoot() {
        return this.rootView;
    }

    public static ItemXpBinding inflate(LayoutInflater layoutInflater) {
        return inflate(layoutInflater, null, false);
    }

    public static ItemXpBinding inflate(LayoutInflater layoutInflater, ViewGroup viewGroup, boolean z) {
        View viewInflate = layoutInflater.inflate(R.layout.item_xp, viewGroup, false);
        if (z) {
            viewGroup.addView(viewInflate);
        }
        return bind(viewInflate);
    }

    public static ItemXpBinding bind(View view) {
        int i = R.id.desc;
        TextView textView = (TextView) view.findViewById(R.id.desc);
        if (textView != null) {
            i = R.id.enable;
            CheckBox checkBox = (CheckBox) view.findViewById(R.id.enable);
            if (checkBox != null) {
                i = R.id.icon;
                ImageView imageView = (ImageView) view.findViewById(R.id.icon);
                if (imageView != null) {
                    i = R.id.name;
                    TextView textView2 = (TextView) view.findViewById(R.id.name);
                    if (textView2 != null) {
                        i = R.id.text_layout;
                        LinearLayout linearLayout = (LinearLayout) view.findViewById(R.id.text_layout);
                        if (linearLayout != null) {
                            return new ItemXpBinding((ConstraintLayout) view, textView, checkBox, imageView, textView2, linearLayout);
                        }
                    }
                }
            }
        }
        throw new NullPointerException("Missing required view with ID: ".concat(view.getResources().getResourceName(i)));
    }
}
