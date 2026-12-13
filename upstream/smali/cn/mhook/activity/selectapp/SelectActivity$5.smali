.class Lcn/mhook/activity/selectapp/SelectActivity$5;
.super Ljava/lang/Object;
.source "SelectActivity.java"

# interfaces
.implements Lcom/arlib/floatingsearchview/FloatingSearchView$OnQueryChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/selectapp/SelectActivity;->initListView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/activity/selectapp/SelectActivity;


# direct methods
.method constructor <init>(Lcn/mhook/activity/selectapp/SelectActivity;)V
    .locals 0

    .line 95
    iput-object p1, p0, Lcn/mhook/activity/selectapp/SelectActivity$5;->this$0:Lcn/mhook/activity/selectapp/SelectActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSearchTextChanged(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 98
    iget-object p1, p0, Lcn/mhook/activity/selectapp/SelectActivity$5;->this$0:Lcn/mhook/activity/selectapp/SelectActivity;

    invoke-static {p1, p2}, Lcn/mhook/activity/selectapp/SelectActivity;->-$$Nest$minitList(Lcn/mhook/activity/selectapp/SelectActivity;Ljava/lang/String;)V

    return-void
.end method
