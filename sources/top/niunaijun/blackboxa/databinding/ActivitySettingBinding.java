package top.niunaijun.blackboxa.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import androidx.constraintlayout.widget.ConstraintLayout;
import androidx.fragment.app.FragmentContainerView;
import androidx.viewbinding.ViewBinding;
import top.niunaijun.blackboxa64.importer.R;

/* JADX INFO: loaded from: classes2.dex */
public final class ActivitySettingBinding implements ViewBinding {
    public final FragmentContainerView fragment;
    private final ConstraintLayout rootView;
    public final ViewToolbarBinding toolbarLayout;

    private ActivitySettingBinding(ConstraintLayout constraintLayout, FragmentContainerView fragmentContainerView, ViewToolbarBinding viewToolbarBinding) {
        this.rootView = constraintLayout;
        this.fragment = fragmentContainerView;
        this.toolbarLayout = viewToolbarBinding;
    }

    @Override // androidx.viewbinding.ViewBinding
    public ConstraintLayout getRoot() {
        return this.rootView;
    }

    public static ActivitySettingBinding inflate(LayoutInflater layoutInflater) {
        return inflate(layoutInflater, null, false);
    }

    public static ActivitySettingBinding inflate(LayoutInflater layoutInflater, ViewGroup viewGroup, boolean z) {
        View viewInflate = layoutInflater.inflate(R.layout.activity_setting, viewGroup, false);
        if (z) {
            viewGroup.addView(viewInflate);
        }
        return bind(viewInflate);
    }

    public static ActivitySettingBinding bind(View view) {
        int i = R.id.fragment;
        FragmentContainerView fragmentContainerView = (FragmentContainerView) view.findViewById(R.id.fragment);
        if (fragmentContainerView != null) {
            i = R.id.toolbar_layout;
            View viewFindViewById = view.findViewById(R.id.toolbar_layout);
            if (viewFindViewById != null) {
                return new ActivitySettingBinding((ConstraintLayout) view, fragmentContainerView, ViewToolbarBinding.bind(viewFindViewById));
            }
        }
        throw new NullPointerException("Missing required view with ID: ".concat(view.getResources().getResourceName(i)));
    }
}
