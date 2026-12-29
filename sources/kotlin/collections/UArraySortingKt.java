package kotlin.collections;

import kotlin.Metadata;
import kotlin.UByte;
import kotlin.UByteArray;
import kotlin.UIntArray;
import kotlin.ULongArray;
import kotlin.UShort;
import kotlin.UShortArray;
import kotlin.UnsignedKt;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: UArraySorting.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u00000\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u0002\n\u0002\b\u0010\u001a*\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00012\u0006\u0010\u0005\u001a\u00020\u0001H\u0003ø\u0001\u0000¢\u0006\u0004\b\u0006\u0010\u0007\u001a*\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\b2\u0006\u0010\u0004\u001a\u00020\u00012\u0006\u0010\u0005\u001a\u00020\u0001H\u0003ø\u0001\u0000¢\u0006\u0004\b\t\u0010\n\u001a*\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u000b2\u0006\u0010\u0004\u001a\u00020\u00012\u0006\u0010\u0005\u001a\u00020\u0001H\u0003ø\u0001\u0000¢\u0006\u0004\b\f\u0010\r\u001a*\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u000e2\u0006\u0010\u0004\u001a\u00020\u00012\u0006\u0010\u0005\u001a\u00020\u0001H\u0003ø\u0001\u0000¢\u0006\u0004\b\u000f\u0010\u0010\u001a*\u0010\u0011\u001a\u00020\u00122\u0006\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00012\u0006\u0010\u0005\u001a\u00020\u0001H\u0003ø\u0001\u0000¢\u0006\u0004\b\u0013\u0010\u0014\u001a*\u0010\u0011\u001a\u00020\u00122\u0006\u0010\u0002\u001a\u00020\b2\u0006\u0010\u0004\u001a\u00020\u00012\u0006\u0010\u0005\u001a\u00020\u0001H\u0003ø\u0001\u0000¢\u0006\u0004\b\u0015\u0010\u0016\u001a*\u0010\u0011\u001a\u00020\u00122\u0006\u0010\u0002\u001a\u00020\u000b2\u0006\u0010\u0004\u001a\u00020\u00012\u0006\u0010\u0005\u001a\u00020\u0001H\u0003ø\u0001\u0000¢\u0006\u0004\b\u0017\u0010\u0018\u001a*\u0010\u0011\u001a\u00020\u00122\u0006\u0010\u0002\u001a\u00020\u000e2\u0006\u0010\u0004\u001a\u00020\u00012\u0006\u0010\u0005\u001a\u00020\u0001H\u0003ø\u0001\u0000¢\u0006\u0004\b\u0019\u0010\u001a\u001a*\u0010\u001b\u001a\u00020\u00122\u0006\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u001c\u001a\u00020\u00012\u0006\u0010\u001d\u001a\u00020\u0001H\u0001ø\u0001\u0000¢\u0006\u0004\b\u001e\u0010\u0014\u001a*\u0010\u001b\u001a\u00020\u00122\u0006\u0010\u0002\u001a\u00020\b2\u0006\u0010\u001c\u001a\u00020\u00012\u0006\u0010\u001d\u001a\u00020\u0001H\u0001ø\u0001\u0000¢\u0006\u0004\b\u001f\u0010\u0016\u001a*\u0010\u001b\u001a\u00020\u00122\u0006\u0010\u0002\u001a\u00020\u000b2\u0006\u0010\u001c\u001a\u00020\u00012\u0006\u0010\u001d\u001a\u00020\u0001H\u0001ø\u0001\u0000¢\u0006\u0004\b \u0010\u0018\u001a*\u0010\u001b\u001a\u00020\u00122\u0006\u0010\u0002\u001a\u00020\u000e2\u0006\u0010\u001c\u001a\u00020\u00012\u0006\u0010\u001d\u001a\u00020\u0001H\u0001ø\u0001\u0000¢\u0006\u0004\b!\u0010\u001a\u0082\u0002\u0004\n\u0002\b\u0019¨\u0006\""}, d2 = {"partition", "", "array", "Lkotlin/UByteArray;", "left", "right", "partition-4UcCI2c", "([BII)I", "Lkotlin/UIntArray;", "partition-oBK06Vg", "([III)I", "Lkotlin/ULongArray;", "partition--nroSd4", "([JII)I", "Lkotlin/UShortArray;", "partition-Aa5vz7o", "([SII)I", "quickSort", "", "quickSort-4UcCI2c", "([BII)V", "quickSort-oBK06Vg", "([III)V", "quickSort--nroSd4", "([JII)V", "quickSort-Aa5vz7o", "([SII)V", "sortArray", "fromIndex", "toIndex", "sortArray-4UcCI2c", "sortArray-oBK06Vg", "sortArray--nroSd4", "sortArray-Aa5vz7o", "kotlin-stdlib"}, k = 2, mv = {1, 5, 1})
public final class UArraySortingKt {
    /* JADX INFO: renamed from: partition-4UcCI2c, reason: not valid java name */
    private static final int m590partition4UcCI2c(byte[] bArr, int i, int i2) {
        int i3;
        byte bM217getw2LRezQ = UByteArray.m217getw2LRezQ(bArr, (i + i2) / 2);
        while (i <= i2) {
            while (true) {
                int iM217getw2LRezQ = UByteArray.m217getw2LRezQ(bArr, i) & UByte.MAX_VALUE;
                i3 = bM217getw2LRezQ & UByte.MAX_VALUE;
                if (Intrinsics.compare(iM217getw2LRezQ, i3) >= 0) {
                    break;
                }
                i++;
            }
            while (Intrinsics.compare(UByteArray.m217getw2LRezQ(bArr, i2) & UByte.MAX_VALUE, i3) > 0) {
                i2--;
            }
            if (i <= i2) {
                byte bM217getw2LRezQ2 = UByteArray.m217getw2LRezQ(bArr, i);
                UByteArray.m222setVurrAj0(bArr, i, UByteArray.m217getw2LRezQ(bArr, i2));
                UByteArray.m222setVurrAj0(bArr, i2, bM217getw2LRezQ2);
                i++;
                i2--;
            }
        }
        return i;
    }

