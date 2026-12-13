.class public abstract Lcom/qmuiteam/qmui/skin/handler/QMUISkinRuleColorStateListHandler;
.super Ljava/lang/Object;
.source "QMUISkinRuleColorStateListHandler.java"

# interfaces
.implements Lcom/qmuiteam/qmui/skin/handler/IQMUISkinRuleHandler;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method protected abstract handle(Landroid/view/View;Ljava/lang/String;Landroid/content/res/ColorStateList;)V
.end method

.method public final handle(Lcom/qmuiteam/qmui/skin/QMUISkinManager;Landroid/view/View;Landroid/content/res/Resources$Theme;Ljava/lang/String;I)V
    .locals 0

    .line 33
    invoke-virtual {p2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1, p3, p5}, Lcom/qmuiteam/qmui/util/QMUIResHelper;->getAttrColorStateList(Landroid/content/Context;Landroid/content/res/Resources$Theme;I)Landroid/content/res/ColorStateList;

    move-result-object p1

    invoke-virtual {p0, p2, p4, p1}, Lcom/qmuiteam/qmui/skin/handler/QMUISkinRuleColorStateListHandler;->handle(Landroid/view/View;Ljava/lang/String;Landroid/content/res/ColorStateList;)V

    return-void
.end method
