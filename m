Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385334;
	b=tTyr+bANQeAgrZme38pjv/zSWy/haZCGXzZSLsQgftd6gTot5zYzuxOyyku0gDgV2fxN
	 ZgVQf/MdQuYRv3r/pczOqgHji7MhXEcVGNoEMSWe9a55K34QQAgZD2K0YlsgV5lukQYQv
	 BseNUtdcXdRK6YbpyI13fv/M6//Sh6AbXy/3SGQUhD1Vecz0UFIKJI3bcaFVpQUHBBCGq
	 a6DnJR+IhhEqjgi6ptjOu/q0OJy7Y0gPIPrHcypCgDsDP/XvY8KaxPByhrqLdnyzYVvVa
	 DfxAywOhJZQe1+C43jKdDRv8Gy/O+/WupPe3ZhMQ3l0/ApgSkR9wO3kutyd06Uk65AQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385334;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AzeJZ7coy0fpBKD/tLzfP/KALQwtnrng+m/eLHz2E0Y=;
	b=Z2huO2aDnfxiybuCY0n9jj3Jx8ZMeDj9Kby23cYJbLMuWIHwlD4sOmVv7hSD6gIu20v5
	 PtEoCRdpbmaLyopjy4o39aXI0SWlyZ4Axo8h/mY8Ouaqe/Mtj0eZj0z9870uRdheSrChk
	 Hv2HZI5Hwupsyuv2/HM5uhK4+NRARhU7NI583o0kNOybjcclQqn0cgsghfTkkOoXLG/Tc
	 g6v/ht73DUWmV04TzrQtr+vsLL0KVHPe02ZYgOyEbG3JnvRac4avEJlxWAQSviTPyy2Hj
	 bD/nxmyoHZmbn2hWaSyFFCHkVjBmxToreVI3e6BPpzyWR1X5xS44HgKLiou0j3RY9wQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="T5RZ/1an";
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FF4C606A322
	for <platform-driver-x86@vger.kernel.org>; Fri,  4 Dec 2026 11:55:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FF4C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T5RZ/1an
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso1956530eec.0
        for <platform-driver-x86@vger.kernel.org>; Fri, 04 Dec 2026 03:55:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796385333; x=1796990133; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AzeJZ7coy0fpBKD/tLzfP/KALQwtnrng+m/eLHz2E0Y=;
        b=T5RZ/1anUWQy13wVnifP+Sk4OV5yyJmt23WByS7RtTW99GhYWurEGbH3hAagFKdhg0
         Viwy7Zp8008SqTFYOSRGgxqFQyGwZ5GzfJVJH6mfEdpUsr5PWpMGUkio0Hyj200Sje0X
         ZYMkRNDm0UJJrN8/dc0/RQXuVGdTaPhNT8yIL/bIvW1YbnGSCbjep3+O704zP20cN1ff
         83hmsoIhjuX5cNgyhF9NM7NjH+sB7Yp6xxOYDEwN29lgId9Q4/1S2p1SGwTOUjTWOj09
         tiHbSKjGE7hZbB7ZwdPGKHSWzvocOr/r1ZfmevEdOVNv5KIa0jLmCQHCGS1PYOGTujvK
         cEkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796385333; x=1796990133;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AzeJZ7coy0fpBKD/tLzfP/KALQwtnrng+m/eLHz2E0Y=;
        b=EbaY+hZs3DofAJjredneyBNuoaa2+rw7efLV8iOtnlPSmGqnMgAt3sOxL6r0CHGhSh
         sIDYmBh4ocTtRm71OXVAnA0ksWRAmz2NUTgf+ICJE1qt51YBj7smmhNeL/1XCHQivLes
         +yal2Z7buyygKUAn8fH1iTu34aNyDnxErHXCYt4fo4XM9any/L5DDnHXkG42FmB31iSH
         ukVYtMbxugjSiQT2bBdL0IJeJKCraH2sINuf5j434kwt89THYBgxHfM3AkE8LwXoQ/zZ
         +Fh0zX9NMniwYfxZAcdPSRG4jkOcBXQ9COtXJUYzZBiKNHuOSVi+CZIU+L++XfXhhHlp
         1h/g==
