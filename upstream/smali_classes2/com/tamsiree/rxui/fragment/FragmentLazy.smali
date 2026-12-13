.class public abstract Lcom/tamsiree/rxui/fragment/FragmentLazy;
.super Landroidx/fragment/app/Fragment;
.source "FragmentLazy.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000@\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u000b\u0008&\u0018\u00002\u00020\u0001B\u0005\u00a2\u0006\u0002\u0010\u0002J\u0008\u0010\u0012\u001a\u00020\u0013H$J$\u0010\u0014\u001a\u00020\u000e2\u0006\u0010\u0015\u001a\u00020\u00162\u0008\u0010\u0017\u001a\u0004\u0018\u00010\u00182\u0008\u0010\u0019\u001a\u0004\u0018\u00010\u001aH$J\u0008\u0010\u001b\u001a\u00020\u0013H\u0004J&\u0010\u001c\u001a\u0004\u0018\u00010\u000e2\u0006\u0010\u0015\u001a\u00020\u00162\u0008\u0010\u0017\u001a\u0004\u0018\u00010\u00182\u0008\u0010\u0019\u001a\u0004\u0018\u00010\u001aH\u0016J\u0010\u0010\u001d\u001a\u00020\u00132\u0006\u0010\u001e\u001a\u00020\u0004H\u0016J\u0008\u0010\u001f\u001a\u00020\u0013H\u0004J\u001a\u0010 \u001a\u00020\u00132\u0006\u0010!\u001a\u00020\u000e2\u0008\u0010\u0019\u001a\u0004\u0018\u00010\u001aH\u0016J\u0008\u0010\"\u001a\u00020\u0013H\u0004J\u0010\u0010#\u001a\u00020\u00132\u0006\u0010$\u001a\u00020\u0004H\u0016R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u0007\u001a\u00020\u0008X\u0086.\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\t\u0010\n\"\u0004\u0008\u000b\u0010\u000cR\"\u0010\u000f\u001a\u0004\u0018\u00010\u000e2\u0008\u0010\r\u001a\u0004\u0018\u00010\u000e@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0010\u0010\u0011\u00a8\u0006%"
    }
    d2 = {
        "Lcom/tamsiree/rxui/fragment/FragmentLazy;",
        "Landroidx/fragment/app/Fragment;",
        "()V",
        "isFirstLoad",
        "",
        "isFragmentVisible",
        "isPrepared",
        "mContext",
        "Landroidx/fragment/app/FragmentActivity;",
        "getMContext",
        "()Landroidx/fragment/app/FragmentActivity;",
        "setMContext",
        "(Landroidx/fragment/app/FragmentActivity;)V",
        "<set-?>",
        "Landroid/view/View;",
        "rootView",
        "getRootView",
        "()Landroid/view/View;",
        "initData",
        "",
        "initViews",
        "layoutInflater",
        "Landroid/view/LayoutInflater;",
        "viewGroup",
        "Landroid/view/ViewGroup;",
        "savedInstanceState",
        "Landroid/os/Bundle;",
        "lazyLoad",
        "onCreateView",
        "onHiddenChanged",
        "hidden",
        "onInvisible",
        "onViewCreated",
        "view",
        "onVisible",
        "setUserVisibleHint",
        "isVisibleToUser",
        "RxUI_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x1,
        0x10
    }
.end annotation


# instance fields
.field private _$_findViewCache:Ljava/util/HashMap;

.field private isFirstLoad:Z

.field private isFragmentVisible:Z

.field private isPrepared:Z

.field public mContext:Landroidx/fragment/app/FragmentActivity;

.field private rootView:Landroid/view/View;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 25
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    const/4 v0, 0x1

    .line 39
    iput-boolean v0, p0, Lcom/tamsiree/rxui/fragment/FragmentLazy;->isFirstLoad:Z

    return-void
.end method


# virtual methods
.method public _$_clearFindViewByIdCache()V
    .locals 1

    iget-object v0, p0, Lcom/tamsiree/rxui/fragment/FragmentLazy;->_$_findViewCache:Ljava/util/HashMap;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    :cond_0
    return-void
.end method

