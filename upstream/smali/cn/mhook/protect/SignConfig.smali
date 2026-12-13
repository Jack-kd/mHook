.class public Lcn/mhook/protect/SignConfig;
.super Ljava/lang/Object;
.source "SignConfig.java"


# static fields
.field public static final MODE_BUILTIN:I = 0x0

.field public static final MODE_KEYCERT:I = 0x2

.field public static final MODE_KEYSTORE:I = 0x1


# instance fields
.field public alias:Ljava/lang/String;

.field public certPath:Ljava/lang/String;

.field public keyPass:Ljava/lang/String;

.field public keyPk8Path:Ljava/lang/String;

.field public keystorePath:Ljava/lang/String;

.field public mode:I

.field public storePass:Ljava/lang/String;

.field public v1:Z

.field public v2:Z

.field public v3:Z

.field public v4:Z

.field public zipalign:Z


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 19
    iput v0, p0, Lcn/mhook/protect/SignConfig;->mode:I

    .line 22
    const-string v1, ""

    iput-object v1, p0, Lcn/mhook/protect/SignConfig;->keystorePath:Ljava/lang/String;

    .line 23
    iput-object v1, p0, Lcn/mhook/protect/SignConfig;->alias:Ljava/lang/String;

    .line 24
    iput-object v1, p0, Lcn/mhook/protect/SignConfig;->storePass:Ljava/lang/String;

    .line 25
    iput-object v1, p0, Lcn/mhook/protect/SignConfig;->keyPass:Ljava/lang/String;

    .line 28
    iput-object v1, p0, Lcn/mhook/protect/SignConfig;->keyPk8Path:Ljava/lang/String;

    .line 29
    iput-object v1, p0, Lcn/mhook/protect/SignConfig;->certPath:Ljava/lang/String;

    const/4 v1, 0x1

    .line 32
    iput-boolean v1, p0, Lcn/mhook/protect/SignConfig;->v1:Z

    iput-boolean v1, p0, Lcn/mhook/protect/SignConfig;->v2:Z

    iput-boolean v1, p0, Lcn/mhook/protect/SignConfig;->v3:Z

    iput-boolean v0, p0, Lcn/mhook/protect/SignConfig;->v4:Z

    iput-boolean v1, p0, Lcn/mhook/protect/SignConfig;->zipalign:Z

    return-void
.end method


# virtual methods
.method public buildKey(Ljava/io/File;Ljava/io/File;)Lbin/mt/apksign/key/SignatureKey;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 36
    iget v0, p0, Lcn/mhook/protect/SignConfig;->mode:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    .line 37
    iget-object p1, p0, Lcn/mhook/protect/SignConfig;->keyPass:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcn/mhook/protect/SignConfig;->storePass:Ljava/lang/String;

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lcn/mhook/protect/SignConfig;->keyPass:Ljava/lang/String;

    .line 38
    :goto_0
    new-instance p2, Lbin/mt/apksign/key/JksSignatureKey;

    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcn/mhook/protect/SignConfig;->keystorePath:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcn/mhook/protect/SignConfig;->storePass:Ljava/lang/String;

    iget-object v2, p0, Lcn/mhook/protect/SignConfig;->alias:Ljava/lang/String;

    invoke-direct {p2, v0, v1, v2, p1}, Lbin/mt/apksign/key/JksSignatureKey;-><init>(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object p2

    :cond_1
    const/4 v1, 0x2

    if-ne v0, v1, :cond_2

    .line 41
    new-instance p1, Lcn/mhook/npatch/DerSignatureKey;

    new-instance p2, Ljava/io/File;

    iget-object v0, p0, Lcn/mhook/protect/SignConfig;->certPath:Ljava/lang/String;

    invoke-direct {p2, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcn/mhook/protect/SignConfig;->keyPk8Path:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {p1, p2, v0}, Lcn/mhook/npatch/DerSignatureKey;-><init>(Ljava/io/File;Ljava/io/File;)V

    return-object p1

    .line 43
    :cond_2
    new-instance v0, Lcn/mhook/npatch/DerSignatureKey;

    invoke-direct {v0, p1, p2}, Lcn/mhook/npatch/DerSignatureKey;-><init>(Ljava/io/File;Ljava/io/File;)V

    return-object v0
.end method

.method public validate()Ljava/lang/String;
    .locals 2

    .line 48
    iget v0, p0, Lcn/mhook/protect/SignConfig;->mode:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_2

    .line 49
    iget-object v0, p0, Lcn/mhook/protect/SignConfig;->keystorePath:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string/jumbo v0, "\u8bf7\u9009\u62e9 Keystore \u6587\u4ef6"

    return-object v0

    .line 50
    :cond_0
    iget-object v0, p0, Lcn/mhook/protect/SignConfig;->alias:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    const-string/jumbo v0, "\u8bf7\u586b\u5199\u7b7e\u540d\u522b\u540d"

    return-object v0

    .line 51
    :cond_1
    iget-object v0, p0, Lcn/mhook/protect/SignConfig;->storePass:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_4

    const-string/jumbo v0, "\u8bf7\u586b\u5199\u5e93\u53e3\u4ee4"

    return-object v0

    :cond_2
    const/4 v1, 0x2

    if-ne v0, v1, :cond_4

    .line 53
    iget-object v0, p0, Lcn/mhook/protect/SignConfig;->keyPk8Path:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3

    iget-object v0, p0, Lcn/mhook/protect/SignConfig;->certPath:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_4

    :cond_3
    const-string/jumbo v0, "\u8bf7\u9009\u62e9 key.pk8 \u4e0e\u8bc1\u4e66"

    return-object v0

    :cond_4
    const/4 v0, 0x0

    return-object v0
.end method
