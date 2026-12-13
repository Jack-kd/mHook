.class public Lcn/mhook/activity/dialog/DialogPopup;
.super Lcom/lxj/xpopup/core/BottomPopupView;
.source "DialogPopup.java"


# instance fields
.field data:Lcom/alibaba/fastjson/JSONObject;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/alibaba/fastjson/JSONObject;)V
    .locals 0

    .line 19
    invoke-direct {p0, p1}, Lcom/lxj/xpopup/core/BottomPopupView;-><init>(Landroid/content/Context;)V

    .line 20
    iput-object p2, p0, Lcn/mhook/activity/dialog/DialogPopup;->data:Lcom/alibaba/fastjson/JSONObject;

    return-void
.end method


# virtual methods
.method protected getImplLayoutId()I
    .locals 1

    .line 24
    sget v0, Lcn/mhook/mhook/R$layout;->popup_appxw_dialog:I

    return v0
.end method

.method protected getMaxHeight()I
    .locals 2

    .line 36
    invoke-virtual {p0}, Lcn/mhook/activity/dialog/DialogPopup;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/lxj/xpopup/util/XPopupUtils;->getWindowHeight(Landroid/content/Context;)I

    move-result v0

    int-to-float v0, v0

    const v1, 0x3f0ccccd    # 0.55f

    mul-float/2addr v0, v1

    float-to-int v0, v0

    return v0
.end method

.method protected onCreate()V
    .locals 1

    .line 29
    invoke-super {p0}, Lcom/lxj/xpopup/core/BottomPopupView;->onCreate()V

    .line 30
    sget v0, Lcn/mhook/mhook/R$id;->viewInfo:I

    invoke-virtual {p0, v0}, Lcn/mhook/activity/dialog/DialogPopup;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    return-void
.end method
