.class Lcn/mhook/activity/dump/DumpActivity$6;
.super Ljava/lang/Object;
.source "DumpActivity.java"

# interfaces
.implements Lcom/arlib/floatingsearchview/FloatingSearchView$OnQueryChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/dump/DumpActivity;->initListView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/activity/dump/DumpActivity;


# direct methods
.method constructor <init>(Lcn/mhook/activity/dump/DumpActivity;)V
    .locals 0

    .line 158
    iput-object p1, p0, Lcn/mhook/activity/dump/DumpActivity$6;->this$0:Lcn/mhook/activity/dump/DumpActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSearchTextChanged(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 161
    iget-object p1, p0, Lcn/mhook/activity/dump/DumpActivity$6;->this$0:Lcn/mhook/activity/dump/DumpActivity;

    invoke-static {p1, p2}, Lcn/mhook/activity/dump/DumpActivity;->-$$Nest$minitList(Lcn/mhook/activity/dump/DumpActivity;Ljava/lang/String;)V

    return-void
.end method
