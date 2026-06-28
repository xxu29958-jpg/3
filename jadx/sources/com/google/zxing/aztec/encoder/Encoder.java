package com.google.zxing.aztec.encoder;

import com.google.zxing.common.BitArray;
import com.google.zxing.common.BitMatrix;
import com.google.zxing.common.reedsolomon.GenericGF;
import com.google.zxing.common.reedsolomon.ReedSolomonEncoder;
import com.xiaomi.gamecenter.sdk.robust.MiPatchConstants;

/* JADX INFO: loaded from: classes3.dex */
public final class Encoder {
    public static final int DEFAULT_AZTEC_LAYERS = 0;
    public static final int DEFAULT_EC_PERCENT = 33;
    private static final int MAX_NB_BITS = 32;
    private static final int MAX_NB_BITS_COMPACT = 4;
    private static final int[] WORD_SIZE = {4, 6, 6, 8, 8, 8, 8, 8, 8, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 10, 12, 12, 12, 12, 12, 12, 12, 12, 12, 12};

    private static int totalBitsInLayer(int i, boolean z) {
        return ((z ? 88 : MiPatchConstants.MI_PATCH_DOWNLOAD_START) + (i * 16)) * i;
    }

    private Encoder() {
    }

    public static AztecCode encode(byte[] bArr) {
        return encode(bArr, 33, 0);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static AztecCode encode(byte[] bArr, int i, int i2) {
        BitArray bitArrayStuffBits;
        boolean z;
        int iAbs;
        int i3;
        int i4;
        int i5;
        int i6;
        int i7;
        BitArray bitArrayEncode = new HighLevelEncoder(bArr).encode();
        int size = ((bitArrayEncode.getSize() * i) / 100) + 11;
        int size2 = bitArrayEncode.getSize() + size;
        int i8 = 4;
        int i9 = 0;
        int i10 = 1;
        if (i2 != 0) {
            boolean z2 = i2 < 0;
            iAbs = Math.abs(i2);
            if (iAbs > (z2 ? 4 : 32)) {
                throw new IllegalArgumentException(String.format("Illegal value %s for layers", Integer.valueOf(i2)));
            }
            i3 = totalBitsInLayer(iAbs, z2);
            i4 = WORD_SIZE[iAbs];
            int i11 = i3 - (i3 % i4);
            bitArrayStuffBits = stuffBits(bitArrayEncode, i4);
            z = z2;
            if (bitArrayStuffBits.getSize() + size > i11) {
                throw new IllegalArgumentException("Data to large for user specified layer");
            }
            if (z2) {
                z = z2;
                if (bitArrayStuffBits.getSize() > i4 * 64) {
                    throw new IllegalArgumentException("Data to large for user specified layer");
                }
            }
        } else {
            BitArray bitArrayStuffBits2 = null;
            int i12 = 0;
            int i13 = 0;
            while (i12 <= 32) {
                boolean z3 = i12 <= 3 ? i10 : i9;
                int i14 = z3 != 0 ? i12 + 1 : i12;
                int i15 = totalBitsInLayer(i14, z3);
                if (size2 > i15) {
                    i5 = i10;
                } else {
                    int i16 = WORD_SIZE[i14];
                    if (i13 != i16) {
                        bitArrayStuffBits2 = stuffBits(bitArrayEncode, i16);
                    } else {
                        i16 = i13;
                    }
                    int i17 = i15 - (i15 % i16);
                    if ((z3 == 0 || bitArrayStuffBits2.getSize() <= i16 * 64) && bitArrayStuffBits2.getSize() + size <= i17) {
                        bitArrayStuffBits = bitArrayStuffBits2;
                        z = z3;
                        iAbs = i14;
                        i3 = i15;
                        i4 = i16;
                    } else {
                        i5 = i10;
                        i13 = i16;
                    }
                }
                i12++;
                i10 = i5;
                i8 = 4;
                i9 = 0;
            }
            throw new IllegalArgumentException("Data too large for an Aztec code");
        }
        BitArray bitArrayGenerateCheckWords = generateCheckWords(bitArrayStuffBits, i3, i4);
        int size3 = bitArrayStuffBits.getSize() / i4;
        BitArray bitArrayGenerateModeMessage = generateModeMessage(z, iAbs, size3);
        int i18 = iAbs * 4;
        int i19 = z ? i18 + 11 : i18 + 14;
        int[] iArr = new int[i19];
        int i20 = 2;
        if (z) {
            for (int i21 = i9; i21 < i19; i21++) {
                iArr[i21] = i21;
            }
            i6 = i19;
        } else {
            int i22 = i19 / 2;
            i6 = i19 + 1 + (((i22 - 1) / 15) * 2);
            int i23 = i6 / 2;
            for (int i24 = i9; i24 < i22; i24++) {
                iArr[(i22 - i24) - 1] = (i23 - r15) - 1;
                iArr[i22 + i24] = (i24 / 15) + i24 + i23 + i10;
            }
        }
        BitMatrix bitMatrix = new BitMatrix(i6);
        int i25 = i9;
        int i26 = i25;
        while (i25 < iAbs) {
            int i27 = (iAbs - i25) * i8;
            int i28 = z ? i27 + 9 : i27 + 12;
            int i29 = i9;
            while (i29 < i28) {
                int i30 = i29 * 2;
                while (i9 < i20) {
                    int i31 = i10;
                    if (bitArrayGenerateCheckWords.get(i26 + i30 + i9)) {
                        int i32 = i25 * 2;
                        i7 = i20;
                        bitMatrix.set(iArr[i32 + i9], iArr[i32 + i29]);
                    } else {
                        i7 = i20;
                    }
                    if (bitArrayGenerateCheckWords.get((i28 * 2) + i26 + i30 + i9)) {
                        int i33 = i25 * 2;
                        bitMatrix.set(iArr[i33 + i29], iArr[((i19 - 1) - i33) - i9]);
                    }
                    if (bitArrayGenerateCheckWords.get((i28 * 4) + i26 + i30 + i9)) {
                        int i34 = (i19 - 1) - (i25 * 2);
                        bitMatrix.set(iArr[i34 - i9], iArr[i34 - i29]);
                    }
                    if (bitArrayGenerateCheckWords.get((i28 * 6) + i26 + i30 + i9)) {
                        int i35 = i25 * 2;
                        bitMatrix.set(iArr[((i19 - 1) - i35) - i29], iArr[i35 + i9]);
                    }
                    i9++;
                    i20 = i7;
                    i10 = i31;
                }
                i29++;
                i9 = 0;
            }
            i26 += i28 * 8;
            i25++;
            i8 = 4;
            i9 = 0;
        }
        drawModeMessage(bitMatrix, z, i6, bitArrayGenerateModeMessage);
        if (z) {
            drawBullsEye(bitMatrix, i6 / 2, 5);
        } else {
            int i36 = i6 / 2;
            drawBullsEye(bitMatrix, i36, 7);
            int i37 = 0;
            int i38 = 0;
            while (i38 < (i19 / 2) - 1) {
                for (int i39 = i36 & 1; i39 < i6; i39 += 2) {
                    int i40 = i36 - i37;
                    bitMatrix.set(i40, i39);
                    int i41 = i36 + i37;
                    bitMatrix.set(i41, i39);
                    bitMatrix.set(i39, i40);
                    bitMatrix.set(i39, i41);
                }
                i38 += 15;
                i37 += 16;
            }
        }
        AztecCode aztecCode = new AztecCode();
        aztecCode.setCompact(z);
        aztecCode.setSize(i6);
        aztecCode.setLayers(iAbs);
        aztecCode.setCodeWords(size3);
        aztecCode.setMatrix(bitMatrix);
        return aztecCode;
    }

    private static void drawBullsEye(BitMatrix bitMatrix, int i, int i2) {
        for (int i3 = 0; i3 < i2; i3 += 2) {
            int i4 = i - i3;
            int i5 = i4;
            while (true) {
                int i6 = i + i3;
                if (i5 <= i6) {
                    bitMatrix.set(i5, i4);
                    bitMatrix.set(i5, i6);
                    bitMatrix.set(i4, i5);
                    bitMatrix.set(i6, i5);
                    i5++;
                }
            }
        }
        int i7 = i - i2;
        bitMatrix.set(i7, i7);
        int i8 = i7 + 1;
        bitMatrix.set(i8, i7);
        bitMatrix.set(i7, i8);
        int i9 = i + i2;
        bitMatrix.set(i9, i7);
        bitMatrix.set(i9, i8);
        bitMatrix.set(i9, i9 - 1);
    }

    static BitArray generateModeMessage(boolean z, int i, int i2) {
        BitArray bitArray = new BitArray();
        if (z) {
            bitArray.appendBits(i - 1, 2);
            bitArray.appendBits(i2 - 1, 6);
            return generateCheckWords(bitArray, 28, 4);
        }
        bitArray.appendBits(i - 1, 5);
        bitArray.appendBits(i2 - 1, 11);
        return generateCheckWords(bitArray, 40, 4);
    }

    private static void drawModeMessage(BitMatrix bitMatrix, boolean z, int i, BitArray bitArray) {
        int i2 = i / 2;
        int i3 = 0;
        if (z) {
            while (i3 < 7) {
                int i4 = (i2 - 3) + i3;
                if (bitArray.get(i3)) {
                    bitMatrix.set(i4, i2 - 5);
                }
                if (bitArray.get(i3 + 7)) {
                    bitMatrix.set(i2 + 5, i4);
                }
                if (bitArray.get(20 - i3)) {
                    bitMatrix.set(i4, i2 + 5);
                }
                if (bitArray.get(27 - i3)) {
                    bitMatrix.set(i2 - 5, i4);
                }
                i3++;
            }
            return;
        }
        while (i3 < 10) {
            int i5 = (i2 - 5) + i3 + (i3 / 5);
            if (bitArray.get(i3)) {
                bitMatrix.set(i5, i2 - 7);
            }
            if (bitArray.get(i3 + 10)) {
                bitMatrix.set(i2 + 7, i5);
            }
            if (bitArray.get(29 - i3)) {
                bitMatrix.set(i5, i2 + 7);
            }
            if (bitArray.get(39 - i3)) {
                bitMatrix.set(i2 - 7, i5);
            }
            i3++;
        }
    }

    private static BitArray generateCheckWords(BitArray bitArray, int i, int i2) {
        int size = bitArray.getSize() / i2;
        ReedSolomonEncoder reedSolomonEncoder = new ReedSolomonEncoder(getGF(i2));
        int i3 = i / i2;
        int[] iArrBitsToWords = bitsToWords(bitArray, i2, i3);
        reedSolomonEncoder.encode(iArrBitsToWords, i3 - size);
        BitArray bitArray2 = new BitArray();
        bitArray2.appendBits(0, i % i2);
        for (int i4 : iArrBitsToWords) {
            bitArray2.appendBits(i4, i2);
        }
        return bitArray2;
    }

    private static int[] bitsToWords(BitArray bitArray, int i, int i2) {
        int[] iArr = new int[i2];
        int size = bitArray.getSize() / i;
        for (int i3 = 0; i3 < size; i3++) {
            int i4 = 0;
            for (int i5 = 0; i5 < i; i5++) {
                i4 |= bitArray.get((i3 * i) + i5) ? 1 << ((i - i5) - 1) : 0;
            }
            iArr[i3] = i4;
        }
        return iArr;
    }

    private static GenericGF getGF(int i) {
        if (i == 4) {
            return GenericGF.AZTEC_PARAM;
        }
        if (i == 6) {
            return GenericGF.AZTEC_DATA_6;
        }
        if (i == 8) {
            return GenericGF.AZTEC_DATA_8;
        }
        if (i == 10) {
            return GenericGF.AZTEC_DATA_10;
        }
        if (i != 12) {
            return null;
        }
        return GenericGF.AZTEC_DATA_12;
    }

    static BitArray stuffBits(BitArray bitArray, int i) {
        BitArray bitArray2 = new BitArray();
        int size = bitArray.getSize();
        int i2 = (1 << i) - 2;
        int i3 = 0;
        while (i3 < size) {
            int i4 = 0;
            for (int i5 = 0; i5 < i; i5++) {
                int i6 = i3 + i5;
                if (i6 >= size || bitArray.get(i6)) {
                    i4 |= 1 << ((i - 1) - i5);
                }
            }
            int i7 = i4 & i2;
            if (i7 == i2) {
                bitArray2.appendBits(i7, i);
            } else if (i7 == 0) {
                bitArray2.appendBits(i4 | 1, i);
            } else {
                bitArray2.appendBits(i4, i);
                i3 += i;
            }
            i3--;
            i3 += i;
        }
        return bitArray2;
    }
}
