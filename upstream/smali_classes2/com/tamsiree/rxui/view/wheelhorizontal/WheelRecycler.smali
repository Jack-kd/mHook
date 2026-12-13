.class public Lcom/tamsiree/rxui/view/wheelhorizontal/WheelRecycler;
.super Ljava/lang/Object;
.source "WheelRecycler.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "com.tamsiree.rxui.view.wheelhorizontal.WheelRecycler"


# instance fields
.field private emptyItems:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private items:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private wheel:Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;)V
    .locals 0

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    iput-object p1, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelRecycler;->wheel:Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;

    return-void
.end method

.method private addView(Landroid/view/View;Ljava/util/List;)Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;)",
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation

    if-nez p2, :cond_0

    .line 103
    new-instance p2, Ljava/util/LinkedList;

    invoke-direct {p2}, Ljava/util/LinkedList;-><init>()V

    .line 106
    :cond_0
    invoke-interface {p2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p2
.end method

.method private getCachedView(Ljava/util/List;)Landroid/view/View;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;)",
            "Landroid/view/View;"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 138
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_0

    const/4 v0, 0x0

    .line 139
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    .line 140
    invoke-interface {p1, v0}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    return-object v1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method private recycleView(Landroid/view/View;I)V
    .locals 2

    .line 117
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelRecycler;->wheel:Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->getViewAdapter()Lcom/tamsiree/rxui/view/wheelhorizontal/WheelViewAdapter;

    move-result-object v0

    invoke-interface {v0}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelViewAdapter;->getItemsCount()I

    move-result v0

    if-ltz p2, :cond_0

    if-lt p2, v0, :cond_1

    .line 119
    :cond_0
    iget-object v1, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelRecycler;->wheel:Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;

    invoke-virtual {v1}, Lcom/tamsiree/rxui/view/wheelhorizontal/AbstractWheel;->isCyclic()Z

    move-result v1

    if-nez v1, :cond_1

    .line 121
    iget-object p2, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelRecycler;->emptyItems:Ljava/util/List;

    invoke-direct {p0, p1, p2}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelRecycler;->addView(Landroid/view/View;Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelRecycler;->emptyItems:Ljava/util/List;

    return-void

    :cond_1
    :goto_0
    if-gez p2, :cond_2

    add-int/2addr p2, v0

    goto :goto_0

    .line 126
    :cond_2
    rem-int/2addr p2, v0

    .line 127
    iget-object p2, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelRecycler;->items:Ljava/util/List;

    invoke-direct {p0, p1, p2}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelRecycler;->addView(Landroid/view/View;Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelRecycler;->items:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public clearAll()V
    .locals 1

    .line 86
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelRecycler;->items:Ljava/util/List;

    if-eqz v0, :cond_0

    .line 87
    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 89
    :cond_0
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelRecycler;->emptyItems:Ljava/util/List;

    if-eqz v0, :cond_1

    .line 90
    invoke-interface {v0}, Ljava/util/List;->clear()V

    :cond_1
    return-void
.end method

.method public getEmptyItem()Landroid/view/View;
    .locals 1

    .line 79
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelRecycler;->emptyItems:Ljava/util/List;

    invoke-direct {p0, v0}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelRecycler;->getCachedView(Ljava/util/List;)Landroid/view/View;

    move-result-object v0

    return-object v0
.end method

.method public getItem()Landroid/view/View;
    .locals 1

    .line 70
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelRecycler;->items:Ljava/util/List;

    invoke-direct {p0, v0}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelRecycler;->getCachedView(Ljava/util/List;)Landroid/view/View;

    move-result-object v0

    return-object v0
.end method

.method public recycleItems(Landroid/widget/LinearLayout;ILcom/tamsiree/rxui/view/wheelhorizontal/ItemsRange;)I
    .locals 3

    const/4 v0, 0x0

    move v1, v0

    move v0, p2

    .line 49
    :goto_0
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 50
    invoke-virtual {p3, v0}, Lcom/tamsiree/rxui/view/wheelhorizontal/ItemsRange;->contains(I)Z

    move-result v2

    if-nez v2, :cond_0

    .line 51
    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-direct {p0, v2, v0}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelRecycler;->recycleView(Landroid/view/View;I)V

    .line 52
    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->removeViewAt(I)V

    if-nez v1, :cond_1

    add-int/lit8 p2, p2, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    :cond_1
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    return p2
.end method