    /* JADX INFO: renamed from: quickSort-4UcCI2c, reason: not valid java name */
    private static final void m594quickSort4UcCI2c(byte[] bArr, int i, int i2) {
        int iM590partition4UcCI2c = m590partition4UcCI2c(bArr, i, i2);
        int i3 = iM590partition4UcCI2c - 1;
        if (i < i3) {
            m594quickSort4UcCI2c(bArr, i, i3);
        }
        if (iM590partition4UcCI2c < i2) {
            m594quickSort4UcCI2c(bArr, iM590partition4UcCI2c, i2);
        }
    }

    /* JADX INFO: renamed from: partition-Aa5vz7o, reason: not valid java name */
    private static final int m591partitionAa5vz7o(short[] sArr, int i, int i2) {
        int i3;
        short sM477getMh2AYeg = UShortArray.m477getMh2AYeg(sArr, (i + i2) / 2);
        while (i <= i2) {
            while (true) {
                int iM477getMh2AYeg = UShortArray.m477getMh2AYeg(sArr, i) & UShort.MAX_VALUE;
                i3 = sM477getMh2AYeg & UShort.MAX_VALUE;
                if (Intrinsics.compare(iM477getMh2AYeg, i3) >= 0) {
                    break;
                }
                i++;
            }
            while (Intrinsics.compare(UShortArray.m477getMh2AYeg(sArr, i2) & UShort.MAX_VALUE, i3) > 0) {
                i2--;
            }
            if (i <= i2) {
                short sM477getMh2AYeg2 = UShortArray.m477getMh2AYeg(sArr, i);
                UShortArray.m482set01HTLdE(sArr, i, UShortArray.m477getMh2AYeg(sArr, i2));
                UShortArray.m482set01HTLdE(sArr, i2, sM477getMh2AYeg2);
                i++;
                i2--;
            }
        }
        return i;
    }

    /* JADX INFO: renamed from: quickSort-Aa5vz7o, reason: not valid java name */
    private static final void m595quickSortAa5vz7o(short[] sArr, int i, int i2) {
        int iM591partitionAa5vz7o = m591partitionAa5vz7o(sArr, i, i2);
        int i3 = iM591partitionAa5vz7o - 1;
        if (i < i3) {
            m595quickSortAa5vz7o(sArr, i, i3);
        }
        if (iM591partitionAa5vz7o < i2) {
            m595quickSortAa5vz7o(sArr, iM591partitionAa5vz7o, i2);
        }
    }

