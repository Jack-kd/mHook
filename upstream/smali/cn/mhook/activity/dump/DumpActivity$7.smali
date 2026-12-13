.class Lcn/mhook/activity/dump/DumpActivity$7;
.super Ljava/lang/Object;
.source "DumpActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/dump/DumpActivity;->dumpNow(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/activity/dump/DumpActivity;


# direct methods
.method constructor <init>(Lcn/mhook/activity/dump/DumpActivity;)V
    .locals 0

    .line 197
    iput-object p1, p0, Lcn/mhook/activity/dump/DumpActivity$7;->this$0:Lcn/mhook/activity/dump/DumpActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 200
    iget-object v0, p0, Lcn/mhook/activity/dump/DumpActivity$7;->this$0:Lcn/mhook/activity/dump/DumpActivity;

    const-string v1, ""

    invoke-static {v0, v1}, Lcn/mhook/activity/dump/DumpActivity;->-$$Nest$minitList(Lcn/mhook/activity/dump/DumpActivity;Ljava/lang/String;)V

    return-void
.end method
