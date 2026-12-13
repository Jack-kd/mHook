.class Lcom/arlib/floatingsearchview/FloatingSearchView$7;
.super Ljava/lang/Object;
.source "FloatingSearchView.java"

# interfaces
.implements Landroid/view/View$OnFocusChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arlib/floatingsearchview/FloatingSearchView;->setupQueryBar()V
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

    .line 637
    iput-object p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$7;->this$0:Lcom/arlib/floatingsearchview/FloatingSearchView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFocusChange(Landroid/view/View;Z)V
    .locals 0

    .line 641
    iget-object p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$7;->this$0:Lcom/arlib/floatingsearchview/FloatingSearchView;

    invoke-static {p1}, Lcom/arlib/floatingsearchview/FloatingSearchView;->access$1600(Lcom/arlib/floatingsearchview/FloatingSearchView;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 642
    iget-object p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$7;->this$0:Lcom/arlib/floatingsearchview/FloatingSearchView;

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lcom/arlib/floatingsearchview/FloatingSearchView;->access$1602(Lcom/arlib/floatingsearchview/FloatingSearchView;Z)Z

    return-void

    .line 643
    :cond_0
    iget-object p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$7;->this$0:Lcom/arlib/floatingsearchview/FloatingSearchView;

    invoke-static {p1}, Lcom/arlib/floatingsearchview/FloatingSearchView;->access$1200(Lcom/arlib/floatingsearchview/FloatingSearchView;)Z

    move-result p1

    if-eq p2, p1, :cond_1

    .line 644
    iget-object p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$7;->this$0:Lcom/arlib/floatingsearchview/FloatingSearchView;

    invoke-static {p1, p2}, Lcom/arlib/floatingsearchview/FloatingSearchView;->access$1700(Lcom/arlib/floatingsearchview/FloatingSearchView;Z)V

    :cond_1
    return-void
.end method
