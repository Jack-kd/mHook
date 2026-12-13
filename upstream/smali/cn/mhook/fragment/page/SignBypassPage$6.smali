.class Lcn/mhook/fragment/page/SignBypassPage$6;
.super Ljava/lang/Object;
.source "SignBypassPage.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/page/SignBypassPage;->showModeDialog()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/fragment/page/SignBypassPage;


# direct methods
.method constructor <init>(Lcn/mhook/fragment/page/SignBypassPage;)V
    .locals 0

    .line 182
    iput-object p1, p0, Lcn/mhook/fragment/page/SignBypassPage$6;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 6

    .line 185
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 186
    iget-object p1, p0, Lcn/mhook/fragment/page/SignBypassPage$6;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    invoke-static {p1, p2}, Lcn/mhook/fragment/page/SignBypassPage;->-$$Nest$fputmodeIndex(Lcn/mhook/fragment/page/SignBypassPage;I)V

    .line 187
    iget-object p1, p0, Lcn/mhook/fragment/page/SignBypassPage$6;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    invoke-static {}, Lcn/mhook/fragment/page/SignBypassPage;->-$$Nest$sfgetMODE_ENGINE()[I

    move-result-object v0

    aget v0, v0, p2

    invoke-static {p1, v0}, Lcn/mhook/fragment/page/SignBypassPage;->-$$Nest$fputmodeEngine(Lcn/mhook/fragment/page/SignBypassPage;I)V

    .line 188
    iget-object p1, p0, Lcn/mhook/fragment/page/SignBypassPage$6;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    invoke-static {}, Lcn/mhook/fragment/page/SignBypassPage;->-$$Nest$sfgetMODE_PARAM()[I

    move-result-object v0

    aget v0, v0, p2

    invoke-static {p1, v0}, Lcn/mhook/fragment/page/SignBypassPage;->-$$Nest$fputmodeParam(Lcn/mhook/fragment/page/SignBypassPage;I)V

    .line 190
    iget-object p1, p0, Lcn/mhook/fragment/page/SignBypassPage$6;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    invoke-static {p1}, Lcn/mhook/fragment/page/SignBypassPage;->-$$Nest$fgetmodeEngine(Lcn/mhook/fragment/page/SignBypassPage;)I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x6

    if-eq v0, v3, :cond_0

    iget-object v0, p0, Lcn/mhook/fragment/page/SignBypassPage$6;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/SignBypassPage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/SignBypassPage;)Landroid/app/Activity;

    move-result-object v0

    const-string v4, "mhook_sign"

    .line 191
    invoke-virtual {v0, v4, v2}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "reuse_"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v5, p0, Lcn/mhook/fragment/page/SignBypassPage$6;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    invoke-static {v5}, Lcn/mhook/fragment/page/SignBypassPage;->-$$Nest$fgetmodeIndex(Lcn/mhook/fragment/page/SignBypassPage;)I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 192
    invoke-interface {v0, v4, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    move v2, v1

    :cond_0
    invoke-static {p1, v2}, Lcn/mhook/fragment/page/SignBypassPage;->-$$Nest$fputdataReuse(Lcn/mhook/fragment/page/SignBypassPage;Z)V

    .line 193
    iget-object p1, p0, Lcn/mhook/fragment/page/SignBypassPage$6;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    invoke-static {p1}, Lcn/mhook/fragment/page/SignBypassPage;->-$$Nest$mrefreshMode(Lcn/mhook/fragment/page/SignBypassPage;)V

    .line 194
    iget-object p1, p0, Lcn/mhook/fragment/page/SignBypassPage$6;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "\u5df2\u9009\u62e9\u6a21\u5f0f\uff1a"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcn/mhook/fragment/page/SignBypassPage;->-$$Nest$sfgetMODE_NAMES()[Ljava/lang/String;

    move-result-object v2

    aget-object p2, v2, p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    .line 195
    iget-object v0, p0, Lcn/mhook/fragment/page/SignBypassPage$6;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/SignBypassPage;->-$$Nest$fgetmodeEngine(Lcn/mhook/fragment/page/SignBypassPage;)I

    move-result v0

    const/4 v2, 0x5

    const/4 v4, 0x4

    const/4 v5, 0x2

    if-nez v0, :cond_1

    const-string/jumbo v0, "\uff08\u9759\u6001\u6821\u9a8c\u4e2d\u548c\uff0c\u4e2d\u548c\u6821\u9a8c\u65b9\u6cd5\uff09"

    goto :goto_0

    .line 196
    :cond_1
    iget-object v0, p0, Lcn/mhook/fragment/page/SignBypassPage$6;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/SignBypassPage;->-$$Nest$fgetmodeEngine(Lcn/mhook/fragment/page/SignBypassPage;)I

    move-result v0

    if-ne v0, v5, :cond_2

    const-string/jumbo v0, "\uff08IO\u91cd\u5b9a\u5411+PM\u4ee3\u7406\uff0c\u9700\u539f\u7248APK\uff09"

    goto :goto_0

    .line 197
    :cond_2
    iget-object v0, p0, Lcn/mhook/fragment/page/SignBypassPage$6;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/SignBypassPage;->-$$Nest$fgetmodeEngine(Lcn/mhook/fragment/page/SignBypassPage;)I

    move-result v0

    if-ne v0, v4, :cond_3

    const-string/jumbo v0, "\uff08D\u65b9\u6848\uff0ccomponentFactory+native\u7b7e\u540dHook\uff0c\u4ec5arm64\uff09"

    goto :goto_0

    .line 198
    :cond_3
    iget-object v0, p0, Lcn/mhook/fragment/page/SignBypassPage$6;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/SignBypassPage;->-$$Nest$fgetmodeEngine(Lcn/mhook/fragment/page/SignBypassPage;)I

    move-result v0

    if-ne v0, v2, :cond_4

    const-string/jumbo v0, "\uff08SRPatch\uff0cPMS/IO/SVC \u591a\u5c42Hook\uff0c\u4ec5arm64\uff09"

    goto :goto_0

    .line 199
    :cond_4
    iget-object v0, p0, Lcn/mhook/fragment/page/SignBypassPage$6;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/SignBypassPage;->-$$Nest$fgetmodeEngine(Lcn/mhook/fragment/page/SignBypassPage;)I

    move-result v0

    if-ne v0, v3, :cond_5

    const-string/jumbo v0, "\uff08Fux \u65b9\u6848\uff0c\u5185\u5d4c\u539f\u5305+\u4e09\u5c42\u7b7e\u540d\u4f2a\u9020\uff0c\u901a\u7528\u8fc7\u7b7e\uff0c\u4ec5arm64\uff09"

    goto :goto_0

    .line 200
    :cond_5
    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "\uff08NPatch \u8fd0\u884c\u65f6 Lv."

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcn/mhook/fragment/page/SignBypassPage$6;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    invoke-static {v3}, Lcn/mhook/fragment/page/SignBypassPage;->-$$Nest$fgetmodeParam(Lcn/mhook/fragment/page/SignBypassPage;)I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string/jumbo v3, "\uff09"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_0
    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 194
    invoke-static {p1, p2}, Lcn/mhook/fragment/page/SignBypassPage;->-$$Nest$mlog(Lcn/mhook/fragment/page/SignBypassPage;Ljava/lang/String;)V

    .line 201
    iget-object p1, p0, Lcn/mhook/fragment/page/SignBypassPage$6;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    invoke-static {p1}, Lcn/mhook/fragment/page/SignBypassPage;->-$$Nest$fgetmodeEngine(Lcn/mhook/fragment/page/SignBypassPage;)I

    move-result p1

    if-ne p1, v1, :cond_6

    .line 202
    iget-object p1, p0, Lcn/mhook/fragment/page/SignBypassPage$6;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    invoke-static {p1}, Lcn/mhook/fragment/page/SignBypassPage;->-$$Nest$mshowRawLevelDialog(Lcn/mhook/fragment/page/SignBypassPage;)V

    return-void

    .line 203
    :cond_6
    iget-object p1, p0, Lcn/mhook/fragment/page/SignBypassPage$6;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    invoke-static {p1}, Lcn/mhook/fragment/page/SignBypassPage;->-$$Nest$fgetmodeEngine(Lcn/mhook/fragment/page/SignBypassPage;)I

    move-result p1

    if-ne p1, v5, :cond_7

    .line 204
    iget-object p1, p0, Lcn/mhook/fragment/page/SignBypassPage$6;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    invoke-static {p1}, Lcn/mhook/fragment/page/SignBypassPage;->-$$Nest$mopenIoConfig(Lcn/mhook/fragment/page/SignBypassPage;)V

    return-void

    .line 205
    :cond_7
    iget-object p1, p0, Lcn/mhook/fragment/page/SignBypassPage$6;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    invoke-static {p1}, Lcn/mhook/fragment/page/SignBypassPage;->-$$Nest$fgetmodeEngine(Lcn/mhook/fragment/page/SignBypassPage;)I

    move-result p1

    if-ne p1, v2, :cond_8

    .line 206
    iget-object p1, p0, Lcn/mhook/fragment/page/SignBypassPage$6;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    invoke-static {p1}, Lcn/mhook/fragment/page/SignBypassPage;->-$$Nest$mshowSrpatchLevelDialog(Lcn/mhook/fragment/page/SignBypassPage;)V

    return-void

    .line 207
    :cond_8
    iget-object p1, p0, Lcn/mhook/fragment/page/SignBypassPage$6;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    invoke-static {p1}, Lcn/mhook/fragment/page/SignBypassPage;->-$$Nest$fgetmodeEngine(Lcn/mhook/fragment/page/SignBypassPage;)I

    move-result p1

    if-ne p1, v4, :cond_9

    .line 208
    iget-object p1, p0, Lcn/mhook/fragment/page/SignBypassPage$6;->this$0:Lcn/mhook/fragment/page/SignBypassPage;

    invoke-static {p1}, Lcn/mhook/fragment/page/SignBypassPage;->-$$Nest$mshowReuseDialog(Lcn/mhook/fragment/page/SignBypassPage;)V

    :cond_9
    return-void
.end method
