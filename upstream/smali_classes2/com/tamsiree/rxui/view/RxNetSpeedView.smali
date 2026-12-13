.class public Lcom/tamsiree/rxui/view/RxNetSpeedView;
.super Landroid/widget/FrameLayout;
.source "RxNetSpeedView.java"


# instance fields
.field private exitTime:J

.field private handler:Landroid/os/Handler;

.field private isMulti:Z

.field private mTextColor:I

.field private mTextSize:I

.field private mobileRecvSum:J

.field private mobileRx:Landroid/widget/TextView;

.field private mobileSendSum:J

.field private mobileTx:Landroid/widget/TextView;

.field private rlLayoutBig:Landroid/widget/RelativeLayout;

.field private rxtxTotal:J

.field private showFloatFormat:Ljava/text/DecimalFormat;

.field private task:Ljava/lang/Runnable;

.field private timeInterval:J

.field timeSpan:D

.field private tvMobileRx:Landroid/widget/TextView;

.field private tvMobileTx:Landroid/widget/TextView;

.field private tvSum:Landroid/widget/TextView;

.field private tvWlanRx:Landroid/widget/TextView;

.field private tvWlanTx:Landroid/widget/TextView;

.field private wlanRecvSum:J

.field private wlanRx:Landroid/widget/TextView;

.field private wlanSendSum:J

