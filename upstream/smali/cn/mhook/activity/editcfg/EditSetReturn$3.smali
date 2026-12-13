.class Lcn/mhook/activity/editcfg/EditSetReturn$3;
.super Ljava/lang/Object;
.source "EditSetReturn.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/editcfg/EditSetReturn;->initView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/activity/editcfg/EditSetReturn;


# direct methods
.method constructor <init>(Lcn/mhook/activity/editcfg/EditSetReturn;)V
    .locals 0

    .line 76
    iput-object p1, p0, Lcn/mhook/activity/editcfg/EditSetReturn$3;->this$0:Lcn/mhook/activity/editcfg/EditSetReturn;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 79
    iget-object p1, p0, Lcn/mhook/activity/editcfg/EditSetReturn$3;->this$0:Lcn/mhook/activity/editcfg/EditSetReturn;

    invoke-static {p1}, Lcn/mhook/activity/editcfg/EditSetReturn;->-$$Nest$mputData(Lcn/mhook/activity/editcfg/EditSetReturn;)V

    return-void
.end method
