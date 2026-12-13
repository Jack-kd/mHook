.class public Lcom/tamsiree/rxui/view/popupwindows/RxPopupImply;
.super Landroid/widget/PopupWindow;
.source "RxPopupImply.java"


# instance fields
.field protected final LIST_PADDING:I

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

.field private mListView:Landroid/widget/ListView;

.field private final mLocation:[I

.field private mRect:Landroid/graphics/Rect;

.field private mScreenHeight:I

.field private mScreenWidth:I

.field private popupGravity:I

.field private tv_imply:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    const/4 v0, -0x2

    .line 52
    const-string v1, "\u4e00\u5c0f\u65f6\u540e\u70b9\u8fd9\u91cc\n\u6709\u60ca\u559c\u54e6~"

    invoke-direct {p0, p1, v0, v0, v1}, Lcom/tamsiree/rxui/view/popupwindows/RxPopupImply;-><init>(Landroid/content/Context;IILjava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;IILjava/lang/String;)V
    .locals 1

    .line 59
    invoke-direct {p0}, Landroid/widget/PopupWindow;-><init>()V

    const/16 v0, 0xa

    .line 28
    iput v0, p0, Lcom/tamsiree/rxui/view/popupwindows/RxPopupImply;->LIST_PADDING:I

    const/4 v0, 0x2

    .line 30
    new-array v0, v0, [I

    iput-object v0, p0, Lcom/tamsiree/rxui/view/popupwindows/RxPopupImply;->mLocation:[I

    .line 33
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/popupwindows/RxPopupImply;->mRect:Landroid/graphics/Rect;

    const/4 v0, 0x0

    .line 41
    iput v0, p0, Lcom/tamsiree/rxui/view/popupwindows/RxPopupImply;->popupGravity:I

    .line 47
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/popupwindows/RxPopupImply;->mActionItems:Ljava/util/ArrayList;

    .line 60
    iput-object p1, p0, Lcom/tamsiree/rxui/view/popupwindows/RxPopupImply;->mContext:Landroid/content/Context;

    const/4 p1, 0x1

    .line 63
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/popupwindows/RxPopupImply;->setFocusable(Z)V

    .line 65
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/popupwindows/RxPopupImply;->setTouchable(Z)V

    .line 67
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/popupwindows/RxPopupImply;->setOutsideTouchable(Z)V

    .line 70
    iget-object p1, p0, Lcom/tamsiree/rxui/view/popupwindows/RxPopupImply;->mContext:Landroid/content/Context;

    invoke-static {p1}, Lcom/tamsiree/rxkit/RxDeviceTool;->getScreenWidth(Landroid/content/Context;)I

    move-result p1

    iput p1, p0, Lcom/tamsiree/rxui/view/popupwindows/RxPopupImply;->mScreenWidth:I

    .line 71
    iget-object p1, p0, Lcom/tamsiree/rxui/view/popupwindows/RxPopupImply;->mContext:Landroid/content/Context;

    invoke-static {p1}, Lcom/tamsiree/rxkit/RxDeviceTool;->getScreenHeight(Landroid/content/Context;)I

    move-result p1

    iput p1, p0, Lcom/tamsiree/rxui/view/popupwindows/RxPopupImply;->mScreenHeight:I

    .line 74
    invoke-virtual {p0, p2}, Lcom/tamsiree/rxui/view/popupwindows/RxPopupImply;->setWidth(I)V

    .line 75
    invoke-virtual {p0, p3}, Lcom/tamsiree/rxui/view/popupwindows/RxPopupImply;->setHeight(I)V

    .line 77
    new-instance p1, Landroid/graphics/drawable/BitmapDrawable;

    invoke-direct {p1}, Landroid/graphics/drawable/BitmapDrawable;-><init>()V

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/popupwindows/RxPopupImply;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 80
    iget-object p1, p0, Lcom/tamsiree/rxui/view/popupwindows/RxPopupImply;->mContext:Landroid/content/Context;

    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    sget p2, Lcom/tamsiree/rxui/R$layout;->popup_imply:I

    const/4 p3, 0x0

    invoke-virtual {p1, p2, p3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/popupwindows/RxPopupImply;->setContentView(Landroid/view/View;)V

    .line 83
    invoke-direct {p0, p4}, Lcom/tamsiree/rxui/view/popupwindows/RxPopupImply;->initUI(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .locals 1

    const/4 v0, -0x2

    .line 57
    invoke-direct {p0, p1, v0, v0, p2}, Lcom/tamsiree/rxui/view/popupwindows/RxPopupImply;-><init>(Landroid/content/Context;IILjava/lang/String;)V

    return-void
.end method

.method private initUI(Ljava/lang/String;)V
    .locals 2

    .line 90
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/popupwindows/RxPopupImply;->getContentView()Landroid/view/View;

    move-result-object v0

    sget v1, Lcom/tamsiree/rxui/R$id;->tv_imply:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/tamsiree/rxui/view/popupwindows/RxPopupImply;->tv_imply:Landroid/widget/TextView;

    .line 91
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method


# virtual methods
.method public show(Landroid/view/View;)V
    .locals 6

    .line 107
    iget-object v0, p0, Lcom/tamsiree/rxui/view/popupwindows/RxPopupImply;->mLocation:[I

    invoke-virtual {p1, v0}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 109
    iget-object v0, p0, Lcom/tamsiree/rxui/view/popupwindows/RxPopupImply;->mRect:Landroid/graphics/Rect;

    iget-object v1, p0, Lcom/tamsiree/rxui/view/popupwindows/RxPopupImply;->mLocation:[I

    const/4 v2, 0x0

    aget v2, v1, v2

    const/4 v3, 0x1

    aget v1, v1, v3

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v4

    add-int/2addr v4, v2

    iget-object v5, p0, Lcom/tamsiree/rxui/view/popupwindows/RxPopupImply;->mLocation:[I

    aget v3, v5, v3

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v5

    add-int/2addr v3, v5

    invoke-virtual {v0, v2, v1, v4, v3}, Landroid/graphics/Rect;->set(IIII)V

    .line 112
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/popupwindows/RxPopupImply;->showAsDropDown(Landroid/view/View;)V

    return-void
.end method
