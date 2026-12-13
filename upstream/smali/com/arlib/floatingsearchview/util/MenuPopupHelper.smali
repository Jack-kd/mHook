.class public Lcom/arlib/floatingsearchview/util/MenuPopupHelper;
.super Ljava/lang/Object;
.source "MenuPopupHelper.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;
.implements Landroid/view/View$OnKeyListener;
.implements Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;
.implements Landroid/widget/PopupWindow$OnDismissListener;
.implements Landroidx/appcompat/view/menu/MenuPresenter;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/arlib/floatingsearchview/util/MenuPopupHelper$MenuAdapter;
    }
.end annotation


# static fields
.field static final ITEM_LAYOUT:I

.field private static final TAG:Ljava/lang/String; = "MenuPopupHelper"


# instance fields
.field private final mAdapter:Lcom/arlib/floatingsearchview/util/MenuPopupHelper$MenuAdapter;

.field private mAnchorView:Landroid/view/View;

.field private mContentWidth:I

.field private final mContext:Landroid/content/Context;

.field private mDropDownGravity:I

.field mForceShowIcon:Z

.field private mHasContentWidth:Z

.field private final mInflater:Landroid/view/LayoutInflater;

.field private mMeasureParent:Landroid/view/ViewGroup;

.field private final mMenu:Landroidx/appcompat/view/menu/MenuBuilder;

.field public mOffsetX:F

.field public mOffsetY:F

.field private final mOverflowOnly:Z

.field private mPopup:Landroidx/appcompat/widget/ListPopupWindow;

.field private final mPopupMaxWidth:I

.field private final mPopupStyleAttr:I

.field private final mPopupStyleRes:I

.field private mPresenterCallback:Landroidx/appcompat/view/menu/MenuPresenter$Callback;

