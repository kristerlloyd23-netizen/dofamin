package top.niunaijun.blackboxa.biz.cache;

import android.content.Context;
import android.content.SharedPreferences;
import android.text.TextUtils;
import kotlin.Lazy;
import kotlin.LazyKt;
import kotlin.Metadata;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.properties.ReadWriteProperty;
import kotlin.reflect.KProperty;
import org.osmdroid.tileprovider.modules.DatabaseFileArchive;

/* JADX INFO: compiled from: AppSharedPreferenceDelegate.kt */
/* JADX INFO: loaded from: classes2.dex */
@Metadata(bv = {1, 0, 3}, d1 = {"\u00008\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u000b\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u0002\n\u0002\b\u0005\b\u0016\u0018\u0000*\u0004\b\u0000\u0010\u00012\u0010\u0012\u0004\u0012\u00020\u0003\u0012\u0006\u0012\u0004\u0018\u0001H\u00010\u0002B!\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00028\u0000\u0012\n\b\u0002\u0010\u0007\u001a\u0004\u0018\u00010\b¢\u0006\u0002\u0010\tJ\u001d\u0010\u0012\u001a\u00028\u00002\u0006\u0010\u0013\u001a\u00020\b2\u0006\u0010\u0006\u001a\u00028\u0000H\u0004¢\u0006\u0002\u0010\u0014J\"\u0010\u0015\u001a\u00028\u00002\u0006\u0010\u0016\u001a\u00020\u00032\n\u0010\u0017\u001a\u0006\u0012\u0002\b\u00030\u0018H\u0096\u0002¢\u0006\u0002\u0010\u0019J\u001f\u0010\u001a\u001a\u00020\u001b2\u0006\u0010\u0013\u001a\u00020\b2\b\u0010\u001c\u001a\u0004\u0018\u00018\u0000H\u0004¢\u0006\u0002\u0010\u001dJ,\u0010\u001e\u001a\u00020\u001b2\u0006\u0010\u0016\u001a\u00020\u00032\n\u0010\u0017\u001a\u0006\u0012\u0002\b\u00030\u00182\b\u0010\u001c\u001a\u0004\u0018\u00018\u0000H\u0096\u0002¢\u0006\u0002\u0010\u001fR\u0010\u0010\u0006\u001a\u00028\u0000X\u0082\u0004¢\u0006\u0004\n\u0002\u0010\nR#\u0010\u000b\u001a\n \r*\u0004\u0018\u00010\f0\f8BX\u0082\u0084\u0002¢\u0006\f\n\u0004\b\u0010\u0010\u0011\u001a\u0004\b\u000e\u0010\u000f¨\u0006 "}, d2 = {"Ltop/niunaijun/blackboxa/biz/cache/AppSharedPreferenceDelegate;", "Data", "Lkotlin/properties/ReadWriteProperty;", "", "context", "Landroid/content/Context;", "default", "spName", "", "(Landroid/content/Context;Ljava/lang/Object;Ljava/lang/String;)V", "Ljava/lang/Object;", "mSharedPreferences", "Landroid/content/SharedPreferences;", "kotlin.jvm.PlatformType", "getMSharedPreferences", "()Landroid/content/SharedPreferences;", "mSharedPreferences$delegate", "Lkotlin/Lazy;", "findData", DatabaseFileArchive.COLUMN_KEY, "(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;", "getValue", "thisRef", "property", "Lkotlin/reflect/KProperty;", "(Ljava/lang/Object;Lkotlin/reflect/KProperty;)Ljava/lang/Object;", "putData", "", "value", "(Ljava/lang/String;Ljava/lang/Object;)V", "setValue", "(Ljava/lang/Object;Lkotlin/reflect/KProperty;Ljava/lang/Object;)V", "app_BlackBox64Release"}, k = 1, mv = {1, 4, 2})
public class AppSharedPreferenceDelegate<Data> implements ReadWriteProperty<Object, Data> {
    private final Data default;

    /* JADX INFO: renamed from: mSharedPreferences$delegate, reason: from kotlin metadata */
    private final Lazy mSharedPreferences;

    private final SharedPreferences getMSharedPreferences() {
        return (SharedPreferences) this.mSharedPreferences.getValue();
    }

