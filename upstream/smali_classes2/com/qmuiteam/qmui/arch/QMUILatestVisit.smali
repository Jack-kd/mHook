.class public Lcom/qmuiteam/qmui/arch/QMUILatestVisit;
.super Ljava/lang/Object;
.source "QMUILatestVisit.java"


# static fields
.field private static NAV_STORE_FRAGMENT_SUFFIX:Ljava/lang/String; = ".class"

.field private static NAV_STORE_PREFIX:Ljava/lang/String; = "_qmui_nav"

.field private static final TAG:Ljava/lang/String; = "QMUILatestVisit"

.field private static sInstance:Lcom/qmuiteam/qmui/arch/QMUILatestVisit;


# instance fields
.field private mContext:Landroid/content/Context;

.field private mNavRecordArgumentEditor:Lcom/qmuiteam/qmui/arch/record/RecordArgumentEditor;

.field private mRecordArgumentEditor:Lcom/qmuiteam/qmui/arch/record/RecordArgumentEditor;

.field private mRecordMap:Lcom/qmuiteam/qmui/arch/record/RecordIdClassMap;

.field private mStorage:Lcom/qmuiteam/qmui/arch/record/QMUILatestVisitStorage;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/qmuiteam/qmui/arch/QMUILatestVisit;->mContext:Landroid/content/Context;

    .line 34
    new-instance p1, Lcom/qmuiteam/qmui/arch/record/RecordArgumentEditorImpl;

    invoke-direct {p1}, Lcom/qmuiteam/qmui/arch/record/RecordArgumentEditorImpl;-><init>()V

    iput-object p1, p0, Lcom/qmuiteam/qmui/arch/QMUILatestVisit;->mRecordArgumentEditor:Lcom/qmuiteam/qmui/arch/record/RecordArgumentEditor;

    .line 35
    new-instance p1, Lcom/qmuiteam/qmui/arch/record/RecordArgumentEditorImpl;

    invoke-direct {p1}, Lcom/qmuiteam/qmui/arch/record/RecordArgumentEditorImpl;-><init>()V

    iput-object p1, p0, Lcom/qmuiteam/qmui/arch/QMUILatestVisit;->mNavRecordArgumentEditor:Lcom/qmuiteam/qmui/arch/record/RecordArgumentEditor;

    .line 37
    :try_start_0
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-class v0, Lcom/qmuiteam/qmui/arch/record/RecordIdClassMap;

    invoke-virtual {v0}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "Impl"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1

    .line 38
    invoke-virtual {p1}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/qmuiteam/qmui/arch/record/RecordIdClassMap;

    iput-object p1, p0, Lcom/qmuiteam/qmui/arch/QMUILatestVisit;->mRecordMap:Lcom/qmuiteam/qmui/arch/record/RecordIdClassMap;
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/InstantiationException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    .line 55
    :catch_0
    new-instance p1, Ljava/lang/RuntimeException;

    const-string v0, "Can not instance the Class RecordMetaMapImpl. Please file a issue to report this."

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 52
    :catch_1
    new-instance p1, Ljava/lang/RuntimeException;

    const-string v0, "Can not access the Class RecordMetaMapImpl. Please file a issue to report this."

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 40
    :catch_2
    new-instance p1, Lcom/qmuiteam/qmui/arch/QMUILatestVisit$1;

    invoke-direct {p1, p0}, Lcom/qmuiteam/qmui/arch/QMUILatestVisit$1;-><init>(Lcom/qmuiteam/qmui/arch/QMUILatestVisit;)V

    iput-object p1, p0, Lcom/qmuiteam/qmui/arch/QMUILatestVisit;->mRecordMap:Lcom/qmuiteam/qmui/arch/record/RecordIdClassMap;

    return-void
.end method

