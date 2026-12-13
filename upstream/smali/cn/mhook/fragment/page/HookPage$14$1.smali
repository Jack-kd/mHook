.class Lcn/mhook/fragment/page/HookPage$14$1;
.super Ljava/lang/Object;
.source "HookPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/page/HookPage$14;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcn/mhook/fragment/page/HookPage$14;

.field final synthetic val$json:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcn/mhook/fragment/page/HookPage$14;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 322
    iput-object p1, p0, Lcn/mhook/fragment/page/HookPage$14$1;->this$1:Lcn/mhook/fragment/page/HookPage$14;

    iput-object p2, p0, Lcn/mhook/fragment/page/HookPage$14$1;->val$json:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 325
    iget-object v0, p0, Lcn/mhook/fragment/page/HookPage$14$1;->this$1:Lcn/mhook/fragment/page/HookPage$14;

    iget-object v0, v0, Lcn/mhook/fragment/page/HookPage$14;->this$0:Lcn/mhook/fragment/page/HookPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/HookPage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/HookPage;)Landroid/app/Activity;

    move-result-object v0

    iget-object v1, p0, Lcn/mhook/fragment/page/HookPage$14$1;->val$json:Ljava/lang/String;

    new-instance v2, Lcn/mhook/fragment/page/HookPage$14$1$1;

    invoke-direct {v2, p0}, Lcn/mhook/fragment/page/HookPage$14$1$1;-><init>(Lcn/mhook/fragment/page/HookPage$14$1;)V

    invoke-static {v0, v1, v2}, Lcn/mhook/activity/hook/HookImport;->importFromJson(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method