X-Forwarded-Encrypted: i=1; AL+hErE7yy6ucZZknqtcDWbnuQ65H6SfDzgH+quxkGJAXoKrcbJeNYJ/v6yS/nmsBtBt2ydw5uCOBZRuflM0tMyETSUyagRY@vger.kernel.org
X-Gm-Message-State: APuU4Z/sWnPxE5F+Nukz8sU7SMrdmlE1y3oP74XjwOmudWrMEPwQRsM1
	qO6cZarInN2y1g0gyGA44dHFP2GezuT/J9QRwT/qcPp6hQ8j18xH7c3j
X-Gm-Gg: AZFdTZf5tn6s19h37Ms+kLpIOu98TsOuHkXp0m5S9s0W+ML+6LLcL4gop/2SWNNzB7W
	MtC1ua5FbP+ZuWw2pgmE8gteHrJZHegXbYCv7D2ThRsQmH+w4QFWec3vYxmgAhjOoqEIz518GRk
	sRiU68orKFjdjhoKpq/JoiC6FM/dC5U1u3Jk+ZTEfcPxPRtNkDqdvkVcVdR4H7TC9uQl34znDac
	7Zk2PV2TxqXmtacDUWWbyblLfLtPiAHybFpXKIqhZ1G/4x1bMmYIJIcPKqx0QU+ZEeO9+OtWYJu
	cUE3zch6agFyKvU3PaIv/1aFR9DqGqDqkqssjoUOYQI0OFssV6Kw+BGb6rZqgOb66gm4OfSh2aP
	UwZZTJN9pvoz/vf35PXVF1q8G9vBc6Uukzh5vYbpFxQhV0KtYLF0s3KFJ8QjJiLihG1kNGHlTzC
	cEjcRGqJxxXWZvx+obk6UpX1nvFPMWfSpVYdyFpbkMzFxHIUcmHOguMj7sCpGOKDtMtmhuRo5OB
	qJpF9myj7ZWDJEmbW2VfJ6mzxl5fziKu2j/xS9Vqg1wjms6v9pYPX8UiRkxUidDvLCOHn1R+oVJ
	fkUHY+XUXxrHTr+7KJlnUQnDeXxbarO57F9/6njtGuSWEplpv5Qq2pCjenlxOqvDEO9Rk0qW07O
	mtQ/1YtZb0wKCSVPRy0mtNPxCYblxBKe/eI7i/cPJPbY=
X-Received: by 2002:a05:693c:2a16:b0:386:a520:1029 with SMTP id 5a478bee46e88-387520d02cdmr1900545eec.9.1796385333188;
        Fri, 04 Dec 2026 03:55:33 -0800 (PST)
Received: from aster-ThinkPad-X9-14-Gen-1 ([2400:2410:5f2b:700:8c41:4d5e:165c:c15a])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bdedbsm7810823eec.12.2026.12.04.03.55.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:55:31 -0800 (PST)
From: Vishnu Sankar <vishnuocv@gmail.com>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Mark Pearson <mpearson-lenovo@squebb.ca>,
	"Derek J . Clark" <derekjohn.clark@gmail.com>,
	Rong Zhang <i@rong.moe>,
	Henrique de Moraes Holschuh <hmh@hmh.eng.br>,
	Huang Wei <huangwei@kylinos.cn>,
	platform-driver-x86@vger.kernel.org,
	ibm-acpi-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org,
	Vishnu Sankar <vishnuocv@gmail.com>
