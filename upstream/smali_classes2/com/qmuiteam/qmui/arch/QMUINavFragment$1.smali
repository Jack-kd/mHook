.class Lcom/qmuiteam/qmui/arch/QMUINavFragment$1;
.super Ljava/lang/Object;
.source "QMUINavFragment.java"

# interfaces
.implements Landroidx/fragment/app/FragmentManager$OnBackStackChangedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/qmuiteam/qmui/arch/QMUINavFragment;->onAttach(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/qmuiteam/qmui/arch/QMUINavFragment;


# direct methods
.method constructor <init>(Lcom/qmuiteam/qmui/arch/QMUINavFragment;)V
    .locals 0

    .line 50
    iput-object p1, p0, Lcom/qmuiteam/qmui/arch/QMUINavFragment$1;->this$0:Lcom/qmuiteam/qmui/arch/QMUINavFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onBackStackChanged()V
    .locals 3

    .line 53
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/QMUINavFragment$1;->this$0:Lcom/qmuiteam/qmui/arch/QMUINavFragment;

    invoke-virtual {v0}, Lcom/qmuiteam/qmui/arch/QMUINavFragment;->getParentFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;

    move-result-object v0

    iget-object v1, p0, Lcom/qmuiteam/qmui/arch/QMUINavFragment$1;->this$0:Lcom/qmuiteam/qmui/arch/QMUINavFragment;

    .line 54
    invoke-virtual {v1}, Lcom/qmuiteam/qmui/arch/QMUINavFragment;->getChildFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/fragment/app/FragmentManager;->getBackStackEntryCount()I

    move-result v1

    const/4 v2, 0x1

    if-le v1, v2, :cond_0

    iget-object v1, p0, Lcom/qmuiteam/qmui/arch/QMUINavFragment$1;->this$0:Lcom/qmuiteam/qmui/arch/QMUINavFragment;

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {v0, v1}, Landroidx/fragment/app/FragmentTransaction;->setPrimaryNavigationFragment(Landroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object v0

    .line 55
    invoke-virtual {v0}, Landroidx/fragment/app/FragmentTransaction;->commit()I

    return-void
.end method
