.class public Lcn/mhook/debug/GadgetManager;
.super Ljava/lang/Object;
.source "GadgetManager.java"


# static fields
.field public static final DIR:Ljava/lang/String; = "/data/local/tmp"

.field public static final GADGET:Ljava/lang/String; = "/data/local/tmp/libgadget.so"

.field public static final GADGET_CFG:Ljava/lang/String; = "/data/local/tmp/libgadget.config.so"

.field public static final OUT_LOG:Ljava/lang/String; = "/sdcard/mhook_debug.log"

.field public static final SCRIPT:Ljava/lang/String; = "/data/local/tmp/mhook_agent.js"

.field public static final WRAP:Ljava/lang/String; = "/data/local/tmp/mhook_wrap.sh"

.field private static final WRAP_SH:Ljava/lang/String; = "#!/system/bin/sh\nexport LD_PRELOAD=/data/local/tmp/libgadget.so\nexec \"$@\"\n"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static abiTag()Ljava/lang/String;
    .locals 1

    .line 39
    invoke-static {}, Lcn/mhook/debug/FridaServerManager;->abiTag()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static cleanDexDump(Ljava/lang/String;)V
    .locals 2

    .line 403
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "rm -rf /data/data/"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "/files/dexdump"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcn/mhook/msu/su;->getOutput(Ljava/lang/String;)Ljava/lang/String;

    return-void
.end method

.method private static configJson()Ljava/lang/String;
    .locals 1

    .line 122
    const-string/jumbo v0, "{\n  \"interaction\": {\n    \"type\": \"script\",\n    \"path\": \"/data/local/tmp/mhook_agent.js\",\n    \"on_change\": \"reload\"\n  }\n}\n"

    return-object v0
.end method

