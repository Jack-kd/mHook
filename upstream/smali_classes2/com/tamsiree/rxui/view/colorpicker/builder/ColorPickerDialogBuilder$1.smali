.class Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder$1;
.super Ljava/lang/Object;
.source "ColorPickerDialogBuilder.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->setPositiveButton(Ljava/lang/CharSequence;Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerClickListener;)Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;

.field final synthetic val$onClickListener:Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerClickListener;


# direct methods
.method constructor <init>(Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerClickListener;)V
    .locals 0

    .line 127
    iput-object p1, p0, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder$1;->this$0:Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;

    iput-object p2, p0, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder$1;->val$onClickListener:Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerClickListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 130
    iget-object p2, p0, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder$1;->this$0:Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;

    iget-object v0, p0, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder$1;->val$onClickListener:Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerClickListener;

    invoke-static {p2, p1, v0}, Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;->access$000(Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerDialogBuilder;Landroid/content/DialogInterface;Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerClickListener;)V

    return-void
.end method