Subject: [PATCH v3 1/2] platform/x86: thinkpad_acpi: Add helper to read fan RPM registers
Date: Fri,  4 Dec 2026 20:54:28 +0900
Message-ID: <20261204115429.177264-1-vishnuocv@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

fan_get_speed() and fan2_get_speed() both open-code reading the 16-bit
fan RPM value from an EC register pair. Move this into a fan_read_rpm()
helper that takes the register offset, so the following change can add
another register pair and a different read method in one place.

No functional change intended.

Reviewed-by: Huang Wei <huangwei@kylinos.cn>
Reviewed-by: Mark Pearson <mpearson-lenovo@squebb.ca>
Reviewed-by: Rong Zhang <i@rong.moe>
Signed-off-by: Vishnu Sankar <vishnuocv@gmail.com>
---
 drivers/platform/x86/lenovo/thinkpad_acpi.c | 31 +++++++++++++++------
 1 file changed, 23 insertions(+), 8 deletions(-)

diff --git a/drivers/platform/x86/lenovo/thinkpad_acpi.c b/drivers/platform/x86/lenovo/thinkpad_acpi.c
index 4f81855ad721..fbc5a69bc016 100644
--- a/drivers/platform/x86/lenovo/thinkpad_acpi.c
+++ b/drivers/platform/x86/lenovo/thinkpad_acpi.c
@@ -8202,21 +8202,34 @@ static int fan_get_status_safe(u8 *status)
 	return 0;
 }
 
-static int fan_get_speed(unsigned int *speed)
+/* Read a 16-bit RPM register pair (LSB at offset, MSB at offset + 1) */
+static bool fan_read_rpm(u8 offset, unsigned int *rpm)
 {
 	u8 hi, lo;
 
+	if (!acpi_ec_read(offset, &lo) || !acpi_ec_read(offset + 1, &hi))
+		return false;
+
+	*rpm = (hi << 8) | lo;
+	return true;
+}
+
+static int fan_get_speed(unsigned int *speed)
+{
+	unsigned int rpm;
+	u8 lo;
+
 	switch (fan_status_access_mode) {
 	case TPACPI_FAN_RD_TPEC:
 		/* all except 570, 600e/x, 770e, 770x */
 		if (unlikely(!fan_select_fan1()))
 			return -EIO;
-		if (unlikely(!acpi_ec_read(fan_rpm_offset, &lo) ||
-			     !acpi_ec_read(fan_rpm_offset + 1, &hi)))
+
+		if (unlikely(!fan_read_rpm(fan_rpm_offset, &rpm)))
 			return -EIO;
 
 		if (likely(speed)) {
-			*speed = (hi << 8) | lo;
+			*speed = rpm;
 			if (fan_speed_in_tpr && *speed != 0)
 				*speed = FAN_CLOCK_TPM / *speed;
 		}
@@ -8238,7 +8251,8 @@ static int fan_get_speed(unsigned int *speed)
 
 static int fan2_get_speed(unsigned int *speed)
 {
-	u8 hi, lo, status;
+	unsigned int rpm;
+	u8 lo, status;
 	bool rc;
 
 	switch (fan_status_access_mode) {
@@ -8246,14 +8260,15 @@ static int fan2_get_speed(unsigned int *speed)
 		/* all except 570, 600e/x, 770e, 770x */
 		if (unlikely(!fan_select_fan2()))
 			return -EIO;
-		rc = !acpi_ec_read(fan_rpm_offset, &lo) ||
-			     !acpi_ec_read(fan_rpm_offset + 1, &hi);
+
+		rc = !fan_read_rpm(fan_rpm_offset, &rpm);
+
 		fan_select_fan1(); /* play it safe */
 		if (rc)
 			return -EIO;
 
 		if (likely(speed)) {
-			*speed = (hi << 8) | lo;
+			*speed = rpm;
 			if (fan_speed_in_tpr && *speed != 0)
 				*speed = FAN_CLOCK_TPM / *speed;
 		}
-- 
2.53.0

