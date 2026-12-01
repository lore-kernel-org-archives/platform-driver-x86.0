Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796084701;
	b=Il4MvXZ+dPf6hnR5JUlFI8W7sB2iC2hur1SnO2E2RSqk5vS7FYmmRuPntRnf2CczLVja
	 ublAiQmsL/g7AUuqlWDPJoATx0D2u3OuPuQoZyWxQNofjd3+Cgfc8BizWfoqOAowNzPQX
	 1J6yLEq2A7bSkSUHllJvJWBdDQj8V9Bqjh+svRFnJUE9lea7/cmA+SWqFPKf2B0nQ0CKt
	 E/ouTJQkTUh0n3YTmPNNFo5OzxJupQ7UCEZINp4f0Qg4jV8FsaPjigQXc5ChbVZ4bMrWb
	 s7rtiFIfAUKf7UjIjjBx2pJFXiSwRzbp9S2ZGSBEwryF9IoKzy1euBbNgbsSqZNtJEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796084701;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=d0P8Zd5I/WPWKCSvoqSHv5fVWh4Gx0z9ibCDFYDYSfw=;
	b=UfiJsVzeMv/GzBV+0GP5QpVGqegdTejvQUvO7NJq7FkYjh+1pI7b1BwpOcSNv/MhGnBz
	 jcGoRpv9pOe7Yzt/Yhgb+UIJVymQ8PdNaI3kMw80ZRV02R5e56N6fEIKnUzPy4GYZATXw
	 anCXrfdjBh2Xu5mt37BZrChoRtdYSMlk8hmAc/mkEmXOdExtrJfyHPJtlbAW/T0lfTVT3
	 H23WYryCY9OQGKZ0OXEdW4vpqcvuqSjYlmffpUYBhtill9SGUjCj2Cg7Y3VYbC3FgLNk7
	 2V0mxwTOYRHhR/2a1p8zjP2dnmYiTVYWghyHZ6iREFvKIqofQWjxyWvM7j5L1JcHt0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g7dA3uB9;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 503BE606A320
	for <platform-driver-x86@vger.kernel.org>; Tue,  1 Dec 2026 00:25:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 503BE606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g7dA3uB9
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-170135e43c7so3707974c88.0
        for <platform-driver-x86@vger.kernel.org>; Mon, 30 Nov 2026 16:25:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796084700; x=1796689500; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=d0P8Zd5I/WPWKCSvoqSHv5fVWh4Gx0z9ibCDFYDYSfw=;
        b=g7dA3uB9zeKiJUIx26wtF5RIMOgFwPR84wpj3ZggpLw5MtM/8h/rS/wY59oPSEz3OE
         Dta0YDi2kNqYrhuy37nlpdyy6MzEG5BN2usJ89REbfRyUAiWH4utZPDHsuGUmXAhS4c6
         Uqp2HQeL4qFPSzhN3kIvW6+AkgYW1euniM7COVxA12WiNpdLPRdB5TUwa9BW8e1795PT
         oxGOGer3sofKV1II66VFLU2hUCXqhmjpJmB5R5LEZAagaehmhK3XkYrr8rY3rfyEtI4p
         sXOtdaZ3GoJWR1VfF4gnR9cmWhSY1QHvsgEH+lnbH1ls86PYn3V7mCxq3JH8a64yEMpY
         T2WQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796084700; x=1796689500;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d0P8Zd5I/WPWKCSvoqSHv5fVWh4Gx0z9ibCDFYDYSfw=;
        b=wzMgcL8owdwKQdmkEtB0o+v3xThmGBmCk3zG3NMmBLd4raejWaV07OmgfwXzyMHDWf
         C9cx6sACJtQul1sQznvYchSh/LIosSW0+5SKwyuLPVxRxlISX6YlrWqKjzaFnsjc9vqo
         UQL1wZDNo/cOEjIZ2GAgBqNHg2mgDDwn8vkO0n5nWEBwGogRiXsgkT4TxhD3tlqDdtFK
         wurAU6j4MaUeYg0LR43M3rzpB6Ymkf02g8KnPy/95Qgm+J41zySb8t7crGbmap6EcYe9
         d5y1UWSmLaa7pIbxcuM42rgFqv6Rd0FJxwvYJ6djAlsXH7Dsc23w65GPPtyILqGZEnIM
         6oHw==
