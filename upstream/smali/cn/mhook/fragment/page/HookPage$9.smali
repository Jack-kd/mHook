.class Lcn/mhook/fragment/page/HookPage$9;
.super Ljava/lang/Object;
.source "HookPage.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/page/HookPage;->initSelectBar()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/fragment/page/HookPage;


# direct methods
.method constructor <init>(Lcn/mhook/fragment/page/HookPage;)V
    .locals 0

    .line 165
    iput-object p1, p0, Lcn/mhook/fragment/page/HookPage$9;->this$0:Lcn/mhook/fragment/page/HookPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 168
    iget-object p1, p0, Lcn/mhook/fragment/page/HookPage$9;->this$0:Lcn/mhook/fragment/page/HookPage;

    invoke-static {p1}, Lcn/mhook/fragment/page/HookPage;->-$$Nest$mdeleteSelected(Lcn/mhook/fragment/page/HookPage;)V

    return-void
.end method
