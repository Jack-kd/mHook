.class Lcn/mhook/mhook/xposed/appxw/AppXWFX$5;
.super Lde/robv/android/xposed/XC_MethodHook;
.source "AppXWFX.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/mhook/xposed/appxw/AppXWFX;->hookFiles()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/mhook/xposed/appxw/AppXWFX;


# direct methods
.method constructor <init>(Lcn/mhook/mhook/xposed/appxw/AppXWFX;)V
    .locals 0

    .line 110
    iput-object p1, p0, Lcn/mhook/mhook/xposed/appxw/AppXWFX$5;->this$0:Lcn/mhook/mhook/xposed/appxw/AppXWFX;

    invoke-direct {p0}, Lde/robv/android/xposed/XC_MethodHook;-><init>()V

    return-void
.end method


# virtual methods
.method protected beforeHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 113
    invoke-super {p0, p1}, Lde/robv/android/xposed/XC_MethodHook;->beforeHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)V

    if-eqz p1, :cond_6

    .line 114
    iget-object v0, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    if-eqz v0, :cond_6

    iget-object v0, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    array-length v0, v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 115
    :cond_0
    iget-object p1, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    const/4 v0, 0x0

    aget-object p1, p1, v0

    .line 117
    instance-of v0, p1, Ljava/lang/String;

    if-eqz v0, :cond_1

    .line 118
    check-cast p1, Ljava/lang/String;

    goto :goto_0

    .line 119
    :cond_1
    instance-of v0, p1, Ljava/io/File;

    if-eqz v0, :cond_6

    .line 120
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_0
    if-eqz p1, :cond_6

    .line 124
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_1

    .line 125
    :cond_2
    invoke-static {p1}, Lcn/mhook/mhook/xposed/appxw/AppXWFX;->-$$Nest$smisNoisyPath(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    goto :goto_1

    .line 126
    :cond_3
    iget-object v0, p0, Lcn/mhook/mhook/xposed/appxw/AppXWFX$5;->this$0:Lcn/mhook/mhook/xposed/appxw/AppXWFX;

    invoke-static {v0}, Lcn/mhook/mhook/xposed/appxw/AppXWFX;->-$$Nest$fgetfileSeen(Lcn/mhook/mhook/xposed/appxw/AppXWFX;)Ljava/util/Set;

    move-result-object v0

    monitor-enter v0

    .line 127
    :try_start_0
    iget-object v1, p0, Lcn/mhook/mhook/xposed/appxw/AppXWFX$5;->this$0:Lcn/mhook/mhook/xposed/appxw/AppXWFX;

    invoke-static {v1}, Lcn/mhook/mhook/xposed/appxw/AppXWFX;->-$$Nest$fgetfileSeen(Lcn/mhook/mhook/xposed/appxw/AppXWFX;)Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    monitor-exit v0

    return-void

    .line 128
    :cond_4
    iget-object v1, p0, Lcn/mhook/mhook/xposed/appxw/AppXWFX$5;->this$0:Lcn/mhook/mhook/xposed/appxw/AppXWFX;

    invoke-static {v1}, Lcn/mhook/mhook/xposed/appxw/AppXWFX;->-$$Nest$fgetfileSeen(Lcn/mhook/mhook/xposed/appxw/AppXWFX;)Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->size()I

    move-result v1

    const/16 v2, 0x1f4

    if-lt v1, v2, :cond_5

    monitor-exit v0

    return-void

    .line 129
    :cond_5
    iget-object v1, p0, Lcn/mhook/mhook/xposed/appxw/AppXWFX$5;->this$0:Lcn/mhook/mhook/xposed/appxw/AppXWFX;

    invoke-static {v1}, Lcn/mhook/mhook/xposed/appxw/AppXWFX;->-$$Nest$fgetfileSeen(Lcn/mhook/mhook/xposed/appxw/AppXWFX;)Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 130
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 133
    const-string/jumbo v0, "\u8bbf\u95ee\u5b58\u50a8"

    new-instance v1, Lcom/alibaba/fastjson/JSONArray;

    invoke-direct {v1}, Lcom/alibaba/fastjson/JSONArray;-><init>()V

    const/4 v2, 0x0

    invoke-static {v2, v1}, Lcn/mhook/mhook/xposed/utils/H;->putDetail(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;Lcom/alibaba/fastjson/JSONArray;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v1

    invoke-static {v0, p1, v1}, Lcn/mhook/mhook/xposed/utils/H;->msg(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcn/mhook/mhook/xposed/utils/H;->p(Ljava/lang/String;)V

    return-void

    :catchall_0
    move-exception p1

    .line 130
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1

    :cond_6
    :goto_1
    return-void
.end method
