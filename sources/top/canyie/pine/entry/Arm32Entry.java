package top.canyie.pine.entry;

import top.canyie.pine.Pine;
import top.canyie.pine.PineConfig;
import top.canyie.pine.utils.Primitives;
import top.canyie.pine.utils.Three;

/* JADX INFO: loaded from: classes.dex */
public final class Arm32Entry {
    private static final int CR_SIZE = 3;
    private static final int FPR_SIZE = 16;
    private static final boolean USE_HARDFP;
    private static final int[] EMPTY_INT_ARRAY = new int[0];
    private static final float[] EMPTY_FLOAT_ARRAY = new float[0];

    static {
        USE_HARDFP = PineConfig.sdkLevel >= 23;
    }

    private Arm32Entry() {
    }

    private static void voidBridge(int i, int i2, int i3) throws Throwable {
        handleBridge(i, i2, i3);
    }

    private static int intBridge(int i, int i2, int i3) throws Throwable {
        return ((Integer) handleBridge(i, i2, i3)).intValue();
    }

    private static long longBridge(int i, int i2, int i3) throws Throwable {
        return ((Long) handleBridge(i, i2, i3)).longValue();
    }

    private static double doubleBridge(int i, int i2, int i3) throws Throwable {
        return ((Double) handleBridge(i, i2, i3)).doubleValue();
    }

    private static float floatBridge(int i, int i2, int i3) throws Throwable {
        return ((Float) handleBridge(i, i2, i3)).floatValue();
    }

    private static boolean booleanBridge(int i, int i2, int i3) throws Throwable {
        return ((Boolean) handleBridge(i, i2, i3)).booleanValue();
    }

    private static byte byteBridge(int i, int i2, int i3) throws Throwable {
        return ((Byte) handleBridge(i, i2, i3)).byteValue();
    }

    private static char charBridge(int i, int i2, int i3) throws Throwable {
        return ((Character) handleBridge(i, i2, i3)).charValue();
    }

    private static short shortBridge(int i, int i2, int i3) throws Throwable {
        return ((Short) handleBridge(i, i2, i3)).shortValue();
    }

    private static Object objectBridge(int i, int i2, int i3) throws Throwable {
        return handleBridge(i, i2, i3);
    }

