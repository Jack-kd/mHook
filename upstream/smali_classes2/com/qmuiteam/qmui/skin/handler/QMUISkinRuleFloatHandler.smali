.class public abstract Lcom/qmuiteam/qmui/skin/handler/QMUISkinRuleFloatHandler;
.super Ljava/lang/Object;
.source "QMUISkinRuleFloatHandler.java"

# interfaces
.implements Lcom/qmuiteam/qmui/skin/handler/IQMUISkinRuleHandler;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method protected abstract handle(Landroid/view/View;Ljava/lang/String;F)V
.end method

.method public final handle(Lcom/qmuiteam/qmui/skin/QMUISkinManager;Landroid/view/View;Landroid/content/res/Resources$Theme;Ljava/lang/String;I)V
    .locals 0

    .line 32
    invoke-static {p3, p5}, Lcom/qmuiteam/qmui/util/QMUIResHelper;->getAttrFloatValue(Landroid/content/res/Resources$Theme;I)F

    move-result p1

    invoke-virtual {p0, p2, p4, p1}, Lcom/qmuiteam/qmui/skin/handler/QMUISkinRuleFloatHandler;->handle(Landroid/view/View;Ljava/lang/String;F)V

    return-void
.end method
