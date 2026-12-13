.class Lcom/arlib/floatingsearchview/FloatingSearchView$NavDrawerLeftMenuClickListener;
.super Ljava/lang/Object;
.source "FloatingSearchView.java"

# interfaces
.implements Lcom/arlib/floatingsearchview/FloatingSearchView$OnLeftMenuClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arlib/floatingsearchview/FloatingSearchView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "NavDrawerLeftMenuClickListener"
.end annotation


# instance fields
.field mDrawerLayout:Landroidx/drawerlayout/widget/DrawerLayout;

.field final synthetic this$0:Lcom/arlib/floatingsearchview/FloatingSearchView;


# direct methods
.method public constructor <init>(Lcom/arlib/floatingsearchview/FloatingSearchView;Landroidx/drawerlayout/widget/DrawerLayout;)V
    .locals 0

    .line 2054
    iput-object p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$NavDrawerLeftMenuClickListener;->this$0:Lcom/arlib/floatingsearchview/FloatingSearchView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2055
    iput-object p2, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$NavDrawerLeftMenuClickListener;->mDrawerLayout:Landroidx/drawerlayout/widget/DrawerLayout;

    return-void
.end method


# virtual methods
.method public onMenuClosed()V
    .locals 0

    return-void
.end method

.method public onMenuOpened()V
    .locals 2

    .line 2060
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$NavDrawerLeftMenuClickListener;->mDrawerLayout:Landroidx/drawerlayout/widget/DrawerLayout;

    const v1, 0x800003

    invoke-virtual {v0, v1}, Landroidx/drawerlayout/widget/DrawerLayout;->openDrawer(I)V

    return-void
.end method
