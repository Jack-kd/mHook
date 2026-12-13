.class Lcn/mhook/fragment/page/DumpPage$5;
.super Ljava/lang/Object;
.source "DumpPage.java"

# interfaces
.implements Lcom/arlib/floatingsearchview/FloatingSearchView$OnQueryChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/page/DumpPage;->initListView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/fragment/page/DumpPage;


# direct methods
.method constructor <init>(Lcn/mhook/fragment/page/DumpPage;)V
    .locals 0

    .line 177
    iput-object p1, p0, Lcn/mhook/fragment/page/DumpPage$5;->this$0:Lcn/mhook/fragment/page/DumpPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSearchTextChanged(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 180
    iget-object p1, p0, Lcn/mhook/fragment/page/DumpPage$5;->this$0:Lcn/mhook/fragment/page/DumpPage;

    invoke-static {p1, p2}, Lcn/mhook/fragment/page/DumpPage;->-$$Nest$minitList(Lcn/mhook/fragment/page/DumpPage;Ljava/lang/String;)V

    return-void
.end method
