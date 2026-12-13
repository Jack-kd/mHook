.class public Lcn/mhook/debug/FridaTools;
.super Ljava/lang/Object;
.source "FridaTools.java"


# static fields
.field private static final K_NAME:Ljava/lang/String; = "name"

.field private static final K_PKG:Ljava/lang/String; = "pkg"

.field private static final NAMES:[Ljava/lang/String;

.field private static final PREFS:Ljava/lang/String; = "frida_target"


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const/16 v0, 0x8

    .line 36
    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "frida_status"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "frida_inject"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "frida_run_script"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "frida_restart_app"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, "frida_get_output"

    aput-object v2, v0, v1

    const/4 v1, 0x5

    const-string v2, "frida_clear_log"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "frida_list_modules"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "frida_dump_dex"

    aput-object v2, v0, v1

    sput-object v0, Lcn/mhook/debug/FridaTools;->NAMES:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static buildTools()Lcom/alibaba/fastjson/JSONArray;
    .locals 8

    .line 54
    new-instance v0, Lcom/alibaba/fastjson/JSONArray;

    invoke-direct {v0}, Lcom/alibaba/fastjson/JSONArray;-><init>()V

    .line 55
    const-string v1, "frida_status"

    const-string/jumbo v2, "\u67e5\u770b\u5f53\u524d\u8c03\u8bd5\u76ee\u6807\u4e0e\u6ce8\u5165\u72b6\u6001\uff08\u76ee\u6807\u5305\u540d/\u540d\u79f0\u3001\u662f\u5426\u5df2\u6ce8\u5165\u3001gadget \u662f\u5426\u5c31\u7eea\uff09"

    const/4 v3, 0x0

    invoke-static {v1, v2, v3, v3}, Lcn/mhook/debug/FridaTools;->fn(Ljava/lang/String;Ljava/lang/String;Lcom/alibaba/fastjson/JSONObject;[Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/alibaba/fastjson/JSONArray;->add(Ljava/lang/Object;)Z

    .line 56
    const-string/jumbo v1, "\u76ee\u6807\u5305\u540d\uff08\u53ef\u7701\u7565\uff0c\u7528\u5f53\u524d\u76ee\u6807\uff09"

    .line 57
    const-string v2, "pkg"

    const-string/jumbo v4, "string"

    invoke-static {v2, v4, v1}, Lcn/mhook/debug/FridaTools;->props(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v1

    .line 56
    const-string v5, "frida_inject"

    const-string/jumbo v6, "\u5bf9\u76ee\u6807 App \u6ce8\u5165 frida-gadget\uff08\u514d\u6539\u5305\uff0c\u9700 root\uff09\u3002\u76ee\u6807\u9ed8\u8ba4\u7528 frida_status \u91cc\u7684\u5f53\u524d\u76ee\u6807\uff0c\u4e5f\u53ef\u4f20 pkg \u6307\u5b9a\u3002"

    invoke-static {v5, v6, v1, v3}, Lcn/mhook/debug/FridaTools;->fn(Ljava/lang/String;Ljava/lang/String;Lcom/alibaba/fastjson/JSONObject;[Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/alibaba/fastjson/JSONArray;->add(Ljava/lang/Object;)Z

    .line 58
    const-string/jumbo v1, "\u5b8c\u6574 frida JS \u811a\u672c\u5185\u5bb9"

    .line 59
    const-string v5, "script"

    invoke-static {v5, v4, v1}, Lcn/mhook/debug/FridaTools;->props(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v1

    const/4 v6, 0x1

    new-array v6, v6, [Ljava/lang/String;

    const/4 v7, 0x0

    aput-object v5, v6, v7

    .line 58
    const-string v5, "frida_run_script"

    const-string/jumbo v7, "\u90e8\u7f72\u4e00\u6bb5 frida JS \u811a\u672c\u5230\u76ee\u6807 App\uff08\u5199\u5165 /data/local/tmp/mhook_agent.js \u5e76\u914d\u7f6e gadget \u52a0\u8f7d\uff09\u3002\u4e4b\u540e\u9700 frida_restart_app \u8ba9\u76ee\u6807 App \u91cd\u542f\u624d\u4f1a\u6267\u884c\u3002\u811a\u672c\u7528 console/Java Log(tag MHKDBG) \u6216\u5199\u6587\u4ef6\u8f93\u51fa\u3002"

    invoke-static {v5, v7, v1, v6}, Lcn/mhook/debug/FridaTools;->fn(Ljava/lang/String;Ljava/lang/String;Lcom/alibaba/fastjson/JSONObject;[Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/alibaba/fastjson/JSONArray;->add(Ljava/lang/Object;)Z

    .line 60
    const-string/jumbo v1, "\u76ee\u6807\u5305\u540d\uff08\u53ef\u7701\u7565\uff09"

    .line 61
    invoke-static {v2, v4, v1}, Lcn/mhook/debug/FridaTools;->props(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v1

    .line 60
    const-string v2, "frida_restart_app"

    const-string/jumbo v5, "\u91cd\u542f\u76ee\u6807 App\uff08force-stop + \u542f\u52a8\uff09\uff0c\u89e6\u53d1\u6ce8\u5165\u7684\u811a\u672c\u6267\u884c\u3002"

    invoke-static {v2, v5, v1, v3}, Lcn/mhook/debug/FridaTools;->fn(Ljava/lang/String;Ljava/lang/String;Lcom/alibaba/fastjson/JSONObject;[Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/alibaba/fastjson/JSONArray;->add(Ljava/lang/Object;)Z

    .line 62
    const-string v1, "filter"

    const-string/jumbo v2, "\u5173\u952e\u5b57\u8fc7\u6ee4\uff08\u53ef\u7701\u7565\uff09"

    .line 63
    invoke-static {v1, v4, v2}, Lcn/mhook/debug/FridaTools;->props(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v1

    .line 62
    const-string v2, "frida_get_output"

    const-string/jumbo v4, "\u8bfb\u53d6\u76ee\u6807 App \u811a\u672c\u8f93\u51fa\uff08logcat tag MHKDBG\uff09\u3002"

    invoke-static {v2, v4, v1, v3}, Lcn/mhook/debug/FridaTools;->fn(Ljava/lang/String;Ljava/lang/String;Lcom/alibaba/fastjson/JSONObject;[Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/alibaba/fastjson/JSONArray;->add(Ljava/lang/Object;)Z

    .line 64
    const-string v1, "frida_clear_log"

    const-string/jumbo v2, "\u6e05\u7a7a\u811a\u672c\u8f93\u51fa\u65e5\u5fd7\u7f13\u51b2\u3002"

    invoke-static {v1, v2, v3, v3}, Lcn/mhook/debug/FridaTools;->fn(Ljava/lang/String;Ljava/lang/String;Lcom/alibaba/fastjson/JSONObject;[Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/alibaba/fastjson/JSONArray;->add(Ljava/lang/Object;)Z

    .line 65
    const-string v1, "frida_list_modules"

    const-string/jumbo v2, "\u5217\u51fa\u76ee\u6807 App \u5df2\u52a0\u8f7d\u7684 so \u6a21\u5757\uff08\u540d/\u57fa\u5740/\u5927\u5c0f\uff09\u3002\u4f1a\u90e8\u7f72\u811a\u672c\uff0c\u9700\u518d frida_restart_app\u3002"

    invoke-static {v1, v2, v3, v3}, Lcn/mhook/debug/FridaTools;->fn(Ljava/lang/String;Ljava/lang/String;Lcom/alibaba/fastjson/JSONObject;[Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/alibaba/fastjson/JSONArray;->add(Ljava/lang/Object;)Z

    .line 66
    const-string v1, "frida_dump_dex"

    const-string/jumbo v2, "\u5bf9\u76ee\u6807 App \u4e00\u952e\u52a8\u6001\u5206\u6790\uff1a\u5185\u5b58\u626b\u63cf dump \u6240\u6709 dex \u5e76\u6253\u5305 zip \u5230 Download/mhook_dump/\uff08\u81ea\u52a8\u91cd\u542f App + \u7b49\u5f85\uff09\u3002"

    invoke-static {v1, v2, v3, v3}, Lcn/mhook/debug/FridaTools;->fn(Ljava/lang/String;Ljava/lang/String;Lcom/alibaba/fastjson/JSONObject;[Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/alibaba/fastjson/JSONArray;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method public static execute(Landroid/content/Context;Ljava/lang/String;Lcom/alibaba/fastjson/JSONObject;)Ljava/lang/String;
    .locals 18

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    .line 103
    const-string v3, "pkg"

    .line 0
    const-string/jumbo v4, "\u5df2\u90e8\u7f72\u5217\u6a21\u5757\u811a\u672c\uff0c\u8bf7 frida_restart_app \u540e frida_get_output\n"

    const-string v5, "[\u672a\u77e5 frida \u5de5\u5177] "

    const-string/jumbo v6, "\u811a\u672c\u5df2\u90e8\u7f72\uff0c\u8bf7\u8c03\u7528 frida_restart_app \u91cd\u542f\u76ee\u6807\u540e frida_get_output \u67e5\u770b\u8f93\u51fa\n"

    const-string/jumbo v7, "\u90e8\u7f72\u811a\u672c\u5931\u8d25\n"

    const-string/jumbo v8, "\u6ce8\u5165\u5b8c\u6210\uff08\u91cd\u542f\u76ee\u6807 App \u751f\u6548\uff09\n"

    const-string/jumbo v9, "\u5df2\u91cd\u542f "

    const-string/jumbo v10, "\u90e8\u7f72\u5931\u8d25\n"

    const-string/jumbo v11, "\u5f53\u524d\u76ee\u6807: "

    .line 103
    :try_start_0
    invoke-static {v0}, Lcn/mhook/debug/FridaTools;->targetPkg(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v12

    if-eqz v2, :cond_0

    .line 104
    invoke-virtual {v2, v3}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    if-eqz v13, :cond_0

    invoke-virtual {v2, v3}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/String;->isEmpty()Z

    move-result v13

    if-nez v13, :cond_0

    .line 105
    invoke-virtual {v2, v3}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v12

    .line 107
    :cond_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 108
    new-instance v13, Lcn/mhook/debug/FridaTools$1;

    invoke-direct {v13, v3}, Lcn/mhook/debug/FridaTools$1;-><init>(Ljava/lang/StringBuilder;)V

    .line 115
    const-string v14, "frida_status"

    invoke-virtual {v14, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    const/16 v16, 0x0

    if-eqz v14, :cond_3

    .line 116
    invoke-static {v0}, Lcn/mhook/debug/FridaTools;->targetPkg(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    .line 117
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_1

    const-string v4, "(\u672a\u8bbe\u7f6e\uff0c\u8bf7\u5148 frida_inject \u5e76\u4f20 pkg)"

    goto :goto_0

    :cond_1
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v0}, Lcn/mhook/debug/FridaTools;->targetName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " \u00b7 "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    :goto_0
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\n\u5df2\u6ce8\u5165: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 118
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_2

    invoke-static {v2}, Lcn/mhook/debug/GadgetManager;->isInjected(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    const/4 v15, 0x1

    goto :goto_1

    :cond_2
    move/from16 v15, v16

    :goto_1
    invoke-virtual {v3, v15}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\nroot: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 119
    invoke-static {}, Lcn/mhook/debug/FridaServerManager;->hasRoot()Z

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\ngadget \u5df2\u89e3\u538b: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 120
    invoke-static {v0}, Lcn/mhook/debug/GadgetManager;->isExtracted(Landroid/content/Context;)Z

    move-result v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 122
    :cond_3
    const-string v11, "frida_inject"

    invoke-virtual {v11, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v14, 0x0

    const/16 v17, 0x1

    const-string/jumbo v15, "\u89e3\u538b gadget \u5931\u8d25\n"

    if-eqz v11, :cond_7

    .line 123
    :try_start_1
    invoke-virtual {v12}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_4

    .line 124
    const-string/jumbo v0, "\u7f3a\u5c11\u76ee\u6807\u5305\u540d pkg"

    return-object v0

    .line 126
    :cond_4
    invoke-static {v0}, Lcn/mhook/debug/FridaTools;->targetName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v12, v2}, Lcn/mhook/debug/FridaTools;->setTarget(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 127
    invoke-static {v0}, Lcn/mhook/debug/GadgetManager;->isExtracted(Landroid/content/Context;)Z

    move-result v2

    if-nez v2, :cond_5

    .line 128
    invoke-static {v0, v13}, Lcn/mhook/debug/GadgetManager;->extractGadget(Landroid/content/Context;Lcn/mhook/debug/FridaServerManager$Progress;)Ljava/io/File;

    move-result-object v2

    if-nez v2, :cond_5

    .line 129
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 132
    :cond_5
    invoke-static {v0, v14, v13}, Lcn/mhook/debug/GadgetManager;->deploy(Landroid/content/Context;Ljava/lang/String;Lcn/mhook/debug/FridaServerManager$Progress;)Z

    move-result v2

    if-nez v2, :cond_6

    .line 133
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 135
    :cond_6
    invoke-static {v0, v12, v13}, Lcn/mhook/debug/GadgetManager;->inject(Landroid/content/Context;Ljava/lang/String;Lcn/mhook/debug/FridaServerManager$Progress;)Z

    .line 136
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 138
    :cond_7
    const-string v8, "frida_run_script"

    invoke-virtual {v8, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const-string/jumbo v10, "\u7f3a\u5c11\u76ee\u6807\uff08\u5148 frida_inject \u4f20 pkg\uff09"

    if-eqz v8, :cond_e

    if-nez v2, :cond_8

    goto :goto_2

    .line 139
    :cond_8
    :try_start_2
    const-string v4, "script"

    invoke-virtual {v2, v4}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    :goto_2
    if-eqz v14, :cond_d

    .line 140
    invoke-virtual {v14}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_9

    goto :goto_3

    .line 143
    :cond_9
    invoke-virtual {v12}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_a

    return-object v10

    .line 146
    :cond_a
    invoke-static {v0}, Lcn/mhook/debug/GadgetManager;->isExtracted(Landroid/content/Context;)Z

    move-result v2

    if-nez v2, :cond_b

    invoke-static {v0, v13}, Lcn/mhook/debug/GadgetManager;->extractGadget(Landroid/content/Context;Lcn/mhook/debug/FridaServerManager$Progress;)Ljava/io/File;

    move-result-object v2

    if-nez v2, :cond_b

    .line 147
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 149
    :cond_b
    invoke-static {v0, v14, v13}, Lcn/mhook/debug/GadgetManager;->deploy(Landroid/content/Context;Ljava/lang/String;Lcn/mhook/debug/FridaServerManager$Progress;)Z

    move-result v2

    if-nez v2, :cond_c

    .line 150
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 152
    :cond_c
    invoke-static {v0, v12, v13}, Lcn/mhook/debug/GadgetManager;->inject(Landroid/content/Context;Ljava/lang/String;Lcn/mhook/debug/FridaServerManager$Progress;)Z

    .line 153
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 141
    :cond_d
    :goto_3
    const-string/jumbo v0, "\u7f3a\u5c11 script"

    return-object v0

    .line 155
    :cond_e
    const-string v6, "frida_restart_app"

    invoke-virtual {v6, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    const-string/jumbo v7, "\u7f3a\u5c11\u76ee\u6807"

    if-eqz v6, :cond_10

    .line 156
    :try_start_3
    invoke-virtual {v12}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_f

    return-object v7

    .line 159
    :cond_f
    invoke-static {v12}, Lcn/mhook/debug/GadgetManager;->restartApp(Ljava/lang/String;)Z

    .line 160
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 162
    :cond_10
    const-string v6, "frida_get_output"

    invoke-virtual {v6, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    if-eqz v6, :cond_15

    .line 163
    const-string v0, ""

    if-nez v2, :cond_11

    move-object v2, v0

    goto :goto_4

    :cond_11
    :try_start_4
    const-string v3, "filter"

    invoke-virtual {v2, v3}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :goto_4
    if-nez v2, :cond_12

    goto :goto_5

    :cond_12
    move-object v0, v2

    .line 164
    :goto_5
    invoke-static {v0}, Lcn/mhook/debug/GadgetManager;->readLogcatOutput(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_14

    .line 165
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_13

    goto :goto_6

    :cond_13
    return-object v0

    :cond_14
    :goto_6
    const-string v0, "(\u65e0\u8f93\u51fa)"

    return-object v0

    .line 167
    :cond_15
    const-string v2, "frida_clear_log"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_16

    .line 168
    const-string v0, "logcat -c"

    invoke-static {v0}, Lcn/mhook/msu/su;->getOutput(Ljava/lang/String;)Ljava/lang/String;

    .line 169
    const-string/jumbo v0, "\u5df2\u6e05\u7a7a\u65e5\u5fd7"

    return-object v0

    .line 171
    :cond_16
    const-string v2, "frida_list_modules"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_19

    .line 172
    invoke-virtual {v12}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_17

    return-object v10

    .line 175
    :cond_17
    invoke-static {v0}, Lcn/mhook/debug/GadgetManager;->isExtracted(Landroid/content/Context;)Z

    move-result v2

    if-nez v2, :cond_18

    invoke-static {v0, v13}, Lcn/mhook/debug/GadgetManager;->extractGadget(Landroid/content/Context;Lcn/mhook/debug/FridaServerManager$Progress;)Ljava/io/File;

    move-result-object v2

    if-nez v2, :cond_18

    .line 176
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 178
    :cond_18
    invoke-static {}, Lcn/mhook/debug/NativeScriptBuilder;->listModules()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2, v13}, Lcn/mhook/debug/GadgetManager;->deploy(Landroid/content/Context;Ljava/lang/String;Lcn/mhook/debug/FridaServerManager$Progress;)Z

    .line 179
    invoke-static {v0, v12, v13}, Lcn/mhook/debug/GadgetManager;->inject(Landroid/content/Context;Ljava/lang/String;Lcn/mhook/debug/FridaServerManager$Progress;)Z

    .line 180
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 182
    :cond_19
    const-string v2, "frida_dump_dex"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_20

    .line 183
    invoke-virtual {v12}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1a

    return-object v7

    .line 186
    :cond_1a
    invoke-static {v12}, Lcn/mhook/debug/GadgetManager;->cleanDexDump(Ljava/lang/String;)V

    .line 187
    invoke-static {v0}, Lcn/mhook/debug/GadgetManager;->isExtracted(Landroid/content/Context;)Z

    move-result v2

    if-nez v2, :cond_1b

    invoke-static {v0, v13}, Lcn/mhook/debug/GadgetManager;->extractGadget(Landroid/content/Context;Lcn/mhook/debug/FridaServerManager$Progress;)Ljava/io/File;

    move-result-object v2

    if-nez v2, :cond_1b

    .line 188
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 190
    :cond_1b
    invoke-static {v12}, Lcn/mhook/debug/NativeScriptBuilder;->dumpDex(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2, v13}, Lcn/mhook/debug/GadgetManager;->deploy(Landroid/content/Context;Ljava/lang/String;Lcn/mhook/debug/FridaServerManager$Progress;)Z

    .line 191
    invoke-static {v0, v12, v13}, Lcn/mhook/debug/GadgetManager;->inject(Landroid/content/Context;Ljava/lang/String;Lcn/mhook/debug/FridaServerManager$Progress;)Z

    .line 192
    invoke-static {v12}, Lcn/mhook/debug/GadgetManager;->restartApp(Ljava/lang/String;)Z

    const/4 v2, -0x1

    move/from16 v4, v16

    move v5, v4

    :goto_7
    const/16 v6, 0x2d

    if-ge v4, v6, :cond_1e

    const-wide/16 v6, 0x7d0

    .line 195
    invoke-static {v6, v7}, Ljava/lang/Thread;->sleep(J)V

    .line 196
    invoke-static {v12}, Lcn/mhook/debug/GadgetManager;->countDexDump(Ljava/lang/String;)I

    move-result v6

    if-lez v6, :cond_1c

    if-ne v6, v2, :cond_1c

    add-int/lit8 v5, v5, 0x1

    const/4 v2, 0x2

    if-lt v5, v2, :cond_1d

    goto :goto_8

    :cond_1c
    move/from16 v5, v16

    :cond_1d
    add-int/lit8 v4, v4, 0x1

    move v2, v6

    goto :goto_7

    .line 207
    :cond_1e
    :goto_8
    invoke-static {v0, v12, v13}, Lcn/mhook/debug/GadgetManager;->packageDexDump(Landroid/content/Context;Ljava/lang/String;Lcn/mhook/debug/FridaServerManager$Progress;)Ljava/io/File;

    move-result-object v0

    if-nez v0, :cond_1f

    .line 208
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "\u52a8\u6001\u5206\u6790\u6253\u5305\u5931\u8d25\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 209
    :cond_1f
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "\u52a8\u6001\u5206\u6790\u5b8c\u6210 -> "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 211
    :cond_20
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    return-object v0

    :catchall_0
    move-exception v0

    .line 213
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "[frida \u5de5\u5177\u5f02\u5e38] "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ": "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static fn(Ljava/lang/String;Ljava/lang/String;Lcom/alibaba/fastjson/JSONObject;[Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;
    .locals 6

    .line 80
    new-instance v0, Lcom/alibaba/fastjson/JSONObject;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lcom/alibaba/fastjson/JSONObject;-><init>(Z)V

    .line 81
    const-string v2, "object"

    const-string/jumbo v3, "type"

    invoke-virtual {v0, v3, v2}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    if-nez p2, :cond_0

    .line 82
    new-instance p2, Lcom/alibaba/fastjson/JSONObject;

    invoke-direct {p2, v1}, Lcom/alibaba/fastjson/JSONObject;-><init>(Z)V

    :cond_0
    const-string v2, "properties"

    invoke-virtual {v0, v2, p2}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 83
    new-instance p2, Lcom/alibaba/fastjson/JSONArray;

    invoke-direct {p2}, Lcom/alibaba/fastjson/JSONArray;-><init>()V

    if-eqz p3, :cond_1

    .line 85
    array-length v2, p3

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v2, :cond_1

    aget-object v5, p3, v4

    .line 86
    invoke-virtual {p2, v5}, Lcom/alibaba/fastjson/JSONArray;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 89
    :cond_1
    const-string p3, "required"

    invoke-virtual {v0, p3, p2}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 90
    new-instance p2, Lcom/alibaba/fastjson/JSONObject;

    invoke-direct {p2, v1}, Lcom/alibaba/fastjson/JSONObject;-><init>(Z)V

    .line 91
    const-string p3, "name"

    invoke-virtual {p2, p3, p0}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 92
    const-string p0, "description"

    invoke-virtual {p2, p0, p1}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 93
    const-string p0, "parameters"

    invoke-virtual {p2, p0, v0}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 94
    new-instance p0, Lcom/alibaba/fastjson/JSONObject;

    invoke-direct {p0, v1}, Lcom/alibaba/fastjson/JSONObject;-><init>(Z)V

    .line 95
    const-string p1, "function"

    invoke-virtual {p0, v3, p1}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 96
    invoke-virtual {p0, p1, p2}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p0
.end method

.method public static isFridaTool(Ljava/lang/String;)Z
    .locals 5

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 45
    :cond_0
    sget-object v1, Lcn/mhook/debug/FridaTools;->NAMES:[Ljava/lang/String;

    array-length v2, v1

    move v3, v0

    :goto_0
    if-ge v3, v2, :cond_2

    aget-object v4, v1, v3

    .line 46
    invoke-virtual {v4, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    return v0
.end method

.method private static props(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;
    .locals 3

    .line 71
    new-instance v0, Lcom/alibaba/fastjson/JSONObject;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lcom/alibaba/fastjson/JSONObject;-><init>(Z)V

    .line 72
    new-instance v2, Lcom/alibaba/fastjson/JSONObject;

    invoke-direct {v2, v1}, Lcom/alibaba/fastjson/JSONObject;-><init>(Z)V

    .line 73
    const-string/jumbo v1, "type"

    invoke-virtual {v2, v1, p1}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 74
    const-string p1, "description"

    invoke-virtual {v2, p1, p2}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 75
    invoke-virtual {v0, p0, v2}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method

.method public static setTarget(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 24
    invoke-static {p0}, Lcn/mhook/debug/FridaTools;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, ""

    if-nez p1, :cond_0

    move-object p1, v0

    :cond_0
    const-string v1, "pkg"

    invoke-interface {p0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    if-nez p2, :cond_1

    move-object p2, v0

    .line 25
    :cond_1
    const-string p1, "name"

    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method private static sp(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 2

    .line 20
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const-string v0, "frida_target"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method public static targetName(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    .line 33
    invoke-static {p0}, Lcn/mhook/debug/FridaTools;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "name"

    const-string v1, ""

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static targetPkg(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    .line 29
    invoke-static {p0}, Lcn/mhook/debug/FridaTools;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "pkg"

    const-string v1, ""

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