.method public static getInstance(Landroid/content/Context;)Lcom/qmuiteam/qmui/arch/QMUILatestVisit;
    .locals 1

    .line 62
    sget-object v0, Lcom/qmuiteam/qmui/arch/QMUILatestVisit;->sInstance:Lcom/qmuiteam/qmui/arch/QMUILatestVisit;

    if-nez v0, :cond_0

    .line 63
    new-instance v0, Lcom/qmuiteam/qmui/arch/QMUILatestVisit;

    invoke-direct {v0, p0}, Lcom/qmuiteam/qmui/arch/QMUILatestVisit;-><init>(Landroid/content/Context;)V

    sput-object v0, Lcom/qmuiteam/qmui/arch/QMUILatestVisit;->sInstance:Lcom/qmuiteam/qmui/arch/QMUILatestVisit;

    .line 65
    :cond_0
    sget-object p0, Lcom/qmuiteam/qmui/arch/QMUILatestVisit;->sInstance:Lcom/qmuiteam/qmui/arch/QMUILatestVisit;

    return-object p0
.end method

.method private getLatestVisitIntent(Landroid/content/Context;)Landroid/content/Intent;
    .locals 12

    .line 85
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/QMUILatestVisit;->getStorage()Lcom/qmuiteam/qmui/arch/record/QMUILatestVisitStorage;

    move-result-object v0

    invoke-interface {v0}, Lcom/qmuiteam/qmui/arch/record/QMUILatestVisitStorage;->getActivityRecordId()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, -0x1

    if-ne v0, v2, :cond_0

    return-object v1

    .line 89
    :cond_0
    iget-object v3, p0, Lcom/qmuiteam/qmui/arch/QMUILatestVisit;->mRecordMap:Lcom/qmuiteam/qmui/arch/record/RecordIdClassMap;

    invoke-interface {v3, v0}, Lcom/qmuiteam/qmui/arch/record/RecordIdClassMap;->getRecordClassById(I)Ljava/lang/Class;

    move-result-object v0

    if-nez v0, :cond_1

    return-object v1

    .line 95
    :cond_1
    :try_start_0
    const-class v3, Lcom/qmuiteam/qmui/arch/QMUIFragmentActivity;

    invoke-virtual {v3, v0}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v3

    if-eqz v3, :cond_d

    .line 96
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/QMUILatestVisit;->getStorage()Lcom/qmuiteam/qmui/arch/record/QMUILatestVisitStorage;

    move-result-object v3

    invoke-interface {v3}, Lcom/qmuiteam/qmui/arch/record/QMUILatestVisitStorage;->getFragmentRecordId()I

    move-result v3

    if-ne v3, v2, :cond_2

    return-object v1

    .line 100
    :cond_2
    iget-object v2, p0, Lcom/qmuiteam/qmui/arch/QMUILatestVisit;->mRecordMap:Lcom/qmuiteam/qmui/arch/record/RecordIdClassMap;

    invoke-interface {v2, v3}, Lcom/qmuiteam/qmui/arch/record/RecordIdClassMap;->getRecordClassById(I)Ljava/lang/Class;

    move-result-object v2

    if-nez v2, :cond_3

    return-object v1

    .line 106
    :cond_3
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/QMUILatestVisit;->getStorage()Lcom/qmuiteam/qmui/arch/record/QMUILatestVisitStorage;

    move-result-object v3

    invoke-interface {v3}, Lcom/qmuiteam/qmui/arch/record/QMUILatestVisitStorage;->getFragmentArguments()Ljava/util/Map;

    move-result-object v3

    if-eqz v3, :cond_c

    .line 107
    invoke-interface {v3}, Ljava/util/Map;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_4

    goto/16 :goto_3

    .line 110
    :cond_4
    new-instance v4, Landroid/os/Bundle;

    invoke-direct {v4}, Landroid/os/Bundle;-><init>()V

    .line 112
    invoke-interface {v3}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    const/4 v6, 0x0

    move v7, v6

    :cond_5
    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_7

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    .line 113
    sget-object v9, Lcom/qmuiteam/qmui/arch/QMUILatestVisit;->NAV_STORE_PREFIX:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_6

    const/4 v7, 0x1

    goto :goto_0

    .line 116
    :cond_6
    invoke-interface {v3, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/qmuiteam/qmui/arch/record/RecordArgumentEditor$Argument;

    if-eqz v9, :cond_5

    .line 118
    invoke-virtual {v9, v4, v8}, Lcom/qmuiteam/qmui/arch/record/RecordArgumentEditor$Argument;->putToBundle(Landroid/os/Bundle;Ljava/lang/String;)V

    goto :goto_0

    :cond_7
    if-nez v7, :cond_8

    .line 123
    invoke-static {p1, v0, v2, v4}, Lcom/qmuiteam/qmui/arch/QMUIFragmentActivity;->intentOf(Landroid/content/Context;Ljava/lang/Class;Ljava/lang/Class;Landroid/os/Bundle;)Landroid/content/Intent;

    move-result-object p1

    goto/16 :goto_4

    .line 126
    :cond_8
    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    .line 128
    :goto_1
    invoke-direct {p0, v6}, Lcom/qmuiteam/qmui/arch/QMUILatestVisit;->getNavFragmentStorePrefix(I)Ljava/lang/String;

    move-result-object v5

    .line 129
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    sget-object v8, Lcom/qmuiteam/qmui/arch/QMUILatestVisit;->NAV_STORE_FRAGMENT_SUFFIX:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 130
    invoke-interface {v3, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/qmuiteam/qmui/arch/record/RecordArgumentEditor$Argument;

    if-nez v8, :cond_9

    .line 146
    invoke-static {p1, v0, v2, v4}, Lcom/qmuiteam/qmui/arch/QMUIFragmentActivity;->intentOf(Landroid/content/Context;Ljava/lang/Class;Ljava/lang/String;Landroid/os/Bundle;)Landroid/content/Intent;

    move-result-object p1

    goto :goto_4

    .line 134
    :cond_9
    invoke-static {v2, v4}, Lcom/qmuiteam/qmui/arch/QMUINavFragment;->initArguments(Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object v4

    .line 135
    invoke-virtual {v8}, Lcom/qmuiteam/qmui/arch/record/RecordArgumentEditor$Argument;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 136
    invoke-interface {v3}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_a
    :goto_2
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_b

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    .line 137
    invoke-virtual {v9, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_a

    invoke-virtual {v9, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_a

    .line 138
    invoke-interface {v3, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/qmuiteam/qmui/arch/record/RecordArgumentEditor$Argument;

    if-eqz v10, :cond_a

    .line 140
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v11

    invoke-virtual {v9, v11}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v10, v4, v9}, Lcom/qmuiteam/qmui/arch/record/RecordArgumentEditor$Argument;->putToBundle(Landroid/os/Bundle;Ljava/lang/String;)V

    goto :goto_2

    :cond_b
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 108
    :cond_c
    :goto_3
    invoke-static {p1, v0, v2, v1}, Lcom/qmuiteam/qmui/arch/QMUIFragmentActivity;->intentOf(Landroid/content/Context;Ljava/lang/Class;Ljava/lang/Class;Landroid/os/Bundle;)Landroid/content/Intent;

    move-result-object p1

    goto :goto_4

    .line 150
    :cond_d
    new-instance v2, Landroid/content/Intent;

    invoke-direct {v2, p1, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    move-object p1, v2

    .line 152
    :goto_4
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/QMUILatestVisit;->getStorage()Lcom/qmuiteam/qmui/arch/record/QMUILatestVisitStorage;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/qmuiteam/qmui/arch/record/QMUILatestVisitStorage;->getAndWriteActivityArgumentsToIntent(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p1

    :catchall_0
    move-exception p1

    .line 155
    const-string v0, "getLatestVisitIntent failed."

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v2, "QMUILatestVisit"

    invoke-static {v2, v0, p1}, Lcom/qmuiteam/qmui/QMUILog;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 156
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/QMUILatestVisit;->getStorage()Lcom/qmuiteam/qmui/arch/record/QMUILatestVisitStorage;

    move-result-object p1

    invoke-interface {p1}, Lcom/qmuiteam/qmui/arch/record/QMUILatestVisitStorage;->clearAll()V

    return-object v1
.end method

.method private getNavFragmentStorePrefix(I)Ljava/lang/String;
    .locals 2

    .line 211
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/qmuiteam/qmui/arch/QMUILatestVisit;->NAV_STORE_PREFIX:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "_"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public static intentOfLatestVisit(Landroid/app/Activity;)Landroid/content/Intent;
    .locals 1

    .line 69
    invoke-static {p0}, Lcom/qmuiteam/qmui/arch/QMUILatestVisit;->getInstance(Landroid/content/Context;)Lcom/qmuiteam/qmui/arch/QMUILatestVisit;

    move-result-object v0

    invoke-direct {v0, p0}, Lcom/qmuiteam/qmui/arch/QMUILatestVisit;->getLatestVisitIntent(Landroid/content/Context;)Landroid/content/Intent;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method clearActivityLatestVisitRecord()V
    .locals 1

    .line 167
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/QMUILatestVisit;->getStorage()Lcom/qmuiteam/qmui/arch/record/QMUILatestVisitStorage;

    move-result-object v0

    invoke-interface {v0}, Lcom/qmuiteam/qmui/arch/record/QMUILatestVisitStorage;->clearActivityStorage()V

    return-void
.end method

.method clearFragmentLatestVisitRecord()V
    .locals 1

    .line 163
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/QMUILatestVisit;->getStorage()Lcom/qmuiteam/qmui/arch/record/QMUILatestVisitStorage;

    move-result-object v0

    invoke-interface {v0}, Lcom/qmuiteam/qmui/arch/record/QMUILatestVisitStorage;->clearFragmentStorage()V

    return-void
.end method

.method getStorage()Lcom/qmuiteam/qmui/arch/record/QMUILatestVisitStorage;
    .locals 2

    .line 77
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/QMUILatestVisit;->mStorage:Lcom/qmuiteam/qmui/arch/record/QMUILatestVisitStorage;

    if-nez v0, :cond_0

    .line 78
    new-instance v0, Lcom/qmuiteam/qmui/arch/record/DefaultLatestVisitStorage;

    iget-object v1, p0, Lcom/qmuiteam/qmui/arch/QMUILatestVisit;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/qmuiteam/qmui/arch/record/DefaultLatestVisitStorage;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/qmuiteam/qmui/arch/QMUILatestVisit;->mStorage:Lcom/qmuiteam/qmui/arch/record/QMUILatestVisitStorage;

    .line 80
    :cond_0
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/QMUILatestVisit;->mStorage:Lcom/qmuiteam/qmui/arch/record/QMUILatestVisitStorage;

    return-object v0
.end method

.method performLatestVisitRecord(Lcom/qmuiteam/qmui/arch/InnerBaseActivity;)V
    .locals 2

    .line 199
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/QMUILatestVisit;->mRecordMap:Lcom/qmuiteam/qmui/arch/record/RecordIdClassMap;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/qmuiteam/qmui/arch/record/RecordIdClassMap;->getIdByRecordClass(Ljava/lang/Class;)I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    return-void

    .line 203
    :cond_0
    iget-object v1, p0, Lcom/qmuiteam/qmui/arch/QMUILatestVisit;->mRecordArgumentEditor:Lcom/qmuiteam/qmui/arch/record/RecordArgumentEditor;

    invoke-interface {v1}, Lcom/qmuiteam/qmui/arch/record/RecordArgumentEditor;->clear()Lcom/qmuiteam/qmui/arch/record/RecordArgumentEditor;

    .line 204
    iget-object v1, p0, Lcom/qmuiteam/qmui/arch/QMUILatestVisit;->mRecordArgumentEditor:Lcom/qmuiteam/qmui/arch/record/RecordArgumentEditor;

    invoke-virtual {p1, v1}, Lcom/qmuiteam/qmui/arch/InnerBaseActivity;->onCollectLatestVisitArgument(Lcom/qmuiteam/qmui/arch/record/RecordArgumentEditor;)V

    .line 205
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/QMUILatestVisit;->getStorage()Lcom/qmuiteam/qmui/arch/record/QMUILatestVisitStorage;

    move-result-object p1

    iget-object v1, p0, Lcom/qmuiteam/qmui/arch/QMUILatestVisit;->mRecordArgumentEditor:Lcom/qmuiteam/qmui/arch/record/RecordArgumentEditor;

    invoke-interface {v1}, Lcom/qmuiteam/qmui/arch/record/RecordArgumentEditor;->getAll()Ljava/util/Map;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Lcom/qmuiteam/qmui/arch/record/QMUILatestVisitStorage;->saveActivityRecordInfo(ILjava/util/Map;)V

    .line 206
    iget-object p1, p0, Lcom/qmuiteam/qmui/arch/QMUILatestVisit;->mRecordArgumentEditor:Lcom/qmuiteam/qmui/arch/record/RecordArgumentEditor;

    invoke-interface {p1}, Lcom/qmuiteam/qmui/arch/record/RecordArgumentEditor;->clear()Lcom/qmuiteam/qmui/arch/record/RecordArgumentEditor;

    return-void
.end method

.method performLatestVisitRecord(Lcom/qmuiteam/qmui/arch/QMUIFragment;)V
    .locals 8

    .line 171
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/QMUILatestVisit;->mRecordMap:Lcom/qmuiteam/qmui/arch/record/RecordIdClassMap;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/qmuiteam/qmui/arch/record/RecordIdClassMap;->getIdByRecordClass(Ljava/lang/Class;)I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    return-void

    .line 175
    :cond_0
    iget-object v1, p0, Lcom/qmuiteam/qmui/arch/QMUILatestVisit;->mRecordArgumentEditor:Lcom/qmuiteam/qmui/arch/record/RecordArgumentEditor;

    invoke-interface {v1}, Lcom/qmuiteam/qmui/arch/record/RecordArgumentEditor;->clear()Lcom/qmuiteam/qmui/arch/record/RecordArgumentEditor;

    .line 176
    iget-object v1, p0, Lcom/qmuiteam/qmui/arch/QMUILatestVisit;->mNavRecordArgumentEditor:Lcom/qmuiteam/qmui/arch/record/RecordArgumentEditor;

    invoke-interface {v1}, Lcom/qmuiteam/qmui/arch/record/RecordArgumentEditor;->clear()Lcom/qmuiteam/qmui/arch/record/RecordArgumentEditor;

    .line 177
    iget-object v1, p0, Lcom/qmuiteam/qmui/arch/QMUILatestVisit;->mRecordArgumentEditor:Lcom/qmuiteam/qmui/arch/record/RecordArgumentEditor;

    invoke-virtual {p1, v1}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->onCollectLatestVisitArgument(Lcom/qmuiteam/qmui/arch/record/RecordArgumentEditor;)V

    .line 178
    invoke-virtual {p1}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->getParentFragment()Landroidx/fragment/app/Fragment;

    move-result-object p1

    const/4 v1, 0x0

    .line 180
    :goto_0
    instance-of v2, p1, Lcom/qmuiteam/qmui/arch/QMUINavFragment;

    if-eqz v2, :cond_2

    .line 181
    invoke-direct {p0, v1}, Lcom/qmuiteam/qmui/arch/QMUILatestVisit;->getNavFragmentStorePrefix(I)Ljava/lang/String;

    move-result-object v2

    .line 182
    move-object v3, p1

    check-cast v3, Lcom/qmuiteam/qmui/arch/QMUINavFragment;

    .line 183
    iget-object v4, p0, Lcom/qmuiteam/qmui/arch/QMUILatestVisit;->mNavRecordArgumentEditor:Lcom/qmuiteam/qmui/arch/record/RecordArgumentEditor;

    invoke-interface {v4}, Lcom/qmuiteam/qmui/arch/record/RecordArgumentEditor;->clear()Lcom/qmuiteam/qmui/arch/record/RecordArgumentEditor;

    .line 184
    iget-object v4, p0, Lcom/qmuiteam/qmui/arch/QMUILatestVisit;->mNavRecordArgumentEditor:Lcom/qmuiteam/qmui/arch/record/RecordArgumentEditor;

    invoke-virtual {v3, v4}, Lcom/qmuiteam/qmui/arch/QMUINavFragment;->onCollectLatestVisitArgument(Lcom/qmuiteam/qmui/arch/record/RecordArgumentEditor;)V

    .line 185
    iget-object v4, p0, Lcom/qmuiteam/qmui/arch/QMUILatestVisit;->mNavRecordArgumentEditor:Lcom/qmuiteam/qmui/arch/record/RecordArgumentEditor;

    invoke-interface {v4}, Lcom/qmuiteam/qmui/arch/record/RecordArgumentEditor;->getAll()Ljava/util/Map;

    move-result-object v4

    .line 186
    iget-object v5, p0, Lcom/qmuiteam/qmui/arch/QMUILatestVisit;->mRecordArgumentEditor:Lcom/qmuiteam/qmui/arch/record/RecordArgumentEditor;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    sget-object v7, Lcom/qmuiteam/qmui/arch/QMUILatestVisit;->NAV_STORE_FRAGMENT_SUFFIX:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v5, v6, v3}, Lcom/qmuiteam/qmui/arch/record/RecordArgumentEditor;->putString(Ljava/lang/String;Ljava/lang/String;)Lcom/qmuiteam/qmui/arch/record/RecordArgumentEditor;

    .line 187
    invoke-interface {v4}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 188
    iget-object v6, p0, Lcom/qmuiteam/qmui/arch/QMUILatestVisit;->mRecordArgumentEditor:Lcom/qmuiteam/qmui/arch/record/RecordArgumentEditor;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v4, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/qmuiteam/qmui/arch/record/RecordArgumentEditor$Argument;

    invoke-interface {v6, v7, v5}, Lcom/qmuiteam/qmui/arch/record/RecordArgumentEditor;->put(Ljava/lang/String;Lcom/qmuiteam/qmui/arch/record/RecordArgumentEditor$Argument;)Lcom/qmuiteam/qmui/arch/record/RecordArgumentEditor;

    goto :goto_1

    .line 190
    :cond_1
    invoke-virtual {p1}, Landroidx/fragment/app/Fragment;->getParentFragment()Landroidx/fragment/app/Fragment;

    move-result-object p1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 193
    :cond_2
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/QMUILatestVisit;->getStorage()Lcom/qmuiteam/qmui/arch/record/QMUILatestVisitStorage;

    move-result-object p1

    iget-object v1, p0, Lcom/qmuiteam/qmui/arch/QMUILatestVisit;->mRecordArgumentEditor:Lcom/qmuiteam/qmui/arch/record/RecordArgumentEditor;

    invoke-interface {v1}, Lcom/qmuiteam/qmui/arch/record/RecordArgumentEditor;->getAll()Ljava/util/Map;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Lcom/qmuiteam/qmui/arch/record/QMUILatestVisitStorage;->saveFragmentRecordInfo(ILjava/util/Map;)V

    .line 194
    iget-object p1, p0, Lcom/qmuiteam/qmui/arch/QMUILatestVisit;->mRecordArgumentEditor:Lcom/qmuiteam/qmui/arch/record/RecordArgumentEditor;

    invoke-interface {p1}, Lcom/qmuiteam/qmui/arch/record/RecordArgumentEditor;->clear()Lcom/qmuiteam/qmui/arch/record/RecordArgumentEditor;

    .line 195
    iget-object p1, p0, Lcom/qmuiteam/qmui/arch/QMUILatestVisit;->mNavRecordArgumentEditor:Lcom/qmuiteam/qmui/arch/record/RecordArgumentEditor;

    invoke-interface {p1}, Lcom/qmuiteam/qmui/arch/record/RecordArgumentEditor;->clear()Lcom/qmuiteam/qmui/arch/record/RecordArgumentEditor;

    return-void
.end method

.method public setStorage(Lcom/qmuiteam/qmui/arch/record/QMUILatestVisitStorage;)V
    .locals 0

    .line 73
    iput-object p1, p0, Lcom/qmuiteam/qmui/arch/QMUILatestVisit;->mStorage:Lcom/qmuiteam/qmui/arch/record/QMUILatestVisitStorage;

    return-void
.end method
