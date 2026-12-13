.class Lcom/arlib/floatingsearchview/util/view/MenuView$6;
.super Ljava/lang/Object;
.source "MenuView.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arlib/floatingsearchview/util/view/MenuView;->hideIfRoomItems(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arlib/floatingsearchview/util/view/MenuView;

.field final synthetic val$showAlwaysActionItem:Landroidx/appcompat/view/menu/MenuItemImpl;


# direct methods
.method constructor <init>(Lcom/arlib/floatingsearchview/util/view/MenuView;Landroidx/appcompat/view/menu/MenuItemImpl;)V
    .locals 0

    .line 304
    iput-object p1, p0, Lcom/arlib/floatingsearchview/util/view/MenuView$6;->this$0:Lcom/arlib/floatingsearchview/util/view/MenuView;

    iput-object p2, p0, Lcom/arlib/floatingsearchview/util/view/MenuView$6;->val$showAlwaysActionItem:Landroidx/appcompat/view/menu/MenuItemImpl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 308
    iget-object p1, p0, Lcom/arlib/floatingsearchview/util/view/MenuView$6;->this$0:Lcom/arlib/floatingsearchview/util/view/MenuView;

    invoke-static {p1}, Lcom/arlib/floatingsearchview/util/view/MenuView;->access$000(Lcom/arlib/floatingsearchview/util/view/MenuView;)Landroidx/appcompat/view/menu/MenuBuilder$Callback;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 309
    iget-object p1, p0, Lcom/arlib/floatingsearchview/util/view/MenuView$6;->this$0:Lcom/arlib/floatingsearchview/util/view/MenuView;

    invoke-static {p1}, Lcom/arlib/floatingsearchview/util/view/MenuView;->access$000(Lcom/arlib/floatingsearchview/util/view/MenuView;)Landroidx/appcompat/view/menu/MenuBuilder$Callback;

    move-result-object p1

    iget-object v0, p0, Lcom/arlib/floatingsearchview/util/view/MenuView$6;->this$0:Lcom/arlib/floatingsearchview/util/view/MenuView;

    invoke-static {v0}, Lcom/arlib/floatingsearchview/util/view/MenuView;->access$100(Lcom/arlib/floatingsearchview/util/view/MenuView;)Landroidx/appcompat/view/menu/MenuBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/arlib/floatingsearchview/util/view/MenuView$6;->val$showAlwaysActionItem:Landroidx/appcompat/view/menu/MenuItemImpl;

    invoke-interface {p1, v0, v1}, Landroidx/appcompat/view/menu/MenuBuilder$Callback;->onMenuItemSelected(Landroidx/appcompat/view/menu/MenuBuilder;Landroid/view/MenuItem;)Z

    :cond_0
    return-void
.end method