.method private static copy(Ljava/io/File;Ljava/io/File;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 297
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 298
    new-instance p0, Ljava/io/FileOutputStream;

    invoke-direct {p0, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    const/high16 p1, 0x10000

    .line 300
    :try_start_0
    new-array p1, p1, [B

    .line 302
    :goto_0
    invoke-virtual {v0, p1}, Ljava/io/InputStream;->read([B)I

    move-result v1

    if-lez v1, :cond_0

    const/4 v2, 0x0

    .line 303
    invoke-virtual {p0, p1, v2, v1}, Ljava/io/OutputStream;->write([BII)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 306
    :cond_0
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 307
    invoke-virtual {p0}, Ljava/io/OutputStream;->close()V

    return-void

    :catchall_0
    move-exception p1

    .line 306
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 307
    invoke-virtual {p0}, Ljava/io/OutputStream;->close()V

    .line 308
    throw p1
.end method

.method public static countDexDump(Ljava/lang/String;)I
    .locals 5

    const-string v0, "countDexDump raw=["

    const-string v1, "ls /proc/1/root/data/data/"

    const/4 v2, 0x0

    .line 414
    :try_start_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, "/files/dexdump 2>&1"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcn/mhook/msu/su;->getOutput(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 415
    const-string v1, "MHKDBG"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "]"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-nez p0, :cond_0

    return v2

    .line 420
    :cond_0
    const-string v0, "\n"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v0, p0

    move v1, v2

    move v3, v1

    :goto_0
    if-ge v1, v0, :cond_2

    aget-object v4, p0, v1

    .line 421
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v4, :cond_1

    add-int/lit8 v3, v3, 0x1

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return v3

    :catchall_0
    return v2
.end method

.method public static defaultScript()Ljava/lang/String;
    .locals 1

    .line 279
    const-string/jumbo v0, "var pending=[];\nfunction out(s){\n  console.log(\"[MHOOK] \"+s);\n  try{var f=new File(\"/sdcard/mhook_debug.log\",\"a\");f.write(\"[MHOOK] \"+s+\"\\n\");f.flush();f.close();}catch(e){}\n  if(Java.available){try{Java.perform(function(){Java.use(\"android.util.Log\").i(\"MHKDBG\",s);});}catch(e){}}\n  else{pending.push(s);}\n}\nfunction flush(){if(!Java.available)return;try{Java.perform(function(){var L=Java.use(\"android.util.Log\");for(var i=0;i<pending.length;i++){L.i(\"MHKDBG\",pending[i]);}pending=[];});}catch(e){}}\nout(\"gadget loaded pid=\"+Process.id+\" arch=\"+Process.arch);\ntry{out(\"modules=\"+Process.enumerateModules().length);}catch(e){out(\"enumModules err=\"+e);}\nvar t=0,tm=setInterval(function(){\n  t++;\n  if(Java.available){clearInterval(tm);flush();out(\"java ready pid=\"+Process.id);}\n  else if(t>=60){clearInterval(tm);}\n},200);\n"

    return-object v0
.end method

.method public static deploy(Landroid/content/Context;Ljava/lang/String;Lcn/mhook/debug/FridaServerManager$Progress;)Z
    .locals 4

    .line 131
    invoke-static {}, Lcn/mhook/debug/FridaServerManager;->hasRoot()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 132
    const-string/jumbo p0, "\u9700\u8981 root \u6743\u9650"

    invoke-static {p2, p0}, Lcn/mhook/debug/GadgetManager;->log(Lcn/mhook/debug/FridaServerManager$Progress;Ljava/lang/String;)V

    return v1

    .line 135
    :cond_0
    invoke-static {p0}, Lcn/mhook/debug/GadgetManager;->isExtracted(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {p0}, Lcn/mhook/debug/GadgetManager;->localGadget(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    goto :goto_0

    :cond_1
    invoke-static {p0, p2}, Lcn/mhook/debug/GadgetManager;->extractGadget(Landroid/content/Context;Lcn/mhook/debug/FridaServerManager$Progress;)Ljava/io/File;

    move-result-object v0

    :goto_0
    if-nez v0, :cond_2

    .line 137
    const-string p0, "gadget \u672a\u5c31\u7eea"

    invoke-static {p2, p0}, Lcn/mhook/debug/GadgetManager;->log(Lcn/mhook/debug/FridaServerManager$Progress;Ljava/lang/String;)V

    return v1

    .line 140
    :cond_2
    const-string/jumbo v2, "\u90e8\u7f72 gadget \u5230 /data/local/tmp ..."

    invoke-static {p2, v2}, Lcn/mhook/debug/GadgetManager;->log(Lcn/mhook/debug/FridaServerManager$Progress;Ljava/lang/String;)V

    .line 141
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "cp \""

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "\" /data/local/tmp/libgadget.so && chmod 644 /data/local/tmp/libgadget.so"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/mhook/msu/su;->getOutput(Ljava/lang/String;)Ljava/lang/String;

    .line 142
    const-string v0, "libgadget.config.so"

    invoke-static {}, Lcn/mhook/debug/GadgetManager;->configJson()Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v0, v2, p2}, Lcn/mhook/debug/GadgetManager;->pushText(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcn/mhook/debug/FridaServerManager$Progress;)V

    if-eqz p1, :cond_3

    .line 143
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 144
    :cond_3
    invoke-static {}, Lcn/mhook/debug/GadgetManager;->defaultScript()Ljava/lang/String;

    move-result-object p1

    .line 143
    :cond_4
    const-string v0, "mhook_agent.js"

    invoke-static {p0, v0, p1, p2}, Lcn/mhook/debug/GadgetManager;->pushText(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcn/mhook/debug/FridaServerManager$Progress;)V

    .line 145
    const-string p1, "mhook_wrap.sh"

    const-string v0, "#!/system/bin/sh\nexport LD_PRELOAD=/data/local/tmp/libgadget.so\nexec \"$@\"\n"

    invoke-static {p0, p1, v0, p2}, Lcn/mhook/debug/GadgetManager;->pushText(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcn/mhook/debug/FridaServerManager$Progress;)V

    .line 146
    const-string p0, "chmod 755 /data/local/tmp/mhook_wrap.sh"

    invoke-static {p0}, Lcn/mhook/msu/su;->getOutput(Ljava/lang/String;)Ljava/lang/String;

    .line 147
    const-string/jumbo p0, "test -f /data/local/tmp/libgadget.so -a -f /data/local/tmp/libgadget.config.so -a -f /data/local/tmp/mhook_agent.js -a -x /data/local/tmp/mhook_wrap.sh && echo MHOOK_OK || echo MHOOK_NO"

    invoke-static {p0}, Lcn/mhook/msu/su;->getOutput(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_5

    .line 149
    const-string p1, "MHOOK_OK"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_5

    const/4 v1, 0x1

    :cond_5
    if-eqz v1, :cond_6

    .line 150
    const-string/jumbo p0, "\u90e8\u7f72\u5b8c\u6210"

    goto :goto_1

    :cond_6
    const-string/jumbo p0, "\u90e8\u7f72\u6821\u9a8c\u5931\u8d25"

    :goto_1
    invoke-static {p2, p0}, Lcn/mhook/debug/GadgetManager;->log(Lcn/mhook/debug/FridaServerManager$Progress;Ljava/lang/String;)V

    return v1
.end method

.method public static disableJdwp(Lcn/mhook/debug/FridaServerManager$Progress;)Z
    .locals 1

    .line 446
    const-string v0, "am clear-debug-app"

    invoke-static {v0}, Lcn/mhook/msu/su;->getOutput(Ljava/lang/String;)Ljava/lang/String;

    .line 447
    const-string/jumbo v0, "\u5df2\u6e05\u9664\u8c03\u8bd5\u5e94\u7528\u8bbe\u7f6e"

    invoke-static {p0, v0}, Lcn/mhook/debug/GadgetManager;->log(Lcn/mhook/debug/FridaServerManager$Progress;Ljava/lang/String;)V

    const/4 p0, 0x1

    return p0
.end method

.method public static enableJdwp(Ljava/lang/String;Lcn/mhook/debug/FridaServerManager$Progress;)Z
    .locals 2

    .line 433
    invoke-static {}, Lcn/mhook/debug/FridaServerManager;->hasRoot()Z

    move-result v0

    if-nez v0, :cond_0

    .line 434
    const-string/jumbo p0, "\u9700\u8981 root \u6743\u9650"

    invoke-static {p1, p0}, Lcn/mhook/debug/GadgetManager;->log(Lcn/mhook/debug/FridaServerManager$Progress;Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0

    .line 437
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "am set-debug-app --persistent "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/mhook/msu/su;->getOutput(Ljava/lang/String;)Ljava/lang/String;

    .line 438
    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "\u5df2\u5f00\u542f JDWP\uff08"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string/jumbo v1, "\uff09\u3002\u91cd\u542f App \u540e\u53ef\u7528\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcn/mhook/debug/GadgetManager;->log(Lcn/mhook/debug/FridaServerManager$Progress;Ljava/lang/String;)V

    .line 439
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "  adb shell am set-debug-app --persistent "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Lcn/mhook/debug/GadgetManager;->log(Lcn/mhook/debug/FridaServerManager$Progress;Ljava/lang/String;)V

    .line 440
    const-string p0, "  adb forward tcp:8700 jdwp:<pid> \u7136\u540e jdb -attach localhost:8700"

    invoke-static {p1, p0}, Lcn/mhook/debug/GadgetManager;->log(Lcn/mhook/debug/FridaServerManager$Progress;Ljava/lang/String;)V

    const/4 p0, 0x1

    return p0
.end method

.method public static exportCallLogJson(Ljava/lang/String;Lcn/mhook/debug/FridaServerManager$Progress;)Ljava/io/File;
    .locals 19

    move-object/from16 v1, p1

    .line 478
    new-instance v0, Ljava/io/File;

    sget-object v2, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    invoke-static {v2}, Landroid/os/Environment;->getExternalStoragePublicDirectory(Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    const-string v3, "mhook_dump"

    invoke-direct {v0, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 480
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_0

    .line 481
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 483
    :cond_0
    const-string v2, "logcat -d -s MHKDBG -t 2000"

    invoke-static {v2}, Lcn/mhook/msu/su;->getOutput(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 484
    const-string v3, ""

    if-nez v2, :cond_1

    move-object v2, v3

    .line 487
    :cond_1
    new-instance v4, Lcom/alibaba/fastjson/JSONArray;

    invoke-direct {v4}, Lcom/alibaba/fastjson/JSONArray;-><init>()V

    .line 490
    const-string v5, "\n"

    invoke-virtual {v2, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    array-length v5, v2

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    :goto_0
    const-string v13, " ret="

    const-string v14, "-> "

    if-ge v8, v5, :cond_d

    aget-object v15, v2, v8

    const/16 v16, 0x0

    .line 491
    const-string v6, "MHKDBG"

    invoke-virtual {v15, v6}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v6

    if-gez v6, :cond_2

    move-object/from16 v18, v2

    goto/16 :goto_7

    :cond_2
    const/16 v7, 0x3a

    .line 495
    invoke-virtual {v15, v7, v6}, Ljava/lang/String;->indexOf(II)I

    move-result v6

    if-ltz v6, :cond_3

    add-int/lit8 v6, v6, 0x1

    .line 496
    invoke-virtual {v15, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    goto :goto_1

    :cond_3
    invoke-virtual {v15}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    .line 497
    :goto_1
    invoke-virtual {v6, v14}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    const/4 v14, 0x3

    const-string/jumbo v15, "target"

    move-object/from16 v18, v2

    const/4 v2, 0x1

    if-eqz v7, :cond_6

    .line 498
    invoke-virtual {v6, v14}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v6

    const/16 v7, 0x28

    .line 499
    invoke-virtual {v6, v7}, Ljava/lang/String;->indexOf(I)I

    move-result v7

    if-ltz v7, :cond_4

    const/4 v11, 0x0

    .line 500
    invoke-virtual {v6, v11, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v13

    goto :goto_2

    :cond_4
    move-object v13, v6

    :goto_2
    if-ltz v7, :cond_5

    .line 501
    const-string v11, ")"

    invoke-virtual {v6, v11}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_5

    add-int/lit8 v7, v7, 0x1

    .line 502
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v11

    sub-int/2addr v11, v2

    invoke-virtual {v6, v7, v11}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    goto :goto_3

    :cond_5
    move-object v6, v3

    .line 503
    :goto_3
    new-instance v11, Lcom/alibaba/fastjson/JSONObject;

    invoke-direct {v11, v2}, Lcom/alibaba/fastjson/JSONObject;-><init>(Z)V

    .line 504
    invoke-virtual {v11, v15, v13}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 505
    const-string v2, "args"

    invoke-virtual {v11, v2, v6}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 506
    invoke-virtual {v4, v11}, Lcom/alibaba/fastjson/JSONArray;->add(Ljava/lang/Object;)Z

    add-int/lit8 v10, v10, 0x1

    goto/16 :goto_7

    .line 508
    :cond_6
    const-string v7, "<- "

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_a

    .line 509
    invoke-virtual {v6, v14}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v6

    .line 510
    invoke-virtual {v6, v13}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v7

    const/4 v13, 0x0

    if-ltz v7, :cond_7

    .line 511
    invoke-virtual {v6, v13, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v14

    goto :goto_4

    :cond_7
    move-object v14, v6

    :goto_4
    if-ltz v7, :cond_8

    add-int/lit8 v7, v7, 0x5

    .line 512
    invoke-virtual {v6, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v6

    goto :goto_5

    :cond_8
    move-object v6, v3

    .line 513
    :goto_5
    const-string v7, "ret"

    if-eqz v11, :cond_9

    invoke-virtual {v11, v15}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v14, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_9

    .line 514
    invoke-virtual {v11, v7, v6}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_6

    .line 516
    :cond_9
    new-instance v11, Lcom/alibaba/fastjson/JSONObject;

    invoke-direct {v11, v2}, Lcom/alibaba/fastjson/JSONObject;-><init>(Z)V

    .line 517
    invoke-virtual {v11, v15, v14}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 518
    invoke-virtual {v11, v7, v6}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 519
    invoke-virtual {v4, v11}, Lcom/alibaba/fastjson/JSONArray;->add(Ljava/lang/Object;)Z

    :goto_6
    add-int/lit8 v12, v12, 0x1

    move-object/from16 v11, v16

    goto :goto_7

    .line 523
    :cond_a
    const-string v7, "err"

    invoke-virtual {v6, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    const-string v13, "error"

    if-nez v7, :cond_b

    const-string v7, "failed"

    invoke-virtual {v6, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_b

    invoke-virtual {v6, v13}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_c

    .line 524
    :cond_b
    new-instance v7, Lcom/alibaba/fastjson/JSONObject;

    invoke-direct {v7, v2}, Lcom/alibaba/fastjson/JSONObject;-><init>(Z)V

    .line 525
    const-string/jumbo v2, "type"

    invoke-virtual {v7, v2, v13}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 526
    const-string v2, "msg"

    invoke-virtual {v7, v2, v6}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 527
    invoke-virtual {v4, v7}, Lcom/alibaba/fastjson/JSONArray;->add(Ljava/lang/Object;)Z

    add-int/lit8 v9, v9, 0x1

    :cond_c
    :goto_7
    add-int/lit8 v8, v8, 0x1

    move-object/from16 v2, v18

    goto/16 :goto_0

    :cond_d
    const/16 v16, 0x0

    .line 531
    new-instance v2, Ljava/text/SimpleDateFormat;

    const-string/jumbo v3, "yyyyMMdd_HHmmss"

    invoke-direct {v2, v3}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    new-instance v3, Ljava/util/Date;

    invoke-direct {v3}, Ljava/util/Date;-><init>()V

    invoke-virtual {v2, v3}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v2

    .line 532
    new-instance v3, Ljava/io/File;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "calllog_"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v6, p0

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "_"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, ".json"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v3, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 534
    :try_start_0
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 535
    invoke-virtual {v4}, Lcom/alibaba/fastjson/JSONArray;->toJSONString()Ljava/lang/String;

    move-result-object v2

    const-string v5, "UTF-8"

    invoke-virtual {v2, v5}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/io/FileOutputStream;->write([B)V

    .line 536
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V

    .line 537
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "\u5df2\u5bfc\u51fa "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v4}, Lcom/alibaba/fastjson/JSONArray;->size()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " \u6761\uff08call="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " err="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string/jumbo v2, "\uff09"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcn/mhook/debug/GadgetManager;->log(Lcn/mhook/debug/FridaServerManager$Progress;Ljava/lang/String;)V

    .line 538
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcn/mhook/debug/GadgetManager;->log(Lcn/mhook/debug/FridaServerManager$Progress;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v3

    :catchall_0
    move-exception v0

    .line 541
    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "\u5bfc\u51fa\u5931\u8d25\uff1a"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcn/mhook/debug/GadgetManager;->log(Lcn/mhook/debug/FridaServerManager$Progress;Ljava/lang/String;)V

    return-object v16
.end method

.method public static exportDumps(Ljava/lang/String;Lcn/mhook/debug/FridaServerManager$Progress;)Ljava/lang/String;
    .locals 10

    .line 243
    invoke-static {}, Lcn/mhook/debug/FridaServerManager;->hasRoot()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 244
    const-string/jumbo p0, "\u9700\u8981 root \u6743\u9650"

    invoke-static {p1, p0}, Lcn/mhook/debug/GadgetManager;->log(Lcn/mhook/debug/FridaServerManager$Progress;Ljava/lang/String;)V

    return-object v1

    :cond_0
    if-eqz p0, :cond_6

    .line 247
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    goto/16 :goto_2

    .line 251
    :cond_1
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 252
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "/data/data/"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "/files"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 253
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "/sdcard/Download/mhook_dumps/"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 254
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "ls "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcn/mhook/msu/su;->getOutput(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_5

    .line 255
    const-string v3, "mhook_dump_"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_2

    goto/16 :goto_1

    .line 259
    :cond_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 260
    const-string v4, "\n"

    invoke-virtual {v2, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    array-length v4, v2

    const/4 v5, 0x0

    :goto_0
    const-string v6, "\""

    const-string v7, " \""

    if-ge v5, v4, :cond_4

    aget-object v8, v2, v5

    .line 261
    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    .line 262
    invoke-virtual {v8, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_3

    .line 263
    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v9, "/"

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_3
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 266
    :cond_4
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "mkdir -p \""

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\" && cp"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/\" && chmod 644 \""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\"/*.bin"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcn/mhook/msu/su;->getOutput(Ljava/lang/String;)Ljava/lang/String;

    .line 269
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "cp -r "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/dexdump \""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/\" 2>/dev/null"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/mhook/msu/su;->getOutput(Ljava/lang/String;)Ljava/lang/String;

    .line 270
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "chmod -R 644 \""

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\"/dexdump 2>/dev/null"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/mhook/msu/su;->getOutput(Ljava/lang/String;)Ljava/lang/String;

    .line 271
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ls -l \""

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/mhook/msu/su;->getOutput(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 272
    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "\u5df2\u5bfc\u51fa\u5230 "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Lcn/mhook/debug/GadgetManager;->log(Lcn/mhook/debug/FridaServerManager$Progress;Ljava/lang/String;)V

    .line 273
    invoke-static {p1, v0}, Lcn/mhook/debug/GadgetManager;->log(Lcn/mhook/debug/FridaServerManager$Progress;Ljava/lang/String;)V

    return-object p0

    .line 256
    :cond_5
    :goto_1
    const-string/jumbo p0, "\u672a\u627e\u5230 dump \u6587\u4ef6\uff08\u5148\u5728 Native \u8c03\u8bd5\u91cc Dump \u5185\u5b58\uff09"

    invoke-static {p1, p0}, Lcn/mhook/debug/GadgetManager;->log(Lcn/mhook/debug/FridaServerManager$Progress;Ljava/lang/String;)V

    return-object v1

    .line 248
    :cond_6
    :goto_2
    const-string/jumbo p0, "\u5305\u540d\u4e3a\u7a7a"

    invoke-static {p1, p0}, Lcn/mhook/debug/GadgetManager;->log(Lcn/mhook/debug/FridaServerManager$Progress;Ljava/lang/String;)V

    return-object v1
.end method

.method public static extractGadget(Landroid/content/Context;Lcn/mhook/debug/FridaServerManager$Progress;)Ljava/io/File;
    .locals 18

    move-object/from16 v1, p1

    const-string/jumbo v0, "\u89e3\u538b\u672c\u5730 "

    const-string/jumbo v2, "\u89e3\u538b "

    const-string v3, "frida-gadget-"

    .line 57
    invoke-static {}, Lcn/mhook/debug/GadgetManager;->abiTag()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    if-nez v4, :cond_0

    .line 59
    const-string/jumbo v0, "\u4e0d\u652f\u6301\u7684 CPU \u67b6\u6784"

    invoke-static {v1, v0}, Lcn/mhook/debug/GadgetManager;->log(Lcn/mhook/debug/FridaServerManager$Progress;Ljava/lang/String;)V

    return-object v5

    .line 62
    :cond_0
    new-instance v6, Ljava/io/File;

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v7

    const-string v8, "frida"

    invoke-direct {v6, v7, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 63
    invoke-virtual {v6}, Ljava/io/File;->exists()Z

    move-result v7

    if-nez v7, :cond_1

    .line 64
    invoke-virtual {v6}, Ljava/io/File;->mkdirs()Z

    .line 66
    :cond_1
    new-instance v7, Ljava/io/File;

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "libgadget-"

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v10, ".so"

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v7, v6, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 67
    new-instance v8, Ljava/io/File;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, ".so.tmp"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-direct {v8, v6, v9}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 68
    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "frida/frida-gadget-"

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, ".so.xz"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 72
    :try_start_0
    new-instance v11, Ljava/io/File;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v11, v6, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 73
    invoke-virtual {v11}, Ljava/io/File;->isFile()Z

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    const-string v4, " ..."

    const-wide/16 v12, 0x0

    if-eqz v3, :cond_2

    :try_start_1
    invoke-virtual {v11}, Ljava/io/File;->length()J

    move-result-wide v14

    cmp-long v3, v14, v12

    if-lez v3, :cond_2

    .line 74
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcn/mhook/debug/GadgetManager;->log(Lcn/mhook/debug/FridaServerManager$Progress;Ljava/lang/String;)V

    .line 75
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, v11}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    goto :goto_0

    .line 77
    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcn/mhook/debug/GadgetManager;->log(Lcn/mhook/debug/FridaServerManager$Progress;Ljava/lang/String;)V

    .line 78
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    invoke-virtual {v0, v9}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    .line 85
    :goto_0
    :try_start_2
    new-instance v2, Lorg/tukaani/xz/XZInputStream;

    new-instance v3, Ljava/io/BufferedInputStream;

    const/high16 v4, 0x10000

    invoke-direct {v3, v0, v4}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V

    invoke-direct {v2, v3}, Lorg/tukaani/xz/XZInputStream;-><init>(Ljava/io/InputStream;)V

    .line 86
    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, v8}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 87
    new-array v4, v4, [B

    move-wide v9, v12

    .line 91
    :goto_1
    invoke-virtual {v2, v4}, Lorg/tukaani/xz/XZInputStream;->read([B)I

    move-result v6
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    const-string v11, " MB"

    const/16 v14, 0x14

    if-lez v6, :cond_4

    const/4 v15, 0x0

    .line 92
    :try_start_3
    invoke-virtual {v3, v4, v15, v6}, Ljava/io/OutputStream;->write([BII)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    move-object v15, v5

    int-to-long v5, v6

    add-long/2addr v12, v5

    sub-long v5, v12, v9

    const-wide/32 v16, 0x400000

    cmp-long v5, v5, v16

    if-ltz v5, :cond_3

    .line 96
    :try_start_4
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "  \u5df2\u89e3\u538b "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    shr-long v9, v12, v14

    invoke-virtual {v5, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v1, v5}, Lcn/mhook/debug/GadgetManager;->log(Lcn/mhook/debug/FridaServerManager$Progress;Ljava/lang/String;)V

    move-wide v9, v12

    :cond_3
    move-object v5, v15

    goto :goto_1

    :cond_4
    move-object v15, v5

    .line 99
    invoke-virtual {v3}, Ljava/io/OutputStream;->close()V

    .line 100
    invoke-virtual {v2}, Lorg/tukaani/xz/XZInputStream;->close()V

    .line 101
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 102
    invoke-virtual {v7}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-virtual {v7}, Ljava/io/File;->delete()Z

    move-result v0

    if-nez v0, :cond_5

    .line 103
    const-string/jumbo v0, "\u8986\u76d6\u65e7 gadget \u5931\u8d25"

    invoke-static {v1, v0}, Lcn/mhook/debug/GadgetManager;->log(Lcn/mhook/debug/FridaServerManager$Progress;Ljava/lang/String;)V

    .line 105
    :cond_5
    invoke-virtual {v8, v7}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v0

    if-nez v0, :cond_6

    .line 106
    invoke-static {v8, v7}, Lcn/mhook/debug/GadgetManager;->copy(Ljava/io/File;Ljava/io/File;)V

    .line 107
    invoke-virtual {v8}, Ljava/io/File;->delete()Z

    .line 109
    :cond_6
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "gadget \u89e3\u538b\u5b8c\u6210\uff1a"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v7}, Ljava/io/File;->length()J

    move-result-wide v2

    shr-long/2addr v2, v14

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcn/mhook/debug/GadgetManager;->log(Lcn/mhook/debug/FridaServerManager$Progress;Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    return-object v7

    :catchall_0
    move-exception v0

    goto :goto_2

    :catchall_1
    move-exception v0

    move-object v15, v5

    .line 112
    :goto_2
    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "\u89e3\u538b\u5931\u8d25\uff1a"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcn/mhook/debug/GadgetManager;->log(Lcn/mhook/debug/FridaServerManager$Progress;Ljava/lang/String;)V

    .line 114
    :try_start_5
    invoke-virtual {v8}, Ljava/io/File;->delete()Z
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    :catchall_2
    return-object v15

    :catchall_3
    move-object v15, v5

    .line 81
    const-string v0, "frida-gadget \u672a\u5185\u7f6e\u4e14\u672a\u4e0b\u8f7d\uff0c\u8bf7\u5148\u70b9\u300c\u4e0b\u8f7d frida \u7ec4\u4ef6\u300d"

    invoke-static {v1, v0}, Lcn/mhook/debug/GadgetManager;->log(Lcn/mhook/debug/FridaServerManager$Progress;Ljava/lang/String;)V

    return-object v15
.end method

.method public static inject(Landroid/content/Context;Ljava/lang/String;Lcn/mhook/debug/FridaServerManager$Progress;)Z
    .locals 2

    const/4 p0, 0x0

    if-eqz p1, :cond_3

    .line 173
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 177
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 178
    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "setprop wrap."

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " /data/local/tmp/mhook_wrap.sh"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/mhook/msu/su;->getOutput(Ljava/lang/String;)Ljava/lang/String;

    .line 179
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "getprop wrap."

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/mhook/msu/su;->getOutput(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 180
    const-string v1, "mhook_wrap.sh"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 p0, 0x1

    :cond_1
    if-eqz p0, :cond_2

    .line 181
    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "\u5df2\u6ce8\u5165 "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string/jumbo v0, "\uff08\u91cd\u542f\u8be5 App \u751f\u6548\uff09"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_2
    const-string/jumbo p1, "\u6ce8\u5165\u5931\u8d25"

    :goto_0
    invoke-static {p2, p1}, Lcn/mhook/debug/GadgetManager;->log(Lcn/mhook/debug/FridaServerManager$Progress;Ljava/lang/String;)V

    return p0

    .line 174
    :cond_3
    :goto_1
    const-string/jumbo p1, "\u5305\u540d\u4e3a\u7a7a"

    invoke-static {p2, p1}, Lcn/mhook/debug/GadgetManager;->log(Lcn/mhook/debug/FridaServerManager$Progress;Ljava/lang/String;)V

    return p0
.end method

.method public static isExtracted(Landroid/content/Context;)Z
    .locals 4

    .line 51
    invoke-static {p0}, Lcn/mhook/debug/GadgetManager;->localGadget(Landroid/content/Context;)Ljava/io/File;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 52
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long p0, v0, v2

    if-lez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static isInjected(Ljava/lang/String;)Z
    .locals 3

    const/4 v0, 0x0

    if-eqz p0, :cond_1

    .line 197
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 200
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "getprop wrap."

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcn/mhook/msu/su;->getOutput(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 201
    const-string v1, "mhook_wrap.sh"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    :goto_0
    return v0
.end method

.method public static localGadget(Landroid/content/Context;)Ljava/io/File;
    .locals 4

    .line 43
    invoke-static {}, Lcn/mhook/debug/GadgetManager;->abiTag()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 47
    :cond_0
    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    const-string v3, "frida"

    invoke-direct {v2, p0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance p0, Ljava/lang/StringBuilder;

    const-string v3, "libgadget-"

    invoke-direct {p0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ".so"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, v2, p0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v1
.end method

.method private static log(Lcn/mhook/debug/FridaServerManager$Progress;Ljava/lang/String;)V
    .locals 0

    if-eqz p0, :cond_0

    .line 34
    invoke-interface {p0, p1}, Lcn/mhook/debug/FridaServerManager$Progress;->onLog(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public static packageDexDump(Landroid/content/Context;Ljava/lang/String;Lcn/mhook/debug/FridaServerManager$Progress;)Ljava/io/File;
    .locals 18

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    .line 349
    new-instance v2, Ljava/io/File;

    sget-object v3, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    invoke-static {v3}, Landroid/os/Environment;->getExternalStoragePublicDirectory(Ljava/lang/String;)Ljava/io/File;

    move-result-object v3

    const-string v4, "mhook_dump"

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 351
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_0

    .line 352
    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z

    .line 354
    :cond_0
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "/proc/1/root/data/data/"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "/files/dexdump"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 355
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "ls "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcn/mhook/msu/su;->getOutput(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_7

    .line 356
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_1

    goto/16 :goto_4

    .line 360
    :cond_1
    new-instance v6, Ljava/text/SimpleDateFormat;

    const-string/jumbo v7, "yyyyMMdd_HHmmss"

    invoke-direct {v6, v7}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    new-instance v7, Ljava/util/Date;

    invoke-direct {v7}, Ljava/util/Date;-><init>()V

    invoke-virtual {v6, v7}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v6

    .line 361
    new-instance v7, Ljava/io/File;

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "dex_"

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v8, "_"

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, ".zip"

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v7, v2, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 362
    invoke-virtual {v7}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 363
    invoke-virtual {v7}, Ljava/io/File;->delete()Z

    .line 368
    :cond_2
    :try_start_0
    new-instance v0, Ljava/util/zip/ZipOutputStream;

    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, v7}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v0, v2}, Ljava/util/zip/ZipOutputStream;-><init>(Ljava/io/OutputStream;)V

    const/high16 v2, 0x10000

    .line 370
    new-array v2, v2, [B

    .line 371
    const-string v6, "\n"

    invoke-virtual {v4, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    array-length v6, v4

    const/4 v8, 0x0

    const-wide/16 v9, 0x0

    move v11, v8

    move v12, v11

    :goto_0
    if-ge v11, v6, :cond_6

    aget-object v13, v4, v11

    .line 372
    invoke-virtual {v13}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v13

    .line 373
    invoke-virtual {v13}, Ljava/lang/String;->isEmpty()Z

    move-result v14

    if-eqz v14, :cond_3

    const/16 p0, 0x0

    goto/16 :goto_2

    .line 376
    :cond_3
    new-instance v14, Ljava/lang/ProcessBuilder;

    const/4 v15, 0x3

    new-array v15, v15, [Ljava/lang/String;

    const-string/jumbo v16, "su"

    aput-object v16, v15, v8

    const-string v16, "-c"

    const/16 v17, 0x1

    aput-object v16, v15, v17
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/16 p0, 0x0

    :try_start_1
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "cat "

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v8, "/"

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const/4 v8, 0x2

    aput-object v5, v15, v8

    invoke-direct {v14, v15}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    invoke-virtual {v14}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v5

    .line 377
    invoke-virtual {v5}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v8

    .line 378
    new-instance v14, Ljava/util/zip/ZipEntry;

    invoke-direct {v14, v13}, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v14}, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V

    .line 380
    :goto_1
    invoke-virtual {v8, v2}, Ljava/io/InputStream;->read([B)I

    move-result v13

    if-lez v13, :cond_4

    const/4 v14, 0x0

    .line 381
    invoke-virtual {v0, v2, v14, v13}, Ljava/util/zip/ZipOutputStream;->write([BII)V

    int-to-long v14, v13

    add-long/2addr v9, v14

    goto :goto_1

    .line 384
    :cond_4
    invoke-virtual {v8}, Ljava/io/InputStream;->close()V

    .line 385
    invoke-virtual {v5}, Ljava/lang/Process;->waitFor()I

    .line 386
    invoke-virtual {v0}, Ljava/util/zip/ZipOutputStream;->closeEntry()V

    add-int/lit8 v12, v12, 0x1

    .line 388
    rem-int/lit8 v5, v12, 0xa

    if-nez v5, :cond_5

    .line 389
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "  \u5df2\u6253\u5305 "

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v8, " \u4e2a ..."

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v1, v5}, Lcn/mhook/debug/GadgetManager;->log(Lcn/mhook/debug/FridaServerManager$Progress;Ljava/lang/String;)V

    :cond_5
    :goto_2
    add-int/lit8 v11, v11, 0x1

    const/4 v8, 0x0

    goto/16 :goto_0

    :cond_6
    const/16 p0, 0x0

    .line 392
    invoke-virtual {v0}, Ljava/util/zip/ZipOutputStream;->close()V

    .line 393
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "\u5df2\u6253\u5305 "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " \u4e2a dex / "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v2, 0x14

    shr-long v2, v9, v2

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " MB -> "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v7}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcn/mhook/debug/GadgetManager;->log(Lcn/mhook/debug/FridaServerManager$Progress;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return-object v7

    :catchall_0
    move-exception v0

    goto :goto_3

    :catchall_1
    move-exception v0

    const/16 p0, 0x0

    .line 396
    :goto_3
    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "\u6253\u5305\u5931\u8d25\uff1a"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcn/mhook/debug/GadgetManager;->log(Lcn/mhook/debug/FridaServerManager$Progress;Ljava/lang/String;)V

    return-object p0

    :cond_7
    :goto_4
    const/16 p0, 0x0

    .line 357
    const-string/jumbo v0, "\u672a\u627e\u5230 dexdump\uff08\u53ef\u80fd\u5c1a\u672a\u52a8\u6001\u5206\u6790\uff09"

    invoke-static {v1, v0}, Lcn/mhook/debug/GadgetManager;->log(Lcn/mhook/debug/FridaServerManager$Progress;Ljava/lang/String;)V

    return-object p0
.end method

.method private static pushText(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcn/mhook/debug/FridaServerManager$Progress;)V
    .locals 5

    const-string v0, " && chmod 644 /data/local/tmp/"

    const-string v1, "\" /data/local/tmp/"

    const-string v2, "cp \""

    .line 156
    :try_start_0
    new-instance v3, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    const-string v4, "frida"

    invoke-direct {v3, p0, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 157
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result p0

    if-nez p0, :cond_0

    .line 158
    invoke-virtual {v3}, Ljava/io/File;->mkdirs()Z

    .line 160
    :cond_0
    new-instance p0, Ljava/io/File;

    invoke-direct {p0, v3, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 161
    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, p0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 162
    const-string v4, "UTF-8"

    invoke-virtual {p2, v4}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p2

    invoke-virtual {v3, p2}, Ljava/io/FileOutputStream;->write([B)V

    .line 163
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V

    .line 164
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcn/mhook/msu/su;->getOutput(Ljava/lang/String;)Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p0

    .line 167
    new-instance p2, Ljava/lang/StringBuilder;

    const-string/jumbo v0, "\u5199\u5165 "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " \u5931\u8d25\uff1a"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p3, p0}, Lcn/mhook/debug/GadgetManager;->log(Lcn/mhook/debug/FridaServerManager$Progress;Ljava/lang/String;)V

    return-void
.end method

.method public static readLogcatOutput()Ljava/lang/String;
    .locals 8

    .line 206
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/16 v1, 0xa

    .line 208
    :try_start_0
    const-string v2, "logcat -d -s MHKDBG -t 800"

    invoke-static {v2}, Lcn/mhook/msu/su;->getOutput(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_2

    .line 210
    const-string v3, "\n"

    invoke-virtual {v2, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    array-length v3, v2

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v3, :cond_2

    aget-object v5, v2, v4

    .line 211
    const-string v6, "MHKDBG"

    invoke-virtual {v5, v6}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v6

    if-gez v6, :cond_0

    goto :goto_1

    :cond_0
    const/16 v7, 0x3a

    .line 215
    invoke-virtual {v5, v7, v6}, Ljava/lang/String;->indexOf(II)I

    move-result v6

    if-ltz v6, :cond_1

    add-int/lit8 v6, v6, 0x1

    .line 216
    invoke-virtual {v5, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    :cond_1
    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :catchall_0
    move-exception v2

    .line 220
    const-string v3, "logcat \u8bfb\u53d6\u5931\u8d25\uff1a"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 222
    :cond_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static readLogcatOutput(Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    .line 227
    invoke-static {}, Lcn/mhook/debug/GadgetManager;->readLogcatOutput()Ljava/lang/String;

    move-result-object v0

    if-eqz p0, :cond_3

    .line 228
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    .line 231
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 232
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 233
    const-string v2, "\n"

    invoke-virtual {v0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v2, v0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_2

    aget-object v4, v0, v3

    .line 234
    invoke-virtual {v4, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 235
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const/16 v5, 0xa

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 238
    :cond_2
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_3
    :goto_1
    return-object v0
.end method

.method public static readLogcatOutput(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 8

    .line 453
    invoke-static {p0}, Lcn/mhook/debug/GadgetManager;->readLogcatOutput(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p1, :cond_7

    .line 454
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_7

    const-string v0, "all"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_3

    .line 457
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 458
    const-string v1, "\n"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v1, p0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_6

    aget-object v4, p0, v3

    .line 460
    const-string v5, "call"

    invoke-virtual {v5, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 461
    const-string v5, "-> "

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    goto :goto_2

    .line 462
    :cond_1
    const-string v5, "return"

    invoke-virtual {v5, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 463
    const-string v5, "<- "

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    goto :goto_2

    .line 464
    :cond_2
    const-string v5, "error"

    invoke-virtual {v5, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    const/4 v7, 0x1

    if-eqz v6, :cond_4

    .line 465
    const-string v6, "err"

    invoke-virtual {v4, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_4

    const-string v6, "failed"

    invoke-virtual {v4, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_4

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_3

    goto :goto_1

    :cond_3
    move v5, v2

    goto :goto_2

    :cond_4
    :goto_1
    move v5, v7

    :goto_2
    if-eqz v5, :cond_5

    .line 470
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const/16 v5, 0xa

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_5
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 473
    :cond_6
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :cond_7
    :goto_3
    return-object p0
.end method

.method public static restartApp(Ljava/lang/String;)Z
    .locals 8

    const-string v0, "am start -n "

    const-string v1, "monkey -p "

    const-string v2, "am force-stop "

    const-string v3, "cmd package resolve-activity --brief "

    .line 314
    :try_start_0
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcn/mhook/msu/su;->getOutput(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_0

    .line 316
    const-string v3, ""

    .line 318
    :cond_0
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    const-string v4, "\n"

    invoke-virtual {v3, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    .line 319
    array-length v4, v3

    const/4 v5, 0x1

    sub-int/2addr v4, v5

    aget-object v3, v3, v4

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 320
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcn/mhook/msu/su;->getOutput(Ljava/lang/String;)Ljava/lang/String;

    const-wide/16 v6, 0x258

    .line 321
    invoke-static {v6, v7}, Lcn/mhook/debug/GadgetManager;->sleep(J)V

    .line 322
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    .line 323
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcn/mhook/msu/su;->getOutput(Ljava/lang/String;)Ljava/lang/String;

    goto :goto_0

    .line 325
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " 1"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcn/mhook/msu/su;->getOutput(Ljava/lang/String;)Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_0
    return v5

    :catchall_0
    const/4 p0, 0x0

    return p0
.end method

.method private static sleep(J)V
    .locals 0

    .line 407
    :try_start_0
    invoke-static {p0, p1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method public static uninject(Ljava/lang/String;Lcn/mhook/debug/FridaServerManager$Progress;)Z
    .locals 2

    if-eqz p0, :cond_1

    .line 186
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 189
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 190
    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "setprop wrap."

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \'\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/mhook/msu/su;->getOutput(Ljava/lang/String;)Ljava/lang/String;

    .line 191
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "am force-stop "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/mhook/msu/su;->getOutput(Ljava/lang/String;)Ljava/lang/String;

    .line 192
    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "\u5df2\u53d6\u6d88\u6ce8\u5165 "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Lcn/mhook/debug/GadgetManager;->log(Lcn/mhook/debug/FridaServerManager$Progress;Ljava/lang/String;)V

    const/4 p0, 0x1

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x0

    return p0
.end method
