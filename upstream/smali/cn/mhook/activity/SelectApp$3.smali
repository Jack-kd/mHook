.class Lcn/mhook/activity/SelectApp$3;
.super Ljava/lang/Object;
.source "SelectApp.java"

# interfaces
.implements Lcom/arlib/floatingsearchview/FloatingSearchView$OnQueryChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/SelectApp;->initListView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/activity/SelectApp;


# direct methods
.method constructor <init>(Lcn/mhook/activity/SelectApp;)V
    .locals 0

    .line 83
    iput-object p1, p0, Lcn/mhook/activity/SelectApp$3;->this$0:Lcn/mhook/activity/SelectApp;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSearchTextChanged(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 86
    iget-object p1, p0, Lcn/mhook/activity/SelectApp$3;->this$0:Lcn/mhook/activity/SelectApp;

    invoke-static {p1, p2}, Lcn/mhook/activity/SelectApp;->-$$Nest$minitList(Lcn/mhook/activity/SelectApp;Ljava/lang/String;)V

    return-void
.end method
