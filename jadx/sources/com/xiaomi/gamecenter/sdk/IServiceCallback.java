package com.xiaomi.gamecenter.sdk;

import android.os.Binder;
import android.os.Bundle;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Parcel;
import android.os.RemoteException;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.MiPatchConstants;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;

/* JADX INFO: loaded from: classes3.dex */
public interface IServiceCallback extends IInterface {

    public static class Default implements IServiceCallback {
        public static ChangeQuickRedirect changeQuickRedirect;

        @Override // android.os.IInterface
        public IBinder asBinder() {
            return null;
        }

        @Override // com.xiaomi.gamecenter.sdk.IServiceCallback
        public void startActivity(String str, String str2, Bundle bundle) throws RemoteException {
        }

        @Override // com.xiaomi.gamecenter.sdk.IServiceCallback
        public int startActivityForResult(String str, String str2, Bundle bundle) throws RemoteException {
            return 0;
        }
    }

    public static abstract class Stub extends Binder implements IServiceCallback {
        private static final String DESCRIPTOR = "com.xiaomi.gamecenter.sdk.IServiceCallback";
        static final int TRANSACTION_startActivity = 1;
        static final int TRANSACTION_startActivityForResult = 2;
        public static ChangeQuickRedirect changeQuickRedirect;

        public static class Proxy implements IServiceCallback {
            public static IServiceCallback a;
            public static ChangeQuickRedirect changeQuickRedirect;
            private IBinder b;

            Proxy(IBinder iBinder) {
                this.b = iBinder;
            }

            public String a() {
                return Stub.DESCRIPTOR;
            }

            @Override // android.os.IInterface
            public IBinder asBinder() {
                return this.b;
            }

            @Override // com.xiaomi.gamecenter.sdk.IServiceCallback
            public void startActivity(String str, String str2, Bundle bundle) throws RemoteException {
                if (PatchProxy.proxy(new Object[]{str, str2, bundle}, this, changeQuickRedirect, false, 111, new Class[]{String.class, String.class, Bundle.class}, Void.TYPE).isSupported) {
                    return;
                }
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(Stub.DESCRIPTOR);
                    parcelObtain.writeString(str);
                    parcelObtain.writeString(str2);
                    if (bundle != null) {
                        parcelObtain.writeInt(1);
                        bundle.writeToParcel(parcelObtain, 0);
                    } else {
                        parcelObtain.writeInt(0);
                    }
                    if (this.b.transact(1, parcelObtain, parcelObtain2, 0) || Stub.getDefaultImpl() == null) {
                        parcelObtain2.readException();
                    } else {
                        Stub.getDefaultImpl().startActivity(str, str2, bundle);
                    }
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.xiaomi.gamecenter.sdk.IServiceCallback
            public int startActivityForResult(String str, String str2, Bundle bundle) throws RemoteException {
                PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str, str2, bundle}, this, changeQuickRedirect, false, MiPatchConstants.MI_PATCH_DOWNLOAD_START, new Class[]{String.class, String.class, Bundle.class}, Integer.TYPE);
                if (patchProxyResultProxy.isSupported) {
                    return ((Integer) patchProxyResultProxy.result).intValue();
                }
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(Stub.DESCRIPTOR);
                    parcelObtain.writeString(str);
                    parcelObtain.writeString(str2);
                    if (bundle != null) {
                        parcelObtain.writeInt(1);
                        bundle.writeToParcel(parcelObtain, 0);
                    } else {
                        parcelObtain.writeInt(0);
                    }
                    if (!this.b.transact(2, parcelObtain, parcelObtain2, 0) && Stub.getDefaultImpl() != null) {
                        return Stub.getDefaultImpl().startActivityForResult(str, str2, bundle);
                    }
                    parcelObtain2.readException();
                    return parcelObtain2.readInt();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }
        }

        public Stub() {
            attachInterface(this, DESCRIPTOR);
        }

        public static IServiceCallback asInterface(IBinder iBinder) {
            PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{iBinder}, null, changeQuickRedirect, true, 108, new Class[]{IBinder.class}, IServiceCallback.class);
            if (patchProxyResultProxy.isSupported) {
                return (IServiceCallback) patchProxyResultProxy.result;
            }
            if (iBinder == null) {
                return null;
            }
            IInterface iInterfaceQueryLocalInterface = iBinder.queryLocalInterface(DESCRIPTOR);
            return (iInterfaceQueryLocalInterface == null || !(iInterfaceQueryLocalInterface instanceof IServiceCallback)) ? new Proxy(iBinder) : (IServiceCallback) iInterfaceQueryLocalInterface;
        }

        public static IServiceCallback getDefaultImpl() {
            return Proxy.a;
        }

        public static boolean setDefaultImpl(IServiceCallback iServiceCallback) {
            PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{iServiceCallback}, null, changeQuickRedirect, true, 110, new Class[]{IServiceCallback.class}, Boolean.TYPE);
            if (patchProxyResultProxy.isSupported) {
                return ((Boolean) patchProxyResultProxy.result).booleanValue();
            }
            if (Proxy.a != null) {
                throw new IllegalStateException("setDefaultImpl() called twice");
            }
            if (iServiceCallback == null) {
                return false;
            }
            Proxy.a = iServiceCallback;
            return true;
        }

        @Override // android.os.IInterface
        public IBinder asBinder() {
            return this;
        }

        @Override // android.os.Binder
        public boolean onTransact(int i, Parcel parcel, Parcel parcel2, int i2) throws RemoteException {
            Object[] objArr = {new Integer(i), parcel, parcel2, new Integer(i2)};
            ChangeQuickRedirect changeQuickRedirect2 = changeQuickRedirect;
            Class cls = Integer.TYPE;
            PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(objArr, this, changeQuickRedirect2, false, 109, new Class[]{cls, Parcel.class, Parcel.class, cls}, Boolean.TYPE);
            if (patchProxyResultProxy.isSupported) {
                return ((Boolean) patchProxyResultProxy.result).booleanValue();
            }
            if (i == 1) {
                parcel.enforceInterface(DESCRIPTOR);
                startActivity(parcel.readString(), parcel.readString(), parcel.readInt() != 0 ? (Bundle) Bundle.CREATOR.createFromParcel(parcel) : null);
                parcel2.writeNoException();
                return true;
            }
            if (i != 2) {
                if (i != 1598968902) {
                    return super.onTransact(i, parcel, parcel2, i2);
                }
                parcel2.writeString(DESCRIPTOR);
                return true;
            }
            parcel.enforceInterface(DESCRIPTOR);
            int iStartActivityForResult = startActivityForResult(parcel.readString(), parcel.readString(), parcel.readInt() != 0 ? (Bundle) Bundle.CREATOR.createFromParcel(parcel) : null);
            parcel2.writeNoException();
            parcel2.writeInt(iStartActivityForResult);
            return true;
        }
    }

    void startActivity(String str, String str2, Bundle bundle) throws RemoteException;

    int startActivityForResult(String str, String str2, Bundle bundle) throws RemoteException;
}
