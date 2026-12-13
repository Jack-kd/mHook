.class public Lcom/tamsiree/rxui/view/RxTextViewVerticalMore;
.super Landroid/widget/ViewFlipper;
.source "RxTextViewVerticalMore.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tamsiree/rxui/view/RxTextViewVerticalMore$OnItemClickListener;
    }
.end annotation


# instance fields
.field private animDuration:I

.field private interval:I

.field private isSetAnimDuration:Z

.field private mContext:Landroid/content/Context;

.field private onItemClickListener:Lcom/tamsiree/rxui/view/RxTextViewVerticalMore$OnItemClickListener;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 2

    .line 31
    invoke-direct {p0, p1, p2}, Landroid/widget/ViewFlipper;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 v0, 0x0

    .line 23
    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/RxTextViewVerticalMore;->isSetAnimDuration:Z

    const/16 v1, 0x1388

    .line 24
    iput v1, p0, Lcom/tamsiree/rxui/view/RxTextViewVerticalMore;->interval:I

    const/16 v1, 0x1f4

    .line 28
    iput v1, p0, Lcom/tamsiree/rxui/view/RxTextViewVerticalMore;->animDuration:I

    .line 32
    invoke-direct {p0, p1, p2, v0}, Lcom/tamsiree/rxui/view/RxTextViewVerticalMore;->init(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method static synthetic access$000(Lcom/tamsiree/rxui/view/RxTextViewVerticalMore;)Lcom/tamsiree/rxui/view/RxTextViewVerticalMore$OnItemClickListener;
    .locals 0

    .line 20
    iget-object p0, p0, Lcom/tamsiree/rxui/view/RxTextViewVerticalMore;->onItemClickListener:Lcom/tamsiree/rxui/view/RxTextViewVerticalMore$OnItemClickListener;

    return-object p0
.end method

.method private init(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 36
    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxTextViewVerticalMore;->mContext:Landroid/content/Context;

    .line 37
    iget p1, p0, Lcom/tamsiree/rxui/view/RxTextViewVerticalMore;->interval:I

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/RxTextViewVerticalMore;->setFlipInterval(I)V

    .line 38
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxTextViewVerticalMore;->mContext:Landroid/content/Context;

    sget p2, Lcom/tamsiree/rxui/R$anim;->anim_marquee_in:I

    invoke-static {p1, p2}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object p1

    .line 39
    iget-boolean p2, p0, Lcom/tamsiree/rxui/view/RxTextViewVerticalMore;->isSetAnimDuration:Z

    if-eqz p2, :cond_0

    .line 40
    iget p2, p0, Lcom/tamsiree/rxui/view/RxTextViewVerticalMore;->animDuration:I

    int-to-long p2, p2

    invoke-virtual {p1, p2, p3}, Landroid/view/animation/Animation;->setDuration(J)V

    .line 42
    :cond_0
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/RxTextViewVerticalMore;->setInAnimation(Landroid/view/animation/Animation;)V

    .line 43
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxTextViewVerticalMore;->mContext:Landroid/content/Context;

    sget p2, Lcom/tamsiree/rxui/R$anim;->anim_marquee_out:I

    invoke-static {p1, p2}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object p1

    .line 44
    iget-boolean p2, p0, Lcom/tamsiree/rxui/view/RxTextViewVerticalMore;->isSetAnimDuration:Z

    if-eqz p2, :cond_1

    .line 45
    iget p2, p0, Lcom/tamsiree/rxui/view/RxTextViewVerticalMore;->animDuration:I

    int-to-long p2, p2

    invoke-virtual {p1, p2, p3}, Landroid/view/animation/Animation;->setDuration(J)V

    .line 47
    :cond_1
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/RxTextViewVerticalMore;->setOutAnimation(Landroid/view/animation/Animation;)V

    return-void
.end method


# virtual methods
.method public setOnItemClickListener(Lcom/tamsiree/rxui/view/RxTextViewVerticalMore$OnItemClickListener;)V
    .locals 0

    .line 88
    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxTextViewVerticalMore;->onItemClickListener:Lcom/tamsiree/rxui/view/RxTextViewVerticalMore$OnItemClickListener;

    return-void
.end method

.method public setViews(Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_2

    .line 57
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 60
    :cond_0
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxTextViewVerticalMore;->removeAllViews()V

    const/4 v0, 0x0

    .line 61
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 64
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    new-instance v2, Lcom/tamsiree/rxui/view/RxTextViewVerticalMore$1;

    invoke-direct {v2, p0, v0, p1}, Lcom/tamsiree/rxui/view/RxTextViewVerticalMore$1;-><init>(Lcom/tamsiree/rxui/view/RxTextViewVerticalMore;ILjava/util/List;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 72
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    invoke-virtual {p0, v1}, Lcom/tamsiree/rxui/view/RxTextViewVerticalMore;->addView(Landroid/view/View;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 74
    :cond_1
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxTextViewVerticalMore;->startFlipping()V

    :cond_2
    :goto_1
    return-void
.end method
