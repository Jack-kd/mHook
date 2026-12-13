.class Lcn/mhook/rpgmv/RpgmvActivity$5$1;
.super Ljava/lang/Object;
.source "RpgmvActivity.java"

# interfaces
.implements Lcn/mhook/rpgmv/RpgmvPayload$Progress;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/rpgmv/RpgmvActivity$5;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcn/mhook/rpgmv/RpgmvActivity$5;


# direct methods
.method constructor <init>(Lcn/mhook/rpgmv/RpgmvActivity$5;)V
    .locals 0

    .line 247
    iput-object p1, p0, Lcn/mhook/rpgmv/RpgmvActivity$5$1;->this$1:Lcn/mhook/rpgmv/RpgmvActivity$5;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public log(Ljava/lang/String;)V
    .locals 3

    .line 250
    iget-object v0, p0, Lcn/mhook/rpgmv/RpgmvActivity$5$1;->this$1:Lcn/mhook/rpgmv/RpgmvActivity$5;

    iget-object v0, v0, Lcn/mhook/rpgmv/RpgmvActivity$5;->this$0:Lcn/mhook/rpgmv/RpgmvActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "  "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcn/mhook/rpgmv/RpgmvActivity;->-$$Nest$mlog(Lcn/mhook/rpgmv/RpgmvActivity;Ljava/lang/String;)V

    return-void
.end method
