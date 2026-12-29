package top.niunaijun.blackboxa.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import androidx.constraintlayout.widget.ConstraintLayout;
import androidx.viewbinding.ViewBinding;
import org.osmdroid.views.MapView;
import top.niunaijun.blackboxa64.importer.R;

/* JADX INFO: loaded from: classes2.dex */
public final class ActivityOsmdroidBinding implements ViewBinding {
    public final MapView map;
    private final ConstraintLayout rootView;

    private ActivityOsmdroidBinding(ConstraintLayout constraintLayout, MapView mapView) {
        this.rootView = constraintLayout;
        this.map = mapView;
    }

    @Override // androidx.viewbinding.ViewBinding
    public ConstraintLayout getRoot() {
        return this.rootView;
    }

    public static ActivityOsmdroidBinding inflate(LayoutInflater layoutInflater) {
        return inflate(layoutInflater, null, false);
    }

    public static ActivityOsmdroidBinding inflate(LayoutInflater layoutInflater, ViewGroup viewGroup, boolean z) {
        View viewInflate = layoutInflater.inflate(R.layout.activity_osmdroid, viewGroup, false);
        if (z) {
            viewGroup.addView(viewInflate);
        }
        return bind(viewInflate);
    }

    public static ActivityOsmdroidBinding bind(View view) {
        MapView mapView = (MapView) view.findViewById(R.id.map);
        if (mapView != null) {
            return new ActivityOsmdroidBinding((ConstraintLayout) view, mapView);
        }
        throw new NullPointerException("Missing required view with ID: ".concat(view.getResources().getResourceName(R.id.map)));
    }
}
