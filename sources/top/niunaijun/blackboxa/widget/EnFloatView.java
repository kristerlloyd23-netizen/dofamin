package top.niunaijun.blackboxa.widget;

import android.content.Context;
import android.view.MotionEvent;
import androidx.core.app.NotificationCompat;
import com.imuxuan.floatingview.FloatingMagnetView;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import top.niunaijun.blackboxa64.importer.R;

/* JADX INFO: compiled from: EnFloatView.kt */
/* JADX INFO: loaded from: classes2.dex */
@Metadata(bv = {1, 0, 3}, d1 = {"\u0000H\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0007\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\u0018\u00002\u00020\u0001B\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0002\u0010\u0004J\b\u0010\u0012\u001a\u00020\u000eH\u0002J\u0012\u0010\u0013\u001a\u00020\u00142\b\u0010\u0015\u001a\u0004\u0018\u00010\u0016H\u0016JB\u0010\u0017\u001a\u00020\u000e2:\u0010\u0018\u001a6\u0012\u0013\u0012\u00110\t¢\u0006\f\b\n\u0012\b\b\u000b\u0012\u0004\b\b(\f\u0012\u0013\u0012\u00110\t¢\u0006\f\b\n\u0012\b\b\u000b\u0012\u0004\b\b(\r\u0012\u0004\u0012\u00020\u000e0\bj\u0002`\u000fR\u000e\u0010\u0005\u001a\u00020\u0006X\u0082D¢\u0006\u0002\n\u0000RF\u0010\u0007\u001a:\u0012\u0013\u0012\u00110\t¢\u0006\f\b\n\u0012\b\b\u000b\u0012\u0004\b\b(\f\u0012\u0013\u0012\u00110\t¢\u0006\f\b\n\u0012\b\b\u000b\u0012\u0004\b\b(\r\u0012\u0004\u0012\u00020\u000e\u0018\u00010\bj\u0004\u0018\u0001`\u000fX\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\u0010\u001a\u0004\u0018\u00010\u0011X\u0082\u000e¢\u0006\u0002\n\u0000¨\u0006\u0019"}, d2 = {"Ltop/niunaijun/blackboxa/widget/EnFloatView;", "Lcom/imuxuan/floatingview/FloatingMagnetView;", "mContext", "Landroid/content/Context;", "(Landroid/content/Context;)V", "TAG", "", "mListener", "Lkotlin/Function2;", "", "Lkotlin/ParameterName;", "name", "angle", "distance", "", "Ltop/niunaijun/blackboxa/widget/LocationListener;", "rockerView", "Ltop/niunaijun/blackboxa/widget/RockerView;", "initRockerView", "onTouchEvent", "", NotificationCompat.CATEGORY_EVENT, "Landroid/view/MotionEvent;", "setListener", "listener", "app_BlackBox64Release"}, k = 1, mv = {1, 4, 2})
public final class EnFloatView extends FloatingMagnetView {
    private final String TAG;
    private Function2<? super Float, ? super Float, Unit> mListener;
    private RockerView rockerView;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public EnFloatView(Context mContext) {
        super(mContext);
        Intrinsics.checkNotNullParameter(mContext, "mContext");
        this.TAG = "RockerManager";
        FloatingMagnetView.inflate(mContext, R.layout.view_float_rocker, this);
        initRockerView();
    }

    private final void initRockerView() {
        RockerView rockerView = (RockerView) findViewById(R.id.rocker);
        this.rockerView = rockerView;
        if (rockerView != null) {
            rockerView.setListener(new RockerView.RockerListener() { // from class: top.niunaijun.blackboxa.widget.EnFloatView.initRockerView.1
                @Override // top.niunaijun.blackboxa.widget.RockerView.RockerListener
                public final void callback(int i, float f, float f2) {
                    if (i != 2 || f == -1.0f) {
                        return;
                    }
                    float f3 = f2 * 0.001f;
                    Function2 function2 = EnFloatView.this.mListener;
                    if (function2 != null) {
                    }
                }
            });
        }
    }

    @Override // com.imuxuan.floatingview.FloatingMagnetView, android.view.View
    public boolean onTouchEvent(MotionEvent event) {
        RockerView rockerView;
        if (event != null && event.getAction() == 0) {
            RockerView rockerView2 = this.rockerView;
            if (rockerView2 != null) {
                rockerView2.setCanMove(false);
            }
        } else if (event != null && event.getAction() == 1 && (rockerView = this.rockerView) != null) {
            rockerView.setCanMove(true);
        }
        return super.onTouchEvent(event);
    }

    public final void setListener(Function2<? super Float, ? super Float, Unit> listener) {
        Intrinsics.checkNotNullParameter(listener, "listener");
        this.mListener = listener;
    }
}
