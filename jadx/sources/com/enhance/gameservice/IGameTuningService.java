package com.enhance.gameservice;

import android.os.Binder;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Parcel;
import android.os.RemoteException;

/* JADX INFO: loaded from: classes.dex */
public interface IGameTuningService extends IInterface {
    public static final String DESCRIPTOR = "com.enhance.gameservice.IGameTuningService";

    public static class Default implements IGameTuningService {
        @Override // android.os.IInterface
        public IBinder asBinder() {
            return null;
        }

        @Override // com.enhance.gameservice.IGameTuningService
        public int boostUp(int i) throws RemoteException {
            return 0;
        }

        @Override // com.enhance.gameservice.IGameTuningService
        public int getAbstractTemperature() throws RemoteException {
            return 0;
        }

        @Override // com.enhance.gameservice.IGameTuningService
        public int setFramePerSecond(int i) throws RemoteException {
            return 0;
        }

        @Override // com.enhance.gameservice.IGameTuningService
        public int setGamePowerSaving(boolean z) throws RemoteException {
            return 0;
        }

        @Override // com.enhance.gameservice.IGameTuningService
        public int setPreferredResolution(int i) throws RemoteException {
            return 0;
        }
    }

    int boostUp(int i) throws RemoteException;

    int getAbstractTemperature() throws RemoteException;

    int setFramePerSecond(int i) throws RemoteException;

    int setGamePowerSaving(boolean z) throws RemoteException;

    int setPreferredResolution(int i) throws RemoteException;

    public static abstract class Stub extends Binder implements IGameTuningService {
        static final int TRANSACTION_boostUp = 3;
        static final int TRANSACTION_getAbstractTemperature = 4;
        static final int TRANSACTION_setFramePerSecond = 2;
        static final int TRANSACTION_setGamePowerSaving = 5;
        static final int TRANSACTION_setPreferredResolution = 1;

        @Override // android.os.IInterface
        public IBinder asBinder() {
            return this;
        }

        public Stub() {
            attachInterface(this, IGameTuningService.DESCRIPTOR);
        }

        public static IGameTuningService asInterface(IBinder iBinder) {
            if (iBinder == null) {
                return null;
            }
            IInterface iInterfaceQueryLocalInterface = iBinder.queryLocalInterface(IGameTuningService.DESCRIPTOR);
            if (iInterfaceQueryLocalInterface != null && (iInterfaceQueryLocalInterface instanceof IGameTuningService)) {
                return (IGameTuningService) iInterfaceQueryLocalInterface;
            }
            return new Proxy(iBinder);
        }

        @Override // android.os.Binder
        public boolean onTransact(int i, Parcel parcel, Parcel parcel2, int i2) throws RemoteException {
            if (i >= 1 && i <= 16777215) {
                parcel.enforceInterface(IGameTuningService.DESCRIPTOR);
            }
            if (i == 1598968902) {
                parcel2.writeString(IGameTuningService.DESCRIPTOR);
                return true;
            }
            if (i == 1) {
                int preferredResolution = setPreferredResolution(parcel.readInt());
                parcel2.writeNoException();
                parcel2.writeInt(preferredResolution);
            } else if (i == 2) {
                int framePerSecond = setFramePerSecond(parcel.readInt());
                parcel2.writeNoException();
                parcel2.writeInt(framePerSecond);
            } else if (i == 3) {
                int iBoostUp = boostUp(parcel.readInt());
                parcel2.writeNoException();
                parcel2.writeInt(iBoostUp);
            } else if (i == 4) {
                int abstractTemperature = getAbstractTemperature();
                parcel2.writeNoException();
                parcel2.writeInt(abstractTemperature);
            } else if (i == 5) {
                int gamePowerSaving = setGamePowerSaving(parcel.readInt() != 0);
                parcel2.writeNoException();
                parcel2.writeInt(gamePowerSaving);
            } else {
                return super.onTransact(i, parcel, parcel2, i2);
            }
            return true;
        }

        private static class Proxy implements IGameTuningService {
            private IBinder mRemote;

            public String getInterfaceDescriptor() {
                return IGameTuningService.DESCRIPTOR;
            }

            Proxy(IBinder iBinder) {
                this.mRemote = iBinder;
            }

            @Override // android.os.IInterface
            public IBinder asBinder() {
                return this.mRemote;
            }

            @Override // com.enhance.gameservice.IGameTuningService
            public int setPreferredResolution(int i) throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(IGameTuningService.DESCRIPTOR);
                    parcelObtain.writeInt(i);
                    this.mRemote.transact(1, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                    return parcelObtain2.readInt();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.enhance.gameservice.IGameTuningService
            public int setFramePerSecond(int i) throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(IGameTuningService.DESCRIPTOR);
                    parcelObtain.writeInt(i);
                    this.mRemote.transact(2, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                    return parcelObtain2.readInt();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.enhance.gameservice.IGameTuningService
            public int boostUp(int i) throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(IGameTuningService.DESCRIPTOR);
                    parcelObtain.writeInt(i);
                    this.mRemote.transact(3, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                    return parcelObtain2.readInt();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.enhance.gameservice.IGameTuningService
            public int getAbstractTemperature() throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(IGameTuningService.DESCRIPTOR);
                    this.mRemote.transact(4, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                    return parcelObtain2.readInt();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.enhance.gameservice.IGameTuningService
            public int setGamePowerSaving(boolean z) throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(IGameTuningService.DESCRIPTOR);
                    parcelObtain.writeInt(z ? 1 : 0);
                    this.mRemote.transact(5, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                    return parcelObtain2.readInt();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }
        }
    }
}
