package top.niunaijun.blackboxa.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import androidx.constraintlayout.widget.ConstraintLayout;
import androidx.viewbinding.ViewBinding;
import androidx.viewpager2.widget.ViewPager2;
import com.github.nukc.stateview.StateView;
import com.google.android.material.floatingactionbutton.FloatingActionButton;
import com.tbuonomo.viewpagerdotsindicator.WormDotsIndicator;
import top.niunaijun.blackboxa64.importer.R;

/* JADX INFO: loaded from: classes2.dex */
public final class ActivityMainBinding implements ViewBinding {
    public final WormDotsIndicator dotsIndicator;
    public final FloatingActionButton fab;
    private final ConstraintLayout rootView;
    public final StateView stateView;
    public final ViewToolbarBinding toolbarLayout;
    public final ViewPager2 viewPager;

    private ActivityMainBinding(ConstraintLayout constraintLayout, WormDotsIndicator wormDotsIndicator, FloatingActionButton floatingActionButton, StateView stateView, ViewToolbarBinding viewToolbarBinding, ViewPager2 viewPager2) {
        this.rootView = constraintLayout;
        this.dotsIndicator = wormDotsIndicator;
        this.fab = floatingActionButton;
        this.stateView = stateView;
        this.toolbarLayout = viewToolbarBinding;
        this.viewPager = viewPager2;
    }

    @Override // androidx.viewbinding.ViewBinding
    public ConstraintLayout getRoot() {
        return this.rootView;
    }

    public static ActivityMainBinding inflate(LayoutInflater layoutInflater) {
        return inflate(layoutInflater, null, false);
    }

    public static ActivityMainBinding inflate(LayoutInflater layoutInflater, ViewGroup viewGroup, boolean z) {
        View viewInflate = layoutInflater.inflate(R.layout.activity_main, viewGroup, false);
        if (z) {
            viewGroup.addView(viewInflate);
        }
        return bind(viewInflate);
    }

    public static ActivityMainBinding bind(View view) {
        int i = R.id.dots_indicator;
        WormDotsIndicator wormDotsIndicator = (WormDotsIndicator) view.findViewById(R.id.dots_indicator);
        if (wormDotsIndicator != null) {
            i = R.id.fab;
            FloatingActionButton floatingActionButton = (FloatingActionButton) view.findViewById(R.id.fab);
            if (floatingActionButton != null) {
                i = R.id.stateView;
                StateView stateView = (StateView) view.findViewById(R.id.stateView);
                if (stateView != null) {
                    i = R.id.toolbar_layout;
                    View viewFindViewById = view.findViewById(R.id.toolbar_layout);
                    if (viewFindViewById != null) {
                        ViewToolbarBinding viewToolbarBindingBind = ViewToolbarBinding.bind(viewFindViewById);
                        i = R.id.viewPager;
                        ViewPager2 viewPager2 = (ViewPager2) view.findViewById(R.id.viewPager);
                        if (viewPager2 != null) {
                            return new ActivityMainBinding((ConstraintLayout) view, wormDotsIndicator, floatingActionButton, stateView, viewToolbarBindingBind, viewPager2);
                        }
                    }
                }
            }
        }
        throw new NullPointerException("Missing required view with ID: ".concat(view.getResources().getResourceName(i)));
    }
}
