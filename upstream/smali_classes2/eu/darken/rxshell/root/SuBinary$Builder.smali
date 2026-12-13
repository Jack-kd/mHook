.class public Leu/darken/rxshell/root/SuBinary$Builder;
.super Ljava/lang/Object;
.source "SuBinary.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Leu/darken/rxshell/root/SuBinary;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# static fields
.field public static final PATTERNMAP:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/util/regex/Pattern;",
            "Leu/darken/rxshell/root/SuBinary$Type;",
            ">;"
        }
    .end annotation
.end field

.field static final TAG:Ljava/lang/String; = "RXS:Root:SuBinary"


# instance fields
.field private session:Leu/darken/rxshell/cmd/RxCmdShell$Session;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 117
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Leu/darken/rxshell/root/SuBinary$Builder;->PATTERNMAP:Ljava/util/Map;

    .line 119
    const-string v1, "^([0-9\\.]*):(SUPERSU)$"

    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    sget-object v2, Leu/darken/rxshell/root/SuBinary$Type;->CHAINFIRE_SUPERSU:Leu/darken/rxshell/root/SuBinary$Type;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 121
    const-string v1, "^([0-9]*)\\W(com\\.koushikdutta\\.superuser)$"

    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    sget-object v2, Leu/darken/rxshell/root/SuBinary$Type;->KOUSH_SUPERUSER:Leu/darken/rxshell/root/SuBinary$Type;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 122
    const-string v1, "^([0-9]*)\\W(com\\.thirdparty\\.superuser)$"

    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    sget-object v2, Leu/darken/rxshell/root/SuBinary$Type;->KOUSH_SUPERUSER:Leu/darken/rxshell/root/SuBinary$Type;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 124
    const-string v1, "^([0-9\\.]*):(kinguser_su)$"

    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    sget-object v2, Leu/darken/rxshell/root/SuBinary$Type;->KINGUSER:Leu/darken/rxshell/root/SuBinary$Type;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 126
    const-string v1, "^([0-9]*)\\W(com\\.kingouser\\.com)$"

    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    sget-object v2, Leu/darken/rxshell/root/SuBinary$Type;->KINGOUSER:Leu/darken/rxshell/root/SuBinary$Type;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 127
    const-string v1, "^(?:kingo)\\W([0-9]+)$"

    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    sget-object v2, Leu/darken/rxshell/root/SuBinary$Type;->KINGOUSER:Leu/darken/rxshell/root/SuBinary$Type;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 129
    const-string v1, "^([0-9]*)\\W(com\\.android\\.settings)$"

    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    sget-object v2, Leu/darken/rxshell/root/SuBinary$Type;->CYANOGENMOD:Leu/darken/rxshell/root/SuBinary$Type;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 131
    const-string v1, "^([0-9]*)\\W(cm-su)$"

    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    sget-object v2, Leu/darken/rxshell/root/SuBinary$Type;->CYANOGENMOD:Leu/darken/rxshell/root/SuBinary$Type;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 133
    const-string v1, "^(3\\.(?:[3210]))(l?)$"

    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    sget-object v2, Leu/darken/rxshell/root/SuBinary$Type;->CHAINSDD_SUPERUSER:Leu/darken/rxshell/root/SuBinary$Type;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 134
    const-string v1, "^(3\\.0)-(beta2)$"

    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    sget-object v2, Leu/darken/rxshell/root/SuBinary$Type;->CHAINSDD_SUPERUSER:Leu/darken/rxshell/root/SuBinary$Type;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 135
    const-string v1, "^(3\\.1\\.1)(l?)$"

    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    sget-object v2, Leu/darken/rxshell/root/SuBinary$Type;->CHAINSDD_SUPERUSER:Leu/darken/rxshell/root/SuBinary$Type;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 136
    const-string v1, "^(3\\.0\\.3\\.2)(l?)$"

    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    sget-object v2, Leu/darken/rxshell/root/SuBinary$Type;->CHAINSDD_SUPERUSER:Leu/darken/rxshell/root/SuBinary$Type;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 137
    const-string v1, "^(3\\.0\\.(?:[321]))(l?)$"

    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    sget-object v2, Leu/darken/rxshell/root/SuBinary$Type;->CHAINSDD_SUPERUSER:Leu/darken/rxshell/root/SuBinary$Type;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 138
    const-string v1, "^(2.3.(?:[12]))(-[abcdefgh]{1,8})$"

    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    sget-object v2, Leu/darken/rxshell/root/SuBinary$Type;->CHAINSDD_SUPERUSER:Leu/darken/rxshell/root/SuBinary$Type;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 140
    const-string v1, "^([0-9]*)\\W(com\\.mgyun\\..+?)$"

    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    sget-object v2, Leu/darken/rxshell/root/SuBinary$Type;->VROOT:Leu/darken/rxshell/root/SuBinary$Type;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 142
    const-string v1, "^(?:Venom\\WSuperUser)\\W(v[0-9]+)$"

    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    sget-object v2, Leu/darken/rxshell/root/SuBinary$Type;->VENOMSU:Leu/darken/rxshell/root/SuBinary$Type;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 144
    const-string v1, "^(?:360\\Wcn\\Wes)\\W?([0-9\\.]+)$"

    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    sget-object v2, Leu/darken/rxshell/root/SuBinary$Type;->QIHOO_360:Leu/darken/rxshell/root/SuBinary$Type;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 146
    const-string v1, "^([0-9]*)\\W(com\\.lbe\\.security\\.miui|com\\.miui\\.uac)$"

    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    sget-object v2, Leu/darken/rxshell/root/SuBinary$Type;->MIUI:Leu/darken/rxshell/root/SuBinary$Type;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 148
    const-string v1, "^([0-9]*)\\W(com\\.baidu\\.easyroot)$"

    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    sget-object v2, Leu/darken/rxshell/root/SuBinary$Type;->BAIDU_EASYROOT:Leu/darken/rxshell/root/SuBinary$Type;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 150
    const-string v1, "^([0-9]*)\\W(com\\.dianxinos\\.superuser)$"

    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    sget-object v2, Leu/darken/rxshell/root/SuBinary$Type;->DIANXINOSSUPERUSER:Leu/darken/rxshell/root/SuBinary$Type;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 152
    const-string v1, "^([0-9]*)\\W(com\\.baiyi_mobile\\.easyroot)$"

    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    sget-object v2, Leu/darken/rxshell/root/SuBinary$Type;->BAIYI_MOBILE_EASYROOT:Leu/darken/rxshell/root/SuBinary$Type;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 154
    const-string v1, "^([0-9]*)\\W(com\\.tencent\\.qrom\\.appmanager)$"

    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    sget-object v2, Leu/darken/rxshell/root/SuBinary$Type;->TENCENT_APPMANAGER:Leu/darken/rxshell/root/SuBinary$Type;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 156
    const-string v1, "^([0-9]*)\\W(me\\.phh\\.superuser.+?)$"

    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    sget-object v2, Leu/darken/rxshell/root/SuBinary$Type;->SE_SUPERUSER:Leu/darken/rxshell/root/SuBinary$Type;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 158
    const-string v1, "^(.+?):(?:MAGISKSU).*?$"

    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    sget-object v2, Leu/darken/rxshell/root/SuBinary$Type;->MAGISKSU:Leu/darken/rxshell/root/SuBinary$Type;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 160
    const-string v1, "^([0-9]*)\\W(com\\.genymotion\\.superuser)$"

    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    sget-object v2, Leu/darken/rxshell/root/SuBinary$Type;->GENYMOTION:Leu/darken/rxshell/root/SuBinary$Type;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 165
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private trySession(Leu/darken/rxshell/cmd/Cmd$Builder;)Leu/darken/rxshell/cmd/Cmd$Result;
    .locals 1

    .line 177
    iget-object v0, p0, Leu/darken/rxshell/root/SuBinary$Builder;->session:Leu/darken/rxshell/cmd/RxCmdShell$Session;

    if-eqz v0, :cond_0

    invoke-virtual {p1, v0}, Leu/darken/rxshell/cmd/Cmd$Builder;->execute(Leu/darken/rxshell/cmd/RxCmdShell$Session;)Leu/darken/rxshell/cmd/Cmd$Result;

    move-result-object p1

    return-object p1

    .line 178
    :cond_0
    invoke-static {}, Leu/darken/rxshell/cmd/RxCmdShell;->builder()Leu/darken/rxshell/cmd/RxCmdShell$Builder;

    move-result-object v0

    invoke-virtual {v0}, Leu/darken/rxshell/cmd/RxCmdShell$Builder;->build()Leu/darken/rxshell/cmd/RxCmdShell;

    move-result-object v0

    invoke-virtual {p1, v0}, Leu/darken/rxshell/cmd/Cmd$Builder;->execute(Leu/darken/rxshell/cmd/RxCmdShell;)Leu/darken/rxshell/cmd/Cmd$Result;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method public build()Lio/reactivex/Single;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/reactivex/Single<",
            "Leu/darken/rxshell/root/SuBinary;",
            ">;"
        }
    .end annotation

    .line 182
    new-instance v0, Leu/darken/rxshell/root/SuBinary$Builder$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Leu/darken/rxshell/root/SuBinary$Builder$$ExternalSyntheticLambda0;-><init>(Leu/darken/rxshell/root/SuBinary$Builder;)V

    invoke-static {v0}, Lio/reactivex/Single;->create(Lio/reactivex/SingleOnSubscribe;)Lio/reactivex/Single;

    move-result-object v0

    return-object v0
