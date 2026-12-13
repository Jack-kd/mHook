.class public Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;
.super Ljava/lang/Object;
.source "RxPopupView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;,
        Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Gravity;,
        Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Align;,
        Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Position;
    }
.end annotation


# static fields
.field public static final ALIGN_CENTER:I = 0x0

.field public static final ALIGN_LEFT:I = 0x1

.field public static final ALIGN_RIGHT:I = 0x2

.field public static final GRAVITY_CENTER:I = 0x0

.field public static final GRAVITY_LEFT:I = 0x1

.field public static final GRAVITY_RIGHT:I = 0x2

.field public static final POSITION_ABOVE:I = 0x0

.field public static final POSITION_BELOW:I = 0x1

.field public static final POSITION_LEFT_TO:I = 0x3

.field public static final POSITION_RIGHT_TO:I = 0x4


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
.method public constructor <init>(Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;)V
    .locals 1

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 46
    invoke-static {p1}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;->access$000(Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;)Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;->mContext:Landroid/content/Context;

    .line 47
    invoke-static {p1}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;->access$100(Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;->mAnchorView:Landroid/view/View;

    .line 48
    invoke-static {p1}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;->access$200(Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;)Landroid/view/ViewGroup;

    move-result-object v0

    iput-object v0, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;->mRootViewGroup:Landroid/view/ViewGroup;

    .line 49
    invoke-static {p1}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;->access$300(Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;->mMessage:Ljava/lang/String;

    .line 50
    invoke-static {p1}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;->access$400(Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;)I

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;->mPosition:I

    .line 51
    invoke-static {p1}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;->access$500(Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;)I

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;->mAlign:I

    .line 52
    invoke-static {p1}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;->access$600(Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;)I

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;->mOffsetX:I

    .line 53
    invoke-static {p1}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;->access$600(Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;)I

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;->mOffsetX:I

    .line 54
    invoke-static {p1}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;->access$700(Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;)I

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;->mOffsetY:I

    .line 55
    invoke-static {p1}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;->access$800(Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;->mArrow:Z

    .line 56
    invoke-static {p1}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;->access$900(Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;)I

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;->mBackgroundColor:I

    .line 57
    invoke-static {p1}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;->access$1000(Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;)I

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;->mTextColor:I

    .line 58
    invoke-static {p1}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;->access$1100(Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;)F

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;->mElevation:F

    .line 59
    invoke-static {p1}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;->access$1200(Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;)I

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;->mTextGravity:I

    .line 60
    invoke-static {p1}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;->access$1300(Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;)Landroid/text/Spannable;

    move-result-object v0

    iput-object v0, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;->mSpannableMessage:Landroid/text/Spannable;

    .line 61
    invoke-static {p1}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;->access$1400(Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView$Builder;)I

    move-result p1

    iput p1, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;->mTextSize:I

    return-void
.end method


# virtual methods
.method public alignedCenter()Z
    .locals 1

    .line 129
    iget v0, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;->mAlign:I

    if-nez v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public alignedLeft()Z
    .locals 2

    .line 133
    iget v0, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;->mAlign:I

    const/4 v1, 0x1

    if-ne v1, v0, :cond_0

    return v1

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public alignedRight()Z
    .locals 2

    const/4 v0, 0x2

    .line 137
    iget v1, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;->mAlign:I

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public getAlign()I
    .locals 1

    .line 89
    iget v0, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;->mAlign:I

    return v0
.end method

.method public getAnchorView()Landroid/view/View;
    .locals 1

    .line 69
    iget-object v0, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;->mAnchorView:Landroid/view/View;

    return-object v0
.end method

.method public getBackgroundColor()I
    .locals 1

    .line 105
    iget v0, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;->mBackgroundColor:I

    return v0
.end method

.method public getContext()Landroid/content/Context;
    .locals 1

    .line 65
    iget-object v0, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;->mContext:Landroid/content/Context;

    return-object v0
.end method

.method public getElevation()F
    .locals 1

    .line 141
    iget v0, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;->mElevation:F

    return v0
.end method

.method public getMessage()Ljava/lang/String;
    .locals 1

    .line 77
    iget-object v0, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;->mMessage:Ljava/lang/String;

    return-object v0
.end method

.method public getOffsetX()I
    .locals 1

    .line 93
    iget v0, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;->mOffsetX:I

    return v0
.end method

.method public getOffsetY()I
    .locals 1

    .line 97
    iget v0, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;->mOffsetY:I

    return v0
.end method

.method public getPosition()I
    .locals 1

    .line 81
    iget v0, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;->mPosition:I

    return v0
.end method

.method public getRootView()Landroid/view/ViewGroup;
    .locals 1

    .line 73
    iget-object v0, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;->mRootViewGroup:Landroid/view/ViewGroup;

    return-object v0
.end method

.method public getSpannableMessage()Landroid/text/Spannable;
    .locals 1

    .line 167
    iget-object v0, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;->mSpannableMessage:Landroid/text/Spannable;

    return-object v0
.end method

.method public getTextColor()I
    .locals 1

    .line 109
    iget v0, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;->mTextColor:I

    return v0
.end method

.method public getTextGravity()I
    .locals 3

    .line 150
    iget v0, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;->mTextGravity:I

    const/16 v1, 0x11

    if-eqz v0, :cond_2

    const/4 v2, 0x1

    if-eq v0, v2, :cond_1

    const/4 v2, 0x2

    if-eq v0, v2, :cond_0

    return v1

    :cond_0
    const v0, 0x800005

    return v0

    :cond_1
    const v0, 0x800003

    return v0

    :cond_2
    return v1
.end method

.method public getTextSize()I
    .locals 1

    .line 145
    iget v0, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;->mTextSize:I

    return v0
.end method

.method public hideArrow()Z
    .locals 1

    .line 101
    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;->mArrow:Z

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public positionedAbove()Z
    .locals 1

    .line 121
    iget v0, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;->mPosition:I

    if-nez v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public positionedBelow()Z
    .locals 2

    .line 125
    iget v0, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;->mPosition:I

    const/4 v1, 0x1

    if-ne v1, v0, :cond_0

    return v1

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public positionedLeftTo()Z
    .locals 2

    const/4 v0, 0x3

    .line 113
    iget v1, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;->mPosition:I

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public positionedRightTo()Z
    .locals 2

    const/4 v0, 0x4

    .line 117
    iget v1, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;->mPosition:I

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public setPosition(I)V
    .locals 0

    .line 85
    iput p1, p0, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;->mPosition:I

    return-void
.end method
