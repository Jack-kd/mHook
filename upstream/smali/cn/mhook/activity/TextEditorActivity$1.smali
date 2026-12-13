.class Lcn/mhook/activity/TextEditorActivity$1;
.super Ljava/lang/Object;
.source "TextEditorActivity.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/TextEditorActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/activity/TextEditorActivity;


# direct methods
.method constructor <init>(Lcn/mhook/activity/TextEditorActivity;)V
    .locals 0

    .line 56
    iput-object p1, p0, Lcn/mhook/activity/TextEditorActivity$1;->this$0:Lcn/mhook/activity/TextEditorActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 0

    .line 59
    iget-object p1, p0, Lcn/mhook/activity/TextEditorActivity$1;->this$0:Lcn/mhook/activity/TextEditorActivity;

    invoke-static {p1}, Lcn/mhook/activity/TextEditorActivity;->-$$Nest$mupdateStatus(Lcn/mhook/activity/TextEditorActivity;)V

    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method
