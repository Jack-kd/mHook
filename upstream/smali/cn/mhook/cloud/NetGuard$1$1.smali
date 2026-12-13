.class Lcn/mhook/cloud/NetGuard$1$1;
.super Ljava/lang/Object;
.source "NetGuard.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/cloud/NetGuard$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/cloud/NetGuard$1;


# direct methods
.method constructor <init>(Lcn/mhook/cloud/NetGuard$1;)V
    .locals 0

    .line 91
    iput-object p1, p0, Lcn/mhook/cloud/NetGuard$1$1;->this$0:Lcn/mhook/cloud/NetGuard$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 0

    .line 94
    invoke-static {}, Lcn/mhook/cloud/NetGuard;->-$$Nest$smkillNow()V

    return-void
.end method
