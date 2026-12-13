.class final Lcom/tamsiree/rxkit/activity/ActivityCrash$onCreate$3;
.super Ljava/lang/Object;
.source "ActivityCrash.kt"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/tamsiree/rxkit/activity/ActivityCrash;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000\u0010\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0010\u0000\u001a\u00020\u00012\u000e\u0010\u0002\u001a\n \u0004*\u0004\u0018\u00010\u00030\u0003H\n\u00a2\u0006\u0002\u0008\u0005"
    }
    d2 = {
        "<anonymous>",
        "",
        "it",
        "Landroid/view/View;",
        "kotlin.jvm.PlatformType",
        "onClick"
    }
    k = 0x3
    mv = {
        0x1,
        0x1,
        0x10
    }
.end annotation


# instance fields
.field final synthetic $message:Ljava/lang/String;

.field final synthetic this$0:Lcom/tamsiree/rxkit/activity/ActivityCrash;


# direct methods
.method constructor <init>(Lcom/tamsiree/rxkit/activity/ActivityCrash;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/tamsiree/rxkit/activity/ActivityCrash$onCreate$3;->this$0:Lcom/tamsiree/rxkit/activity/ActivityCrash;

    iput-object p2, p0, Lcom/tamsiree/rxkit/activity/ActivityCrash$onCreate$3;->$message:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 2

    .line 65
    new-instance p1, Landroidx/appcompat/app/AlertDialog$Builder;

    iget-object v0, p0, Lcom/tamsiree/rxkit/activity/ActivityCrash$onCreate$3;->this$0:Lcom/tamsiree/rxkit/activity/ActivityCrash;

    check-cast v0, Landroid/content/Context;

    invoke-direct {p1, v0}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 66
    sget v0, Lcom/tamsiree/rxkit/R$string;->crash_error_details_title:I

    invoke-virtual {p1, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    .line 67
    iget-object v0, p0, Lcom/tamsiree/rxkit/activity/ActivityCrash$onCreate$3;->$message:Ljava/lang/String;

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {p1, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    .line 68
    sget v0, Lcom/tamsiree/rxkit/R$string;->crash_error_details_close:I

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    .line 69
    sget v0, Lcom/tamsiree/rxkit/R$string;->crash_error_details_copy:I

    .line 70
    new-instance v1, Lcom/tamsiree/rxkit/activity/ActivityCrash$onCreate$3$dialog$1;

    invoke-direct {v1, p0}, Lcom/tamsiree/rxkit/activity/ActivityCrash$onCreate$3$dialog$1;-><init>(Lcom/tamsiree/rxkit/activity/ActivityCrash$onCreate$3;)V

    check-cast v1, Landroid/content/DialogInterface$OnClickListener;

    .line 69
    invoke-virtual {p1, v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setNeutralButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    .line 71
    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog$Builder;->show()Landroidx/appcompat/app/AlertDialog;

    move-result-object p1

    const v0, 0x102000b

    .line 72
    invoke-virtual {p1, v0}, Landroidx/appcompat/app/AlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    if-eqz p1, :cond_0

    .line 73
    iget-object v0, p0, Lcom/tamsiree/rxkit/activity/ActivityCrash$onCreate$3;->this$0:Lcom/tamsiree/rxkit/activity/ActivityCrash;

    invoke-virtual {v0}, Lcom/tamsiree/rxkit/activity/ActivityCrash;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/tamsiree/rxkit/R$dimen;->customactivityoncrash_error_activity_error_details_text_size:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p1, v1, v0}, Landroid/widget/TextView;->setTextSize(IF)V

    :cond_0
    return-void
.end method
