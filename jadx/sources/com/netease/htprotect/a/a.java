package com.netease.htprotect.a;

import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.ServiceConnection;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Looper;
import android.os.Parcel;
import android.os.RemoteException;
import java.io.IOException;
import java.util.concurrent.LinkedBlockingQueue;
import java.util.concurrent.TimeUnit;

/* JADX INFO: loaded from: classes.dex */
public final class a {

    /* JADX INFO: renamed from: com.netease.htprotect.a.a$a, reason: collision with other inner class name */
    static final class ServiceConnectionC0046a implements ServiceConnection {
        boolean b = false;
        final LinkedBlockingQueue<IBinder> c = new LinkedBlockingQueue<>(1);
        long a = 2000;

        private IBinder a() throws InterruptedException {
            if (this.b) {
                throw new IllegalStateException();
            }
            this.b = true;
            return this.c.poll(this.a, TimeUnit.MILLISECONDS);
        }

        @Override // android.content.ServiceConnection
        public final void onServiceConnected(ComponentName componentName, IBinder iBinder) {
            try {
                this.c.put(iBinder);
            } catch (InterruptedException unused) {
            }
        }

        @Override // android.content.ServiceConnection
        public final void onServiceDisconnected(ComponentName componentName) {
        }
    }

    public static final class b {
        final String a;
        final boolean b;

        b(String str, boolean z) {
            this.a = str;
            this.b = z;
        }

        private String a() {
            return this.a;
        }

        private boolean b() {
            return this.b;
        }
    }

    static final class c implements IInterface {
        private final IBinder a;

        public c(IBinder iBinder) {
            this.a = iBinder;
        }

        public final String a() throws RemoteException {
            Parcel parcelObtain = Parcel.obtain();
            Parcel parcelObtain2 = Parcel.obtain();
            try {
                parcelObtain.writeInterfaceToken("com.google.android.gms.ads.identifier.internal.IAdvertisingIdService");
                this.a.transact(1, parcelObtain, parcelObtain2, 0);
                parcelObtain2.readException();
                return parcelObtain2.readString();
            } finally {
                parcelObtain2.recycle();
                parcelObtain.recycle();
            }
        }

        @Override // android.os.IInterface
        public final IBinder asBinder() {
            return this.a;
        }

        public final boolean b() throws RemoteException {
            Parcel parcelObtain = Parcel.obtain();
            Parcel parcelObtain2 = Parcel.obtain();
            try {
                parcelObtain.writeInterfaceToken("com.google.android.gms.ads.identifier.internal.IAdvertisingIdService");
                parcelObtain.writeInt(1);
                this.a.transact(2, parcelObtain, parcelObtain2, 0);
                parcelObtain2.readException();
                return parcelObtain2.readInt() != 0;
            } finally {
                parcelObtain2.recycle();
                parcelObtain.recycle();
            }
        }
    }

    public static String a(Context context) {
        try {
            b bVarB = b(context);
            if (bVarB.b) {
                return bVarB.a;
            }
        } catch (Exception unused) {
        }
        return null;
    }

    private static b b(Context context) throws Exception {
        if (Looper.myLooper() == Looper.getMainLooper()) {
            throw new IllegalStateException("Google Play Services info can't be accessed from the main thread");
        }
        context.getPackageManager().getPackageInfo("com.android.vending", 0);
        ServiceConnectionC0046a serviceConnectionC0046a = new ServiceConnectionC0046a();
        Intent intent = new Intent("com.google.android.gms.ads.identifier.service.START");
        intent.setPackage("com.google.android.gms");
        try {
            if (!context.bindService(intent, serviceConnectionC0046a, 1)) {
                throw new IOException("Google Play connection failed");
            }
            try {
                if (serviceConnectionC0046a.b) {
                    throw new IllegalStateException();
                }
                serviceConnectionC0046a.b = true;
                c cVar = new c(serviceConnectionC0046a.c.poll(serviceConnectionC0046a.a, TimeUnit.MILLISECONDS));
                return new b(cVar.a(), cVar.b());
            } catch (Exception e) {
                throw e;
            }
        } finally {
            context.unbindService(serviceConnectionC0046a);
        }
    }
}