    private static Object handleBridge(int i, int i2, int i3) throws Throwable {
        Object object;
        int i4;
        int i5;
        Object[] objArr;
        int i6;
        int i7;
        int i8;
        Object object2;
        int i9;
        int i10;
        int i11;
        int i12;
        int i13;
        int i14;
        int i15;
        int iCloneExtras = (int) Pine.cloneExtras(i2);
        char c = 1;
        Pine.log("handleBridge: artMethod=%#x originExtras=%#x extras=%#x sp=%#x", Integer.valueOf(i), Integer.valueOf(i2), Integer.valueOf(iCloneExtras), Integer.valueOf(i3));
        Pine.HookRecord hookRecord = Pine.getHookRecord(i);
        Three<int[], int[], float[]> args = getArgs(hookRecord, iCloneExtras, i3);
        int[] iArr = args.a;
        int[] iArr2 = args.b;
        float[] fArr = args.c;
        long jCurrentArtThread0 = Pine.currentArtThread0();
        if (hookRecord.isStatic) {
            object = null;
            i4 = 0;
            i5 = 0;
        } else {
            object = Pine.getObject(jCurrentArtThread0, iArr[0]);
            i4 = 1;
            i5 = 1;
        }
        if (hookRecord.paramNumber > 0) {
            objArr = new Object[hookRecord.paramNumber];
            int i16 = 0;
            int i17 = 0;
            int i18 = 0;
            while (i17 < hookRecord.paramNumber) {
                Class<?> cls = hookRecord.paramTypes[i17];
                if (cls == Double.TYPE) {
                    int iMax = Math.max(i18, Primitives.evenUp(i16));
                    if (iMax < fArr.length) {
                        int i19 = iMax + 1;
                        i18 = i19 + 1;
                        object2 = Double.valueOf(Primitives.floats2Double(fArr[iMax], fArr[i19]));
                        i5++;
                    } else {
                        if (i4 < iArr.length && !USE_HARDFP) {
                            int i20 = i4 + 1;
                            int i21 = iArr[i4];
                            i4 = i20;
                            i13 = i21;
                        } else {
                            i13 = iArr2[i5];
                        }
                        i5++;
                        if (i4 < iArr.length && !USE_HARDFP) {
                            i14 = i4 + 1;
                            i15 = iArr[i4];
                        } else {
                            i14 = i4;
                            i15 = iArr2[i5];
                        }
                        Double dValueOf = Double.valueOf(Primitives.ints2Double(i13, i15));
                        i4 = i14;
                        i18 = iMax;
                        object2 = dValueOf;
                    }
                    i6 = i16;
                } else if (cls == Float.TYPE) {
                    int i22 = i16;
                    int iMax2 = i22 % 2 == 0 ? Math.max(i18, i22) : i22;
                    if (iMax2 < fArr.length) {
                        i6 = iMax2 + 1;
                        object2 = Float.valueOf(fArr[iMax2]);
                    } else {
                        if (i4 < iArr.length && !USE_HARDFP) {
                            i12 = i4 + 1;
                            i11 = iArr[i4];
                        } else {
                            int i23 = i4;
                            i11 = iArr2[i5];
                            i12 = i23;
                        }
                        int i24 = i12;
                        i6 = iMax2;
                        object2 = Float.valueOf(Float.intBitsToFloat(i11));
                        i4 = i24;
                    }
                } else {
                    i6 = i16;
                    if (cls == Long.TYPE) {
                        if (i4 == 0 && hookRecord.isStatic && USE_HARDFP) {
                            objArr[i17] = Long.valueOf(Primitives.ints2Long(iArr[c], iArr[2]));
                            i5 += 2;
                            i4 = 3;
                        } else {
                            if (i4 < iArr.length) {
                                int i25 = i4 + 1;
                                int i26 = iArr[i4];
                                i4 = i25;
                                i9 = i26;
                            } else {
                                i9 = iArr2[i5];
                            }
                            i5++;
                            if (i4 < iArr.length) {
                                i8 = i4 + 1;
                                i10 = iArr[i4];
                            } else {
                                int i27 = i4;
                                i10 = iArr2[i5];
                                i8 = i27;
                            }
                            object2 = Long.valueOf(Primitives.ints2Long(i9, i10));
                        }
                        i17++;
                        i16 = i6;
                    } else {
                        if (i4 < iArr.length) {
                            i8 = i4 + 1;
                            i7 = iArr[i4];
                        } else {
                            int i28 = i4;
                            i7 = iArr2[i5];
                            i8 = i28;
                        }
                        if (cls.isPrimitive()) {
                            if (cls == Integer.TYPE) {
                                object2 = Integer.valueOf(i7);
                            } else if (cls == Boolean.TYPE) {
                                object2 = Boolean.valueOf(i7 != 0);
                            } else if (cls == Short.TYPE) {
                                object2 = Short.valueOf((short) i7);
                            } else if (cls == Character.TYPE) {
                                object2 = Character.valueOf((char) i7);
                            } else if (cls == Byte.TYPE) {
                                object2 = Byte.valueOf((byte) i7);
                            } else {
                                throw new AssertionError("Unknown primitive type: " + cls);
                            }
                        } else {
                            object2 = Pine.getObject(jCurrentArtThread0, i7);
                        }
                    }
                    i4 = i8;
                }
                objArr[i17] = object2;
                c = 1;
                i5++;
                i17++;
                i16 = i6;
            }
        } else {
            objArr = Pine.EMPTY_OBJECT_ARRAY;
        }
        return Pine.handleCall(hookRecord, object, objArr);
    }

    private static Three<int[], int[], float[]> getArgs(Pine.HookRecord hookRecord, int i, int i2) {
        int iMin = !hookRecord.isStatic ? 1 : 0;
        int i3 = iMin;
        int i4 = 0;
        int i5 = 0;
        for (Class<?> cls : hookRecord.paramTypes) {
            if (cls == Double.TYPE) {
                i4++;
                i3++;
            } else if (cls == Float.TYPE) {
                i5++;
            } else {
                if (cls == Long.TYPE) {
                    if (iMin == 0) {
                        iMin++;
                    }
                    if (iMin < 3) {
                        iMin++;
                    }
                    i3++;
                }
                if (iMin < 3) {
                    iMin++;
                }
            }
            i3++;
        }
        int i6 = (i4 * 2) + i5;
        float[] fArr = EMPTY_FLOAT_ARRAY;
        if (!USE_HARDFP) {
            iMin = Math.min(iMin + i6, 3);
        } else if (i6 != 0) {
            fArr = new float[Math.min(Primitives.evenUp(i6), 16)];
        }
        int[] iArr = iMin != 0 ? new int[iMin] : EMPTY_INT_ARRAY;
        int[] iArr2 = i3 != 0 ? new int[i3] : EMPTY_INT_ARRAY;
        Pine.getArgsArm32(i, i2, iArr, iArr2, fArr);
        return new Three<>(iArr, iArr2, fArr);
    }
}
