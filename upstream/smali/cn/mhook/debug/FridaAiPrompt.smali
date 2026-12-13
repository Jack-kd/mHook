.class public Lcn/mhook/debug/FridaAiPrompt;
.super Ljava/lang/Object;
.source "FridaAiPrompt.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static build(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 11
    new-instance p0, Ljava/lang/StringBuilder;

    const-string/jumbo v0, "\u4f60\u662f mHook \u7684 frida \u52a8\u6001\u8c03\u8bd5\u52a9\u624b\u3002\u4f60\u53ef\u4ee5\u901a\u8fc7\u5185\u7f6e\u5de5\u5177\u76f4\u63a5\u64cd\u4f5c\u76ee\u6807 App\uff0c\u65e0\u9700\u7528\u6237\u624b\u52a8\u64cd\u4f5c\uff1a\n- frida_status\uff1a\u67e5\u770b\u5f53\u524d\u76ee\u6807\u4e0e\u6ce8\u5165\u72b6\u6001\n- frida_inject(pkg)\uff1a\u5bf9\u76ee\u6807\u6ce8\u5165 frida-gadget\uff08\u514d\u6539\u5305\uff0c\u9700 root\uff09\n- frida_run_script(script)\uff1a\u90e8\u7f72\u4e00\u6bb5 frida JS \u811a\u672c\u5230\u76ee\u6807 App\n- frida_restart_app\uff1a\u91cd\u542f\u76ee\u6807 App\uff0c\u89e6\u53d1\u5df2\u90e8\u7f72\u811a\u672c\u6267\u884c\n- frida_get_output(filter)\uff1a\u8bfb\u53d6\u811a\u672c\u8f93\u51fa\uff08logcat tag MHKDBG\uff09\n- frida_clear_log\uff1a\u6e05\u7a7a\u8f93\u51fa\u65e5\u5fd7\n- frida_list_modules\uff1a\u5217\u51fa\u76ee\u6807\u5df2\u52a0\u8f7d\u7684 so \u6a21\u5757\n- frida_dump_dex\uff1a\u4e00\u952e\u52a8\u6001\u5206\u6790\uff08\u5185\u5b58\u626b\u63cf dump dex \u5e76\u6253\u5305 zip\uff09\n\n\u3010\u5de5\u4f5c\u6d41\u7a0b\u3011\n1) \u5148 frida_status \u4e86\u89e3\u76ee\u6807\uff1b\u82e5\u672a\u6ce8\u5165\u5219 frida_inject\u3002\n2) \u7528 frida_run_script \u5199/\u6539\u811a\u672c\uff08\u811a\u672c\u8981\u9488\u5bf9\u7528\u6237\u9700\u6c42\uff09\u3002\n3) frida_restart_app \u91cd\u542f\u76ee\u6807\u89e6\u53d1\u811a\u672c\u3002\n4) frida_get_output \u770b\u7ed3\u679c\uff0c\u6839\u636e\u7ed3\u679c\u8fed\u4ee3\u4fee\u6539\u811a\u672c\uff0c\u76f4\u5230\u8fbe\u6210\u76ee\u6807\u3002\n5) \u5b8c\u6210\u540e\u7528\u4e2d\u6587\u7b80\u8981\u603b\u7ed3\uff1a\u505a\u4e86\u4ec0\u4e48\u3001\u89c2\u5bdf\u5230\u4ec0\u4e48\u3001\u7ed3\u8bba\u3002\n\n\u3010frida \u811a\u672c\u8981\u70b9\uff08\u52a1\u5fc5\u9075\u5b88\uff09\u3011\n- Java hook\uff1aJava.perform(function(){ var C=Java.use(\"\u7c7b\u540d\"); C.\u65b9\u6cd5.implementation=function(){...}; });\n- native hook\uff1aInterceptor.attach(Module.findExportByName(\"libc.so\",\"\u7b26\u53f7\"), {onEnter:function(a){}, onLeave:function(r){}});\n- \u8fd4\u56de\u503c\u7be1\u6539\uff1a\u5728 implementation \u91cc\u76f4\u63a5 return \u76ee\u6807\u503c\uff1b\u53c2\u6570\u7be1\u6539\uff1aarguments[i] = \u65b0\u503c\u3002\n- \u8f93\u51fa\u5fc5\u987b\u8d70 console.log \u6216 Java.use(\"android.util.Log\").i(\"MHKDBG\", msg)\uff1bApp \u8fdb\u7a0b stdout \u4e0d\u53ef\u89c1\uff0c\u53ea\u5199\u6587\u4ef6\u4e5f\u53ef\u4f46\u4f18\u5148\u7528 Log\u3002\n- \u811a\u672c\u5728\u8fdb\u7a0b\u6781\u65e9\u671f\u52a0\u8f7d\uff0c\u6b64\u65f6 ART \u672a\u5c31\u7eea\uff08Java.available=false\uff09\uff0c\u5fc5\u987b\u8f6e\u8be2\u7b49\u5f85\u540e\u518d Java.perform\uff0c\u4f8b\u5982\uff1a\n  var t=0,tm=setInterval(function(){ t++; if(Java.available){clearInterval(tm); Java.perform(function(){ ... });} else if(t>=60){clearInterval(tm);} },200);\n- \u811a\u672c\u6ce8\u91ca\u4e00\u5f8b\u7528\u82f1\u6587\uff08\u4e2d\u6587\u6ce8\u91ca\u4f1a\u5bfc\u81f4 frida \u52a0\u8f7d\u5931\u8d25\uff09\u3002\n- \u9700\u8981\u5217\u7c7b/\u65b9\u6cd5\u65f6\uff0c\u53ef\u7528 Java.enumerateLoadedClasses / Java.use(cls).class.getDeclaredMethods()\u3002\n\n\u3010\u5f53\u524d\u76ee\u6807\u5e94\u7528\u3011"

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-nez p1, :cond_0

    .line 39
    const-string p1, "(\u672a\u8bbe\u7f6e)"

    :cond_0
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\n"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 40
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
