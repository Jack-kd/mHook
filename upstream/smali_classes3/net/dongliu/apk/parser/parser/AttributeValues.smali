.class public Lnet/dongliu/apk/parser/parser/AttributeValues;
.super Ljava/lang/Object;
.source "AttributeValues.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getConfigChanges(I)Ljava/lang/String;
    .locals 2

    .line 75
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    and-int/lit16 v1, p0, 0x1000

    if-eqz v1, :cond_0

    .line 77
    const-string p0, "density"

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    :cond_0
    const/high16 v1, 0x40000000    # 2.0f

    and-int/2addr v1, p0

    if-eqz v1, :cond_1

    .line 79
    const-string p0, "fontScale"

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    :cond_1
    and-int/lit8 v1, p0, 0x10

    if-eqz v1, :cond_2

    .line 81
    const-string p0, "keyboard"

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    :cond_2
    and-int/lit8 v1, p0, 0x20

    if-eqz v1, :cond_3

    .line 83
    const-string p0, "keyboardHidden"

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    :cond_3
    and-int/lit16 v1, p0, 0x2000

    if-eqz v1, :cond_4

    .line 85
    const-string p0, "direction"

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    :cond_4
    and-int/lit8 v1, p0, 0x4

    if-eqz v1, :cond_5

    .line 87
    const-string p0, "locale"

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_5
    and-int/lit8 v1, p0, 0x1

    if-eqz v1, :cond_6

    .line 89
    const-string p0, "mcc"

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_6
    and-int/lit8 v1, p0, 0x2

    if-eqz v1, :cond_7

    .line 91
    const-string p0, "mnc"

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_7
    and-int/lit8 v1, p0, 0x40

    if-eqz v1, :cond_8

    .line 93
    const-string p0, "navigation"

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_8
    and-int/lit16 v1, p0, 0x80

    if-eqz v1, :cond_9

    .line 95
    const-string p0, "orientation"

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_9
    and-int/lit16 v1, p0, 0x100

    if-eqz v1, :cond_a

    .line 97
    const-string p0, "screenLayout"

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_a
    and-int/lit16 v1, p0, 0x400

    if-eqz v1, :cond_b

    .line 99
    const-string p0, "screenSize"

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_b
    and-int/lit16 v1, p0, 0x800

    if-eqz v1, :cond_c

    .line 101
    const-string p0, "smallestScreenSize"

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_c
    and-int/lit8 v1, p0, 0x8

    if-eqz v1, :cond_d

    .line 103
    const-string p0, "touchscreen"

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_d
    and-int/lit16 p0, p0, 0x200

    if-eqz p0, :cond_e

    .line 105
    const-string p0, "uiMode"

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 107
    :cond_e
    :goto_0
    const-string p0, "|"

    invoke-static {v0, p0}, Lnet/dongliu/apk/parser/utils/Strings;->join(Ljava/lang/Iterable;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getInstallLocation(I)Ljava/lang/String;
    .locals 2

    if-eqz p0, :cond_2

    const/4 v0, 0x1

    if-eq p0, v0, :cond_1

    const/4 v0, 0x2

    if-eq p0, v0, :cond_0

    .line 202
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "installLocation:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 200
    :cond_0
    const-string p0, "preferExternal"

    return-object p0

    .line 198
    :cond_1
    const-string p0, "internalOnly"

    return-object p0

    .line 196
    :cond_2
    const-string p0, "auto"

    return-object p0
.end method

.method public static getLaunchMode(I)Ljava/lang/String;
    .locals 2

    if-eqz p0, :cond_3

    const/4 v0, 0x1

    if-eq p0, v0, :cond_2

    const/4 v0, 0x2

    if-eq p0, v0, :cond_1

    const/4 v0, 0x3

    if-eq p0, v0, :cond_0

    .line 69
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "LaunchMode:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 67
    :cond_0
    const-string p0, "singleInstance"

    return-object p0

    .line 65
    :cond_1
    const-string p0, "singleTask"

    return-object p0

    .line 63
    :cond_2
    const-string p0, "singleTop"

    return-object p0

    .line 61
    :cond_3
    const-string p0, "standard"

    return-object p0
.end method

.method public static getProtectionLevel(I)Ljava/lang/String;
    .locals 3

    .line 159
    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    and-int/lit8 v2, p0, 0x10

    if-eqz v2, :cond_0

    xor-int/lit8 p0, p0, 0x10

    .line 162
    const-string v2, "system"

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    and-int/lit8 v2, p0, 0x20

    if-eqz v2, :cond_1

    xor-int/lit8 p0, p0, 0x20

    .line 166
    const-string v2, "development"

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    if-eqz p0, :cond_5

    const/4 v2, 0x1

    if-eq p0, v2, :cond_4

    const/4 v2, 0x2

    if-eq p0, v2, :cond_3

    if-eq p0, v1, :cond_2

    .line 182
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "ProtectionLevel:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 179
    :cond_2
    const-string p0, "signatureOrSystem"

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 176
    :cond_3
    const-string p0, "signature"

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 173
    :cond_4
    const-string p0, "dangerous"

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 170
    :cond_5
    const-string p0, "normal"

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 184
    :goto_0
    const-string p0, "|"

    invoke-static {v0, p0}, Lnet/dongliu/apk/parser/utils/Strings;->join(Ljava/lang/Iterable;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getScreenOrientation(I)Ljava/lang/String;
    .locals 2

    packed-switch p0, :pswitch_data_0

    .line 54
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ScreenOrientation:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 30
    :pswitch_0
    const-string p0, "locked"

    return-object p0

    .line 26
    :pswitch_1
    const-string p0, "fullUser"

    return-object p0

    .line 52
    :pswitch_2
    const-string p0, "userPortrait"

    return-object p0

    .line 50
    :pswitch_3
    const-string p0, "userLandscape"

    return-object p0

    .line 24
    :pswitch_4
    const-string p0, "fullSensor"

    return-object p0

    .line 38
    :pswitch_5
    const-string p0, "reversePortrait"

    return-object p0

    .line 36
    :pswitch_6
    const-string p0, "reverseLandscape"

    return-object p0

    .line 44
    :pswitch_7
    const-string p0, "sensorPortrait"

    return-object p0

    .line 42
    :pswitch_8
    const-string p0, "sensorLandscape"

    return-object p0

    .line 32
    :pswitch_9
    const-string p0, "nosensor"

    return-object p0

    .line 40
    :pswitch_a
    const-string p0, "sensor"

    return-object p0

    .line 22
    :pswitch_b
    const-string p0, "behind"

    return-object p0

    .line 48
    :pswitch_c
    const-string p0, "user"

    return-object p0

    .line 34
    :pswitch_d
    const-string p0, "portrait"

    return-object p0

    .line 28
    :pswitch_e
    const-string p0, "landscape"

    return-object p0

    .line 46
    :pswitch_f
    const-string p0, "unspecified"

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch -0x1
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static getWindowSoftInputMode(I)Ljava/lang/String;
    .locals 5

    and-int/lit16 v0, p0, 0xf0

    and-int/lit8 p0, p0, 0xf

    .line 113
    new-instance v1, Ljava/util/ArrayList;

    const/4 v2, 0x2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    if-eqz v0, :cond_3

    const/16 v3, 0x10

    if-eq v0, v3, :cond_2

    const/16 v3, 0x20

    if-eq v0, v3, :cond_1

    const/16 v3, 0x30

    if-eq v0, v3, :cond_0

    .line 128
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "WindowInputModeAdjust:"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 116
    :cond_0
    const-string v0, "adjustNothing"

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 119
    :cond_1
    const-string v0, "adjustPan"

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 122
    :cond_2
    const-string v0, "adjustResize"

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_3
    :goto_0
    if-eqz p0, :cond_9

    const/4 v0, 0x1

    if-eq p0, v0, :cond_8

    if-eq p0, v2, :cond_7

    const/4 v0, 0x3

    if-eq p0, v0, :cond_6

    const/4 v0, 0x4

    if-eq p0, v0, :cond_5

    const/4 v0, 0x5

    if-eq p0, v0, :cond_4

    .line 150
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "WindowInputModeState:"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-interface {v1, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 135
    :cond_4
    const-string p0, "stateAlwaysVisible"

    invoke-interface {v1, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 144
    :cond_5
    const-string p0, "stateVisible"

    invoke-interface {v1, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 132
    :cond_6
    const-string p0, "stateAlwaysHidden"

    invoke-interface {v1, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 138
    :cond_7
    const-string p0, "stateHidden"

    invoke-interface {v1, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 141
    :cond_8
    const-string p0, "stateUnchanged"

    invoke-interface {v1, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 152
    :cond_9
    :goto_1
    const-string p0, "|"

    invoke-static {v1, p0}, Lnet/dongliu/apk/parser/utils/Strings;->join(Ljava/lang/Iterable;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
