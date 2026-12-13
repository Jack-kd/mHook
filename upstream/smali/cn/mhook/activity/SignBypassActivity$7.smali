.class Lcn/mhook/activity/SignBypassActivity$7;
.super Ljava/lang/Object;
.source "SignBypassActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/SignBypassActivity;->showModeDialog()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/activity/SignBypassActivity;


# direct methods
.method constructor <init>(Lcn/mhook/activity/SignBypassActivity;)V
    .locals 0

    .line 170
    iput-object p1, p0, Lcn/mhook/activity/SignBypassActivity$7;->this$0:Lcn/mhook/activity/SignBypassActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 6

    .line 173
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 174
    iget-object p1, p0, Lcn/mhook/activity/SignBypassActivity$7;->this$0:Lcn/mhook/activity/SignBypassActivity;

    invoke-static {p1, p2}, Lcn/mhook/activity/SignBypassActivity;->-$$Nest$fputmodeIndex(Lcn/mhook/activity/SignBypassActivity;I)V

    .line 175
    iget-object p1, p0, Lcn/mhook/activity/SignBypassActivity$7;->this$0:Lcn/mhook/activity/SignBypassActivity;

    invoke-static {}, Lcn/mhook/activity/SignBypassActivity;->-$$Nest$sfgetMODE_ENGINE()[I

    move-result-object v0

    aget v0, v0, p2

    invoke-static {p1, v0}, Lcn/mhook/activity/SignBypassActivity;->-$$Nest$fputmodeEngine(Lcn/mhook/activity/SignBypassActivity;I)V

    .line 176
    iget-object p1, p0, Lcn/mhook/activity/SignBypassActivity$7;->this$0:Lcn/mhook/activity/SignBypassActivity;

    invoke-static {}, Lcn/mhook/activity/SignBypassActivity;->-$$Nest$sfgetMODE_PARAM()[I

    move-result-object v0

    aget v0, v0, p2

    invoke-static {p1, v0}, Lcn/mhook/activity/SignBypassActivity;->-$$Nest$fputmodeParam(Lcn/mhook/activity/SignBypassActivity;I)V

    .line 178
    iget-object p1, p0, Lcn/mhook/activity/SignBypassActivity$7;->this$0:Lcn/mhook/activity/SignBypassActivity;

    invoke-static {p1}, Lcn/mhook/activity/SignBypassActivity;->-$$Nest$fgetmodeEngine(Lcn/mhook/activity/SignBypassActivity;)I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x6

    if-eq v0, v3, :cond_0

    iget-object v0, p0, Lcn/mhook/activity/SignBypassActivity$7;->this$0:Lcn/mhook/activity/SignBypassActivity;

    const-string v4, "mhook_sign"

    .line 179
    invoke-virtual {v0, v4, v2}, Lcn/mhook/activity/SignBypassActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "reuse_"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v5, p0, Lcn/mhook/activity/SignBypassActivity$7;->this$0:Lcn/mhook/activity/SignBypassActivity;

    invoke-static {v5}, Lcn/mhook/activity/SignBypassActivity;->-$$Nest$fgetmodeIndex(Lcn/mhook/activity/SignBypassActivity;)I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 180
    invoke-interface {v0, v4, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    move v2, v1

    :cond_0
    invoke-static {p1, v2}, Lcn/mhook/activity/SignBypassActivity;->-$$Nest$fputdataReuse(Lcn/mhook/activity/SignBypassActivity;Z)V

    .line 181
    iget-object p1, p0, Lcn/mhook/activity/SignBypassActivity$7;->this$0:Lcn/mhook/activity/SignBypassActivity;

    invoke-static {p1}, Lcn/mhook/activity/SignBypassActivity;->-$$Nest$mrefreshMode(Lcn/mhook/activity/SignBypassActivity;)V

    .line 182
    iget-object p1, p0, Lcn/mhook/activity/SignBypassActivity$7;->this$0:Lcn/mhook/activity/SignBypassActivity;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "\u5df2\u9009\u62e9\u6a21\u5f0f\uff1a"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcn/mhook/activity/SignBypassActivity;->-$$Nest$sfgetMODE_NAMES()[Ljava/lang/String;

    move-result-object v2

    aget-object p2, v2, p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    .line 183
    iget-object v0, p0, Lcn/mhook/activity/SignBypassActivity$7;->this$0:Lcn/mhook/activity/SignBypassActivity;

    invoke-static {v0}, Lcn/mhook/activity/SignBypassActivity;->-$$Nest$fgetmodeEngine(Lcn/mhook/activity/SignBypassActivity;)I

    move-result v0

    const/4 v2, 0x5

    const/4 v4, 0x4

    const/4 v5, 0x2

    if-nez v0, :cond_1

    const-string/jumbo v0, "\uff08\u9759\u6001\u6821\u9a8c\u4e2d\u548c\uff0c\u4e2d\u548c\u6821\u9a8c\u65b9\u6cd5\uff09"

    goto :goto_0

    .line 184
    :cond_1
    iget-object v0, p0, Lcn/mhook/activity/SignBypassActivity$7;->this$0:Lcn/mhook/activity/SignBypassActivity;

    invoke-static {v0}, Lcn/mhook/activity/SignBypassActivity;->-$$Nest$fgetmodeEngine(Lcn/mhook/activity/SignBypassActivity;)I

    move-result v0

    if-ne v0, v5, :cond_2

    const-string/jumbo v0, "\uff08IO\u91cd\u5b9a\u5411+PM\u4ee3\u7406\uff0c\u9700\u539f\u7248APK\uff09"

    goto :goto_0

    .line 185
    :cond_2
    iget-object v0, p0, Lcn/mhook/activity/SignBypassActivity$7;->this$0:Lcn/mhook/activity/SignBypassActivity;

    invoke-static {v0}, Lcn/mhook/activity/SignBypassActivity;->-$$Nest$fgetmodeEngine(Lcn/mhook/activity/SignBypassActivity;)I

    move-result v0

    if-ne v0, v4, :cond_3

    const-string/jumbo v0, "\uff08D\u65b9\u6848\uff0ccomponentFactory+native\u7b7e\u540dHook\uff0c\u4ec5arm64\uff09"

    goto :goto_0

    .line 186
    :cond_3
    iget-object v0, p0, Lcn/mhook/activity/SignBypassActivity$7;->this$0:Lcn/mhook/activity/SignBypassActivity;

    invoke-static {v0}, Lcn/mhook/activity/SignBypassActivity;->-$$Nest$fgetmodeEngine(Lcn/mhook/activity/SignBypassActivity;)I

    move-result v0

    if-ne v0, v2, :cond_4

    const-string/jumbo v0, "\uff08SRPatch\uff0cPMS/IO/SVC \u591a\u5c42Hook\uff0c\u4ec5arm64\uff09"

    goto :goto_0

    .line 187
    :cond_4
    iget-object v0, p0, Lcn/mhook/activity/SignBypassActivity$7;->this$0:Lcn/mhook/activity/SignBypassActivity;

    invoke-static {v0}, Lcn/mhook/activity/SignBypassActivity;->-$$Nest$fgetmodeEngine(Lcn/mhook/activity/SignBypassActivity;)I

    move-result v0

    if-ne v0, v3, :cond_5

    const-string/jumbo v0, "\uff08Fux \u65b9\u6848\uff0c\u5185\u5d4c\u539f\u5305+\u4e09\u5c42\u7b7e\u540d\u4f2a\u9020\uff0c\u901a\u7528\u8fc7\u7b7e\uff0c\u4ec5arm64\uff09"

    goto :goto_0

    .line 188
    :cond_5
    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "\uff08NPatch \u8fd0\u884c\u65f6 Lv."

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcn/mhook/activity/SignBypassActivity$7;->this$0:Lcn/mhook/activity/SignBypassActivity;

    invoke-static {v3}, Lcn/mhook/activity/SignBypassActivity;->-$$Nest$fgetmodeParam(Lcn/mhook/activity/SignBypassActivity;)I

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

    .line 182
    invoke-static {p1, p2}, Lcn/mhook/activity/SignBypassActivity;->-$$Nest$mlog(Lcn/mhook/activity/SignBypassActivity;Ljava/lang/String;)V

    .line 189
    iget-object p1, p0, Lcn/mhook/activity/SignBypassActivity$7;->this$0:Lcn/mhook/activity/SignBypassActivity;

    invoke-static {p1}, Lcn/mhook/activity/SignBypassActivity;->-$$Nest$fgetmodeEngine(Lcn/mhook/activity/SignBypassActivity;)I

    move-result p1

    if-ne p1, v1, :cond_6

    .line 190
    iget-object p1, p0, Lcn/mhook/activity/SignBypassActivity$7;->this$0:Lcn/mhook/activity/SignBypassActivity;

    invoke-static {p1}, Lcn/mhook/activity/SignBypassActivity;->-$$Nest$mshowRawLevelDialog(Lcn/mhook/activity/SignBypassActivity;)V

    return-void

    .line 191
    :cond_6
    iget-object p1, p0, Lcn/mhook/activity/SignBypassActivity$7;->this$0:Lcn/mhook/activity/SignBypassActivity;

    invoke-static {p1}, Lcn/mhook/activity/SignBypassActivity;->-$$Nest$fgetmodeEngine(Lcn/mhook/activity/SignBypassActivity;)I

    move-result p1

    if-ne p1, v5, :cond_7

    .line 192
    iget-object p1, p0, Lcn/mhook/activity/SignBypassActivity$7;->this$0:Lcn/mhook/activity/SignBypassActivity;

    invoke-static {p1}, Lcn/mhook/activity/SignBypassActivity;->-$$Nest$mopenIoConfig(Lcn/mhook/activity/SignBypassActivity;)V

    return-void

    .line 193
    :cond_7
    iget-object p1, p0, Lcn/mhook/activity/SignBypassActivity$7;->this$0:Lcn/mhook/activity/SignBypassActivity;

    invoke-static {p1}, Lcn/mhook/activity/SignBypassActivity;->-$$Nest$fgetmodeEngine(Lcn/mhook/activity/SignBypassActivity;)I

    move-result p1

    if-ne p1, v2, :cond_8

    .line 194
    iget-object p1, p0, Lcn/mhook/activity/SignBypassActivity$7;->this$0:Lcn/mhook/activity/SignBypassActivity;

    invoke-static {p1}, Lcn/mhook/activity/SignBypassActivity;->-$$Nest$mshowSrpatchLevelDialog(Lcn/mhook/activity/SignBypassActivity;)V

    return-void

    .line 195
    :cond_8
    iget-object p1, p0, Lcn/mhook/activity/SignBypassActivity$7;->this$0:Lcn/mhook/activity/SignBypassActivity;

    invoke-static {p1}, Lcn/mhook/activity/SignBypassActivity;->-$$Nest$fgetmodeEngine(Lcn/mhook/activity/SignBypassActivity;)I

    move-result p1

    if-ne p1, v4, :cond_9

    .line 196
    iget-object p1, p0, Lcn/mhook/activity/SignBypassActivity$7;->this$0:Lcn/mhook/activity/SignBypassActivity;

    invoke-static {p1}, Lcn/mhook/activity/SignBypassActivity;->-$$Nest$mshowReuseDialog(Lcn/mhook/activity/SignBypassActivity;)V

    :cond_9
    return-void
.end method