.method public _$_findCachedViewById(I)Landroid/view/View;
    .locals 2

    iget-object v0, p0, Lcom/tamsiree/rxui/fragment/FragmentLazy;->_$_findViewCache:Ljava/util/HashMap;

    if-nez v0, :cond_0

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/tamsiree/rxui/fragment/FragmentLazy;->_$_findViewCache:Ljava/util/HashMap;

    :cond_0
    iget-object v0, p0, Lcom/tamsiree/rxui/fragment/FragmentLazy;->_$_findViewCache:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    if-nez v0, :cond_2

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getView()Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_1

    const/4 p1, 0x0

    return-object p1

    :cond_1
    invoke-virtual {v0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lcom/tamsiree/rxui/fragment/FragmentLazy;->_$_findViewCache:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v1, p1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2
    return-object v0
.end method

.method public final getMContext()Landroidx/fragment/app/FragmentActivity;
    .locals 2

    .line 40
    iget-object v0, p0, Lcom/tamsiree/rxui/fragment/FragmentLazy;->mContext:Landroidx/fragment/app/FragmentActivity;

    if-nez v0, :cond_0

    const-string v1, "mContext"

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    :cond_0
    return-object v0
.end method

.method public final getRootView()Landroid/view/View;
    .locals 1

    .line 41
    iget-object v0, p0, Lcom/tamsiree/rxui/fragment/FragmentLazy;->rootView:Landroid/view/View;

    return-object v0
.end method

.method protected abstract initData()V
.end method

.method protected abstract initViews(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end method

.method protected final lazyLoad()V
    .locals 1

    .line 110
    iget-boolean v0, p0, Lcom/tamsiree/rxui/fragment/FragmentLazy;->isPrepared:Z

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/tamsiree/rxui/fragment/FragmentLazy;->isFragmentVisible:Z

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/tamsiree/rxui/fragment/FragmentLazy;->isFirstLoad:Z

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 113
    iput-boolean v0, p0, Lcom/tamsiree/rxui/fragment/FragmentLazy;->isFirstLoad:Z

    .line 114
    invoke-virtual {p0}, Lcom/tamsiree/rxui/fragment/FragmentLazy;->initData()V

    :cond_1
    :goto_0
    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 1

    const-string v0, "layoutInflater"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 53
    invoke-virtual {p0}, Lcom/tamsiree/rxui/fragment/FragmentLazy;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    if-nez v0, :cond_0

    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_0
    iput-object v0, p0, Lcom/tamsiree/rxui/fragment/FragmentLazy;->mContext:Landroidx/fragment/app/FragmentActivity;

    const/4 v0, 0x1

    .line 54
    iput-boolean v0, p0, Lcom/tamsiree/rxui/fragment/FragmentLazy;->isFirstLoad:Z

    .line 55
    invoke-virtual {p0, p1, p2, p3}, Lcom/tamsiree/rxui/fragment/FragmentLazy;->initViews(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/tamsiree/rxui/fragment/FragmentLazy;->rootView:Landroid/view/View;

    .line 56
    iput-boolean v0, p0, Lcom/tamsiree/rxui/fragment/FragmentLazy;->isPrepared:Z

    return-object p1
.end method

.method public synthetic onDestroyView()V
    .locals 0

    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onDestroyView()V

    invoke-virtual {p0}, Lcom/tamsiree/rxui/fragment/FragmentLazy;->_$_clearFindViewByIdCache()V

    return-void
.end method

.method public onHiddenChanged(Z)V
    .locals 0

    .line 89
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onHiddenChanged(Z)V

    if-nez p1, :cond_0

    const/4 p1, 0x1

    .line 91
    iput-boolean p1, p0, Lcom/tamsiree/rxui/fragment/FragmentLazy;->isFragmentVisible:Z

    .line 92
    invoke-virtual {p0}, Lcom/tamsiree/rxui/fragment/FragmentLazy;->onVisible()V

    return-void

    :cond_0
    const/4 p1, 0x0

    .line 94
    iput-boolean p1, p0, Lcom/tamsiree/rxui/fragment/FragmentLazy;->isFragmentVisible:Z

    .line 95
    invoke-virtual {p0}, Lcom/tamsiree/rxui/fragment/FragmentLazy;->onInvisible()V

    return-void
.end method

.method protected final onInvisible()V
    .locals 0

    return-void
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .locals 1

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 61
    invoke-super {p0, p1, p2}, Landroidx/fragment/app/Fragment;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V

    .line 62
    invoke-virtual {p0}, Lcom/tamsiree/rxui/fragment/FragmentLazy;->lazyLoad()V

    return-void
.end method

.method protected final onVisible()V
    .locals 0

    .line 100
    invoke-virtual {p0}, Lcom/tamsiree/rxui/fragment/FragmentLazy;->lazyLoad()V

    return-void
.end method

.method public final setMContext(Landroidx/fragment/app/FragmentActivity;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 40
    iput-object p1, p0, Lcom/tamsiree/rxui/fragment/FragmentLazy;->mContext:Landroidx/fragment/app/FragmentActivity;

    return-void
.end method

.method public setUserVisibleHint(Z)V
    .locals 0

    .line 71
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->setUserVisibleHint(Z)V

    .line 72
    invoke-virtual {p0}, Lcom/tamsiree/rxui/fragment/FragmentLazy;->getUserVisibleHint()Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    .line 73
    iput-boolean p1, p0, Lcom/tamsiree/rxui/fragment/FragmentLazy;->isFragmentVisible:Z

    .line 74
    invoke-virtual {p0}, Lcom/tamsiree/rxui/fragment/FragmentLazy;->onVisible()V

    return-void

    :cond_0
    const/4 p1, 0x0

    .line 76
    iput-boolean p1, p0, Lcom/tamsiree/rxui/fragment/FragmentLazy;->isFragmentVisible:Z

    .line 77
    invoke-virtual {p0}, Lcom/tamsiree/rxui/fragment/FragmentLazy;->onInvisible()V

    return-void
.end method