    public AppSharedPreferenceDelegate(final Context context, Data data, final String str) {
        Intrinsics.checkNotNullParameter(context, "context");
        this.default = data;
        this.mSharedPreferences = LazyKt.lazy(new Function0<SharedPreferences>() { // from class: top.niunaijun.blackboxa.biz.cache.AppSharedPreferenceDelegate$mSharedPreferences$2
            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            {
                super(0);
            }

            /* JADX WARN: Can't rename method to resolve collision */
            @Override // kotlin.jvm.functions.Function0
            public final SharedPreferences invoke() {
                String simpleName;
                if (TextUtils.isEmpty(str)) {
                    simpleName = AppSharedPreferenceDelegate.class.getSimpleName();
                } else {
                    simpleName = str;
                }
                return context.getSharedPreferences(simpleName, 0);
            }
        });
    }

    public /* synthetic */ AppSharedPreferenceDelegate(Context context, Object obj, String str, int i, DefaultConstructorMarker defaultConstructorMarker) {
        this(context, obj, (i & 4) != 0 ? (String) null : str);
    }

    @Override // kotlin.properties.ReadWriteProperty, kotlin.properties.ReadOnlyProperty
    public Data getValue(Object thisRef, KProperty<?> property) {
        Intrinsics.checkNotNullParameter(thisRef, "thisRef");
        Intrinsics.checkNotNullParameter(property, "property");
        return findData(property.getName(), this.default);
    }

    @Override // kotlin.properties.ReadWriteProperty
    public void setValue(Object thisRef, KProperty<?> property, Data value) {
        Intrinsics.checkNotNullParameter(thisRef, "thisRef");
        Intrinsics.checkNotNullParameter(property, "property");
        putData(property.getName(), value);
    }

    /* JADX WARN: Multi-variable type inference failed */
    protected final Data findData(String key, Data data) {
        Object objValueOf;
        Intrinsics.checkNotNullParameter(key, "key");
        SharedPreferences mSharedPreferences = getMSharedPreferences();
        if (data instanceof Integer) {
            objValueOf = Integer.valueOf(mSharedPreferences.getInt(key, ((Number) data).intValue()));
        } else if (data instanceof Long) {
            objValueOf = Long.valueOf(mSharedPreferences.getLong(key, ((Number) data).longValue()));
        } else if (data instanceof Float) {
            objValueOf = Float.valueOf(mSharedPreferences.getFloat(key, ((Number) data).floatValue()));
        } else if (data instanceof String) {
            objValueOf = mSharedPreferences.getString(key, (String) data);
            Intrinsics.checkNotNull(objValueOf);
            Intrinsics.checkNotNullExpressionValue(objValueOf, "getString(key, default)!!");
        } else {
            if (!(data instanceof Boolean)) {
                throw new IllegalArgumentException("This type " + data + " can not be saved into sharedPreferences");
            }
            objValueOf = Boolean.valueOf(mSharedPreferences.getBoolean(key, ((Boolean) data).booleanValue()));
        }
        if (!(objValueOf instanceof Object)) {
            objValueOf = null;
        }
        return objValueOf != null ? (Data) objValueOf : data;
    }

    /* JADX WARN: Multi-variable type inference failed */
    protected final void putData(String key, Data value) {
        Intrinsics.checkNotNullParameter(key, "key");
        SharedPreferences mSharedPreferences = getMSharedPreferences();
        Intrinsics.checkNotNullExpressionValue(mSharedPreferences, "mSharedPreferences");
        SharedPreferences.Editor editor = mSharedPreferences.edit();
        Intrinsics.checkExpressionValueIsNotNull(editor, "editor");
        if (value == 0) {
            editor.remove(key);
        } else if (value instanceof Integer) {
            editor.putInt(key, ((Number) value).intValue());
        } else if (value instanceof Long) {
            editor.putLong(key, ((Number) value).longValue());
        } else if (value instanceof Float) {
            editor.putFloat(key, ((Number) value).floatValue());
        } else if (value instanceof String) {
            editor.putString(key, (String) value);
        } else {
            if (!(value instanceof Boolean)) {
                throw new IllegalArgumentException("This type " + this.default + " can not be saved into Preferences");
            }
            editor.putBoolean(key, ((Boolean) value).booleanValue());
        }
        editor.apply();
    }
}