X-Forwarded-Encrypted: i=1; AL+hErEKFtJDKqVBtDmADyXZAKVp4WhWttgb1gs0g9XxwO7qoqzLpBO5B05nfeTMthV0lOH25IkfQkIDMBjI4HUIraHqxZoj@vger.kernel.org
X-Gm-Message-State: APuU4Z8dWyBlOVosYq94HUt8QnjpXSY8LaUsNGGU2qSuQ+E+YcLZ95U5
	Xdt1Z3f1iDHYYP3gJjEPg4K8XgVojRVHmPS2EsqqglJAabnqTa2WOH92
X-Gm-Gg: AZFdTZfGQsvMB8iOJmIGhitWlQ+IbPF4wepC3pEjy483mWlCuJHrRuKhSKDhMYwdH0E
	qMh7NNdrfKX+9kV20TImPpBpC9ZriHSdW29R4Xdb/71A0OoJApjPbDgRn7euYY63swbeb3bdZv7
	xvD4g0nKDsTOi9Fi/U3rbwKU3VwbDJ4LwgnXEFTJLWdlfrGf9Twc62i1pUlti2xltvSiTPETWgt
	UIk9H8FmUE0I7JOitTBTwmbO7v7fsEfNMtYfBGS2b9SG02Ftz6IV0b/4QRi23Nb4r+MHO7InOp+
	6Ge0rTmzgppMUUJMrLwUTETMhZCcwEWD99H7qP3dJK+FeH2Hos/j8xumfazEKCjb5u1OztZoXSe
	qUTo70xPf4CwJUAWBPvyJ+CA9sWN6TPkl9dKFTtraG8SU3omvCgC1BGNkApVKU65hEzyQRq/stl
	RpYCXO7Z7E8WGx0bVLKtg9tDF+qBTK04/5OXC8R2QInMpCP51fd3uCUHuqywgCbNQYQerz8ERmh
	F+fl4rj29QbTw57pNYb7sRUPTJ8IeWEvn9vbup1XNX0sBhANOK/CDr7OZA5R/ph/EjvB5KRInxR
	1fvN65uQEF9i2z4qkxqh0Ve6qg0ilE4Gn8y7gAcbi/SjKnhSlsmaSwQE3QVxL2G22YRhi/o2bVY
	6uRNDLsUE8TQQkSngqYneX8kFSc8TSq41Rm+u1yuG+Q==
X-Received: by 2002:a05:693c:60d4:b0:360:5f7e:2eb9 with SMTP id 5a478bee46e88-3857111f65amr38120868eec.32.1796084700006;
        Mon, 30 Nov 2026 16:25:00 -0800 (PST)
Received: from aster-ThinkPad-X9-14-Gen-1 ([2400:2410:5f2b:700:5425:6242:cb0:c04c])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385d2b93dd9sm115985769eec.24.2026.11.30.16.24.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 16:24:59 -0800 (PST)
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
Subject: [PATCH v2] platform/x86: thinkpad_acpi: Fix fan speed reporting on X9 Gen 1
Date: Tue,  1 Dec 2026 09:24:30 +0900
Message-ID: <20261201002430.75063-1-vishnuocv@gmail.com>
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

On the ThinkPad X9-14 Gen 1 and X9-15 Gen 1, the EC reports fan1 RPM
in registers 0x84/0x85 and fan2 RPM in 0x82/0x83, and does not use
bit 0 of 0x31 as a fan select. As a result fan2 reports fan1's speed,
and every fan read overwrites an EC-owned bit.

The EC also does not latch either register pair, so a read can combine
the LSB of a new value with the MSB of an old one.

Add two quirks: TPACPI_FAN_2REG reads fan2 from 0x82/0x83 and never
touches 0x31, and TPACPI_FAN_UNLATCH re-reads an RPM register pair
until the MSB is stable. Enable both for the X9 Gen 1 models. The
unlatched read intentionally reads the MSB first; the LSB-first order
is only needed on ECs that latch the MSB when the LSB is read.

