.class public Lcn/mhook/activity/debug/BreakpointActivity;
.super Landroid/app/Activity;
.source "BreakpointActivity.java"


# instance fields
.field private appName:Ljava/lang/String;

.field private bpList:Landroid/widget/LinearLayout;

.field private busy:Z

.field private final main:Landroid/os/Handler;

.field private pkg:Ljava/lang/String;

.field private scrollLog:Landroid/widget/ScrollView;

.field private scrollOut:Landroid/widget/ScrollView;

.field private tvOut:Landroid/widget/TextView;

.field private tvTarget:Landroid/widget/TextView;


# direct methods
.method static bridge synthetic -$$Nest$fgetmain(Lcn/mhook/activity/debug/BreakpointActivity;)Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Lcn/mhook/activity/debug/BreakpointActivity;->main:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetpkg(Lcn/mhook/activity/debug/BreakpointActivity;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcn/mhook/activity/debug/BreakpointActivity;->pkg:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetscrollLog(Lcn/mhook/activity/debug/BreakpointActivity;)Landroid/widget/ScrollView;
    .locals 0

    iget-object p0, p0, Lcn/mhook/activity/debug/BreakpointActivity;->scrollLog:Landroid/widget/ScrollView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetscrollOut(Lcn/mhook/activity/debug/BreakpointActivity;)Landroid/widget/ScrollView;
    .locals 0

    iget-object p0, p0, Lcn/mhook/activity/debug/BreakpointActivity;->scrollOut:Landroid/widget/ScrollView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgettvOut(Lcn/mhook/activity/debug/BreakpointActivity;)Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lcn/mhook/activity/debug/BreakpointActivity;->tvOut:Landroid/widget/TextView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputbusy(Lcn/mhook/activity/debug/BreakpointActivity;Z)V
    .locals 0

    iput-boolean p1, p0, Lcn/mhook/activity/debug/BreakpointActivity;->busy:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$mappendLog(Lcn/mhook/activity/debug/BreakpointActivity;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcn/mhook/activity/debug/BreakpointActivity;->appendLog(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$minjectAll(Lcn/mhook/activity/debug/BreakpointActivity;)V
    .locals 0

    invoke-direct {p0}, Lcn/mhook/activity/debug/BreakpointActivity;->injectAll()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mlogger(Lcn/mhook/activity/debug/BreakpointActivity;)Lcn/mhook/debug/FridaServerManager$Progress;
    .locals 0

    invoke-direct {p0}, Lcn/mhook/activity/debug/BreakpointActivity;->logger()Lcn/mhook/debug/FridaServerManager$Progress;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mreadOut(Lcn/mhook/activity/debug/BreakpointActivity;)V
    .locals 0

    invoke-direct {p0}, Lcn/mhook/activity/debug/BreakpointActivity;->readOut()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mrefresh(Lcn/mhook/activity/debug/BreakpointActivity;)V
    .locals 0

    invoke-direct {p0}, Lcn/mhook/activity/debug/BreakpointActivity;->refresh()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mrunTask(Lcn/mhook/activity/debug/BreakpointActivity;Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcn/mhook/activity/debug/BreakpointActivity;->runTask(Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 33
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 39
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcn/mhook/activity/debug/BreakpointActivity;->main:Landroid/os/Handler;

    .line 41
    const-string v0, ""

    iput-object v0, p0, Lcn/mhook/activity/debug/BreakpointActivity;->pkg:Ljava/lang/String;

    .line 42
    iput-object v0, p0, Lcn/mhook/activity/debug/BreakpointActivity;->appName:Ljava/lang/String;

    return-void
.end method

.method private appendLog(Ljava/lang/String;)V
    .locals 2

    .line 273
    iget-object v0, p0, Lcn/mhook/activity/debug/BreakpointActivity;->main:Landroid/os/Handler;

    new-instance v1, Lcn/mhook/activity/debug/BreakpointActivity$11;

    invoke-direct {v1, p0, p1}, Lcn/mhook/activity/debug/BreakpointActivity$11;-><init>(Lcn/mhook/activity/debug/BreakpointActivity;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private dp(I)I
    .locals 1

    .line 290
    invoke-virtual {p0}, Lcn/mhook/activity/debug/BreakpointActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    int-to-float p1, p1

    mul-float/2addr v0, p1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private injectAll()V
    .locals 7

    .line 181
    iget-object v0, p0, Lcn/mhook/activity/debug/BreakpointActivity;->pkg:Ljava/lang/String;

    invoke-static {p0, v0}, Lcn/mhook/debug/HookTaskStore;->load(Landroid/content/Context;Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 182
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 184
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcn/mhook/debug/HookTaskStore$Item;

    .line 185
    iget-boolean v5, v4, Lcn/mhook/debug/HookTaskStore$Item;->enabled:Z

    if-nez v5, :cond_0

    goto :goto_0

    .line 188
    :cond_0
    new-instance v5, Lcn/mhook/debug/HookScriptBuilder$Task;

    invoke-direct {v5}, Lcn/mhook/debug/HookScriptBuilder$Task;-><init>()V

    .line 189
    iget-object v6, v4, Lcn/mhook/debug/HookTaskStore$Item;->className:Ljava/lang/String;

    iput-object v6, v5, Lcn/mhook/debug/HookScriptBuilder$Task;->className:Ljava/lang/String;

    .line 190
    iget-object v6, v4, Lcn/mhook/debug/HookTaskStore$Item;->methodName:Ljava/lang/String;

    iput-object v6, v5, Lcn/mhook/debug/HookScriptBuilder$Task;->methodName:Ljava/lang/String;

    .line 191
    iget-boolean v6, v4, Lcn/mhook/debug/HookTaskStore$Item;->printArgs:Z

    iput-boolean v6, v5, Lcn/mhook/debug/HookScriptBuilder$Task;->printArgs:Z

    .line 192
    iget-boolean v6, v4, Lcn/mhook/debug/HookTaskStore$Item;->printReturn:Z

    iput-boolean v6, v5, Lcn/mhook/debug/HookScriptBuilder$Task;->printReturn:Z

    .line 193
    iget-boolean v6, v4, Lcn/mhook/debug/HookTaskStore$Item;->printStack:Z

    iput-boolean v6, v5, Lcn/mhook/debug/HookScriptBuilder$Task;->printStack:Z

    .line 194
    iget-boolean v6, v4, Lcn/mhook/debug/HookTaskStore$Item;->overrideReturn:Z

    iput-boolean v6, v5, Lcn/mhook/debug/HookScriptBuilder$Task;->overrideReturn:Z

    .line 195
    iget-object v6, v4, Lcn/mhook/debug/HookTaskStore$Item;->overrideExpr:Ljava/lang/String;

    iput-object v6, v5, Lcn/mhook/debug/HookScriptBuilder$Task;->overrideExpr:Ljava/lang/String;

    .line 196
    iget-object v6, v4, Lcn/mhook/debug/HookTaskStore$Item;->condition:Ljava/lang/String;

    iput-object v6, v5, Lcn/mhook/debug/HookScriptBuilder$Task;->conditionExpr:Ljava/lang/String;

    .line 197
    iget-boolean v6, v4, Lcn/mhook/debug/HookTaskStore$Item;->overrideArgs:Z

    iput-boolean v6, v5, Lcn/mhook/debug/HookScriptBuilder$Task;->overrideArgs:Z

    .line 198
    iget-object v6, v4, Lcn/mhook/debug/HookTaskStore$Item;->argIndex:Ljava/lang/String;

    iput-object v6, v5, Lcn/mhook/debug/HookScriptBuilder$Task;->argIndex:Ljava/lang/String;

    .line 199
    iget-object v6, v4, Lcn/mhook/debug/HookTaskStore$Item;->argValue:Ljava/lang/String;

    iput-object v6, v5, Lcn/mhook/debug/HookScriptBuilder$Task;->argValue:Ljava/lang/String;

    .line 200
    iget-boolean v6, v4, Lcn/mhook/debug/HookTaskStore$Item;->bypassDebug:Z

    iput-boolean v6, v5, Lcn/mhook/debug/HookScriptBuilder$Task;->bypassDebug:Z

    if-nez v3, :cond_2

    .line 201
    iget-boolean v3, v4, Lcn/mhook/debug/HookTaskStore$Item;->bypassDebug:Z

    if-eqz v3, :cond_1

    goto :goto_1

    :cond_1
    move v3, v2

    goto :goto_2

    :cond_2
    :goto_1
    const/4 v3, 0x1

    .line 202
    :goto_2
    invoke-interface {v1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 204
    :cond_3
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 205
    const-string/jumbo v0, "\u6ca1\u6709\u52fe\u9009\u7684\u65ad\u70b9"

    invoke-static {p0, v0}, Lcn/mhook/widget/GlassToast;->warning(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 209
    :cond_4
    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "\u5168\u90e8\u6ce8\u5165\uff08"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " \u4e2a\uff09"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Lcn/mhook/activity/debug/BreakpointActivity$7;

    invoke-direct {v2, p0, v1, v3}, Lcn/mhook/activity/debug/BreakpointActivity$7;-><init>(Lcn/mhook/activity/debug/BreakpointActivity;Ljava/util/List;Z)V

    invoke-direct {p0, v0, v2}, Lcn/mhook/activity/debug/BreakpointActivity;->runTask(Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method

.method private logger()Lcn/mhook/debug/FridaServerManager$Progress;
    .locals 1

    .line 243
    new-instance v0, Lcn/mhook/activity/debug/BreakpointActivity$9;

    invoke-direct {v0, p0}, Lcn/mhook/activity/debug/BreakpointActivity$9;-><init>(Lcn/mhook/activity/debug/BreakpointActivity;)V

    return-object v0
.end method

.method private makeRow(Lcn/mhook/debug/HookTaskStore$Item;I)Landroid/view/View;
    .locals 8

    .line 113
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 114
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 115
    sget v2, Lcn/mhook/mhook/R$drawable;->md_card_bg:I

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackgroundResource(I)V

    const/16 v2, 0xc

    .line 116
    invoke-direct {p0, v2}, Lcn/mhook/activity/debug/BreakpointActivity;->dp(I)I

    move-result v3

    const/16 v4, 0xa

    invoke-direct {p0, v4}, Lcn/mhook/activity/debug/BreakpointActivity;->dp(I)I

    move-result v5

    invoke-direct {p0, v2}, Lcn/mhook/activity/debug/BreakpointActivity;->dp(I)I

    move-result v2

    invoke-direct {p0, v4}, Lcn/mhook/activity/debug/BreakpointActivity;->dp(I)I

    move-result v6

    invoke-virtual {v0, v3, v5, v2, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 117
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v5, -0x2

    invoke-direct {v2, v3, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v3, 0x8

    .line 119
    invoke-direct {p0, v3}, Lcn/mhook/activity/debug/BreakpointActivity;->dp(I)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 120
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 122
    new-instance v2, Landroid/widget/CheckBox;

    invoke-direct {v2, p0}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    .line 123
    iget-boolean v3, p1, Lcn/mhook/debug/HookTaskStore$Item;->enabled:Z

    invoke-virtual {v2, v3}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 124
    new-instance v3, Lcn/mhook/activity/debug/BreakpointActivity$5;

    invoke-direct {v3, p0, p2}, Lcn/mhook/activity/debug/BreakpointActivity$5;-><init>(Lcn/mhook/activity/debug/BreakpointActivity;I)V

    invoke-virtual {v2, v3}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 130
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 132
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x1

    .line 133
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 134
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v3, v1, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 135
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 136
    invoke-virtual {p1}, Lcn/mhook/debug/HookTaskStore$Item;->title()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 137
    invoke-virtual {p0}, Lcn/mhook/activity/debug/BreakpointActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    sget v5, Lcn/mhook/mhook/R$color;->md_text_primary:I

    invoke-virtual {v3, v5}, Landroid/content/res/Resources;->getColor(I)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v3, 0x41600000    # 14.0f

    .line 138
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 139
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 140
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 141
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 142
    iget-boolean v5, p1, Lcn/mhook/debug/HookTaskStore$Item;->printArgs:Z

    if-eqz v5, :cond_0

    const-string/jumbo v5, "\u53c2\u6570 "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 143
    :cond_0
    iget-boolean v5, p1, Lcn/mhook/debug/HookTaskStore$Item;->printReturn:Z

    if-eqz v5, :cond_1

    const-string/jumbo v5, "\u8fd4\u56de\u503c "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 144
    :cond_1
    iget-boolean v5, p1, Lcn/mhook/debug/HookTaskStore$Item;->printStack:Z

    if-eqz v5, :cond_2

    const-string/jumbo v5, "\u5806\u6808 "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 145
    :cond_2
    iget-boolean v5, p1, Lcn/mhook/debug/HookTaskStore$Item;->overrideReturn:Z

    const-string v6, " "

    if-eqz v5, :cond_3

    const-string/jumbo v5, "\u7be1\u6539="

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v7, p1, Lcn/mhook/debug/HookTaskStore$Item;->overrideExpr:Ljava/lang/String;

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 146
    :cond_3
    iget-object v5, p1, Lcn/mhook/debug/HookTaskStore$Item;->condition:Ljava/lang/String;

    if-eqz v5, :cond_4

    iget-object v5, p1, Lcn/mhook/debug/HookTaskStore$Item;->condition:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_4

    const-string/jumbo v5, "\u6761\u4ef6="

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v7, p1, Lcn/mhook/debug/HookTaskStore$Item;->condition:Ljava/lang/String;

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 147
    :cond_4
    iget-boolean v5, p1, Lcn/mhook/debug/HookTaskStore$Item;->bypassDebug:Z

    if-eqz v5, :cond_5

    const-string/jumbo v5, "\u53cd\u8c03\u8bd5 "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 148
    :cond_5
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 149
    invoke-virtual {p0}, Lcn/mhook/activity/debug/BreakpointActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    sget v5, Lcn/mhook/mhook/R$color;->md_text_tertiary:I

    invoke-virtual {v3, v5}, Landroid/content/res/Resources;->getColor(I)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v3, 0x41300000    # 11.0f

    .line 150
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 151
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 152
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 154
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 155
    const-string/jumbo v2, "\u5220\u9664"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 156
    invoke-virtual {p0}, Lcn/mhook/activity/debug/BreakpointActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Lcn/mhook/mhook/R$color;->md_danger:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v2, 0x41400000    # 12.0f

    .line 157
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 158
    invoke-direct {p0, v4}, Lcn/mhook/activity/debug/BreakpointActivity;->dp(I)I

    move-result v2

    const/4 v3, 0x6

    invoke-direct {p0, v3}, Lcn/mhook/activity/debug/BreakpointActivity;->dp(I)I

    move-result v4

    const/4 v5, 0x4

    invoke-direct {p0, v5}, Lcn/mhook/activity/debug/BreakpointActivity;->dp(I)I

    move-result v5

    invoke-direct {p0, v3}, Lcn/mhook/activity/debug/BreakpointActivity;->dp(I)I

    move-result v3

    invoke-virtual {v1, v2, v4, v5, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 159
    new-instance v2, Lcn/mhook/activity/debug/BreakpointActivity$6;

    invoke-direct {v2, p0, p1, p2}, Lcn/mhook/activity/debug/BreakpointActivity$6;-><init>(Lcn/mhook/activity/debug/BreakpointActivity;Lcn/mhook/debug/HookTaskStore$Item;I)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 176
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object v0
.end method

.method private readOut()V
    .locals 2

    .line 224
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcn/mhook/activity/debug/BreakpointActivity$8;

    invoke-direct {v1, p0}, Lcn/mhook/activity/debug/BreakpointActivity$8;-><init>(Lcn/mhook/activity/debug/BreakpointActivity;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 239
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private refresh()V
    .locals 5

    .line 96
    iget-object v0, p0, Lcn/mhook/activity/debug/BreakpointActivity;->bpList:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 97
    iget-object v0, p0, Lcn/mhook/activity/debug/BreakpointActivity;->pkg:Ljava/lang/String;

    invoke-static {p0, v0}, Lcn/mhook/debug/HookTaskStore;->load(Landroid/content/Context;Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 98
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 99
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 100
    const-string/jumbo v1, "\u6682\u65e0\u65ad\u70b9\u3002\u5230\u300c\u8c03\u8bd5\u4efb\u52a1\u300d\u91cc\u914d\u7f6e\u540e\u70b9\u300c\u4fdd\u5b58\u4e3a\u65ad\u70b9\u300d\u3002"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 101
    invoke-virtual {p0}, Lcn/mhook/activity/debug/BreakpointActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcn/mhook/mhook/R$color;->md_text_tertiary:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v1, 0x41400000    # 12.0f

    .line 102
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    const/16 v1, 0x8

    .line 103
    invoke-direct {p0, v1}, Lcn/mhook/activity/debug/BreakpointActivity;->dp(I)I

    move-result v2

    invoke-direct {p0, v1}, Lcn/mhook/activity/debug/BreakpointActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, v1}, Lcn/mhook/activity/debug/BreakpointActivity;->dp(I)I

    move-result v4

    invoke-direct {p0, v1}, Lcn/mhook/activity/debug/BreakpointActivity;->dp(I)I

    move-result v1

    invoke-virtual {v0, v2, v3, v4, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 104
    iget-object v1, p0, Lcn/mhook/activity/debug/BreakpointActivity;->bpList:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void

    :cond_0
    const/4 v1, 0x0

    .line 107
    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 108
    iget-object v2, p0, Lcn/mhook/activity/debug/BreakpointActivity;->bpList:Landroid/widget/LinearLayout;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcn/mhook/debug/HookTaskStore$Item;

    invoke-direct {p0, v3, v1}, Lcn/mhook/activity/debug/BreakpointActivity;->makeRow(Lcn/mhook/debug/HookTaskStore$Item;I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private runTask(Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 2

    .line 252
    iget-boolean v0, p0, Lcn/mhook/activity/debug/BreakpointActivity;->busy:Z

    if-eqz v0, :cond_0

    .line 253
    const-string/jumbo p1, "\u6b63\u5728\u6267\u884c\uff0c\u8bf7\u7a0d\u5019"

    invoke-static {p0, p1}, Lcn/mhook/widget/GlassToast;->info(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 256
    iput-boolean v0, p0, Lcn/mhook/activity/debug/BreakpointActivity;->busy:Z

    .line 257
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "==== "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " ===="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcn/mhook/activity/debug/BreakpointActivity;->appendLog(Ljava/lang/String;)V

    .line 258
    new-instance p1, Ljava/lang/Thread;

    new-instance v0, Lcn/mhook/activity/debug/BreakpointActivity$10;

    invoke-direct {v0, p0, p2}, Lcn/mhook/activity/debug/BreakpointActivity$10;-><init>(Lcn/mhook/activity/debug/BreakpointActivity;Ljava/lang/Runnable;)V

    invoke-direct {p1, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 269
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 46
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 47
    sget p1, Lcn/mhook/mhook/R$layout;->activity_breakpoint:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/debug/BreakpointActivity;->setContentView(I)V

    .line 48
    sget p1, Lcn/mhook/mhook/R$id;->tv_target:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/debug/BreakpointActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcn/mhook/activity/debug/BreakpointActivity;->tvTarget:Landroid/widget/TextView;

    .line 49
    sget p1, Lcn/mhook/mhook/R$id;->tv_out:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/debug/BreakpointActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcn/mhook/activity/debug/BreakpointActivity;->tvOut:Landroid/widget/TextView;

    .line 50
    sget p1, Lcn/mhook/mhook/R$id;->bp_list:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/debug/BreakpointActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lcn/mhook/activity/debug/BreakpointActivity;->bpList:Landroid/widget/LinearLayout;

    .line 51
    sget p1, Lcn/mhook/mhook/R$id;->scroll_log:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/debug/BreakpointActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ScrollView;

    iput-object p1, p0, Lcn/mhook/activity/debug/BreakpointActivity;->scrollLog:Landroid/widget/ScrollView;

    .line 52
    sget p1, Lcn/mhook/mhook/R$id;->scroll_out:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/debug/BreakpointActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ScrollView;

    iput-object p1, p0, Lcn/mhook/activity/debug/BreakpointActivity;->scrollOut:Landroid/widget/ScrollView;

    .line 54
    invoke-virtual {p0}, Lcn/mhook/activity/debug/BreakpointActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    .line 55
    const-string v0, "pkg"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcn/mhook/activity/debug/BreakpointActivity;->pkg:Ljava/lang/String;

    .line 56
    const-string v0, "name"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcn/mhook/activity/debug/BreakpointActivity;->appName:Ljava/lang/String;

    .line 57
    iget-object v0, p0, Lcn/mhook/activity/debug/BreakpointActivity;->pkg:Ljava/lang/String;

    if-nez v0, :cond_0

    .line 58
    const-string v0, ""

    iput-object v0, p0, Lcn/mhook/activity/debug/BreakpointActivity;->pkg:Ljava/lang/String;

    .line 60
    :cond_0
    iget-object v0, p0, Lcn/mhook/activity/debug/BreakpointActivity;->tvTarget:Landroid/widget/TextView;

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_1

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcn/mhook/activity/debug/BreakpointActivity;->appName:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "  \u00b7  "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v1, p0, Lcn/mhook/activity/debug/BreakpointActivity;->pkg:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_1
    iget-object p1, p0, Lcn/mhook/activity/debug/BreakpointActivity;->pkg:Ljava/lang/String;

    :goto_0
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 62
    sget p1, Lcn/mhook/mhook/R$id;->btn_back:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/debug/BreakpointActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcn/mhook/activity/debug/BreakpointActivity$1;

    invoke-direct {v0, p0}, Lcn/mhook/activity/debug/BreakpointActivity$1;-><init>(Lcn/mhook/activity/debug/BreakpointActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 68
    sget p1, Lcn/mhook/mhook/R$id;->btn_inject_all:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/debug/BreakpointActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcn/mhook/activity/debug/BreakpointActivity$2;

    invoke-direct {v0, p0}, Lcn/mhook/activity/debug/BreakpointActivity$2;-><init>(Lcn/mhook/activity/debug/BreakpointActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 74
    sget p1, Lcn/mhook/mhook/R$id;->btn_uninject:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/debug/BreakpointActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcn/mhook/activity/debug/BreakpointActivity$3;

    invoke-direct {v0, p0}, Lcn/mhook/activity/debug/BreakpointActivity$3;-><init>(Lcn/mhook/activity/debug/BreakpointActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 85
    sget p1, Lcn/mhook/mhook/R$id;->btn_readout:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/debug/BreakpointActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcn/mhook/activity/debug/BreakpointActivity$4;

    invoke-direct {v0, p0}, Lcn/mhook/activity/debug/BreakpointActivity$4;-><init>(Lcn/mhook/activity/debug/BreakpointActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 92
    invoke-direct {p0}, Lcn/mhook/activity/debug/BreakpointActivity;->refresh()V

    return-void
.end method
