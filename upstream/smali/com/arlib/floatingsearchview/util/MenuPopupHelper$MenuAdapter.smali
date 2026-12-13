.class Lcom/arlib/floatingsearchview/util/MenuPopupHelper$MenuAdapter;
.super Landroid/widget/BaseAdapter;
.source "MenuPopupHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arlib/floatingsearchview/util/MenuPopupHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MenuAdapter"
.end annotation


# instance fields
.field private mAdapterMenu:Landroidx/appcompat/view/menu/MenuBuilder;

.field private mExpandedIndex:I

.field final synthetic this$0:Lcom/arlib/floatingsearchview/util/MenuPopupHelper;


# direct methods
.method public constructor <init>(Lcom/arlib/floatingsearchview/util/MenuPopupHelper;Landroidx/appcompat/view/menu/MenuBuilder;)V
    .locals 0

    .line 315
    iput-object p1, p0, Lcom/arlib/floatingsearchview/util/MenuPopupHelper$MenuAdapter;->this$0:Lcom/arlib/floatingsearchview/util/MenuPopupHelper;

    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    const/4 p1, -0x1

    .line 314
    iput p1, p0, Lcom/arlib/floatingsearchview/util/MenuPopupHelper$MenuAdapter;->mExpandedIndex:I

    .line 316
    iput-object p2, p0, Lcom/arlib/floatingsearchview/util/MenuPopupHelper$MenuAdapter;->mAdapterMenu:Landroidx/appcompat/view/menu/MenuBuilder;

    .line 317
    invoke-virtual {p0}, Lcom/arlib/floatingsearchview/util/MenuPopupHelper$MenuAdapter;->findExpandedIndex()V

    return-void
.end method

.method static synthetic access$000(Lcom/arlib/floatingsearchview/util/MenuPopupHelper$MenuAdapter;)Landroidx/appcompat/view/menu/MenuBuilder;
    .locals 0

    .line 312
    iget-object p0, p0, Lcom/arlib/floatingsearchview/util/MenuPopupHelper$MenuAdapter;->mAdapterMenu:Landroidx/appcompat/view/menu/MenuBuilder;

    return-object p0
.end method


# virtual methods
.method findExpandedIndex()V
    .locals 5

    .line 352
    iget-object v0, p0, Lcom/arlib/floatingsearchview/util/MenuPopupHelper$MenuAdapter;->this$0:Lcom/arlib/floatingsearchview/util/MenuPopupHelper;

    invoke-static {v0}, Lcom/arlib/floatingsearchview/util/MenuPopupHelper;->access$300(Lcom/arlib/floatingsearchview/util/MenuPopupHelper;)Landroidx/appcompat/view/menu/MenuBuilder;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/appcompat/view/menu/MenuBuilder;->getExpandedItem()Landroidx/appcompat/view/menu/MenuItemImpl;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 354
    iget-object v1, p0, Lcom/arlib/floatingsearchview/util/MenuPopupHelper$MenuAdapter;->this$0:Lcom/arlib/floatingsearchview/util/MenuPopupHelper;

    invoke-static {v1}, Lcom/arlib/floatingsearchview/util/MenuPopupHelper;->access$300(Lcom/arlib/floatingsearchview/util/MenuPopupHelper;)Landroidx/appcompat/view/menu/MenuBuilder;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/appcompat/view/menu/MenuBuilder;->getNonActionItems()Ljava/util/ArrayList;

    move-result-object v1

    .line 355
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_1

    .line 357
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroidx/appcompat/view/menu/MenuItemImpl;

    if-ne v4, v0, :cond_0

    .line 359
    iput v3, p0, Lcom/arlib/floatingsearchview/util/MenuPopupHelper$MenuAdapter;->mExpandedIndex:I

    return-void

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, -0x1

    .line 364
    iput v0, p0, Lcom/arlib/floatingsearchview/util/MenuPopupHelper$MenuAdapter;->mExpandedIndex:I

    return-void
.end method

