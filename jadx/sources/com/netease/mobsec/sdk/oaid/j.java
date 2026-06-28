package com.netease.mobsec.sdk.oaid;

import android.os.Binder;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Parcel;
import android.os.RemoteException;
import com.alipay.sdk.m.k0.a;

/* JADX INFO: loaded from: classes.dex */
public interface j extends IInterface {

    public static abstract class a extends Binder implements j {
        public static final /* synthetic */ int a = 0;

        /* JADX INFO: renamed from: com.netease.mobsec.sdk.oaid.j$a$a, reason: collision with other inner class name */
        public static class C0058a implements j {
            public IBinder a;

            public C0058a(IBinder iBinder) {
                this.a = iBinder;
            }

            @Override // com.netease.mobsec.sdk.oaid.j
            public String a() throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(a.AbstractBinderC0023a.a);
                    if (!this.a.transact(1, parcelObtain, parcelObtain2, 0)) {
                        int i = a.a;
                    }
                    parcelObtain2.readException();
                    return parcelObtain2.readString();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // android.os.IInterface
            public IBinder asBinder() {
                return this.a;
            }
        }
    }

    String a() throws RemoteException;
}
