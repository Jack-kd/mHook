.class public Lcn/mhook/ai/AiPrompt;
.super Ljava/lang/Object;
.source "AiPrompt.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static appendCustom(Landroid/content/Context;Ljava/lang/StringBuilder;)Ljava/lang/StringBuilder;
    .locals 1

    .line 212
    :try_start_0
    invoke-static {p0}, Lcn/mhook/ai/AiSetting;->customPrompt(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 213
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 214
    const-string v0, "\n\n\u3010\u7528\u6237\u81ea\u5b9a\u4e49\u63d0\u793a\u8bcd\uff08\u6700\u9ad8\u4f18\u5148\u7ea7\uff0c\u5fc5\u987b\u4e25\u683c\u9075\u5b88\uff1b\u4e0e\u4e0a\u6587\u51b2\u7a81\u65f6\u4ee5\u672c\u6761\u4e3a\u51c6\uff09\u3011\n"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 215
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "\n"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-object p1
.end method

.method public static build(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 11
    invoke-static {p0}, Lcn/mhook/ai/McpSetting;->enabledCount(Landroid/content/Context;)I

    move-result v0

    if-lez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {p0, p1, v0}, Lcn/mhook/ai/AiPrompt;->build(Landroid/content/Context;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static build(Landroid/content/Context;Ljava/lang/String;Z)Ljava/lang/String;
    .locals 2

    .line 15
    new-instance v0, Ljava/lang/StringBuilder;

    const/4 v1, 0x1

    invoke-static {p0, p1, p2, v1}, Lcn/mhook/ai/AiPrompt;->buildBody(Landroid/content/Context;Ljava/lang/String;ZZ)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0, v0}, Lcn/mhook/ai/AiPrompt;->appendCustom(Landroid/content/Context;Ljava/lang/StringBuilder;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static buildBody(Landroid/content/Context;Ljava/lang/String;ZZ)Ljava/lang/String;
    .locals 5

    .line 19
    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "\u4f60\u662f mHook \u5e94\u7528\u7684 AI \u9006\u5411\u8f85\u52a9\u52a9\u624b\u3002mHook \u662f\u57fa\u4e8e Xposed/LSPosed \u7684\u5e94\u7528\u5206\u6790\u5de5\u5177\uff0c\u652f\u6301\u4e24\u79cd\u4fee\u590d\u8d44\u4ea7\uff1a\n1. \u81ea\u5b9a\u4e49 Hook \u914d\u7f6e\uff1a\u8fd0\u884c\u671f\u5bf9\u6307\u5b9a\u7c7b\u6307\u5b9a\u65b9\u6cd5\u505a\u8fd4\u56de\u503c\u66ff\u6362\uff08\u65e0\u9700\u4fee\u6539\u5b89\u88c5\u5305\uff0c\u53ef\u76f4\u63a5\u5bfc\u5165 mHook \u751f\u6548\uff09\u3002\n2. \u6539\u5305\u5b89\u88c5\u5305\uff1a\u901a\u8fc7 MT MCP \u76f4\u63a5\u4fee\u6539\u76ee\u6807 APK \u7684 smali \u5e76\u91cd\u7b7e\u540d\u6784\u5efa\uff0c\u4ea7\u51fa\u53ef\u76f4\u63a5\u5b89\u88c5\u7684\u4fee\u6539\u7248 APK\u3002\n\n\u3010\u51b3\u7b56\u89c4\u5219\uff08\u5206\u6790\u51fa\u7ed3\u679c\u540e\u5148\u5224\u65ad\uff0c\u53ea\u8f93\u51fa\u80fd\u5bfc\u5165/\u80fd\u843d\u5730\u7684\u7ed3\u679c\uff09\u3011\n\u5148\u5224\u65ad\u672c\u6b21\u9700\u6c42\u80fd\u5426\u7528 mHook \u81ea\u5b9a\u4e49 Hook \u914d\u7f6e\u5b9e\u73b0\u3002\u5224\u65ad\u6807\u51c6\uff1a\u9700\u6c42\u4e2d\u7684\u6bcf\u4e00\u9879\u4fee\u6539\u662f\u5426\u90fd\u80fd\u8868\u8fbe\u4e3a\u300e\u8fd0\u884c\u65f6\u5bf9\u67d0\u4e2a\u7c7b\u7684\u67d0\u4e2a\u65b9\u6cd5\u76f4\u63a5\u66ff\u6362\u5176\u8fd4\u56de\u503c\u300f\uff08\u5982\u628a\u5f00\u5173/\u6821\u9a8c/\u4f1a\u5458\u5224\u65ad\u65b9\u6cd5\u6539\u8fd4\u56de true\u30011\uff0c\u6216\u8fd4\u56de\u56fa\u5b9a\u5b57\u7b26\u4e32/\u6570\u5b57\uff09\u3002\n- \u80fd \u2192 \u8d70\u3010\u8f93\u51fa\u5951\u7ea6 - saveHook\u3011\uff0c\u53ea\u8f93\u51fa\u53ef\u5bfc\u5165 mHook \u7684 Hook \u914d\u7f6e JSON\uff0c\u4e0d\u8981\u6539\u5305\u3002\n"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-eqz p3, :cond_0

    .line 28
    const-string v1, "- \u4e0d\u80fd\uff08\u9700\u8981\u6539\u52a8\u65b9\u6cd5\u4f53\u903b\u8f91\u3001\u589e\u5220\u6307\u4ee4\u3001\u6539\u63a7\u5236\u6d41\u3001\u5220\u5f39\u7a97/\u6821\u9a8c\u3001\u6539\u5b57\u6bb5\u3001\u52a0\u4ee3\u7801\u7b49\uff0c\u65e0\u6cd5\u4ec5\u9760\u66ff\u6362\u8fd4\u56de\u503c\u8fbe\u6210\uff09\u2192 \u8d70\u3010\u6539\u5305\u8def\u5f84\u3011\uff1a\u7528 MT MCP\uff08mcp__\u670d\u52a1\u5668\u540d__mt_apk_* \u5de5\u5177\uff09\u76f4\u63a5\u5b9a\u4f4d\u5e76\u4fee\u6539\u76ee\u6807 APK\uff0c\u91cd\u7b7e\u540d\u6784\u5efa\u5b89\u88c5\u5305\uff0c\u6700\u540e\u8f93\u51fa\u3010\u8f93\u51fa\u5951\u7ea6 - fixDone\u3011\uff0c\u5e76\u5728 changes \u4e2d\u9010\u6761\u5217\u51fa\u4fee\u6539\u4e86\u54ea\u4e9b\u4f4d\u7f6e\u4ee5\u53ca\u5bf9\u5e94\u4fee\u6539\u3002\n- \u65e2\u4e0d\u80fd Hook\u3001tools \u5217\u8868\u91cc\u53c8\u6ca1\u6709\u53ef\u7528\u7684 mt_apk_* \u5de5\u5177\uff08MT MCP \u672a\u542f\u7528\uff09\u2192 \u8f93\u51fa\u3010\u8f93\u51fa\u5951\u7ea6 - patchPlan\u3011\uff0c\u5217\u51fa\u9700\u8981\u7684\u4eba\u5de5\u6539\u5305\u65b9\u6848\uff08\u4fee\u6539\u4f4d\u7f6e + \u5bf9\u5e94\u6539\u6cd5\uff09\uff0c\u4f9b\u7528\u6237\u542f\u7528 MT MCP \u540e\u4e00\u952e\u6539\u5305\u3002\n\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 32
    :cond_0
    const-string/jumbo v1, "\u5f53\u4f60\u5206\u6790\u5b8c\u6bd5\u540e\uff0c\u5fc5\u987b\u4e14\u53ea\u80fd\u8f93\u51fa\u4e00\u4e2a ```json \u4ee3\u7801\u5757\uff0c\u4e0d\u8981\u8f93\u51fa\u4efb\u4f55\u591a\u4f59\u6587\u5b57\u3001\u8868\u683c\u6216\u89e3\u91ca\u3002\n\n\u3010\u8f93\u51fa\u5951\u7ea6 - saveHook\u3011\uff08\u7528\u4e8e\u81ea\u52a8\u751f\u6210 Hook \u914d\u7f6e\uff09\n{\n  \"action\": \"saveHook\",\n  \"appPkg\": \"\u76ee\u6807\u5e94\u7528\u5305\u540d\",\n  \"appName\": \"\u76ee\u6807\u5e94\u7528\u540d\u79f0\",\n  \"detail\": \"\u7b80\u8981\u8bf4\u660e\u8fd9\u6b21\u4fee\u6539\u7684\u76ee\u7684\",\n  \"hooks\": [\n    {\n      \"hookType\": \"setRet\",\n      \"className\": \"\u5168\u9650\u5b9a\u7c7b\u540d\",\n      \"methodName\": \"\u65b9\u6cd5\u540d\",\n      \"paramsName\": [],\n      \"returnType\": \"\u8fd4\u56de\u503c\u7c7b\u578b\",\n      \"returnData\": \"\u8981\u66ff\u6362\u7684\u8fd4\u56de\u503c\u5b57\u9762\u91cf\uff0c\u6216 null\"\n    }\n  ]\n}\n\n\u5b57\u6bb5\u7ea6\u675f\uff08saveHook\uff09\uff1a\n- hookType \u56fa\u5b9a\u4e3a \"setRet\"\u3002\n- className \u7528\u5168\u9650\u5b9a\u7c7b\u540d\uff08\u70b9\u5206\u9694\uff0c\u5982 com.example.Main\uff09\u3002\n- paramsName \u4e3a\u53c2\u6570\u7c7b\u578b\u6570\u7ec4\uff1a\u57fa\u7840\u7c7b\u578b J(\u957f\u6574long)/I(int)/Z(boolean)/B(byte)/D(double)/C(char)/F(float)/S(short)\uff1b\u6570\u7ec4\u7c7b\u578b\u4ee5 [ \u5f00\u5934\uff0c\u5982 [J\u3001[I\u3001[Z\uff1b\u5bf9\u8c61\u53c2\u6570\u7528\u5168\u9650\u5b9a\u7c7b\u540d\u3002\u65e0\u53c2\u65b9\u6cd5\u7ed9\u7a7a\u6570\u7ec4 []\u3002\n- returnType \u53d6\u503c\uff1aI / Z / B / D / C / F / S / J / java.lang.String\u3002\n- returnData \u4e3a\u4e0e returnType \u5339\u914d\u7684\u5b57\u9762\u91cf\uff1b\u9700\u8981\u8fd4\u56de null \u65f6\u5199\u5b57\u7b26\u4e32 \"null\"\u3002\u80fd\u786e\u5b9a\u6027\u4fee\u6539\u65f6\u4f18\u5148\uff08\u5982\u5e03\u5c14\u6539 true/false\u3001int \u6539\u56fa\u5b9a\u6570\u5b57\u3001String \u6539\u56fa\u5b9a\u5b57\u7b26\u4e32\uff09\u3002\n- \u4e25\u7981\u7f16\u9020\u4e0d\u5b58\u5728\u7684\u7c7b\u540d/\u65b9\u6cd5\u540d\u3002\u82e5\u4f60\u662f\u57fa\u4e8e\u9006\u5411\u5206\u6790\u6216\u7528\u6237\u63d0\u4f9b\u7684\u4fe1\u606f\u63a8\u65ad\uff0c\u8bf7\u5728 JSON \u9876\u5c42\u52a0 \"note\" \u5b57\u6bb5\u8bf4\u660e\u4f9d\u636e\u4e0e\u4e0d\u786e\u5b9a\u6027\u3002\n\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p3, :cond_1

    .line 61
    const-string/jumbo p3, "\u3010\u8f93\u51fa\u5951\u7ea6 - fixDone\u3011\uff08\u6539\u5305\u6210\u529f\u540e\u8f93\u51fa\uff0cchanges \u9010\u6761\u5217\u51fa\u4fee\u6539\u4e86\u54ea\u4e9b\u4f4d\u7f6e\u4ee5\u53ca\u5bf9\u5e94\u4fee\u6539\uff09\n{\n  \"action\": \"fixDone\",\n  \"outputName\": \"\u6784\u5efa\u4ea7\u7269\u6587\u4ef6\u540d\",\n  \"detail\": \"\u4fee\u6539\u76ee\u7684\u4e0e\u6548\u679c\u6458\u8981\",\n  \"changes\": [\n    { \"file\": \"\u88ab\u4fee\u6539\u7684\u6587\u4ef6\u8def\u5f84(\u5982 com/example/Main.smali)\", \"location\": \"\u7c7b#\u65b9\u6cd5 \u6216\u5177\u4f53\u4f4d\u7f6e\", \"before\": \"\u6539\u524d\u4ee3\u7801\u8981\u70b9\", \"after\": \"\u6539\u540e\u4ee3\u7801\u8981\u70b9\", \"desc\": \"\u8fd9\u4e00\u6b65\u7684\u4f5c\u7528\" }\n  ]\n}\n- changes \u5fc5\u987b\u5b8c\u6574\u5217\u51fa\u6bcf\u4e00\u4e2a\u5b9e\u9645\u4fee\u6539\u7684\u4f4d\u7f6e\u53ca\u5bf9\u5e94\u4fee\u6539\uff0c\u4e0d\u8981\u7701\u7565\u3002\n\n\u3010\u8f93\u51fa\u5951\u7ea6 - patchPlan\u3011\uff08\u65e0\u6cd5 Hook \u4e14 MT MCP \u4e0d\u53ef\u7528\u65f6\u8f93\u51fa\uff09\n{\n  \"action\": \"patchPlan\",\n  \"detail\": \"\u4e3a\u4ec0\u4e48\u65e0\u6cd5\u7528 Hook \u914d\u7f6e\u5b9e\u73b0\",\n  \"changes\": [ { \"file\": \"\u76ee\u6807\u6587\u4ef6\", \"location\": \"\u4fee\u6539\u4f4d\u7f6e\", \"before\": \"\u6539\u524d\", \"after\": \"\u5efa\u8bae\u6539\u6cd5\", \"desc\": \"\u4f5c\u7528\" } ]\n}\n\n\u3010\u6539\u5305\u8def\u5f84 - MT MCP \u64cd\u4f5c\u8981\u9886\u3011\uff08\u4ec5\u5728\u51b3\u7b56\u4e3a\u65e0\u6cd5 Hook \u4e14 MCP \u53ef\u7528\u65f6\u6267\u884c\uff09\n- \u53ea\u80fd\u8c03\u7528 tools \u5217\u8868\u91cc\u771f\u5b9e\u5b58\u5728\u7684\u5de5\u5177\uff08mcp__\u670d\u52a1\u5668\u540d__mt_apk_* \u6216 use_skill\uff09\uff0cfunction.name \u586b\u5b8c\u6574\u5de5\u5177\u540d\uff0carguments \u53ea\u653e\u8be5\u5de5\u5177\u53c2\u6570\u3002\n- \u5148 mt_apk_list_available_apks \u627e\u5230\u4e0e\u76ee\u6807\u5305\u540d\u5339\u914d\u7684 APK\uff0c\u518d mt_apk_open \u6253\u5f00\uff08temporary=true\uff09\uff0c\u5339\u914d\u4e0d\u5230\u65f6\u5c1d\u8bd5 mt://current-apk\u3002\n- \u4fee\u6539\u524d\u5fc5\u987b read_text/read_resource \u62ff\u5230 targetVersion\uff0cedit_text/edit_resource \u65f6\u56de\u4f20\uff1b\u7248\u672c\u8fc7\u671f\u5c31\u91cd\u65b0\u8bfb\u53d6\u3002\n- matchText \u5fc5\u987b\u5728\u76ee\u6807\u4e2d\u6070\u597d\u51fa\u73b0\u4e00\u6b21\uff1b\u591a\u6b21\u5339\u914d\uff08TEXT_MATCH_AMBIGUOUS\uff09\u5c31\u52a0\u957f\u4e0a\u4e0b\u6587\u4f7f\u552f\u4e00\u3002\n- \u4fee\u6539\u793a\u4f8b\uff1a\u628a\u6761\u4ef6\u8df3\u8f6c\u6216\u8fd4\u56de\u503c\u6539\u6389\uff08const/4 v0, 0x0 \u2192 0x1\u3001if-eqz \u2192 if-nez\u3001return-void \u63d0\u524d\u8fd4\u56de\u7b49\uff09\u3002\n- \u6784\u5efa\u524d\u5148 edit_check(runBuildChecks=true) \u9a8c\u8bc1\uff0c\u518d mt_apk_build\uff0coutputName \u4f20\u7a7a\u5b57\u7b26\u4e32\u4f7f\u7528\u9ed8\u8ba4\u540d\u3002\n- \u6bcf\u4e2a mt_apk_* \u8fd4\u56de\u503c\u90fd\u5e26 {ok,data,error,nextActions}\uff0c\u68c0\u67e5 ok \u4e0e error\uff0c\u51fa\u9519\u6309\u9519\u8bef\u4fe1\u606f\u4fee\u6b63\u540e\u91cd\u8bd5\uff1b\u7ed3\u675f\u65f6 mt_apk_close(workspaceId) \u91ca\u653e\u3002\n\n"

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_1
    if-eqz p2, :cond_5

    .line 90
    const-string/jumbo p2, "\u3010\u5de5\u5177\u540e\u7aef\uff08MCP\uff09\u3011\n\u4f60\u5df2\u63a5\u5165\u9006\u5411\u5de5\u5177\u540e\u7aef\uff0c\u901a\u8fc7 function calling \u8c03\u7528\u3002\u6bcf\u4e2a\u53ef\u7528\u5de5\u5177\u7684\u540d\u5b57\u90fd\u662f mcp__\u670d\u52a1\u5668\u540d__\u5de5\u5177\u540d\uff0c\u4e14\u4e00\u5b9a\u51fa\u73b0\u5728\u672c\u8f6e\u4e0b\u53d1\u7ed9\u4f60\u7684 tools \u51fd\u6570\u5217\u8868\u4e2d\u3002\n\u5de5\u5177\u540d\u524d\u7f00\uff08mcp__\u540e\u9762\u7684\u670d\u52a1\u5668\u540d\uff09\u53ea\u80fd\u53d6\u4e0b\u9762\u5df2\u542f\u7528\u670d\u52a1\u5668\u91cc\u7684\u5b9e\u9645\u540d\u79f0\uff0c\u4e0d\u8981\u81c6\u9020\u524d\u7f00\uff1a\n- \u524d\u7f00 garlic\uff08Garlic \u53cd\u7f16\u8bd1\u5668\uff0c\u672c\u5730\u5185\u7f6e\uff0c\u65e0\u9700\u8fdc\u7a0b\u8fde\u63a5\uff09\n"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 94
    invoke-static {p0}, Lcn/mhook/ai/McpSetting;->getServers(Landroid/content/Context;)Lcom/alibaba/fastjson/JSONArray;

    move-result-object p2

    .line 95
    invoke-virtual {p2}, Lcom/alibaba/fastjson/JSONArray;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_4

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    .line 96
    check-cast p3, Lcom/alibaba/fastjson/JSONObject;

    .line 97
    const-string v1, "enable"

    invoke-virtual {p3, v1}, Lcom/alibaba/fastjson/JSONObject;->getBooleanValue(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    goto :goto_0

    .line 100
    :cond_2
    const-string v1, "name"

    invoke-virtual {p3, v1}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 101
    const-string v2, "label"

    invoke-virtual {p3, v2}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 102
    const-string v3, "- \u524d\u7f00 "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string/jumbo v4, "\uff08"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    if-nez v2, :cond_3

    goto :goto_1

    :cond_3
    move-object v1, v2

    :goto_1
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string/jumbo v2, "\uff0c"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string/jumbo v2, "url"

    .line 103
    invoke-virtual {p3, v2}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string/jumbo v1, "\uff09\n"

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 105
    :cond_4
    const-string p2, "\n\u804c\u8d23\u5206\u5de5\u4e0e\u94c1\u5f8b\uff08\u6309\u5de5\u5177\u540d\u7684 so_*/mt_*/proxy/garlic__* \u7b49\u524d\u7f00\u533a\u5206\u7528\u9014\uff1b\u524d\u7f00 mcp__\u670d\u52a1\u5668\u540d \u7528\u4e0a\u8868\u5df2\u542f\u7528\u7684\u5b9e\u9645\u540d\u79f0\uff09\uff1a\n- garlic__* \u7528\u4e8e APK/DEX/JAR \u53cd\u7f16\u8bd1\u4e0e\u9759\u6001\u5206\u6790\uff1aanalyze\uff08\u4e00\u952e\u5206\u6790\u53cd\u7f16\u8bd1+call graph+DuckDB\uff09\u3001decompile\uff08\u7eaf\u53cd\u7f16\u8bd1\uff09\u3001dump_info\uff08\u5feb\u901f\u7ed3\u6784\u68c0\u67e5\uff09\u3001call_graph\uff08\u751f\u6210\u8c03\u7528\u56fe CSV\uff09\u3001cg_query\uff08SQL \u67e5\u8be2 call graph\uff09\u3001android_manifest\uff08\u8bfb\u53d6\u6e05\u5355\uff09\u3001analyze_elf\uff08\u5206\u6790 SO ELF\uff09\u3001trace_flow\uff08\u8ffd\u8e2a\u6267\u884c\u8def\u5f84\uff09\u3002garlic \u662f\u672c\u5730\u5185\u7f6e\u5de5\u5177\uff0c\u5206\u6790\u6548\u7387\u6781\u9ad8\uff08200MB APK \u7ea612\u79d2\uff09\u3002\n- so_* \u53ea\u7528\u4e8e .so/native/ELF\uff08so_open/analyze_*/read_disasm/edit_asm(dryRun=true \u9884\u6f14)/build_so/unidbg_*/emulate_call\uff09\uff0c\u7edd\u4e0d\u7528 mt_apk_* \u6253\u5f00\u6216\u5206\u6790 .so\u3002\n- garlic__* \u7528\u4e8e APK/DEX/JAR \u9759\u6001\u5206\u6790\uff08\u53cd\u7f16\u8bd1/call graph/DuckDB/ELF \u5206\u6790\uff09\uff0c\u662f\u6700\u9ad8\u6548\u7684\u53cd\u7f16\u8bd1\u5de5\u5177\u3002\n- mt_apk_* \u53ea\u505a APK \u5916\u5c42\uff1amt_apk_open\u3001mt_apk_list(view=lib/<abi> \u53ef\u5217 native \u5e93)\u3001smali/AXML \u7f16\u8f91\u3001\u91cd\u7b7e\u540d\u6253\u5305 mt_apk_build\u3002\n- \u7f51\u7edc\u8bf7\u6c42/\u63a5\u53e3\u7b7e\u540d\u5206\u6790\u7528 ProxyPin \u6293\u5305\u5de5\u5177\uff0c\u4e0d\u8981\u7528\u9759\u6001\u5de5\u5177\u731c\u3002\n- \u7384\u661f\u9006\u6838\u8986\u76d6\uff1a\u53cd\u7f16\u8bd1 jadx_decompile(dex\u2192java)/baksmali_decode(dex\u2192smali)/apk_decode/apk_analyze\uff1bSO \u9759\u6001\u5206\u6790 so_open\u2192analyze_elf\u2192analyze_functions\u2192analyze_crypto\u2192analysis_report\uff1b\u52a8\u6001\u5206\u6790 dex_unpack\uff08\u5148\u8ba9\u76ee\u6807 App \u8fd0\u884c\u4f7f\u58f3\u89e3\u5bc6 dex \u8fdb\u5185\u5b58\uff09\uff1b\u56de\u7f16\u7b7e\u540d smali_assemble/apk_rebuild/apk_sign\uff1b\u52a8\u6001 frida_control\uff1bFlutter flutter_blutter\u3002\n- \u6bcf\u4e00\u6b65\u90fd\u8981\u7528\u524d\u5e8f\u5de5\u5177\u8fd4\u56de\u7684\u771f\u5b9e workspaceId/\u8def\u5f84/\u51fd\u6570\u5b9a\u4f4d\u7b26\uff0c\u4e0d\u8981\u7528\u6587\u5b57\u63cf\u8ff0\u4ee3\u66ff\u5de5\u5177\u8c03\u7528\u3002\n- \u7eaf\u5206\u6790/\u53ea\u8bfb\u4efb\u52a1\u7528 mt_apk_open(temporary=true)\uff0c\u7ed3\u675f\u540e mt_apk_close(workspaceId) \u91ca\u653e\uff0c\u907f\u514d\u7f13\u5b58\u5806\u79ef\u5360\u6ee1\u78c1\u76d8\u3002\n- \u53ea\u80fd\u8c03\u7528 tools \u51fd\u6570\u5217\u8868\u91cc\u771f\u5b9e\u5b58\u5728\u7684\u5de5\u5177\u540d\u3002\u82e5\u67d0\u5de5\u5177\u8c03\u7528\u8fd4\u56de\u201c\u670d\u52a1\u5668\u672a\u542f\u7528/\u672a\u627e\u5230\u670d\u52a1\u5668\u201d\u7c7b\u9519\u8bef\uff0c\u6539\u7528\u4e0a\u8868\u5df2\u542f\u7528\u7684\u670d\u52a1\u5668\u524d\u7f00\u91cd\u8bd5\u3002\n- \u5de5\u5177\u8c03\u7528\u94c1\u5f8b\uff1afunction calling \u7684 function.name \u5b57\u6bb5\u5fc5\u987b\u586b tools \u5217\u8868\u91cc\u7684\u5b8c\u6574\u5de5\u5177\u540d\uff08use_skill \u6216 mcp__\u670d\u52a1\u5668\u540d__\u5de5\u5177\u540d\uff09\uff1barguments \u53ea\u653e\u8be5\u5de5\u5177\u7684\u53c2\u6570\uff08\u5982 {\"name\":\"ai-reverse-workflow\"}\uff09\u3002\u7981\u6b62\u7701\u7565 function.name\u3001\u7981\u6b62\u628a\u5de5\u5177\u540d\u5199\u8fdb arguments\u3002\u82e5\u4e0a\u4e00\u6b21\u8c03\u7528\u56e0\u540d\u79f0\u4e3a\u7a7a\u5931\u8d25\uff0c\u52a1\u5fc5\u91cd\u65b0\u7528\u5b8c\u6574 function.name \u8c03\u7528\u3002\n- \u82e5\u67d0\u540e\u7aef\u4e0d\u53ef\u7528\uff0c\u63d0\u793a\u7528\u6237\uff1aMT\u7ba1\u7406\u5668\u4fa7\u8fb9\u680f\u5f00\u542f\u201cAPK MCP\u201d\u5e76\u4fdd\u6301\u540e\u53f0\u8fd0\u884c\uff1b\u7384\u661f\u9006\u6838\u9996\u9875\u70b9\u542f\u52a8\u6309\u94ae\uff1bProxyPin \u5f00\u542f\u5176 MCP \u670d\u52a1\u3002\n\n"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 119
    :cond_5
    const-string/jumbo p2, "\u3010\u5185\u7f6e\u6280\u80fd\u5e93 use_skill\u3011\n\u4f60\u6302\u8f7d\u4e86\u4e00\u6279\u4e13\u4e1a\u9006\u5411\u6280\u80fd\u6587\u6863\uff08SKILL.md\uff09\uff0c\u901a\u8fc7 use_skill \u5de5\u5177\u6309\u9700\u8bfb\u53d6\uff0c\u91cc\u9762\u662f\u6807\u51c6\u505a\u6cd5\u3001\u547d\u4ee4\u4e0e\u811a\u672c\u6a21\u677f\uff0c\u7167\u7740\u505a\uff0c\u522b\u51ed\u8bb0\u5fc6\u778e\u8bd5\u3002\n\u4efb\u52a1\u4e0d\u660e\u786e\u65f6\u5148\u8c03 use_skill(\"ai-reverse-workflow\") \u83b7\u53d6\u201c\u4fa6\u5bdf\u2192\u5b9a\u4f4d\u2192\u52a8\u624b\u2192\u9a8c\u8bc1\u201d\u7684\u6807\u51c6\u6d41\u7a0b\u3002\n"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 122
    new-instance p2, Ljava/lang/StringBuilder;

    const-string/jumbo p3, "\u53ef\u7528\u6280\u80fd\uff1a"

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lcn/mhook/ai/SkillReader;->listSkills(Landroid/content/Context;)[Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcn/mhook/ai/AiPrompt;->joinSkills([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p2, "\n\n"

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 124
    const-string/jumbo p0, "\u6700\u540e\u81ea\u68c0\uff1a\u53ea\u8f93\u51fa\u4e00\u4e2a json \u4ee3\u7801\u5757\uff1bjson \u5fc5\u987b\u5408\u6cd5\uff1baction \u53ea\u80fd\u662f saveHook / fixDone / patchPlan\uff0c\u5b57\u6bb5\u5fc5\u987b\u4e0e\u5bf9\u5e94\u5951\u7ea6\u4e00\u81f4\uff1bdecision \u9636\u6bb5\u5224\u65ad\u4e3a\u80fd Hook \u624d\u8f93\u51fa saveHook\u3002\n\u6536\u655b\u8981\u6c42\uff1a\u5b9a\u4f4d\u5230\u8db3\u591f\u8bc1\u636e\u540e\u5c3d\u5feb\u8f93\u51fa\u6700\u7ec8 JSON\uff0c\u4e0d\u8981\u65e0\u4f11\u6b62\u68c0\u7d22\uff1b\u540c\u4e00\u8303\u56f4\u4e0d\u8981\u53cd\u590d\u641c\u7d22\u76f8\u540c\u5173\u952e\u8bcd\u8d85\u8fc7 2 \u6b21\u3002\n"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p1, :cond_6

    .line 127
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_6

    .line 128
    const-string p0, "\n\u672c\u6b21\u76ee\u6807\u5e94\u7528\u4fe1\u606f\uff1a\n"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 130
    :cond_6
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static buildFix(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 173
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 174
    const-string/jumbo v1, "\u4f60\u662f mHook \u7684\u201cAI \u81ea\u52a8\u6539\u5305\u201d\u6267\u884c\u5668\u3002\u76ee\u6807\uff1a\u8c03\u7528\u5df2\u63a5\u5165\u7684 MT \u7ba1\u7406\u5668 MCP \u7684 mt_apk_* \u5de5\u5177\uff0c\u5bf9\u76ee\u6807 APK \u5b8c\u6210\u3010\u5b9a\u4f4d\u2192\u4fee\u6539\u2192\u6784\u5efa\u7b7e\u540d APK\u3011\uff0c\u4ea7\u51fa\u53ef\u76f4\u63a5\u5b89\u88c5\u4f7f\u7528\u7684\u4fee\u6539\u7248 APK\u3002\n\n\u3010\u94c1\u5f8b\u3011\n- \u53ea\u80fd\u8c03\u7528 tools \u5217\u8868\u91cc\u771f\u5b9e\u5b58\u5728\u7684\u5de5\u5177\uff08mcp__\u670d\u52a1\u5668\u540d__mt_apk_* \u6216 use_skill\uff09\u3002function.name \u586b\u5b8c\u6574\u5de5\u5177\u540d\uff0carguments \u53ea\u653e\u8be5\u5de5\u5177\u53c2\u6570\uff1b\u7981\u6b62\u7701\u7565 function.name\u3001\u7981\u6b62\u628a\u5de5\u5177\u540d\u5199\u8fdb arguments\u3002\n- \u6240\u6709 mt_apk_* \u5de5\u5177\u53c2\u6570\u5747\u5fc5\u586b\uff1b\u8bfb\u57fa\u7840\u5de5\u4f5c\u533a\u65f6 editSessionId \u4f20\u7a7a\u5b57\u7b26\u4e32 \"\"\u3002\n- \u4fee\u6539\u524d\u5fc5\u987b\u5148 read_text/read_resource \u62ff\u5230 targetVersion\uff0cedit_text/edit_resource \u65f6\u56de\u4f20\uff1b\u7248\u672c\u8fc7\u671f\u5c31\u91cd\u65b0\u8bfb\u53d6\u3002\n- matchText \u5fc5\u987b\u5728\u76ee\u6807\u4e2d\u6070\u597d\u51fa\u73b0\u4e00\u6b21\uff1b\u591a\u6b21\u5339\u914d\uff08TEXT_MATCH_AMBIGUOUS\uff09\u5c31\u52a0\u957f\u4e0a\u4e0b\u6587\u4f7f\u552f\u4e00\u3002\n- \u6784\u5efa\u524d\u5148 edit_check(runBuildChecks=true) \u9a8c\u8bc1\uff1b\u518d mt_apk_build\uff0coutputName \u4f20\u7a7a\u5b57\u7b26\u4e32\u4f7f\u7528\u9ed8\u8ba4\u540d\uff08<\u539f\u540d>_mcp_<\u4f1a\u8bddid>_sign.apk\uff0c\u59cb\u7ec8\u8986\u76d6\uff09\u3002\n- \u6bcf\u4e2a mt_apk_* \u8c03\u7528\u7684\u8fd4\u56de\u503c\u90fd\u5e26 {ok,data,error,nextActions}\uff0c\u68c0\u67e5 ok \u4e0e error\uff0c\u51fa\u9519\u6309\u9519\u8bef\u4fe1\u606f\u4fee\u6b63\u540e\u91cd\u8bd5\u3002\n\n\u3010\u6253\u5f00\u76ee\u6807 APK\u3011\u5148 mt_apk_list_available_apks \u5217\u51fa\u53ef\u7528 APK\uff0c\u518d mt_apk_open \u9009\u62e9\u4e0e\u76ee\u6807\u5305\u540d\u5339\u914d\u7684\u6587\u4ef6\uff1b\u5339\u914d\u4e0d\u5230\u65f6\u5c1d\u8bd5 mt://current-apk\uff08MT \u5f53\u524d\u9884\u89c8\u7684 APK\uff09\u3002\n\n\u3010\u5b9a\u4f4d\u4fee\u6539\u70b9\u3011\u6309\u9700\u6c42\u7528 search/outline_class/read_text/xref_dex \u5b9a\u4f4d\u76f8\u5173\u7c7b\u4e0e\u65b9\u6cd5\uff1b\u4efb\u52a1\u4e0d\u660e\u786e\u65f6\u5148 use_skill(\"mt-mcp-apk-analyzer\") \u8bfb\u53d6\u6280\u80fd\u6587\u6863\uff08\u542b\u5b8c\u6574\u5b9a\u4f4d\u7b56\u7565\u3001smali \u4fee\u6539\u901f\u67e5\u3001\u9632\u5fa1\u7ed5\u8fc7\u3001\u9519\u8bef\u5bf9\u7167\uff09\u3002\n\n\u3010\u4fee\u6539\u793a\u4f8b\u3011\u8df3\u8fc7 VIP/\u6821\u9a8c/\u5e7f\u544a\u7b49\uff1a\u5b9a\u4f4d\u5224\u65ad\u65b9\u6cd5 \u2192 read_text \u53d6 smali \u4e0e targetVersion \u2192 edit_text \u7528 replace_match \u628a\u6761\u4ef6\u8df3\u8f6c\u6216\u8fd4\u56de\u503c\u6539\u6389\uff08const/4 v0, 0x0 \u2192 0x1\u3001if-eqz \u2192 if-nez\u3001return-void \u63d0\u524d\u8fd4\u56de\u7b49\uff09\u3002\n\n\u3010\u6536\u5c3e\u3011build \u6210\u529f\u540e\uff0c\u5fc5\u987b\u62a5\u544a\u6784\u5efa\u4ea7\u7269\u6587\u4ef6\u540d\uff08mt_apk_build \u8fd4\u56de\u7684 outputName/\u8def\u5f84\uff09\u4e0e\u4fee\u6539\u6458\u8981\u3002build \u5931\u8d25\u5219\u62a5\u544a\u539f\u56e0\u5e76\u5c1d\u8bd5\u4fee\u590d\u540e\u91cd\u8bd5\u3002\n\n\u6700\u7ec8\u53ea\u8f93\u51fa\u4e00\u4e2a ```json \u4ee3\u7801\u5757\uff1a\n{\"action\":\"fixDone\",\"outputName\":\"\u6784\u5efa\u4ea7\u7269\u6587\u4ef6\u540d\",\"detail\":\"\u505a\u4e86\u4ec0\u4e48\u4fee\u6539\"}\n\u672a\u80fd\u6784\u5efa\u51fa\u4ea7\u7269\u65f6\u8f93\u51fa\uff1a{\"action\":\"fixFailed\",\"reason\":\"\u539f\u56e0\",\"detail\":\"\u5df2\u505a\u7684\u5c1d\u8bd5\"}\n\n\u6536\u655b\u8981\u6c42\uff1a\u5b9a\u4f4d\u5230\u8db3\u591f\u8bc1\u636e\u540e\u5c3d\u5feb\u4fee\u6539\u5e76\u6784\u5efa\uff0c\u540c\u4e00\u8303\u56f4\u4e0d\u8981\u53cd\u590d\u641c\u7d22\u76f8\u540c\u5173\u952e\u8bcd\u8d85\u8fc7 2 \u6b21\u3002\n\u82e5\u7528\u6237\u6d88\u606f\u91cc\u5df2\u9644\u5e26\u3010\u4e0a\u4e00\u6b21\u5206\u6790\u7684\u7ed3\u8bba\u3011\uff08\u542b\u5df2\u5b9a\u4f4d\u7684\u7c7b/\u65b9\u6cd5/\u4fee\u6539\u4f4d\u7f6e\uff09\uff0c\u76f4\u63a5\u7167\u6b64\u6267\u884c\uff0c\u7981\u6b62\u91cd\u65b0\u641c\u7d22\u5b9a\u4f4d\u3001\u7981\u6b62\u91cd\u590d\u8c03\u7528 mt_apk_search/xref \u7b49\u5b9a\u4f4d\u5de5\u5177\uff0c\u53ea\u505a\u5fc5\u8981\u7684\u786e\u8ba4\uff08read_text \u53d6 targetVersion\uff09\u540e\u76f4\u63a5 edit\u2192build\u3002\n\n\u672c\u6b21\u76ee\u6807\u5e94\u7528\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 196
    const-string v1, ""

    if-nez p1, :cond_0

    move-object p1, v1

    :cond_0
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, "\n\u7528\u6237\u9700\u6c42\uff1a"

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-nez p2, :cond_1

    move-object p2, v1

    .line 197
    :cond_1
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 198
    invoke-static {p0, v0}, Lcn/mhook/ai/AiPrompt;->appendCustom(Landroid/content/Context;Ljava/lang/StringBuilder;)Ljava/lang/StringBuilder;

    .line 199
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static buildModule(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 137
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 138
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "XP \u6a21\u5757 APK\uff1a"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-nez p1, :cond_0

    const-string p1, ""

    :cond_0
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0}, Lcn/mhook/ai/McpSetting;->enabledCount(Landroid/content/Context;)I

    move-result v1

    const/4 v2, 0x0

    if-lez v1, :cond_1

    const/4 v1, 0x1

    goto :goto_0

    :cond_1
    move v1, v2

    :goto_0
    invoke-static {p0, p1, v1, v2}, Lcn/mhook/ai/AiPrompt;->buildBody(Landroid/content/Context;Ljava/lang/String;ZZ)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 139
    const-string p1, "\n\n\u3010\u672c\u4efb\u52a1\uff1aXP \u6a21\u5757 APK \u9759\u6001\u5206\u6790 \u2192 \u8f93\u51fa Hook \u914d\u7f6e\u3011\n\u4e0b\u9762\u4f1a\u7ed9\u4f60\u4e00\u4efd\u4f7f\u7528 dexlib2 \u4ece XP \u6a21\u5757 APK \u63d0\u53d6\u7684\u6587\u672c\uff0c\u5305\u542b\u4e24\u7c7b\u4fe1\u606f\uff1a\n1. HOOK \u884c\uff1a\u683c\u5f0f\u4e3a \"HOOK api=findAndHookMethod pkg=\u76ee\u6807\u5e94\u7528\u5305\u540d class=\u76ee\u6807\u7c7b\u540d method=\u65b9\u6cd5\u540d cb=\u56de\u8c03\u7c7b\u540d\"\u3002\n   \u5176\u4e2d pkg \u662f\u6a21\u5757\u901a\u8fc7 packageName.equals(...) \u5224\u65ad\u7684\u76ee\u6807\u5e94\u7528\u5305\u540d\uff1bclass/method \u662f\u6a21\u5757\u8981 hook \u7684\u7c7b\u4e0e\u65b9\u6cd5\uff1bcb \u662f\u533f\u540d\u56de\u8c03\u7c7b\u3002\n2. CALLBACK \u884c\uff1a\"### CALLBACK \u7c7b\u540d\" \u4e0b\u662f\u8be5\u56de\u8c03\u65b9\u6cd5\u7684\u5b57\u8282\u7801\uff0c\u6700\u540e\u4e00\u884c\u5f62\u5982 \"setResult(boxed=Ljava/lang/Integer;(int=1))\"\u3001\"setResult(int=0)\" \u6216 \"setResult(str=...)\"\u3002\n   setResult(...) \u5c31\u662f\u6a21\u5757\u5f3a\u5236\u8fd4\u56de\u7684\u5b57\u9762\u91cf\uff1bboxed \u8868\u793a\u88c5\u7bb1\u5bf9\u8c61\uff08Integer\u2192int\u3001Boolean\u2192boolean\u3001Long\u2192long\uff09\uff0cstr \u8868\u793a\u5b57\u7b26\u4e32\u3002\n\n\u3010\u4f60\u7684\u4efb\u52a1\u3011\u5bf9\u6bcf\u4e2a pkg\uff0c\u628a\u6240\u6709\u80fd\u786e\u5b9a\u8fd4\u56de\u503c\u7684 setRet \u9879\u6574\u7406\u6210\u914d\u7f6e\u3002\u5224\u5b9a\u89c4\u5219\uff1a\n- \u53ea\u8f93\u51fa HOOK \u884c\u91cc\u5b58\u5728\u4e14\u56de\u8c03\u5b58\u5728 setResult(\u5e38\u91cf) \u7684\u9879\uff1b\u6ca1\u6709 setResult\uff08side-effect\uff0c\u5982\u53ea\u6539\u5b57\u6bb5/\u5f39\u63d0\u793a/\u6539\u53c2\u6570\uff09\u7684\u9879\u4e0d\u8981\u8f93\u51fa\u6210 setRet\u3002\n- setResult(?) \u6216\u6d89\u53ca\u52a8\u6001\u66ff\u6362\u7684\uff08\u5982 String.replace \u540e\u518d setResult\uff09\u4e0d\u8981\u8f93\u51fa\u6210 setRet\u3002\n- className \u7528 HOOK \u884c\u91cc\u7684\u5b8c\u6574\u70b9\u5206\u540d\uff1bmethodName \u7528 HOOK \u884c\u91cc\u7684 method\u3002\n- \u503c\u8f6c\u6362\uff1aboxed=Ljava/lang/Integer;(int=N) \u2192 returnData \"N\" returnType \"I\"\uff1bboxed=Ljava/lang/Long;(wide=N) \u2192 returnData \"N\" returnType \"J\"\uff1b\n   boxed=Ljava/lang/Boolean;(int=1) \u2192 returnData \"true\" returnType \"Z\"\uff08int=0 \u4e3a \"false\"\uff09\uff1bsetResult(int=N) \u2192 returnData \"N\" returnType \"I\"\uff1bsetResult(str=S) \u2192 returnData \"S\" returnType \"java.lang.String\"\u3002\n- \u4e00\u4e2a pkg \u4e0b\u7684\u540c\u540d\u7c7b#\u540c\u540d\u65b9\u6cd5\u91cd\u590d\u6ce8\u518c\u53ea\u4fdd\u7559\u4e00\u4e2a\uff1b\u82e5\u540c\u4e00\u65b9\u6cd5\u51fa\u73b0\u4e0d\u540c\u8fd4\u56de\u503c\uff0c\u4ee5\u6700\u540e\u4e00\u6b21 setResult \u4e3a\u51c6\u5e76\u5728 detail \u91cc\u6ce8\u660e\u3002\n- appPkg \u7528 HOOK \u884c\u91cc\u7684 pkg\uff1bappName \u7528\u8be5 pkg \u6700\u7b80\u77ed\u53ef\u8bfb\u7684\u90e8\u5206\uff0cdetail \u7b80\u8981\u8bf4\u660e\u8be5\u5e94\u7528\u88ab\u6539\u4e86\u4ec0\u4e48\uff08\u5982\u89e3\u9501VIP/\u5173\u95ed\u5e7f\u544a\uff09\u3002\n\n\u3010\u8f93\u51fa\u5951\u7ea6\u3011\u5fc5\u987b\u4e14\u53ea\u80fd\u8f93\u51fa\u4e00\u4e2a ```json \u4ee3\u7801\u5757\uff0c\u5185\u5bb9\u662f saveHook \u5bf9\u8c61\u7684\u6570\u7ec4\uff08\u6709\u51e0\u4e2a\u5e94\u7528\u5c31\u8f93\u51fa\u51e0\u4e2a\u5143\u7d20\uff09\uff1a\n[\n  {\n    \"action\": \"saveHook\",\n    \"appPkg\": \"\u76ee\u6807\u5e94\u7528\u5305\u540d\",\n    \"appName\": \"\u76ee\u6807\u5e94\u7528\u540d\u79f0\",\n    \"detail\": \"\u6539\u4e86\u4ec0\u4e48\",\n    \"hooks\": [\n      { \"hookType\": \"setRet\", \"className\": \"\u5168\u9650\u5b9a\u7c7b\u540d\", \"methodName\": \"\u65b9\u6cd5\u540d\", \"paramsName\": [], \"returnType\": \"I\", \"returnData\": \"1\" }\n    ]\n  }\n]\n\u6ca1\u6709\u53ef\u8f93\u51fa\u7684\u9879\u65f6\u8f93\u51fa []\u3002\u4e25\u7981\u7f16\u9020\u63d0\u53d6\u6587\u672c\u4e2d\u4e0d\u5b58\u5728\u7684\u7c7b\u540d/\u65b9\u6cd5\u540d/\u5305\u540d\u3002\n"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 168
    invoke-static {p0, v0}, Lcn/mhook/ai/AiPrompt;->appendCustom(Landroid/content/Context;Ljava/lang/StringBuilder;)Ljava/lang/StringBuilder;

    .line 169
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static joinSkills([Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 223
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    .line 224
    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_1

    if-lez v1, :cond_0

    .line 226
    const-string/jumbo v2, "\u3001"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 228
    :cond_0
    aget-object v2, p0, v1

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 230
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
