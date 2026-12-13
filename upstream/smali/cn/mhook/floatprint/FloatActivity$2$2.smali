.class Lcn/mhook/floatprint/FloatActivity$2$2;
.super Ljava/lang/Object;
.source "FloatActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/floatprint/FloatActivity$2;->invoke(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcn/mhook/floatprint/FloatActivity$2;


# direct methods
.method constructor <init>(Lcn/mhook/floatprint/FloatActivity$2;)V
    .locals 0

    .line 93
    iput-object p1, p0, Lcn/mhook/floatprint/FloatActivity$2$2;->this$1:Lcn/mhook/floatprint/FloatActivity$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 96
    const-string p1, "print"

    invoke-static {p1}, Lcom/lzf/easyfloat/EasyFloat;->dismissAppFloat(Ljava/lang/String;)Lkotlin/Unit;

    .line 97
    const-string p1, "icon"

    invoke-static {p1}, Lcom/lzf/easyfloat/EasyFloat;->dismissAppFloat(Ljava/lang/String;)Lkotlin/Unit;

    return-void
.end method
