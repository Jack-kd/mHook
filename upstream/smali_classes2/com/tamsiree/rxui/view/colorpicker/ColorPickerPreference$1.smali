.class Lcom/tamsiree/rxui/view/colorpicker/ColorPickerPreference$1;
.super Ljava/lang/Object;
.source "ColorPickerPreference.java"

# interfaces
.implements Lcom/tamsiree/rxui/view/colorpicker/builder/ColorPickerClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/tamsiree/rxui/view/colorpicker/ColorPickerPreference;->onClick()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/tamsiree/rxui/view/colorpicker/ColorPickerPreference;


# direct methods
.method constructor <init>(Lcom/tamsiree/rxui/view/colorpicker/ColorPickerPreference;)V
    .locals 0

    .line 155
    iput-object p1, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerPreference$1;->this$0:Lcom/tamsiree/rxui/view/colorpicker/ColorPickerPreference;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I[Ljava/lang/Integer;)V
    .locals 0

    .line 158
    iget-object p1, p0, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerPreference$1;->this$0:Lcom/tamsiree/rxui/view/colorpicker/ColorPickerPreference;

    invoke-virtual {p1, p2}, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerPreference;->setValue(I)V

    return-void
.end method
