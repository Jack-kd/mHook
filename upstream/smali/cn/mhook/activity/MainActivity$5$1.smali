.class Lcn/mhook/activity/MainActivity$5$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/MainActivity$5;->onClick(Lcn/mhook/fragment/NavEntry;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcn/mhook/activity/MainActivity$5;

.field final synthetic val$entry:Lcn/mhook/fragment/NavEntry;


# direct methods
.method constructor <init>(Lcn/mhook/activity/MainActivity$5;Lcn/mhook/fragment/NavEntry;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 220
    iput-object p1, p0, Lcn/mhook/activity/MainActivity$5$1;->this$1:Lcn/mhook/activity/MainActivity$5;

    iput-object p2, p0, Lcn/mhook/activity/MainActivity$5$1;->val$entry:Lcn/mhook/fragment/NavEntry;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 223
    iget-object v0, p0, Lcn/mhook/activity/MainActivity$5$1;->this$1:Lcn/mhook/activity/MainActivity$5;

    iget-object v0, v0, Lcn/mhook/activity/MainActivity$5;->this$0:Lcn/mhook/activity/MainActivity;

    iget-object v1, p0, Lcn/mhook/activity/MainActivity$5$1;->val$entry:Lcn/mhook/fragment/NavEntry;

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Lcn/mhook/activity/MainActivity;->-$$Nest$mopenEntry(Lcn/mhook/activity/MainActivity;Lcn/mhook/fragment/NavEntry;Z)V

    return-void
.end method
