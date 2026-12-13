.class public Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;
.super Landroid/widget/PopupWindow;
.source "RxPopupSingleView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView$OnItemOnClickListener;
    }
.end annotation


# instance fields
.field protected final LIST_PADDING:I

.field private colorItemText:I

.field private mActionItems:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/tamsiree/rxkit/model/ActionItem;",
            ">;"
        }
    .end annotation
.end field

.field private mContext:Landroid/content/Context;

.field private mIsDirty:Z

.field private mItemOnClickListener:Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView$OnItemOnClickListener;

.field private mListView:Landroid/widget/ListView;

.field private final mLocation:[I

.field private mRect:Landroid/graphics/Rect;

.field private mScreenHeight:I

.field private mScreenWidth:I

.field private popupGravity:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, -0x2

    .line 59
    invoke-direct {p0, p1, v0, v0}, Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;-><init>(Landroid/content/Context;II)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;II)V
    .locals 2

    .line 62
    invoke-direct {p0}, Landroid/widget/PopupWindow;-><init>()V

    const/16 v0, 0xa

    .line 32
    iput v0, p0, Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;->LIST_PADDING:I

    const/4 v0, 0x2

    .line 34
    new-array v0, v0, [I

    iput-object v0, p0, Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;->mLocation:[I

    .line 37
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;->mRect:Landroid/graphics/Rect;

    const/4 v0, 0x0

    .line 45
    iput v0, p0, Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;->popupGravity:I

    .line 54
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;->mActionItems:Ljava/util/ArrayList;

    .line 55
    iput v0, p0, Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;->colorItemText:I

    .line 63
    iput-object p1, p0, Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;->mContext:Landroid/content/Context;

    const/4 p1, 0x1

    .line 66
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;->setFocusable(Z)V

    .line 68
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;->setTouchable(Z)V

    .line 70
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;->setOutsideTouchable(Z)V

    .line 73
    iget-object p1, p0, Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;->mContext:Landroid/content/Context;

    invoke-static {p1}, Lcom/tamsiree/rxkit/RxDeviceTool;->getScreenWidth(Landroid/content/Context;)I

    move-result p1

    iput p1, p0, Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;->mScreenWidth:I

    .line 74
    iget-object p1, p0, Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;->mContext:Landroid/content/Context;

    invoke-static {p1}, Lcom/tamsiree/rxkit/RxDeviceTool;->getScreenHeight(Landroid/content/Context;)I

    move-result p1

    iput p1, p0, Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;->mScreenHeight:I

    .line 77
    invoke-virtual {p0, p2}, Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;->setWidth(I)V

    .line 78
    invoke-virtual {p0, p3}, Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;->setHeight(I)V

    .line 80
    new-instance p1, Landroid/graphics/drawable/BitmapDrawable;

    invoke-direct {p1}, Landroid/graphics/drawable/BitmapDrawable;-><init>()V

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 83
    iget-object p1, p0, Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;->mContext:Landroid/content/Context;

    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    sget p2, Lcom/tamsiree/rxui/R$layout;->popupwindow_layout:I

    const/4 p3, 0x0

    invoke-virtual {p1, p2, p3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;->setContentView(Landroid/view/View;)V

    .line 86
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;->initUI()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;III)V
    .locals 2

    .line 89
    invoke-direct {p0}, Landroid/widget/PopupWindow;-><init>()V

    const/16 v0, 0xa

    .line 32
    iput v0, p0, Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;->LIST_PADDING:I

    const/4 v0, 0x2

    .line 34
    new-array v0, v0, [I

    iput-object v0, p0, Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;->mLocation:[I

    .line 37
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;->mRect:Landroid/graphics/Rect;

    const/4 v0, 0x0

    .line 45
    iput v0, p0, Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;->popupGravity:I

    .line 54
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;->mActionItems:Ljava/util/ArrayList;

    .line 55
    iput v0, p0, Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;->colorItemText:I

    .line 90
    iput-object p1, p0, Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;->mContext:Landroid/content/Context;

    const/4 p1, 0x1

    .line 93
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;->setFocusable(Z)V

    .line 95
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;->setTouchable(Z)V

    .line 97
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;->setOutsideTouchable(Z)V

    .line 100
    iget-object p1, p0, Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;->mContext:Landroid/content/Context;

    invoke-static {p1}, Lcom/tamsiree/rxkit/RxDeviceTool;->getScreenWidth(Landroid/content/Context;)I

    move-result p1

    iput p1, p0, Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;->mScreenWidth:I

    .line 101
    iget-object p1, p0, Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;->mContext:Landroid/content/Context;

    invoke-static {p1}, Lcom/tamsiree/rxkit/RxDeviceTool;->getScreenHeight(Landroid/content/Context;)I

    move-result p1

    iput p1, p0, Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;->mScreenHeight:I

    .line 104
    invoke-virtual {p0, p2}, Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;->setWidth(I)V

    .line 105
    invoke-virtual {p0, p3}, Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;->setHeight(I)V

    .line 107
    new-instance p1, Landroid/graphics/drawable/BitmapDrawable;

    invoke-direct {p1}, Landroid/graphics/drawable/BitmapDrawable;-><init>()V

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 110
    iget-object p1, p0, Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;->mContext:Landroid/content/Context;

    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p1, p4, p2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;->setContentView(Landroid/view/View;)V

    .line 113
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;->initUI()V

    return-void
.end method

.method static synthetic access$000(Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;)Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView$OnItemOnClickListener;
    .locals 0

    .line 30
    iget-object p0, p0, Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;->mItemOnClickListener:Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView$OnItemOnClickListener;

    return-object p0
.end method

.method static synthetic access$100(Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;)Ljava/util/ArrayList;
    .locals 0

    .line 30
    iget-object p0, p0, Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;->mActionItems:Ljava/util/ArrayList;

    return-object p0
.end method

.method static synthetic access$200(Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;)Landroid/content/Context;
    .locals 0

    .line 30
    iget-object p0, p0, Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$300(Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;)I
    .locals 0

    .line 30
    iget p0, p0, Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;->colorItemText:I

    return p0
.end method

.method static synthetic access$302(Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;I)I
    .locals 0

    .line 30
    iput p1, p0, Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;->colorItemText:I

    return p1
.end method

.method private initUI()V
    .locals 2

    .line 120
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;->getContentView()Landroid/view/View;

    move-result-object v0

    sget v1, Lcom/tamsiree/rxui/R$id;->title_list:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    iput-object v0, p0, Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;->mListView:Landroid/widget/ListView;

    .line 122
    new-instance v1, Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView$1;

    invoke-direct {v1, p0}, Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView$1;-><init>(Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    return-void
.end method

.method private populateActions()V
    .locals 2

    const/4 v0, 0x0

    .line 185
    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;->mIsDirty:Z

    .line 188
    iget-object v0, p0, Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;->mListView:Landroid/widget/ListView;

    new-instance v1, Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView$2;

    invoke-direct {v1, p0}, Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView$2;-><init>(Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    return-void
.end method


# virtual methods
.method public addAction(Lcom/tamsiree/rxkit/model/ActionItem;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 246
    iget-object v0, p0, Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;->mActionItems:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 p1, 0x1

    .line 247
    iput-boolean p1, p0, Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;->mIsDirty:Z

    :cond_0
    return-void
.end method

.method public cleanAction()V
    .locals 1

    .line 255
    iget-object v0, p0, Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;->mActionItems:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 256
    iget-object v0, p0, Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;->mActionItems:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    const/4 v0, 0x1

    .line 257
    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;->mIsDirty:Z

    :cond_0
    return-void
.end method

.method public getAction(I)Lcom/tamsiree/rxkit/model/ActionItem;
    .locals 1

    if-ltz p1, :cond_1

    .line 265
    iget-object v0, p0, Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;->mActionItems:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-le p1, v0, :cond_0

    goto :goto_0

    .line 268
    :cond_0
    iget-object v0, p0, Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;->mActionItems:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/tamsiree/rxkit/model/ActionItem;

    return-object p1

    :cond_1
    :goto_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public setColorItemText(I)V
    .locals 0

    .line 178
    iput p1, p0, Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;->colorItemText:I

    return-void
.end method

.method public setItemOnClickListener(Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView$OnItemOnClickListener;)V
    .locals 0

    .line 276
    iput-object p1, p0, Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;->mItemOnClickListener:Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView$OnItemOnClickListener;

    return-void
.end method

.method public show(Landroid/view/View;)V
    .locals 6

    .line 142
    iget-object v0, p0, Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;->mLocation:[I

    invoke-virtual {p1, v0}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 145
    iget-object v0, p0, Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;->mRect:Landroid/graphics/Rect;

    iget-object v1, p0, Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;->mLocation:[I

    const/4 v2, 0x0

    aget v2, v1, v2

    const/4 v3, 0x1

    aget v1, v1, v3

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v4

    add-int/2addr v4, v2

    iget-object v5, p0, Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;->mLocation:[I

    aget v3, v5, v3

    .line 146
    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v5

    add-int/2addr v3, v5

    .line 145
    invoke-virtual {v0, v2, v1, v4, v3}, Landroid/graphics/Rect;->set(IIII)V

    .line 149
    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;->mIsDirty:Z

    if-eqz v0, :cond_0

    .line 150
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;->populateActions()V

    .line 154
    :cond_0
    iget v0, p0, Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;->popupGravity:I

    iget v1, p0, Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;->mScreenWidth:I

    add-int/lit8 v1, v1, -0xa

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;->getWidth()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    sub-int/2addr v1, v2

    iget-object v2, p0, Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;->mRect:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->bottom:I

    const/high16 v3, 0x40f00000    # 7.5f

    invoke-static {v3}, Lcom/tamsiree/rxkit/RxImageTool;->dp2px(F)I

    move-result v3

    add-int/2addr v2, v3

    invoke-virtual {p0, p1, v0, v1, v2}, Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;->showAtLocation(Landroid/view/View;III)V

    return-void
.end method

.method public show(Landroid/view/View;I)V
    .locals 7

    .line 162
    iget-object v0, p0, Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;->mLocation:[I

    invoke-virtual {p1, v0}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 165
    iget-object v0, p0, Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;->mRect:Landroid/graphics/Rect;

    iget-object v1, p0, Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;->mLocation:[I

    const/4 v2, 0x0

    aget v3, v1, v2

    const/4 v4, 0x1

    aget v1, v1, v4

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v5

    add-int/2addr v5, v3

    iget-object v6, p0, Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;->mLocation:[I

    aget v4, v6, v4

    .line 166
    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v6

    add-int/2addr v4, v6

    .line 165
    invoke-virtual {v0, v3, v1, v5, v4}, Landroid/graphics/Rect;->set(IIII)V

    .line 169
    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;->mIsDirty:Z

    if-eqz v0, :cond_0

    .line 170
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;->populateActions()V

    .line 174
    :cond_0
    iget v0, p0, Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;->popupGravity:I

    iget-object v1, p0, Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;->mLocation:[I

    aget v1, v1, v2

    iget-object v2, p0, Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;->mRect:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->bottom:I

    add-int/2addr v2, p2

    invoke-virtual {p0, p1, v0, v1, v2}, Lcom/tamsiree/rxui/view/popupwindows/RxPopupSingleView;->showAtLocation(Landroid/view/View;III)V

    return-void
.end method
