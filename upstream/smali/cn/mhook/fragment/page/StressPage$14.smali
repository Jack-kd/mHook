.class Lcn/mhook/fragment/page/StressPage$14;
.super Ljava/lang/Object;
.source "StressPage.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/page/StressPage;->confirmCancel(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/fragment/page/StressPage;

.field final synthetic val$id:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcn/mhook/fragment/page/StressPage;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 767
    iput-object p1, p0, Lcn/mhook/fragment/page/StressPage$14;->this$0:Lcn/mhook/fragment/page/StressPage;

    iput-object p2, p0, Lcn/mhook/fragment/page/StressPage$14;->val$id:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 770
    iget-object p1, p0, Lcn/mhook/fragment/page/StressPage$14;->this$0:Lcn/mhook/fragment/page/StressPage;

    iget-object p2, p0, Lcn/mhook/fragment/page/StressPage$14;->val$id:Ljava/lang/String;

    invoke-static {p1, p2}, Lcn/mhook/fragment/page/StressPage;->-$$Nest$mdoCancel(Lcn/mhook/fragment/page/StressPage;Ljava/lang/String;)V

    return-void
.end method
