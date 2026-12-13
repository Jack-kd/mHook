.class Lcn/mhook/update/NoticeManager$4;
.super Ljava/lang/Object;
.source "NoticeManager.java"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/update/NoticeManager;->show(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$ver:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 185
    iput-object p1, p0, Lcn/mhook/update/NoticeManager$4;->val$activity:Landroid/app/Activity;

    iput-object p2, p0, Lcn/mhook/update/NoticeManager$4;->val$ver:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDismiss(Landroid/content/DialogInterface;)V
    .locals 1

    .line 188
    iget-object p1, p0, Lcn/mhook/update/NoticeManager$4;->val$activity:Landroid/app/Activity;

    iget-object v0, p0, Lcn/mhook/update/NoticeManager$4;->val$ver:Ljava/lang/String;

    invoke-static {p1, v0}, Lcn/mhook/update/NoticeManager;->-$$Nest$smmarkSeen(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method
