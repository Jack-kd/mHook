.class synthetic Lcom/lxj/xpopup/util/XPopupUtils$3;
.super Ljava/lang/Object;
.source "XPopupUtils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lxj/xpopup/util/XPopupUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$com$lxj$xpopup$enums$ImageType:[I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 410
    invoke-static {}, Lcom/lxj/xpopup/enums/ImageType;->values()[Lcom/lxj/xpopup/enums/ImageType;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/lxj/xpopup/util/XPopupUtils$3;->$SwitchMap$com$lxj$xpopup$enums$ImageType:[I

    :try_start_0
    sget-object v1, Lcom/lxj/xpopup/enums/ImageType;->GIF:Lcom/lxj/xpopup/enums/ImageType;

    invoke-virtual {v1}, Lcom/lxj/xpopup/enums/ImageType;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :try_start_1
    sget-object v0, Lcom/lxj/xpopup/util/XPopupUtils$3;->$SwitchMap$com$lxj$xpopup$enums$ImageType:[I

    sget-object v1, Lcom/lxj/xpopup/enums/ImageType;->PNG:Lcom/lxj/xpopup/enums/ImageType;

    invoke-virtual {v1}, Lcom/lxj/xpopup/enums/ImageType;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    :try_start_2
    sget-object v0, Lcom/lxj/xpopup/util/XPopupUtils$3;->$SwitchMap$com$lxj$xpopup$enums$ImageType:[I

    sget-object v1, Lcom/lxj/xpopup/enums/ImageType;->PNG_A:Lcom/lxj/xpopup/enums/ImageType;

    invoke-virtual {v1}, Lcom/lxj/xpopup/enums/ImageType;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_2
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2 .. :try_end_2} :catch_2

    :catch_2
    :try_start_3
    sget-object v0, Lcom/lxj/xpopup/util/XPopupUtils$3;->$SwitchMap$com$lxj$xpopup$enums$ImageType:[I

    sget-object v1, Lcom/lxj/xpopup/enums/ImageType;->WEBP:Lcom/lxj/xpopup/enums/ImageType;

    invoke-virtual {v1}, Lcom/lxj/xpopup/enums/ImageType;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_3
    .catch Ljava/lang/NoSuchFieldError; {:try_start_3 .. :try_end_3} :catch_3

    :catch_3
    :try_start_4
    sget-object v0, Lcom/lxj/xpopup/util/XPopupUtils$3;->$SwitchMap$com$lxj$xpopup$enums$ImageType:[I

    sget-object v1, Lcom/lxj/xpopup/enums/ImageType;->WEBP_A:Lcom/lxj/xpopup/enums/ImageType;

    invoke-virtual {v1}, Lcom/lxj/xpopup/enums/ImageType;->ordinal()I

    move-result v1

    const/4 v2, 0x5

    aput v2, v0, v1
    :try_end_4
    .catch Ljava/lang/NoSuchFieldError; {:try_start_4 .. :try_end_4} :catch_4

    :catch_4
    :try_start_5
    sget-object v0, Lcom/lxj/xpopup/util/XPopupUtils$3;->$SwitchMap$com$lxj$xpopup$enums$ImageType:[I

    sget-object v1, Lcom/lxj/xpopup/enums/ImageType;->JPEG:Lcom/lxj/xpopup/enums/ImageType;

    invoke-virtual {v1}, Lcom/lxj/xpopup/enums/ImageType;->ordinal()I

    move-result v1

    const/4 v2, 0x6

    aput v2, v0, v1
    :try_end_5
    .catch Ljava/lang/NoSuchFieldError; {:try_start_5 .. :try_end_5} :catch_5

    :catch_5
    return-void
.end method
