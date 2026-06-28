package com.bantuxiaomi.apiadapter.undefined;

import android.app.Activity;
import android.util.Log;
import com.bantuxiaomi.BaseCallBack;
import com.bantuxiaomi.apiadapter.IExtendAdapter;

/* JADX INFO: loaded from: classes.dex */
public class ExtendAdapter implements IExtendAdapter {
    private final String a = "quicksdk apiadapter.undefined";

    @Override // com.bantuxiaomi.apiadapter.IExtendAdapter
    public String callFunction(Activity activity, int funcType) {
        Log.d("quicksdk apiadapter.undefined", "callFunction funcType:" + funcType);
        return "";
    }

    @Override // com.bantuxiaomi.apiadapter.IExtendAdapter
    public void callFunctionWithParams(Activity activity, int funcType, Object... infos) {
        Log.d("quicksdk apiadapter.undefined", "callFunctionWithParams funcType:" + funcType);
    }

    @Override // com.bantuxiaomi.apiadapter.IExtendAdapter
    public void callFunctionWithParamsCallBack(Activity activity, int funcType, BaseCallBack callBack, Object... infos) {
        Log.d("quicksdk apiadapter.undefined", "callFunctionWithParamsCallBack funcType:" + funcType);
    }

    @Override // com.bantuxiaomi.apiadapter.IExtendAdapter
    public boolean isFunctionSupported(int funcType) {
        Log.d("quicksdk apiadapter.undefined", "isSupportedFunc funcType:" + funcType);
        return false;
    }
}
