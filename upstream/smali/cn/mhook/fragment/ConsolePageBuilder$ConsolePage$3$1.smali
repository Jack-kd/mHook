.class Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage$3$1;
.super Ljava/lang/Object;
.source "ConsolePageBuilder.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage$3;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage$3;


# direct methods
.method constructor <init>(Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage$3;)V
    .locals 0

    .line 174
    iput-object p1, p0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage$3$1;->this$1:Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage$3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 177
    iget-object v0, p0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage$3$1;->this$1:Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage$3;

    iget-object v0, v0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage$3;->this$0:Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->accountLoading:Z

    .line 178
    iget-object v0, p0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage$3$1;->this$1:Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage$3;

    iget-object v0, v0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage$3;->this$0:Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iput-wide v1, v0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->lastAccountAt:J

    .line 179
    iget-object v0, p0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage$3$1;->this$1:Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage$3;

    iget-object v0, v0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage$3;->this$0:Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;

    invoke-static {v0}, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->-$$Nest$mbindAccountTexts(Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;)V

    return-void
.end method
