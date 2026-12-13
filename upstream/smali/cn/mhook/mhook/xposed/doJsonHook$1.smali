.class Lcn/mhook/mhook/xposed/doJsonHook$1;
.super Lde/robv/android/xposed/XC_MethodReplacement;
.source "doJsonHook.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/mhook/xposed/doJsonHook;->getReturnHook(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/mhook/xposed/doJsonHook;

.field final synthetic val$className:Ljava/lang/String;

.field final synthetic val$returnData:Ljava/lang/String;

.field final synthetic val$returnType:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcn/mhook/mhook/xposed/doJsonHook;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 68
    iput-object p1, p0, Lcn/mhook/mhook/xposed/doJsonHook$1;->this$0:Lcn/mhook/mhook/xposed/doJsonHook;

    iput-object p2, p0, Lcn/mhook/mhook/xposed/doJsonHook$1;->val$className:Ljava/lang/String;

    iput-object p3, p0, Lcn/mhook/mhook/xposed/doJsonHook$1;->val$returnData:Ljava/lang/String;

    iput-object p4, p0, Lcn/mhook/mhook/xposed/doJsonHook$1;->val$returnType:Ljava/lang/String;

    invoke-direct {p0}, Lde/robv/android/xposed/XC_MethodReplacement;-><init>()V

    return-void
.end method


# virtual methods
.method protected replaceHookedMethod(Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;)Ljava/lang/Object;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 71
    iget-object v0, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->method:Ljava/lang/reflect/Member;

    invoke-interface {v0}, Ljava/lang/reflect/Member;->getName()Ljava/lang/String;

    move-result-object v0

    .line 72
    new-instance v1, Lcom/alibaba/fastjson/JSONObject;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Lcom/alibaba/fastjson/JSONObject;-><init>(Z)V

    .line 73
    new-instance v2, Lcom/alibaba/fastjson/JSONArray;

    invoke-direct {v2}, Lcom/alibaba/fastjson/JSONArray;-><init>()V

    .line 74
    iget-object v3, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    if-eqz v3, :cond_0

    .line 75
    iget-object v3, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    array-length v4, v3

    const/4 v5, 0x0

    :goto_0
    if-ge v5, v4, :cond_0

    aget-object v6, v3, v5

    .line 76
    invoke-virtual {v2, v6}, Lcom/alibaba/fastjson/JSONArray;->add(Ljava/lang/Object;)Z

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 79
    :cond_0
    const-string/jumbo v3, "\u53c2\u6570"

    invoke-virtual {v1, v3, v2}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 80
    iget-object v2, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->method:Ljava/lang/reflect/Member;

    iget-object v3, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->thisObject:Ljava/lang/Object;

    iget-object p1, p1, Lde/robv/android/xposed/XC_MethodHook$MethodHookParam;->args:[Ljava/lang/Object;

    invoke-static {v2, v3, p1}, Lde/robv/android/xposed/XposedBridge;->invokeOriginalMethod(Ljava/lang/reflect/Member;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    const-string/jumbo v2, "\u8fd4\u56de\u503c"

    invoke-virtual {v1, v2, p1}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 81
    const-string/jumbo p1, "\u8c03\u7528"

    invoke-static {}, Lcn/mhook/mhook/xposed/utils/H;->getStackTrace()Lcom/alibaba/fastjson/JSONArray;

    move-result-object v2

    invoke-virtual {v1, p1, v2}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 82
    new-instance p1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "\u4fee\u6539--"

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcn/mhook/mhook/xposed/doJsonHook$1;->val$className:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, "--"

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string/jumbo v0, "\u7684\u8fd4\u56de\u503c\u4e3a--"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v0, p0, Lcn/mhook/mhook/xposed/doJsonHook$1;->val$returnData:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string/jumbo v0, "\u8f93\u51fa\u65e5\u5fd7"

    invoke-static {v0, p1, v1}, Lcn/mhook/mhook/xposed/utils/H;->msg(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcn/mhook/mhook/xposed/utils/H;->p(Ljava/lang/String;)V

    .line 83
    iget-object p1, p0, Lcn/mhook/mhook/xposed/doJsonHook$1;->this$0:Lcn/mhook/mhook/xposed/doJsonHook;

    iget-object v0, p0, Lcn/mhook/mhook/xposed/doJsonHook$1;->val$returnType:Ljava/lang/String;

    iget-object v1, p0, Lcn/mhook/mhook/xposed/doJsonHook$1;->val$returnData:Ljava/lang/String;

    invoke-static {p1, v0, v1}, Lcn/mhook/mhook/xposed/doJsonHook;->-$$Nest$mgetReturn(Lcn/mhook/mhook/xposed/doJsonHook;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
