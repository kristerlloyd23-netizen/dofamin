###### Class com.afollestad.materialdialogs.list.DialogSingleChoiceExtKt (com.afollestad.materialdialogs.list.DialogSingleChoiceExtKt)
.class public final Lcom/afollestad/materialdialogs/list/DialogSingleChoiceExtKt;
.super Ljava/lang/Object;
.source "DialogSingleChoiceExt.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nDialogSingleChoiceExt.kt\nKotlin\n*S Kotlin\n*F\n+ 1 DialogSingleChoiceExt.kt\ncom/afollestad/materialdialogs/list/DialogSingleChoiceExtKt\n*L\n1#1,148:1\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000@\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0010 \n\u0002\u0010\r\n\u0000\n\u0002\u0010\u0015\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0006\u001a\u0012\u0010\u0000\u001a\u00020\u0001*\u00020\u00022\u0006\u0010\u0003\u001a\u00020\u0004\u001a\u0012\u0010\u0005\u001a\u00020\u0006*\u00020\u00022\u0006\u0010\u0003\u001a\u00020\u0004\u001a\u00a4\u0001\u0010\u0007\u001a\u00020\u0002*\u00020\u00022\n\u0008\u0003\u0010\u0008\u001a\u0004\u0018\u00010\u00042\u0010\u0008\u0002\u0010\t\u001a\n\u0012\u0004\u0012\u00020\u000b\u0018\u00010\n2\n\u0008\u0002\u0010\u000c\u001a\u0004\u0018\u00010\r2\u0008\u0008\u0002\u0010\u000e\u001a\u00020\u00042\u0008\u0008\u0002\u0010\u000f\u001a\u00020\u00062S\u0008\u0002\u0010\u0010\u001aM\u0012\u0013\u0012\u00110\u0002\u00a2\u0006\u000c\u0008\u0012\u0012\u0008\u0008\u0013\u0012\u0004\u0008\u0008(\u0014\u0012\u0013\u0012\u00110\u0004\u00a2\u0006\u000c\u0008\u0012\u0012\u0008\u0008\u0013\u0012\u0004\u0008\u0008(\u0003\u0012\u0013\u0012\u00110\u000b\u00a2\u0006\u000c\u0008\u0012\u0012\u0008\u0008\u0013\u0012\u0004\u0008\u0008(\u0015\u0012\u0004\u0012\u00020\u0001\u0018\u00010\u0011j\u0002`\u0016H\u0007\u00a2\u0006\u0002\u0010\u0017\u001a\u0012\u0010\u0018\u001a\u00020\u0001*\u00020\u00022\u0006\u0010\u0003\u001a\u00020\u0004\u001a\u0012\u0010\u0019\u001a\u00020\u0001*\u00020\u00022\u0006\u0010\u0003\u001a\u00020\u0004\u001a\u008e\u0001\u0010\u001a\u001a\u00020\u0002*\u00020\u00022\n\u0008\u0003\u0010\u0008\u001a\u0004\u0018\u00010\u00042\u0010\u0008\u0002\u0010\t\u001a\n\u0012\u0004\u0012\u00020\u000b\u0018\u00010\n2\n\u0008\u0002\u0010\u000c\u001a\u0004\u0018\u00010\r2S\u0008\u0002\u0010\u0010\u001aM\u0012\u0013\u0012\u00110\u0002\u00a2\u0006\u000c\u0008\u0012\u0012\u0008\u0008\u0013\u0012\u0004\u0008\u0008(\u0014\u0012\u0013\u0012\u00110\u0004\u00a2\u0006\u000c\u0008\u0012\u0012\u0008\u0008\u0013\u0012\u0004\u0008\u0008(\u0003\u0012\u0013\u0012\u00110\u000b\u00a2\u0006\u000c\u0008\u0012\u0012\u0008\u0008\u0013\u0012\u0004\u0008\u0008(\u0015\u0012\u0004\u0012\u00020\u0001\u0018\u00010\u0011j\u0002`\u0016\u00a2\u0006\u0002\u0010\u001b\u00a8\u0006\u001c"
    }
    d2 = {
        "checkItem",
        "",
        "Lcom/afollestad/materialdialogs/MaterialDialog;",
        "index",
        "",
        "isItemChecked",
        "",
        "listItemsSingleChoice",
        "res",
        "items",
        "",
        "",
        "disabledIndices",
        "",
        "initialSelection",
        "waitForPositiveButton",
        "selection",
        "Lkotlin/Function3;",
        "Lkotlin/ParameterName;",
        "name",
        "dialog",
        "text",
        "Lcom/afollestad/materialdialogs/list/SingleChoiceListener;",
        "(Lcom/afollestad/materialdialogs/MaterialDialog;Ljava/lang/Integer;Ljava/util/List;[IIZLkotlin/jvm/functions/Function3;)Lcom/afollestad/materialdialogs/MaterialDialog;",
        "toggleItemChecked",
        "uncheckItem",
        "updateListItemsSingleChoice",
        "(Lcom/afollestad/materialdialogs/MaterialDialog;Ljava/lang/Integer;Ljava/util/List;[ILkotlin/jvm/functions/Function3;)Lcom/afollestad/materialdialogs/MaterialDialog;",
        "core"
    }
    k = 0x2
    mv = {
        0x1,
        0x1,
        0x10
    }
