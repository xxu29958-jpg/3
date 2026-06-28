package com.xiaomi.gamecenter.sdk.adapter;

import android.content.Context;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.TextView;
import com.xiaomi.gamecenter.sdk.entry.PaytypeModel;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;
import com.xiaomi.gamecenter.sdk.utils.ResourceUtils;

/* JADX INFO: loaded from: classes3.dex */
public class PayAdapter extends ArrayListAdapter<PaytypeModel> {
    public static ChangeQuickRedirect changeQuickRedirect;

    public static class a {
        ImageView a;
        TextView b;

        a() {
        }
    }

    public PayAdapter(Context context) {
        super(context);
    }

    @Override // com.xiaomi.gamecenter.sdk.adapter.ArrayListAdapter, android.widget.Adapter
    public View getView(int i, View view, ViewGroup viewGroup) {
        a aVar;
        PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{new Integer(i), view, viewGroup}, this, changeQuickRedirect, false, 378, new Class[]{Integer.TYPE, View.class, ViewGroup.class}, View.class);
        if (patchProxyResultProxy.isSupported) {
            return (View) patchProxyResultProxy.result;
        }
        if (view == null || view.getTag() == null) {
            view = View.inflate(this.b, ResourceUtils.f(this.b, "mio_item_pay"), null);
            aVar = new a();
            aVar.a = (ImageView) view.findViewById(ResourceUtils.d(this.b, "iv_logo"));
            aVar.b = (TextView) view.findViewById(ResourceUtils.d(this.b, "tv_name"));
            view.setTag(aVar);
        } else {
            aVar = (a) view.getTag();
        }
        aVar.a.setImageResource(((PaytypeModel) this.a.get(i)).getLogo());
        aVar.b.setText(((PaytypeModel) this.a.get(i)).getName());
        return view;
    }
}
