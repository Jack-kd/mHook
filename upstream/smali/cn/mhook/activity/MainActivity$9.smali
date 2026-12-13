.class Lcn/mhook/activity/MainActivity$9;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/MainActivity;->showXpNotice(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/activity/MainActivity;

.field final synthetic val$page:I


# direct methods
.method constructor <init>(Lcn/mhook/activity/MainActivity;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 428
    iput-object p1, p0, Lcn/mhook/activity/MainActivity$9;->this$0:Lcn/mhook/activity/MainActivity;

    iput p2, p0, Lcn/mhook/activity/MainActivity$9;->val$page:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 431
    iget-object v0, p0, Lcn/mhook/activity/MainActivity$9;->this$0:Lcn/mhook/activity/MainActivity;

    iget v1, p0, Lcn/mhook/activity/MainActivity$9;->val$page:I

    invoke-virtual {v0, v1}, Lcn/mhook/activity/MainActivity;->openInlinePage(I)V

    return-void
.end method
