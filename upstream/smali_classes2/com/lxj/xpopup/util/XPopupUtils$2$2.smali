.class Lcom/lxj/xpopup/util/XPopupUtils$2$2;
.super Ljava/lang/Object;
.source "XPopupUtils.java"

# interfaces
.implements Landroid/media/MediaScannerConnection$OnScanCompletedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lxj/xpopup/util/XPopupUtils$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/lxj/xpopup/util/XPopupUtils$2;


# direct methods
.method constructor <init>(Lcom/lxj/xpopup/util/XPopupUtils$2;)V
    .locals 0

    .line 383
    iput-object p1, p0, Lcom/lxj/xpopup/util/XPopupUtils$2$2;->this$0:Lcom/lxj/xpopup/util/XPopupUtils$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onScanCompleted(Ljava/lang/String;Landroid/net/Uri;)V
    .locals 0

    .line 386
    iget-object p1, p0, Lcom/lxj/xpopup/util/XPopupUtils$2$2;->this$0:Lcom/lxj/xpopup/util/XPopupUtils$2;

    iget-object p1, p1, Lcom/lxj/xpopup/util/XPopupUtils$2;->val$mainHandler:Landroid/os/Handler;

    new-instance p2, Lcom/lxj/xpopup/util/XPopupUtils$2$2$1;

    invoke-direct {p2, p0}, Lcom/lxj/xpopup/util/XPopupUtils$2$2$1;-><init>(Lcom/lxj/xpopup/util/XPopupUtils$2$2;)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
