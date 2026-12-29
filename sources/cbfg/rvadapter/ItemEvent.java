package cbfg.rvadapter;

import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: ItemEvent.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\b\n\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0000\b\u0086\b\u0018\u00002\u00020\u0001B\u0019\u0012\n\u0010\u0002\u001a\u0006\u0012\u0002\b\u00030\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0001¢\u0006\u0002\u0010\u0005J\r\u0010\n\u001a\u0006\u0012\u0002\b\u00030\u0003HÆ\u0003J\t\u0010\u000b\u001a\u00020\u0001HÆ\u0003J!\u0010\f\u001a\u00020\u00002\f\b\u0002\u0010\u0002\u001a\u0006\u0012\u0002\b\u00030\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u0001HÆ\u0001J\u0013\u0010\r\u001a\u00020\u000e2\b\u0010\u000f\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0010\u001a\u00020\u0011HÖ\u0001J\t\u0010\u0012\u001a\u00020\u0013HÖ\u0001R\u0015\u0010\u0002\u001a\u0006\u0012\u0002\b\u00030\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0006\u0010\u0007R\u0011\u0010\u0004\u001a\u00020\u0001¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\t¨\u0006\u0014"}, d2 = {"Lcbfg/rvadapter/ItemEvent;", "", "clazz", "Ljava/lang/Class;", "obj", "(Ljava/lang/Class;Ljava/lang/Object;)V", "getClazz", "()Ljava/lang/Class;", "getObj", "()Ljava/lang/Object;", "component1", "component2", "copy", "equals", "", "other", "hashCode", "", "toString", "", "adapter_release"}, k = 1, mv = {1, 5, 1}, xi = 48)
public final /* data */ class ItemEvent {
    private final Class<?> clazz;
    private final Object obj;

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ ItemEvent copy$default(ItemEvent itemEvent, Class cls, Object obj, int i, Object obj2) {
        if ((i & 1) != 0) {
            cls = itemEvent.clazz;
        }
        if ((i & 2) != 0) {
            obj = itemEvent.obj;
        }
        return itemEvent.copy(cls, obj);
    }

    public final Class<?> component1() {
        return this.clazz;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final Object getObj() {
        return this.obj;
    }

    public final ItemEvent copy(Class<?> clazz, Object obj) {
        Intrinsics.checkNotNullParameter(clazz, "clazz");
        Intrinsics.checkNotNullParameter(obj, "obj");
        return new ItemEvent(clazz, obj);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof ItemEvent)) {
            return false;
        }
        ItemEvent itemEvent = (ItemEvent) other;
        return Intrinsics.areEqual(this.clazz, itemEvent.clazz) && Intrinsics.areEqual(this.obj, itemEvent.obj);
    }

    public int hashCode() {
        return (this.clazz.hashCode() * 31) + this.obj.hashCode();
    }

    public String toString() {
        return "ItemEvent(clazz=" + this.clazz + ", obj=" + this.obj + ')';
    }

    public ItemEvent(Class<?> clazz, Object obj) {
        Intrinsics.checkNotNullParameter(clazz, "clazz");
        Intrinsics.checkNotNullParameter(obj, "obj");
        this.clazz = clazz;
        this.obj = obj;
    }

    public final Class<?> getClazz() {
        return this.clazz;
    }

    public final Object getObj() {
        return this.obj;
    }
}
