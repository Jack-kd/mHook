.class Lcn/mhook/floatprint/FloatActivity$6;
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

    .line 169
    iput-object p1, p0, Lcn/mhook/floatprint/FloatActivity$6;->this$0:Lcn/mhook/floatprint/FloatActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 172
    iget-object p1, p0, Lcn/mhook/floatprint/FloatActivity$6;->this$0:Lcn/mhook/floatprint/FloatActivity;

    invoke-static {p1}, Lcn/mhook/floatprint/FloatActivity;->-$$Nest$fgetcontext(Lcn/mhook/floatprint/FloatActivity;)Landroid/content/Context;

    move-result-object p1

    const-string/jumbo v0, "\u65e0\u9700\u7b5b\u9009"

    invoke-static {p1, v0}, Lcn/mhook/widget/GlassToast;->warning(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method
