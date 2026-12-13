.class Lcn/mhook/rpgmv/RpgmvActivity$1;
.super Ljava/lang/Object;
.source "RpgmvActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/rpgmv/RpgmvActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/rpgmv/RpgmvActivity;


# direct methods
.method constructor <init>(Lcn/mhook/rpgmv/RpgmvActivity;)V
    .locals 0

    .line 61
    iput-object p1, p0, Lcn/mhook/rpgmv/RpgmvActivity$1;->this$0:Lcn/mhook/rpgmv/RpgmvActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 64
    iget-object p1, p0, Lcn/mhook/rpgmv/RpgmvActivity$1;->this$0:Lcn/mhook/rpgmv/RpgmvActivity;

    invoke-virtual {p1}, Lcn/mhook/rpgmv/RpgmvActivity;->finish()V

    return-void
.end method
