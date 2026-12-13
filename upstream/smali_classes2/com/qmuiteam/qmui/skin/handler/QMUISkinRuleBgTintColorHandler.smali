.class public Lcom/qmuiteam/qmui/skin/handler/QMUISkinRuleBgTintColorHandler;
.super Lcom/qmuiteam/qmui/skin/handler/QMUISkinRuleColorStateListHandler;
.source "QMUISkinRuleBgTintColorHandler.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, Lcom/qmuiteam/qmui/skin/handler/QMUISkinRuleColorStateListHandler;-><init>()V

    return-void
.end method


# virtual methods
.method protected handle(Landroid/view/View;Ljava/lang/String;Landroid/content/res/ColorStateList;)V
    .locals 1

    .line 31
    instance-of v0, p1, Landroidx/core/view/TintableBackgroundView;

    if-eqz v0, :cond_0

    .line 32
    check-cast p1, Landroidx/core/view/TintableBackgroundView;

    invoke-interface {p1, p3}, Landroidx/core/view/TintableBackgroundView;->setSupportBackgroundTintList(Landroid/content/res/ColorStateList;)V

    return-void

    .line 34
    :cond_0
    invoke-static {p1, p2}, Lcom/qmuiteam/qmui/skin/QMUISkinHelper;->warnRuleNotSupport(Landroid/view/View;Ljava/lang/String;)V

    return-void
.end method
