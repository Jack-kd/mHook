.class Lcom/lxj/xpermission/XPermission$1;
.super Ljava/lang/Object;
.source "XPermission.java"

# interfaces
.implements Lcom/lxj/xpermission/XPermission$OnRationaleListener$ShouldRequest;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lxj/xpermission/XPermission;->rationale(Landroid/app/Activity;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/lxj/xpermission/XPermission;


# direct methods
.method constructor <init>(Lcom/lxj/xpermission/XPermission;)V
    .locals 0

    .line 307
    iput-object p1, p0, Lcom/lxj/xpermission/XPermission$1;->this$0:Lcom/lxj/xpermission/XPermission;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public again(Z)V
    .locals 0

    if-eqz p1, :cond_0

    .line 311
    iget-object p1, p0, Lcom/lxj/xpermission/XPermission$1;->this$0:Lcom/lxj/xpermission/XPermission;

    invoke-static {p1}, Lcom/lxj/xpermission/XPermission;->access$000(Lcom/lxj/xpermission/XPermission;)V

    return-void

    .line 313
    :cond_0
    iget-object p1, p0, Lcom/lxj/xpermission/XPermission$1;->this$0:Lcom/lxj/xpermission/XPermission;

    invoke-static {p1}, Lcom/lxj/xpermission/XPermission;->access$100(Lcom/lxj/xpermission/XPermission;)V

    return-void
.end method
