.class Lcom/arlib/floatingsearchview/FloatingSearchView$4;
.super Ljava/lang/Object;
.source "FloatingSearchView.java"

# interfaces
.implements Lcom/arlib/floatingsearchview/util/view/MenuView$OnVisibleWidthChangedListener;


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

    .line 588
    iput-object p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$4;->this$0:Lcom/arlib/floatingsearchview/FloatingSearchView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemsMenuVisibleWidthChanged(I)V
    .locals 1

    .line 591
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$4;->this$0:Lcom/arlib/floatingsearchview/FloatingSearchView;

    invoke-static {v0, p1}, Lcom/arlib/floatingsearchview/FloatingSearchView;->access$800(Lcom/arlib/floatingsearchview/FloatingSearchView;I)V

    return-void
.end method
