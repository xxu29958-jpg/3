package com.bantuxiaomi.apiadapter.channel.check;

import android.content.Context;
import android.view.View;
import android.view.ViewGroup;
import android.widget.BaseAdapter;
import android.widget.TextView;
import java.util.List;
import java.util.Map;

/* JADX INFO: compiled from: ActionBoxListAdapter.java */
/* JADX INFO: loaded from: classes.dex */
public final class b extends BaseAdapter {
    private List<Map<String, Object>> a;
    private Context b;

    public b(Context context, List<Map<String, Object>> data) {
        this.a = data;
        this.b = context;
    }

    @Override // android.widget.Adapter
    public final int getCount() {
        return this.a.size();
    }

    @Override // android.widget.Adapter
    public final Object getItem(int arg0) {
        return this.a.get(arg0);
    }

    @Override // android.widget.Adapter
    public final long getItemId(int arg0) {
        return arg0;
    }

    @Override // android.widget.Adapter
    public final View getView(int position, View convertView, ViewGroup parent) {
        if (convertView == null) {
            View convertView2 = new c(this.b);
            TextView actionName = (TextView) convertView2.findViewById(1000);
            TextView actionDes = (TextView) convertView2.findViewById(1001);
            actionName.setText(this.a.get(position).get("actionName").toString());
            actionDes.setText(this.a.get(position).get("actionDes").toString());
            return convertView2;
        }
        return convertView;
    }
}
