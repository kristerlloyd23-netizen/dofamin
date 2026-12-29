package cbfg.rvadapter;

import android.content.Context;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import androidx.recyclerview.widget.RecyclerView;
import java.util.ArrayList;
import java.util.Collection;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.functions.Function3;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.TypeIntrinsics;

/* JADX INFO: compiled from: RVAdapter.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000°\u0001\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0010\u001e\n\u0002\b\u0006\n\u0002\u0010 \n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010!\n\u0002\b\u000e\n\u0002\u0010\"\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b!\n\u0002\u0018\u0002\n\u0002\b\u000b\u0018\u0000 z*\b\b\u0000\u0010\u0001*\u00020\u00022\u000e\u0012\n\u0012\b\u0012\u0004\u0012\u00020\u00020\u00040\u0003:\u0002z{B\u0015\u0012\u0006\u0010\u0005\u001a\u00020\u0006\u0012\u0006\u0010\u0007\u001a\u00020\b¢\u0006\u0002\u0010\tJ \u0010+\u001a\u00020\u00162\f\u0010,\u001a\b\u0012\u0004\u0012\u00028\u00000-2\b\b\u0002\u0010.\u001a\u00020\u000bH\u0002J\u0013\u0010/\u001a\u00020\u00162\u0006\u0010\u0013\u001a\u00028\u0000¢\u0006\u0002\u00100J\u001b\u0010/\u001a\u00020\u00162\u0006\u00101\u001a\u00020\u00142\u0006\u0010\u0013\u001a\u00028\u0000¢\u0006\u0002\u00102J\u001c\u00103\u001a\u00020\u00162\u0006\u00101\u001a\u00020\u00142\f\u0010,\u001a\b\u0012\u0004\u0012\u00028\u000004J\u0014\u00103\u001a\u00020\u00162\f\u0010,\u001a\b\u0012\u0004\u0012\u00028\u000004J\u0014\u00105\u001a\b\u0012\u0004\u0012\u00028\u00000\u00002\u0006\u00106\u001a\u000207J.\u00108\u001a\u00020\u00162\f\u00109\u001a\b\u0012\u0004\u0012\u00020\u00020\u00042\u0006\u0010\u0015\u001a\u00020\u00142\u000e\u0010:\u001a\n\u0012\u0004\u0012\u00020\u0002\u0018\u00010;H\u0002J\u001a\u0010<\u001a\u00020\u00162\b\b\u0002\u0010=\u001a\u00020\u000b2\b\b\u0002\u0010>\u001a\u00020\u000bJ\u0013\u0010?\u001a\u00020\u00162\u0006\u0010\u0013\u001a\u00028\u0000¢\u0006\u0002\u00100J\u001c\u0010?\u001a\u00020\u00162\n\u0010@\u001a\u0006\u0012\u0002\b\u00030\u00192\b\b\u0002\u0010>\u001a\u00020\u000bJ\u0006\u0010A\u001a\u00020\u0016J\u000e\u0010B\u001a\u00020\u00162\u0006\u00101\u001a\u00020\u0014J\u0014\u0010C\u001a\u00020\u00162\f\u0010,\u001a\b\u0012\u0004\u0012\u00028\u00000-J\b\u0010D\u001a\u00020\u0014H\u0016J\u0014\u0010E\u001a\u00020\u001a2\n\u0010@\u001a\u0006\u0012\u0002\b\u00030\u0019H\u0002J\u0010\u0010F\u001a\u00020\u00142\u0006\u0010\u0015\u001a\u00020\u0014H\u0016J\f\u0010G\u001a\b\u0012\u0004\u0012\u00028\u000004J\u0006\u0010H\u001a\u00020\u0014J\f\u0010I\u001a\b\u0012\u0004\u0012\u00028\u00000JJ\u0006\u0010K\u001a\u00020\u000bJ\u0012\u0010K\u001a\u00020\u000b2\n\u0010@\u001a\u0006\u0012\u0002\b\u00030\u0019J\u001e\u0010L\u001a\u00020\u00162\f\u00109\u001a\b\u0012\u0004\u0012\u00020\u00020\u00042\u0006\u0010\u0015\u001a\u00020\u0014H\u0016J,\u0010L\u001a\u00020\u00162\f\u00109\u001a\b\u0012\u0004\u0012\u00020\u00020\u00042\u0006\u0010\u0015\u001a\u00020\u00142\f\u0010:\u001a\b\u0012\u0004\u0012\u00020\u00020;H\u0016J\u001e\u0010M\u001a\b\u0012\u0004\u0012\u00020\u00020\u00042\u0006\u0010N\u001a\u00020O2\u0006\u0010P\u001a\u00020\u0014H\u0016J\u0016\u0010Q\u001a\u00020\u000b2\f\u00109\u001a\b\u0012\u0004\u0012\u00020\u00020\u0004H\u0016Jo\u0010R\u001a\u00020\u00162\u000e\u00109\u001a\n\u0012\u0006\b\u0001\u0012\u00020\u00020\u00042\u0006\u0010\u0012\u001a\u00020\u000f2M\u0010S\u001aI\u0012\u0013\u0012\u00110\u000f¢\u0006\f\b\u0010\u0012\b\b\u0011\u0012\u0004\b\b(\u0012\u0012\u0013\u0012\u00118\u0000¢\u0006\f\b\u0010\u0012\b\b\u0011\u0012\u0004\b\b(\u0013\u0012\u0013\u0012\u00110\u0014¢\u0006\f\b\u0010\u0012\b\b\u0011\u0012\u0004\b\b(\u0015\u0012\u0004\u0012\u00020\u0016\u0018\u00010\u000eH\u0002J\u0016\u0010T\u001a\u00020\u00162\f\u00109\u001a\b\u0012\u0004\u0012\u00020\u00020\u0004H\u0016J\u0016\u0010U\u001a\u00020\u00162\f\u00109\u001a\b\u0012\u0004\u0012\u00020\u00020\u0004H\u0016J\u0016\u0010V\u001a\u00020\u00162\f\u00109\u001a\b\u0012\u0004\u0012\u00020\u00020\u0004H\u0016J\u001d\u0010W\u001a\u00020\u00162\u0006\u0010\u0013\u001a\u00028\u00002\b\b\u0002\u0010X\u001a\u00020\u000b¢\u0006\u0002\u0010YJ\u0018\u0010Z\u001a\u00020\u00162\u0006\u00101\u001a\u00020\u00142\b\b\u0002\u0010X\u001a\u00020\u000bJ\u0014\u0010[\u001a\u00020\u00162\f\u0010,\u001a\b\u0012\u0004\u0012\u00028\u00000-J\u0016\u0010\\\u001a\u00020\u00162\u0006\u0010]\u001a\u00020\u00142\u0006\u0010^\u001a\u00020\u0014J%\u0010_\u001a\u00020\u00162\u0006\u00101\u001a\u00020\u00142\u0006\u0010`\u001a\u00028\u00002\b\b\u0002\u0010X\u001a\u00020\u000b¢\u0006\u0002\u0010aJ\u0013\u0010b\u001a\u00020\u00162\u0006\u0010\u0013\u001a\u00028\u0000¢\u0006\u0002\u00100J\u001d\u0010b\u001a\u00020\u00162\u0006\u0010\u0013\u001a\u00028\u00002\u0006\u00101\u001a\u00020\u0014H\u0002¢\u0006\u0002\u0010cJ\u0012\u0010b\u001a\u00020\u00162\n\u0010@\u001a\u0006\u0012\u0002\b\u00030\u0019J\u0010\u0010d\u001a\u00020\u00162\b\b\u0002\u0010.\u001a\u00020\u000bJ\u000e\u0010e\u001a\u00020\u00162\u0006\u00101\u001a\u00020\u0014J\u001e\u0010f\u001a\u00020\u00162\f\u0010,\u001a\b\u0012\u0004\u0012\u00028\u00000-2\b\b\u0002\u0010.\u001a\u00020\u000bJ \u0010g\u001a\u00020\u00162\u0006\u0010]\u001a\u00020\u00142\u0006\u0010^\u001a\u00020\u00142\b\b\u0002\u0010.\u001a\u00020\u000bJY\u0010h\u001a\b\u0012\u0004\u0012\u00028\u00000\u00002K\u0010i\u001aG\u0012\u0013\u0012\u00110\u000f¢\u0006\f\b\u0010\u0012\b\b\u0011\u0012\u0004\b\b(\u0012\u0012\u0013\u0012\u00118\u0000¢\u0006\f\b\u0010\u0012\b\b\u0011\u0012\u0004\b\b(\u0013\u0012\u0013\u0012\u00110\u0014¢\u0006\f\b\u0010\u0012\b\b\u0011\u0012\u0004\b\b(\u0015\u0012\u0004\u0012\u00020\u00160\u000eJY\u0010j\u001a\b\u0012\u0004\u0012\u00028\u00000\u00002K\u0010i\u001aG\u0012\u0013\u0012\u00110\u000f¢\u0006\f\b\u0010\u0012\b\b\u0011\u0012\u0004\b\b(\u0012\u0012\u0013\u0012\u00118\u0000¢\u0006\f\b\u0010\u0012\b\b\u0011\u0012\u0004\b\b(\u0013\u0012\u0013\u0012\u00110\u0014¢\u0006\f\b\u0010\u0012\b\b\u0011\u0012\u0004\b\b(\u0015\u0012\u0004\u0012\u00020\u00160\u000eJ0\u0010k\u001a\b\u0012\u0004\u0012\u00028\u00000\u00002\u000e\u0010\u001d\u001a\n\u0012\u0004\u0012\u00028\u0000\u0018\u0001042\b\b\u0002\u0010l\u001a\u00020\u000b2\b\b\u0002\u0010>\u001a\u00020\u000bJ\u0014\u0010m\u001a\b\u0012\u0004\u0012\u00028\u00000\u00002\u0006\u0010 \u001a\u00020!J3\u0010n\u001a\b\u0012\u0004\u0012\u00028\u00000\u0000\"\u0006\b\u0001\u0010o\u0018\u00012\u0006\u0010p\u001a\u00020q2\b\b\u0002\u0010r\u001a\u00020\u000b2\b\b\u0002\u0010>\u001a\u00020\u000bH\u0086\bJ4\u0010n\u001a\b\u0012\u0004\u0012\u00028\u00000\u00002\n\u0010@\u001a\u0006\u0012\u0002\b\u00030\u00192\u0006\u0010p\u001a\u00020q2\b\b\u0002\u0010r\u001a\u00020\u000b2\b\b\u0002\u0010>\u001a\u00020\u000bJ(\u0010n\u001a\b\u0012\u0004\u0012\u00028\u00000\u00002\u0006\u0010#\u001a\u00020\u000b2\b\b\u0002\u0010l\u001a\u00020\u000b2\b\b\u0002\u0010>\u001a\u00020\u000bJY\u0010s\u001a\b\u0012\u0004\u0012\u00028\u00000\u00002K\u0010i\u001aG\u0012\u0013\u0012\u00110\u000f¢\u0006\f\b\u0010\u0012\b\b\u0011\u0012\u0004\b\b(\u0012\u0012\u0013\u0012\u00110\u0002¢\u0006\f\b\u0010\u0012\b\b\u0011\u0012\u0004\b\b(\u0013\u0012\u0013\u0012\u00110\u0014¢\u0006\f\b\u0010\u0012\b\b\u0011\u0012\u0004\b\b(\u0015\u0012\u0004\u0012\u00020\u00160\u000eJ\u001e\u0010t\u001a\b\u0012\u0004\u0012\u00028\u00000\u00002\u0006\u0010(\u001a\u00020\b2\b\b\u0002\u0010\n\u001a\u00020\u000bJY\u0010u\u001a\b\u0012\u0004\u0012\u00028\u00000\u00002K\u0010i\u001aG\u0012\u0013\u0012\u00110\u000f¢\u0006\f\b\u0010\u0012\b\b\u0011\u0012\u0004\b\b(\u0012\u0012\u0013\u0012\u00110\u0002¢\u0006\f\b\u0010\u0012\b\b\u0011\u0012\u0004\b\b(\u0013\u0012\u0013\u0012\u00110\u0014¢\u0006\f\b\u0010\u0012\b\b\u0011\u0012\u0004\b\b(\u0015\u0012\u0004\u0012\u00020\u00160\u000eJ\u0018\u0010v\u001a\u00020\u00162\u0006\u0010w\u001a\u00020\u00022\b\b\u0002\u0010x\u001a\u00020\u000bJ\u001b\u0010y\u001a\u00020\u00162\u0006\u0010\u0013\u001a\u00028\u00002\u0006\u00101\u001a\u00020\u0014¢\u0006\u0002\u0010cR\u000e\u0010\n\u001a\u00020\u000bX\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\f\u001a\u0004\u0018\u00010\u0002X\u0082\u000e¢\u0006\u0002\n\u0000RU\u0010\r\u001aI\u0012\u0013\u0012\u00110\u000f¢\u0006\f\b\u0010\u0012\b\b\u0011\u0012\u0004\b\b(\u0012\u0012\u0013\u0012\u00118\u0000¢\u0006\f\b\u0010\u0012\b\b\u0011\u0012\u0004\b\b(\u0013\u0012\u0013\u0012\u00110\u0014¢\u0006\f\b\u0010\u0012\b\b\u0011\u0012\u0004\b\b(\u0015\u0012\u0004\u0012\u00020\u0016\u0018\u00010\u000eX\u0082\u000e¢\u0006\u0002\n\u0000R2\u0010\u0017\u001a&\u0012\b\u0012\u0006\u0012\u0002\b\u00030\u0019\u0012\u0004\u0012\u00020\u001a0\u0018j\u0012\u0012\b\u0012\u0006\u0012\u0002\b\u00030\u0019\u0012\u0004\u0012\u00020\u001a`\u001bX\u0082\u000e¢\u0006\u0002\n\u0000RU\u0010\u001c\u001aI\u0012\u0013\u0012\u00110\u000f¢\u0006\f\b\u0010\u0012\b\b\u0011\u0012\u0004\b\b(\u0012\u0012\u0013\u0012\u00118\u0000¢\u0006\f\b\u0010\u0012\b\b\u0011\u0012\u0004\b\b(\u0013\u0012\u0013\u0012\u00110\u0014¢\u0006\f\b\u0010\u0012\b\b\u0011\u0012\u0004\b\b(\u0015\u0012\u0004\u0012\u00020\u0016\u0018\u00010\u000eX\u0082\u000e¢\u0006\u0002\n\u0000R\u001e\u0010\u001d\u001a\u0012\u0012\u0004\u0012\u00028\u00000\u001ej\b\u0012\u0004\u0012\u00028\u0000`\u001fX\u0082\u0004¢\u0006\u0002\n\u0000R\u0010\u0010 \u001a\u0004\u0018\u00010!X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\"\u001a\u0004\u0018\u00010\u0002X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\bX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010#\u001a\u00020\u000bX\u0082\u000e¢\u0006\u0002\n\u0000R\u001e\u0010$\u001a\u0012\u0012\u0004\u0012\u00028\u00000%j\b\u0012\u0004\u0012\u00028\u0000`&X\u0082\u0004¢\u0006\u0002\n\u0000RU\u0010'\u001aI\u0012\u0013\u0012\u00110\u000f¢\u0006\f\b\u0010\u0012\b\b\u0011\u0012\u0004\b\b(\u0012\u0012\u0013\u0012\u00110\u0002¢\u0006\f\b\u0010\u0012\b\b\u0011\u0012\u0004\b\b(\u0013\u0012\u0013\u0012\u00110\u0014¢\u0006\f\b\u0010\u0012\b\b\u0011\u0012\u0004\b\b(\u0015\u0012\u0004\u0012\u00020\u0016\u0018\u00010\u000eX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010(\u001a\u00020\bX\u0082.¢\u0006\u0002\n\u0000RU\u0010)\u001aI\u0012\u0013\u0012\u00110\u000f¢\u0006\f\b\u0010\u0012\b\b\u0011\u0012\u0004\b\b(\u0012\u0012\u0013\u0012\u00110\u0002¢\u0006\f\b\u0010\u0012\b\b\u0011\u0012\u0004\b\b(\u0013\u0012\u0013\u0012\u00110\u0014¢\u0006\f\b\u0010\u0012\b\b\u0011\u0012\u0004\b\b(\u0015\u0012\u0004\u0012\u00020\u0016\u0018\u00010\u000eX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010*\u001a\u00020\u0014X\u0082\u000e¢\u0006\u0002\n\u0000¨\u0006|"}, d2 = {"Lcbfg/rvadapter/RVAdapter;", "T", "", "Landroidx/recyclerview/widget/RecyclerView$Adapter;", "Lcbfg/rvadapter/RVHolder;", "context", "Landroid/content/Context;", "rvHolderFactory", "Lcbfg/rvadapter/RVHolderFactory;", "(Landroid/content/Context;Lcbfg/rvadapter/RVHolderFactory;)V", "autoShowEmptyState", "", "emptyState", "itemClickListener", "Lkotlin/Function3;", "Landroid/view/View;", "Lkotlin/ParameterName;", "name", "view", "item", "", "position", "", "itemInfoMap", "Ljava/util/HashMap;", "Ljava/lang/Class;", "Lcbfg/rvadapter/RVAdapter$ItemInfo;", "Lkotlin/collections/HashMap;", "itemLongClickListener", "items", "Ljava/util/ArrayList;", "Lkotlin/collections/ArrayList;", "lifecycleHandler", "Lcbfg/rvadapter/RVLifecycleHandler;", "normalState", "selectable", "selections", "Ljava/util/HashSet;", "Lkotlin/collections/HashSet;", "stateClickListener", "stateHolderFactory", "stateLongClickListener", "tempPosition", "_selectList", "list", "", "strictCheck", "add", "(Ljava/lang/Object;)V", "index", "(ILjava/lang/Object;)V", "addList", "", "bind", "rv", "Landroidx/recyclerview/widget/RecyclerView;", "bindRVHolder", "holder", "payloads", "", "clear", "alsoSelections", "needNotify", "deselect", "clazz", "deselectAll", "deselectAt", "deselectList", "getItemCount", "getItemInfo", "getItemViewType", "getItems", "getRealItemCount", "getSelections", "", "isSelectable", "onBindViewHolder", "onCreateViewHolder", "parent", "Landroid/view/ViewGroup;", "viewType", "onFailedToRecycleView", "onItemClick", "clicker", "onViewAttachedToWindow", "onViewDetachedFromWindow", "onViewRecycled", "remove", "shouldNotify", "(Ljava/lang/Object;Z)V", "removeAt", "removeList", "removeRange", "fromIndex", "toIndex", "replaceAt", "newOne", "(ILjava/lang/Object;Z)V", "select", "(Ljava/lang/Object;I)V", "selectAll", "selectAt", "selectList", "selectRange", "setItemClickListener", "listener", "setItemLongClickListener", "setItems", "clearSelections", "setLifecycleHandler", "setSelectable", "B", "strategy", "Lcbfg/rvadapter/SelectStrategy;", "clearItsSelections", "setStateClickListener", "setStateHolderFactory", "setStateLongClickListener", "showStatePage", "state", "isEmptyState", "toggleSelectionState", "Companion", "ItemInfo", "adapter_release"}, k = 1, mv = {1, 5, 1}, xi = 48)
public final class RVAdapter<T> extends RecyclerView.Adapter<RVHolder<Object>> {
    public static final int FLAG_DESELECTED = 10102;
    public static final int FLAG_ITEM_CHANGED = 10105;
    public static final int FLAG_SELECTABLE = 10103;
    public static final int FLAG_SELECTED = 10101;
    public static final int FLAG_UNSELECTABLE = 10104;
    private static final String TIP_SELECT_DISABLED = "此类型数据当前不可选中！";
    private boolean autoShowEmptyState;
    private Object emptyState;
    private Function3<? super View, ? super T, ? super Integer, Unit> itemClickListener;
    private HashMap<Class<?>, ItemInfo> itemInfoMap;
    private Function3<? super View, ? super T, ? super Integer, Unit> itemLongClickListener;
    private final ArrayList<T> items;
    private RVLifecycleHandler lifecycleHandler;
    private Object normalState;
    private final RVHolderFactory rvHolderFactory;
    private boolean selectable;
    private final HashSet<T> selections;
    private Function3<? super View, Object, ? super Integer, Unit> stateClickListener;
    private RVHolderFactory stateHolderFactory;
    private Function3<? super View, Object, ? super Integer, Unit> stateLongClickListener;
    private int tempPosition;

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public /* bridge */ /* synthetic */ void onBindViewHolder(RecyclerView.ViewHolder viewHolder, int i, List list) {
        onBindViewHolder((RVHolder<Object>) viewHolder, i, (List<Object>) list);
    }

    public RVAdapter(Context context, RVHolderFactory rvHolderFactory) {
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(rvHolderFactory, "rvHolderFactory");
        this.rvHolderFactory = rvHolderFactory;
        this.items = new ArrayList<>();
        this.selections = new HashSet<>();
        this.itemInfoMap = new HashMap<>();
        this.autoShowEmptyState = true;
        RVHolderFactory rVHolderFactory = this.rvHolderFactory;
        LayoutInflater layoutInflaterFrom = LayoutInflater.from(context);
        Intrinsics.checkNotNullExpressionValue(layoutInflaterFrom, "from(context)");
        rVHolderFactory.setInflater$adapter_release(layoutInflaterFrom);
    }

    public final RVAdapter<T> bind(RecyclerView rv) {
        Intrinsics.checkNotNullParameter(rv, "rv");
        rv.setAdapter(this);
        return this;
    }

    public final RVAdapter<T> setItemClickListener(Function3<? super View, ? super T, ? super Integer, Unit> listener) {
        Intrinsics.checkNotNullParameter(listener, "listener");
        this.itemClickListener = listener;
        return this;
    }

    public final RVAdapter<T> setItemLongClickListener(Function3<? super View, ? super T, ? super Integer, Unit> listener) {
        Intrinsics.checkNotNullParameter(listener, "listener");
        this.itemLongClickListener = listener;
        return this;
    }

    public final RVAdapter<T> setStateClickListener(Function3<? super View, Object, ? super Integer, Unit> listener) {
        Intrinsics.checkNotNullParameter(listener, "listener");
        this.stateClickListener = listener;
        return this;
    }

    public final RVAdapter<T> setStateLongClickListener(Function3<? super View, Object, ? super Integer, Unit> listener) {
        Intrinsics.checkNotNullParameter(listener, "listener");
        this.stateLongClickListener = listener;
        return this;
    }

    public final RVAdapter<T> setLifecycleHandler(RVLifecycleHandler lifecycleHandler) {
        Intrinsics.checkNotNullParameter(lifecycleHandler, "lifecycleHandler");
        this.lifecycleHandler = lifecycleHandler;
        return this;
    }

    public static /* synthetic */ RVAdapter setStateHolderFactory$default(RVAdapter rVAdapter, RVHolderFactory rVHolderFactory, boolean z, int i, Object obj) {
        if ((i & 2) != 0) {
            z = true;
        }
        return rVAdapter.setStateHolderFactory(rVHolderFactory, z);
    }

    public final RVAdapter<T> setStateHolderFactory(RVHolderFactory stateHolderFactory, boolean autoShowEmptyState) {
        Intrinsics.checkNotNullParameter(stateHolderFactory, "stateHolderFactory");
        this.stateHolderFactory = stateHolderFactory;
        if (stateHolderFactory != null) {
            stateHolderFactory.setInflater$adapter_release(this.rvHolderFactory.getInflater$adapter_release());
            this.autoShowEmptyState = autoShowEmptyState;
            return this;
        }
        Intrinsics.throwUninitializedPropertyAccessException("stateHolderFactory");
        throw null;
    }

    public final List<T> getItems() {
        return this.items;
    }

    public final Set<T> getSelections() {
        return this.selections;
    }

    /* JADX INFO: renamed from: isSelectable, reason: from getter */
    public final boolean getSelectable() {
        return this.selectable;
    }

    public final boolean isSelectable(Class<?> clazz) {
        Intrinsics.checkNotNullParameter(clazz, "clazz");
        return this.selectable && getItemInfo(clazz).getSelectable();
    }

    public static /* synthetic */ RVAdapter setSelectable$default(RVAdapter rVAdapter, boolean z, boolean z2, boolean z3, int i, Object obj) {
        if ((i & 2) != 0) {
            z2 = true;
        }
        if ((i & 4) != 0) {
            z3 = true;
        }
        return rVAdapter.setSelectable(z, z2, z3);
    }

    public final RVAdapter<T> setSelectable(boolean selectable, boolean clearSelections, boolean needNotify) {
        this.selectable = selectable;
        if (clearSelections) {
            this.selections.clear();
        }
        if (needNotify) {
            notifyItemRangeChanged(0, this.items.size(), Integer.valueOf(selectable ? FLAG_SELECTABLE : FLAG_UNSELECTABLE));
        }
        return this;
    }

    public static /* synthetic */ RVAdapter setSelectable$default(RVAdapter rVAdapter, SelectStrategy strategy, boolean z, boolean z2, int i, Object obj) {
        if ((i & 2) != 0) {
            z = true;
        }
        if ((i & 4) != 0) {
            z2 = true;
        }
        Intrinsics.checkNotNullParameter(strategy, "strategy");
        Intrinsics.reifiedOperationMarker(4, "B");
        return rVAdapter.setSelectable(Object.class, strategy, z, z2);
    }

    public final /* synthetic */ <B> RVAdapter<T> setSelectable(SelectStrategy strategy, boolean clearItsSelections, boolean needNotify) {
        Intrinsics.checkNotNullParameter(strategy, "strategy");
        Intrinsics.reifiedOperationMarker(4, "B");
        return setSelectable(Object.class, strategy, clearItsSelections, needNotify);
    }

    public static /* synthetic */ RVAdapter setSelectable$default(RVAdapter rVAdapter, Class cls, SelectStrategy selectStrategy, boolean z, boolean z2, int i, Object obj) {
        if ((i & 4) != 0) {
            z = true;
        }
        if ((i & 8) != 0) {
            z2 = true;
        }
        return rVAdapter.setSelectable(cls, selectStrategy, z, z2);
    }

    public final RVAdapter<T> setSelectable(Class<?> clazz, SelectStrategy strategy, boolean clearItsSelections, boolean needNotify) {
        Intrinsics.checkNotNullParameter(clazz, "clazz");
        Intrinsics.checkNotNullParameter(strategy, "strategy");
        ItemInfo itemInfo = getItemInfo(clazz);
        if (strategy == SelectStrategy.UNSELECTABLE) {
            itemInfo.setSelectable(false);
            itemInfo.setMultiSelectable(false);
            Iterator<Map.Entry<Class<?>, ItemInfo>> it = this.itemInfoMap.entrySet().iterator();
            while (it.hasNext()) {
                if (it.next().getValue().getSelectable()) {
                    this.selectable = true;
                    break;
                }
            }
        } else {
            itemInfo.setSelectable(true);
            itemInfo.setMultiSelectable(strategy == SelectStrategy.MULTI_SELECTABLE);
            this.selectable = true;
        }
        if (clearItsSelections) {
            deselect(clazz, false);
        }
        if (needNotify) {
            notifyItemRangeChanged(0, this.items.size(), new ItemEvent(clazz, strategy));
        }
        return this;
    }

    public static /* synthetic */ RVAdapter setItems$default(RVAdapter rVAdapter, List list, boolean z, boolean z2, int i, Object obj) {
        if ((i & 2) != 0) {
            z = true;
        }
        if ((i & 4) != 0) {
            z2 = true;
        }
        return rVAdapter.setItems(list, z, z2);
    }

    public final RVAdapter<T> setItems(List<? extends T> items, boolean clearSelections, boolean needNotify) {
        clear(clearSelections, false);
        List<? extends T> list = items;
        if (!(list == null || list.isEmpty())) {
            this.items.addAll(list);
        }
        if (needNotify) {
            notifyDataSetChanged();
        }
        return this;
    }

    public final void add(T item) {
        Intrinsics.checkNotNullParameter(item, "item");
        add(this.items.size(), item);
    }

    public final void add(int index, T item) {
        Intrinsics.checkNotNullParameter(item, "item");
        this.items.add(index, item);
        notifyItemInserted(index);
    }

    public final void addList(List<? extends T> list) {
        Intrinsics.checkNotNullParameter(list, "list");
        addList(this.items.size(), list);
    }

    public final void addList(int index, List<? extends T> list) {
        Intrinsics.checkNotNullParameter(list, "list");
        this.items.addAll(index, list);
        notifyItemRangeInserted(index, list.size());
    }

    public static /* synthetic */ void remove$default(RVAdapter rVAdapter, Object obj, boolean z, int i, Object obj2) {
        if ((i & 2) != 0) {
            z = true;
        }
        rVAdapter.remove(obj, z);
    }

    public final void remove(T item, boolean shouldNotify) {
        Intrinsics.checkNotNullParameter(item, "item");
        this.selections.remove(item);
        int iIndexOf = this.items.indexOf(item);
        if (iIndexOf == -1) {
            return;
        }
        this.items.remove(item);
        if (shouldNotify) {
            notifyItemRemoved(iIndexOf);
        }
    }

    public static /* synthetic */ void removeAt$default(RVAdapter rVAdapter, int i, boolean z, int i2, Object obj) {
        if ((i2 & 2) != 0) {
            z = true;
        }
        rVAdapter.removeAt(i, z);
    }

    public final void removeAt(int index, boolean shouldNotify) {
        this.selections.remove(this.items.remove(index));
        if (shouldNotify) {
            notifyItemRemoved(index);
        }
    }

    public static /* synthetic */ void replaceAt$default(RVAdapter rVAdapter, int i, Object obj, boolean z, int i2, Object obj2) {
        if ((i2 & 4) != 0) {
            z = true;
        }
        rVAdapter.replaceAt(i, obj, z);
    }

    public final void replaceAt(int index, T newOne, boolean shouldNotify) {
        Intrinsics.checkNotNullParameter(newOne, "newOne");
        T tRemove = this.items.remove(index);
        Intrinsics.checkNotNullExpressionValue(tRemove, "items.removeAt(index)");
        this.items.add(index, newOne);
        if (this.selections.contains(tRemove)) {
            this.selections.remove(tRemove);
            this.selections.add(newOne);
        }
        if (shouldNotify) {
            notifyItemChanged(index, Integer.valueOf(FLAG_ITEM_CHANGED));
        }
    }

    public final void removeList(Collection<? extends T> list) {
        Intrinsics.checkNotNullParameter(list, "list");
        if (!list.isEmpty()) {
            this.items.removeAll(list);
            this.selections.removeAll(list);
            notifyDataSetChanged();
        }
    }

    public final void removeRange(int fromIndex, int toIndex) {
        List<T> listSubList = this.items.subList(fromIndex, toIndex);
        Intrinsics.checkNotNullExpressionValue(listSubList, "items.subList(fromIndex, toIndex)");
        List<T> list = listSubList;
        if (!list.isEmpty()) {
            this.selections.removeAll(list);
            listSubList.clear();
            notifyItemRangeRemoved(fromIndex, toIndex - fromIndex);
        }
    }

    public static /* synthetic */ void clear$default(RVAdapter rVAdapter, boolean z, boolean z2, int i, Object obj) {
        if ((i & 1) != 0) {
            z = true;
        }
        if ((i & 2) != 0) {
            z2 = true;
        }
        rVAdapter.clear(z, z2);
    }

    public final void clear(boolean alsoSelections, boolean needNotify) {
        this.items.clear();
        if (alsoSelections) {
            this.selections.clear();
        }
        if (needNotify) {
            notifyDataSetChanged();
        }
    }

    public final void select(T item) {
        Intrinsics.checkNotNullParameter(item, "item");
        select(item, this.items.indexOf(item));
    }

    public final void selectAt(int index) {
        T t = this.items.get(index);
        Intrinsics.checkNotNullExpressionValue(t, "items[index]");
        select(t, index);
    }

    private final void select(T item, int index) {
        T next;
        if (!isSelectable(item.getClass())) {
            throw new IllegalArgumentException(TIP_SELECT_DISABLED.toString());
        }
        if (this.selections.contains(item)) {
            return;
        }
        if (!getItemInfo(item.getClass()).getMultiSelectable()) {
            Iterator<T> it = this.selections.iterator();
            do {
                if (!it.hasNext()) {
                    next = null;
                    break;
                }
                next = it.next();
            } while (!Intrinsics.areEqual(next.getClass(), item.getClass()));
            if (next != null) {
                this.selections.remove(next);
                int iIndexOf = this.items.indexOf(next);
                if (iIndexOf != -1) {
                    notifyItemChanged(iIndexOf, Integer.valueOf(FLAG_DESELECTED));
                }
            }
        }
        this.selections.add(item);
        if (index != -1) {
            notifyItemChanged(index, Integer.valueOf(FLAG_SELECTED));
        }
    }

    public static /* synthetic */ void selectList$default(RVAdapter rVAdapter, Collection collection, boolean z, int i, Object obj) {
        if ((i & 2) != 0) {
            z = false;
        }
        rVAdapter.selectList(collection, z);
    }

    public final void selectList(Collection<? extends T> list, boolean strictCheck) {
        Intrinsics.checkNotNullParameter(list, "list");
        _selectList(list, strictCheck);
        notifyItemRangeChanged(0, this.items.size(), Integer.valueOf(FLAG_SELECTED));
    }

    public static /* synthetic */ void selectRange$default(RVAdapter rVAdapter, int i, int i2, boolean z, int i3, Object obj) {
        if ((i3 & 4) != 0) {
            z = false;
        }
        rVAdapter.selectRange(i, i2, z);
    }

    public final void selectRange(int fromIndex, int toIndex, boolean strictCheck) {
        List<T> listSubList = this.items.subList(fromIndex, toIndex);
        Intrinsics.checkNotNullExpressionValue(listSubList, "items.subList(fromIndex, toIndex)");
        _selectList(listSubList, strictCheck);
        notifyItemRangeChanged(fromIndex, toIndex - fromIndex, Integer.valueOf(FLAG_SELECTED));
    }

    static /* synthetic */ void _selectList$default(RVAdapter rVAdapter, Collection collection, boolean z, int i, Object obj) {
        if ((i & 2) != 0) {
            z = false;
        }
        rVAdapter._selectList(collection, z);
    }

    /* JADX WARN: Multi-variable type inference failed */
    private final void _selectList(Collection<? extends T> list, boolean strictCheck) {
        if (list.isEmpty()) {
            return;
        }
        if (!strictCheck) {
            Object objFirst = CollectionsKt.first(list);
            if (!isSelectable(objFirst.getClass())) {
                throw new IllegalArgumentException(TIP_SELECT_DISABLED.toString());
            }
            if (!getItemInfo(objFirst.getClass()).getMultiSelectable()) {
                if (!(list.size() == 1)) {
                    throw new IllegalArgumentException(('\'' + objFirst.getClass() + "' 类型数据只能单选，不可以多选！").toString());
                }
            }
            if (list.size() == 1) {
                select(objFirst);
                return;
            } else {
                this.selections.addAll(list);
                return;
            }
        }
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        for (T t : list) {
            Class<?> cls = t.getClass();
            Object obj = linkedHashMap.get(cls);
            if (obj == null) {
                obj = (List) new ArrayList();
                linkedHashMap.put(cls, obj);
            }
            ((List) obj).add(t);
        }
        Iterator it = linkedHashMap.entrySet().iterator();
        while (it.hasNext()) {
            _selectList((List) ((Map.Entry) it.next()).getValue(), false);
        }
    }

    public final void select(Class<?> clazz) {
        T next;
        Intrinsics.checkNotNullParameter(clazz, "clazz");
        if (this.items.isEmpty()) {
            return;
        }
        if (!isSelectable(clazz)) {
            throw new IllegalArgumentException(TIP_SELECT_DISABLED.toString());
        }
        if (!getItemInfo(clazz).getMultiSelectable()) {
            Iterator<T> it = this.items.iterator();
            do {
                if (!it.hasNext()) {
                    next = null;
                    break;
                }
                next = it.next();
            } while (!Intrinsics.areEqual(next.getClass(), clazz));
            if (next == null) {
                return;
            }
            select(next);
            return;
        }
        for (T t : this.items) {
            if (Intrinsics.areEqual(t.getClass(), clazz)) {
                this.selections.add(t);
            }
        }
        notifyItemRangeChanged(0, this.items.size(), Integer.valueOf(FLAG_SELECTED));
    }

    public static /* synthetic */ void selectAll$default(RVAdapter rVAdapter, boolean z, int i, Object obj) {
        if ((i & 1) != 0) {
            z = false;
        }
        rVAdapter.selectAll(z);
    }

    public final void selectAll(boolean strictCheck) {
        selectList(this.items, strictCheck);
    }

    public final void deselectAt(int index) {
        this.selections.remove(this.items.get(index));
        notifyItemChanged(index, Integer.valueOf(FLAG_DESELECTED));
    }

    public final void deselect(T item) {
        Intrinsics.checkNotNullParameter(item, "item");
        this.selections.remove(item);
        int iIndexOf = this.items.indexOf(item);
        if (iIndexOf != -1) {
            notifyItemChanged(iIndexOf, Integer.valueOf(FLAG_DESELECTED));
        }
    }

    public final void deselectList(Collection<? extends T> list) {
        Intrinsics.checkNotNullParameter(list, "list");
        if (!this.selections.isEmpty()) {
            this.selections.removeAll(list);
            notifyItemRangeChanged(0, this.items.size(), Integer.valueOf(FLAG_DESELECTED));
        }
    }

    public static /* synthetic */ void deselect$default(RVAdapter rVAdapter, Class cls, boolean z, int i, Object obj) {
        if ((i & 2) != 0) {
            z = true;
        }
        rVAdapter.deselect(cls, z);
    }

    public final void deselect(Class<?> clazz, boolean needNotify) {
        Intrinsics.checkNotNullParameter(clazz, "clazz");
        if (!this.selections.isEmpty()) {
            HashSet<T> hashSet = this.selections;
            HashSet<T> hashSet2 = hashSet;
            List listFilterIsInstance = CollectionsKt.filterIsInstance(hashSet, clazz);
            if (hashSet2 == null) {
                throw new NullPointerException("null cannot be cast to non-null type kotlin.collections.MutableCollection<T>");
            }
            TypeIntrinsics.asMutableCollection(hashSet2).removeAll(listFilterIsInstance);
            if (needNotify) {
                notifyItemRangeChanged(0, this.items.size(), Integer.valueOf(FLAG_DESELECTED));
            }
        }
    }

    public final void deselectAll() {
        if (!this.selections.isEmpty()) {
            this.selections.clear();
            notifyItemRangeChanged(0, this.items.size(), Integer.valueOf(FLAG_DESELECTED));
        }
    }

    public static /* synthetic */ void showStatePage$default(RVAdapter rVAdapter, Object obj, boolean z, int i, Object obj2) {
        if ((i & 2) != 0) {
            z = false;
        }
        rVAdapter.showStatePage(obj, z);
    }

    public final void showStatePage(Object state, boolean isEmptyState) {
        Intrinsics.checkNotNullParameter(state, "state");
        if (isEmptyState) {
            this.emptyState = state;
            this.normalState = null;
        } else {
            this.normalState = state;
        }
        notifyDataSetChanged();
    }

    private final ItemInfo getItemInfo(Class<?> clazz) {
        ItemInfo itemInfo = this.itemInfoMap.get(clazz);
        if (itemInfo != null) {
            return itemInfo;
        }
        ItemInfo itemInfo2 = new ItemInfo(this.itemInfoMap.size(), false, false, 6, null);
        this.itemInfoMap.put(clazz, itemInfo2);
        return itemInfo2;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public int getItemViewType(int position) {
        if (this.items.isEmpty()) {
            Object obj = this.normalState;
            if (obj == null) {
                obj = this.emptyState;
            }
            if (obj != null) {
                RVHolderFactory rVHolderFactory = this.stateHolderFactory;
                if (rVHolderFactory != null) {
                    return rVHolderFactory.getItemViewType(position, obj);
                }
                Intrinsics.throwUninitializedPropertyAccessException("stateHolderFactory");
                throw null;
            }
        }
        this.tempPosition = position;
        T t = this.items.get(position);
        Intrinsics.checkNotNullExpressionValue(t, "items[position]");
        int itemViewType = this.rvHolderFactory.getItemViewType(position, t);
        return itemViewType != -1 ? itemViewType : getItemInfo(t.getClass()).getViewType();
    }

    public final int getRealItemCount() {
        return this.items.size();
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public int getItemCount() {
        if (this.items.isEmpty()) {
            return (this.normalState == null && this.emptyState == null) ? 0 : 1;
        }
        this.normalState = null;
        if (!this.autoShowEmptyState) {
            this.emptyState = null;
        }
        return this.items.size();
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public RVHolder<Object> onCreateViewHolder(ViewGroup parent, int viewType) {
        Intrinsics.checkNotNullParameter(parent, "parent");
        if (this.items.isEmpty()) {
            final Object obj = this.normalState;
            if (obj == null) {
                obj = this.emptyState;
            }
            if (obj != null) {
                RVHolderFactory rVHolderFactory = this.stateHolderFactory;
                if (rVHolderFactory == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("stateHolderFactory");
                    throw null;
                }
                final RVHolder<? extends Object> rVHolderCreateViewHolder = rVHolderFactory.createViewHolder(parent, viewType, this);
                final Function3<? super View, Object, ? super Integer, Unit> function3 = this.stateClickListener;
                View.OnClickListener onClickListener = function3 == null ? null : new View.OnClickListener() { // from class: cbfg.rvadapter.-$$Lambda$RVAdapter$fWFsKO-HNprT5BlcjCFlwNpQRL0
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view) {
                        RVAdapter.m7onCreateViewHolder$lambda13$lambda12(function3, obj, rVHolderCreateViewHolder, view);
                    }
                };
                final Function3<? super View, Object, ? super Integer, Unit> function4 = this.stateLongClickListener;
                rVHolderCreateViewHolder.setListeners(onClickListener, function4 != null ? new View.OnLongClickListener() { // from class: cbfg.rvadapter.-$$Lambda$RVAdapter$SgjAXqOCGZ5WMzRGYhRRVXOxbZw
                    @Override // android.view.View.OnLongClickListener
                    public final boolean onLongClick(View view) {
                        return RVAdapter.m8onCreateViewHolder$lambda15$lambda14(function4, obj, rVHolderCreateViewHolder, view);
                    }
                } : null);
                return rVHolderCreateViewHolder;
            }
        }
        T t = this.items.get(this.tempPosition);
        Intrinsics.checkNotNullExpressionValue(t, "items[tempPosition]");
        final RVHolder<? extends Object> rVHolderCreateViewHolder2 = this.rvHolderFactory.createViewHolder(parent, viewType, t);
        final Function3<? super View, ? super T, ? super Integer, Unit> function5 = this.itemClickListener;
        View.OnClickListener onClickListener2 = function5 == null ? null : new View.OnClickListener() { // from class: cbfg.rvadapter.-$$Lambda$RVAdapter$mhThi6z6efQxUlvhDvPL8z7HkrQ
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                RVAdapter.m9onCreateViewHolder$lambda17$lambda16(this.f$0, rVHolderCreateViewHolder2, function5, view);
            }
        };
        final Function3<? super View, ? super T, ? super Integer, Unit> function6 = this.itemLongClickListener;
        rVHolderCreateViewHolder2.setListeners(onClickListener2, function6 != null ? new View.OnLongClickListener() { // from class: cbfg.rvadapter.-$$Lambda$RVAdapter$YHN4H9SZN72cHy8wp2wQCpXKYEM
            @Override // android.view.View.OnLongClickListener
            public final boolean onLongClick(View view) {
                return RVAdapter.m10onCreateViewHolder$lambda19$lambda18(this.f$0, rVHolderCreateViewHolder2, function6, view);
            }
        } : null);
        return rVHolderCreateViewHolder2;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: onCreateViewHolder$lambda-13$lambda-12, reason: not valid java name */
    public static final void m7onCreateViewHolder$lambda13$lambda12(Function3 this_run, Object obj, RVHolder holder, View it) {
        Intrinsics.checkNotNullParameter(this_run, "$this_run");
        Intrinsics.checkNotNullParameter(holder, "$holder");
        Intrinsics.checkNotNullExpressionValue(it, "it");
        this_run.invoke(it, obj, Integer.valueOf(holder.getBindingAdapterPosition()));
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: onCreateViewHolder$lambda-15$lambda-14, reason: not valid java name */
    public static final boolean m8onCreateViewHolder$lambda15$lambda14(Function3 this_run, Object obj, RVHolder holder, View it) {
        Intrinsics.checkNotNullParameter(this_run, "$this_run");
        Intrinsics.checkNotNullParameter(holder, "$holder");
        Intrinsics.checkNotNullExpressionValue(it, "it");
        this_run.invoke(it, obj, Integer.valueOf(holder.getBindingAdapterPosition()));
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: onCreateViewHolder$lambda-17$lambda-16, reason: not valid java name */
    public static final void m9onCreateViewHolder$lambda17$lambda16(RVAdapter this$0, RVHolder holder, Function3 this_run, View it) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Intrinsics.checkNotNullParameter(holder, "$holder");
        Intrinsics.checkNotNullParameter(this_run, "$this_run");
        Intrinsics.checkNotNullExpressionValue(it, "it");
        this$0.onItemClick(holder, it, this_run);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: onCreateViewHolder$lambda-19$lambda-18, reason: not valid java name */
    public static final boolean m10onCreateViewHolder$lambda19$lambda18(RVAdapter this$0, RVHolder holder, Function3 this_run, View it) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Intrinsics.checkNotNullParameter(holder, "$holder");
        Intrinsics.checkNotNullParameter(this_run, "$this_run");
        Intrinsics.checkNotNullExpressionValue(it, "it");
        this$0.onItemClick(holder, it, this_run);
        return true;
    }

    private final void onItemClick(RVHolder<? extends Object> holder, View view, Function3<? super View, ? super T, ? super Integer, Unit> clicker) {
        int bindingAdapterPosition = holder.getBindingAdapterPosition();
        boolean z = false;
        if (bindingAdapterPosition >= 0 && bindingAdapterPosition < this.items.size()) {
            z = true;
        }
        if (!z || clicker == null) {
            return;
        }
        T t = this.items.get(bindingAdapterPosition);
        Intrinsics.checkNotNullExpressionValue(t, "items[position]");
        clicker.invoke(view, t, Integer.valueOf(bindingAdapterPosition));
    }

    public final void toggleSelectionState(T item, int index) {
        Intrinsics.checkNotNullParameter(item, "item");
        if (isSelectable(item.getClass())) {
            if (!getItemInfo(item.getClass()).getMultiSelectable()) {
                select(item, index);
            } else if (this.selections.contains(item)) {
                deselectAt(index);
            } else {
                selectAt(index);
            }
        }
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public void onBindViewHolder(RVHolder<Object> holder, int position) {
        Intrinsics.checkNotNullParameter(holder, "holder");
        bindRVHolder(holder, position, null);
    }

    public void onBindViewHolder(RVHolder<Object> holder, int position, List<Object> payloads) {
        Intrinsics.checkNotNullParameter(holder, "holder");
        Intrinsics.checkNotNullParameter(payloads, "payloads");
        bindRVHolder(holder, position, payloads);
    }

    private final void bindRVHolder(RVHolder<Object> holder, int position, List<Object> payloads) {
        if (this.items.isEmpty()) {
            Object obj = this.normalState;
            if (obj == null) {
                obj = this.emptyState;
            }
            Object obj2 = obj;
            if (obj2 == null) {
                return;
            }
            RVHolder.setContent$default(holder, obj2, false, null, 4, null);
            return;
        }
        T t = this.items.get(position);
        Intrinsics.checkNotNullExpressionValue(t, "items[position]");
        boolean z = true;
        boolean z2 = isSelectable(t.getClass()) && this.selections.contains(t);
        List<Object> list = payloads;
        if (list != null && !list.isEmpty()) {
            z = false;
        }
        if (z) {
            RVHolder.setContent$default(holder, t, z2, null, 4, null);
        } else {
            holder.setContent(t, z2, payloads.get(0));
        }
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public void onViewRecycled(RVHolder<Object> holder) {
        Intrinsics.checkNotNullParameter(holder, "holder");
        RVHolder<Object> rVHolder = holder;
        super.onViewRecycled(rVHolder);
        RVLifecycleHandler rVLifecycleHandler = this.lifecycleHandler;
        if (rVLifecycleHandler == null) {
            return;
        }
        rVLifecycleHandler.onViewRecycled(rVHolder);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public boolean onFailedToRecycleView(RVHolder<Object> holder) {
        Intrinsics.checkNotNullParameter(holder, "holder");
        RVLifecycleHandler rVLifecycleHandler = this.lifecycleHandler;
        if (rVLifecycleHandler != null) {
            return rVLifecycleHandler.onFailedToRecycleView(holder);
        }
        return super.onFailedToRecycleView(holder);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public void onViewAttachedToWindow(RVHolder<Object> holder) {
        Intrinsics.checkNotNullParameter(holder, "holder");
        RVHolder<Object> rVHolder = holder;
        super.onViewAttachedToWindow(rVHolder);
        RVLifecycleHandler rVLifecycleHandler = this.lifecycleHandler;
        if (rVLifecycleHandler == null) {
            return;
        }
        rVLifecycleHandler.onViewAttachedToWindow(rVHolder);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public void onViewDetachedFromWindow(RVHolder<Object> holder) {
        Intrinsics.checkNotNullParameter(holder, "holder");
        RVHolder<Object> rVHolder = holder;
        super.onViewDetachedFromWindow(rVHolder);
        RVLifecycleHandler rVLifecycleHandler = this.lifecycleHandler;
        if (rVLifecycleHandler == null) {
            return;
        }
        rVLifecycleHandler.onViewDetachedFromWindow(rVHolder);
    }

    /* JADX INFO: compiled from: RVAdapter.kt */
    @Metadata(d1 = {"\u0000\u001e\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0012\n\u0002\u0010\u000e\n\u0000\b\u0082\b\u0018\u00002\u00020\u0001B#\u0012\b\b\u0002\u0010\u0002\u001a\u00020\u0003\u0012\b\b\u0002\u0010\u0004\u001a\u00020\u0005\u0012\b\b\u0002\u0010\u0006\u001a\u00020\u0005¢\u0006\u0002\u0010\u0007J\t\u0010\u0010\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0011\u001a\u00020\u0005HÆ\u0003J\t\u0010\u0012\u001a\u00020\u0005HÆ\u0003J'\u0010\u0013\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00052\b\b\u0002\u0010\u0006\u001a\u00020\u0005HÆ\u0001J\u0013\u0010\u0014\u001a\u00020\u00052\b\u0010\u0015\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0016\u001a\u00020\u0003HÖ\u0001J\t\u0010\u0017\u001a\u00020\u0018HÖ\u0001R\u001a\u0010\u0006\u001a\u00020\u0005X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\b\u0010\t\"\u0004\b\n\u0010\u000bR\u001a\u0010\u0004\u001a\u00020\u0005X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\f\u0010\t\"\u0004\b\r\u0010\u000bR\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\u000f¨\u0006\u0019"}, d2 = {"Lcbfg/rvadapter/RVAdapter$ItemInfo;", "", "viewType", "", "selectable", "", "multiSelectable", "(IZZ)V", "getMultiSelectable", "()Z", "setMultiSelectable", "(Z)V", "getSelectable", "setSelectable", "getViewType", "()I", "component1", "component2", "component3", "copy", "equals", "other", "hashCode", "toString", "", "adapter_release"}, k = 1, mv = {1, 5, 1}, xi = 48)
    private static final /* data */ class ItemInfo {
        private boolean multiSelectable;
        private boolean selectable;
        private final int viewType;

        public ItemInfo() {
            this(0, false, false, 7, null);
        }

        public static /* synthetic */ ItemInfo copy$default(ItemInfo itemInfo, int i, boolean z, boolean z2, int i2, Object obj) {
            if ((i2 & 1) != 0) {
                i = itemInfo.viewType;
            }
            if ((i2 & 2) != 0) {
                z = itemInfo.selectable;
            }
            if ((i2 & 4) != 0) {
                z2 = itemInfo.multiSelectable;
            }
            return itemInfo.copy(i, z, z2);
        }

        /* JADX INFO: renamed from: component1, reason: from getter */
        public final int getViewType() {
            return this.viewType;
        }

        /* JADX INFO: renamed from: component2, reason: from getter */
        public final boolean getSelectable() {
            return this.selectable;
        }

        /* JADX INFO: renamed from: component3, reason: from getter */
        public final boolean getMultiSelectable() {
            return this.multiSelectable;
        }

        public final ItemInfo copy(int viewType, boolean selectable, boolean multiSelectable) {
            return new ItemInfo(viewType, selectable, multiSelectable);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof ItemInfo)) {
                return false;
            }
            ItemInfo itemInfo = (ItemInfo) other;
            return this.viewType == itemInfo.viewType && this.selectable == itemInfo.selectable && this.multiSelectable == itemInfo.multiSelectable;
        }

        /* JADX WARN: Multi-variable type inference failed */
        /* JADX WARN: Type inference failed for: r0v2, types: [int] */
        /* JADX WARN: Type inference failed for: r0v4, types: [int] */
        /* JADX WARN: Type inference failed for: r1v1, types: [int] */
        /* JADX WARN: Type inference failed for: r1v3 */
        /* JADX WARN: Type inference failed for: r1v4 */
        /* JADX WARN: Type inference failed for: r2v0 */
        /* JADX WARN: Type inference failed for: r2v1, types: [int] */
        /* JADX WARN: Type inference failed for: r2v2 */
        public int hashCode() {
            int i = this.viewType * 31;
            boolean z = this.selectable;
            ?? r1 = z;
            if (z) {
                r1 = 1;
            }
            int i2 = (i + r1) * 31;
            boolean z2 = this.multiSelectable;
            return i2 + (z2 ? 1 : z2);
        }

        public String toString() {
            return "ItemInfo(viewType=" + this.viewType + ", selectable=" + this.selectable + ", multiSelectable=" + this.multiSelectable + ')';
        }

        public ItemInfo(int i, boolean z, boolean z2) {
            this.viewType = i;
            this.selectable = z;
            this.multiSelectable = z2;
        }

        public /* synthetic */ ItemInfo(int i, boolean z, boolean z2, int i2, DefaultConstructorMarker defaultConstructorMarker) {
            this((i2 & 1) != 0 ? 0 : i, (i2 & 2) != 0 ? false : z, (i2 & 4) != 0 ? false : z2);
        }

        public final int getViewType() {
            return this.viewType;
        }

        public final boolean getSelectable() {
            return this.selectable;
        }

        public final void setSelectable(boolean z) {
            this.selectable = z;
        }

        public final boolean getMultiSelectable() {
            return this.multiSelectable;
        }

        public final void setMultiSelectable(boolean z) {
            this.multiSelectable = z;
        }
    }
}
