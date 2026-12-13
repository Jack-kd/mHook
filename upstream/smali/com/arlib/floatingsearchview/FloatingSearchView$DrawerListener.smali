.class Lcom/arlib/floatingsearchview/FloatingSearchView$DrawerListener;
.super Ljava/lang/Object;
.source "FloatingSearchView.java"

# interfaces
.implements Landroidx/drawerlayout/widget/DrawerLayout$DrawerListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arlib/floatingsearchview/FloatingSearchView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "DrawerListener"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arlib/floatingsearchview/FloatingSearchView;


# direct methods
.method private constructor <init>(Lcom/arlib/floatingsearchview/FloatingSearchView;)V
    .locals 0

    .line 2028
    iput-object p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$DrawerListener;->this$0:Lcom/arlib/floatingsearchview/FloatingSearchView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/arlib/floatingsearchview/FloatingSearchView;Lcom/arlib/floatingsearchview/FloatingSearchView$1;)V
    .locals 0

    .line 2028
    invoke-direct {p0, p1}, Lcom/arlib/floatingsearchview/FloatingSearchView$DrawerListener;-><init>(Lcom/arlib/floatingsearchview/FloatingSearchView;)V

    return-void
.end method


# virtual methods
.method public onDrawerClosed(Landroid/view/View;)V
    .locals 0

    return-void
.end method

.method public onDrawerOpened(Landroid/view/View;)V
    .locals 0

    return-void
.end method

.method public onDrawerSlide(Landroid/view/View;F)V
    .locals 0

    .line 2031
    iget-object p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$DrawerListener;->this$0:Lcom/arlib/floatingsearchview/FloatingSearchView;

    invoke-virtual {p1, p2}, Lcom/arlib/floatingsearchview/FloatingSearchView;->setMenuIconProgress(F)V

    return-void
.end method

.method public onDrawerStateChanged(I)V
    .locals 0

    return-void
.end method
