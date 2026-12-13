.class Lcn/mhook/floatprint/FloatActivity$1;
.super Ljava/lang/Object;
.source "FloatActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/floatprint/FloatActivity;->initFloat()V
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

    .line 66
    iput-object p1, p0, Lcn/mhook/floatprint/FloatActivity$1;->this$0:Lcn/mhook/floatprint/FloatActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 69
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 70
    iget-object p1, p0, Lcn/mhook/floatprint/FloatActivity$1;->this$0:Lcn/mhook/floatprint/FloatActivity;

    invoke-static {p1}, Lcn/mhook/floatprint/FloatActivity;->-$$Nest$mshowFloat(Lcn/mhook/floatprint/FloatActivity;)V

    return-void
.end method
