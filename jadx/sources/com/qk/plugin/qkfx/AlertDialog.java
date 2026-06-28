package com.qk.plugin.qkfx;

import android.app.Activity;
import android.app.Dialog;
import android.content.DialogInterface;
import android.view.KeyEvent;
import android.view.View;
import android.widget.Button;

/* JADX INFO: loaded from: classes2.dex */
public class AlertDialog extends Dialog {
    private Button closeButton;
    private Activity mActivity;

    public AlertDialog(Activity activity) {
        super(activity, activity.getResources().getIdentifier("qk_game_style_loading", "style", activity.getPackageName()));
        this.mActivity = activity;
        setCancelable(false);
        setOnCancelListener(new DialogInterface.OnCancelListener() { // from class: com.qk.plugin.qkfx.AlertDialog.1
            @Override // android.content.DialogInterface.OnCancelListener
            public void onCancel(DialogInterface arg0) {
            }
        });
        setOnKeyListener(new DialogInterface.OnKeyListener() { // from class: com.qk.plugin.qkfx.AlertDialog.2
            @Override // android.content.DialogInterface.OnKeyListener
            public boolean onKey(DialogInterface arg0, int arg1, KeyEvent arg2) {
                return false;
            }
        });
        AlertDialogLayout dialogLayout = new AlertDialogLayout(activity);
        setContentView(dialogLayout, dialogLayout.getMyLayoutParams());
        this.closeButton = (Button) findViewById(10004);
        if (this.closeButton != null) {
            this.closeButton.setOnClickListener(new View.OnClickListener() { // from class: com.qk.plugin.qkfx.AlertDialog.3
                @Override // android.view.View.OnClickListener
                public void onClick(View arg0) {
                    AlertDialog.this.dismiss();
                    AlertDialog.this.mActivity.finish();
                    System.exit(0);
                }
            });
        }
    }

    @Override // android.app.Dialog
    public void show() {
        super.show();
    }
}
