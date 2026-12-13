.class public Lcom/tamsiree/rxui/view/RxAutoImageView;
.super Landroid/widget/FrameLayout;
.source "RxAutoImageView.java"


# instance fields
.field private mImageView:Landroid/widget/ImageView;

.field resId:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 27
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 31
    invoke-direct {p0, p1, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 33
    invoke-direct {p0, p1, p2}, Lcom/tamsiree/rxui/view/RxAutoImageView;->initView(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method static synthetic access$000(Lcom/tamsiree/rxui/view/RxAutoImageView;)Landroid/widget/ImageView;
    .locals 0

    .line 20
    iget-object p0, p0, Lcom/tamsiree/rxui/view/RxAutoImageView;->mImageView:Landroid/widget/ImageView;

    return-object p0
.end method

.method private initView(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 3

    .line 37
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Lcom/tamsiree/rxui/R$layout;->layout_auto_imageview:I

    invoke-virtual {v0, v1, p0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    .line 39
    sget v0, Lcom/tamsiree/rxui/R$id;->img_backgroud:I

    invoke-virtual {p0, v0}, Lcom/tamsiree/rxui/view/RxAutoImageView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/tamsiree/rxui/view/RxAutoImageView;->mImageView:Landroid/widget/ImageView;

    .line 42
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxAutoImageView;->getContext()Landroid/content/Context;

    move-result-object v0

    sget-object v1, Lcom/tamsiree/rxui/R$styleable;->RxAutoImageView:[I

    invoke-virtual {v0, p2, v1}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p2

    .line 46
    :try_start_0
    sget v0, Lcom/tamsiree/rxui/R$styleable;->RxAutoImageView_ImageSrc:I

    const/4 v1, 0x0

    invoke-virtual {p2, v0, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/RxAutoImageView;->resId:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 49
    invoke-virtual {p2}, Landroid/content/res/TypedArray;->recycle()V

    .line 52
    iget p2, p0, Lcom/tamsiree/rxui/view/RxAutoImageView;->resId:I

    if-eqz p2, :cond_0

    .line 53
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxAutoImageView;->mImageView:Landroid/widget/ImageView;

    invoke-virtual {v0, p2}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 56
    :cond_0
    new-instance p2, Landroid/os/Handler;

    invoke-direct {p2}, Landroid/os/Handler;-><init>()V

    new-instance v0, Lcom/tamsiree/rxui/view/RxAutoImageView$1;

    invoke-direct {v0, p0, p1}, Lcom/tamsiree/rxui/view/RxAutoImageView$1;-><init>(Lcom/tamsiree/rxui/view/RxAutoImageView;Landroid/content/Context;)V

    const-wide/16 v1, 0xc8

    invoke-virtual {p2, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :catchall_0
    move-exception p1

    .line 49
    invoke-virtual {p2}, Landroid/content/res/TypedArray;->recycle()V

    .line 50
    throw p1
.end method
