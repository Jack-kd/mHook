.class public Lcom/arlib/floatingsearchview/util/view/MenuView;
.super Landroid/widget/LinearLayout;
.source "MenuView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/arlib/floatingsearchview/util/view/MenuView$MenuItemImplPredicate;,
        Lcom/arlib/floatingsearchview/util/view/MenuView$OnVisibleWidthChangedListener;
    }
.end annotation


# instance fields
.field private final ACTION_DIMENSION_PX:F

.field private final HIDE_IF_ROOM_ITEMS_ANIM_DURATION:I

.field private final SHOW_IF_ROOM_ITEMS_ANIM_DURATION:I

.field private anims:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/animation/ObjectAnimator;",
            ">;"
        }
    .end annotation
.end field

.field private mActionIconColor:I

.field private mActionItems:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroidx/appcompat/view/menu/MenuItemImpl;",
            ">;"
        }
    .end annotation
.end field

.field private mActionShowAlwaysItems:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroidx/appcompat/view/menu/MenuItemImpl;",
            ">;"
        }
    .end annotation
.end field

.field private mHasOverflow:Z

.field private mMenu:I

.field private mMenuBuilder:Landroidx/appcompat/view/menu/MenuBuilder;

.field private mMenuCallback:Landroidx/appcompat/view/menu/MenuBuilder$Callback;

.field private mMenuInflater:Landroidx/appcompat/view/SupportMenuInflater;

.field private mMenuItems:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroidx/appcompat/view/menu/MenuItemImpl;",
            ">;"
        }
    .end annotation
.end field

.field private mMenuPopupHelper:Lcom/arlib/floatingsearchview/util/MenuPopupHelper;

.field private mOnVisibleWidthChangedListener:Lcom/arlib/floatingsearchview/util/view/MenuView$OnVisibleWidthChangedListener;

.field private mOverflowIconColor:I

.field private mVisibleWidth:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 90
    invoke-direct {p0, p1, v0}, Lcom/arlib/floatingsearchview/util/view/MenuView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 94
    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/16 p2, 0x190

    .line 55
    iput p2, p0, Lcom/arlib/floatingsearchview/util/view/MenuView;->HIDE_IF_ROOM_ITEMS_ANIM_DURATION:I

    const/16 p2, 0x1c2

    .line 56
    iput p2, p0, Lcom/arlib/floatingsearchview/util/view/MenuView;->SHOW_IF_ROOM_ITEMS_ANIM_DURATION:I

    const/4 p2, -0x1

    .line 60
    iput p2, p0, Lcom/arlib/floatingsearchview/util/view/MenuView;->mMenu:I

    .line 74
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p0, Lcom/arlib/floatingsearchview/util/view/MenuView;->mActionItems:Ljava/util/List;

    .line 76
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p0, Lcom/arlib/floatingsearchview/util/view/MenuView;->mActionShowAlwaysItems:Ljava/util/List;

    const/4 p2, 0x0

    .line 78
    iput-boolean p2, p0, Lcom/arlib/floatingsearchview/util/view/MenuView;->mHasOverflow:Z

    .line 83
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p0, Lcom/arlib/floatingsearchview/util/view/MenuView;->anims:Ljava/util/List;

    .line 95
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget p2, Lcom/arlib/floatingsearchview/R$dimen;->square_button_size:I

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p1

    iput p1, p0, Lcom/arlib/floatingsearchview/util/view/MenuView;->ACTION_DIMENSION_PX:F

    .line 96
    invoke-direct {p0}, Lcom/arlib/floatingsearchview/util/view/MenuView;->init()V

    return-void
.end method

.method static synthetic access$000(Lcom/arlib/floatingsearchview/util/view/MenuView;)Landroidx/appcompat/view/menu/MenuBuilder$Callback;
    .locals 0

    .line 53
    iget-object p0, p0, Lcom/arlib/floatingsearchview/util/view/MenuView;->mMenuCallback:Landroidx/appcompat/view/menu/MenuBuilder$Callback;

    return-object p0
.end method

.method static synthetic access$100(Lcom/arlib/floatingsearchview/util/view/MenuView;)Landroidx/appcompat/view/menu/MenuBuilder;
    .locals 0

    .line 53
    iget-object p0, p0, Lcom/arlib/floatingsearchview/util/view/MenuView;->mMenuBuilder:Landroidx/appcompat/view/menu/MenuBuilder;

    return-object p0
.end method

.method static synthetic access$200(Lcom/arlib/floatingsearchview/util/view/MenuView;)Lcom/arlib/floatingsearchview/util/MenuPopupHelper;
    .locals 0

    .line 53
    iget-object p0, p0, Lcom/arlib/floatingsearchview/util/view/MenuView;->mMenuPopupHelper:Lcom/arlib/floatingsearchview/util/MenuPopupHelper;

    return-object p0
.end method

.method static synthetic access$300(Lcom/arlib/floatingsearchview/util/view/MenuView;)F
    .locals 0

    .line 53
    iget p0, p0, Lcom/arlib/floatingsearchview/util/view/MenuView;->ACTION_DIMENSION_PX:F

    return p0
.end method

.method static synthetic access$400(Lcom/arlib/floatingsearchview/util/view/MenuView;)Lcom/arlib/floatingsearchview/util/view/MenuView$OnVisibleWidthChangedListener;
    .locals 0

    .line 53
    iget-object p0, p0, Lcom/arlib/floatingsearchview/util/view/MenuView;->mOnVisibleWidthChangedListener:Lcom/arlib/floatingsearchview/util/view/MenuView$OnVisibleWidthChangedListener;

    return-object p0
.end method

.method static synthetic access$500(Lcom/arlib/floatingsearchview/util/view/MenuView;)I
    .locals 0

    .line 53
    iget p0, p0, Lcom/arlib/floatingsearchview/util/view/MenuView;->mVisibleWidth:I

    return p0
.end method

