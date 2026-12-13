.class public Lcn/mhook/fragment/FunctionCatalog;
.super Ljava/lang/Object;
.source "FunctionCatalog.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcn/mhook/fragment/FunctionCatalog$Section;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static build(Landroid/app/Activity;)Ljava/util/List;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            ")",
            "Ljava/util/List<",
            "Lcn/mhook/fragment/FunctionCatalog$Section;",
            ">;"
        }
    .end annotation

    .line 33
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    .line 35
    new-instance v0, Lcn/mhook/fragment/FunctionCatalog$Section;

    const-string/jumbo v1, "\u8d26\u6237"

    invoke-direct {v0, v1}, Lcn/mhook/fragment/FunctionCatalog$Section;-><init>(Ljava/lang/String;)V

    .line 36
    iget-object v1, v0, Lcn/mhook/fragment/FunctionCatalog$Section;->entries:Ljava/util/List;

    new-instance v2, Lcn/mhook/fragment/NavEntry;

    sget v6, Lcn/mhook/mhook/R$drawable;->ic_app_grid:I

    const/4 v8, 0x4

    const/4 v9, 0x0

    const-string v3, "console"

    const-string/jumbo v4, "\u63a7\u5236\u53f0"

    const-string/jumbo v5, "\u4ea7\u7269\u3001\u72b6\u6001\u4e0e\u5feb\u6377\u5165\u53e3"

    const/4 v7, 0x0

    invoke-direct/range {v2 .. v9}, Lcn/mhook/fragment/NavEntry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;ILjava/lang/Runnable;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 38
    iget-object v1, v0, Lcn/mhook/fragment/FunctionCatalog$Section;->entries:Ljava/util/List;

    new-instance v2, Lcn/mhook/fragment/NavEntry;

    sget v6, Lcn/mhook/mhook/R$drawable;->ic_forum:I

    const/16 v8, 0x20

    const-string v3, "forum"

    const-string/jumbo v4, "\u5206\u4eab\u8bba\u575b"

    const-string/jumbo v5, "\u5e16\u5b50\u3001\u8bc4\u8bba\uff0c\u548c\u5de5\u4f5c\u53f0\u540c\u4e00\u8d26\u53f7"

    const-string/jumbo v7, "\u793e\u533a"

    invoke-direct/range {v2 .. v9}, Lcn/mhook/fragment/NavEntry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;ILjava/lang/Runnable;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 40
    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 42
    new-instance v0, Lcn/mhook/fragment/FunctionCatalog$Section;

    const-string/jumbo v1, "\u52a8\u6001\u5206\u6790"

    invoke-direct {v0, v1}, Lcn/mhook/fragment/FunctionCatalog$Section;-><init>(Ljava/lang/String;)V

    .line 43
    iget-object v1, v0, Lcn/mhook/fragment/FunctionCatalog$Section;->entries:Ljava/util/List;

    new-instance v2, Lcn/mhook/fragment/NavEntry;

    sget v6, Lcn/mhook/mhook/R$drawable;->ic_memory:I

    const/16 v8, 0xa

    const-string v3, "dump"

    const-string/jumbo v4, "\u5185\u5b58\u5206\u6790"

    const-string/jumbo v5, "\u7eaf Java \u5185\u5b58 dump \u52a0\u56fa\u540e\u7684 dex"

    const-string v7, "Xposed"

    invoke-direct/range {v2 .. v9}, Lcn/mhook/fragment/NavEntry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;ILjava/lang/Runnable;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 45
    iget-object v1, v0, Lcn/mhook/fragment/FunctionCatalog$Section;->entries:Ljava/util/List;

    new-instance v2, Lcn/mhook/fragment/NavEntry;

    sget v6, Lcn/mhook/mhook/R$drawable;->ic_bug:I

    const/16 v8, 0xd

    const-string v3, "ebpf"

    const-string v4, "eBPF \u6df1\u5ea6\u8c03\u8bd5"

    const-string/jumbo v5, "\u5185\u6838\u6001\u6293\u53d6\u5df2\u6267\u884c dex \u5e76\u56de\u586b\u62bd\u53d6\u65b9\u6cd5"

    const-string v7, "root"

    invoke-direct/range {v2 .. v9}, Lcn/mhook/fragment/NavEntry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;ILjava/lang/Runnable;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 47
    iget-object v1, v0, Lcn/mhook/fragment/FunctionCatalog$Section;->entries:Ljava/util/List;

    new-instance v2, Lcn/mhook/fragment/NavEntry;

    sget v6, Lcn/mhook/mhook/R$drawable;->ic_archive:I

    const/16 v8, 0xc

    const-string v3, "sandbox"

    const-string/jumbo v4, "\u6c99\u7bb1\u5206\u6790"

    const-string/jumbo v5, "\u88c5\u5165\u6c99\u7bb1\u8fd0\u884c\u5e76 dump\uff0c\u4e3b\u52a8\u52a0\u8f7d+\u8865\u7801\u56de\u6536"

    const-string/jumbo v7, "\u514droot"

    invoke-direct/range {v2 .. v9}, Lcn/mhook/fragment/NavEntry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;ILjava/lang/Runnable;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 49
    iget-object v1, v0, Lcn/mhook/fragment/FunctionCatalog$Section;->entries:Ljava/util/List;

    new-instance v2, Lcn/mhook/fragment/NavEntry;

    sget v6, Lcn/mhook/mhook/R$drawable;->ic_shield:I

    const/16 v8, 0xf

    const-string v3, "rootless"

    const-string/jumbo v4, "\u91cd\u6253\u5305\u5206\u6790"

    const-string v5, "NPatch \u6ce8\u5165\u5206\u6790\u6a21\u5757\uff0c\u88c5\u5b8c\u5373\u81ea\u52a8 dump"

    const-string/jumbo v7, "\u514droot"

    invoke-direct/range {v2 .. v9}, Lcn/mhook/fragment/NavEntry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;ILjava/lang/Runnable;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 51
    iget-object v1, v0, Lcn/mhook/fragment/FunctionCatalog$Section;->entries:Ljava/util/List;

    new-instance v2, Lcn/mhook/fragment/NavEntry;

    sget v6, Lcn/mhook/mhook/R$drawable;->ic_verified:I

    const/16 v8, 0xe

    const-string/jumbo v3, "sign"

    const-string/jumbo v4, "\u7b7e\u540d\u5f3a\u5ea6\u68c0\u6d4b"

    const-string/jumbo v5, "\u68c0\u6d4b\u7b7e\u540d\u5f3a\u5ea6\u5e76\u6309\u6a21\u5f0f\u91cd\u7b7e"

    const-string/jumbo v7, "\u514droot"

    invoke-direct/range {v2 .. v9}, Lcn/mhook/fragment/NavEntry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;ILjava/lang/Runnable;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 53
    iget-object v1, v0, Lcn/mhook/fragment/FunctionCatalog$Section;->entries:Ljava/util/List;

    new-instance v2, Lcn/mhook/fragment/NavEntry;

    sget v6, Lcn/mhook/mhook/R$drawable;->ic_memory:I

    const/16 v8, 0x1e

    const-string/jumbo v3, "sodump"

    const-string v4, "SoDump \u5185\u5b58\u8131\u58f3"

    const-string v5, "root \u76f4\u8bfb\u8fdb\u7a0b\u5185\u5b58\uff0c\u5bfc\u51fa SO \u4e0e dex"

    const-string v7, "root"

    invoke-direct/range {v2 .. v9}, Lcn/mhook/fragment/NavEntry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;ILjava/lang/Runnable;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 55
    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 57
    new-instance v0, Lcn/mhook/fragment/FunctionCatalog$Section;

    const-string v1, "Hook \u4e0e\u8c03\u8bd5"

    invoke-direct {v0, v1}, Lcn/mhook/fragment/FunctionCatalog$Section;-><init>(Ljava/lang/String;)V

    .line 58
    iget-object v1, v0, Lcn/mhook/fragment/FunctionCatalog$Section;->entries:Ljava/util/List;

    new-instance v2, Lcn/mhook/fragment/NavEntry;

    sget v6, Lcn/mhook/mhook/R$drawable;->ic_hook:I

    const/16 v8, 0x12

    const-string v3, "hook"

    const-string/jumbo v4, "\u81ea\u5b9a\u4e49 Hook"

    const-string/jumbo v5, "\u6dfb\u52a0\u548c\u7ba1\u7406\u81ea\u5b9a\u4e49 Hook \u914d\u7f6e"

    const-string v7, "Xposed"

    invoke-direct/range {v2 .. v9}, Lcn/mhook/fragment/NavEntry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;ILjava/lang/Runnable;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 59
    iget-object v1, v0, Lcn/mhook/fragment/FunctionCatalog$Section;->entries:Ljava/util/List;

    new-instance v2, Lcn/mhook/fragment/NavEntry;

    sget v6, Lcn/mhook/mhook/R$drawable;->ic_control:I

    const/16 v8, 0x13

    const-string v3, "appxw"

    const-string/jumbo v4, "\u5e94\u7528\u884c\u4e3a\u63a7\u5236"

    const-string/jumbo v5, "\u5206\u6790\u548c\u63a7\u5236\u5e94\u7528\u7684\u64cd\u4f5c\u884c\u4e3a"

    const-string v7, "Xposed"

    invoke-direct/range {v2 .. v9}, Lcn/mhook/fragment/NavEntry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;ILjava/lang/Runnable;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 60
    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 62
    new-instance v0, Lcn/mhook/fragment/FunctionCatalog$Section;

    const-string/jumbo v1, "\u4fee\u590d\u4e0e\u4fdd\u62a4"

    invoke-direct {v0, v1}, Lcn/mhook/fragment/FunctionCatalog$Section;-><init>(Ljava/lang/String;)V

    .line 63
    iget-object v1, v0, Lcn/mhook/fragment/FunctionCatalog$Section;->entries:Ljava/util/List;

    new-instance v2, Lcn/mhook/fragment/NavEntry;

    sget v6, Lcn/mhook/mhook/R$drawable;->ic_fix:I

    const/16 v8, 0x19

    const-string v3, "mkfix"

    const-string v4, "MK \u70ed\u4fee\u590d"

    const-string/jumbo v5, "\u65e0\u611f\u77e5\u4fee\u590d\u5f02\u5e38"

    const-string v7, "Xposed"

    invoke-direct/range {v2 .. v9}, Lcn/mhook/fragment/NavEntry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;ILjava/lang/Runnable;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 64
    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 66
    new-instance v0, Lcn/mhook/fragment/FunctionCatalog$Section;

    const-string/jumbo v1, "\u4e91\u7aef\u670d\u52a1"

    invoke-direct {v0, v1}, Lcn/mhook/fragment/FunctionCatalog$Section;-><init>(Ljava/lang/String;)V

    .line 67
    iget-object v1, v0, Lcn/mhook/fragment/FunctionCatalog$Section;->entries:Ljava/util/List;

    new-instance v2, Lcn/mhook/fragment/NavEntry;

    sget v6, Lcn/mhook/mhook/R$drawable;->ic_sandbox:I

    const/16 v8, 0x1c

    const-string v3, "cloud_unpack"

    const-string/jumbo v4, "\u4e91\u8131\u58f3"

    const-string/jumbo v5, "\u4e0a\u4f20 APK \u5230\u4e91\u7aef\u8131\u58f3\uff0c\u7ed3\u679c\u76f4\u63a5\u4e0b\u8f7d"

    const-string/jumbo v7, "\u4e91\u7aef"

    invoke-direct/range {v2 .. v9}, Lcn/mhook/fragment/NavEntry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;ILjava/lang/Runnable;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 69
    iget-object v1, v0, Lcn/mhook/fragment/FunctionCatalog$Section;->entries:Ljava/util/List;

    new-instance v2, Lcn/mhook/fragment/NavEntry;

    sget v6, Lcn/mhook/mhook/R$drawable;->ic_stress:I

    const/16 v8, 0x1f

    const-string/jumbo v3, "stress"

    const-string/jumbo v4, "\u538b\u529b\u6d4b\u8bd5"

    const-string/jumbo v5, "\u4e91\u7aef\u5e76\u53d1\u538b\u6d4b\uff0c\u6863\u4f4d\u4e0e\u4ef7\u683c\u7531\u540e\u53f0\u914d\u7f6e"

    const-string/jumbo v7, "\u4e91\u7aef"

    invoke-direct/range {v2 .. v9}, Lcn/mhook/fragment/NavEntry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;ILjava/lang/Runnable;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 71
    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 74
    new-instance v0, Lcn/mhook/fragment/FunctionCatalog$Section;

    const-string/jumbo v1, "\u8bbe\u7f6e"

    invoke-direct {v0, v1}, Lcn/mhook/fragment/FunctionCatalog$Section;-><init>(Ljava/lang/String;)V

    .line 75
    iget-object v1, v0, Lcn/mhook/fragment/FunctionCatalog$Section;->entries:Ljava/util/List;

    new-instance v2, Lcn/mhook/fragment/NavEntry;

    sget v6, Lcn/mhook/mhook/R$drawable;->ic_setting:I

    const/4 v8, 0x3

    const-string/jumbo v3, "settings"

    const-string/jumbo v4, "\u8bbe\u7f6e\u4e0e\u5173\u4e8e"

    const-string/jumbo v5, "\u8c03\u8bd5\u5f00\u5173\u3001AI\u3001MCP\u3001\u66f4\u65b0"

    const/4 v7, 0x0

    invoke-direct/range {v2 .. v9}, Lcn/mhook/fragment/NavEntry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;ILjava/lang/Runnable;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 77
    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p0
.end method
