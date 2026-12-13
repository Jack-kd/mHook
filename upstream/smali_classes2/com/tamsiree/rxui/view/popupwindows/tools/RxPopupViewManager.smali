.class public Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewManager;
.super Ljava/lang/Object;
.source "RxPopupViewManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewManager$TipListener;
    }
.end annotation


# static fields
.field private static final DEFAULT_ANIM_DURATION:I = 0x190

.field private static final TAG:Ljava/lang/String; = "RxPopupViewManager"


# instance fields
.field private mAnimationDuration:I

.field private mListener:Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewManager$TipListener;

.field private mTipsMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewManager;->mTipsMap:Ljava/util/Map;

    const/16 v0, 0x190

    .line 37
    iput v0, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewManager;->mAnimationDuration:I

    return-void
.end method

.method public constructor <init>(Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewManager$TipListener;)V
    .locals 1

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewManager;->mTipsMap:Ljava/util/Map;

    const/16 v0, 0x190

    .line 41
    iput v0, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewManager;->mAnimationDuration:I

    .line 42
    iput-object p1, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewManager;->mListener:Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewManager$TipListener;

    return-void
.end method

.method static synthetic access$000(Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewManager;)Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewManager$TipListener;
    .locals 0

    .line 24
    iget-object p0, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewManager;->mListener:Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewManager$TipListener;

    return-object p0
.end method

.method private animateDismiss(Landroid/view/View;Z)V
    .locals 3

    .line 199
    iget v0, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewManager;->mAnimationDuration:I

    int-to-long v0, v0

    new-instance v2, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewManager$3;

    invoke-direct {v2, p0, p1, p2}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewManager$3;-><init>(Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewManager;Landroid/view/View;Z)V

    invoke-static {p1, v0, v1, v2}, Lcom/tamsiree/rxkit/RxAnimationTool;->popout(Landroid/view/View;JLandroid/animation/AnimatorListenerAdapter;)Landroid/animation/ObjectAnimator;

    move-result-object p1

    .line 207
    invoke-virtual {p1}, Landroid/animation/ObjectAnimator;->start()V

    return-void
.end method

