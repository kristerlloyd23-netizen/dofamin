package com.dofamine.oxide;

/* JADX INFO: loaded from: classes3.dex */
final class LicenseKey {
    LicenseKey() {
    }

    static boolean valid(String str) {
        if (str == null || str.isEmpty() || !str.equals(str.trim()) || str.codePointCount(0, str.length()) > 128) {
            return false;
        }
        int iCharCount = 0;
        while (iCharCount < str.length()) {
            int iCodePointAt = str.codePointAt(iCharCount);
            if (iCodePointAt < 32 || ((iCodePointAt >= 127 && iCodePointAt <= 159) || iCodePointAt == 8232 || iCodePointAt == 8233 || (iCodePointAt >= 55296 && iCodePointAt <= 57343))) {
                return false;
            }
            iCharCount += Character.charCount(iCodePointAt);
        }
        return true;
    }
}
