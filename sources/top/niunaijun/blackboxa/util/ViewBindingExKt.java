package top.niunaijun.blackboxa.util;

import android.app.Activity;
import android.app.Dialog;
import android.view.LayoutInflater;
import android.view.ViewGroup;
import androidx.fragment.app.Fragment;
import androidx.viewbinding.ViewBinding;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import kotlin.Lazy;
import kotlin.LazyKt;
import kotlin.Metadata;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: ViewBindingEx.kt */
/* JADX INFO: loaded from: classes2.dex */
@Metadata(bv = {1, 0, 3}, d1 = {"\u00002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\u001a\"\u0010\u0000\u001a\u0002H\u0001\"\n\b\u0000\u0010\u0001\u0018\u0001*\u00020\u00022\u0006\u0010\u0003\u001a\u00020\u0004H\u0086\b¢\u0006\u0002\u0010\u0005\u001a,\u0010\u0006\u001a\u0002H\u0001\"\n\b\u0000\u0010\u0001\u0018\u0001*\u00020\u00022\u0006\u0010\u0007\u001a\u00020\b2\b\b\u0002\u0010\t\u001a\u00020\nH\u0086\b¢\u0006\u0002\u0010\u000b\u001a\u001f\u0010\f\u001a\b\u0012\u0004\u0012\u0002H\u00010\r\"\n\b\u0000\u0010\u0001\u0018\u0001*\u00020\u0002*\u00020\u000eH\u0086\b\u001a\u001f\u0010\f\u001a\b\u0012\u0004\u0012\u0002H\u00010\r\"\n\b\u0000\u0010\u0001\u0018\u0001*\u00020\u0002*\u00020\u000fH\u0086\b\u001a\u001f\u0010\f\u001a\b\u0012\u0004\u0012\u0002H\u00010\r\"\n\b\u0000\u0010\u0001\u0018\u0001*\u00020\u0002*\u00020\u0010H\u0086\b¨\u0006\u0011"}, d2 = {"inflateBinding", "T", "Landroidx/viewbinding/ViewBinding;", "layoutInflater", "Landroid/view/LayoutInflater;", "(Landroid/view/LayoutInflater;)Landroidx/viewbinding/ViewBinding;", "newBindingViewHolder", "viewGroup", "Landroid/view/ViewGroup;", "attachToParent", "", "(Landroid/view/ViewGroup;Z)Landroidx/viewbinding/ViewBinding;", "inflate", "Lkotlin/Lazy;", "Landroid/app/Activity;", "Landroid/app/Dialog;", "Landroidx/fragment/app/Fragment;", "app_BlackBox64Release"}, k = 2, mv = {1, 4, 2})
public final class ViewBindingExKt {
    public static final /* synthetic */ <T extends ViewBinding> Lazy<T> inflate(final Activity inflate) {
        Intrinsics.checkNotNullParameter(inflate, "$this$inflate");
        Intrinsics.needClassReification();
        return LazyKt.lazy(new Function0<T>() { // from class: top.niunaijun.blackboxa.util.ViewBindingExKt.inflate.1
            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            {
                super(0);
            }

            /* JADX WARN: Incorrect return type in method signature: ()TT; */
            @Override // kotlin.jvm.functions.Function0
            public final ViewBinding invoke() throws IllegalAccessException, NoSuchMethodException, InvocationTargetException {
                LayoutInflater layoutInflater = inflate.getLayoutInflater();
                Intrinsics.checkNotNullExpressionValue(layoutInflater, "layoutInflater");
                Intrinsics.reifiedOperationMarker(4, "T");
                Method method = ViewBinding.class.getMethod("inflate", LayoutInflater.class);
                Intrinsics.checkNotNullExpressionValue(method, "T::class.java.getMethod(…youtInflater::class.java)");
                Object objInvoke = method.invoke(null, layoutInflater);
                Intrinsics.reifiedOperationMarker(1, "T");
                return (ViewBinding) objInvoke;
            }
        });
    }