.field private wlanTx:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 134
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const-wide v0, 0x409f400000000000L    # 2000.0

    .line 37
    iput-wide v0, p0, Lcom/tamsiree/rxui/view/RxNetSpeedView;->timeSpan:D

    const-wide/16 v0, 0x0

    .line 38
    iput-wide v0, p0, Lcom/tamsiree/rxui/view/RxNetSpeedView;->rxtxTotal:J

    .line 39
    iput-wide v0, p0, Lcom/tamsiree/rxui/view/RxNetSpeedView;->mobileRecvSum:J

    .line 40
    iput-wide v0, p0, Lcom/tamsiree/rxui/view/RxNetSpeedView;->mobileSendSum:J

    .line 41
    iput-wide v0, p0, Lcom/tamsiree/rxui/view/RxNetSpeedView;->wlanRecvSum:J

    .line 42
    iput-wide v0, p0, Lcom/tamsiree/rxui/view/RxNetSpeedView;->wlanSendSum:J

    .line 43
    iput-wide v0, p0, Lcom/tamsiree/rxui/view/RxNetSpeedView;->exitTime:J

    const/4 p1, 0x0

    .line 49
    iput-boolean p1, p0, Lcom/tamsiree/rxui/view/RxNetSpeedView;->isMulti:Z

    .line 51
    new-instance p1, Ljava/text/DecimalFormat;

    const-string v0, "0.00"

    invoke-direct {p1, v0}, Ljava/text/DecimalFormat;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxNetSpeedView;->showFloatFormat:Ljava/text/DecimalFormat;

    const-wide/16 v0, 0x1f4

    .line 53
    iput-wide v0, p0, Lcom/tamsiree/rxui/view/RxNetSpeedView;->timeInterval:J

    .line 193
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxNetSpeedView;->handler:Landroid/os/Handler;

    .line 195
    new-instance p1, Lcom/tamsiree/rxui/view/RxNetSpeedView$1;

    invoke-direct {p1, p0}, Lcom/tamsiree/rxui/view/RxNetSpeedView$1;-><init>(Lcom/tamsiree/rxui/view/RxNetSpeedView;)V

    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxNetSpeedView;->task:Ljava/lang/Runnable;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 2

    .line 60
    invoke-direct {p0, p1, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const-wide v0, 0x409f400000000000L    # 2000.0

    .line 37
    iput-wide v0, p0, Lcom/tamsiree/rxui/view/RxNetSpeedView;->timeSpan:D

    const-wide/16 v0, 0x0

    .line 38
    iput-wide v0, p0, Lcom/tamsiree/rxui/view/RxNetSpeedView;->rxtxTotal:J

    .line 39
    iput-wide v0, p0, Lcom/tamsiree/rxui/view/RxNetSpeedView;->mobileRecvSum:J

    .line 40
    iput-wide v0, p0, Lcom/tamsiree/rxui/view/RxNetSpeedView;->mobileSendSum:J

    .line 41
    iput-wide v0, p0, Lcom/tamsiree/rxui/view/RxNetSpeedView;->wlanRecvSum:J

    .line 42
    iput-wide v0, p0, Lcom/tamsiree/rxui/view/RxNetSpeedView;->wlanSendSum:J

    .line 43
    iput-wide v0, p0, Lcom/tamsiree/rxui/view/RxNetSpeedView;->exitTime:J

    const/4 v0, 0x0

    .line 49
    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/RxNetSpeedView;->isMulti:Z

    .line 51
    new-instance v0, Ljava/text/DecimalFormat;

    const-string v1, "0.00"

    invoke-direct {v0, v1}, Ljava/text/DecimalFormat;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/RxNetSpeedView;->showFloatFormat:Ljava/text/DecimalFormat;

    const-wide/16 v0, 0x1f4

    .line 53
    iput-wide v0, p0, Lcom/tamsiree/rxui/view/RxNetSpeedView;->timeInterval:J

    .line 193
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/RxNetSpeedView;->handler:Landroid/os/Handler;

    .line 195
    new-instance v0, Lcom/tamsiree/rxui/view/RxNetSpeedView$1;

    invoke-direct {v0, p0}, Lcom/tamsiree/rxui/view/RxNetSpeedView$1;-><init>(Lcom/tamsiree/rxui/view/RxNetSpeedView;)V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/RxNetSpeedView;->task:Ljava/lang/Runnable;

    .line 61
    invoke-direct {p0, p1, p2}, Lcom/tamsiree/rxui/view/RxNetSpeedView;->initView(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 56
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const-wide p1, 0x409f400000000000L    # 2000.0

    .line 37
    iput-wide p1, p0, Lcom/tamsiree/rxui/view/RxNetSpeedView;->timeSpan:D

    const-wide/16 p1, 0x0

    .line 38
    iput-wide p1, p0, Lcom/tamsiree/rxui/view/RxNetSpeedView;->rxtxTotal:J

    .line 39
    iput-wide p1, p0, Lcom/tamsiree/rxui/view/RxNetSpeedView;->mobileRecvSum:J

    .line 40
    iput-wide p1, p0, Lcom/tamsiree/rxui/view/RxNetSpeedView;->mobileSendSum:J

    .line 41
    iput-wide p1, p0, Lcom/tamsiree/rxui/view/RxNetSpeedView;->wlanRecvSum:J

    .line 42
    iput-wide p1, p0, Lcom/tamsiree/rxui/view/RxNetSpeedView;->wlanSendSum:J

    .line 43
    iput-wide p1, p0, Lcom/tamsiree/rxui/view/RxNetSpeedView;->exitTime:J

    const/4 p1, 0x0

    .line 49
    iput-boolean p1, p0, Lcom/tamsiree/rxui/view/RxNetSpeedView;->isMulti:Z

    .line 51
    new-instance p1, Ljava/text/DecimalFormat;

    const-string p2, "0.00"

    invoke-direct {p1, p2}, Ljava/text/DecimalFormat;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxNetSpeedView;->showFloatFormat:Ljava/text/DecimalFormat;

    const-wide/16 p1, 0x1f4

    .line 53
    iput-wide p1, p0, Lcom/tamsiree/rxui/view/RxNetSpeedView;->timeInterval:J

    .line 193
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxNetSpeedView;->handler:Landroid/os/Handler;

    .line 195
    new-instance p1, Lcom/tamsiree/rxui/view/RxNetSpeedView$1;

    invoke-direct {p1, p0}, Lcom/tamsiree/rxui/view/RxNetSpeedView$1;-><init>(Lcom/tamsiree/rxui/view/RxNetSpeedView;)V

    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxNetSpeedView;->task:Ljava/lang/Runnable;

    return-void
.end method

.method static synthetic access$000(Lcom/tamsiree/rxui/view/RxNetSpeedView;)J
    .locals 2

    .line 23
    iget-wide v0, p0, Lcom/tamsiree/rxui/view/RxNetSpeedView;->timeInterval:J

    return-wide v0
.end method

.method static synthetic access$100(Lcom/tamsiree/rxui/view/RxNetSpeedView;)Landroid/os/Handler;
    .locals 0

    .line 23
    iget-object p0, p0, Lcom/tamsiree/rxui/view/RxNetSpeedView;->handler:Landroid/os/Handler;

    return-object p0
.end method

.method private initView(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 2

    .line 65
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    sget v0, Lcom/tamsiree/rxui/R$layout;->rx_netspeed_view:I

    invoke-virtual {p1, v0, p0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    .line 66
    sget p1, Lcom/tamsiree/rxui/R$id;->rlLayoutBig:I

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/RxNetSpeedView;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/RelativeLayout;

    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxNetSpeedView;->rlLayoutBig:Landroid/widget/RelativeLayout;

    .line 67
    sget p1, Lcom/tamsiree/rxui/R$id;->tvMobileTx:I

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/RxNetSpeedView;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxNetSpeedView;->tvMobileTx:Landroid/widget/TextView;

    .line 68
    sget p1, Lcom/tamsiree/rxui/R$id;->tvMobileRx:I

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/RxNetSpeedView;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxNetSpeedView;->tvMobileRx:Landroid/widget/TextView;

    .line 69
    sget p1, Lcom/tamsiree/rxui/R$id;->tvWlanTx:I

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/RxNetSpeedView;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxNetSpeedView;->tvWlanTx:Landroid/widget/TextView;

    .line 70
    sget p1, Lcom/tamsiree/rxui/R$id;->tvWlanRx:I

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/RxNetSpeedView;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxNetSpeedView;->tvWlanRx:Landroid/widget/TextView;

    .line 71
    sget p1, Lcom/tamsiree/rxui/R$id;->tvSum:I

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/RxNetSpeedView;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxNetSpeedView;->tvSum:Landroid/widget/TextView;

    .line 73
    sget p1, Lcom/tamsiree/rxui/R$id;->MobileTx:I

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/RxNetSpeedView;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxNetSpeedView;->mobileTx:Landroid/widget/TextView;

    .line 74
    sget p1, Lcom/tamsiree/rxui/R$id;->MobileRx:I

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/RxNetSpeedView;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxNetSpeedView;->mobileRx:Landroid/widget/TextView;

    .line 75
    sget p1, Lcom/tamsiree/rxui/R$id;->WlanTx:I

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/RxNetSpeedView;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxNetSpeedView;->wlanTx:Landroid/widget/TextView;

    .line 76
    sget p1, Lcom/tamsiree/rxui/R$id;->WlanRx:I

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/RxNetSpeedView;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxNetSpeedView;->wlanRx:Landroid/widget/TextView;

    .line 79
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxNetSpeedView;->getContext()Landroid/content/Context;

    move-result-object p1

    sget-object v0, Lcom/tamsiree/rxui/R$styleable;->RxNetSpeedView:[I

    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 83
    :try_start_0
    sget p2, Lcom/tamsiree/rxui/R$styleable;->RxNetSpeedView_RxTextColor:I

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxNetSpeedView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/tamsiree/rxui/R$color;->white:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/RxNetSpeedView;->mTextColor:I

    .line 85
    sget p2, Lcom/tamsiree/rxui/R$styleable;->RxNetSpeedView_RxTextSize:I

    const/16 v0, 0xc

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/RxNetSpeedView;->mTextSize:I

    .line 86
    sget p2, Lcom/tamsiree/rxui/R$styleable;->RxNetSpeedView_isMulti:I

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p2

    iput-boolean p2, p0, Lcom/tamsiree/rxui/view/RxNetSpeedView;->isMulti:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 89
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 92
    iget p1, p0, Lcom/tamsiree/rxui/view/RxNetSpeedView;->mTextColor:I

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/RxNetSpeedView;->setTextColor(I)V

    .line 94
    iget p1, p0, Lcom/tamsiree/rxui/view/RxNetSpeedView;->mTextSize:I

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/RxNetSpeedView;->setTextSize(I)V

    .line 96
    iget-boolean p1, p0, Lcom/tamsiree/rxui/view/RxNetSpeedView;->isMulti:Z

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/RxNetSpeedView;->setMulti(Z)V

    .line 99
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxNetSpeedView;->handler:Landroid/os/Handler;

    iget-object p2, p0, Lcom/tamsiree/rxui/view/RxNetSpeedView;->task:Ljava/lang/Runnable;

    iget-wide v0, p0, Lcom/tamsiree/rxui/view/RxNetSpeedView;->timeInterval:J

    invoke-virtual {p1, p2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :catchall_0
    move-exception p2

    .line 89
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 90
    throw p2
.end method

.method private showSpeed(D)Ljava/lang/String;
    .locals 4

    const-wide/high16 v0, 0x4130000000000000L    # 1048576.0

    cmpl-double v2, p1, v0

    if-ltz v2, :cond_0

    .line 186
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/tamsiree/rxui/view/RxNetSpeedView;->showFloatFormat:Ljava/text/DecimalFormat;

    div-double/2addr p1, v0

    invoke-virtual {v3, p1, p2}, Ljava/text/DecimalFormat;->format(D)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "MB/s"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 188
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxNetSpeedView;->showFloatFormat:Ljava/text/DecimalFormat;

    const-wide/high16 v2, 0x4090000000000000L    # 1024.0

    div-double/2addr p1, v2

    invoke-virtual {v1, p1, p2}, Ljava/text/DecimalFormat;->format(D)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "KB/s"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method public getTimeInterval()J
    .locals 2

    .line 221
    iget-wide v0, p0, Lcom/tamsiree/rxui/view/RxNetSpeedView;->timeInterval:J

    return-wide v0
.end method

.method public isMulti()Z
    .locals 1

    .line 206
    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/RxNetSpeedView;->isMulti:Z

    return v0
.end method

.method protected onDetachedFromWindow()V
    .locals 2

    .line 230
    invoke-super {p0}, Landroid/widget/FrameLayout;->onDetachedFromWindow()V

    .line 231
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxNetSpeedView;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxNetSpeedView;->task:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
.end method

.method public setMulti(Z)V
    .locals 2

    .line 210
    iput-boolean p1, p0, Lcom/tamsiree/rxui/view/RxNetSpeedView;->isMulti:Z

    const/16 v0, 0x8

    const/4 v1, 0x0

    if-eqz p1, :cond_0

    .line 212
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxNetSpeedView;->tvSum:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 213
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxNetSpeedView;->rlLayoutBig:Landroid/widget/RelativeLayout;

    invoke-virtual {p1, v1}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    return-void

    .line 215
    :cond_0
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxNetSpeedView;->tvSum:Landroid/widget/TextView;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 216
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxNetSpeedView;->rlLayoutBig:Landroid/widget/RelativeLayout;

    invoke-virtual {p1, v0}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    return-void
.end method

.method public setTextColor(I)V
    .locals 1

    if-eqz p1, :cond_0

    .line 120
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxNetSpeedView;->tvMobileTx:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 121
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxNetSpeedView;->tvMobileRx:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 122
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxNetSpeedView;->tvWlanTx:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 123
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxNetSpeedView;->tvWlanRx:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 124
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxNetSpeedView;->tvSum:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 126
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxNetSpeedView;->mobileTx:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 127
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxNetSpeedView;->mobileRx:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 128
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxNetSpeedView;->wlanTx:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 129
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxNetSpeedView;->wlanRx:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    :cond_0
    return-void
.end method

.method public setTextSize(I)V
    .locals 1

    if-eqz p1, :cond_0

    .line 104
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxNetSpeedView;->tvMobileTx:Landroid/widget/TextView;

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 105
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxNetSpeedView;->tvMobileRx:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 106
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxNetSpeedView;->tvWlanTx:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 107
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxNetSpeedView;->tvWlanRx:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 108
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxNetSpeedView;->tvSum:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 110
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxNetSpeedView;->mobileTx:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 111
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxNetSpeedView;->mobileRx:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 112
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxNetSpeedView;->wlanTx:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 113
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxNetSpeedView;->wlanRx:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    :cond_0
    return-void
.end method

.method public setTimeInterval(J)V
    .locals 0

    .line 225
    iput-wide p1, p0, Lcom/tamsiree/rxui/view/RxNetSpeedView;->timeInterval:J

    return-void
.end method

.method public updateViewData()V
    .locals 25

    move-object/from16 v0, p0

    .line 139
    invoke-static {}, Landroid/net/TrafficStats;->getTotalRxBytes()J

    move-result-wide v1

    .line 140
    invoke-static {}, Landroid/net/TrafficStats;->getTotalTxBytes()J

    move-result-wide v3

    add-long/2addr v1, v3

    .line 141
    iget-wide v3, v0, Lcom/tamsiree/rxui/view/RxNetSpeedView;->rxtxTotal:J

    sub-long v3, v1, v3

    const-wide/16 v5, 0x3e8

    mul-long/2addr v3, v5

    long-to-double v3, v3

    .line 142
    iget-wide v7, v0, Lcom/tamsiree/rxui/view/RxNetSpeedView;->timeSpan:D

    div-double/2addr v3, v7

    .line 143
    iput-wide v1, v0, Lcom/tamsiree/rxui/view/RxNetSpeedView;->rxtxTotal:J

    .line 144
    invoke-static {}, Landroid/net/TrafficStats;->getMobileRxBytes()J

    move-result-wide v1

    .line 145
    invoke-static {}, Landroid/net/TrafficStats;->getMobileTxBytes()J

    move-result-wide v7

    .line 146
    invoke-static {}, Landroid/net/TrafficStats;->getTotalRxBytes()J

    move-result-wide v9

    sub-long/2addr v9, v1

    .line 147
    invoke-static {}, Landroid/net/TrafficStats;->getTotalTxBytes()J

    move-result-wide v11

    sub-long/2addr v11, v7

    .line 148
    iget-wide v13, v0, Lcom/tamsiree/rxui/view/RxNetSpeedView;->mobileRecvSum:J

    sub-long v13, v1, v13

    move-wide v15, v5

    .line 149
    iget-wide v5, v0, Lcom/tamsiree/rxui/view/RxNetSpeedView;->mobileSendSum:J

    sub-long v5, v7, v5

    move-wide/from16 v17, v5

    .line 150
    iget-wide v5, v0, Lcom/tamsiree/rxui/view/RxNetSpeedView;->wlanRecvSum:J

    sub-long v5, v9, v5

    move-wide/from16 v19, v5

    .line 151
    iget-wide v5, v0, Lcom/tamsiree/rxui/view/RxNetSpeedView;->wlanSendSum:J

    sub-long v5, v11, v5

    mul-long/2addr v13, v15

    long-to-double v13, v13

    move-wide/from16 v21, v5

    .line 152
    iget-wide v5, v0, Lcom/tamsiree/rxui/view/RxNetSpeedView;->timeSpan:D

    div-double/2addr v13, v5

    move-wide/from16 v23, v5

    mul-long v5, v17, v15

    long-to-double v5, v5

    div-double v5, v5, v23

    move-wide/from16 v17, v3

    mul-long v3, v19, v15

    long-to-double v3, v3

    div-double v3, v3, v23

    move-wide/from16 v19, v3

    mul-long v3, v21, v15

    long-to-double v3, v3

    div-double v3, v3, v23

    .line 156
    iput-wide v1, v0, Lcom/tamsiree/rxui/view/RxNetSpeedView;->mobileRecvSum:J

    .line 157
    iput-wide v7, v0, Lcom/tamsiree/rxui/view/RxNetSpeedView;->mobileSendSum:J

    .line 158
    iput-wide v9, v0, Lcom/tamsiree/rxui/view/RxNetSpeedView;->wlanRecvSum:J

    .line 159
    iput-wide v11, v0, Lcom/tamsiree/rxui/view/RxNetSpeedView;->wlanSendSum:J

    .line 161
    iget-boolean v1, v0, Lcom/tamsiree/rxui/view/RxNetSpeedView;->isMulti:Z

    const-wide/16 v7, 0x0

    if-eqz v1, :cond_3

    cmpl-double v1, v13, v7

    if-ltz v1, :cond_0

    .line 163
    iget-object v1, v0, Lcom/tamsiree/rxui/view/RxNetSpeedView;->tvMobileRx:Landroid/widget/TextView;

    invoke-direct {v0, v13, v14}, Lcom/tamsiree/rxui/view/RxNetSpeedView;->showSpeed(D)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    cmpl-double v1, v5, v7

    if-ltz v1, :cond_1

    .line 166
    iget-object v1, v0, Lcom/tamsiree/rxui/view/RxNetSpeedView;->tvMobileTx:Landroid/widget/TextView;

    invoke-direct {v0, v5, v6}, Lcom/tamsiree/rxui/view/RxNetSpeedView;->showSpeed(D)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_1
    cmpl-double v1, v19, v7

    if-ltz v1, :cond_2

    .line 169
    iget-object v1, v0, Lcom/tamsiree/rxui/view/RxNetSpeedView;->tvWlanRx:Landroid/widget/TextView;

    move-wide/from16 v5, v19

    invoke-direct {v0, v5, v6}, Lcom/tamsiree/rxui/view/RxNetSpeedView;->showSpeed(D)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_2
    cmpl-double v1, v3, v7

    if-ltz v1, :cond_4

    .line 172
    iget-object v1, v0, Lcom/tamsiree/rxui/view/RxNetSpeedView;->tvWlanTx:Landroid/widget/TextView;

    invoke-direct {v0, v3, v4}, Lcom/tamsiree/rxui/view/RxNetSpeedView;->showSpeed(D)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    :cond_3
    cmpl-double v1, v17, v7

    if-ltz v1, :cond_4

    .line 177
    iget-object v1, v0, Lcom/tamsiree/rxui/view/RxNetSpeedView;->tvSum:Landroid/widget/TextView;

    move-wide/from16 v3, v17

    invoke-direct {v0, v3, v4}, Lcom/tamsiree/rxui/view/RxNetSpeedView;->showSpeed(D)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_4
    return-void
.end method
