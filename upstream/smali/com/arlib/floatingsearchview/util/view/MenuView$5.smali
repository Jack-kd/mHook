.class Lcom/arlib/floatingsearchview/util/view/MenuView$5;
.super Ljava/lang/Object;
.source "MenuView.java"

# interfaces
.implements Lcom/arlib/floatingsearchview/util/view/MenuView$MenuItemImplPredicate;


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


# direct methods
.method constructor <init>(Lcom/arlib/floatingsearchview/util/view/MenuView;)V
    .locals 0

    .line 284
    iput-object p1, p0, Lcom/arlib/floatingsearchview/util/view/MenuView$5;->this$0:Lcom/arlib/floatingsearchview/util/view/MenuView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public apply(Landroidx/appcompat/view/menu/MenuItemImpl;)Z
    .locals 1

    .line 287
    invoke-virtual {p1}, Landroidx/appcompat/view/menu/MenuItemImpl;->getIcon()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Landroidx/appcompat/view/menu/MenuItemImpl;->requiresActionButton()Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method
