.class Lcom/bantu/trgame/HeadImgPickerActivity$1;
.super Ljava/lang/Object;
.source "HeadImgPickerActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/bantu/trgame/HeadImgPickerActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/bantu/trgame/HeadImgPickerActivity;


# direct methods
.method constructor <init>(Lcom/bantu/trgame/HeadImgPickerActivity;)V
    .locals 0

    .line 46
    iput-object p1, p0, Lcom/bantu/trgame/HeadImgPickerActivity$1;->this$0:Lcom/bantu/trgame/HeadImgPickerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 49
    new-instance p1, Landroid/content/Intent;

    const-string v0, "android.intent.action.PICK"

    const/4 v1, 0x0

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 50
    sget-object v0, Landroid/provider/MediaStore$Images$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    const-string v1, "image/*"

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    .line 51
    iget-object v0, p0, Lcom/bantu/trgame/HeadImgPickerActivity$1;->this$0:Lcom/bantu/trgame/HeadImgPickerActivity;

    const/16 v1, 0x7b

    invoke-virtual {v0, p1, v1}, Lcom/bantu/trgame/HeadImgPickerActivity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method
