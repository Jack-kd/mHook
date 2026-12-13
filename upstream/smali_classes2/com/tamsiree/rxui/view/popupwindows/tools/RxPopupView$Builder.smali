.class public Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;
.super Ljava/lang/Object;
.source "RxPopupView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# instance fields
.field private mAlign:I

.field private mAnchorView:Landroid/view/View;

.field private mArrow:Z

.field private mBackgroundColor:I

.field private mContext:Landroid/content/Context;

.field private mElevation:F

.field private mMessage:Ljava/lang/String;

.field private mOffsetX:I

.field private mOffsetY:I

.field private mPosition:I

.field private mRootViewGroup:Landroid/view/ViewGroup;

.field private mSpannableMessage:Landroid/text/Spannable;

.field private mTextColor:I

.field private mTextGravity:I

.field private mTextSize:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/view/View;Landroid/view/ViewGroup;Landroid/text/Spannable;I)V
    .locals 0

    .line 235
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 236
    iput-object p1, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;->mContext:Landroid/content/Context;

    .line 237
    iput-object p2, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;->mAnchorView:Landroid/view/View;

    .line 238
    iput-object p3, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;->mRootViewGroup:Landroid/view/ViewGroup;

    const/4 p2, 0x0

    .line 239
    iput-object p2, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;->mMessage:Ljava/lang/String;

    .line 240
    iput-object p4, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;->mSpannableMessage:Landroid/text/Spannable;

    .line 241
    iput p5, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;->mPosition:I

    const/4 p2, 0x0

    .line 242
    iput p2, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;->mAlign:I

    .line 243
    iput p2, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;->mOffsetX:I

    .line 244
    iput p2, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;->mOffsetY:I

    const/4 p2, 0x1

    .line 245
    iput-boolean p2, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;->mArrow:Z

    .line 246
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    sget p4, Lcom/tamsiree/rxui/R$color;->colorBackground:I

    invoke-virtual {p3, p4}, Landroid/content/res/Resources;->getColor(I)I

    move-result p3

    iput p3, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;->mBackgroundColor:I

    .line 247
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget p3, Lcom/tamsiree/rxui/R$color;->white:I

    invoke-virtual {p1, p3}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1

    iput p1, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;->mTextColor:I

    .line 248
    iput p2, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;->mTextGravity:I

    const/16 p1, 0xe

    .line 249
    iput p1, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;->mTextSize:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/view/View;Landroid/view/ViewGroup;Ljava/lang/String;I)V
    .locals 0

    .line 211
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 212
    iput-object p1, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;->mContext:Landroid/content/Context;

    .line 213
    iput-object p2, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;->mAnchorView:Landroid/view/View;

    .line 214
    iput-object p3, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;->mRootViewGroup:Landroid/view/ViewGroup;

    .line 215
    iput-object p4, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;->mMessage:Ljava/lang/String;

    const/4 p2, 0x0

    .line 216
    iput-object p2, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;->mSpannableMessage:Landroid/text/Spannable;

    .line 217
    iput p5, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;->mPosition:I

    const/4 p2, 0x0

    .line 218
    iput p2, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;->mAlign:I

    .line 219
    iput p2, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;->mOffsetX:I

    .line 220
    iput p2, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;->mOffsetY:I

    const/4 p2, 0x1

    .line 221
    iput-boolean p2, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;->mArrow:Z

    .line 222
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    sget p4, Lcom/tamsiree/rxui/R$color;->colorBackground:I

    invoke-virtual {p3, p4}, Landroid/content/res/Resources;->getColor(I)I

    move-result p3

    iput p3, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;->mBackgroundColor:I

    .line 223
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget p3, Lcom/tamsiree/rxui/R$color;->white:I

    invoke-virtual {p1, p3}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1

    iput p1, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;->mTextColor:I

    .line 224
    iput p2, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;->mTextGravity:I

    const/16 p1, 0xe

    .line 225
    iput p1, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;->mTextSize:I

    return-void
