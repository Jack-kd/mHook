.class Lcn/mhook/activity/MainActivity$15;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/MainActivity;->showSearch()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/activity/MainActivity;

.field final synthetic val$dialog:Landroid/app/AlertDialog;

.field final synthetic val$shown:Ljava/util/List;


# direct methods
.method constructor <init>(Lcn/mhook/activity/MainActivity;Ljava/util/List;Landroid/app/AlertDialog;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 730
    iput-object p1, p0, Lcn/mhook/activity/MainActivity$15;->this$0:Lcn/mhook/activity/MainActivity;

    iput-object p2, p0, Lcn/mhook/activity/MainActivity$15;->val$shown:Ljava/util/List;

    iput-object p3, p0, Lcn/mhook/activity/MainActivity$15;->val$dialog:Landroid/app/AlertDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    if-ltz p3, :cond_1

    .line 733
    iget-object p1, p0, Lcn/mhook/activity/MainActivity$15;->val$shown:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-lt p3, p1, :cond_0

    goto :goto_0

    .line 736
    :cond_0
    iget-object p1, p0, Lcn/mhook/activity/MainActivity$15;->val$shown:Ljava/util/List;

    invoke-interface {p1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcn/mhook/fragment/NavEntry;

    .line 737
    iget-object p2, p0, Lcn/mhook/activity/MainActivity$15;->val$dialog:Landroid/app/AlertDialog;

    invoke-virtual {p2}, Landroid/app/AlertDialog;->dismiss()V

    .line 738
    iget-object p2, p0, Lcn/mhook/activity/MainActivity$15;->this$0:Lcn/mhook/activity/MainActivity;

    const/4 p3, 0x1

    invoke-static {p2, p1, p3}, Lcn/mhook/activity/MainActivity;->-$$Nest$mopenEntry(Lcn/mhook/activity/MainActivity;Lcn/mhook/fragment/NavEntry;Z)V

    :cond_1
    :goto_0
    return-void
.end method
