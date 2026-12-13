.class public Lcn/mhook/mhook/contentprovider/DBHelper;
.super Landroid/database/sqlite/SQLiteOpenHelper;
.source "DBHelper.java"


# static fields
.field private static final DB_NAME:Ljava/lang/String; = "mhook.db"

.field private static final DB_VERSION:I = 0x1

.field private static final ID:Ljava/lang/String; = "_id"

.field private static final TABLE_NAME:Ljava/lang/String; = "printLog"

.field private static final TABLE_NAME2:Ljava/lang/String; = "jsonCfg"

.field private static final TABLE_NAME3:Ljava/lang/String; = "appCfg"

.field private static final msg:Ljava/lang/String; = "msg"

.field private static final time:Ljava/lang/String; = "time"


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 3

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 17
    const-string v2, "mhook.db"

    invoke-direct {p0, p1, v2, v0, v1}, Landroid/database/sqlite/SQLiteOpenHelper;-><init>(Landroid/content/Context;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;I)V

    return-void
.end method


# virtual methods
.method public onCreate(Landroid/database/sqlite/SQLiteDatabase;)V
    .locals 1

    .line 22
    const-string v0, "CREATE TABLE printLog(_id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,msg CHAR(10),time CHAR(10))"

    .line 26
    invoke-virtual {p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 27
    const-string v0, "CREATE TABLE jsonCfg(_id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,pkg CHAR(10),config CHAR(10),enable CHAR(10),canUse CHAR(10),keyStr CHAR(10),useSdcard CHAR(10))"

    .line 29
    invoke-virtual {p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 30
    const-string v0, "CREATE TABLE appCfg(_id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,pkg CHAR(10),config CHAR(10))"

    .line 32
    invoke-virtual {p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    return-void
.end method

.method public onUpgrade(Landroid/database/sqlite/SQLiteDatabase;II)V
    .locals 0

    return-void
.end method