.field private mTreeObserver:Landroid/view/ViewTreeObserver;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 55
    sget v0, Lcom/arlib/floatingsearchview/R$layout;->abc_popup_menu_item_layout:I

    sput v0, Lcom/arlib/floatingsearchview/util/MenuPopupHelper;->ITEM_LAYOUT:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroidx/appcompat/view/menu/MenuBuilder;)V
    .locals 6

    const/4 v4, 0x0

    .line 76
    sget v5, Lcom/arlib/floatingsearchview/R$attr;->popupMenuStyle:I

    const/4 v3, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    invoke-direct/range {v0 .. v5}, Lcom/arlib/floatingsearchview/util/MenuPopupHelper;-><init>(Landroid/content/Context;Landroidx/appcompat/view/menu/MenuBuilder;Landroid/view/View;ZI)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroidx/appcompat/view/menu/MenuBuilder;Landroid/view/View;)V
    .locals 6

    const/4 v4, 0x0

    .line 79
    sget v5, Lcom/arlib/floatingsearchview/R$attr;->popupMenuStyle:I

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    invoke-direct/range {v0 .. v5}, Lcom/arlib/floatingsearchview/util/MenuPopupHelper;-><init>(Landroid/content/Context;Landroidx/appcompat/view/menu/MenuBuilder;Landroid/view/View;ZI)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroidx/appcompat/view/menu/MenuBuilder;Landroid/view/View;ZI)V
    .locals 7

    const/4 v6, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    move v5, p5

    .line 83
    invoke-direct/range {v0 .. v6}, Lcom/arlib/floatingsearchview/util/MenuPopupHelper;-><init>(Landroid/content/Context;Landroidx/appcompat/view/menu/MenuBuilder;Landroid/view/View;ZII)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroidx/appcompat/view/menu/MenuBuilder;Landroid/view/View;ZII)V
    .locals 1

    .line 86
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 74
    iput v0, p0, Lcom/arlib/floatingsearchview/util/MenuPopupHelper;->mDropDownGravity:I

    .line 87
    iput-object p1, p0, Lcom/arlib/floatingsearchview/util/MenuPopupHelper;->mContext:Landroid/content/Context;

    .line 88
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    iput-object v0, p0, Lcom/arlib/floatingsearchview/util/MenuPopupHelper;->mInflater:Landroid/view/LayoutInflater;

    .line 89
    iput-object p2, p0, Lcom/arlib/floatingsearchview/util/MenuPopupHelper;->mMenu:Landroidx/appcompat/view/menu/MenuBuilder;

    .line 90
    new-instance v0, Lcom/arlib/floatingsearchview/util/MenuPopupHelper$MenuAdapter;

    invoke-direct {v0, p0, p2}, Lcom/arlib/floatingsearchview/util/MenuPopupHelper$MenuAdapter;-><init>(Lcom/arlib/floatingsearchview/util/MenuPopupHelper;Landroidx/appcompat/view/menu/MenuBuilder;)V

    iput-object v0, p0, Lcom/arlib/floatingsearchview/util/MenuPopupHelper;->mAdapter:Lcom/arlib/floatingsearchview/util/MenuPopupHelper$MenuAdapter;

    .line 91
    iput-boolean p4, p0, Lcom/arlib/floatingsearchview/util/MenuPopupHelper;->mOverflowOnly:Z

    .line 92
    iput p5, p0, Lcom/arlib/floatingsearchview/util/MenuPopupHelper;->mPopupStyleAttr:I

    .line 93
    iput p6, p0, Lcom/arlib/floatingsearchview/util/MenuPopupHelper;->mPopupStyleRes:I

    .line 94
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p4

    .line 95
    invoke-virtual {p4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p5

    iget p5, p5, Landroid/util/DisplayMetrics;->widthPixels:I

    div-int/lit8 p5, p5, 0x2

    sget p6, Lcom/arlib/floatingsearchview/R$dimen;->abc_config_prefDialogWidth:I

    .line 96
    invoke-virtual {p4, p6}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p4

    .line 95
    invoke-static {p5, p4}, Ljava/lang/Math;->max(II)I

    move-result p4

    iput p4, p0, Lcom/arlib/floatingsearchview/util/MenuPopupHelper;->mPopupMaxWidth:I

    .line 97
    iput-object p3, p0, Lcom/arlib/floatingsearchview/util/MenuPopupHelper;->mAnchorView:Landroid/view/View;

    .line 99
    invoke-virtual {p2, p0, p1}, Landroidx/appcompat/view/menu/MenuBuilder;->addMenuPresenter(Landroidx/appcompat/view/menu/MenuPresenter;Landroid/content/Context;)V

    return-void
.end method

.method static synthetic access$100(Lcom/arlib/floatingsearchview/util/MenuPopupHelper;)Z
    .locals 0

    .line 51
    iget-boolean p0, p0, Lcom/arlib/floatingsearchview/util/MenuPopupHelper;->mOverflowOnly:Z

    return p0
.end method

.method static synthetic access$200(Lcom/arlib/floatingsearchview/util/MenuPopupHelper;)Landroid/view/LayoutInflater;
    .locals 0

    .line 51
    iget-object p0, p0, Lcom/arlib/floatingsearchview/util/MenuPopupHelper;->mInflater:Landroid/view/LayoutInflater;

    return-object p0
.end method

.method static synthetic access$300(Lcom/arlib/floatingsearchview/util/MenuPopupHelper;)Landroidx/appcompat/view/menu/MenuBuilder;
    .locals 0

    .line 51
    iget-object p0, p0, Lcom/arlib/floatingsearchview/util/MenuPopupHelper;->mMenu:Landroidx/appcompat/view/menu/MenuBuilder;

    return-object p0
.end method

.method private measureContentWidth()I
    .locals 11

    .line 203
    iget-object v0, p0, Lcom/arlib/floatingsearchview/util/MenuPopupHelper;->mAdapter:Lcom/arlib/floatingsearchview/util/MenuPopupHelper$MenuAdapter;

    const/4 v1, 0x0

    .line 204
    invoke-static {v1, v1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v2

    .line 205
    invoke-static {v1, v1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v3

    .line 206
    invoke-interface {v0}, Landroid/widget/ListAdapter;->getCount()I

    move-result v4

    const/4 v5, 0x0

    move v6, v1

    move v7, v6

    move-object v8, v5

    :goto_0
    if-ge v1, v4, :cond_4

    .line 208
    invoke-interface {v0, v1}, Landroid/widget/ListAdapter;->getItemViewType(I)I

    move-result v9

    if-eq v9, v7, :cond_0

    move-object v8, v5

    move v7, v9

    .line 213
    :cond_0
    iget-object v9, p0, Lcom/arlib/floatingsearchview/util/MenuPopupHelper;->mMeasureParent:Landroid/view/ViewGroup;

    if-nez v9, :cond_1

    .line 214
    new-instance v9, Landroid/widget/FrameLayout;

    iget-object v10, p0, Lcom/arlib/floatingsearchview/util/MenuPopupHelper;->mContext:Landroid/content/Context;

    invoke-direct {v9, v10}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v9, p0, Lcom/arlib/floatingsearchview/util/MenuPopupHelper;->mMeasureParent:Landroid/view/ViewGroup;

    .line 216
    :cond_1
    iget-object v9, p0, Lcom/arlib/floatingsearchview/util/MenuPopupHelper;->mMeasureParent:Landroid/view/ViewGroup;

    invoke-interface {v0, v1, v8, v9}, Landroid/widget/ListAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v8

    .line 217
    invoke-virtual {v8, v2, v3}, Landroid/view/View;->measure(II)V

    .line 218
    invoke-virtual {v8}, Landroid/view/View;->getMeasuredWidth()I

    move-result v9

    .line 219
    iget v10, p0, Lcom/arlib/floatingsearchview/util/MenuPopupHelper;->mPopupMaxWidth:I

    if-lt v9, v10, :cond_2

    return v10

    :cond_2
    if-le v9, v6, :cond_3

    move v6, v9

    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_4
    return v6
.end method


# virtual methods
.method public collapseItemActionView(Landroidx/appcompat/view/menu/MenuBuilder;Landroidx/appcompat/view/menu/MenuItemImpl;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public dismiss()V
    .locals 1

    .line 170
    invoke-virtual {p0}, Lcom/arlib/floatingsearchview/util/MenuPopupHelper;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 171
    iget-object v0, p0, Lcom/arlib/floatingsearchview/util/MenuPopupHelper;->mPopup:Landroidx/appcompat/widget/ListPopupWindow;

    invoke-virtual {v0}, Landroidx/appcompat/widget/ListPopupWindow;->dismiss()V

    :cond_0
    return-void
.end method

.method public expandItemActionView(Landroidx/appcompat/view/menu/MenuBuilder;Landroidx/appcompat/view/menu/MenuItemImpl;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public flagActionItems()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getGravity()I
    .locals 1

    .line 124
    iget v0, p0, Lcom/arlib/floatingsearchview/util/MenuPopupHelper;->mDropDownGravity:I

    return v0
.end method

.method public getId()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getMenuView(Landroid/view/ViewGroup;)Landroidx/appcompat/view/menu/MenuView;
    .locals 1

    .line 245
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string v0, "MenuPopupHelpers manage their own views"

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public getPopup()Landroidx/appcompat/widget/ListPopupWindow;
    .locals 1

    .line 132
    iget-object v0, p0, Lcom/arlib/floatingsearchview/util/MenuPopupHelper;->mPopup:Landroidx/appcompat/widget/ListPopupWindow;

    return-object v0
.end method

.method public initForMenu(Landroid/content/Context;Landroidx/appcompat/view/menu/MenuBuilder;)V
    .locals 0

    return-void
.end method

.method public isShowing()Z
    .locals 1

    .line 184
    iget-object v0, p0, Lcom/arlib/floatingsearchview/util/MenuPopupHelper;->mPopup:Landroidx/appcompat/widget/ListPopupWindow;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroidx/appcompat/widget/ListPopupWindow;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public onCloseMenu(Landroidx/appcompat/view/menu/MenuBuilder;Z)V
    .locals 1

    .line 285
    iget-object v0, p0, Lcom/arlib/floatingsearchview/util/MenuPopupHelper;->mMenu:Landroidx/appcompat/view/menu/MenuBuilder;

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 286
    :cond_0
    invoke-virtual {p0}, Lcom/arlib/floatingsearchview/util/MenuPopupHelper;->dismiss()V

    .line 287
    iget-object v0, p0, Lcom/arlib/floatingsearchview/util/MenuPopupHelper;->mPresenterCallback:Landroidx/appcompat/view/menu/MenuPresenter$Callback;

    if-eqz v0, :cond_1

    .line 288
    invoke-interface {v0, p1, p2}, Landroidx/appcompat/view/menu/MenuPresenter$Callback;->onCloseMenu(Landroidx/appcompat/view/menu/MenuBuilder;Z)V

    :cond_1
    :goto_0
    return-void
.end method

.method public onDismiss()V
    .locals 2

    const/4 v0, 0x0

    .line 175
    iput-object v0, p0, Lcom/arlib/floatingsearchview/util/MenuPopupHelper;->mPopup:Landroidx/appcompat/widget/ListPopupWindow;

    .line 176
    iget-object v1, p0, Lcom/arlib/floatingsearchview/util/MenuPopupHelper;->mMenu:Landroidx/appcompat/view/menu/MenuBuilder;

    invoke-virtual {v1}, Landroidx/appcompat/view/menu/MenuBuilder;->close()V

    .line 177
    iget-object v1, p0, Lcom/arlib/floatingsearchview/util/MenuPopupHelper;->mTreeObserver:Landroid/view/ViewTreeObserver;

    if-eqz v1, :cond_1

    .line 178
    invoke-virtual {v1}, Landroid/view/ViewTreeObserver;->isAlive()Z

    move-result v1

    if-nez v1, :cond_0

    iget-object v1, p0, Lcom/arlib/floatingsearchview/util/MenuPopupHelper;->mAnchorView:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v1

    iput-object v1, p0, Lcom/arlib/floatingsearchview/util/MenuPopupHelper;->mTreeObserver:Landroid/view/ViewTreeObserver;

    .line 179
    :cond_0
    iget-object v1, p0, Lcom/arlib/floatingsearchview/util/MenuPopupHelper;->mTreeObserver:Landroid/view/ViewTreeObserver;

    invoke-virtual {v1, p0}, Landroid/view/ViewTreeObserver;->removeGlobalOnLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    .line 180
    iput-object v0, p0, Lcom/arlib/floatingsearchview/util/MenuPopupHelper;->mTreeObserver:Landroid/view/ViewTreeObserver;

    :cond_1
    return-void
.end method

.method public onGlobalLayout()V
    .locals 1

    .line 229
    invoke-virtual {p0}, Lcom/arlib/floatingsearchview/util/MenuPopupHelper;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 230
    iget-object v0, p0, Lcom/arlib/floatingsearchview/util/MenuPopupHelper;->mAnchorView:Landroid/view/View;

    if-eqz v0, :cond_1

    .line 231
    invoke-virtual {v0}, Landroid/view/View;->isShown()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 233
    :cond_0
    invoke-virtual {p0}, Lcom/arlib/floatingsearchview/util/MenuPopupHelper;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 235
    iget-object v0, p0, Lcom/arlib/floatingsearchview/util/MenuPopupHelper;->mPopup:Landroidx/appcompat/widget/ListPopupWindow;

    invoke-virtual {v0}, Landroidx/appcompat/widget/ListPopupWindow;->show()V

    return-void

    .line 232
    :cond_1
    :goto_0
    invoke-virtual {p0}, Lcom/arlib/floatingsearchview/util/MenuPopupHelper;->dismiss()V

    :cond_2
    return-void
.end method

.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 188
    iget-object p1, p0, Lcom/arlib/floatingsearchview/util/MenuPopupHelper;->mAdapter:Lcom/arlib/floatingsearchview/util/MenuPopupHelper$MenuAdapter;

    .line 189
    invoke-static {p1}, Lcom/arlib/floatingsearchview/util/MenuPopupHelper$MenuAdapter;->access$000(Lcom/arlib/floatingsearchview/util/MenuPopupHelper$MenuAdapter;)Landroidx/appcompat/view/menu/MenuBuilder;

    move-result-object p2

    invoke-virtual {p1, p3}, Lcom/arlib/floatingsearchview/util/MenuPopupHelper$MenuAdapter;->getItem(I)Landroidx/appcompat/view/menu/MenuItemImpl;

    move-result-object p1

    const/4 p3, 0x0

    invoke-virtual {p2, p1, p3}, Landroidx/appcompat/view/menu/MenuBuilder;->performItemAction(Landroid/view/MenuItem;I)Z

    return-void
.end method

.method public onKey(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 0

    .line 192
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    const/4 p3, 0x1

    if-ne p1, p3, :cond_0

    const/16 p1, 0x52

    if-ne p2, p1, :cond_0

    .line 193
    invoke-virtual {p0}, Lcom/arlib/floatingsearchview/util/MenuPopupHelper;->dismiss()V

    return p3

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public onRestoreInstanceState(Landroid/os/Parcelable;)V
    .locals 0

    return-void
.end method

.method public onSaveInstanceState()Landroid/os/Parcelable;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public onSubMenuSelected(Landroidx/appcompat/view/menu/SubMenuBuilder;)Z
    .locals 7

    .line 260
    invoke-virtual {p1}, Landroidx/appcompat/view/menu/SubMenuBuilder;->hasVisibleItems()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    .line 261
    new-instance v0, Lcom/arlib/floatingsearchview/util/MenuPopupHelper;

    iget-object v2, p0, Lcom/arlib/floatingsearchview/util/MenuPopupHelper;->mContext:Landroid/content/Context;

    iget-object v3, p0, Lcom/arlib/floatingsearchview/util/MenuPopupHelper;->mAnchorView:Landroid/view/View;

    invoke-direct {v0, v2, p1, v3}, Lcom/arlib/floatingsearchview/util/MenuPopupHelper;-><init>(Landroid/content/Context;Landroidx/appcompat/view/menu/MenuBuilder;Landroid/view/View;)V

    .line 262
    iget-object v2, p0, Lcom/arlib/floatingsearchview/util/MenuPopupHelper;->mPresenterCallback:Landroidx/appcompat/view/menu/MenuPresenter$Callback;

    invoke-virtual {v0, v2}, Lcom/arlib/floatingsearchview/util/MenuPopupHelper;->setCallback(Landroidx/appcompat/view/menu/MenuPresenter$Callback;)V

    .line 264
    invoke-virtual {p1}, Landroidx/appcompat/view/menu/SubMenuBuilder;->size()I

    move-result v2

    move v3, v1

    :goto_0
    const/4 v4, 0x1

    if-ge v3, v2, :cond_1

    .line 266
    invoke-virtual {p1, v3}, Landroidx/appcompat/view/menu/SubMenuBuilder;->getItem(I)Landroid/view/MenuItem;

    move-result-object v5

    .line 267
    invoke-interface {v5}, Landroid/view/MenuItem;->isVisible()Z

    move-result v6

    if-eqz v6, :cond_0

    invoke-interface {v5}, Landroid/view/MenuItem;->getIcon()Landroid/graphics/drawable/Drawable;

    move-result-object v5

    if-eqz v5, :cond_0

    move v2, v4

    goto :goto_1

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    move v2, v1

    .line 272
    :goto_1
    invoke-virtual {v0, v2}, Lcom/arlib/floatingsearchview/util/MenuPopupHelper;->setForceShowIcon(Z)V

    .line 273
    invoke-virtual {v0}, Lcom/arlib/floatingsearchview/util/MenuPopupHelper;->tryShow()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 274
    iget-object v0, p0, Lcom/arlib/floatingsearchview/util/MenuPopupHelper;->mPresenterCallback:Landroidx/appcompat/view/menu/MenuPresenter$Callback;

    if-eqz v0, :cond_2

    .line 275
    invoke-interface {v0, p1}, Landroidx/appcompat/view/menu/MenuPresenter$Callback;->onOpenSubMenu(Landroidx/appcompat/view/menu/MenuBuilder;)Z

    :cond_2
    return v4

    :cond_3
    return v1
.end method

.method public setAnchorView(Landroid/view/View;)V
    .locals 0

    .line 115
    iput-object p1, p0, Lcom/arlib/floatingsearchview/util/MenuPopupHelper;->mAnchorView:Landroid/view/View;

    return-void
.end method

.method public setCallback(Landroidx/appcompat/view/menu/MenuPresenter$Callback;)V
    .locals 0

    .line 256
    iput-object p1, p0, Lcom/arlib/floatingsearchview/util/MenuPopupHelper;->mPresenterCallback:Landroidx/appcompat/view/menu/MenuPresenter$Callback;

    return-void
.end method

.method public setForceShowIcon(Z)V
    .locals 0

    .line 118
    iput-boolean p1, p0, Lcom/arlib/floatingsearchview/util/MenuPopupHelper;->mForceShowIcon:Z

    return-void
.end method

.method public setGravity(I)V
    .locals 0

    .line 121
    iput p1, p0, Lcom/arlib/floatingsearchview/util/MenuPopupHelper;->mDropDownGravity:I

    return-void
.end method

.method public setOffsetX(F)V
    .locals 0

    .line 107
    iput p1, p0, Lcom/arlib/floatingsearchview/util/MenuPopupHelper;->mOffsetX:F

    return-void
.end method

.method public setOffsetY(F)V
    .locals 0

    .line 111
    iput p1, p0, Lcom/arlib/floatingsearchview/util/MenuPopupHelper;->mOffsetY:F

    return-void
.end method

.method public show()V
    .locals 2

    .line 127
    invoke-virtual {p0}, Lcom/arlib/floatingsearchview/util/MenuPopupHelper;->tryShow()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 128
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "MenuPopupHelper cannot be used without an anchor"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public tryShow()Z
    .locals 5

    .line 135
    new-instance v0, Landroidx/appcompat/widget/ListPopupWindow;

    iget-object v1, p0, Lcom/arlib/floatingsearchview/util/MenuPopupHelper;->mContext:Landroid/content/Context;

    iget v2, p0, Lcom/arlib/floatingsearchview/util/MenuPopupHelper;->mPopupStyleAttr:I

    iget v3, p0, Lcom/arlib/floatingsearchview/util/MenuPopupHelper;->mPopupStyleRes:I

    const/4 v4, 0x0

    invoke-direct {v0, v1, v4, v2, v3}, Landroidx/appcompat/widget/ListPopupWindow;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    iput-object v0, p0, Lcom/arlib/floatingsearchview/util/MenuPopupHelper;->mPopup:Landroidx/appcompat/widget/ListPopupWindow;

    .line 136
    invoke-virtual {v0, p0}, Landroidx/appcompat/widget/ListPopupWindow;->setOnDismissListener(Landroid/widget/PopupWindow$OnDismissListener;)V

    .line 137
    iget-object v0, p0, Lcom/arlib/floatingsearchview/util/MenuPopupHelper;->mPopup:Landroidx/appcompat/widget/ListPopupWindow;

    invoke-virtual {v0, p0}, Landroidx/appcompat/widget/ListPopupWindow;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 138
    iget-object v0, p0, Lcom/arlib/floatingsearchview/util/MenuPopupHelper;->mPopup:Landroidx/appcompat/widget/ListPopupWindow;

    iget-object v1, p0, Lcom/arlib/floatingsearchview/util/MenuPopupHelper;->mAdapter:Lcom/arlib/floatingsearchview/util/MenuPopupHelper$MenuAdapter;

    invoke-virtual {v0, v1}, Landroidx/appcompat/widget/ListPopupWindow;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 139
    iget-object v0, p0, Lcom/arlib/floatingsearchview/util/MenuPopupHelper;->mPopup:Landroidx/appcompat/widget/ListPopupWindow;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroidx/appcompat/widget/ListPopupWindow;->setModal(Z)V

    .line 140
    iget-object v0, p0, Lcom/arlib/floatingsearchview/util/MenuPopupHelper;->mAnchorView:Landroid/view/View;

    const/4 v2, 0x0

    if-eqz v0, :cond_3

    .line 142
    iget-object v3, p0, Lcom/arlib/floatingsearchview/util/MenuPopupHelper;->mTreeObserver:Landroid/view/ViewTreeObserver;

    if-nez v3, :cond_0

    move v2, v1

    .line 143
    :cond_0
    invoke-virtual {v0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v3

    iput-object v3, p0, Lcom/arlib/floatingsearchview/util/MenuPopupHelper;->mTreeObserver:Landroid/view/ViewTreeObserver;

    if-eqz v2, :cond_1

    .line 144
    invoke-virtual {v3, p0}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    .line 145
    :cond_1
    iget-object v2, p0, Lcom/arlib/floatingsearchview/util/MenuPopupHelper;->mPopup:Landroidx/appcompat/widget/ListPopupWindow;

    invoke-virtual {v2, v0}, Landroidx/appcompat/widget/ListPopupWindow;->setAnchorView(Landroid/view/View;)V

    .line 146
    iget-object v0, p0, Lcom/arlib/floatingsearchview/util/MenuPopupHelper;->mPopup:Landroidx/appcompat/widget/ListPopupWindow;

    iget v2, p0, Lcom/arlib/floatingsearchview/util/MenuPopupHelper;->mDropDownGravity:I

    invoke-virtual {v0, v2}, Landroidx/appcompat/widget/ListPopupWindow;->setDropDownGravity(I)V

    .line 150
    iget-boolean v0, p0, Lcom/arlib/floatingsearchview/util/MenuPopupHelper;->mHasContentWidth:Z

    if-nez v0, :cond_2

    .line 151
    invoke-direct {p0}, Lcom/arlib/floatingsearchview/util/MenuPopupHelper;->measureContentWidth()I

    move-result v0

    iput v0, p0, Lcom/arlib/floatingsearchview/util/MenuPopupHelper;->mContentWidth:I

    .line 152
    iput-boolean v1, p0, Lcom/arlib/floatingsearchview/util/MenuPopupHelper;->mHasContentWidth:Z

    .line 154
    :cond_2
    iget-object v0, p0, Lcom/arlib/floatingsearchview/util/MenuPopupHelper;->mPopup:Landroidx/appcompat/widget/ListPopupWindow;

    iget v2, p0, Lcom/arlib/floatingsearchview/util/MenuPopupHelper;->mContentWidth:I

    invoke-virtual {v0, v2}, Landroidx/appcompat/widget/ListPopupWindow;->setContentWidth(I)V

    .line 155
    iget-object v0, p0, Lcom/arlib/floatingsearchview/util/MenuPopupHelper;->mPopup:Landroidx/appcompat/widget/ListPopupWindow;

    const/4 v2, 0x2

    invoke-virtual {v0, v2}, Landroidx/appcompat/widget/ListPopupWindow;->setInputMethodMode(I)V

    .line 157
    iget-object v0, p0, Lcom/arlib/floatingsearchview/util/MenuPopupHelper;->mAnchorView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v0

    neg-int v0, v0

    const/4 v2, 0x4

    invoke-static {v2}, Lcom/arlib/floatingsearchview/util/Util;->dpToPx(I)I

    move-result v2

    add-int/2addr v0, v2

    .line 158
    iget v2, p0, Lcom/arlib/floatingsearchview/util/MenuPopupHelper;->mContentWidth:I

    neg-int v2, v2

    iget-object v3, p0, Lcom/arlib/floatingsearchview/util/MenuPopupHelper;->mAnchorView:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getWidth()I

    move-result v3

    add-int/2addr v2, v3

    .line 163
    iget-object v3, p0, Lcom/arlib/floatingsearchview/util/MenuPopupHelper;->mPopup:Landroidx/appcompat/widget/ListPopupWindow;

    invoke-virtual {v3, v0}, Landroidx/appcompat/widget/ListPopupWindow;->setVerticalOffset(I)V

    .line 164
    iget-object v0, p0, Lcom/arlib/floatingsearchview/util/MenuPopupHelper;->mPopup:Landroidx/appcompat/widget/ListPopupWindow;

    invoke-virtual {v0, v2}, Landroidx/appcompat/widget/ListPopupWindow;->setHorizontalOffset(I)V

    .line 165
    iget-object v0, p0, Lcom/arlib/floatingsearchview/util/MenuPopupHelper;->mPopup:Landroidx/appcompat/widget/ListPopupWindow;

    invoke-virtual {v0}, Landroidx/appcompat/widget/ListPopupWindow;->show()V

    .line 166
    iget-object v0, p0, Lcom/arlib/floatingsearchview/util/MenuPopupHelper;->mPopup:Landroidx/appcompat/widget/ListPopupWindow;

    invoke-virtual {v0}, Landroidx/appcompat/widget/ListPopupWindow;->getListView()Landroid/widget/ListView;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/widget/ListView;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    return v1

    :cond_3
    return v2
.end method

.method public updateMenuView(Z)V
    .locals 0

    const/4 p1, 0x0

    .line 249
    iput-boolean p1, p0, Lcom/arlib/floatingsearchview/util/MenuPopupHelper;->mHasContentWidth:Z

    .line 250
    iget-object p1, p0, Lcom/arlib/floatingsearchview/util/MenuPopupHelper;->mAdapter:Lcom/arlib/floatingsearchview/util/MenuPopupHelper$MenuAdapter;

    if-eqz p1, :cond_0

    .line 251
    invoke-virtual {p1}, Lcom/arlib/floatingsearchview/util/MenuPopupHelper$MenuAdapter;->notifyDataSetChanged()V

    :cond_0
    return-void
.end method
