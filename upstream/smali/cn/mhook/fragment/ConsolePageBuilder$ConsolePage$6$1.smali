.class Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage$6$1;
.super Ljava/lang/Object;
.source "ConsolePageBuilder.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage$6;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage$6;

.field final synthetic val$files:Ljava/util/List;


# direct methods
.method constructor <init>(Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage$6;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 266
    iput-object p1, p0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage$6$1;->this$1:Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage$6;

    iput-object p2, p0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage$6$1;->val$files:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 269
    iget-object v0, p0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage$6$1;->this$1:Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage$6;

    iget-object v0, v0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage$6;->this$0:Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->scanning:Z

    .line 270
    iget-object v0, p0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage$6$1;->this$1:Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage$6;

    iget-object v0, v0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage$6;->this$0:Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;

    iget-object v1, p0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage$6$1;->val$files:Ljava/util/List;

    invoke-static {v0, v1}, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->-$$Nest$mapply(Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;Ljava/util/List;)V

    .line 271
    iget-object v0, p0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage$6$1;->this$1:Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage$6;

    iget-object v0, v0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage$6;->this$0:Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;

    invoke-static {v0}, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->-$$Nest$mfinishManual(Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;)V

    return-void
.end method
