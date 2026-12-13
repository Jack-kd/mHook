.class public Lcn/mhook/mhook/contentprovider/SuperContentProvider;
.super Landroid/content/ContentProvider;
.source "SuperContentProvider.java"


# static fields
.field private static final MAUTHORITIESNAME:Ljava/lang/String; = "mHookData"

.field private static final TABLE_NAME:Ljava/lang/String; = "printLog"

.field private static final TABLE_NAME2:Ljava/lang/String; = "jsonCfg"

.field private static final TABLE_NAME3:Ljava/lang/String; = "appCfg"

.field private static final appCfg:I = 0x3

.field private static final jsonCfg:I = 0x2

.field private static matcher:Landroid/content/UriMatcher; = null

.field private static final print:I = 0x1


# instance fields
.field private db:Landroid/database/sqlite/SQLiteDatabase;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 16
    new-instance v0, Landroid/content/UriMatcher;

    const/4 v1, -0x1

    invoke-direct {v0, v1}, Landroid/content/UriMatcher;-><init>(I)V

    sput-object v0, Lcn/mhook/mhook/contentprovider/SuperContentProvider;->matcher:Landroid/content/UriMatcher;

    .line 26
    const-string v1, "print"

    const/4 v2, 0x1

    const-string v3, "mHookData"

    invoke-virtual {v0, v3, v1, v2}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 27
    sget-object v0, Lcn/mhook/mhook/contentprovider/SuperContentProvider;->matcher:Landroid/content/UriMatcher;

    const-string v1, "jsonCfg"

    const/4 v2, 0x2

    invoke-virtual {v0, v3, v1, v2}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 28
    sget-object v0, Lcn/mhook/mhook/contentprovider/SuperContentProvider;->matcher:Landroid/content/UriMatcher;

    const-string v1, "appCfg"

    const/4 v2, 0x3

    invoke-virtual {v0, v3, v1, v2}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Landroid/content/ContentProvider;-><init>()V

    return-void
.end method


# virtual methods
.method public delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I
    .locals 1

    .line 99
    sget-object v0, Lcn/mhook/mhook/contentprovider/SuperContentProvider;->matcher:Landroid/content/UriMatcher;

    invoke-virtual {v0, p1}, Landroid/content/UriMatcher;->match(Landroid/net/Uri;)I

    move-result p1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_2

    const/4 v0, 0x2

    if-eq p1, v0, :cond_1

    const/4 v0, 0x3

    if-eq p1, v0, :cond_0

    const/4 p1, 0x0

    return p1

    .line 114
    :cond_0
    iget-object p1, p0, Lcn/mhook/mhook/contentprovider/SuperContentProvider;->db:Landroid/database/sqlite/SQLiteDatabase;

    const-string v0, "appCfg"

    invoke-virtual {p1, v0, p2, p3}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p1

    return p1

    .line 109
    :cond_1
    iget-object p1, p0, Lcn/mhook/mhook/contentprovider/SuperContentProvider;->db:Landroid/database/sqlite/SQLiteDatabase;

    const-string v0, "jsonCfg"

    invoke-virtual {p1, v0, p2, p3}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p1

    return p1

    .line 104
    :cond_2
    iget-object p1, p0, Lcn/mhook/mhook/contentprovider/SuperContentProvider;->db:Landroid/database/sqlite/SQLiteDatabase;

    const-string v0, "printLog"

    invoke-virtual {p1, v0, p2, p3}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public getType(Landroid/net/Uri;)Ljava/lang/String;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method public insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;
    .locals 3

    .line 72
    sget-object v0, Lcn/mhook/mhook/contentprovider/SuperContentProvider;->matcher:Landroid/content/UriMatcher;

    invoke-virtual {v0, p1}, Landroid/content/UriMatcher;->match(Landroid/net/Uri;)I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eq v0, v1, :cond_2

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1

    const/4 v1, 0x3

    if-eq v0, v1, :cond_0

    return-object v2

    .line 86
    :cond_0
    invoke-virtual {p0}, Lcn/mhook/mhook/contentprovider/SuperContentProvider;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-virtual {v0, p1, v2}, Landroid/content/ContentResolver;->notifyChange(Landroid/net/Uri;Landroid/database/ContentObserver;)V

    .line 87
    iget-object v0, p0, Lcn/mhook/mhook/contentprovider/SuperContentProvider;->db:Landroid/database/sqlite/SQLiteDatabase;

    const-string v1, "appCfg"

    invoke-virtual {v0, v1, v2, p2}, Landroid/database/sqlite/SQLiteDatabase;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    move-result-wide v0

    .line 89
    invoke-static {p1, v0, v1}, Landroid/content/ContentUris;->withAppendedId(Landroid/net/Uri;J)Landroid/net/Uri;

    move-result-object p1

    return-object p1

    .line 81
    :cond_1
    invoke-virtual {p0}, Lcn/mhook/mhook/contentprovider/SuperContentProvider;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-virtual {v0, p1, v2}, Landroid/content/ContentResolver;->notifyChange(Landroid/net/Uri;Landroid/database/ContentObserver;)V

    .line 82
    iget-object v0, p0, Lcn/mhook/mhook/contentprovider/SuperContentProvider;->db:Landroid/database/sqlite/SQLiteDatabase;

    const-string v1, "jsonCfg"

    invoke-virtual {v0, v1, v2, p2}, Landroid/database/sqlite/SQLiteDatabase;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    move-result-wide v0

    .line 84
    invoke-static {p1, v0, v1}, Landroid/content/ContentUris;->withAppendedId(Landroid/net/Uri;J)Landroid/net/Uri;

    move-result-object p1

    return-object p1

    .line 76
    :cond_2
    invoke-virtual {p0}, Lcn/mhook/mhook/contentprovider/SuperContentProvider;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-virtual {v0, p1, v2}, Landroid/content/ContentResolver;->notifyChange(Landroid/net/Uri;Landroid/database/ContentObserver;)V

    .line 77
    iget-object v0, p0, Lcn/mhook/mhook/contentprovider/SuperContentProvider;->db:Landroid/database/sqlite/SQLiteDatabase;

    const-string v1, "printLog"

    invoke-virtual {v0, v1, v2, p2}, Landroid/database/sqlite/SQLiteDatabase;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    move-result-wide v0

    .line 79
    invoke-static {p1, v0, v1}, Landroid/content/ContentUris;->withAppendedId(Landroid/net/Uri;J)Landroid/net/Uri;

    move-result-object p1

    return-object p1
