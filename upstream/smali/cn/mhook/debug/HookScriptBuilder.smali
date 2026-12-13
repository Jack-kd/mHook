.class public Lcn/mhook/debug/HookScriptBuilder;
.super Ljava/lang/Object;
.source "HookScriptBuilder.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcn/mhook/debug/HookScriptBuilder$Task;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static build(Lcn/mhook/debug/HookScriptBuilder$Task;)Ljava/lang/String;
    .locals 1

    .line 33
    invoke-static {p0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    iget-boolean p0, p0, Lcn/mhook/debug/HookScriptBuilder$Task;->bypassDebug:Z

    invoke-static {v0, p0}, Lcn/mhook/debug/HookScriptBuilder;->buildMulti(Ljava/util/List;Z)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static buildMulti(Ljava/util/List;Z)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcn/mhook/debug/HookScriptBuilder$Task;",
            ">;Z)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 38
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "// mHook debug tasks: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 39
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\nvar TAG = \"MHKDBG\";\nfunction log(s){ console.log(\"[MHOOK] \"+s); try{ Java.use(\"android.util.Log\").i(TAG, s); }catch(e){} }\n\nfunction install(){\n  Java.perform(function () {\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p1, :cond_0

    .line 45
    const-string p1, "    try { Java.use(\"android.os.Debug\").isDebuggerConnected.implementation = function(){ return false; }; log(\"bypass: isDebuggerConnected -> false\"); } catch(e){}\n    try { Java.use(\"android.os.Debug\").waitForDebugger.implementation = function(){ log(\"bypass: waitForDebugger skipped\"); }; } catch(e){}\n"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 48
    :cond_0
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcn/mhook/debug/HookScriptBuilder$Task;

    .line 49
    invoke-static {v1}, Lcn/mhook/debug/HookScriptBuilder;->hookBlock(Lcn/mhook/debug/HookScriptBuilder$Task;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 51
    :cond_1
    const-string p1, "  });\n}\n\nvar _t=0,_tm=setInterval(function(){\n  _t++;\n  if(Java.available){ clearInterval(_tm); log(\"java ready, installing \" + "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 56
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " + \" hook(s)...\"); install(); }\n  else if(_t>=60){ clearInterval(_tm); }\n},200);\n"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 59
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static esc(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    if-nez p0, :cond_0

    .line 122
    const-string p0, ""

    return-object p0

    .line 124
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    const-string v0, "\\"

    const-string v1, "\\\\"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\""

    const-string v1, "\\\""

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static hookBlock(Lcn/mhook/debug/HookScriptBuilder$Task;)Ljava/lang/String;
    .locals 6

    .line 64
    iget-object v0, p0, Lcn/mhook/debug/HookScriptBuilder$Task;->className:Ljava/lang/String;

    invoke-static {v0}, Lcn/mhook/debug/HookScriptBuilder;->esc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 65
    iget-object v1, p0, Lcn/mhook/debug/HookScriptBuilder$Task;->methodName:Ljava/lang/String;

    invoke-static {v1}, Lcn/mhook/debug/HookScriptBuilder;->esc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 66
    iget-object v2, p0, Lcn/mhook/debug/HookScriptBuilder$Task;->conditionExpr:Ljava/lang/String;

    if-nez v2, :cond_0

    const-string v2, ""

    goto :goto_0

    :cond_0
    iget-object v2, p0, Lcn/mhook/debug/HookScriptBuilder$Task;->conditionExpr:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 67
    :goto_0
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "    try {\n      var CLASS = \""

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 69
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "\";\n      var METHOD = \""

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 70
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "\";\n      var clazz = Java.use(CLASS);\n      var overloads = clazz[METHOD].overloads;\n      var n = 0;\n      overloads.forEach(function (m) {\n        n++;\n        m.implementation = function () {\n          var self = this;\n          var args = Array.prototype.slice.call(arguments);\n          var arg0=args[0], arg1=args[1], arg2=args[2], arg3=args[3], arg4=args[4];\n"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 80
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_1

    .line 82
    const-string v4, "          if (!("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, ")) {\n            return m.call(self, ...args);\n          }\n"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 86
    :cond_1
    iget-boolean v2, p0, Lcn/mhook/debug/HookScriptBuilder$Task;->printArgs:Z

    if-eqz v2, :cond_2

    .line 87
    const-string v2, "          var desc = args.map(function(a,i){ return \"arg\"+i+\"=\"+a; }).join(\", \");\n          log(\"-> \"+CLASS+\".\"+METHOD+\"(\"+desc+\")\");\n"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 90
    :cond_2
    const-string v2, "          log(\"-> \"+CLASS+\".\"+METHOD+\"(\" + args.length + \" args)\");\n"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 92
    :goto_1
    iget-boolean v2, p0, Lcn/mhook/debug/HookScriptBuilder$Task;->printStack:Z

    if-eqz v2, :cond_3

    .line 93
    const-string v2, "          try{ log(\"  stack: \"+Java.use(\"android.util.Log\").getStackTraceString(Java.use(\"java.lang.Throwable\").$new())); }catch(e){}\n"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 95
    :cond_3
    iget-boolean v2, p0, Lcn/mhook/debug/HookScriptBuilder$Task;->overrideArgs:Z

    if-eqz v2, :cond_6

    iget-object v2, p0, Lcn/mhook/debug/HookScriptBuilder$Task;->argValue:Ljava/lang/String;

    if-eqz v2, :cond_6

    iget-object v2, p0, Lcn/mhook/debug/HookScriptBuilder$Task;->argValue:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_6

    .line 96
    iget-object v2, p0, Lcn/mhook/debug/HookScriptBuilder$Task;->argIndex:Ljava/lang/String;

    if-eqz v2, :cond_5

    iget-object v2, p0, Lcn/mhook/debug/HookScriptBuilder$Task;->argIndex:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_4

    goto :goto_2

    :cond_4
    iget-object v2, p0, Lcn/mhook/debug/HookScriptBuilder$Task;->argIndex:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    goto :goto_3

    :cond_5
    :goto_2
    const-string v2, "0"

    .line 97
    :goto_3
    const-string v4, "          try{ args["

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "] = ("

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p0, Lcn/mhook/debug/HookScriptBuilder$Task;->argValue:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "); log(\"arg["

    .line 98
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "] -> \" + args["

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, "]); }catch(e){ log(\"overrideArg err: \"+e); }\n"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 100
    :cond_6
    iget-boolean v2, p0, Lcn/mhook/debug/HookScriptBuilder$Task;->overrideReturn:Z

    if-eqz v2, :cond_7

    iget-object v2, p0, Lcn/mhook/debug/HookScriptBuilder$Task;->overrideExpr:Ljava/lang/String;

    if-eqz v2, :cond_7

    iget-object v2, p0, Lcn/mhook/debug/HookScriptBuilder$Task;->overrideExpr:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_7

    .line 101
    const-string v2, "          var _ov = ("

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object p0, p0, Lcn/mhook/debug/HookScriptBuilder$Task;->overrideExpr:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v2, ");\n          log(\"<- override return = \"+_ov);\n          return _ov;\n"

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_4

    .line 105
    :cond_7
    const-string v2, "          var ret = m.call(self, ...args);\n"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 106
    iget-boolean p0, p0, Lcn/mhook/debug/HookScriptBuilder$Task;->printReturn:Z

    if-eqz p0, :cond_8

    .line 107
    const-string p0, "          log(\"<- \"+CLASS+\".\"+METHOD+\" ret=\"+ret);\n"

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 109
    :cond_8
    const-string p0, "          return ret;\n"

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 111
    :goto_4
    const-string p0, "        };\n      });\n      log(\"hooked \"+CLASS+\".\"+METHOD+\" (\"+n+\" overload(s))\");\n    } catch (e) {\n      log(\"hook failed: \" + \""

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 115
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "#"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " -> \" + e);\n    }\n"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 117
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