.end method

.method synthetic lambda$build$0$eu-darken-rxshell-root-SuBinary$Builder(Lio/reactivex/SingleEmitter;)V
    .locals 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 183
    sget-object v0, Leu/darken/rxshell/root/SuBinary$Type;->NONE:Leu/darken/rxshell/root/SuBinary$Type;

    .line 187
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x1

    .line 189
    new-array v2, v1, [Ljava/lang/String;

    const-string v3, "su --version"

    const/4 v4, 0x0

    aput-object v3, v2, v4

    invoke-static {v2}, Leu/darken/rxshell/cmd/Cmd;->builder([Ljava/lang/String;)Leu/darken/rxshell/cmd/Cmd$Builder;

    move-result-object v2

    invoke-direct {p0, v2}, Leu/darken/rxshell/root/SuBinary$Builder;->trySession(Leu/darken/rxshell/cmd/Cmd$Builder;)Leu/darken/rxshell/cmd/Cmd$Result;

    move-result-object v2

    .line 190
    invoke-virtual {v2}, Leu/darken/rxshell/cmd/Cmd$Result;->getExitCode()I

    move-result v3

    const/4 v5, 0x2

    if-eqz v3, :cond_0

    invoke-virtual {v2}, Leu/darken/rxshell/cmd/Cmd$Result;->getExitCode()I

    move-result v3

    const/4 v7, -0x1

    if-eq v3, v7, :cond_0

    const/4 v2, 0x4

    .line 191
    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "su --V"

    aput-object v3, v2, v4

    const-string v3, "su -version"

    aput-object v3, v2, v1

    const-string v3, "su -v"

    aput-object v3, v2, v5

    const/4 v3, 0x3

    const-string v7, "su -V"

    aput-object v7, v2, v3

    invoke-static {v2}, Leu/darken/rxshell/cmd/Cmd;->builder([Ljava/lang/String;)Leu/darken/rxshell/cmd/Cmd$Builder;

    move-result-object v2

    const-wide/16 v7, 0x1388

    invoke-virtual {v2, v7, v8}, Leu/darken/rxshell/cmd/Cmd$Builder;->timeout(J)Leu/darken/rxshell/cmd/Cmd$Builder;

    move-result-object v2

    iget-object v3, p0, Leu/darken/rxshell/root/SuBinary$Builder;->session:Leu/darken/rxshell/cmd/RxCmdShell$Session;

    invoke-virtual {v2, v3}, Leu/darken/rxshell/cmd/Cmd$Builder;->execute(Leu/darken/rxshell/cmd/RxCmdShell$Session;)Leu/darken/rxshell/cmd/Cmd$Result;

    move-result-object v2

    .line 194
    :cond_0
    invoke-virtual {v2}, Leu/darken/rxshell/cmd/Cmd$Result;->getOutput()Ljava/util/List;

    move-result-object v3

    invoke-interface {v6, v3}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 197
    invoke-virtual {v2}, Leu/darken/rxshell/cmd/Cmd$Result;->getOutput()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-gtz v3, :cond_1

    invoke-virtual {v2}, Leu/darken/rxshell/cmd/Cmd$Result;->getExitCode()I

    move-result v3

    if-nez v3, :cond_2

    .line 198
    :cond_1
    sget-object v0, Leu/darken/rxshell/root/SuBinary$Type;->UNKNOWN:Leu/darken/rxshell/root/SuBinary$Type;

    .line 202
    :cond_2
    invoke-virtual {v2}, Leu/darken/rxshell/cmd/Cmd$Result;->merge()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v3, 0x0

    move v8, v4

    move v7, v5

    move-object v4, v3

    move-object v5, v4

    :cond_3
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_6

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    .line 203
    sget-object v10, Leu/darken/rxshell/root/SuBinary$Builder;->PATTERNMAP:Ljava/util/Map;

    invoke-interface {v10}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v10

    invoke-interface {v10}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :cond_4
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_3

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/util/Map$Entry;

    .line 204
    invoke-interface {v11}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/regex/Pattern;

    invoke-virtual {v12, v9}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v12

    .line 205
    invoke-virtual {v12}, Ljava/util/regex/Matcher;->matches()Z

    move-result v13

    if-eqz v13, :cond_4

    .line 206
    invoke-interface {v11}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Leu/darken/rxshell/root/SuBinary$Type;

    .line 207
    invoke-virtual {v12}, Ljava/util/regex/Matcher;->groupCount()I

    move-result v9

    if-ne v9, v1, :cond_5

    .line 208
    invoke-virtual {v12, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    goto :goto_0

    .line 209
    :cond_5
    invoke-virtual {v12}, Ljava/util/regex/Matcher;->groupCount()I

    move-result v9

    if-ne v9, v7, :cond_3

    .line 210
    invoke-virtual {v12, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    .line 211
    invoke-virtual {v12, v7}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v5

    goto :goto_0

    .line 219
    :cond_6
    sget-object v2, Leu/darken/rxshell/root/SuBinary$Type;->NONE:Leu/darken/rxshell/root/SuBinary$Type;

    if-eq v0, v2, :cond_8

    .line 220
    new-array v2, v1, [Ljava/lang/String;

    const-string v7, "command -v su"

    aput-object v7, v2, v8

    invoke-static {v2}, Leu/darken/rxshell/cmd/Cmd;->builder([Ljava/lang/String;)Leu/darken/rxshell/cmd/Cmd$Builder;

    move-result-object v2

    invoke-direct {p0, v2}, Leu/darken/rxshell/root/SuBinary$Builder;->trySession(Leu/darken/rxshell/cmd/Cmd$Builder;)Leu/darken/rxshell/cmd/Cmd$Result;

    move-result-object v2

    .line 221
    invoke-virtual {v2}, Leu/darken/rxshell/cmd/Cmd$Result;->getExitCode()I

    move-result v7

    if-nez v7, :cond_8

    .line 222
    invoke-virtual {v2}, Leu/darken/rxshell/cmd/Cmd$Result;->getOutput()Ljava/util/List;

    move-result-object v7

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v7

    if-ne v7, v1, :cond_7

    .line 223
    invoke-virtual {v2}, Leu/darken/rxshell/cmd/Cmd$Result;->getOutput()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    move-object v3, v1

    check-cast v3, Ljava/lang/String;

    goto :goto_1

    .line 225
    :cond_7
    const-string v1, "RXS:Root:SuBinary"

    invoke-static {v1}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object v1

    invoke-virtual {v2}, Leu/darken/rxshell/cmd/Cmd$Result;->getOutput()Ljava/util/List;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v7, "Unexpected su binary path: %s"

    invoke-virtual {v1, v7, v2}, Ltimber/log/Timber$Tree;->w(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 230
    :cond_8
    :goto_1
    new-instance v1, Leu/darken/rxshell/root/SuBinary;

    move-object v2, v0

    invoke-direct/range {v1 .. v6}, Leu/darken/rxshell/root/SuBinary;-><init>(Leu/darken/rxshell/root/SuBinary$Type;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    invoke-interface {p1, v1}, Lio/reactivex/SingleEmitter;->onSuccess(Ljava/lang/Object;)V

    return-void
.end method

.method public session(Leu/darken/rxshell/cmd/RxCmdShell$Session;)Leu/darken/rxshell/root/SuBinary$Builder;
    .locals 0

    .line 172
    iput-object p1, p0, Leu/darken/rxshell/root/SuBinary$Builder;->session:Leu/darken/rxshell/cmd/RxCmdShell$Session;

    return-object p0
.end method