.end method

.method public onCreate()Z
    .locals 2

    .line 33
    new-instance v0, Lcn/mhook/mhook/contentprovider/DBHelper;

    invoke-virtual {p0}, Lcn/mhook/mhook/contentprovider/SuperContentProvider;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcn/mhook/mhook/contentprovider/DBHelper;-><init>(Landroid/content/Context;)V

    .line 35
    invoke-virtual {v0}, Lcn/mhook/mhook/contentprovider/DBHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    iput-object v0, p0, Lcn/mhook/mhook/contentprovider/SuperContentProvider;->db:Landroid/database/sqlite/SQLiteDatabase;

    .line 38
    :try_start_0
    const-string v1, "PRAGMA busy_timeout = 5000;"

    invoke-virtual {v0, v1}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    const/4 v0, 0x1

    return v0
.end method

.method public query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .locals 8

    .line 50
    sget-object v0, Lcn/mhook/mhook/contentprovider/SuperContentProvider;->matcher:Landroid/content/UriMatcher;

    invoke-virtual {v0, p1}, Landroid/content/UriMatcher;->match(Landroid/net/Uri;)I

    move-result p1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_2

    const/4 v0, 0x2

    if-eq p1, v0, :cond_1

    const/4 v0, 0x3

    if-eq p1, v0, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 59
    :cond_0
    iget-object v0, p0, Lcn/mhook/mhook/contentprovider/SuperContentProvider;->db:Landroid/database/sqlite/SQLiteDatabase;

    const/4 v5, 0x0

    const/4 v6, 0x0

    const-string v1, "appCfg"

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v7, p5

    invoke-virtual/range {v0 .. v7}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    return-object p1

    :cond_1
    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v7, p5

    .line 56
    iget-object v0, p0, Lcn/mhook/mhook/contentprovider/SuperContentProvider;->db:Landroid/database/sqlite/SQLiteDatabase;

    const/4 v5, 0x0

    const/4 v6, 0x0

    const-string v1, "jsonCfg"

    invoke-virtual/range {v0 .. v7}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    return-object p1

    :cond_2
    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v7, p5

    .line 53
    iget-object v0, p0, Lcn/mhook/mhook/contentprovider/SuperContentProvider;->db:Landroid/database/sqlite/SQLiteDatabase;

    const/4 v5, 0x0

    const/4 v6, 0x0

    const-string v1, "printLog"

    invoke-virtual/range {v0 .. v7}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    return-object p1
.end method

.method public update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    .locals 1

    .line 128
    sget-object v0, Lcn/mhook/mhook/contentprovider/SuperContentProvider;->matcher:Landroid/content/UriMatcher;

    invoke-virtual {v0, p1}, Landroid/content/UriMatcher;->match(Landroid/net/Uri;)I

    move-result p1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_2

    const/4 v0, 0x2

    if-eq p1, v0, :cond_1

    const/4 v0, 0x3

    if-eq p1, v0, :cond_0

    const/4 p1, 0x0

    return p1

    .line 142
    :cond_0
    iget-object p1, p0, Lcn/mhook/mhook/contentprovider/SuperContentProvider;->db:Landroid/database/sqlite/SQLiteDatabase;

    const-string v0, "appCfg"

    invoke-virtual {p1, v0, p2, p3, p4}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p1

    return p1

    .line 137
    :cond_1
    iget-object p1, p0, Lcn/mhook/mhook/contentprovider/SuperContentProvider;->db:Landroid/database/sqlite/SQLiteDatabase;

    const-string v0, "jsonCfg"

    invoke-virtual {p1, v0, p2, p3, p4}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p1

    return p1

    .line 132
    :cond_2
    iget-object p1, p0, Lcn/mhook/mhook/contentprovider/SuperContentProvider;->db:Landroid/database/sqlite/SQLiteDatabase;

    const-string v0, "printLog"

    invoke-virtual {p1, v0, p2, p3, p4}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p1

    return p1
.end method
