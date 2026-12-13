.class Lcom/qmuiteam/qmui/util/QMUIWindowInsetHelper$1;
.super Ljava/lang/Object;
.source "QMUIWindowInsetHelper.java"

# interfaces
.implements Landroidx/core/view/OnApplyWindowInsetsListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/qmuiteam/qmui/util/QMUIWindowInsetHelper;-><init>(Landroid/view/ViewGroup;Lcom/qmuiteam/qmui/widget/IWindowInsetLayout;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/qmuiteam/qmui/util/QMUIWindowInsetHelper;


# direct methods
.method constructor <init>(Lcom/qmuiteam/qmui/util/QMUIWindowInsetHelper;)V
    .locals 0

    .line 70
    iput-object p1, p0, Lcom/qmuiteam/qmui/util/QMUIWindowInsetHelper$1;->this$0:Lcom/qmuiteam/qmui/util/QMUIWindowInsetHelper;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onApplyWindowInsets(Landroid/view/View;Landroidx/core/view/WindowInsetsCompat;)Landroidx/core/view/WindowInsetsCompat;
    .locals 0

    .line 74
    iget-object p1, p0, Lcom/qmuiteam/qmui/util/QMUIWindowInsetHelper$1;->this$0:Lcom/qmuiteam/qmui/util/QMUIWindowInsetHelper;

    invoke-static {p1}, Lcom/qmuiteam/qmui/util/QMUIWindowInsetHelper;->access$000(Lcom/qmuiteam/qmui/util/QMUIWindowInsetHelper;)Ljava/lang/ref/WeakReference;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 75
    iget-object p1, p0, Lcom/qmuiteam/qmui/util/QMUIWindowInsetHelper$1;->this$0:Lcom/qmuiteam/qmui/util/QMUIWindowInsetHelper;

    invoke-static {p1}, Lcom/qmuiteam/qmui/util/QMUIWindowInsetHelper;->access$000(Lcom/qmuiteam/qmui/util/QMUIWindowInsetHelper;)Ljava/lang/ref/WeakReference;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/qmuiteam/qmui/widget/IWindowInsetLayout;

    invoke-interface {p1, p2}, Lcom/qmuiteam/qmui/widget/IWindowInsetLayout;->applySystemWindowInsets21(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 76
    invoke-virtual {p2}, Landroidx/core/view/WindowInsetsCompat;->isConsumed()Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    .line 79
    :cond_0
    invoke-virtual {p2}, Landroidx/core/view/WindowInsetsCompat;->consumeSystemWindowInsets()Landroidx/core/view/WindowInsetsCompat;

    move-result-object p1

    .line 80
    invoke-virtual {p1}, Landroidx/core/view/WindowInsetsCompat;->isConsumed()Z

    move-result p2

    if-eqz p2, :cond_1

    return-object p1

    .line 83
    :cond_1
    invoke-virtual {p1}, Landroidx/core/view/WindowInsetsCompat;->consumeStableInsets()Landroidx/core/view/WindowInsetsCompat;

    move-result-object p1

    return-object p1

    :cond_2
    :goto_0
    return-object p2
.end method
