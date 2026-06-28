package com.xiaomi.gamecenter.sdk;

import android.content.Intent;
import android.os.Binder;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Parcel;
import android.os.RemoteException;
import com.xiaomi.gamecenter.sdk.robust.ChangeQuickRedirect;
import com.xiaomi.gamecenter.sdk.robust.MiPatchConstants;
import com.xiaomi.gamecenter.sdk.robust.PatchProxy;
import com.xiaomi.gamecenter.sdk.robust.PatchProxyResult;

/* JADX INFO: loaded from: classes3.dex */
public interface IServiceControl extends IInterface {

    public static class Default implements IServiceControl {
        public static ChangeQuickRedirect changeQuickRedirect;

        @Override // android.os.IInterface
        public IBinder asBinder() {
            return null;
        }

        @Override // com.xiaomi.gamecenter.sdk.IServiceControl
        public boolean sendCommand(String str) throws RemoteException {
            return false;
        }

        @Override // com.xiaomi.gamecenter.sdk.IServiceControl
        public void startActivity(String str, Intent intent) throws RemoteException {
        }
    }

    public static abstract class Stub extends Binder implements IServiceControl {
        private static final String DESCRIPTOR = "com.xiaomi.gamecenter.sdk.IServiceControl";
        static final int TRANSACTION_sendCommand = 2;
        static final int TRANSACTION_startActivity = 1;
        public static ChangeQuickRedirect changeQuickRedirect;

        public static class Proxy implements IServiceControl {
            public static IServiceControl a;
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

            @Override // com.xiaomi.gamecenter.sdk.IServiceControl
            public boolean sendCommand(String str) throws RemoteException {
                PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{str}, this, changeQuickRedirect, false, MiPatchConstants.MI_PATCH_FILE_END_FAIL_MD5, new Class[]{String.class}, Boolean.TYPE);
                if (patchProxyResultProxy.isSupported) {
                    return ((Boolean) patchProxyResultProxy.result).booleanValue();
                }
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(Stub.DESCRIPTOR);
                    parcelObtain.writeString(str);
                    if (!this.b.transact(2, parcelObtain, parcelObtain2, 0) && Stub.getDefaultImpl() != null) {
                        return Stub.getDefaultImpl().sendCommand(str);
                    }
                    parcelObtain2.readException();
                    return parcelObtain2.readInt() != 0;
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.xiaomi.gamecenter.sdk.IServiceControl
            public void startActivity(String str, Intent intent) throws RemoteException {
                if (PatchProxy.proxy(new Object[]{str, intent}, this, changeQuickRedirect, false, MiPatchConstants.MI_PATCH_FILE_END_SUCCESS, new Class[]{String.class, Intent.class}, Void.TYPE).isSupported) {
                    return;
                }
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(Stub.DESCRIPTOR);
                    parcelObtain.writeString(str);
                    if (intent != null) {
                        parcelObtain.writeInt(1);
                        intent.writeToParcel(parcelObtain, 0);
                    } else {
                        parcelObtain.writeInt(0);
                    }
                    if (this.b.transact(1, parcelObtain, parcelObtain2, 0) || Stub.getDefaultImpl() == null) {
                        parcelObtain2.readException();
                    } else {
                        Stub.getDefaultImpl().startActivity(str, intent);
                    }
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }
        }

        public Stub() {
            attachInterface(this, DESCRIPTOR);
        }

        public static IServiceControl asInterface(IBinder iBinder) {
            PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{iBinder}, null, changeQuickRedirect, true, MiPatchConstants.MI_PATCH_DOWNLOAD_END_SUCCESS, new Class[]{IBinder.class}, IServiceControl.class);
            if (patchProxyResultProxy.isSupported) {
                return (IServiceControl) patchProxyResultProxy.result;
            }
            if (iBinder == null) {
                return null;
            }
            IInterface iInterfaceQueryLocalInterface = iBinder.queryLocalInterface(DESCRIPTOR);
            return (iInterfaceQueryLocalInterface == null || !(iInterfaceQueryLocalInterface instanceof IServiceControl)) ? new Proxy(iBinder) : (IServiceControl) iInterfaceQueryLocalInterface;
        }

        public static IServiceControl getDefaultImpl() {
            return Proxy.a;
        }

        public static boolean setDefaultImpl(IServiceControl iServiceControl) {
            PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(new Object[]{iServiceControl}, null, changeQuickRedirect, true, MiPatchConstants.MI_PATCH_FILE_START, new Class[]{IServiceControl.class}, Boolean.TYPE);
            if (patchProxyResultProxy.isSupported) {
                return ((Boolean) patchProxyResultProxy.result).booleanValue();
            }
            if (Proxy.a != null) {
                throw new IllegalStateException("setDefaultImpl() called twice");
            }
            if (iServiceControl == null) {
                return false;
            }
            Proxy.a = iServiceControl;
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
            PatchProxyResult patchProxyResultProxy = PatchProxy.proxy(objArr, this, changeQuickRedirect2, false, MiPatchConstants.MI_PATCH_DOWNLOAD_END_FAIL, new Class[]{cls, Parcel.class, Parcel.class, cls}, Boolean.TYPE);
            if (patchProxyResultProxy.isSupported) {
                return ((Boolean) patchProxyResultProxy.result).booleanValue();
            }
            if (i == 1) {
                parcel.enforceInterface(DESCRIPTOR);
                startActivity(parcel.readString(), parcel.readInt() != 0 ? (Intent) Intent.CREATOR.createFromParcel(parcel) : null);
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
            boolean zSendCommand = sendCommand(parcel.readString());
            parcel2.writeNoException();
            parcel2.writeInt(zSendCommand ? 1 : 0);
            return true;
        }
    }

    boolean sendCommand(String str) throws RemoteException;

    void startActivity(String str, Intent intent) throws RemoteException;
}