    /* JADX INFO: renamed from: partition-oBK06Vg, reason: not valid java name */
    private static final int m592partitionoBK06Vg(int[] iArr, int i, int i2) {
        int iM295getpVg5ArA = UIntArray.m295getpVg5ArA(iArr, (i + i2) / 2);
        while (i <= i2) {
            while (UnsignedKt.uintCompare(UIntArray.m295getpVg5ArA(iArr, i), iM295getpVg5ArA) < 0) {
                i++;
            }
            while (UnsignedKt.uintCompare(UIntArray.m295getpVg5ArA(iArr, i2), iM295getpVg5ArA) > 0) {
                i2--;
            }
            if (i <= i2) {
                int iM295getpVg5ArA2 = UIntArray.m295getpVg5ArA(iArr, i);
                UIntArray.m300setVXSXFK8(iArr, i, UIntArray.m295getpVg5ArA(iArr, i2));
                UIntArray.m300setVXSXFK8(iArr, i2, iM295getpVg5ArA2);
                i++;
                i2--;
            }
        }
        return i;
    }

    /* JADX INFO: renamed from: quickSort-oBK06Vg, reason: not valid java name */
    private static final void m596quickSortoBK06Vg(int[] iArr, int i, int i2) {
        int iM592partitionoBK06Vg = m592partitionoBK06Vg(iArr, i, i2);
        int i3 = iM592partitionoBK06Vg - 1;
        if (i < i3) {
            m596quickSortoBK06Vg(iArr, i, i3);
        }
        if (iM592partitionoBK06Vg < i2) {
            m596quickSortoBK06Vg(iArr, iM592partitionoBK06Vg, i2);
        }
    }

    /* JADX INFO: renamed from: partition--nroSd4, reason: not valid java name */
    private static final int m589partitionnroSd4(long[] jArr, int i, int i2) {
        long jM373getsVKNKU = ULongArray.m373getsVKNKU(jArr, (i + i2) / 2);
        while (i <= i2) {
            while (UnsignedKt.ulongCompare(ULongArray.m373getsVKNKU(jArr, i), jM373getsVKNKU) < 0) {
                i++;
            }
            while (UnsignedKt.ulongCompare(ULongArray.m373getsVKNKU(jArr, i2), jM373getsVKNKU) > 0) {
                i2--;
            }
            if (i <= i2) {
                long jM373getsVKNKU2 = ULongArray.m373getsVKNKU(jArr, i);
                ULongArray.m378setk8EXiF4(jArr, i, ULongArray.m373getsVKNKU(jArr, i2));
                ULongArray.m378setk8EXiF4(jArr, i2, jM373getsVKNKU2);
                i++;
                i2--;
            }
        }
        return i;
    }

    /* JADX INFO: renamed from: quickSort--nroSd4, reason: not valid java name */
    private static final void m593quickSortnroSd4(long[] jArr, int i, int i2) {
        int iM589partitionnroSd4 = m589partitionnroSd4(jArr, i, i2);
        int i3 = iM589partitionnroSd4 - 1;
        if (i < i3) {
            m593quickSortnroSd4(jArr, i, i3);
        }
        if (iM589partitionnroSd4 < i2) {
            m593quickSortnroSd4(jArr, iM589partitionnroSd4, i2);
        }
    }

    /* JADX INFO: renamed from: sortArray-4UcCI2c, reason: not valid java name */
    public static final void m598sortArray4UcCI2c(byte[] array, int i, int i2) {
        Intrinsics.checkNotNullParameter(array, "array");
        m594quickSort4UcCI2c(array, i, i2 - 1);
    }

    /* JADX INFO: renamed from: sortArray-Aa5vz7o, reason: not valid java name */
    public static final void m599sortArrayAa5vz7o(short[] array, int i, int i2) {
        Intrinsics.checkNotNullParameter(array, "array");
        m595quickSortAa5vz7o(array, i, i2 - 1);
    }

    /* JADX INFO: renamed from: sortArray-oBK06Vg, reason: not valid java name */
    public static final void m600sortArrayoBK06Vg(int[] array, int i, int i2) {
        Intrinsics.checkNotNullParameter(array, "array");
        m596quickSortoBK06Vg(array, i, i2 - 1);
    }

    /* JADX INFO: renamed from: sortArray--nroSd4, reason: not valid java name */
    public static final void m597sortArraynroSd4(long[] array, int i, int i2) {
        Intrinsics.checkNotNullParameter(array, "array");
        m593quickSortnroSd4(array, i, i2 - 1);
    }
}
