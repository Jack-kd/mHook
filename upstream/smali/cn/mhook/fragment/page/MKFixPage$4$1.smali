.class Lcn/mhook/fragment/page/MKFixPage$4$1;
.super Ljava/lang/Object;
.source "MKFixPage.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/page/MKFixPage$4;->onItemChildClick(Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcn/mhook/fragment/page/MKFixPage$4;

.field final synthetic val$descs:[Ljava/lang/String;

.field final synthetic val$items:[Ljava/lang/String;

.field final synthetic val$pkg:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcn/mhook/fragment/page/MKFixPage$4;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 125
    iput-object p1, p0, Lcn/mhook/fragment/page/MKFixPage$4$1;->this$1:Lcn/mhook/fragment/page/MKFixPage$4;

    iput-object p2, p0, Lcn/mhook/fragment/page/MKFixPage$4$1;->val$pkg:Ljava/lang/String;

    iput-object p3, p0, Lcn/mhook/fragment/page/MKFixPage$4$1;->val$items:[Ljava/lang/String;

    iput-object p4, p0, Lcn/mhook/fragment/page/MKFixPage$4$1;->val$descs:[Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    .line 128
    iget-object v0, p0, Lcn/mhook/fragment/page/MKFixPage$4$1;->val$pkg:Ljava/lang/String;

    invoke-static {v0, p2}, Lcn/mhook/activity/mkfix/MK;->setCheck(Ljava/lang/String;I)V

    .line 129
    iget-object v0, p0, Lcn/mhook/fragment/page/MKFixPage$4$1;->this$1:Lcn/mhook/fragment/page/MKFixPage$4;

    iget-object v0, v0, Lcn/mhook/fragment/page/MKFixPage$4;->this$0:Lcn/mhook/fragment/page/MKFixPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/MKFixPage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/MKFixPage;)Landroid/app/Activity;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "\u5df2\u9009\u62e9: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcn/mhook/fragment/page/MKFixPage$4$1;->val$items:[Ljava/lang/String;

    aget-object v2, v2, p2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcn/mhook/fragment/page/MKFixPage$4$1;->val$descs:[Ljava/lang/String;

    aget-object p2, v2, p2

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, p2}, Lcn/mhook/widget/GlassToast;->success(Landroid/content/Context;Ljava/lang/String;)V

    .line 130
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method
