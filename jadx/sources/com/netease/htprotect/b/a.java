package com.netease.htprotect.b;

import android.os.Binder;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Parcel;
import android.os.RemoteException;

/* JADX INFO: loaded from: classes.dex */
public interface a extends IInterface {

    /* JADX INFO: renamed from: com.netease.htprotect.b.a$a, reason: collision with other inner class name */
    public static class C0047a implements a {
        @Override // com.netease.htprotect.b.a
        public final boolean a() throws RemoteException {
            return false;
        }

        @Override // android.os.IInterface
        public final IBinder asBinder() {
            return null;
        }

        @Override // com.netease.htprotect.b.a
        public final void b() throws RemoteException {
        }
    }

    public static abstract class b extends Binder implements a {
        static final int a = 1;
        static final int b = 2;
        private static final String c = "com.netease.htprotect.bundle.IRootCheckInterface";

        /* JADX INFO: renamed from: com.netease.htprotect.b.a$b$a, reason: collision with other inner class name */
        static class C0048a implements a {
            public static a a;
            private IBinder b;

            C0048a(IBinder iBinder) {
                this.b = iBinder;
            }

            private static String c() {
                return b.c;
            }

            @Override // com.netease.htprotect.b.a
            public final boolean a() throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(b.c);
                    if (!this.b.transact(1, parcelObtain, parcelObtain2, 0) && b.c() != null) {
                        return b.c().a();
                    }
                    parcelObtain2.readException();
                    return parcelObtain2.readInt() != 0;
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // android.os.IInterface
            public final IBinder asBinder() {
                return this.b;
            }

            @Override // com.netease.htprotect.b.a
            public final void b() throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(b.c);
                    if (this.b.transact(2, parcelObtain, parcelObtain2, 0) || b.c() == null) {
                        parcelObtain2.readException();
                    } else {
                        b.c().b();
                    }
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }
        }

        public b() {
            attachInterface(this, c);
        }

        private static a a(IBinder iBinder) {
            if (iBinder == null) {
                return null;
            }
            IInterface iInterfaceQueryLocalInterface = iBinder.queryLocalInterface(c);
            return (iInterfaceQueryLocalInterface == null || !(iInterfaceQueryLocalInterface instanceof a)) ? new C0048a(iBinder) : (a) iInterfaceQueryLocalInterface;
        }

        private static boolean a(a aVar) {
            if (C0048a.a != null) {
                throw new IllegalStateException("setDefaultImpl() called twice");
            }
            if (aVar == null) {
                return false;
            }
            C0048a.a = aVar;
            return true;
        }

        public static a c() {
            return C0048a.a;
        }

        @Override // android.os.IInterface
        public IBinder asBinder() {
            return this;
        }

        @Override // android.os.Binder
        public boolean onTransact(int i, Parcel parcel, Parcel parcel2, int i2) throws RemoteException {
            if (i == 1) {
                parcel.enforceInterface(c);
                boolean zA = a();
                parcel2.writeNoException();
                parcel2.writeInt(zA ? 1 : 0);
                return true;
            }
            if (i != 2) {
                if (i != 1598968902) {
                    return super.onTransact(i, parcel, parcel2, i2);
                }
                parcel2.writeString(c);
                return true;
            }
            parcel.enforceInterface(c);
            b();
            parcel2.writeNoException();
            return true;
        }
    }

    boolean a() throws RemoteException;

    void b() throws RemoteException;
}
