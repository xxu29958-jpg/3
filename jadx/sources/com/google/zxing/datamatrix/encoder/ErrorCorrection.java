package com.google.zxing.datamatrix.encoder;

import com.xiaomi.gamecenter.sdk.hy.dj.config.ResultCode;
import com.xiaomi.gamecenter.sdk.pay.ReportCode;
import com.xiaomi.gamecenter.sdk.report.SDefine;
import com.xiaomi.gamecenter.sdk.robust.MiPatchConstants;
import cz.msebera.android.httpclient.HttpStatus;

/* JADX INFO: loaded from: classes3.dex */
public final class ErrorCorrection {
    private static final int MODULO_VALUE = 301;
    private static final int[] FACTOR_SETS = {5, 7, 10, 11, 12, 14, 18, 20, 24, 28, 36, 42, 48, 56, 62, 68};
    private static final int[][] FACTORS = {new int[]{228, 48, 15, 111, 62}, new int[]{23, 68, 144, SDefine.gV, 240, 92, 254}, new int[]{28, 24, ResultCode.A, 166, SDefine.jc, 248, MiPatchConstants.MI_PATCH_FILE_END_SUCCESS, 255, 110, 61}, new int[]{ResultCode.q, 138, 205, 12, 194, ResultCode.j, 39, 245, 60, 97, 120}, new int[]{41, ReportCode.b, 158, 91, 61, 42, 142, SDefine.iX, 97, ResultCode.t, 100, 242}, new int[]{156, 97, ResultCode.H, 252, 95, 9, 157, 119, 138, 45, 18, ResultCode.B, 83, ResultCode.A}, new int[]{83, ResultCode.J, 100, 39, ResultCode.D, 75, 66, 61, 241, SDefine.iX, 109, 129, 94, 254, 225, 48, 90, ResultCode.D}, new int[]{15, ResultCode.J, 244, 9, 233, 71, ResultCode.j, 2, ResultCode.D, 160, ReportCode.b, 145, 253, 79, 108, 82, 27, ResultCode.p, ResultCode.B, ResultCode.n}, new int[]{52, ResultCode.F, 88, 205, 109, 39, ResultCode.r, 21, ReportCode.d, 197, 251, SDefine.jc, ReportCode.d, 21, 5, ResultCode.n, 254, SDefine.gN, 12, ResultCode.w, ResultCode.z, 96, 50, ResultCode.I}, new int[]{SDefine.iV, 231, 43, 97, 71, 96, 103, ResultCode.p, 37, 151, ResultCode.l, 53, 75, 34, 249, 121, 17, 138, 110, SDefine.iX, 141, SDefine.gX, 120, 151, 233, ResultCode.j, 93, 255}, new int[]{245, SDefine.gQ, 242, 218, 130, 250, 162, ResultCode.w, 102, 120, 84, ResultCode.u, SDefine.iZ, 251, 80, ResultCode.x, 229, 18, 2, 4, 68, 33, 101, 137, 95, 119, MiPatchConstants.MI_PATCH_FILE_START, 44, ResultCode.q, ResultCode.z, 59, 25, 225, 98, 81, MiPatchConstants.MI_PATCH_DOWNLOAD_START}, new int[]{77, ResultCode.I, 137, 31, 19, 38, 22, ReportCode.b, 247, 105, 122, 2, 245, SDefine.gU, 242, 8, ResultCode.q, 95, 100, 9, 167, 105, SDefine.iY, 111, 57, 121, 21, 1, 253, 57, 54, 101, 248, 202, 69, 50, SDefine.gS, ResultCode.s, 226, 5, 9, 5}, new int[]{245, SDefine.gT, ResultCode.n, SDefine.jc, 96, 32, MiPatchConstants.MI_PATCH_FILE_END_FAIL_MD5, 22, 238, SDefine.gU, 238, 231, 205, ResultCode.D, 237, 87, ResultCode.G, 106, 16, 147, 118, 23, 37, 90, ResultCode.l, 205, 131, 88, 120, 100, 66, 138, ResultCode.B, 240, 82, 44, ResultCode.r, 87, ResultCode.C, 147, 160, ResultCode.q, 69, SDefine.iX, 92, 253, 225, 19}, new int[]{ResultCode.q, 9, SDefine.jc, 238, 12, 17, SDefine.iZ, 208, 100, 29, ResultCode.q, ResultCode.l, 230, ResultCode.H, 215, 235, SDefine.gS, 159, 36, SDefine.jc, 38, 200, SDefine.gT, 54, 228, 146, 218, 234, MiPatchConstants.MI_PATCH_FILE_END_FAIL_MD5, 203, 29, 232, 144, 238, 22, SDefine.gS, 201, MiPatchConstants.MI_PATCH_FILE_END_FAIL_MD5, 62, HttpStatus.SC_MULTI_STATUS, 164, 13, 137, 245, SDefine.gQ, 67, 247, 28, ReportCode.d, 43, 203, 107, 233, 53, 143, 46}, new int[]{242, 93, ResultCode.k, 50, 144, SDefine.iU, 39, 118, 202, ResultCode.D, 201, ResultCode.E, 143, 108, ResultCode.K, 37, ResultCode.A, MiPatchConstants.MI_PATCH_DOWNLOAD_START, SDefine.gV, 230, 245, 63, 197, ResultCode.F, 250, 106, ResultCode.A, SDefine.ja, ResultCode.q, 64, MiPatchConstants.MI_PATCH_DOWNLOAD_END_FAIL, 71, 161, 44, 147, 6, 27, 218, 51, 63, 87, 10, 40, 130, ResultCode.D, 17, 163, 31, ResultCode.r, ResultCode.l, 4, 107, 232, 7, 94, 166, SDefine.jd, SDefine.gN, 86, 47, 11, 204}, new int[]{SDefine.iZ, 228, ResultCode.o, 89, 251, 149, 159, 56, 89, 33, 147, 244, ReportCode.c, 36, 73, SDefine.gQ, SDefine.iX, SDefine.gX, 248, ResultCode.v, 234, 197, 158, ResultCode.s, 68, 122, 93, SDefine.iX, 15, 160, 227, 236, 66, 139, ReportCode.b, ResultCode.A, 202, 167, ResultCode.u, 25, SDefine.iZ, 232, 96, SDefine.iU, 231, SDefine.gX, SDefine.jc, 239, ResultCode.w, 241, 59, 52, ResultCode.n, 25, 49, 232, SDefine.iV, ResultCode.E, 64, 54, 108, ReportCode.b, SDefine.gT, 63, 96, 103, 82, ResultCode.B}};
    private static final int[] LOG = new int[256];
    private static final int[] ALOG = new int[255];