.method private create(Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;)Landroid/view/View;
    .locals 2

    .line 59
    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;->getAnchorView()Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 60
    sget-object p1, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewManager;->TAG:Ljava/lang/String;

    const-string v0, "Unable to create a tip, anchor view is null"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    .line 64
    :cond_0
    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;->getRootView()Landroid/view/ViewGroup;

    move-result-object v0

    if-nez v0, :cond_1

    .line 65
    sget-object p1, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewManager;->TAG:Ljava/lang/String;

    const-string v0, "Unable to create a tip, root layout is null"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    .line 71
    :cond_1
    iget-object v0, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewManager;->mTipsMap:Ljava/util/Map;

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;->getAnchorView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 72
    iget-object v0, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewManager;->mTipsMap:Ljava/util/Map;

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;->getAnchorView()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    return-object p1

    .line 76
    :cond_2
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewManager;->createTipView(Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;)Landroid/widget/TextView;

    move-result-object v0

    .line 79
    invoke-static {}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewTool;->isRtl()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 80
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewManager;->switchToolTipSidePosition(Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;)V

    .line 84
    :cond_3
    invoke-static {v0, p1}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewBackgroundConstructor;->setBackground(Landroid/view/View;Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;)V

    .line 87
    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;->getRootView()Landroid/view/ViewGroup;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 90
    invoke-static {v0, p1}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewCoordinatesFinder;->getCoordinates(Landroid/widget/TextView;Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;)Landroid/graphics/Point;

    move-result-object v1

    .line 93
    invoke-direct {p0, v0, v1}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewManager;->moveTipToCorrectPosition(Landroid/widget/TextView;Landroid/graphics/Point;)V

    .line 96
    new-instance v1, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewManager$1;

    invoke-direct {v1, p0}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewManager$1;-><init>(Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewManager;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 104
    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;->getAnchorView()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    .line 105
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 108
    iget-object v1, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewManager;->mTipsMap:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method

.method private createTipView(Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;)Landroid/widget/TextView;
    .locals 2

    .line 125
    new-instance v0, Landroid/widget/TextView;

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 126
    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;->getTextColor()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 127
    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;->getTextSize()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 128
    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;->getMessage()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;->getMessage()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;->getSpannableMessage()Landroid/text/Spannable;

    move-result-object v1

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v1, 0x4

    .line 129
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 130
    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;->getTextGravity()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 131
    invoke-direct {p0, v0, p1}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewManager;->setTipViewElevation(Landroid/widget/TextView;Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;)V

    return-object v0
.end method

.method private moveTipToCorrectPosition(Landroid/widget/TextView;Landroid/graphics/Point;)V
    .locals 3

    .line 115
    new-instance v0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxCoordinates;

    invoke-direct {v0, p1}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxCoordinates;-><init>(Landroid/view/View;)V

    .line 116
    iget v1, p2, Landroid/graphics/Point;->x:I

    iget v2, v0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxCoordinates;->left:I

    sub-int/2addr v1, v2

    .line 117
    iget p2, p2, Landroid/graphics/Point;->y:I

    iget v0, v0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxCoordinates;->top:I

    sub-int/2addr p2, v0

    .line 118
    invoke-static {}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewTool;->isRtl()Z

    move-result v0

    if-nez v0, :cond_0

    int-to-float v0, v1

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTranslationX(F)V

    goto :goto_0

    :cond_0
    neg-int v0, v1

    int-to-float v0, v0

    .line 119
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTranslationX(F)V

    :goto_0
    int-to-float p2, p2

    .line 120
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTranslationY(F)V

    return-void
.end method

.method private setTipViewElevation(Landroid/widget/TextView;Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;)V
    .locals 2

    .line 137
    invoke-virtual {p2}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;->getElevation()F

    move-result v0

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    .line 138
    new-instance v0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewManager$2;

    invoke-direct {v0, p0}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewManager$2;-><init>(Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewManager;)V

    .line 145
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V

    .line 146
    invoke-virtual {p2}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;->getElevation()F

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setElevation(F)V

    :cond_0
    return-void
.end method

.method private switchToolTipSidePosition(Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;)V
    .locals 1

    .line 152
    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;->positionedLeftTo()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    .line 153
    invoke-virtual {p1, v0}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;->setPosition(I)V

    return-void

    .line 154
    :cond_0
    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;->positionedRightTo()Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x3

    .line 155
    invoke-virtual {p1, v0}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;->setPosition(I)V

    :cond_1
    return-void
.end method


# virtual methods
.method public clear()V
    .locals 3

    .line 190
    iget-object v0, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewManager;->mTipsMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 191
    iget-object v0, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewManager;->mTipsMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 192
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewManager;->dismiss(Landroid/view/View;Z)Z

    goto :goto_0

    .line 195
    :cond_0
    iget-object v0, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewManager;->mTipsMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    return-void
.end method

.method public dismiss(Landroid/view/View;Z)Z
    .locals 2

    if-eqz p1, :cond_0

    .line 164
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewManager;->isVisible(Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 165
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 166
    iget-object v1, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewManager;->mTipsMap:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 167
    invoke-direct {p0, p1, p2}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewManager;->animateDismiss(Landroid/view/View;Z)V

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public dismiss(Ljava/lang/Integer;)Z
    .locals 2

    .line 174
    iget-object v0, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewManager;->mTipsMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewManager;->mTipsMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    invoke-virtual {p0, p1, v1}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewManager;->dismiss(Landroid/view/View;Z)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    return v1
.end method

.method public find(Ljava/lang/Integer;)Landroid/view/View;
    .locals 1

    .line 178
    iget-object v0, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewManager;->mTipsMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 179
    iget-object v0, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewManager;->mTipsMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public findAndDismiss(Landroid/view/View;)Z
    .locals 1

    .line 185
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewManager;->find(Ljava/lang/Integer;)Landroid/view/View;

    move-result-object p1

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 186
    invoke-virtual {p0, p1, v0}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewManager;->dismiss(Landroid/view/View;Z)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    return v0
.end method

.method public isVisible(Landroid/view/View;)Z
    .locals 0

    .line 211
    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public setAnimationDuration(I)V
    .locals 0

    .line 160
    iput p1, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewManager;->mAnimationDuration:I

    return-void
.end method

.method public show(Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;)Landroid/view/View;
    .locals 2

    .line 46
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewManager;->create(Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;)Landroid/view/View;

    move-result-object p1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 52
    :cond_0
    iget v0, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewManager;->mAnimationDuration:I

    int-to-long v0, v0

    invoke-static {p1, v0, v1}, Lcom/tamsiree/rxkit/RxAnimationTool;->popup(Landroid/view/View;J)Landroid/animation/ObjectAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    return-object p1
.end method