.method public getCount()I
    .locals 2

    .line 320
    iget-object v0, p0, Lcom/arlib/floatingsearchview/util/MenuPopupHelper$MenuAdapter;->this$0:Lcom/arlib/floatingsearchview/util/MenuPopupHelper;

    invoke-static {v0}, Lcom/arlib/floatingsearchview/util/MenuPopupHelper;->access$100(Lcom/arlib/floatingsearchview/util/MenuPopupHelper;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/arlib/floatingsearchview/util/MenuPopupHelper$MenuAdapter;->mAdapterMenu:Landroidx/appcompat/view/menu/MenuBuilder;

    .line 321
    invoke-virtual {v0}, Landroidx/appcompat/view/menu/MenuBuilder;->getNonActionItems()Ljava/util/ArrayList;

    move-result-object v0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/arlib/floatingsearchview/util/MenuPopupHelper$MenuAdapter;->mAdapterMenu:Landroidx/appcompat/view/menu/MenuBuilder;

    invoke-virtual {v0}, Landroidx/appcompat/view/menu/MenuBuilder;->getVisibleItems()Ljava/util/ArrayList;

    move-result-object v0

    .line 322
    :goto_0
    iget v1, p0, Lcom/arlib/floatingsearchview/util/MenuPopupHelper$MenuAdapter;->mExpandedIndex:I

    if-gez v1, :cond_1

    .line 323
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    return v0

    .line 325
    :cond_1
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    return v0
.end method

.method public getItem(I)Landroidx/appcompat/view/menu/MenuItemImpl;
    .locals 2

    .line 328
    iget-object v0, p0, Lcom/arlib/floatingsearchview/util/MenuPopupHelper$MenuAdapter;->this$0:Lcom/arlib/floatingsearchview/util/MenuPopupHelper;

    invoke-static {v0}, Lcom/arlib/floatingsearchview/util/MenuPopupHelper;->access$100(Lcom/arlib/floatingsearchview/util/MenuPopupHelper;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/arlib/floatingsearchview/util/MenuPopupHelper$MenuAdapter;->mAdapterMenu:Landroidx/appcompat/view/menu/MenuBuilder;

    .line 329
    invoke-virtual {v0}, Landroidx/appcompat/view/menu/MenuBuilder;->getNonActionItems()Ljava/util/ArrayList;

    move-result-object v0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/arlib/floatingsearchview/util/MenuPopupHelper$MenuAdapter;->mAdapterMenu:Landroidx/appcompat/view/menu/MenuBuilder;

    invoke-virtual {v0}, Landroidx/appcompat/view/menu/MenuBuilder;->getVisibleItems()Ljava/util/ArrayList;

    move-result-object v0

    .line 330
    :goto_0
    iget v1, p0, Lcom/arlib/floatingsearchview/util/MenuPopupHelper$MenuAdapter;->mExpandedIndex:I

    if-ltz v1, :cond_1

    if-lt p1, v1, :cond_1

    add-int/lit8 p1, p1, 0x1

    .line 333
    :cond_1
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/appcompat/view/menu/MenuItemImpl;

    return-object p1
.end method

.method public bridge synthetic getItem(I)Ljava/lang/Object;
    .locals 0

    .line 312
    invoke-virtual {p0, p1}, Lcom/arlib/floatingsearchview/util/MenuPopupHelper$MenuAdapter;->getItem(I)Landroidx/appcompat/view/menu/MenuItemImpl;

    move-result-object p1

    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    int-to-long v0, p1

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 3

    const/4 v0, 0x0

    if-nez p2, :cond_0

    .line 342
    iget-object p2, p0, Lcom/arlib/floatingsearchview/util/MenuPopupHelper$MenuAdapter;->this$0:Lcom/arlib/floatingsearchview/util/MenuPopupHelper;

    invoke-static {p2}, Lcom/arlib/floatingsearchview/util/MenuPopupHelper;->access$200(Lcom/arlib/floatingsearchview/util/MenuPopupHelper;)Landroid/view/LayoutInflater;

    move-result-object p2

    sget v1, Lcom/arlib/floatingsearchview/util/MenuPopupHelper;->ITEM_LAYOUT:I

    invoke-virtual {p2, v1, p3, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p2

    .line 344
    :cond_0
    move-object p3, p2

    check-cast p3, Landroidx/appcompat/view/menu/MenuView$ItemView;

    .line 345
    iget-object v1, p0, Lcom/arlib/floatingsearchview/util/MenuPopupHelper$MenuAdapter;->this$0:Lcom/arlib/floatingsearchview/util/MenuPopupHelper;

    iget-boolean v1, v1, Lcom/arlib/floatingsearchview/util/MenuPopupHelper;->mForceShowIcon:Z

    if-eqz v1, :cond_1

    .line 346
    move-object v1, p2

    check-cast v1, Landroidx/appcompat/view/menu/ListMenuItemView;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroidx/appcompat/view/menu/ListMenuItemView;->setForceShowIcon(Z)V

    .line 348
    :cond_1
    invoke-virtual {p0, p1}, Lcom/arlib/floatingsearchview/util/MenuPopupHelper$MenuAdapter;->getItem(I)Landroidx/appcompat/view/menu/MenuItemImpl;

    move-result-object p1

    invoke-interface {p3, p1, v0}, Landroidx/appcompat/view/menu/MenuView$ItemView;->initialize(Landroidx/appcompat/view/menu/MenuItemImpl;I)V

    return-object p2
.end method

.method public notifyDataSetChanged()V
    .locals 0

    .line 368
    invoke-virtual {p0}, Lcom/arlib/floatingsearchview/util/MenuPopupHelper$MenuAdapter;->findExpandedIndex()V

    .line 369
    invoke-super {p0}, Landroid/widget/BaseAdapter;->notifyDataSetChanged()V

    return-void
.end method