    public static final /* synthetic */ <T extends ViewBinding> Lazy<T> inflate(final Fragment inflate) {
        Intrinsics.checkNotNullParameter(inflate, "$this$inflate");
        Intrinsics.needClassReification();
        return LazyKt.lazy(new Function0<T>() { // from class: top.niunaijun.blackboxa.util.ViewBindingExKt.inflate.2
            {
                super(0);
            }

            /* JADX WARN: Incorrect return type in method signature: ()TT; */
            @Override // kotlin.jvm.functions.Function0
            public final ViewBinding invoke() throws IllegalAccessException, NoSuchMethodException, InvocationTargetException {
                LayoutInflater layoutInflater = inflate.getLayoutInflater();
                Intrinsics.checkNotNullExpressionValue(layoutInflater, "layoutInflater");
                Intrinsics.reifiedOperationMarker(4, "T");
                Method method = ViewBinding.class.getMethod("inflate", LayoutInflater.class);
                Intrinsics.checkNotNullExpressionValue(method, "T::class.java.getMethod(…youtInflater::class.java)");
                Object objInvoke = method.invoke(null, layoutInflater);
                Intrinsics.reifiedOperationMarker(1, "T");
                return (ViewBinding) objInvoke;
            }
        });
    }

    public static final /* synthetic */ <T extends ViewBinding> Lazy<T> inflate(final Dialog inflate) {
        Intrinsics.checkNotNullParameter(inflate, "$this$inflate");
        Intrinsics.needClassReification();
        return LazyKt.lazy(new Function0<T>() { // from class: top.niunaijun.blackboxa.util.ViewBindingExKt.inflate.3
            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            {
                super(0);
            }

            /* JADX WARN: Incorrect return type in method signature: ()TT; */
            @Override // kotlin.jvm.functions.Function0
            public final ViewBinding invoke() throws IllegalAccessException, NoSuchMethodException, InvocationTargetException {
                LayoutInflater layoutInflater = inflate.getLayoutInflater();
                Intrinsics.checkNotNullExpressionValue(layoutInflater, "layoutInflater");
                Intrinsics.reifiedOperationMarker(4, "T");
                Method method = ViewBinding.class.getMethod("inflate", LayoutInflater.class);
                Intrinsics.checkNotNullExpressionValue(method, "T::class.java.getMethod(…youtInflater::class.java)");
                Object objInvoke = method.invoke(null, layoutInflater);
                Intrinsics.reifiedOperationMarker(1, "T");
                return (ViewBinding) objInvoke;
            }
        });
    }

    public static final /* synthetic */ <T extends ViewBinding> T inflateBinding(LayoutInflater layoutInflater) throws IllegalAccessException, NoSuchMethodException, InvocationTargetException {
        Intrinsics.checkNotNullParameter(layoutInflater, "layoutInflater");
        Intrinsics.reifiedOperationMarker(4, "T");
        Method method = ViewBinding.class.getMethod("inflate", LayoutInflater.class);
        Intrinsics.checkNotNullExpressionValue(method, "T::class.java.getMethod(…youtInflater::class.java)");
        Object objInvoke = method.invoke(null, layoutInflater);
        Intrinsics.reifiedOperationMarker(1, "T");
        return (T) objInvoke;
    }

    public static /* synthetic */ ViewBinding newBindingViewHolder$default(ViewGroup viewGroup, boolean z, int i, Object obj) throws IllegalAccessException, NoSuchMethodException, InvocationTargetException {
        if ((i & 2) != 0) {
            z = false;
        }
        Intrinsics.checkNotNullParameter(viewGroup, "viewGroup");
        Intrinsics.reifiedOperationMarker(4, "T");
        Method method = ViewBinding.class.getMethod("inflate", LayoutInflater.class, ViewGroup.class, Boolean.TYPE);
        Intrinsics.checkNotNullExpressionValue(method, "T::class.java.getMethod(…     Boolean::class.java)");
        Object objInvoke = method.invoke(null, LayoutInflater.from(viewGroup.getContext()), viewGroup, Boolean.valueOf(z));
        Intrinsics.reifiedOperationMarker(1, "T");
        return (ViewBinding) objInvoke;
    }

    public static final /* synthetic */ <T extends ViewBinding> T newBindingViewHolder(ViewGroup viewGroup, boolean z) throws IllegalAccessException, NoSuchMethodException, InvocationTargetException {
        Intrinsics.checkNotNullParameter(viewGroup, "viewGroup");
        Intrinsics.reifiedOperationMarker(4, "T");
        Method method = ViewBinding.class.getMethod("inflate", LayoutInflater.class, ViewGroup.class, Boolean.TYPE);
        Intrinsics.checkNotNullExpressionValue(method, "T::class.java.getMethod(…     Boolean::class.java)");
        Object objInvoke = method.invoke(null, LayoutInflater.from(viewGroup.getContext()), viewGroup, Boolean.valueOf(z));
        Intrinsics.reifiedOperationMarker(1, "T");
        return (T) objInvoke;
    }
}
