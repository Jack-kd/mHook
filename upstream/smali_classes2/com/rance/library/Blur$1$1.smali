.class Lcom/rance/library/Blur$1$1;
.super Ljava/lang/Object;
.source "Blur.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/rance/library/Blur$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/rance/library/Blur$1;

.field final synthetic val$blurred:Landroid/graphics/Bitmap;


# direct methods
.method constructor <init>(Lcom/rance/library/Blur$1;Landroid/graphics/Bitmap;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 37
    iput-object p1, p0, Lcom/rance/library/Blur$1$1;->this$1:Lcom/rance/library/Blur$1;

    iput-object p2, p0, Lcom/rance/library/Blur$1$1;->val$blurred:Landroid/graphics/Bitmap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 40
    iget-object v0, p0, Lcom/rance/library/Blur$1$1;->this$1:Lcom/rance/library/Blur$1;

    iget-object v0, v0, Lcom/rance/library/Blur$1;->this$0:Lcom/rance/library/Blur;

    invoke-static {v0}, Lcom/rance/library/Blur;->-$$Nest$fgetcallback(Lcom/rance/library/Blur;)Lcom/rance/library/Blur$Callback;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 41
    iget-object v0, p0, Lcom/rance/library/Blur$1$1;->this$1:Lcom/rance/library/Blur$1;

    iget-object v0, v0, Lcom/rance/library/Blur$1;->this$0:Lcom/rance/library/Blur;

    invoke-static {v0}, Lcom/rance/library/Blur;->-$$Nest$fgetcallback(Lcom/rance/library/Blur;)Lcom/rance/library/Blur$Callback;

    move-result-object v0

    iget-object v1, p0, Lcom/rance/library/Blur$1$1;->val$blurred:Landroid/graphics/Bitmap;

    invoke-interface {v0, v1}, Lcom/rance/library/Blur$Callback;->onBlurred(Landroid/graphics/Bitmap;)V

    :cond_0
    return-void
.end method
