package top.niunaijun.blackboxa.view.fake;

import android.os.Bundle;
import android.view.LayoutInflater;
import android.view.View;
import android.view.inputmethod.InputMethodManager;
import androidx.appcompat.app.AppCompatActivity;
import androidx.core.app.ActivityCompat;
import androidx.preference.PreferenceManager;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.util.ArrayList;
import kotlin.Lazy;
import kotlin.LazyKt;
import kotlin.Metadata;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.internal.Intrinsics;
import org.osmdroid.api.IMapController;
import org.osmdroid.config.Configuration;
import org.osmdroid.events.MapEventsReceiver;
import org.osmdroid.tileprovider.tilesource.TileSourceFactory;
import org.osmdroid.util.GeoPoint;
import org.osmdroid.views.MapView;
import org.osmdroid.views.overlay.MapEventsOverlay;
import org.osmdroid.views.overlay.Marker;
import top.niunaijun.blackbox.entity.location.BLocation;
import top.niunaijun.blackboxa.databinding.ActivityOsmdroidBinding;
import top.niunaijun.blackboxa.util.ToastExKt;

/* JADX INFO: compiled from: FollowMyLocationOverlay.kt */
/* JADX INFO: loaded from: classes2.dex */
@Metadata(bv = {1, 0, 3}, d1 = {"\u0000H\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0010\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0010\u0011\n\u0000\n\u0002\u0010\u0015\n\u0002\b\u0003\u0018\u00002\u00020\u0001B\u0005¢\u0006\u0002\u0010\u0002J\u0010\u0010\u0015\u001a\u00020\u00162\u0006\u0010\u0017\u001a\u00020\u0010H\u0002J\b\u0010\u0018\u001a\u00020\u0016H\u0016J\u0012\u0010\u0019\u001a\u00020\u00162\b\u0010\u001a\u001a\u0004\u0018\u00010\u001bH\u0014J\b\u0010\u001c\u001a\u00020\u0016H\u0014J-\u0010\u001d\u001a\u00020\u00162\u0006\u0010\u001e\u001a\u00020\u00042\u000e\u0010\u001f\u001a\n\u0012\u0006\b\u0001\u0012\u00020\u00060 2\u0006\u0010!\u001a\u00020\"H\u0016¢\u0006\u0002\u0010#J\b\u0010$\u001a\u00020\u0016H\u0014R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082D¢\u0006\u0002\n\u0000R\u0014\u0010\u0005\u001a\u00020\u0006X\u0086D¢\u0006\b\n\u0000\u001a\u0004\b\u0007\u0010\bR\u001b\u0010\t\u001a\u00020\n8BX\u0082\u0084\u0002¢\u0006\f\n\u0004\b\r\u0010\u000e\u001a\u0004\b\u000b\u0010\fR\u001a\u0010\u000f\u001a\u00020\u0010X\u0086.¢\u0006\u000e\n\u0000\u001a\u0004\b\u0011\u0010\u0012\"\u0004\b\u0013\u0010\u0014¨\u0006%"}, d2 = {"Ltop/niunaijun/blackboxa/view/fake/FollowMyLocationOverlay;", "Landroidx/appcompat/app/AppCompatActivity;", "()V", "REQUEST_PERMISSIONS_REQUEST_CODE", "", "TAG", "", "getTAG", "()Ljava/lang/String;", "binding", "Ltop/niunaijun/blackboxa/databinding/ActivityOsmdroidBinding;", "getBinding", "()Ltop/niunaijun/blackboxa/databinding/ActivityOsmdroidBinding;", "binding$delegate", "Lkotlin/Lazy;", "startPoint", "Lorg/osmdroid/util/GeoPoint;", "getStartPoint", "()Lorg/osmdroid/util/GeoPoint;", "setStartPoint", "(Lorg/osmdroid/util/GeoPoint;)V", "finishWithResult", "", "geoPoint", "onBackPressed", "onCreate", "savedInstanceState", "Landroid/os/Bundle;", "onPause", "onRequestPermissionsResult", "requestCode", "permissions", "", "grantResults", "", "(I[Ljava/lang/String;[I)V", "onResume", "app_BlackBox64Release"}, k = 1, mv = {1, 4, 2})
public final class FollowMyLocationOverlay extends AppCompatActivity {
    public GeoPoint startPoint;
    private final String TAG = "FollowMyLocationOverlay";
    private final int REQUEST_PERMISSIONS_REQUEST_CODE = 1;