.end method

.method static synthetic access$000(Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;)Landroid/content/Context;
    .locals 0

    .line 185
    iget-object p0, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$100(Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;)Landroid/view/View;
    .locals 0

    .line 185
    iget-object p0, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;->mAnchorView:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$1000(Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;)I
    .locals 0

    .line 185
    iget p0, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;->mTextColor:I

    return p0
.end method

.method static synthetic access$1100(Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;)F
    .locals 0

    .line 185
    iget p0, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;->mElevation:F

    return p0
.end method

.method static synthetic access$1200(Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;)I
    .locals 0

    .line 185
    iget p0, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;->mTextGravity:I

    return p0
.end method

.method static synthetic access$1300(Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;)Landroid/text/Spannable;
    .locals 0

    .line 185
    iget-object p0, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;->mSpannableMessage:Landroid/text/Spannable;

    return-object p0
.end method

.method static synthetic access$1400(Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;)I
    .locals 0

    .line 185
    iget p0, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;->mTextSize:I

    return p0
.end method

.method static synthetic access$200(Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;)Landroid/view/ViewGroup;
    .locals 0

    .line 185
    iget-object p0, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;->mRootViewGroup:Landroid/view/ViewGroup;

    return-object p0
.end method

.method static synthetic access$300(Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;)Ljava/lang/String;
    .locals 0

    .line 185
    iget-object p0, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;->mMessage:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$400(Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;)I
    .locals 0

    .line 185
    iget p0, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;->mPosition:I

    return p0
.end method

.method static synthetic access$500(Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;)I
    .locals 0

    .line 185
    iget p0, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;->mAlign:I

    return p0
.end method

.method static synthetic access$600(Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;)I
    .locals 0

    .line 185
    iget p0, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;->mOffsetX:I

    return p0
.end method

.method static synthetic access$700(Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;)I
    .locals 0

    .line 185
    iget p0, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;->mOffsetY:I

    return p0
.end method

.method static synthetic access$800(Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;)Z
    .locals 0

    .line 185
    iget-boolean p0, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;->mArrow:Z

    return p0
.end method

.method static synthetic access$900(Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;)I
    .locals 0

    .line 185
    iget p0, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;->mBackgroundColor:I

    return p0
.end method


# virtual methods
.method public build()Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;
    .locals 1

    .line 311
    new-instance v0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;

    invoke-direct {v0, p0}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;-><init>(Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;)V

    return-object v0
.end method

.method public setAlign(I)Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;
    .locals 0

    .line 258
    iput p1, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;->mAlign:I

    return-object p0
.end method

.method public setBackgroundColor(I)Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;
    .locals 0

    .line 286
    iput p1, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;->mBackgroundColor:I

    return-object p0
.end method

.method public setElevation(F)Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;
    .locals 0

    .line 296
    iput p1, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;->mElevation:F

    return-object p0
.end method

.method public setGravity(I)Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;
    .locals 0

    .line 301
    iput p1, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;->mTextGravity:I

    return-object p0
.end method

.method public setOffsetX(I)Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;
    .locals 0

    .line 267
    iput p1, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;->mOffsetX:I

    return-object p0
.end method

.method public setOffsetY(I)Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;
    .locals 0

    .line 276
    iput p1, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;->mOffsetY:I

    return-object p0
.end method

.method public setPosition(I)Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;
    .locals 0

    .line 253
    iput p1, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;->mPosition:I

    return-object p0
.end method

.method public setTextColor(I)Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;
    .locals 0

    .line 291
    iput p1, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;->mTextColor:I

    return-object p0
.end method

.method public setTextSize(I)Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;
    .locals 0

    .line 306
    iput p1, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;->mTextSize:I

    return-object p0
.end method

.method public withArrow(Z)Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;
    .locals 0

    .line 281
    iput-boolean p1, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;->mArrow:Z

    return-object p0
.end method