    static {
        int i = 1;
        for (int i2 = 0; i2 < 255; i2++) {
            ALOG[i2] = i;
            LOG[i] = i2;
            i *= 2;
            if (i >= 256) {
                i ^= 301;
            }
        }
    }

    private ErrorCorrection() {
    }

    public static String encodeECC200(String str, SymbolInfo symbolInfo) {
        if (str.length() != symbolInfo.getDataCapacity()) {
            throw new IllegalArgumentException("The number of codewords does not match the selected symbol");
        }
        StringBuilder sb = new StringBuilder(symbolInfo.getDataCapacity() + symbolInfo.getErrorCodewords());
        sb.append(str);
        int interleavedBlockCount = symbolInfo.getInterleavedBlockCount();
        if (interleavedBlockCount == 1) {
            sb.append(createECCBlock(str, symbolInfo.getErrorCodewords()));
        } else {
            sb.setLength(sb.capacity());
            int[] iArr = new int[interleavedBlockCount];
            int[] iArr2 = new int[interleavedBlockCount];
            int[] iArr3 = new int[interleavedBlockCount];
            int i = 0;
            while (i < interleavedBlockCount) {
                int i2 = i + 1;
                iArr[i] = symbolInfo.getDataLengthForInterleavedBlock(i2);
                iArr2[i] = symbolInfo.getErrorLengthForInterleavedBlock(i2);
                iArr3[i] = 0;
                if (i > 0) {
                    iArr3[i] = iArr3[i - 1] + iArr[i];
                }
                i = i2;
            }
            for (int i3 = 0; i3 < interleavedBlockCount; i3++) {
                StringBuilder sb2 = new StringBuilder(iArr[i3]);
                for (int i4 = i3; i4 < symbolInfo.getDataCapacity(); i4 += interleavedBlockCount) {
                    sb2.append(str.charAt(i4));
                }
                String strCreateECCBlock = createECCBlock(sb2.toString(), iArr2[i3]);
                int i5 = i3;
                int i6 = 0;
                while (i5 < iArr2[i3] * interleavedBlockCount) {
                    sb.setCharAt(symbolInfo.getDataCapacity() + i5, strCreateECCBlock.charAt(i6));
                    i5 += interleavedBlockCount;
                    i6++;
                }
            }
        }
        return sb.toString();
    }

    private static String createECCBlock(CharSequence charSequence, int i) {
        return createECCBlock(charSequence, 0, charSequence.length(), i);
    }

    private static String createECCBlock(CharSequence charSequence, int i, int i2, int i3) {
        int i4;
        int i5;
        int i6 = 0;
        while (true) {
            int[] iArr = FACTOR_SETS;
            if (i6 >= iArr.length) {
                i6 = -1;
                break;
            }
            if (iArr[i6] == i3) {
                break;
            }
            i6++;
        }
        if (i6 < 0) {
            throw new IllegalArgumentException("Illegal number of error correction codewords specified: " + i3);
        }
        int[] iArr2 = FACTORS[i6];
        char[] cArr = new char[i3];
        for (int i7 = 0; i7 < i3; i7++) {
            cArr[i7] = 0;
        }
        for (int i8 = i; i8 < i + i2; i8++) {
            int i9 = i3 - 1;
            int iCharAt = cArr[i9] ^ charSequence.charAt(i8);
            while (i9 > 0) {
                if (iCharAt != 0 && (i5 = iArr2[i9]) != 0) {
                    char c = cArr[i9 - 1];
                    int[] iArr3 = ALOG;
                    int[] iArr4 = LOG;
                    cArr[i9] = (char) (iArr3[(iArr4[iCharAt] + iArr4[i5]) % 255] ^ c);
                } else {
                    cArr[i9] = cArr[i9 - 1];
                }
                i9--;
            }
            if (iCharAt != 0 && (i4 = iArr2[0]) != 0) {
                int[] iArr5 = ALOG;
                int[] iArr6 = LOG;
                cArr[0] = (char) iArr5[(iArr6[iCharAt] + iArr6[i4]) % 255];
            } else {
                cArr[0] = 0;
            }
        }
        char[] cArr2 = new char[i3];
        for (int i10 = 0; i10 < i3; i10++) {
            cArr2[i10] = cArr[(i3 - i10) - 1];
        }
        return String.valueOf(cArr2);
    }
}
