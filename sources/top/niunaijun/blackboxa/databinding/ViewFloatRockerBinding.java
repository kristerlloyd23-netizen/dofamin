package top.niunaijun.blackboxa.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import androidx.constraintlayout.widget.ConstraintLayout;
import androidx.viewbinding.ViewBinding;
import top.niunaijun.blackboxa.widget.RockerView;
import top.niunaijun.blackboxa64.importer.R;

/* JADX INFO: loaded from: classes2.dex */
public final class ViewFloatRockerBinding implements ViewBinding {
    public final RockerView rocker;
    private final ConstraintLayout rootView;

    private ViewFloatRockerBinding(ConstraintLayout constraintLayout, RockerView rockerView) {
        this.rootView = constraintLayout;
        this.rocker = rockerView;
    }

    @Override // androidx.viewbinding.ViewBinding
    public ConstraintLayout getRoot() {
        return this.rootView;
    }

    public static ViewFloatRockerBinding inflate(LayoutInflater layoutInflater) {
        return inflate(layoutInflater, null, false);
    }

    public static ViewFloatRockerBinding inflate(LayoutInflater layoutInflater, ViewGroup viewGroup, boolean z) {
        View viewInflate = layoutInflater.inflate(R.layout.view_float_rocker, viewGroup, false);
        if (z) {
            viewGroup.addView(viewInflate);
        }
        return bind(viewInflate);
    }

    public static ViewFloatRockerBinding bind(View view) {
        RockerView rockerView = (RockerView) view.findViewById(R.id.rocker);
        if (rockerView != null) {
            return new ViewFloatRockerBinding((ConstraintLayout) view, rockerView);
        }
        throw new NullPointerException("Missing required view with ID: ".concat(view.getResources().getResourceName(R.id.rocker)));
    }
}
