package top.niunaijun.blackboxa.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import androidx.recyclerview.widget.RecyclerView;
import androidx.viewbinding.ViewBinding;
import com.github.nukc.stateview.StateView;
import com.google.android.material.floatingactionbutton.FloatingActionButton;
import top.niunaijun.blackboxa64.importer.R;

/* JADX INFO: loaded from: classes2.dex */
public final class ActivityXpBinding implements ViewBinding {
    public final FloatingActionButton fab;
    public final RecyclerView recyclerView;
    private final FrameLayout rootView;
    public final StateView stateView;
    public final ViewToolbarBinding toolbarLayout;

    private ActivityXpBinding(FrameLayout frameLayout, FloatingActionButton floatingActionButton, RecyclerView recyclerView, StateView stateView, ViewToolbarBinding viewToolbarBinding) {
        this.rootView = frameLayout;
        this.fab = floatingActionButton;
        this.recyclerView = recyclerView;
        this.stateView = stateView;
        this.toolbarLayout = viewToolbarBinding;
    }

    @Override // androidx.viewbinding.ViewBinding
    public FrameLayout getRoot() {
        return this.rootView;
    }

    public static ActivityXpBinding inflate(LayoutInflater layoutInflater) {
        return inflate(layoutInflater, null, false);
    }

    public static ActivityXpBinding inflate(LayoutInflater layoutInflater, ViewGroup viewGroup, boolean z) {
        View viewInflate = layoutInflater.inflate(R.layout.activity_xp, viewGroup, false);
        if (z) {
            viewGroup.addView(viewInflate);
        }
        return bind(viewInflate);
    }

    public static ActivityXpBinding bind(View view) {
        int i = R.id.fab;
        FloatingActionButton floatingActionButton = (FloatingActionButton) view.findViewById(R.id.fab);
        if (floatingActionButton != null) {
            i = R.id.recyclerView;
            RecyclerView recyclerView = (RecyclerView) view.findViewById(R.id.recyclerView);
            if (recyclerView != null) {
                i = R.id.stateView;
                StateView stateView = (StateView) view.findViewById(R.id.stateView);
                if (stateView != null) {
                    i = R.id.toolbar_layout;
                    View viewFindViewById = view.findViewById(R.id.toolbar_layout);
                    if (viewFindViewById != null) {
                        return new ActivityXpBinding((FrameLayout) view, floatingActionButton, recyclerView, stateView, ViewToolbarBinding.bind(viewFindViewById));
                    }
                }
            }
        }
        throw new NullPointerException("Missing required view with ID: ".concat(view.getResources().getResourceName(i)));
    }
}
