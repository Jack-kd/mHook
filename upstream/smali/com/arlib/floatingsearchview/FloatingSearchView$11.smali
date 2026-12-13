.class Lcom/arlib/floatingsearchview/FloatingSearchView$11;
.super Ljava/lang/Object;
.source "FloatingSearchView.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arlib/floatingsearchview/FloatingSearchView;->setDismissOnOutsideClick(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arlib/floatingsearchview/FloatingSearchView;


# direct methods
.method constructor <init>(Lcom/arlib/floatingsearchview/FloatingSearchView;)V
    .locals 0

    .line 1126
    iput-object p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$11;->this$0:Lcom/arlib/floatingsearchview/FloatingSearchView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 0

    .line 1131
    iget-object p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$11;->this$0:Lcom/arlib/floatingsearchview/FloatingSearchView;

    invoke-static {p1}, Lcom/arlib/floatingsearchview/FloatingSearchView;->access$2500(Lcom/arlib/floatingsearchview/FloatingSearchView;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$11;->this$0:Lcom/arlib/floatingsearchview/FloatingSearchView;

    invoke-static {p1}, Lcom/arlib/floatingsearchview/FloatingSearchView;->access$1200(Lcom/arlib/floatingsearchview/FloatingSearchView;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 1132
    iget-object p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$11;->this$0:Lcom/arlib/floatingsearchview/FloatingSearchView;

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lcom/arlib/floatingsearchview/FloatingSearchView;->access$1700(Lcom/arlib/floatingsearchview/FloatingSearchView;Z)V

    :cond_0
    const/4 p1, 0x1

    return p1
.end method
