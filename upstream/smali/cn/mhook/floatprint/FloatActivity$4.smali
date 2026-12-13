.class Lcn/mhook/floatprint/FloatActivity$4;
.super Ljava/lang/Object;
.source "FloatActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/floatprint/FloatActivity;->initLogPanel(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/floatprint/FloatActivity;


# direct methods
.method constructor <init>(Lcn/mhook/floatprint/FloatActivity;)V
    .locals 0

    .line 155
    iput-object p1, p0, Lcn/mhook/floatprint/FloatActivity$4;->this$0:Lcn/mhook/floatprint/FloatActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 158
    iget-object p1, p0, Lcn/mhook/floatprint/FloatActivity$4;->this$0:Lcn/mhook/floatprint/FloatActivity;

    invoke-static {p1}, Lcn/mhook/floatprint/FloatActivity;->-$$Nest$fgetdatas(Lcn/mhook/floatprint/FloatActivity;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->clear()V

    .line 159
    iget-object p1, p0, Lcn/mhook/floatprint/FloatActivity$4;->this$0:Lcn/mhook/floatprint/FloatActivity;

    invoke-static {p1}, Lcn/mhook/floatprint/FloatActivity;->-$$Nest$fgetadapter(Lcn/mhook/floatprint/FloatActivity;)Lcn/mhook/floatprint/log/FloatPrintLogAdapter;

    move-result-object p1

    invoke-virtual {p1}, Lcn/mhook/floatprint/log/FloatPrintLogAdapter;->notifyDataSetChanged()V

    return-void
.end method
