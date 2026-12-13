.class Lcn/mhook/activity/MainActivity$8;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/MainActivity;->buildXpBanner(I)Landroid/view/View;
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

    .line 409
    iput-object p1, p0, Lcn/mhook/activity/MainActivity$8;->this$0:Lcn/mhook/activity/MainActivity;

    iput p2, p0, Lcn/mhook/activity/MainActivity$8;->val$page:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 412
    iget-object p1, p0, Lcn/mhook/activity/MainActivity$8;->this$0:Lcn/mhook/activity/MainActivity;

    iget v0, p0, Lcn/mhook/activity/MainActivity$8;->val$page:I

    invoke-static {p1, v0}, Lcn/mhook/activity/MainActivity;->-$$Nest$mshowXpNotice(Lcn/mhook/activity/MainActivity;I)V

    return-void
.end method
