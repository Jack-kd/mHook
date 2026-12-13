.class Lcn/mhook/protect/ProtectActivity$1;
.super Ljava/lang/Object;
.source "ProtectActivity.java"

# interfaces
.implements Lcn/mhook/npatch/IProgress;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/protect/ProtectActivity;->start()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/protect/ProtectActivity;


# direct methods
.method constructor <init>(Lcn/mhook/protect/ProtectActivity;)V
    .locals 0

    .line 556
    iput-object p1, p0, Lcn/mhook/protect/ProtectActivity$1;->this$0:Lcn/mhook/protect/ProtectActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public log(Ljava/lang/String;)V
    .locals 1

    .line 559
    iget-object v0, p0, Lcn/mhook/protect/ProtectActivity$1;->this$0:Lcn/mhook/protect/ProtectActivity;

    invoke-static {v0, p1}, Lcn/mhook/protect/ProtectActivity;->-$$Nest$mappendLog(Lcn/mhook/protect/ProtectActivity;Ljava/lang/String;)V

    return-void
.end method
