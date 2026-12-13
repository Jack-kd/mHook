.class Lcn/mhook/activity/editcfg/EditSetReturn$1;
.super Ljava/lang/Object;
.source "EditSetReturn.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/editcfg/EditSetReturn;->onCreate(Landroid/os/Bundle;)V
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

    .line 30
    iput-object p1, p0, Lcn/mhook/activity/editcfg/EditSetReturn$1;->this$0:Lcn/mhook/activity/editcfg/EditSetReturn;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 33
    iget-object p1, p0, Lcn/mhook/activity/editcfg/EditSetReturn$1;->this$0:Lcn/mhook/activity/editcfg/EditSetReturn;

    invoke-virtual {p1}, Lcn/mhook/activity/editcfg/EditSetReturn;->finish()V

    return-void
.end method