A single fan level write controls both fans on these models, so second
fan control is disabled when TPACPI_FAN_2REG is set.

Tested on X9-14 Gen 1 (BIOS N4DET42W, EC N4DHT39W).

Reviewed-by: Huang Wei <huangwei@kylinos.cn>
Reviewed-by: Mark Pearson <mpearson-lenovo@squebb.ca>
Reviewed-by: Rong Zhang <i@rong.moe>
Signed-off-by: Vishnu Sankar <vishnuocv@gmail.com>
---

Notes:
    v2:
    - Add a comment explaining the unlatched read order (Huang Wei)
    - Collect Reviewed-by tags

 drivers/platform/x86/lenovo/thinkpad_acpi.c | 82 ++++++++++++++++++---
 1 file changed, 71 insertions(+), 11 deletions(-)

diff --git a/drivers/platform/x86/lenovo/thinkpad_acpi.c b/drivers/platform/x86/lenovo/thinkpad_acpi.c
index 4f81855ad721..e2869f68d81e 100644
--- a/drivers/platform/x86/lenovo/thinkpad_acpi.c
+++ b/drivers/platform/x86/lenovo/thinkpad_acpi.c
@@ -7964,6 +7964,8 @@ enum {					/* Fan control constants */
 	fan_select_offset = 0x31,	/* EC register 0x31 (Firmware 7M)
 					   bit 0 selects which fan is active */
 
+	fan2_rpm_offset = 0x82,		/* EC register 0x82: LSB, 0x83 MSB (fan2 RPM) */
+
 	fan_status_offset_ns = 0x93,	/* Special status/control offset for non-standard EC Fan1 */
 	fan2_status_offset_ns = 0x96,	/* Special status/control offset for non-standard EC Fan2 */
 	fan_rpm_status_ns = 0x95,	/* Special offset for Fan1 RPM status for non-standard EC */
@@ -8012,6 +8014,8 @@ static int fan_watchdog_maxinterval;
 static bool fan_with_ns_addr;
 static bool ecfw_with_fan_dec_rpm;
 static bool fan_speed_in_tpr;
+static bool fan2_with_own_rpm_reg;
+static bool fan_rpm_unlatched;
 
 static struct mutex fan_mutex;
 
@@ -8073,6 +8077,9 @@ static void fan_quirk1_handle(u8 *fan_status)
 /* Select main fan on X60/X61, NOOP on others */
 static bool fan_select_fan1(void)
 {
+	if (fan2_with_own_rpm_reg)
+		return true;
+
 	if (tp_features.second_fan) {
 		u8 val;
 
@@ -8093,6 +8100,9 @@ static bool fan_select_fan2(void)
 	if (!tp_features.second_fan)
 		return false;
 
+	if (fan2_with_own_rpm_reg)
+		return true;
+
 	if (ec_read(fan_select_offset, &val) < 0)
 		return false;
 	val |= 0x01U;
@@ -8202,21 +8212,51 @@ static int fan_get_status_safe(u8 *status)
 	return 0;
 }
 
+/* Read a 16-bit RPM register pair (LSB at offset, MSB at offset + 1) */
+static bool fan_read_rpm(u8 offset, unsigned int *rpm)
+{
+	u8 hi, lo, hi2;
+	int retries = 3;
+
+	if (fan_rpm_unlatched) {
+		/*
+		 * Not latched, so the LSB-first order is not needed:
+		 * read MSB, LSB, MSB and retry until the MSB is stable
+		 */
+		do {
+			if (!acpi_ec_read(offset + 1, &hi) ||
+			    !acpi_ec_read(offset, &lo) ||
+			    !acpi_ec_read(offset + 1, &hi2))
+				return false;
+		} while (hi != hi2 && --retries);
+
+		if (hi != hi2)
+			return false;
+	} else {
+		if (!acpi_ec_read(offset, &lo) || !acpi_ec_read(offset + 1, &hi))
+			return false;
+	}
+
+	*rpm = (hi << 8) | lo;
+	return true;
+}
+
 static int fan_get_speed(unsigned int *speed)
 {
-	u8 hi, lo;
+	unsigned int rpm;
+	u8 lo;
 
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
@@ -8238,7 +8278,8 @@ static int fan_get_speed(unsigned int *speed)
 
 static int fan2_get_speed(unsigned int *speed)
 {
-	u8 hi, lo, status;
+	unsigned int rpm;
+	u8 lo, status;
 	bool rc;
 
 	switch (fan_status_access_mode) {
@@ -8246,14 +8287,16 @@ static int fan2_get_speed(unsigned int *speed)
 		/* all except 570, 600e/x, 770e, 770x */
 		if (unlikely(!fan_select_fan2()))
 			return -EIO;
-		rc = !acpi_ec_read(fan_rpm_offset, &lo) ||
-			     !acpi_ec_read(fan_rpm_offset + 1, &hi);
+
+		rc = !fan_read_rpm(fan2_with_own_rpm_reg ? fan2_rpm_offset : fan_rpm_offset,
+				   &rpm);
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
@@ -8873,6 +8916,8 @@ static const struct attribute_group fan_driver_attr_group = {
 #define TPACPI_FAN_DECRPM	0x0020		/* For ECFW's with RPM in register as decimal */
 #define TPACPI_FAN_TPR		0x0040		/* Fan speed is in Ticks Per Revolution */
 #define TPACPI_FAN_NOACPI	0x0080		/* Don't use ACPI methods even if detected */
+#define TPACPI_FAN_2REG		0x0100		/* Fan2 RPM in EC regs 0x82/0x83, no fan select */
+#define TPACPI_FAN_UNLATCH	0x0200		/* RPM registers are not latched */
 
 static const struct tpacpi_quirk fan_quirk_table[] __initconst = {
 	TPACPI_QEC_IBM('1', 'Y', TPACPI_FAN_Q1),
@@ -8908,6 +8953,8 @@ static const struct tpacpi_quirk fan_quirk_table[] __initconst = {
 	TPACPI_Q_LNV3('R', '0', '0', TPACPI_FAN_NOACPI),/* E560 */
 	TPACPI_Q_LNV3('R', '1', '2', TPACPI_FAN_NOACPI),/* T495 */
 	TPACPI_Q_LNV3('R', '1', '3', TPACPI_FAN_NOACPI),/* T495s */
+	TPACPI_Q_LNV3('N', '4', 'D', TPACPI_FAN_2REG | TPACPI_FAN_UNLATCH),	/* X9-14 Gen 1 */
+	TPACPI_Q_LNV3('N', '4', 'C', TPACPI_FAN_2REG | TPACPI_FAN_UNLATCH),	/* X9-15 Gen 1 */
 };
 
 static int __init fan_init(struct ibm_init_struct *iibm)
@@ -8959,6 +9006,12 @@ static int __init fan_init(struct ibm_init_struct *iibm)
 		tp_features.fan_ctrl_status_undef = 1;
 	}
 
+	if (quirks & TPACPI_FAN_2REG)
+		fan2_with_own_rpm_reg = true;
+
+	if (quirks & TPACPI_FAN_UNLATCH)
+		fan_rpm_unlatched = true;
+
 	if (quirks & TPACPI_FAN_NOACPI) {
 		/* E560, T495, T495s */
 		pr_info("Ignoring buggy ACPI fan access method\n");
@@ -8993,9 +9046,16 @@ static int __init fan_init(struct ibm_init_struct *iibm)
 			if (res >= 0 && speed != FAN_NOT_PRESENT) {
 				/* It responded - so let's assume it's there */
 				tp_features.second_fan = 1;
-				/* fan control not currently available for ns ECFW */
-				tp_features.second_fan_ctl = !fan_with_ns_addr;
-				pr_info("secondary fan control detected & enabled\n");
+				/*
+				 * fan control not currently available for ns ECFW,
+				 * and not needed with 2REG: one write drives both fans
+				 */
+				tp_features.second_fan_ctl = !fan_with_ns_addr &&
+							     !fan2_with_own_rpm_reg;
+				if (tp_features.second_fan_ctl)
+					pr_info("secondary fan control detected & enabled\n");
+				else
+					pr_info("secondary fan detected\n");
 			} else {
 				/* Fan not auto-detected */
 				tp_features.second_fan = 0;
-- 
2.53.0

