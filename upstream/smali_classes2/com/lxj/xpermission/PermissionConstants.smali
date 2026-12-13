.class public final Lcom/lxj/xpermission/PermissionConstants;
.super Ljava/lang/Object;
.source "PermissionConstants.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/lxj/xpermission/PermissionConstants$Permission;
    }
.end annotation


# static fields
.field public static final CALENDAR:Ljava/lang/String; = "android.permission-group.CALENDAR"

.field public static final CAMERA:Ljava/lang/String; = "android.permission-group.CAMERA"

.field public static final CONTACTS:Ljava/lang/String; = "android.permission-group.CONTACTS"

.field private static final GROUP_CALENDAR:[Ljava/lang/String;

.field private static final GROUP_CAMERA:[Ljava/lang/String;

.field private static final GROUP_CONTACTS:[Ljava/lang/String;

.field private static final GROUP_LOCATION:[Ljava/lang/String;

.field private static final GROUP_MICROPHONE:[Ljava/lang/String;

.field private static final GROUP_PHONE:[Ljava/lang/String;

.field private static final GROUP_PHONE_BELOW_O:[Ljava/lang/String;

.field private static final GROUP_SENSORS:[Ljava/lang/String;

.field private static final GROUP_SMS:[Ljava/lang/String;

.field private static final GROUP_STORAGE:[Ljava/lang/String;

.field public static final LOCATION:Ljava/lang/String; = "android.permission-group.LOCATION"

.field public static final MICROPHONE:Ljava/lang/String; = "android.permission-group.MICROPHONE"

.field public static final PHONE:Ljava/lang/String; = "android.permission-group.PHONE"

.field public static final SENSORS:Ljava/lang/String; = "android.permission-group.SENSORS"

.field public static final SMS:Ljava/lang/String; = "android.permission-group.SMS"

.field public static final STORAGE:Ljava/lang/String; = "android.permission-group.STORAGE"


# direct methods
.method static constructor <clinit>()V
    .locals 19

    const/4 v0, 0x2

    .line 30
    new-array v1, v0, [Ljava/lang/String;

    const-string v2, "android.permission.READ_CALENDAR"

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string v2, "android.permission.WRITE_CALENDAR"

    const/4 v4, 0x1

    aput-object v2, v1, v4

    sput-object v1, Lcom/lxj/xpermission/PermissionConstants;->GROUP_CALENDAR:[Ljava/lang/String;

    .line 33
    new-array v1, v4, [Ljava/lang/String;

    const-string v2, "android.permission.CAMERA"

    aput-object v2, v1, v3

    sput-object v1, Lcom/lxj/xpermission/PermissionConstants;->GROUP_CAMERA:[Ljava/lang/String;

    const/4 v1, 0x3

    .line 36
    new-array v2, v1, [Ljava/lang/String;

    const-string v5, "android.permission.READ_CONTACTS"

    aput-object v5, v2, v3

    const-string v5, "android.permission.WRITE_CONTACTS"

    aput-object v5, v2, v4

    const-string v5, "android.permission.GET_ACCOUNTS"

    aput-object v5, v2, v0

    sput-object v2, Lcom/lxj/xpermission/PermissionConstants;->GROUP_CONTACTS:[Ljava/lang/String;

    .line 39
    new-array v2, v0, [Ljava/lang/String;

    const-string v5, "android.permission.ACCESS_FINE_LOCATION"

    aput-object v5, v2, v3

    const-string v5, "android.permission.ACCESS_COARSE_LOCATION"

    aput-object v5, v2, v4

    sput-object v2, Lcom/lxj/xpermission/PermissionConstants;->GROUP_LOCATION:[Ljava/lang/String;

    .line 42
    new-array v2, v4, [Ljava/lang/String;

    const-string v5, "android.permission.RECORD_AUDIO"

    aput-object v5, v2, v3

    sput-object v2, Lcom/lxj/xpermission/PermissionConstants;->GROUP_MICROPHONE:[Ljava/lang/String;

    const/16 v2, 0x9

    .line 45
    new-array v2, v2, [Ljava/lang/String;

    const-string v5, "android.permission.READ_PHONE_STATE"

    aput-object v5, v2, v3

    const-string v6, "android.permission.READ_PHONE_NUMBERS"

    aput-object v6, v2, v4

    const-string v7, "android.permission.CALL_PHONE"

    aput-object v7, v2, v0

    const-string v8, "android.permission.READ_CALL_LOG"

    aput-object v8, v2, v1

    const/4 v9, 0x4

    const-string v10, "android.permission.WRITE_CALL_LOG"

    aput-object v10, v2, v9

    const/4 v11, 0x5

    const-string v12, "com.android.voicemail.permission.ADD_VOICEMAIL"

    aput-object v12, v2, v11

    const/4 v13, 0x6

    const-string v14, "android.permission.USE_SIP"

    aput-object v14, v2, v13

    const/4 v15, 0x7

    const-string v16, "android.permission.PROCESS_OUTGOING_CALLS"

    aput-object v16, v2, v15

    const-string v17, "android.permission.ANSWER_PHONE_CALLS"

    move/from16 v18, v1

    const/16 v1, 0x8

    aput-object v17, v2, v1

    sput-object v2, Lcom/lxj/xpermission/PermissionConstants;->GROUP_PHONE:[Ljava/lang/String;

    .line 50
    new-array v1, v1, [Ljava/lang/String;

    aput-object v5, v1, v3

    aput-object v6, v1, v4

    aput-object v7, v1, v0

    aput-object v8, v1, v18

    aput-object v10, v1, v9

    aput-object v12, v1, v11

    aput-object v14, v1, v13

    aput-object v16, v1, v15

    sput-object v1, Lcom/lxj/xpermission/PermissionConstants;->GROUP_PHONE_BELOW_O:[Ljava/lang/String;

    .line 55
    new-array v1, v4, [Ljava/lang/String;

    const-string v2, "android.permission.BODY_SENSORS"

    aput-object v2, v1, v3

    sput-object v1, Lcom/lxj/xpermission/PermissionConstants;->GROUP_SENSORS:[Ljava/lang/String;

    .line 58
    new-array v1, v11, [Ljava/lang/String;

    const-string v2, "android.permission.SEND_SMS"

    aput-object v2, v1, v3

    const-string v2, "android.permission.RECEIVE_SMS"

    aput-object v2, v1, v4

    const-string v2, "android.permission.READ_SMS"

    aput-object v2, v1, v0

    const-string v2, "android.permission.RECEIVE_WAP_PUSH"

    aput-object v2, v1, v18

    const-string v2, "android.permission.RECEIVE_MMS"

    aput-object v2, v1, v9

    sput-object v1, Lcom/lxj/xpermission/PermissionConstants;->GROUP_SMS:[Ljava/lang/String;

    .line 62
    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "android.permission.READ_EXTERNAL_STORAGE"

    aput-object v1, v0, v3

    const-string v1, "android.permission.WRITE_EXTERNAL_STORAGE"

    aput-object v1, v0, v4

    sput-object v0, Lcom/lxj/xpermission/PermissionConstants;->GROUP_STORAGE:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getPermissions(Ljava/lang/String;)[Ljava/lang/String;
    .locals 4

    .line 72
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, -0x1

    sparse-switch v0, :sswitch_data_0

    goto/16 :goto_0

    :sswitch_0
    const-string v0, "android.permission-group.SMS"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_0

    :cond_0
    const/16 v3, 0x8

    goto/16 :goto_0

    :sswitch_1
    const-string v0, "android.permission-group.MICROPHONE"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v3, 0x7

    goto :goto_0

    :sswitch_2
    const-string v0, "android.permission-group.STORAGE"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    goto :goto_0

    :cond_2
    const/4 v3, 0x6

    goto :goto_0

    :sswitch_3
    const-string v0, "android.permission-group.LOCATION"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    goto :goto_0

    :cond_3
    const/4 v3, 0x5

    goto :goto_0

    :sswitch_4
    const-string v0, "android.permission-group.SENSORS"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    goto :goto_0

    :cond_4
    const/4 v3, 0x4

    goto :goto_0

    :sswitch_5
    const-string v0, "android.permission-group.CAMERA"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    goto :goto_0

    :cond_5
    const/4 v3, 0x3

    goto :goto_0

    :sswitch_6
    const-string v0, "android.permission-group.CALENDAR"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6

    goto :goto_0

    :cond_6
    const/4 v3, 0x2

    goto :goto_0

    :sswitch_7
    const-string v0, "android.permission-group.PHONE"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    goto :goto_0

    :cond_7
    move v3, v1

    goto :goto_0

    :sswitch_8
    const-string v0, "android.permission-group.CONTACTS"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8

    goto :goto_0

    :cond_8
    move v3, v2

    :goto_0
    packed-switch v3, :pswitch_data_0

    .line 96
    new-array v0, v1, [Ljava/lang/String;

    aput-object p0, v0, v2

    return-object v0

    .line 92
    :pswitch_0
    sget-object p0, Lcom/lxj/xpermission/PermissionConstants;->GROUP_SMS:[Ljava/lang/String;

    return-object p0

    .line 82
    :pswitch_1
    sget-object p0, Lcom/lxj/xpermission/PermissionConstants;->GROUP_MICROPHONE:[Ljava/lang/String;

    return-object p0

    .line 94
    :pswitch_2
    sget-object p0, Lcom/lxj/xpermission/PermissionConstants;->GROUP_STORAGE:[Ljava/lang/String;

    return-object p0

    .line 80
    :pswitch_3
    sget-object p0, Lcom/lxj/xpermission/PermissionConstants;->GROUP_LOCATION:[Ljava/lang/String;

    return-object p0

    .line 90
    :pswitch_4
    sget-object p0, Lcom/lxj/xpermission/PermissionConstants;->GROUP_SENSORS:[Ljava/lang/String;

    return-object p0

    .line 76
    :pswitch_5
    sget-object p0, Lcom/lxj/xpermission/PermissionConstants;->GROUP_CAMERA:[Ljava/lang/String;

    return-object p0

    .line 74
    :pswitch_6
    sget-object p0, Lcom/lxj/xpermission/PermissionConstants;->GROUP_CALENDAR:[Ljava/lang/String;

    return-object p0

    .line 84
    :pswitch_7
    sget p0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x1a

    if-ge p0, v0, :cond_9

    .line 85
    sget-object p0, Lcom/lxj/xpermission/PermissionConstants;->GROUP_PHONE_BELOW_O:[Ljava/lang/String;

    return-object p0

    .line 87
    :cond_9
    sget-object p0, Lcom/lxj/xpermission/PermissionConstants;->GROUP_PHONE:[Ljava/lang/String;

    return-object p0

    .line 78
    :pswitch_8
    sget-object p0, Lcom/lxj/xpermission/PermissionConstants;->GROUP_CONTACTS:[Ljava/lang/String;

    return-object p0

    :sswitch_data_0
    .sparse-switch
        -0x61be3c1f -> :sswitch_8
        -0x540bd380 -> :sswitch_7
        -0x4a8ca134 -> :sswitch_6
        -0x440149cd -> :sswitch_5
        0x1923928b -> :sswitch_4
        0x31640343 -> :sswitch_3
        0x32c9b10d -> :sswitch_2
        0x5e404d38 -> :sswitch_1
        0x6b004ceb -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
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
