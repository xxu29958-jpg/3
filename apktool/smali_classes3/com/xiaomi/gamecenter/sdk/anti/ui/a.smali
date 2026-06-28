.class public Lcom/xiaomi/gamecenter/sdk/anti/ui/a;
.super Ljava/lang/Object;


# instance fields
.field a:Ljava/lang/String;

.field b:Landroid/widget/ImageView;

.field c:Landroid/widget/TextView;

.field d:Landroid/widget/TextView;

.field e:Landroid/widget/Button;

.field f:Landroid/widget/TextView;

.field g:Landroid/widget/TextView;

.field h:Landroid/widget/TextView;

.field i:Landroid/view/View;


# direct methods
.method constructor <init>(Landroid/view/View;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "dialog_restrictive_img"

    invoke-static {v0, v1}, Lcom/xiaomi/gamecenter/sdk/ResourceUtil;->e(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/xiaomi/gamecenter/sdk/anti/ui/a;->b:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "dialog_restrictive_title"

    invoke-static {v0, v1}, Lcom/xiaomi/gamecenter/sdk/ResourceUtil;->e(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/xiaomi/gamecenter/sdk/anti/ui/a;->c:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "dialog_restrictive_content"

    invoke-static {v0, v1}, Lcom/xiaomi/gamecenter/sdk/ResourceUtil;->e(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/xiaomi/gamecenter/sdk/anti/ui/a;->d:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "dialog_restrictive_bt"

    invoke-static {v0, v1}, Lcom/xiaomi/gamecenter/sdk/ResourceUtil;->e(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/xiaomi/gamecenter/sdk/anti/ui/a;->e:Landroid/widget/Button;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "dialog_restrictive_realname"

    invoke-static {v0, v1}, Lcom/xiaomi/gamecenter/sdk/ResourceUtil;->e(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/xiaomi/gamecenter/sdk/anti/ui/a;->f:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "dialog_quit_game"

    invoke-static {v0, v1}, Lcom/xiaomi/gamecenter/sdk/ResourceUtil;->e(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/xiaomi/gamecenter/sdk/anti/ui/a;->g:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "anti_dialog_arrow"

    invoke-static {v0, v1}, Lcom/xiaomi/gamecenter/sdk/ResourceUtil;->e(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/xiaomi/gamecenter/sdk/anti/ui/a;->i:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "dialog_restrictive_sub_title"

    invoke-static {v0, v1}, Lcom/xiaomi/gamecenter/sdk/ResourceUtil;->e(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/xiaomi/gamecenter/sdk/anti/ui/a;->h:Landroid/widget/TextView;

    iget-object p1, p0, Lcom/xiaomi/gamecenter/sdk/anti/ui/a;->f:Landroid/widget/TextView;

    new-instance v0, Lcom/xiaomi/gamecenter/sdk/anti/ui/a$1;

    invoke-direct {v0, p0}, Lcom/xiaomi/gamecenter/sdk/anti/ui/a$1;-><init>(Lcom/xiaomi/gamecenter/sdk/anti/ui/a;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object p1, p0, Lcom/xiaomi/gamecenter/sdk/anti/ui/a;->g:Landroid/widget/TextView;

    new-instance v0, Lcom/xiaomi/gamecenter/sdk/anti/ui/a$2;

    invoke-direct {v0, p0}, Lcom/xiaomi/gamecenter/sdk/anti/ui/a$2;-><init>(Lcom/xiaomi/gamecenter/sdk/anti/ui/a;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method
