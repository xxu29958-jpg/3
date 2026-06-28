package com.bantuxiaomi.apiadapter.channel.check;

import android.app.Dialog;
import android.content.DialogInterface;
import android.view.View;
import android.widget.Button;

/* JADX INFO: loaded from: classes.dex */
public abstract class AlertDialog extends Dialog {
    private Button closeButton;

    public abstract void onDismiss();

    public AlertDialog(e layout) {
        super(layout.getContext(), layout.getContext().getResources().getIdentifier("qk_game_style_loading", "style", layout.getContext().getPackageName()));
        setContentView(layout, layout.getMyLayoutParams());
        init();
    }

    public void init() {
        this.closeButton = (Button) findViewById(10004);
        if (this.closeButton != null) {
            this.closeButton.setOnClickListener(new View.OnClickListener() { // from class: com.bantuxiaomi.apiadapter.channel.check.AlertDialog.1
                @Override // android.view.View.OnClickListener
                public final void onClick(View arg0) {
                    AlertDialog.this.onDismiss();
                    AlertDialog.this.dismiss();
                }
            });
        }
        setOnCancelListener(new DialogInterface.OnCancelListener() { // from class: com.bantuxiaomi.apiadapter.channel.check.AlertDialog.2
            @Override // android.content.DialogInterface.OnCancelListener
            public final void onCancel(DialogInterface arg0) {
                AlertDialog.this.onDismiss();
            }
        });
    }

    @Override // android.app.Dialog
    public void show() {
        super.show();
    }
}
