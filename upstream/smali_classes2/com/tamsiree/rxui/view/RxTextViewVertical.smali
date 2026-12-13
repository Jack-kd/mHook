.class public Lcom/tamsiree/rxui/view/RxTextViewVertical;
.super Landroid/widget/TextSwitcher;
.source "RxTextViewVertical.java"

# interfaces
.implements Landroid/widget/ViewSwitcher$ViewFactory;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tamsiree/rxui/view/RxTextViewVertical$OnItemClickListener;
    }
.end annotation


# static fields
.field private static final FLAG_START_AUTO_SCROLL:I = 0x0

.field private static final FLAG_STOP_AUTO_SCROLL:I = 0x1


# instance fields
.field private currentId:I

.field private handler:Landroid/os/Handler;

.field private itemClickListener:Lcom/tamsiree/rxui/view/RxTextViewVertical$OnItemClickListener;

.field private mContext:Landroid/content/Context;

.field private mPadding:I

.field private mTextSize:F

.field private textColor:I

.field private textList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 38
    invoke-direct {p0, p1, v0}, Lcom/tamsiree/rxui/view/RxTextViewVertical;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 39
    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxTextViewVertical;->mContext:Landroid/content/Context;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 43
    invoke-direct {p0, p1, p2}, Landroid/widget/TextSwitcher;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/high16 p2, 0x41800000    # 16.0f

    .line 28
    iput p2, p0, Lcom/tamsiree/rxui/view/RxTextViewVertical;->mTextSize:F

    const/4 p2, 0x5

    .line 29
    iput p2, p0, Lcom/tamsiree/rxui/view/RxTextViewVertical;->mPadding:I

    const/high16 p2, -0x1000000

    .line 30
    iput p2, p0, Lcom/tamsiree/rxui/view/RxTextViewVertical;->textColor:I

    const/4 p2, -0x1

    .line 33
    iput p2, p0, Lcom/tamsiree/rxui/view/RxTextViewVertical;->currentId:I

    .line 44
    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxTextViewVertical;->mContext:Landroid/content/Context;

    .line 45
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxTextViewVertical;->textList:Ljava/util/ArrayList;

    return-void
.end method

.method static synthetic access$000(Lcom/tamsiree/rxui/view/RxTextViewVertical;)Ljava/util/ArrayList;
    .locals 0

    .line 23
    iget-object p0, p0, Lcom/tamsiree/rxui/view/RxTextViewVertical;->textList:Ljava/util/ArrayList;

    return-object p0
.end method

.method static synthetic access$100(Lcom/tamsiree/rxui/view/RxTextViewVertical;)I
    .locals 0

    .line 23
    iget p0, p0, Lcom/tamsiree/rxui/view/RxTextViewVertical;->currentId:I

    return p0
.end method

.method static synthetic access$108(Lcom/tamsiree/rxui/view/RxTextViewVertical;)I
    .locals 2

    .line 23
    iget v0, p0, Lcom/tamsiree/rxui/view/RxTextViewVertical;->currentId:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/tamsiree/rxui/view/RxTextViewVertical;->currentId:I

    return v0
.end method

.method static synthetic access$200(Lcom/tamsiree/rxui/view/RxTextViewVertical;)Landroid/os/Handler;
    .locals 0

    .line 23
    iget-object p0, p0, Lcom/tamsiree/rxui/view/RxTextViewVertical;->handler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$300(Lcom/tamsiree/rxui/view/RxTextViewVertical;)Lcom/tamsiree/rxui/view/RxTextViewVertical$OnItemClickListener;
    .locals 0

    .line 23
    iget-object p0, p0, Lcom/tamsiree/rxui/view/RxTextViewVertical;->itemClickListener:Lcom/tamsiree/rxui/view/RxTextViewVertical$OnItemClickListener;

    return-object p0
.end method


