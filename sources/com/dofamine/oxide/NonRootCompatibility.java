package com.dofamine.oxide;

/* JADX INFO: loaded from: classes3.dex */
final class NonRootCompatibility {
    NonRootCompatibility() {
    }

    static String problem(int i, boolean z, String[] strArr, int i2) {
        if (i < 26) {
            return "Для Non Root нужен Android 8.0 или новее.";
        }
        int i3 = 0;
        if (strArr != null) {
            int length = strArr.length;
            int i4 = 0;
            while (i3 < length) {
                if ("arm64-v8a".equals(strArr[i3])) {
                    i4 = 1;
                }
                i3++;
            }
            i3 = i4;
        }
        if (i3 == 0) {
            return "Модуль Non Root поддерживает ARM64. Для архитектуры этого устройства игровой модуль пока не собран.";
        }
        if (!z) {
            return "Non Root запущен как 32-битный процесс. Для игрового модуля нужна 64-битная версия Android и приложения.";
        }
        if (i2 <= 0 || i2 >= 196608) {
            return null;
        }
        return "Для меню Non Root нужен OpenGL ES 3.0 или новее.";
    }
}
