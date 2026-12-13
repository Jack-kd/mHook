.class Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage$8;
.super Ljava/lang/Object;
.source "ConsolePageBuilder.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->card(Ljava/io/File;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;

.field final synthetic val$f:Ljava/io/File;


# direct methods
.method constructor <init>(Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;Ljava/io/File;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 364
    iput-object p1, p0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage$8;->this$0:Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;

    iput-object p2, p0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage$8;->val$f:Ljava/io/File;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 368
    iget-object p1, p0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage$8;->this$0:Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;

    iget-object p1, p1, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->a:Landroid/app/Activity;

    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage$8;->val$f:Ljava/io/File;

    invoke-static {v1}, Lcn/mhook/fragment/ConsolePageBuilder$ConsolePage;->-$$Nest$smpathOf(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {p1, v0}, Lcn/mhook/fragment/ConsolePageBuilder;->-$$Nest$smopenFile(Landroid/app/Activity;Ljava/io/File;)V

    return-void
.end method