# virtual methods
.method public makeView()Landroid/view/View;
    .locals 3

    .line 126
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxTextViewVertical;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/16 v1, 0x13

    .line 127
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    const/4 v1, 0x1

    .line 128
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 129
    iget v2, p0, Lcom/tamsiree/rxui/view/RxTextViewVertical;->mPadding:I

    invoke-virtual {v0, v2, v2, v2, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 130
    iget v2, p0, Lcom/tamsiree/rxui/view/RxTextViewVertical;->textColor:I

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 131
    iget v2, p0, Lcom/tamsiree/rxui/view/RxTextViewVertical;->mTextSize:F

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 133
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setClickable(Z)V

    .line 134
    new-instance v1, Lcom/tamsiree/rxui/view/RxTextViewVertical$2;

    invoke-direct {v1, p0}, Lcom/tamsiree/rxui/view/RxTextViewVertical$2;-><init>(Lcom/tamsiree/rxui/view/RxTextViewVertical;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method public setAnimTime(J)V
    .locals 5

    .line 60
    invoke-virtual {p0, p0}, Lcom/tamsiree/rxui/view/RxTextViewVertical;->setFactory(Landroid/widget/ViewSwitcher$ViewFactory;)V

    .line 61
    new-instance v0, Landroid/view/animation/TranslateAnimation;

    long-to-float v1, p1

    const/4 v2, 0x0

    invoke-direct {v0, v2, v2, v1, v2}, Landroid/view/animation/TranslateAnimation;-><init>(FFFF)V

    .line 62
    invoke-virtual {v0, p1, p2}, Landroid/view/animation/Animation;->setDuration(J)V

    .line 63
    new-instance v1, Landroid/view/animation/AccelerateInterpolator;

    invoke-direct {v1}, Landroid/view/animation/AccelerateInterpolator;-><init>()V

    invoke-virtual {v0, v1}, Landroid/view/animation/Animation;->setInterpolator(Landroid/view/animation/Interpolator;)V

    .line 64
    new-instance v1, Landroid/view/animation/TranslateAnimation;

    neg-long v3, p1

    long-to-float v3, v3

    invoke-direct {v1, v2, v2, v2, v3}, Landroid/view/animation/TranslateAnimation;-><init>(FFFF)V

    .line 65
    invoke-virtual {v1, p1, p2}, Landroid/view/animation/Animation;->setDuration(J)V

    .line 66
    new-instance p1, Landroid/view/animation/AccelerateInterpolator;

    invoke-direct {p1}, Landroid/view/animation/AccelerateInterpolator;-><init>()V

    invoke-virtual {v1, p1}, Landroid/view/animation/Animation;->setInterpolator(Landroid/view/animation/Interpolator;)V

    .line 67
    invoke-virtual {p0, v0}, Lcom/tamsiree/rxui/view/RxTextViewVertical;->setInAnimation(Landroid/view/animation/Animation;)V

    .line 68
    invoke-virtual {p0, v1}, Lcom/tamsiree/rxui/view/RxTextViewVertical;->setOutAnimation(Landroid/view/animation/Animation;)V

    return-void
.end method

.method public setOnItemClickListener(Lcom/tamsiree/rxui/view/RxTextViewVertical$OnItemClickListener;)V
    .locals 0

    .line 151
    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxTextViewVertical;->itemClickListener:Lcom/tamsiree/rxui/view/RxTextViewVertical$OnItemClickListener;

    return-void
.end method

.method public setText(FII)V
    .locals 0

    .line 54
    iput p1, p0, Lcom/tamsiree/rxui/view/RxTextViewVertical;->mTextSize:F

    .line 55
    iput p2, p0, Lcom/tamsiree/rxui/view/RxTextViewVertical;->mPadding:I

    .line 56
    iput p3, p0, Lcom/tamsiree/rxui/view/RxTextViewVertical;->textColor:I

    return-void
.end method

.method public setTextList(Ljava/util/ArrayList;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 105
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxTextViewVertical;->textList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 106
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxTextViewVertical;->textList:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    const/4 p1, -0x1

    .line 107
    iput p1, p0, Lcom/tamsiree/rxui/view/RxTextViewVertical;->currentId:I

    return-void
.end method

.method public setTextStillTime(J)V
    .locals 1

    .line 78
    new-instance v0, Lcom/tamsiree/rxui/view/RxTextViewVertical$1;

    invoke-direct {v0, p0, p1, p2}, Lcom/tamsiree/rxui/view/RxTextViewVertical$1;-><init>(Lcom/tamsiree/rxui/view/RxTextViewVertical;J)V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/RxTextViewVertical;->handler:Landroid/os/Handler;

    return-void
.end method

.method public startAutoScroll()V
    .locals 2

    .line 114
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxTextViewVertical;->handler:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    return-void
.end method

.method public stopAutoScroll()V
    .locals 2

    .line 121
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxTextViewVertical;->handler:Landroid/os/Handler;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    return-void
.end method
