.class public final synthetic Lcn/mhook/overlay/AssistCore$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/graphics/Bitmap;

.field public final synthetic f$1:Lcn/mhook/overlay/OverlayView;

.field public final synthetic f$2:I

.field public final synthetic f$3:I


# direct methods
.method public synthetic constructor <init>(Landroid/graphics/Bitmap;Lcn/mhook/overlay/OverlayView;II)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcn/mhook/overlay/AssistCore$$ExternalSyntheticLambda0;->f$0:Landroid/graphics/Bitmap;

    iput-object p2, p0, Lcn/mhook/overlay/AssistCore$$ExternalSyntheticLambda0;->f$1:Lcn/mhook/overlay/OverlayView;

    iput p3, p0, Lcn/mhook/overlay/AssistCore$$ExternalSyntheticLambda0;->f$2:I

    iput p4, p0, Lcn/mhook/overlay/AssistCore$$ExternalSyntheticLambda0;->f$3:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lcn/mhook/overlay/AssistCore$$ExternalSyntheticLambda0;->f$0:Landroid/graphics/Bitmap;

    iget-object v1, p0, Lcn/mhook/overlay/AssistCore$$ExternalSyntheticLambda0;->f$1:Lcn/mhook/overlay/OverlayView;

    iget v2, p0, Lcn/mhook/overlay/AssistCore$$ExternalSyntheticLambda0;->f$2:I

    iget v3, p0, Lcn/mhook/overlay/AssistCore$$ExternalSyntheticLambda0;->f$3:I

    invoke-static {v0, v1, v2, v3}, Lcn/mhook/overlay/AssistCore;->lambda$onFrame$4(Landroid/graphics/Bitmap;Lcn/mhook/overlay/OverlayView;II)V

    return-void
.end method
