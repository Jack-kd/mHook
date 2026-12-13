.class Lcn/mhook/activity/editcfg/EditSetReturn$2;
.super Ljava/lang/Object;
.source "EditSetReturn.java"

# interfaces
.implements Landroid/view/View$OnFocusChangeListener;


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

    .line 49
    iput-object p1, p0, Lcn/mhook/activity/editcfg/EditSetReturn$2;->this$0:Lcn/mhook/activity/editcfg/EditSetReturn;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFocusChange(Landroid/view/View;Z)V
    .locals 0

    if-eqz p2, :cond_0

    .line 53
    iget-object p1, p0, Lcn/mhook/activity/editcfg/EditSetReturn$2;->this$0:Lcn/mhook/activity/editcfg/EditSetReturn;

    iget-object p1, p1, Lcn/mhook/activity/editcfg/EditSetReturn;->save:Landroid/view/View;

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    :cond_0
    return-void
.end method
