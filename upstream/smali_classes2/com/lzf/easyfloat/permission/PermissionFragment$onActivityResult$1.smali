.class final Lcom/lzf/easyfloat/permission/PermissionFragment$onActivityResult$1;
.super Ljava/lang/Object;
.source "PermissionFragment.kt"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lzf/easyfloat/permission/PermissionFragment;->onActivityResult(IILandroid/content/Intent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000\u0008\n\u0000\n\u0002\u0010\u0002\n\u0000\u0010\u0000\u001a\u00020\u0001H\n\u00a2\u0006\u0002\u0008\u0002"
    }
    d2 = {
        "<anonymous>",
        "",
        "run"
    }
    k = 0x3
    mv = {
        0x1,
        0x1,
        0xf
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/lzf/easyfloat/permission/PermissionFragment;


# direct methods
.method constructor <init>(Lcom/lzf/easyfloat/permission/PermissionFragment;)V
    .locals 0

    iput-object p1, p0, Lcom/lzf/easyfloat/permission/PermissionFragment$onActivityResult$1;->this$0:Lcom/lzf/easyfloat/permission/PermissionFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 42
    iget-object v0, p0, Lcom/lzf/easyfloat/permission/PermissionFragment$onActivityResult$1;->this$0:Lcom/lzf/easyfloat/permission/PermissionFragment;

    invoke-virtual {v0}, Lcom/lzf/easyfloat/permission/PermissionFragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 43
    check-cast v0, Landroid/content/Context;

    invoke-static {v0}, Lcom/lzf/easyfloat/permission/PermissionUtils;->checkPermission(Landroid/content/Context;)Z

    move-result v0

    .line 44
    sget-object v1, Lcom/lzf/easyfloat/utils/Logger;->INSTANCE:Lcom/lzf/easyfloat/utils/Logger;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "PermissionFragment onActivityResult: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/lzf/easyfloat/utils/Logger;->i(Ljava/lang/Object;)V

    .line 46
    invoke-static {}, Lcom/lzf/easyfloat/permission/PermissionFragment;->access$getOnPermissionResult$cp()Lcom/lzf/easyfloat/interfaces/OnPermissionResult;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-interface {v1, v0}, Lcom/lzf/easyfloat/interfaces/OnPermissionResult;->permissionResult(Z)V

    .line 48
    :cond_0
    iget-object v0, p0, Lcom/lzf/easyfloat/permission/PermissionFragment$onActivityResult$1;->this$0:Lcom/lzf/easyfloat/permission/PermissionFragment;

    invoke-virtual {v0}, Lcom/lzf/easyfloat/permission/PermissionFragment;->getFragmentManager()Landroid/app/FragmentManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/FragmentManager;->beginTransaction()Landroid/app/FragmentTransaction;

    move-result-object v0

    iget-object v1, p0, Lcom/lzf/easyfloat/permission/PermissionFragment$onActivityResult$1;->this$0:Lcom/lzf/easyfloat/permission/PermissionFragment;

    check-cast v1, Landroid/app/Fragment;

    invoke-virtual {v0, v1}, Landroid/app/FragmentTransaction;->remove(Landroid/app/Fragment;)Landroid/app/FragmentTransaction;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/FragmentTransaction;->commitAllowingStateLoss()I

    :cond_1
    return-void
.end method