.method static synthetic access$502(Lcom/arlib/floatingsearchview/util/view/MenuView;I)I
    .locals 0

    .line 53
    iput p1, p0, Lcom/arlib/floatingsearchview/util/view/MenuView;->mVisibleWidth:I

    return p1
.end method

.method static synthetic access$600(Lcom/arlib/floatingsearchview/util/view/MenuView;)Z
    .locals 0

    .line 53
    iget-boolean p0, p0, Lcom/arlib/floatingsearchview/util/view/MenuView;->mHasOverflow:Z

    return p0
.end method

.method private cancelChildAnimListAndClear()V
    .locals 2

    .line 552
    iget-object v0, p0, Lcom/arlib/floatingsearchview/util/view/MenuView;->anims:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/animation/ObjectAnimator;

    .line 553
    invoke-virtual {v1}, Landroid/animation/ObjectAnimator;->cancel()V

    goto :goto_0

    .line 555
    :cond_0
    iget-object v0, p0, Lcom/arlib/floatingsearchview/util/view/MenuView;->anims:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    return-void
.end method

.method private createActionView()Landroid/widget/ImageView;
    .locals 3

    .line 263
    invoke-virtual {p0}, Lcom/arlib/floatingsearchview/util/view/MenuView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Lcom/arlib/floatingsearchview/R$layout;->action_item_layout:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p0, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    return-object v0
.end method

.method private filter(Ljava/util/List;Lcom/arlib/floatingsearchview/util/view/MenuView$MenuItemImplPredicate;)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroidx/appcompat/view/menu/MenuItemImpl;",
            ">;",
            "Lcom/arlib/floatingsearchview/util/view/MenuView$MenuItemImplPredicate;",
            ")",
            "Ljava/util/List<",
            "Landroidx/appcompat/view/menu/MenuItemImpl;",
            ">;"
        }
    .end annotation

    .line 531
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 532
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/appcompat/view/menu/MenuItemImpl;

    .line 533
    invoke-interface {p2, v1}, Lcom/arlib/floatingsearchview/util/view/MenuView$MenuItemImplPredicate;->apply(Landroidx/appcompat/view/menu/MenuItemImpl;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 534
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method private getMenuInflater()Landroid/view/MenuInflater;
    .locals 2

    .line 541
    iget-object v0, p0, Lcom/arlib/floatingsearchview/util/view/MenuView;->mMenuInflater:Landroidx/appcompat/view/SupportMenuInflater;

    if-nez v0, :cond_0

    .line 542
    new-instance v0, Landroidx/appcompat/view/SupportMenuInflater;

    invoke-virtual {p0}, Lcom/arlib/floatingsearchview/util/view/MenuView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroidx/appcompat/view/SupportMenuInflater;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/arlib/floatingsearchview/util/view/MenuView;->mMenuInflater:Landroidx/appcompat/view/SupportMenuInflater;

    .line 544
    :cond_0
    iget-object v0, p0, Lcom/arlib/floatingsearchview/util/view/MenuView;->mMenuInflater:Landroidx/appcompat/view/SupportMenuInflater;

    return-object v0
.end method

.method private getOverflowActionView()Landroid/widget/ImageView;
    .locals 3

    .line 267
    invoke-virtual {p0}, Lcom/arlib/floatingsearchview/util/view/MenuView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Lcom/arlib/floatingsearchview/R$layout;->overflow_action_item_layout:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p0, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    return-object v0
.end method

.method private init()V
    .locals 3

    .line 104
    new-instance v0, Landroidx/appcompat/view/menu/MenuBuilder;

    invoke-virtual {p0}, Lcom/arlib/floatingsearchview/util/view/MenuView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroidx/appcompat/view/menu/MenuBuilder;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/arlib/floatingsearchview/util/view/MenuView;->mMenuBuilder:Landroidx/appcompat/view/menu/MenuBuilder;

    .line 105
    new-instance v0, Lcom/arlib/floatingsearchview/util/MenuPopupHelper;

    invoke-virtual {p0}, Lcom/arlib/floatingsearchview/util/view/MenuView;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/arlib/floatingsearchview/util/view/MenuView;->mMenuBuilder:Landroidx/appcompat/view/menu/MenuBuilder;

    invoke-direct {v0, v1, v2, p0}, Lcom/arlib/floatingsearchview/util/MenuPopupHelper;-><init>(Landroid/content/Context;Landroidx/appcompat/view/menu/MenuBuilder;Landroid/view/View;)V

    iput-object v0, p0, Lcom/arlib/floatingsearchview/util/view/MenuView;->mMenuPopupHelper:Lcom/arlib/floatingsearchview/util/MenuPopupHelper;

    .line 106
    invoke-virtual {p0}, Lcom/arlib/floatingsearchview/util/view/MenuView;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Lcom/arlib/floatingsearchview/R$color;->gray_active_icon:I

    invoke-static {v0, v1}, Lcom/arlib/floatingsearchview/util/Util;->getColor(Landroid/content/Context;I)I

    move-result v0

    iput v0, p0, Lcom/arlib/floatingsearchview/util/view/MenuView;->mActionIconColor:I

    .line 107
    invoke-virtual {p0}, Lcom/arlib/floatingsearchview/util/view/MenuView;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Lcom/arlib/floatingsearchview/R$color;->gray_active_icon:I

    invoke-static {v0, v1}, Lcom/arlib/floatingsearchview/util/Util;->getColor(Landroid/content/Context;I)I

    move-result v0

    iput v0, p0, Lcom/arlib/floatingsearchview/util/view/MenuView;->mOverflowIconColor:I

    return-void
.end method

.method private refreshColors()V
    .locals 3

    const/4 v0, 0x0

    .line 121
    :goto_0
    invoke-virtual {p0}, Lcom/arlib/floatingsearchview/util/view/MenuView;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 122
    invoke-virtual {p0, v0}, Lcom/arlib/floatingsearchview/util/view/MenuView;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iget v2, p0, Lcom/arlib/floatingsearchview/util/view/MenuView;->mActionIconColor:I

    invoke-static {v1, v2}, Lcom/arlib/floatingsearchview/util/Util;->setIconColor(Landroid/widget/ImageView;I)V

    .line 123
    iget-boolean v1, p0, Lcom/arlib/floatingsearchview/util/view/MenuView;->mHasOverflow:Z

    if-eqz v1, :cond_0

    invoke-virtual {p0}, Lcom/arlib/floatingsearchview/util/view/MenuView;->getChildCount()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    if-ne v0, v1, :cond_0

    .line 124
    invoke-virtual {p0, v0}, Lcom/arlib/floatingsearchview/util/view/MenuView;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iget v2, p0, Lcom/arlib/floatingsearchview/util/view/MenuView;->mOverflowIconColor:I

    invoke-static {v1, v2}, Lcom/arlib/floatingsearchview/util/Util;->setIconColor(Landroid/widget/ImageView;I)V

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method


# virtual methods
.method public getCurrentMenuItems()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroidx/appcompat/view/menu/MenuItemImpl;",
            ">;"
        }
    .end annotation

    .line 100
    iget-object v0, p0, Lcom/arlib/floatingsearchview/util/view/MenuView;->mMenuItems:Ljava/util/List;

    return-object v0
