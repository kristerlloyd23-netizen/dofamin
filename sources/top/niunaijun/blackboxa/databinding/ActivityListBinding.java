package top.niunaijun.blackboxa.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import androidx.recyclerview.widget.RecyclerView;
import androidx.viewbinding.ViewBinding;
import com.ferfalk.simplesearchview.SimpleSearchView;
import com.github.nukc.stateview.StateView;
import top.niunaijun.blackboxa64.importer.R;

/* JADX INFO: loaded from: classes2.dex */
public final class ActivityListBinding implements ViewBinding {
    public final RecyclerView recyclerView;
    private final LinearLayout rootView;
    public final SimpleSearchView searchView;
    public final StateView stateView;
    public final ViewToolbarBinding toolbarLayout;

    private ActivityListBinding(LinearLayout linearLayout, RecyclerView recyclerView, SimpleSearchView simpleSearchView, StateView stateView, ViewToolbarBinding viewToolbarBinding) {
        this.rootView = linearLayout;
        this.recyclerView = recyclerView;
        this.searchView = simpleSearchView;
        this.stateView = stateView;
        this.toolbarLayout = viewToolbarBinding;
    }

    @Override // androidx.viewbinding.ViewBinding
    public LinearLayout getRoot() {
        return this.rootView;
    }

    public static ActivityListBinding inflate(LayoutInflater layoutInflater) {
        return inflate(layoutInflater, null, false);
    }

    public static ActivityListBinding inflate(LayoutInflater layoutInflater, ViewGroup viewGroup, boolean z) {
        View viewInflate = layoutInflater.inflate(R.layout.activity_list, viewGroup, false);
        if (z) {
            viewGroup.addView(viewInflate);
        }
        return bind(viewInflate);
    }

    public static ActivityListBinding bind(View view) {
        int i = R.id.recyclerView;
        RecyclerView recyclerView = (RecyclerView) view.findViewById(R.id.recyclerView);
        if (recyclerView != null) {
            i = R.id.searchView;
            SimpleSearchView simpleSearchView = (SimpleSearchView) view.findViewById(R.id.searchView);
            if (simpleSearchView != null) {
                i = R.id.stateView;
                StateView stateView = (StateView) view.findViewById(R.id.stateView);
                if (stateView != null) {
                    i = R.id.toolbar_layout;
                    View viewFindViewById = view.findViewById(R.id.toolbar_layout);
                    if (viewFindViewById != null) {
                        return new ActivityListBinding((LinearLayout) view, recyclerView, simpleSearchView, stateView, ViewToolbarBinding.bind(viewFindViewById));
                    }
                }
            }
        }
        throw new NullPointerException("Missing required view with ID: ".concat(view.getResources().getResourceName(i)));
    }
}
