.class Lcn/mhook/activity/debug/FridaDebugActivity$11;
.super Ljava/lang/Object;
.source "FridaDebugActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/debug/FridaDebugActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/activity/debug/FridaDebugActivity;


# direct methods
.method constructor <init>(Lcn/mhook/activity/debug/FridaDebugActivity;)V
    .locals 0

    .line 182
    iput-object p1, p0, Lcn/mhook/activity/debug/FridaDebugActivity$11;->this$0:Lcn/mhook/activity/debug/FridaDebugActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 6

    const-string p1, "package:"

    .line 186
    :try_start_0
    iget-object v0, p0, Lcn/mhook/activity/debug/FridaDebugActivity$11;->this$0:Lcn/mhook/activity/debug/FridaDebugActivity;

    invoke-static {v0}, Lcn/mhook/activity/debug/FridaDebugActivity;->-$$Nest$fgetfloatView(Lcn/mhook/activity/debug/FridaDebugActivity;)Landroid/view/View;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 188
    :try_start_1
    iget-object p1, p0, Lcn/mhook/activity/debug/FridaDebugActivity$11;->this$0:Lcn/mhook/activity/debug/FridaDebugActivity;

    invoke-static {p1}, Lcn/mhook/activity/debug/FridaDebugActivity;->-$$Nest$fgetfloatWm(Lcn/mhook/activity/debug/FridaDebugActivity;)Landroid/view/WindowManager;

    move-result-object p1

    iget-object v0, p0, Lcn/mhook/activity/debug/FridaDebugActivity$11;->this$0:Lcn/mhook/activity/debug/FridaDebugActivity;

    invoke-static {v0}, Lcn/mhook/activity/debug/FridaDebugActivity;->-$$Nest$fgetfloatView(Lcn/mhook/activity/debug/FridaDebugActivity;)Landroid/view/View;

    move-result-object v0

    invoke-interface {p1, v0}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 191
    :catchall_0
    :try_start_2
    iget-object p1, p0, Lcn/mhook/activity/debug/FridaDebugActivity$11;->this$0:Lcn/mhook/activity/debug/FridaDebugActivity;

    invoke-static {p1, v1}, Lcn/mhook/activity/debug/FridaDebugActivity;->-$$Nest$fputfloatView(Lcn/mhook/activity/debug/FridaDebugActivity;Landroid/view/View;)V

    .line 192
    iget-object p1, p0, Lcn/mhook/activity/debug/FridaDebugActivity$11;->this$0:Lcn/mhook/activity/debug/FridaDebugActivity;

    const-string/jumbo v0, "\u5df2\u5173\u95ed\u60ac\u6d6e\u7a97"

    invoke-static {p1, v0}, Lcn/mhook/widget/GlassToast;->info(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 195
    :cond_0
    iget-object v0, p0, Lcn/mhook/activity/debug/FridaDebugActivity$11;->this$0:Lcn/mhook/activity/debug/FridaDebugActivity;

    invoke-static {v0}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 196
    iget-object v0, p0, Lcn/mhook/activity/debug/FridaDebugActivity$11;->this$0:Lcn/mhook/activity/debug/FridaDebugActivity;

    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.settings.action.MANAGE_OVERLAY_PERMISSION"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p1, p0, Lcn/mhook/activity/debug/FridaDebugActivity$11;->this$0:Lcn/mhook/activity/debug/FridaDebugActivity;

    .line 198
    invoke-virtual {p1}, Lcn/mhook/activity/debug/FridaDebugActivity;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-direct {v1, v2, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 196
    invoke-virtual {v0, v1}, Lcn/mhook/activity/debug/FridaDebugActivity;->startActivity(Landroid/content/Intent;)V

    .line 199
    iget-object p1, p0, Lcn/mhook/activity/debug/FridaDebugActivity$11;->this$0:Lcn/mhook/activity/debug/FridaDebugActivity;

    const-string/jumbo v0, "\u8bf7\u6388\u4e88\u60ac\u6d6e\u7a97\u6743\u9650\u540e\u91cd\u8bd5"

    invoke-static {p1, v0}, Lcn/mhook/widget/GlassToast;->info(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 202
    :cond_1
    iget-object p1, p0, Lcn/mhook/activity/debug/FridaDebugActivity$11;->this$0:Lcn/mhook/activity/debug/FridaDebugActivity;

    const-string/jumbo v0, "window"

    invoke-virtual {p1, v0}, Lcn/mhook/activity/debug/FridaDebugActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    invoke-static {p1, v0}, Lcn/mhook/activity/debug/FridaDebugActivity;->-$$Nest$fputfloatWm(Lcn/mhook/activity/debug/FridaDebugActivity;Landroid/view/WindowManager;)V

    .line 203
    iget-object p1, p0, Lcn/mhook/activity/debug/FridaDebugActivity$11;->this$0:Lcn/mhook/activity/debug/FridaDebugActivity;

    invoke-virtual {p1}, Lcn/mhook/activity/debug/FridaDebugActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    sget v2, Lcn/mhook/mhook/R$layout;->float_status:I

    invoke-virtual {v0, v2, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    invoke-static {p1, v0}, Lcn/mhook/activity/debug/FridaDebugActivity;->-$$Nest$fputfloatView(Lcn/mhook/activity/debug/FridaDebugActivity;Landroid/view/View;)V

    .line 204
    iget-object p1, p0, Lcn/mhook/activity/debug/FridaDebugActivity$11;->this$0:Lcn/mhook/activity/debug/FridaDebugActivity;

    invoke-static {p1}, Lcn/mhook/activity/debug/FridaDebugActivity;->-$$Nest$fgetfloatView(Lcn/mhook/activity/debug/FridaDebugActivity;)Landroid/view/View;

    move-result-object p1

    sget v0, Lcn/mhook/mhook/R$id;->float_target:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 205
    iget-object v0, p0, Lcn/mhook/activity/debug/FridaDebugActivity$11;->this$0:Lcn/mhook/activity/debug/FridaDebugActivity;

    invoke-static {v0}, Lcn/mhook/activity/debug/FridaDebugActivity;->-$$Nest$fgetselectedPkg(Lcn/mhook/activity/debug/FridaDebugActivity;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    const-string/jumbo v0, "\u672a\u9009\u62e9\u76ee\u6807"

    goto :goto_0

    .line 206
    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcn/mhook/activity/debug/FridaDebugActivity$11;->this$0:Lcn/mhook/activity/debug/FridaDebugActivity;

    invoke-static {v1}, Lcn/mhook/activity/debug/FridaDebugActivity;->-$$Nest$fgetselectedAppName(Lcn/mhook/activity/debug/FridaDebugActivity;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u00b7 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcn/mhook/activity/debug/FridaDebugActivity$11;->this$0:Lcn/mhook/activity/debug/FridaDebugActivity;

    invoke-static {v1}, Lcn/mhook/activity/debug/FridaDebugActivity;->-$$Nest$fgetselectedPkg(Lcn/mhook/activity/debug/FridaDebugActivity;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 205
    :goto_0
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 207
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x1a

    if-lt p1, v0, :cond_3

    const/16 p1, 0x7f6

    goto :goto_1

    :cond_3
    const/16 p1, 0x7d2

    :goto_1
    move v3, p1

    .line 210
    new-instance v0, Landroid/view/WindowManager$LayoutParams;

    const/16 v4, 0x18

    const/4 v5, -0x3

    const/4 v1, -0x2

    const/4 v2, -0x2

    invoke-direct/range {v0 .. v5}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    const p1, 0x800033

    .line 217
    iput p1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    const/16 p1, 0x14

    .line 218
    iput p1, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    const/16 p1, 0x12c

    .line 219
    iput p1, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 220
    iget-object p1, p0, Lcn/mhook/activity/debug/FridaDebugActivity$11;->this$0:Lcn/mhook/activity/debug/FridaDebugActivity;

    invoke-static {p1}, Lcn/mhook/activity/debug/FridaDebugActivity;->-$$Nest$fgetfloatWm(Lcn/mhook/activity/debug/FridaDebugActivity;)Landroid/view/WindowManager;

    move-result-object p1

    iget-object v1, p0, Lcn/mhook/activity/debug/FridaDebugActivity$11;->this$0:Lcn/mhook/activity/debug/FridaDebugActivity;

    invoke-static {v1}, Lcn/mhook/activity/debug/FridaDebugActivity;->-$$Nest$fgetfloatView(Lcn/mhook/activity/debug/FridaDebugActivity;)Landroid/view/View;

    move-result-object v1

    invoke-interface {p1, v1, v0}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 221
    iget-object p1, p0, Lcn/mhook/activity/debug/FridaDebugActivity$11;->this$0:Lcn/mhook/activity/debug/FridaDebugActivity;

    const-string/jumbo v0, "\u60ac\u6d6e\u7a97\u5df2\u663e\u793a\uff08\u900f\u4f20\uff0c\u4e0d\u6321\u64cd\u4f5c\uff09"

    invoke-static {p1, v0}, Lcn/mhook/widget/GlassToast;->success(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    return-void

    :catchall_1
    move-exception v0

    move-object p1, v0

    .line 223
    iget-object v0, p0, Lcn/mhook/activity/debug/FridaDebugActivity$11;->this$0:Lcn/mhook/activity/debug/FridaDebugActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "\u60ac\u6d6e\u7a97\u5931\u8d25\uff1a"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcn/mhook/widget/GlassToast;->warning(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method
