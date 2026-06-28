package com.bantuxiaomi.apiadapter.channel.check;

import android.content.Context;
import android.widget.LinearLayout;
import android.widget.TextView;
import cz.msebera.android.httpclient.HttpStatus;
import java.util.List;

/* JADX INFO: compiled from: WarnAlertDialogLayout.java */
/* JADX INFO: loaded from: classes.dex */
public final class ab extends e {
    private j a;
    private TextView b;

    public ab(Context context) {
        super(context);
        this.a = new j(context);
        addView(getTitle("发现接入问题"));
        this.b = getContent("");
        this.b.setLineSpacing(1.0f, 1.2f);
        this.b.setLayoutParams(this.a.a(-1, -2, 20, 6, 20, 16));
        addView(this.b);
    }

    private void a(String str) {
        this.b.setText(str);
    }

    public final void a(List<String> problems) {
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < problems.size(); i++) {
            if (i != problems.size() - 1) {
                sb.append(String.valueOf(i + 1) + "、").append(problems.get(i)).append("；\n");
            } else {
                sb.append(String.valueOf(i + 1) + "、").append(problems.get(i)).append("。");
            }
        }
        this.b.setText(sb.toString());
    }

    @Override // com.bantuxiaomi.apiadapter.channel.check.e
    public final LinearLayout.LayoutParams getMyLayoutParams() {
        return this.a.a(HttpStatus.SC_MULTIPLE_CHOICES, -2);
    }
}
