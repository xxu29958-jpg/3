package com.netease.mobsec.sdk.oaid;

import android.os.Binder;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Parcel;
import android.os.RemoteException;

/* JADX INFO: loaded from: classes.dex */
public interface e extends IInterface {

    public static abstract class a extends Binder implements e {
        public static final /* synthetic */ int a = 0;

        /* JADX INFO: renamed from: com.netease.mobsec.sdk.oaid.e$a$a, reason: collision with other inner class name */
        public static class C0057a implements e {
            public IBinder a;

            public C0057a(IBinder iBinder) {
                this.a = iBinder;
            }

            @Override // com.netease.mobsec.sdk.oaid.e
            public String a(String str, String str2, String str3) throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken("com.heytap.openid.IOpenID");
                    parcelObtain.writeString(str);
                    parcelObtain.writeString(str2);
                    parcelObtain.writeString(str3);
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

    String a(String str, String str2, String str3) throws RemoteException;
}
