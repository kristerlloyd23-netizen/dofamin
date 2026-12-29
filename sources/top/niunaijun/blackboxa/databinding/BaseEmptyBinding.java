package top.niunaijun.blackboxa.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import androidx.viewbinding.ViewBinding;
import top.niunaijun.blackboxa64.importer.R;

/* JADX INFO: loaded from: classes2.dex */
public final class BaseEmptyBinding implements ViewBinding {
    private final LinearLayout rootView;

    private BaseEmptyBinding(LinearLayout linearLayout) {
        this.rootView = linearLayout;
    }

    @Override // androidx.viewbinding.ViewBinding
    public LinearLayout getRoot() {
        return this.rootView;
    }

    public static BaseEmptyBinding inflate(LayoutInflater layoutInflater) {
        return inflate(layoutInflater, null, false);
    }

    public static BaseEmptyBinding inflate(LayoutInflater layoutInflater, ViewGroup viewGroup, boolean z) {
        View viewInflate = layoutInflater.inflate(R.layout.base_empty, viewGroup, false);
        if (z) {
            viewGroup.addView(viewInflate);
        }
        return bind(viewInflate);
    }

    public static BaseEmptyBinding bind(View view) {
        if (view == null) {
            throw new NullPointerException("rootView");
        }
        return new BaseEmptyBinding((LinearLayout) view);
    }
}