.end annotation


# direct methods
.method public static final checkItem(Lcom/afollestad/materialdialogs/MaterialDialog;I)V
    .registers 4

    const-string v0, "$this$checkItem"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 104
    invoke-static {p0}, Lcom/afollestad/materialdialogs/list/DialogListExtKt;->getListAdapter(Lcom/afollestad/materialdialogs/MaterialDialog;)Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object p0

    .line 105
    instance-of v0, p0, Lcom/afollestad/materialdialogs/internal/list/DialogAdapter;

    if-eqz v0, :cond_19

    .line 106
    check-cast p0, Lcom/afollestad/materialdialogs/internal/list/DialogAdapter;

    const/4 v0, 0x1

    new-array v0, v0, [I

    const/4 v1, 0x0

    aput p1, v0, v1

    invoke-interface {p0, v0}, Lcom/afollestad/materialdialogs/internal/list/DialogAdapter;->checkItems([I)V

    return-void

    .line 109
    :cond_19
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    .line 110
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Can\'t check item on adapter: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p0, :cond_34

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    if-eqz p0, :cond_34

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_34

    goto :goto_36

    :cond_34
    const-string p0, "null"

    :goto_36
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 109
    invoke-direct {p1, p0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    check-cast p1, Ljava/lang/Throwable;

    throw p1
.end method

.method public static final isItemChecked(Lcom/afollestad/materialdialogs/MaterialDialog;I)Z
    .registers 4

    const-string v0, "$this$isItemChecked"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 140
    invoke-static {p0}, Lcom/afollestad/materialdialogs/list/DialogListExtKt;->getListAdapter(Lcom/afollestad/materialdialogs/MaterialDialog;)Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object p0

    .line 141
    instance-of v0, p0, Lcom/afollestad/materialdialogs/internal/list/DialogAdapter;

    if-eqz v0, :cond_14

    .line 142
    check-cast p0, Lcom/afollestad/materialdialogs/internal/list/DialogAdapter;

    invoke-interface {p0, p1}, Lcom/afollestad/materialdialogs/internal/list/DialogAdapter;->isItemChecked(I)Z

    move-result p0

    return p0

    .line 144
    :cond_14
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    .line 145
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Can\'t check if item is checked on adapter: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p0, :cond_2f

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    if-eqz p0, :cond_2f

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_2f

    goto :goto_31

    :cond_2f
    const-string p0, "null"

    :goto_31
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 144
    invoke-direct {p1, p0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    check-cast p1, Ljava/lang/Throwable;

    throw p1
.end method

.method public static final listItemsSingleChoice(Lcom/afollestad/materialdialogs/MaterialDialog;Ljava/lang/Integer;Ljava/util/List;[IIZLkotlin/jvm/functions/Function3;)Lcom/afollestad/materialdialogs/MaterialDialog;
    .registers 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/afollestad/materialdialogs/MaterialDialog;",
            "Ljava/lang/Integer;",
            "Ljava/util/List<",
            "+",
            "Ljava/lang/CharSequence;",
            ">;[IIZ",
            "Lkotlin/jvm/functions/Function3<",
            "-",
            "Lcom/afollestad/materialdialogs/MaterialDialog;",
            "-",
            "Ljava/lang/Integer;",
            "-",
            "Ljava/lang/CharSequence;",
            "Lkotlin/Unit;",
            ">;)",
            "Lcom/afollestad/materialdialogs/MaterialDialog;"
        }
    .end annotation

    const-string v0, "$this$listItemsSingleChoice"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 47
    sget-object v0, Lcom/afollestad/materialdialogs/utils/MDUtil;->INSTANCE:Lcom/afollestad/materialdialogs/utils/MDUtil;

    const-string v1, "listItemsSingleChoice"

    invoke-virtual {v0, v1, p2, p1}, Lcom/afollestad/materialdialogs/utils/MDUtil;->assertOneSet(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Integer;)V

    if-eqz p2, :cond_10

    move-object v3, p2

    goto :goto_1f

    .line 48
    :cond_10
    sget-object v0, Lcom/afollestad/materialdialogs/utils/MDUtil;->INSTANCE:Lcom/afollestad/materialdialogs/utils/MDUtil;

    invoke-virtual {p0}, Lcom/afollestad/materialdialogs/MaterialDialog;->getWindowContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lcom/afollestad/materialdialogs/utils/MDUtil;->getStringArray(Landroid/content/Context;Ljava/lang/Integer;)[Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lkotlin/collections/ArraysKt;->toList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    move-object v3, v0

    :goto_1f
    const/4 v0, 0x0

    const/4 v1, 0x1

    const/4 v2, -0x1

    if-ge p4, v2, :cond_2d

    .line 49
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v4

    if-ge p4, v4, :cond_2b

    goto :goto_2d

    :cond_2b
    const/4 v4, 0x0

    goto :goto_2e

    :cond_2d
    :goto_2d
    const/4 v4, 0x1

    :goto_2e
    if-eqz v4, :cond_5e

    .line 54
    invoke-static {p0}, Lcom/afollestad/materialdialogs/list/DialogListExtKt;->getListAdapter(Lcom/afollestad/materialdialogs/MaterialDialog;)Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v4

    if-eqz v4, :cond_42

    const-string p4, "MaterialDialogs"

    const-string p5, "Prefer calling updateListItemsSingleChoice(...) over listItemsSingleChoice(...) again."

    .line 55
    invoke-static {p4, p5}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 59
    invoke-static {p0, p1, p2, p3, p6}, Lcom/afollestad/materialdialogs/list/DialogSingleChoiceExtKt;->updateListItemsSingleChoice(Lcom/afollestad/materialdialogs/MaterialDialog;Ljava/lang/Integer;Ljava/util/List;[ILkotlin/jvm/functions/Function3;)Lcom/afollestad/materialdialogs/MaterialDialog;

    move-result-object p0

    return-object p0

    .line 67
    :cond_42
    sget-object p1, Lcom/afollestad/materialdialogs/WhichButton;->POSITIVE:Lcom/afollestad/materialdialogs/WhichButton;

    if-le p4, v2, :cond_47

    const/4 v0, 0x1

    :cond_47
    invoke-static {p0, p1, v0}, Lcom/afollestad/materialdialogs/actions/DialogActionExtKt;->setActionButtonEnabled(Lcom/afollestad/materialdialogs/MaterialDialog;Lcom/afollestad/materialdialogs/WhichButton;Z)V

    .line 69
    new-instance p1, Lcom/afollestad/materialdialogs/internal/list/SingleChoiceDialogAdapter;

    move-object v1, p1

    move-object v2, p0

    move-object v4, p3

    move v5, p4

    move v6, p5

    move-object v7, p6

    invoke-direct/range {v1 .. v7}, Lcom/afollestad/materialdialogs/internal/list/SingleChoiceDialogAdapter;-><init>(Lcom/afollestad/materialdialogs/MaterialDialog;Ljava/util/List;[IIZLkotlin/jvm/functions/Function3;)V

    check-cast p1, Landroidx/recyclerview/widget/RecyclerView$Adapter;

    const/4 p2, 0x2

    const/4 p3, 0x0

    .line 68
    invoke-static {p0, p1, p3, p2, p3}, Lcom/afollestad/materialdialogs/list/DialogListExtKt;->customListAdapter$default(Lcom/afollestad/materialdialogs/MaterialDialog;Landroidx/recyclerview/widget/RecyclerView$Adapter;Landroidx/recyclerview/widget/RecyclerView$LayoutManager;ILjava/lang/Object;)Lcom/afollestad/materialdialogs/MaterialDialog;

    move-result-object p0

    return-object p0

    .line 50
    :cond_5e
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "Initial selection "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " must be between -1 and "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "the size of your items array "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 51
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 49
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    check-cast p1, Ljava/lang/Throwable;

    throw p1
.end method

.method public static synthetic listItemsSingleChoice$default(Lcom/afollestad/materialdialogs/MaterialDialog;Ljava/lang/Integer;Ljava/util/List;[IIZLkotlin/jvm/functions/Function3;ILjava/lang/Object;)Lcom/afollestad/materialdialogs/MaterialDialog;
    .registers 13

    and-int/lit8 p8, p7, 0x1

    const/4 v0, 0x0

    if-eqz p8, :cond_8

    .line 40
    move-object p1, v0

    check-cast p1, Ljava/lang/Integer;

    :cond_8
    and-int/lit8 p8, p7, 0x2

    if-eqz p8, :cond_f

    .line 41
    move-object p2, v0

    check-cast p2, Ljava/util/List;

    :cond_f
    move-object p8, p2

    and-int/lit8 p2, p7, 0x4

    if-eqz p2, :cond_17

    .line 42
    move-object p3, v0

    check-cast p3, [I

    :cond_17
    move-object v1, p3

    and-int/lit8 p2, p7, 0x8

    if-eqz p2, :cond_1f

    const/4 p4, -0x1

    const/4 v2, -0x1

    goto :goto_20

    :cond_1f
    move v2, p4

    :goto_20
    and-int/lit8 p2, p7, 0x10

    if-eqz p2, :cond_27

    const/4 p5, 0x1

    const/4 v3, 0x1

    goto :goto_28

    :cond_27
    move v3, p5

    :goto_28
    and-int/lit8 p2, p7, 0x20

    if-eqz p2, :cond_2f

    .line 45
    move-object p6, v0

    check-cast p6, Lkotlin/jvm/functions/Function3;

    :cond_2f
    move-object v0, p6

    move-object p2, p0

    move-object p3, p1

    move-object p4, p8

    move-object p5, v1

    move p6, v2

    move p7, v3

    move-object p8, v0

    invoke-static/range {p2 .. p8}, Lcom/afollestad/materialdialogs/list/DialogSingleChoiceExtKt;->listItemsSingleChoice(Lcom/afollestad/materialdialogs/MaterialDialog;Ljava/lang/Integer;Ljava/util/List;[IIZLkotlin/jvm/functions/Function3;)Lcom/afollestad/materialdialogs/MaterialDialog;

    move-result-object p0

    return-object p0
.end method

.method public static final toggleItemChecked(Lcom/afollestad/materialdialogs/MaterialDialog;I)V
    .registers 4

    const-string v0, "$this$toggleItemChecked"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 128
    invoke-static {p0}, Lcom/afollestad/materialdialogs/list/DialogListExtKt;->getListAdapter(Lcom/afollestad/materialdialogs/MaterialDialog;)Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object p0

    .line 129
    instance-of v0, p0, Lcom/afollestad/materialdialogs/internal/list/DialogAdapter;

    if-eqz v0, :cond_19

    .line 130
    check-cast p0, Lcom/afollestad/materialdialogs/internal/list/DialogAdapter;

    const/4 v0, 0x1

    new-array v0, v0, [I

    const/4 v1, 0x0

    aput p1, v0, v1

    invoke-interface {p0, v0}, Lcom/afollestad/materialdialogs/internal/list/DialogAdapter;->toggleItems([I)V

    return-void

    .line 133
    :cond_19
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    .line 134
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Can\'t toggle checked item on adapter: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p0, :cond_34

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    if-eqz p0, :cond_34

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_34

    goto :goto_36

    :cond_34
    const-string p0, "null"

    :goto_36
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 133
    invoke-direct {p1, p0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    check-cast p1, Ljava/lang/Throwable;

    throw p1
.end method

.method public static final uncheckItem(Lcom/afollestad/materialdialogs/MaterialDialog;I)V
    .registers 4

    const-string v0, "$this$uncheckItem"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 116
    invoke-static {p0}, Lcom/afollestad/materialdialogs/list/DialogListExtKt;->getListAdapter(Lcom/afollestad/materialdialogs/MaterialDialog;)Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object p0

    .line 117
    instance-of v0, p0, Lcom/afollestad/materialdialogs/internal/list/DialogAdapter;

    if-eqz v0, :cond_19

    .line 118
    check-cast p0, Lcom/afollestad/materialdialogs/internal/list/DialogAdapter;

    const/4 v0, 0x1

    new-array v0, v0, [I

    const/4 v1, 0x0

    aput p1, v0, v1

    invoke-interface {p0, v0}, Lcom/afollestad/materialdialogs/internal/list/DialogAdapter;->uncheckItems([I)V

    return-void

    .line 121
    :cond_19
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    .line 122
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Can\'t uncheck item on adapter: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p0, :cond_34

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    if-eqz p0, :cond_34

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_34

    goto :goto_36

    :cond_34
    const-string p0, "null"

    :goto_36
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 121
    invoke-direct {p1, p0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    check-cast p1, Ljava/lang/Throwable;

    throw p1
.end method

.method public static final updateListItemsSingleChoice(Lcom/afollestad/materialdialogs/MaterialDialog;Ljava/lang/Integer;Ljava/util/List;[ILkotlin/jvm/functions/Function3;)Lcom/afollestad/materialdialogs/MaterialDialog;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/afollestad/materialdialogs/MaterialDialog;",
            "Ljava/lang/Integer;",
            "Ljava/util/List<",
            "+",
            "Ljava/lang/CharSequence;",
            ">;[I",
            "Lkotlin/jvm/functions/Function3<",
            "-",
            "Lcom/afollestad/materialdialogs/MaterialDialog;",
            "-",
            "Ljava/lang/Integer;",
            "-",
            "Ljava/lang/CharSequence;",
            "Lkotlin/Unit;",
            ">;)",
            "Lcom/afollestad/materialdialogs/MaterialDialog;"
        }
    .end annotation

    const-string v0, "$this$updateListItemsSingleChoice"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 91
    sget-object v0, Lcom/afollestad/materialdialogs/utils/MDUtil;->INSTANCE:Lcom/afollestad/materialdialogs/utils/MDUtil;

    const-string v1, "updateListItemsSingleChoice"

    invoke-virtual {v0, v1, p2, p1}, Lcom/afollestad/materialdialogs/utils/MDUtil;->assertOneSet(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Integer;)V

    if-eqz p2, :cond_f

    goto :goto_1d

    .line 92
    :cond_f
    sget-object p2, Lcom/afollestad/materialdialogs/utils/MDUtil;->INSTANCE:Lcom/afollestad/materialdialogs/utils/MDUtil;

    invoke-virtual {p0}, Lcom/afollestad/materialdialogs/MaterialDialog;->getWindowContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p2, v0, p1}, Lcom/afollestad/materialdialogs/utils/MDUtil;->getStringArray(Landroid/content/Context;Ljava/lang/Integer;)[Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lkotlin/collections/ArraysKt;->toList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p2

    .line 93
    :goto_1d
    invoke-static {p0}, Lcom/afollestad/materialdialogs/list/DialogListExtKt;->getListAdapter(Lcom/afollestad/materialdialogs/MaterialDialog;)Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object p1

    .line 94
    instance-of v0, p1, Lcom/afollestad/materialdialogs/internal/list/SingleChoiceDialogAdapter;

    if-eqz v0, :cond_30

    .line 97
    check-cast p1, Lcom/afollestad/materialdialogs/internal/list/SingleChoiceDialogAdapter;

    invoke-virtual {p1, p2, p4}, Lcom/afollestad/materialdialogs/internal/list/SingleChoiceDialogAdapter;->replaceItems(Ljava/util/List;Lkotlin/jvm/functions/Function3;)V

    if-eqz p3, :cond_2f

    .line 98
    invoke-virtual {p1, p3}, Lcom/afollestad/materialdialogs/internal/list/SingleChoiceDialogAdapter;->disableItems([I)V

    :cond_2f
    return-object p0

    .line 94
    :cond_30
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "updateListItemsSingleChoice(...) can\'t be used before you\'ve created a single choice list dialog."

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    check-cast p0, Ljava/lang/Throwable;

    throw p0
.end method

.method public static synthetic updateListItemsSingleChoice$default(Lcom/afollestad/materialdialogs/MaterialDialog;Ljava/lang/Integer;Ljava/util/List;[ILkotlin/jvm/functions/Function3;ILjava/lang/Object;)Lcom/afollestad/materialdialogs/MaterialDialog;
    .registers 8

    and-int/lit8 p6, p5, 0x1

    const/4 v0, 0x0

    if-eqz p6, :cond_8

    .line 86
    move-object p1, v0

    check-cast p1, Ljava/lang/Integer;

    :cond_8
    and-int/lit8 p6, p5, 0x2

    if-eqz p6, :cond_f

    .line 87
    move-object p2, v0

    check-cast p2, Ljava/util/List;

    :cond_f
    and-int/lit8 p6, p5, 0x4

    if-eqz p6, :cond_16

    .line 88
    move-object p3, v0

    check-cast p3, [I

    :cond_16
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_1d

    .line 89
    move-object p4, v0

    check-cast p4, Lkotlin/jvm/functions/Function3;

    :cond_1d
    invoke-static {p0, p1, p2, p3, p4}, Lcom/afollestad/materialdialogs/list/DialogSingleChoiceExtKt;->updateListItemsSingleChoice(Lcom/afollestad/materialdialogs/MaterialDialog;Ljava/lang/Integer;Ljava/util/List;[ILkotlin/jvm/functions/Function3;)Lcom/afollestad/materialdialogs/MaterialDialog;

    move-result-object p0

    return-object p0
.end method