    /* JADX INFO: renamed from: binding$delegate, reason: from kotlin metadata */
    private final Lazy binding = LazyKt.lazy(new Function0<ActivityOsmdroidBinding>() { // from class: top.niunaijun.blackboxa.view.fake.FollowMyLocationOverlay$$special$$inlined$inflate$1
        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        {
            super(0);
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // kotlin.jvm.functions.Function0
        public final ActivityOsmdroidBinding invoke() throws IllegalAccessException, NoSuchMethodException, InvocationTargetException {
            LayoutInflater layoutInflater = this.getLayoutInflater();
            Intrinsics.checkNotNullExpressionValue(layoutInflater, "layoutInflater");
            Method method = ActivityOsmdroidBinding.class.getMethod("inflate", LayoutInflater.class);
            Intrinsics.checkNotNullExpressionValue(method, "T::class.java.getMethod(…youtInflater::class.java)");
            Object objInvoke = method.invoke(null, layoutInflater);
            if (objInvoke != null) {
                return (ActivityOsmdroidBinding) objInvoke;
            }
            throw new NullPointerException("null cannot be cast to non-null type top.niunaijun.blackboxa.databinding.ActivityOsmdroidBinding");
        }
    });

    /* JADX INFO: Access modifiers changed from: private */
    public final ActivityOsmdroidBinding getBinding() {
        return (ActivityOsmdroidBinding) this.binding.getValue();
    }

    public final String getTAG() {
        return this.TAG;
    }

    public final GeoPoint getStartPoint() {
        GeoPoint geoPoint = this.startPoint;
        if (geoPoint == null) {
            Intrinsics.throwUninitializedPropertyAccessException("startPoint");
        }
        return geoPoint;
    }

    public final void setStartPoint(GeoPoint geoPoint) {
        Intrinsics.checkNotNullParameter(geoPoint, "<set-?>");
        this.startPoint = geoPoint;
    }

    @Override // androidx.fragment.app.FragmentActivity, androidx.activity.ComponentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onCreate(Bundle savedInstanceState) {
        GeoPoint geoPoint;
        super.onCreate(savedInstanceState);
        FollowMyLocationOverlay followMyLocationOverlay = this;
        Configuration.getInstance().load(followMyLocationOverlay, PreferenceManager.getDefaultSharedPreferences(followMyLocationOverlay));
        setContentView(getBinding().getRoot());
        BLocation bLocation = (BLocation) getIntent().getParcelableExtra("location");
        if (bLocation == null) {
            geoPoint = new GeoPoint(30.2736d, 120.1563d);
        } else {
            geoPoint = new GeoPoint(bLocation.getLatitude(), bLocation.getLongitude());
        }
        this.startPoint = geoPoint;
        final Marker marker = new Marker(getBinding().map);
        GeoPoint geoPoint2 = this.startPoint;
        if (geoPoint2 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("startPoint");
        }
        marker.setPosition(geoPoint2);
        marker.setAnchor(0.5f, 1.0f);
        MapView mapView = getBinding().map;
        Intrinsics.checkNotNullExpressionValue(mapView, "binding.map");
        mapView.getOverlays().add(marker);
        MapEventsReceiver mapEventsReceiver = new MapEventsReceiver() { // from class: top.niunaijun.blackboxa.view.fake.FollowMyLocationOverlay$onCreate$mReceive$1
            @Override // org.osmdroid.events.MapEventsReceiver
            public boolean longPressHelper(GeoPoint p) {
                Intrinsics.checkNotNullParameter(p, "p");
                return false;
            }

            @Override // org.osmdroid.events.MapEventsReceiver
            public boolean singleTapConfirmedHelper(GeoPoint p) {
                Intrinsics.checkNotNullParameter(p, "p");
                this.this$0.setStartPoint(p);
                marker.setPosition(p);
                marker.setAnchor(0.5f, 1.0f);
                MapView mapView2 = this.this$0.getBinding().map;
                Intrinsics.checkNotNullExpressionValue(mapView2, "binding.map");
                mapView2.getOverlays().add(marker);
                ToastExKt.toast(this.this$0, String.valueOf(p.getLatitude()) + " - " + p.getLongitude());
                return false;
            }
        };
        MapView mapView2 = getBinding().map;
        Intrinsics.checkNotNullExpressionValue(mapView2, "binding.map");
        mapView2.getOverlays().add(new MapEventsOverlay(mapEventsReceiver));
        MapView mapView3 = getBinding().map;
        Intrinsics.checkNotNullExpressionValue(mapView3, "binding.map");
        IMapController controller = mapView3.getController();
        controller.setZoom(12.5d);
        GeoPoint geoPoint3 = this.startPoint;
        if (geoPoint3 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("startPoint");
        }
        controller.setCenter(geoPoint3);
        getBinding().map.setTileSource(TileSourceFactory.MAPNIK);
    }

    @Override // androidx.activity.ComponentActivity, android.app.Activity
    public void onBackPressed() {
        GeoPoint geoPoint = this.startPoint;
        if (geoPoint == null) {
            Intrinsics.throwUninitializedPropertyAccessException("startPoint");
        }
        finishWithResult(geoPoint);
    }

    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onResume() {
        super.onResume();
        getBinding().map.onResume();
    }

    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onPause() {
        super.onPause();
        getBinding().map.onPause();
    }

    @Override // androidx.fragment.app.FragmentActivity, androidx.activity.ComponentActivity, android.app.Activity
    public void onRequestPermissionsResult(int requestCode, String[] permissions, int[] grantResults) {
        Intrinsics.checkNotNullParameter(permissions, "permissions");
        Intrinsics.checkNotNullParameter(grantResults, "grantResults");
        ArrayList arrayList = new ArrayList();
        for (int i = 0; i < grantResults.length; i++) {
            arrayList.add(permissions[i]);
        }
        if (arrayList.size() > 0) {
            FollowMyLocationOverlay followMyLocationOverlay = this;
            Object[] array = arrayList.toArray(new String[0]);
            if (array != null) {
                ActivityCompat.requestPermissions(followMyLocationOverlay, (String[]) array, this.REQUEST_PERMISSIONS_REQUEST_CODE);
                return;
            }
            throw new NullPointerException("null cannot be cast to non-null type kotlin.Array<T>");
        }
    }

    private final void finishWithResult(GeoPoint geoPoint) {
        getIntent().putExtra("latitude", geoPoint.getLatitude());
        getIntent().putExtra("longitude", geoPoint.getLongitude());
        setResult(-1, getIntent());
        Object systemService = getSystemService("input_method");
        if (systemService == null) {
            throw new NullPointerException("null cannot be cast to non-null type android.view.inputmethod.InputMethodManager");
        }
        InputMethodManager inputMethodManager = (InputMethodManager) systemService;
        View viewPeekDecorView = getWindow().peekDecorView();
        if (viewPeekDecorView != null) {
            inputMethodManager.hideSoftInputFromWindow(viewPeekDecorView.getWindowToken(), 0);
        }
        finish();
    }
}