.end method

.method public getVisibleWidth()I
    .locals 1

    .line 259
    iget v0, p0, Lcom/arlib/floatingsearchview/util/view/MenuView;->mVisibleWidth:I

    return v0
.end method

.method public hideIfRoomItems(Z)V
    .locals 14

    .line 277
    iget v0, p0, Lcom/arlib/floatingsearchview/util/view/MenuView;->mMenu:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    goto/16 :goto_9

    .line 281
    :cond_0
    iget-object v0, p0, Lcom/arlib/floatingsearchview/util/view/MenuView;->mActionShowAlwaysItems:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 282
    invoke-direct {p0}, Lcom/arlib/floatingsearchview/util/view/MenuView;->cancelChildAnimListAndClear()V

    .line 284
    iget-object v0, p0, Lcom/arlib/floatingsearchview/util/view/MenuView;->mMenuItems:Ljava/util/List;

    new-instance v1, Lcom/arlib/floatingsearchview/util/view/MenuView$5;

    invoke-direct {v1, p0}, Lcom/arlib/floatingsearchview/util/view/MenuView$5;-><init>(Lcom/arlib/floatingsearchview/util/view/MenuView;)V

    invoke-direct {p0, v0, v1}, Lcom/arlib/floatingsearchview/util/view/MenuView;->filter(Ljava/util/List;Lcom/arlib/floatingsearchview/util/view/MenuView$MenuItemImplPredicate;)Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    .line 293
    :goto_0
    iget-object v3, p0, Lcom/arlib/floatingsearchview/util/view/MenuView;->mActionItems:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_2

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_2

    .line 296
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/appcompat/view/menu/MenuItemImpl;

    .line 299
    iget-object v4, p0, Lcom/arlib/floatingsearchview/util/view/MenuView;->mActionItems:Ljava/util/List;

    invoke-interface {v4, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroidx/appcompat/view/menu/MenuItemImpl;

    invoke-virtual {v4}, Landroidx/appcompat/view/menu/MenuItemImpl;->getItemId()I

    move-result v4

    invoke-virtual {v3}, Landroidx/appcompat/view/menu/MenuItemImpl;->getItemId()I

    move-result v5

    if-eq v4, v5, :cond_1

    .line 301
    invoke-virtual {p0, v2}, Lcom/arlib/floatingsearchview/util/view/MenuView;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/ImageView;

    .line 302
    invoke-virtual {v3}, Landroidx/appcompat/view/menu/MenuItemImpl;->getIcon()Landroid/graphics/drawable/Drawable;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 303
    iget v5, p0, Lcom/arlib/floatingsearchview/util/view/MenuView;->mOverflowIconColor:I

    invoke-static {v4, v5}, Lcom/arlib/floatingsearchview/util/Util;->setIconColor(Landroid/widget/ImageView;I)V

    .line 304
    new-instance v5, Lcom/arlib/floatingsearchview/util/view/MenuView$6;

    invoke-direct {v5, p0, v3}, Lcom/arlib/floatingsearchview/util/view/MenuView$6;-><init>(Lcom/arlib/floatingsearchview/util/view/MenuView;Landroidx/appcompat/view/menu/MenuItemImpl;)V

    invoke-virtual {v4, v5}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 314
    :cond_1
    iget-object v4, p0, Lcom/arlib/floatingsearchview/util/view/MenuView;->mActionShowAlwaysItems:Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 317
    :cond_2
    iget-object v0, p0, Lcom/arlib/floatingsearchview/util/view/MenuView;->mActionItems:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    sub-int/2addr v0, v2

    iget-boolean v3, p0, Lcom/arlib/floatingsearchview/util/view/MenuView;->mHasOverflow:Z

    add-int/2addr v0, v3

    .line 319
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iput-object v3, p0, Lcom/arlib/floatingsearchview/util/view/MenuView;->anims:Ljava/util/List;

    move v3, v1

    :goto_1
    const-wide/16 v4, 0x190

    const-wide/16 v6, 0x0

    if-ge v3, v2, :cond_5

    .line 324
    invoke-virtual {p0, v3}, Lcom/arlib/floatingsearchview/util/view/MenuView;->getChildAt(I)Landroid/view/View;

    move-result-object v8

    .line 325
    iget v9, p0, Lcom/arlib/floatingsearchview/util/view/MenuView;->ACTION_DIMENSION_PX:F

    int-to-float v10, v0

    mul-float/2addr v9, v10

    iget-boolean v10, p0, Lcom/arlib/floatingsearchview/util/view/MenuView;->mHasOverflow:Z

    if-eqz v10, :cond_3

    const/16 v10, 0x8

    invoke-static {v10}, Lcom/arlib/floatingsearchview/util/Util;->dpToPx(I)I

    move-result v10

    goto :goto_2

    :cond_3
    move v10, v1

    :goto_2
    int-to-float v10, v10

    sub-float/2addr v9, v10

    .line 326
    iget-object v10, p0, Lcom/arlib/floatingsearchview/util/view/MenuView;->anims:Ljava/util/List;

    invoke-static {v8}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->animate(Landroid/view/View;)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;

    move-result-object v11

    if-eqz p1, :cond_4

    goto :goto_3

    :cond_4
    move-wide v4, v6

    .line 327
    :goto_3
    invoke-virtual {v11, v4, v5}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->setDuration(J)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;

    move-result-object v4

    new-instance v5, Landroid/view/animation/AccelerateInterpolator;

    invoke-direct {v5}, Landroid/view/animation/AccelerateInterpolator;-><init>()V

    .line 328
    invoke-virtual {v4, v5}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->setInterpolator(Landroid/view/animation/Interpolator;)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;

    move-result-object v4

    new-instance v5, Lcom/arlib/floatingsearchview/util/view/MenuView$7;

    invoke-direct {v5, p0, v8, v9}, Lcom/arlib/floatingsearchview/util/view/MenuView$7;-><init>(Lcom/arlib/floatingsearchview/util/view/MenuView;Landroid/view/View;F)V

    .line 329
    invoke-virtual {v4, v5}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;

    move-result-object v4

    .line 336
    invoke-virtual {v4, v9}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->translationXBy(F)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;

    move-result-object v4

    invoke-virtual {v4}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->get()Landroid/animation/ObjectAnimator;

    move-result-object v4

    .line 326
    invoke-interface {v10, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_5
    move v3, v2

    :goto_4
    add-int v8, v0, v2

    if-ge v3, v8, :cond_b

    .line 342
    invoke-virtual {p0, v3}, Lcom/arlib/floatingsearchview/util/view/MenuView;->getChildAt(I)Landroid/view/View;

    move-result-object v8

    .line 343
    invoke-virtual {v8, v1}, Landroid/view/View;->setClickable(Z)V

    .line 346
    invoke-virtual {p0}, Lcom/arlib/floatingsearchview/util/view/MenuView;->getChildCount()I

    move-result v9

    add-int/lit8 v9, v9, -0x1

    if-eq v3, v9, :cond_7

    .line 347
    iget-object v9, p0, Lcom/arlib/floatingsearchview/util/view/MenuView;->anims:Ljava/util/List;

    invoke-static {v8}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->animate(Landroid/view/View;)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;

    move-result-object v10

    if-eqz p1, :cond_6

    move-wide v11, v4

    goto :goto_5

    :cond_6
    move-wide v11, v6

    :goto_5
    invoke-virtual {v10, v11, v12}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->setDuration(J)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;

    move-result-object v10

    new-instance v11, Lcom/arlib/floatingsearchview/util/view/MenuView$8;

    invoke-direct {v11, p0, v8}, Lcom/arlib/floatingsearchview/util/view/MenuView$8;-><init>(Lcom/arlib/floatingsearchview/util/view/MenuView;Landroid/view/View;)V

    .line 348
    invoke-virtual {v10, v11}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;

    move-result-object v10

    iget v11, p0, Lcom/arlib/floatingsearchview/util/view/MenuView;->ACTION_DIMENSION_PX:F

    .line 354
    invoke-virtual {v10, v11}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->translationXBy(F)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;

    move-result-object v10

    invoke-virtual {v10}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->get()Landroid/animation/ObjectAnimator;

    move-result-object v10

    .line 347
    invoke-interface {v9, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 358
    :cond_7
    iget-object v9, p0, Lcom/arlib/floatingsearchview/util/view/MenuView;->anims:Ljava/util/List;

    invoke-static {v8}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->animate(Landroid/view/View;)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;

    move-result-object v10

    if-eqz p1, :cond_8

    move-wide v11, v4

    goto :goto_6

    :cond_8
    move-wide v11, v6

    .line 359
    :goto_6
    invoke-virtual {v10, v11, v12}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->setDuration(J)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;

    move-result-object v10

    new-instance v11, Lcom/arlib/floatingsearchview/util/view/MenuView$9;

    invoke-direct {v11, p0, v8}, Lcom/arlib/floatingsearchview/util/view/MenuView$9;-><init>(Lcom/arlib/floatingsearchview/util/view/MenuView;Landroid/view/View;)V

    .line 360
    invoke-virtual {v10, v11}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;

    move-result-object v10

    const/high16 v11, 0x3f000000    # 0.5f

    .line 366
    invoke-virtual {v10, v11}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->scaleX(F)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;

    move-result-object v10

    invoke-virtual {v10}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->get()Landroid/animation/ObjectAnimator;

    move-result-object v10

    .line 358
    invoke-interface {v9, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 367
    iget-object v9, p0, Lcom/arlib/floatingsearchview/util/view/MenuView;->anims:Ljava/util/List;

    invoke-static {v8}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->animate(Landroid/view/View;)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;

    move-result-object v10

    if-eqz p1, :cond_9

    move-wide v12, v4

    goto :goto_7

    :cond_9
    move-wide v12, v6

    .line 368
    :goto_7
    invoke-virtual {v10, v12, v13}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->setDuration(J)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;

    move-result-object v10

    new-instance v12, Lcom/arlib/floatingsearchview/util/view/MenuView$10;

    invoke-direct {v12, p0, v8}, Lcom/arlib/floatingsearchview/util/view/MenuView$10;-><init>(Lcom/arlib/floatingsearchview/util/view/MenuView;Landroid/view/View;)V

    .line 369
    invoke-virtual {v10, v12}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;

    move-result-object v10

    .line 375
    invoke-virtual {v10, v11}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->scaleY(F)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;

    move-result-object v10

    invoke-virtual {v10}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->get()Landroid/animation/ObjectAnimator;

    move-result-object v10

    .line 367
    invoke-interface {v9, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 376
    iget-object v9, p0, Lcom/arlib/floatingsearchview/util/view/MenuView;->anims:Ljava/util/List;

    invoke-static {v8}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->animate(Landroid/view/View;)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;

    move-result-object v10

    if-eqz p1, :cond_a

    move-wide v11, v4

    goto :goto_8

    :cond_a
    move-wide v11, v6

    .line 377
    :goto_8
    invoke-virtual {v10, v11, v12}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->setDuration(J)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;

    move-result-object v10

    new-instance v11, Lcom/arlib/floatingsearchview/util/view/MenuView$11;

    invoke-direct {v11, p0, v8}, Lcom/arlib/floatingsearchview/util/view/MenuView$11;-><init>(Lcom/arlib/floatingsearchview/util/view/MenuView;Landroid/view/View;)V

    .line 378
    invoke-virtual {v10, v11}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;

    move-result-object v8

    const/4 v10, 0x0

    .line 384
    invoke-virtual {v8, v10}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->alpha(F)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;

    move-result-object v8

    invoke-virtual {v8}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->get()Landroid/animation/ObjectAnimator;

    move-result-object v8

    .line 376
    invoke-interface {v9, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_4

    .line 390
    :cond_b
    iget-object v0, p0, Lcom/arlib/floatingsearchview/util/view/MenuView;->anims:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_d

    .line 392
    new-instance v0, Landroid/animation/AnimatorSet;

    invoke-direct {v0}, Landroid/animation/AnimatorSet;-><init>()V

    if-nez p1, :cond_c

    .line 395
    invoke-virtual {v0, v6, v7}, Landroid/animation/AnimatorSet;->setDuration(J)Landroid/animation/AnimatorSet;

    .line 397
    :cond_c
    iget-object p1, p0, Lcom/arlib/floatingsearchview/util/view/MenuView;->anims:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    new-array v1, v1, [Landroid/animation/ObjectAnimator;

    invoke-interface {p1, v1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Landroid/animation/Animator;

    invoke-virtual {v0, p1}, Landroid/animation/AnimatorSet;->playTogether([Landroid/animation/Animator;)V

    .line 398
    new-instance p1, Lcom/arlib/floatingsearchview/util/view/MenuView$12;

    invoke-direct {p1, p0, v2}, Lcom/arlib/floatingsearchview/util/view/MenuView$12;-><init>(Lcom/arlib/floatingsearchview/util/view/MenuView;I)V

    invoke-virtual {v0, p1}, Landroid/animation/AnimatorSet;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 408
    invoke-virtual {v0}, Landroid/animation/AnimatorSet;->start()V

    :cond_d
    :goto_9
    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 0

    .line 560
    invoke-super {p0}, Landroid/widget/LinearLayout;->onDetachedFromWindow()V

    .line 563
    invoke-direct {p0}, Lcom/arlib/floatingsearchview/util/view/MenuView;->cancelChildAnimListAndClear()V

    return-void
.end method

.method public reset(II)V
    .locals 7

    .line 153
    iput p1, p0, Lcom/arlib/floatingsearchview/util/view/MenuView;->mMenu:I

    const/4 v0, -0x1

    if-ne p1, v0, :cond_0

    goto/16 :goto_5

    .line 158
    :cond_0
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/arlib/floatingsearchview/util/view/MenuView;->mActionShowAlwaysItems:Ljava/util/List;

    .line 159
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/arlib/floatingsearchview/util/view/MenuView;->mActionItems:Ljava/util/List;

    .line 160
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/arlib/floatingsearchview/util/view/MenuView;->mMenuItems:Ljava/util/List;

    .line 161
    new-instance p1, Landroidx/appcompat/view/menu/MenuBuilder;

    invoke-virtual {p0}, Lcom/arlib/floatingsearchview/util/view/MenuView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p1, v0}, Landroidx/appcompat/view/menu/MenuBuilder;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/arlib/floatingsearchview/util/view/MenuView;->mMenuBuilder:Landroidx/appcompat/view/menu/MenuBuilder;

    .line 162
    new-instance p1, Lcom/arlib/floatingsearchview/util/MenuPopupHelper;

    invoke-virtual {p0}, Lcom/arlib/floatingsearchview/util/view/MenuView;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/arlib/floatingsearchview/util/view/MenuView;->mMenuBuilder:Landroidx/appcompat/view/menu/MenuBuilder;

    invoke-direct {p1, v0, v1, p0}, Lcom/arlib/floatingsearchview/util/MenuPopupHelper;-><init>(Landroid/content/Context;Landroidx/appcompat/view/menu/MenuBuilder;Landroid/view/View;)V

    iput-object p1, p0, Lcom/arlib/floatingsearchview/util/view/MenuView;->mMenuPopupHelper:Lcom/arlib/floatingsearchview/util/MenuPopupHelper;

    .line 165
    invoke-virtual {p0}, Lcom/arlib/floatingsearchview/util/view/MenuView;->removeAllViews()V

    .line 166
    invoke-direct {p0}, Lcom/arlib/floatingsearchview/util/view/MenuView;->getMenuInflater()Landroid/view/MenuInflater;

    move-result-object p1

    iget v0, p0, Lcom/arlib/floatingsearchview/util/view/MenuView;->mMenu:I

    iget-object v1, p0, Lcom/arlib/floatingsearchview/util/view/MenuView;->mMenuBuilder:Landroidx/appcompat/view/menu/MenuBuilder;

    invoke-virtual {p1, v0, v1}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    .line 168
    iget-object p1, p0, Lcom/arlib/floatingsearchview/util/view/MenuView;->mMenuBuilder:Landroidx/appcompat/view/menu/MenuBuilder;

    invoke-virtual {p1}, Landroidx/appcompat/view/menu/MenuBuilder;->getActionItems()Ljava/util/ArrayList;

    move-result-object p1

    iput-object p1, p0, Lcom/arlib/floatingsearchview/util/view/MenuView;->mMenuItems:Ljava/util/List;

    .line 169
    iget-object v0, p0, Lcom/arlib/floatingsearchview/util/view/MenuView;->mMenuBuilder:Landroidx/appcompat/view/menu/MenuBuilder;

    invoke-virtual {v0}, Landroidx/appcompat/view/menu/MenuBuilder;->getNonActionItems()Ljava/util/ArrayList;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 171
    iget-object p1, p0, Lcom/arlib/floatingsearchview/util/view/MenuView;->mMenuItems:Ljava/util/List;

    new-instance v0, Lcom/arlib/floatingsearchview/util/view/MenuView$1;

    invoke-direct {v0, p0}, Lcom/arlib/floatingsearchview/util/view/MenuView$1;-><init>(Lcom/arlib/floatingsearchview/util/view/MenuView;)V

    invoke-static {p1, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 178
    iget-object p1, p0, Lcom/arlib/floatingsearchview/util/view/MenuView;->mMenuItems:Ljava/util/List;

    new-instance v0, Lcom/arlib/floatingsearchview/util/view/MenuView$2;

    invoke-direct {v0, p0}, Lcom/arlib/floatingsearchview/util/view/MenuView$2;-><init>(Lcom/arlib/floatingsearchview/util/view/MenuView;)V

    invoke-direct {p0, p1, v0}, Lcom/arlib/floatingsearchview/util/view/MenuView;->filter(Ljava/util/List;Lcom/arlib/floatingsearchview/util/view/MenuView$MenuItemImplPredicate;)Ljava/util/List;

    move-result-object p1

    .line 186
    iget v0, p0, Lcom/arlib/floatingsearchview/util/view/MenuView;->ACTION_DIMENSION_PX:F

    float-to-int v0, v0

    div-int/2addr p2, v0

    .line 190
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    iget-object v1, p0, Lcom/arlib/floatingsearchview/util/view/MenuView;->mMenuItems:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x0

    if-lt v0, v1, :cond_2

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-ge p2, v0, :cond_1

    goto :goto_0

    :cond_1
    move v0, v2

    goto :goto_1

    :cond_2
    :goto_0
    add-int/lit8 p2, p2, -0x1

    const/4 v0, 0x1

    .line 195
    :goto_1
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    if-lez p2, :cond_4

    move v3, v2

    .line 197
    :goto_2
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_4

    .line 199
    invoke-interface {p1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroidx/appcompat/view/menu/MenuItemImpl;

    .line 200
    invoke-virtual {v4}, Landroidx/appcompat/view/menu/MenuItemImpl;->getIcon()Landroid/graphics/drawable/Drawable;

    move-result-object v5

    if-eqz v5, :cond_3

    .line 202
    invoke-direct {p0}, Lcom/arlib/floatingsearchview/util/view/MenuView;->createActionView()Landroid/widget/ImageView;

    move-result-object v5

    .line 203
    invoke-virtual {v4}, Landroidx/appcompat/view/menu/MenuItemImpl;->getTitle()Ljava/lang/CharSequence;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 204
    invoke-virtual {v4}, Landroidx/appcompat/view/menu/MenuItemImpl;->getIcon()Landroid/graphics/drawable/Drawable;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 205
    iget v6, p0, Lcom/arlib/floatingsearchview/util/view/MenuView;->mActionIconColor:I

    invoke-static {v5, v6}, Lcom/arlib/floatingsearchview/util/Util;->setIconColor(Landroid/widget/ImageView;I)V

    .line 206
    invoke-virtual {p0, v5}, Lcom/arlib/floatingsearchview/util/view/MenuView;->addView(Landroid/view/View;)V

    .line 207
    iget-object v6, p0, Lcom/arlib/floatingsearchview/util/view/MenuView;->mActionItems:Ljava/util/List;

    invoke-interface {v6, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 208
    invoke-virtual {v4}, Landroidx/appcompat/view/menu/MenuItemImpl;->getItemId()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 210
    new-instance v6, Lcom/arlib/floatingsearchview/util/view/MenuView$3;

    invoke-direct {v6, p0, v4}, Lcom/arlib/floatingsearchview/util/view/MenuView$3;-><init>(Lcom/arlib/floatingsearchview/util/view/MenuView;Landroidx/appcompat/view/menu/MenuItemImpl;)V

    invoke-virtual {v5, v6}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    add-int/lit8 p2, p2, -0x1

    if-nez p2, :cond_3

    goto :goto_3

    :cond_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 228
    :cond_4
    :goto_3
    iput-boolean v0, p0, Lcom/arlib/floatingsearchview/util/view/MenuView;->mHasOverflow:Z

    if-eqz v0, :cond_5

    .line 231
    invoke-direct {p0}, Lcom/arlib/floatingsearchview/util/view/MenuView;->getOverflowActionView()Landroid/widget/ImageView;

    move-result-object p1

    .line 232
    sget p2, Lcom/arlib/floatingsearchview/R$drawable;->ic_more_vert_black_24dp:I

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 233
    iget p2, p0, Lcom/arlib/floatingsearchview/util/view/MenuView;->mOverflowIconColor:I

    invoke-static {p1, p2}, Lcom/arlib/floatingsearchview/util/Util;->setIconColor(Landroid/widget/ImageView;I)V

    .line 234
    invoke-virtual {p0, p1}, Lcom/arlib/floatingsearchview/util/view/MenuView;->addView(Landroid/view/View;)V

    .line 236
    new-instance p2, Lcom/arlib/floatingsearchview/util/view/MenuView$4;

    invoke-direct {p2, p0}, Lcom/arlib/floatingsearchview/util/view/MenuView$4;-><init>(Lcom/arlib/floatingsearchview/util/view/MenuView;)V

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 243
    iget-object p1, p0, Lcom/arlib/floatingsearchview/util/view/MenuView;->mMenuBuilder:Landroidx/appcompat/view/menu/MenuBuilder;

    iget-object p2, p0, Lcom/arlib/floatingsearchview/util/view/MenuView;->mMenuCallback:Landroidx/appcompat/view/menu/MenuBuilder$Callback;

    invoke-virtual {p1, p2}, Landroidx/appcompat/view/menu/MenuBuilder;->setCallback(Landroidx/appcompat/view/menu/MenuBuilder$Callback;)V

    .line 247
    :cond_5
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_6

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    .line 248
    iget-object v0, p0, Lcom/arlib/floatingsearchview/util/view/MenuView;->mMenuBuilder:Landroidx/appcompat/view/menu/MenuBuilder;

    invoke-virtual {v0, p2}, Landroidx/appcompat/view/menu/MenuBuilder;->removeItem(I)V

    goto :goto_4

    .line 252
    :cond_6
    iget-object p1, p0, Lcom/arlib/floatingsearchview/util/view/MenuView;->mOnVisibleWidthChangedListener:Lcom/arlib/floatingsearchview/util/view/MenuView$OnVisibleWidthChangedListener;

    if-eqz p1, :cond_8

    .line 253
    iget p1, p0, Lcom/arlib/floatingsearchview/util/view/MenuView;->ACTION_DIMENSION_PX:F

    float-to-int p1, p1

    invoke-virtual {p0}, Lcom/arlib/floatingsearchview/util/view/MenuView;->getChildCount()I

    move-result p2

    mul-int/2addr p1, p2

    iget-boolean p2, p0, Lcom/arlib/floatingsearchview/util/view/MenuView;->mHasOverflow:Z

    if-eqz p2, :cond_7

    const/16 p2, 0x8

    invoke-static {p2}, Lcom/arlib/floatingsearchview/util/Util;->dpToPx(I)I

    move-result v2

    :cond_7
    sub-int/2addr p1, v2

    iput p1, p0, Lcom/arlib/floatingsearchview/util/view/MenuView;->mVisibleWidth:I

    .line 254
    iget-object p2, p0, Lcom/arlib/floatingsearchview/util/view/MenuView;->mOnVisibleWidthChangedListener:Lcom/arlib/floatingsearchview/util/view/MenuView$OnVisibleWidthChangedListener;

    invoke-interface {p2, p1}, Lcom/arlib/floatingsearchview/util/view/MenuView$OnVisibleWidthChangedListener;->onItemsMenuVisibleWidthChanged(I)V

    :cond_8
    :goto_5
    return-void
.end method

.method public setActionIconColor(I)V
    .locals 0

    .line 111
    iput p1, p0, Lcom/arlib/floatingsearchview/util/view/MenuView;->mActionIconColor:I

    .line 112
    invoke-direct {p0}, Lcom/arlib/floatingsearchview/util/view/MenuView;->refreshColors()V

    return-void
.end method

.method public setMenuCallback(Landroidx/appcompat/view/menu/MenuBuilder$Callback;)V
    .locals 0

    .line 136
    iput-object p1, p0, Lcom/arlib/floatingsearchview/util/view/MenuView;->mMenuCallback:Landroidx/appcompat/view/menu/MenuBuilder$Callback;

    return-void
.end method

.method public setOnVisibleWidthChanged(Lcom/arlib/floatingsearchview/util/view/MenuView$OnVisibleWidthChangedListener;)V
    .locals 0

    .line 548
    iput-object p1, p0, Lcom/arlib/floatingsearchview/util/view/MenuView;->mOnVisibleWidthChangedListener:Lcom/arlib/floatingsearchview/util/view/MenuView$OnVisibleWidthChangedListener;

    return-void
.end method

.method public setOverflowColor(I)V
    .locals 0

    .line 116
    iput p1, p0, Lcom/arlib/floatingsearchview/util/view/MenuView;->mOverflowIconColor:I

    .line 117
    invoke-direct {p0}, Lcom/arlib/floatingsearchview/util/view/MenuView;->refreshColors()V

    return-void
.end method

.method public showIfRoomItems(Z)V
    .locals 7

    .line 419
    iget v0, p0, Lcom/arlib/floatingsearchview/util/view/MenuView;->mMenu:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    goto/16 :goto_1

    .line 423
    :cond_0
    invoke-direct {p0}, Lcom/arlib/floatingsearchview/util/view/MenuView;->cancelChildAnimListAndClear()V

    .line 425
    iget-object v0, p0, Lcom/arlib/floatingsearchview/util/view/MenuView;->mMenuItems:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    goto/16 :goto_1

    .line 429
    :cond_1
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/arlib/floatingsearchview/util/view/MenuView;->anims:Ljava/util/List;

    const/4 v0, 0x0

    .line 431
    :goto_0
    invoke-virtual {p0}, Lcom/arlib/floatingsearchview/util/view/MenuView;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_4

    .line 433
    invoke-virtual {p0, v0}, Lcom/arlib/floatingsearchview/util/view/MenuView;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 436
    iget-object v2, p0, Lcom/arlib/floatingsearchview/util/view/MenuView;->mActionItems:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v0, v2, :cond_2

    .line 437
    move-object v2, v1

    check-cast v2, Landroid/widget/ImageView;

    .line 438
    iget-object v3, p0, Lcom/arlib/floatingsearchview/util/view/MenuView;->mActionItems:Ljava/util/List;

    invoke-interface {v3, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/MenuItem;

    .line 439
    invoke-interface {v3}, Landroid/view/MenuItem;->getIcon()Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 440
    iget v4, p0, Lcom/arlib/floatingsearchview/util/view/MenuView;->mActionIconColor:I

    invoke-static {v2, v4}, Lcom/arlib/floatingsearchview/util/Util;->setIconColor(Landroid/widget/ImageView;I)V

    .line 441
    new-instance v4, Lcom/arlib/floatingsearchview/util/view/MenuView$13;

    invoke-direct {v4, p0, v3}, Lcom/arlib/floatingsearchview/util/view/MenuView$13;-><init>(Lcom/arlib/floatingsearchview/util/view/MenuView;Landroid/view/MenuItem;)V

    invoke-virtual {v2, v4}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 452
    :cond_2
    new-instance v2, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v2}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    .line 453
    iget-object v3, p0, Lcom/arlib/floatingsearchview/util/view/MenuView;->mActionShowAlwaysItems:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    const/4 v4, 0x1

    sub-int/2addr v3, v4

    if-le v0, v3, :cond_3

    .line 454
    new-instance v2, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v2}, Landroid/view/animation/LinearInterpolator;-><init>()V

    .line 457
    :cond_3
    invoke-virtual {v1, v4}, Landroid/view/View;->setClickable(Z)V

    .line 460
    iget-object v3, p0, Lcom/arlib/floatingsearchview/util/view/MenuView;->anims:Ljava/util/List;

    invoke-static {v1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->animate(Landroid/view/View;)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;

    move-result-object v4

    new-instance v5, Lcom/arlib/floatingsearchview/util/view/MenuView$14;

    invoke-direct {v5, p0, v1}, Lcom/arlib/floatingsearchview/util/view/MenuView$14;-><init>(Lcom/arlib/floatingsearchview/util/view/MenuView;Landroid/view/View;)V

    .line 461
    invoke-virtual {v4, v5}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;

    move-result-object v4

    .line 468
    invoke-virtual {v4, v2}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->setInterpolator(Landroid/view/animation/Interpolator;)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;

    move-result-object v4

    const/4 v5, 0x0

    .line 469
    invoke-virtual {v4, v5}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->translationX(F)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;

    move-result-object v4

    invoke-virtual {v4}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->get()Landroid/animation/ObjectAnimator;

    move-result-object v4

    .line 460
    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 470
    iget-object v3, p0, Lcom/arlib/floatingsearchview/util/view/MenuView;->anims:Ljava/util/List;

    invoke-static {v1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->animate(Landroid/view/View;)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;

    move-result-object v4

    new-instance v5, Lcom/arlib/floatingsearchview/util/view/MenuView$15;

    invoke-direct {v5, p0, v1}, Lcom/arlib/floatingsearchview/util/view/MenuView$15;-><init>(Lcom/arlib/floatingsearchview/util/view/MenuView;Landroid/view/View;)V

    .line 471
    invoke-virtual {v4, v5}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;

    move-result-object v4

    .line 478
    invoke-virtual {v4, v2}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->setInterpolator(Landroid/view/animation/Interpolator;)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;

    move-result-object v4

    const/high16 v5, 0x3f800000    # 1.0f

    .line 479
    invoke-virtual {v4, v5}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->scaleX(F)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;

    move-result-object v4

    invoke-virtual {v4}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->get()Landroid/animation/ObjectAnimator;

    move-result-object v4

    .line 470
    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 480
    iget-object v3, p0, Lcom/arlib/floatingsearchview/util/view/MenuView;->anims:Ljava/util/List;

    invoke-static {v1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->animate(Landroid/view/View;)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;

    move-result-object v4

    new-instance v6, Lcom/arlib/floatingsearchview/util/view/MenuView$16;

    invoke-direct {v6, p0, v1}, Lcom/arlib/floatingsearchview/util/view/MenuView$16;-><init>(Lcom/arlib/floatingsearchview/util/view/MenuView;Landroid/view/View;)V

    .line 481
    invoke-virtual {v4, v6}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;

    move-result-object v4

    .line 488
    invoke-virtual {v4, v2}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->setInterpolator(Landroid/view/animation/Interpolator;)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;

    move-result-object v4

    .line 489
    invoke-virtual {v4, v5}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->scaleY(F)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;

    move-result-object v4

    invoke-virtual {v4}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->get()Landroid/animation/ObjectAnimator;

    move-result-object v4

    .line 480
    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 490
    iget-object v3, p0, Lcom/arlib/floatingsearchview/util/view/MenuView;->anims:Ljava/util/List;

    invoke-static {v1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->animate(Landroid/view/View;)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;

    move-result-object v4

    new-instance v6, Lcom/arlib/floatingsearchview/util/view/MenuView$17;

    invoke-direct {v6, p0, v1}, Lcom/arlib/floatingsearchview/util/view/MenuView$17;-><init>(Lcom/arlib/floatingsearchview/util/view/MenuView;Landroid/view/View;)V

    .line 491
    invoke-virtual {v4, v6}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;

    move-result-object v1

    .line 498
    invoke-virtual {v1, v2}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->setInterpolator(Landroid/view/animation/Interpolator;)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;

    move-result-object v1

    .line 499
    invoke-virtual {v1, v5}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->alpha(F)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;

    move-result-object v1

    invoke-virtual {v1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->get()Landroid/animation/ObjectAnimator;

    move-result-object v1

    .line 490
    invoke-interface {v3, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_0

    .line 502
    :cond_4
    iget-object v0, p0, Lcom/arlib/floatingsearchview/util/view/MenuView;->anims:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_5

    :goto_1
    return-void

    .line 506
    :cond_5
    new-instance v0, Landroid/animation/AnimatorSet;

    invoke-direct {v0}, Landroid/animation/AnimatorSet;-><init>()V

    if-nez p1, :cond_6

    const-wide/16 v1, 0x0

    .line 509
    invoke-virtual {v0, v1, v2}, Landroid/animation/AnimatorSet;->setDuration(J)Landroid/animation/AnimatorSet;

    .line 511
    :cond_6
    iget-object p1, p0, Lcom/arlib/floatingsearchview/util/view/MenuView;->anims:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    new-array v1, v1, [Landroid/animation/ObjectAnimator;

    invoke-interface {p1, v1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Landroid/animation/Animator;

    invoke-virtual {v0, p1}, Landroid/animation/AnimatorSet;->playTogether([Landroid/animation/Animator;)V

    .line 512
    new-instance p1, Lcom/arlib/floatingsearchview/util/view/MenuView$18;

    invoke-direct {p1, p0}, Lcom/arlib/floatingsearchview/util/view/MenuView$18;-><init>(Lcom/arlib/floatingsearchview/util/view/MenuView;)V

    invoke-virtual {v0, p1}, Landroid/animation/AnimatorSet;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 522
    invoke-virtual {v0}, Landroid/animation/AnimatorSet;->start()V

    return-void
.end method
