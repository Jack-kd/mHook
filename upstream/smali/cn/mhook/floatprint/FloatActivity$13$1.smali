.class Lcn/mhook/floatprint/FloatActivity$13$1;
.super Ljava/lang/Object;
.source "FloatActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/floatprint/FloatActivity$13;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcn/mhook/floatprint/FloatActivity$13;


# direct methods
.method constructor <init>(Lcn/mhook/floatprint/FloatActivity$13;)V
    .locals 0

    .line 320
    iput-object p1, p0, Lcn/mhook/floatprint/FloatActivity$13$1;->this$1:Lcn/mhook/floatprint/FloatActivity$13;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 323
    iget-object v0, p0, Lcn/mhook/floatprint/FloatActivity$13$1;->this$1:Lcn/mhook/floatprint/FloatActivity$13;

    iget-object v0, v0, Lcn/mhook/floatprint/FloatActivity$13;->this$0:Lcn/mhook/floatprint/FloatActivity;

    invoke-static {v0}, Lcn/mhook/floatprint/FloatActivity;->-$$Nest$fgetstop(Lcn/mhook/floatprint/FloatActivity;)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_0

    .line 324
    iget-object v0, p0, Lcn/mhook/floatprint/FloatActivity$13$1;->this$1:Lcn/mhook/floatprint/FloatActivity$13;

    iget-object v0, v0, Lcn/mhook/floatprint/FloatActivity$13;->this$0:Lcn/mhook/floatprint/FloatActivity;

    invoke-static {v0}, Lcn/mhook/floatprint/FloatActivity;->-$$Nest$fgetadapter(Lcn/mhook/floatprint/FloatActivity;)Lcn/mhook/floatprint/log/FloatPrintLogAdapter;

    move-result-object v0

    invoke-virtual {v0}, Lcn/mhook/floatprint/log/FloatPrintLogAdapter;->notifyDataSetChanged()V

    .line 325
    iget-object v0, p0, Lcn/mhook/floatprint/FloatActivity$13$1;->this$1:Lcn/mhook/floatprint/FloatActivity$13;

    iget-object v0, v0, Lcn/mhook/floatprint/FloatActivity$13;->this$0:Lcn/mhook/floatprint/FloatActivity;

    invoke-static {v0}, Lcn/mhook/floatprint/FloatActivity;->-$$Nest$fgetrecyclerView(Lcn/mhook/floatprint/FloatActivity;)Landroidx/recyclerview/widget/RecyclerView;

    move-result-object v0

    iget-object v1, p0, Lcn/mhook/floatprint/FloatActivity$13$1;->this$1:Lcn/mhook/floatprint/FloatActivity$13;

    iget-object v1, v1, Lcn/mhook/floatprint/FloatActivity$13;->this$0:Lcn/mhook/floatprint/FloatActivity;

    invoke-static {v1}, Lcn/mhook/floatprint/FloatActivity;->-$$Nest$fgetdatas(Lcn/mhook/floatprint/FloatActivity;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->scrollToPosition(I)V

    :cond_0
    return-void
.end method
