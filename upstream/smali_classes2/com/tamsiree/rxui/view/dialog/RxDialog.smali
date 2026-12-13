.class public Lcom/tamsiree/rxui/view/dialog/RxDialog;
.super Landroid/app/Dialog;
.source "RxDialog.java"


# static fields
.field static final synthetic $assertionsDisabled:Z


# instance fields
.field protected mContext:Landroid/content/Context;

.field protected mLayoutParams:Landroid/view/WindowManager$LayoutParams;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 39
    invoke-direct {p0, p1}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    .line 40
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/dialog/RxDialog;->initView(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;FI)V
    .locals 1

    .line 63
    invoke-direct {p0, p1}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    const/4 p2, 0x1

    .line 65
    invoke-virtual {p0, p2}, Lcom/tamsiree/rxui/view/dialog/RxDialog;->requestWindowFeature(I)Z

    .line 66
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/dialog/RxDialog;->getWindow()Landroid/view/Window;

    move-result-object p2

    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/view/Window;

    sget v0, Lcom/tamsiree/rxui/R$drawable;->transparent_bg:I

    invoke-virtual {p2, v0}, Landroid/view/Window;->setBackgroundDrawableResource(I)V

    .line 67
    iput-object p1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialog;->mContext:Landroid/content/Context;

    .line 68
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/dialog/RxDialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    .line 69
    invoke-virtual {p1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object p2

    iput-object p2, p0, Lcom/tamsiree/rxui/view/dialog/RxDialog;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    const/high16 v0, 0x3f800000    # 1.0f

    .line 70
    iput v0, p2, Landroid/view/WindowManager$LayoutParams;->alpha:F

    .line 71
    iget-object p2, p0, Lcom/tamsiree/rxui/view/dialog/RxDialog;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    invoke-virtual {p1, p2}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 72
    iget-object p1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialog;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    if-eqz p1, :cond_0

    const/4 p2, -0x1

    .line 73
    iput p2, p1, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 74
    iget-object p1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialog;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    iput p3, p1, Landroid/view/WindowManager$LayoutParams;->gravity:I

    :cond_0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;I)V
    .locals 0

    .line 29
    invoke-direct {p0, p1, p2}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    .line 30
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/dialog/RxDialog;->initView(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;ZLandroid/content/DialogInterface$OnCancelListener;)V
    .locals 0

    .line 34
    invoke-direct {p0, p1, p2, p3}, Landroid/app/Dialog;-><init>(Landroid/content/Context;ZLandroid/content/DialogInterface$OnCancelListener;)V

    .line 35
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/dialog/RxDialog;->initView(Landroid/content/Context;)V

    return-void
.end method

.method private initView(Landroid/content/Context;)V
    .locals 2

    const/4 v0, 0x1

    .line 44
    invoke-virtual {p0, v0}, Lcom/tamsiree/rxui/view/dialog/RxDialog;->requestWindowFeature(I)Z

    .line 45
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/dialog/RxDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/Window;

    sget v1, Lcom/tamsiree/rxui/R$drawable;->transparent_bg:I

    invoke-virtual {v0, v1}, Landroid/view/Window;->setBackgroundDrawableResource(I)V

    .line 46
    iput-object p1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialog;->mContext:Landroid/content/Context;

    .line 47
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/dialog/RxDialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    .line 48
    invoke-virtual {p1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    iput-object v0, p0, Lcom/tamsiree/rxui/view/dialog/RxDialog;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    const/high16 v1, 0x3f800000    # 1.0f

    .line 49
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->alpha:F

    .line 50
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/RxDialog;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    invoke-virtual {p1, v0}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 51
    iget-object p1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialog;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    if-eqz p1, :cond_0

    const/4 v0, -0x1

    .line 52
    iput v0, p1, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 53
    iget-object p1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialog;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    const/16 v0, 0x11

    iput v0, p1, Landroid/view/WindowManager$LayoutParams;->gravity:I

    :cond_0
    return-void
.end method


# virtual methods
.method public getLayoutParams()Landroid/view/WindowManager$LayoutParams;
    .locals 1

    .line 25
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/RxDialog;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    return-object v0
.end method

.method public setFullScreen()V
    .locals 3

    .line 89
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/dialog/RxDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 91
    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2, v2, v2, v2}, Landroid/view/View;->setPadding(IIII)V

    .line 92
    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    const/4 v2, -0x1

    .line 93
    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 94
    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 95
    invoke-virtual {v0, v1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    return-void
.end method

.method public setFullScreenHeight()V
    .locals 3

    .line 115
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/dialog/RxDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 117
    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2, v2, v2, v2}, Landroid/view/View;->setPadding(IIII)V

    .line 118
    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    const/4 v2, -0x2

    .line 119
    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->width:I

    const/4 v2, -0x1

    .line 120
    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 121
    invoke-virtual {v0, v1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    return-void
.end method

.method public setFullScreenWidth()V
    .locals 3

    .line 102
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/dialog/RxDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 104
    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2, v2, v2, v2}, Landroid/view/View;->setPadding(IIII)V

    .line 105
    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    const/4 v2, -0x1

    .line 106
    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->width:I

    const/4 v2, -0x2

    .line 107
    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 108
    invoke-virtual {v0, v1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    return-void
.end method

.method public setOnWhole()V
    .locals 2

    .line 125
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/dialog/RxDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/Window;

    const/16 v1, 0x7d3

    invoke-virtual {v0, v1}, Landroid/view/Window;->setType(I)V

    return-void
.end method

.method public skipTools()V
    .locals 2

    .line 82
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/dialog/RxDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/Window;

    const/16 v1, 0x400

    invoke-virtual {v0, v1, v1}, Landroid/view/Window;->setFlags(II)V

    return-void
.end method
