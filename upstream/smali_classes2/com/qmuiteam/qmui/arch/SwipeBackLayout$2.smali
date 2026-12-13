.class Lcom/qmuiteam/qmui/arch/SwipeBackLayout$2;
.super Ljava/lang/Object;
.source "SwipeBackLayout.java"

# interfaces
.implements Lcom/qmuiteam/qmui/arch/SwipeBackLayout$ListenerRemover;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->addSwipeListener(Lcom/qmuiteam/qmui/arch/SwipeBackLayout$SwipeListener;)Lcom/qmuiteam/qmui/arch/SwipeBackLayout$ListenerRemover;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/qmuiteam/qmui/arch/SwipeBackLayout;

.field final synthetic val$listener:Lcom/qmuiteam/qmui/arch/SwipeBackLayout$SwipeListener;


# direct methods
.method constructor <init>(Lcom/qmuiteam/qmui/arch/SwipeBackLayout;Lcom/qmuiteam/qmui/arch/SwipeBackLayout$SwipeListener;)V
    .locals 0

    .line 211
    iput-object p1, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout$2;->this$0:Lcom/qmuiteam/qmui/arch/SwipeBackLayout;

    iput-object p2, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout$2;->val$listener:Lcom/qmuiteam/qmui/arch/SwipeBackLayout$SwipeListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public remove()V
    .locals 2

    .line 214
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout$2;->this$0:Lcom/qmuiteam/qmui/arch/SwipeBackLayout;

    invoke-static {v0}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->access$000(Lcom/qmuiteam/qmui/arch/SwipeBackLayout;)Ljava/util/List;

    move-result-object v0

    iget-object v1, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout$2;->val$listener:Lcom/qmuiteam/qmui/arch/SwipeBackLayout$SwipeListener;

    invoke-interface {v0, v1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    return-void
.end method
