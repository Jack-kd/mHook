.class public Lcn/mhook/skin/QDSkinManager;
.super Ljava/lang/Object;
.source "QDSkinManager.java"


# static fields
.field public static final SKIN_BLUE:I = 0x1

.field public static final SKIN_DARK:I = 0x2

.field public static final SKIN_WHITE:I = 0x3


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static changeSkin(I)V
    .locals 1

    .line 35
    sget-object v0, Lcn/mhook/mHookApplication;->context:Landroid/content/Context;

    invoke-static {v0}, Lcom/qmuiteam/qmui/skin/QMUISkinManager;->defaultInstance(Landroid/content/Context;)Lcom/qmuiteam/qmui/skin/QMUISkinManager;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/qmuiteam/qmui/skin/QMUISkinManager;->changeSkin(I)V

    .line 36
    sget-object v0, Lcn/mhook/mHookApplication;->context:Landroid/content/Context;

    invoke-static {v0}, Lcn/mhook/skin/QDPreferenceManager;->getInstance(Landroid/content/Context;)Lcn/mhook/skin/QDPreferenceManager;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcn/mhook/skin/QDPreferenceManager;->setSkinIndex(I)V

    return-void
.end method

.method public static getCurrentSkin()I
    .locals 1

    .line 40
    sget-object v0, Lcn/mhook/mHookApplication;->context:Landroid/content/Context;

    invoke-static {v0}, Lcom/qmuiteam/qmui/skin/QMUISkinManager;->defaultInstance(Landroid/content/Context;)Lcom/qmuiteam/qmui/skin/QMUISkinManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/qmuiteam/qmui/skin/QMUISkinManager;->getCurrentSkin()I

    move-result v0

    return v0
.end method

.method public static install(Landroid/content/Context;)V
    .locals 5

    .line 18
    invoke-static {p0}, Lcom/qmuiteam/qmui/skin/QMUISkinManager;->defaultInstance(Landroid/content/Context;)Lcom/qmuiteam/qmui/skin/QMUISkinManager;

    move-result-object v0

    .line 19
    sget v1, Lcn/mhook/mhook/R$style;->app_skin_blue:I

    const/4 v2, 0x1

    invoke-virtual {v0, v2, v1}, Lcom/qmuiteam/qmui/skin/QMUISkinManager;->addSkin(II)V

    .line 20
    sget v1, Lcn/mhook/mhook/R$style;->app_skin_dark:I

    const/4 v3, 0x2

    invoke-virtual {v0, v3, v1}, Lcom/qmuiteam/qmui/skin/QMUISkinManager;->addSkin(II)V

    const/4 v1, 0x3

    .line 21
    sget v4, Lcn/mhook/mhook/R$style;->app_skin_white:I

    invoke-virtual {v0, v1, v4}, Lcom/qmuiteam/qmui/skin/QMUISkinManager;->addSkin(II)V

    .line 22
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    iget v1, v1, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 v1, v1, 0x30

    const/16 v4, 0x20

    if-ne v1, v4, :cond_0

    move v1, v2

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 24
    :goto_0
    invoke-static {p0}, Lcn/mhook/skin/QDPreferenceManager;->getInstance(Landroid/content/Context;)Lcn/mhook/skin/QDPreferenceManager;

    move-result-object p0

    invoke-virtual {p0}, Lcn/mhook/skin/QDPreferenceManager;->getSkinIndex()I

    move-result p0

    if-eqz v1, :cond_1

    if-eq p0, v3, :cond_1

    .line 26
    invoke-virtual {v0, v3}, Lcom/qmuiteam/qmui/skin/QMUISkinManager;->changeSkin(I)V

    return-void

    :cond_1
    if-nez v1, :cond_2

    if-ne p0, v3, :cond_2

    .line 28
    invoke-virtual {v0, v2}, Lcom/qmuiteam/qmui/skin/QMUISkinManager;->changeSkin(I)V

    return-void

    .line 30
    :cond_2
    invoke-virtual {v0, p0}, Lcom/qmuiteam/qmui/skin/QMUISkinManager;->changeSkin(I)V

    return-void
.end method
