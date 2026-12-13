.class public final synthetic Lcn/mhook/activity/HexEditorActivity$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcn/mhook/activity/HexEditorActivity;

.field public final synthetic f$1:Landroid/widget/EditText;

.field public final synthetic f$2:[B


# direct methods
.method public synthetic constructor <init>(Lcn/mhook/activity/HexEditorActivity;Landroid/widget/EditText;[B)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcn/mhook/activity/HexEditorActivity$$ExternalSyntheticLambda0;->f$0:Lcn/mhook/activity/HexEditorActivity;

    iput-object p2, p0, Lcn/mhook/activity/HexEditorActivity$$ExternalSyntheticLambda0;->f$1:Landroid/widget/EditText;

    iput-object p3, p0, Lcn/mhook/activity/HexEditorActivity$$ExternalSyntheticLambda0;->f$2:[B

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    .line 0
    iget-object v0, p0, Lcn/mhook/activity/HexEditorActivity$$ExternalSyntheticLambda0;->f$0:Lcn/mhook/activity/HexEditorActivity;

    iget-object v1, p0, Lcn/mhook/activity/HexEditorActivity$$ExternalSyntheticLambda0;->f$1:Landroid/widget/EditText;

    iget-object v2, p0, Lcn/mhook/activity/HexEditorActivity$$ExternalSyntheticLambda0;->f$2:[B

    invoke-virtual {v0, v1, v2, p1, p2}, Lcn/mhook/activity/HexEditorActivity;->lambda$showReplaceDialog$9$cn-mhook-activity-HexEditorActivity(Landroid/widget/EditText;[BLandroid/content/DialogInterface;I)V

    return-void
.end method
