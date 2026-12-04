Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385340;
	b=ZilqP3QZrTEMCv5OTbwSaj4B6wlYxA5zYm7ti/7ZchKqlZUYYZEPuFWDmhJAmkROlyMK
	 H+R94fbfIJ1vHbuANU5mhY7z3Nc4sSGS5T6VzL9tXZqMcYs9FEDPdVA44DtIqqfjo9flU
	 Uk0HYxtEt0KCLK9CcOF/S+Y1eyXLb12gTlhJX5osBmfbO+mYdkYs2/ERHU9iJfrLWIGS1
	 oqY2B0BBex6bt40vbAuqMEerDRY5JpDEMQVi/0zkFxZX8lrCZ9VNP/753uinOxPu/sd01
	 u4pOuK0X+k3aQV6RgDQ5BMBHXT9v2B9x4grR88TapDHFGx+xgVvW7/G9/+69Zdui7AQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385340;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ppsR32ZkbXNVC550btOvBI6G6csMMfN2W//aPNi7gnQ=;
	b=iqRTVq2+/xumRg4OC8rjzixNiJG4vKR/VEheQYAeFYoo9ZOWLvge2XGVAWUCImO+hmLo
	 Y53X8dCrroC1lDZ9bzQQkJdLKJlXK1DxpuImfSkN7u6y26ujqF1sfz1vabHQTz+fTd70K
	 wvG3O6b5v11NgrDJV42+JMuGnETIIAgIrCEUJy4q2G2JWDcLVKwuD7stF2kC4TE61SgLb
	 kaTWDYuBnzIHom0OfGQmt5ScjGQRVXdzRlYmzbWWwh1PPXpP1QeRxj0e6NlpnOhfXq06A
	 4DmAKPytCgZ8pe+XxkK+pFdwfCyjxniNWM5gFQz9hy33gTJ4IW7C6Johxhtsz9NvxOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UEtfUZwB;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D298D606A330
	for <platform-driver-x86@vger.kernel.org>; Fri,  4 Dec 2026 11:55:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D298D606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UEtfUZwB
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-386d1859e1cso847594eec.0
        for <platform-driver-x86@vger.kernel.org>; Fri, 04 Dec 2026 03:55:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796385339; x=1796990139; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ppsR32ZkbXNVC550btOvBI6G6csMMfN2W//aPNi7gnQ=;
        b=UEtfUZwBh9d0BtcI8AKnSBqAzTx4uGKOFxJwexAzBd5u4nx0sUTzZjAqM56/M2+QFy
         lH685U4SP7cGXJCvPcGHE9WiqatDyl6zoS+kba/XuHXbGO8C6Z8fn6nzklpegAHOBPnO
         iReMb1kffotTBSZAS0kKawWTQuroz9EKJwK+2BhSYUa5IlKZ/WekpRbalTT33Z2wB5fr
         oC8zFrInXhVYmGTtq8g+PQ+cCHvTihhmHkIh1ayrUKXXtbvbhA5nvOvop/ess6tfF4Yd
         TiwqkJn8ltN3cclAihqiySD5sLhtt3/KJWXxvhYlcrFa64cjQZxTLBLe86Hxl9e0yMJU
         tv1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796385339; x=1796990139;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ppsR32ZkbXNVC550btOvBI6G6csMMfN2W//aPNi7gnQ=;
        b=HKSDHisGWtG81KxGKPzWIE6VY8Lfqx03WyUrxCHa/1Cy8KqUr8o4Zz1EVYVrlVGLvK
         Hz51HtRGaTsr2TFli3RR/FLCyfoDjL+vTTIF2/TK4KHQ0L2OOtUc9m2vBGdHaixIfJBg
         LjuI32pRnxW63y0He+Ew9gLN0oGW4UOhFK0c8VT8bfG5kTYs+Bz4E3lpmsN3TouvpDKd
         Cx5HCgskRJOyKRR3V6Pqh3croh/60cHI/PM9TpanxiXwTN6kcD6gVaP8la1EK2SzhmQF
         KtdeaWGJcrFaM7QrBcd+j12LSFtqFffDTTtvjBlLHTRhj2Fpp2PgHAOekIF/saP2Ekt5
         Wk+w==
X-Forwarded-Encrypted: i=1; AL+hErE9LMQmirY4vn50FU5Y4kRex+UovLLD7UWG2+OA+126WWo1tkpRnxLSAswi0jmXCMCke2+ktt5H4cjjGFPemGEUeNWA@vger.kernel.org
X-Gm-Message-State: APuU4Z/9M1QAQ+SU0d30d6YciXInyNDLYBexBwAVvvTOrphkUqu8EzBD
	6xktSJZLwSI3+6DWffXQMlsWcFlVcW+2EumH8AfR4UMx4SsBHW+h79YU
X-Gm-Gg: AZFdTZfNtYfJJn4E7LvTEThsUdO1tusskJRD+1BNfiCUnVJYFnYlLd++YTK+r2gtNaK
	84mEhbhxDzRqSTHwHxIyNTji/dseDgL1fX8hOTVRYMCuO49OK2Y5OUpiTiCP8/6rWO9BVSKzmrD
	uhPhduCRyO1mDtmOBwctIZYStnjfrC/OTS6GFLlTWiTSToB04q5iAhCxK1uSyOSSHnO14+7hZ6s
	WkhqGeyUrUz/r3sLFPRiIwAdE09oQ9g7fBh7d6L7RdqbK0eWaXRkTG025YtuaMNg7bDwqFFQASv
	XlLU8BDfoegOwQwjGa1O0w5A4i8MNEv7ilYF8C7j9wmnQFEXhmjqMk0bBYHLYdajq6qA4BbILzC
	H5KmEP6ZNqh0y+NCiXSAZidnpI/0RySFdThtUReKhljyWIrblPycLPT0Bfx9Ll6+Ed0eoVaCi+H
	Qs2YnNa42gQSWOMtiYz+LXGLKKy/izP92aAglq6zdf72Bg6QKsxgRrABu5gK3pzP3LyTY5MeLTz
	NaFQT+fY6PagRDwj3t3clKzLyPQpXxSsBrpovmAN36E4gVLa7FAx/NRir05Q3L4J2kxb8d0RNgv
	VI++jo47hBLICtE90uNk/6eZHduUlDzGzYVEOgvr/txEsxxHcWk+QHko76Ms5ywgAUCg7VbO+5s
	5Ir57psFJJLzVSWrF5gTk0kjVVeCcKtTuvSaJT+4U4D0=
X-Received: by 2002:a05:7300:c011:20b0:386:1901:d994 with SMTP id 5a478bee46e88-38752091748mr2014935eec.5.1796385338827;
        Fri, 04 Dec 2026 03:55:38 -0800 (PST)
Received: from aster-ThinkPad-X9-14-Gen-1 ([2400:2410:5f2b:700:8c41:4d5e:165c:c15a])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bdedbsm7810823eec.12.2026.12.04.03.55.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:55:38 -0800 (PST)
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
Subject: [PATCH v3 2/2] platform/x86: thinkpad_acpi: Fix fan speed reporting on X9 Gen 1
Date: Fri,  4 Dec 2026 20:54:29 +0900
Message-ID: <20261204115429.177264-2-vishnuocv@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204115429.177264-1-vishnuocv@gmail.com>
References: <20261204115429.177264-1-vishnuocv@gmail.com>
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
fan control is disabled when TPACPI_FAN_2REG is set. Only report
second fan control as enabled at boot when it actually is.

Tested on X9-14 Gen 1 (BIOS N4DET42W, EC N4DHT39W).

Reviewed-by: Huang Wei <huangwei@kylinos.cn>
Reviewed-by: Mark Pearson <mpearson-lenovo@squebb.ca>
Reviewed-by: Rong Zhang <i@rong.moe>
Signed-off-by: Vishnu Sankar <vishnuocv@gmail.com>
---
 drivers/platform/x86/lenovo/thinkpad_acpi.c | 59 ++++++++++++++++++---
 1 file changed, 52 insertions(+), 7 deletions(-)

diff --git a/drivers/platform/x86/lenovo/thinkpad_acpi.c b/drivers/platform/x86/lenovo/thinkpad_acpi.c
index fbc5a69bc016..e2869f68d81e 100644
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
@@ -8205,10 +8215,27 @@ static int fan_get_status_safe(u8 *status)
 /* Read a 16-bit RPM register pair (LSB at offset, MSB at offset + 1) */
 static bool fan_read_rpm(u8 offset, unsigned int *rpm)
 {
-	u8 hi, lo;
+	u8 hi, lo, hi2;
+	int retries = 3;
 
-	if (!acpi_ec_read(offset, &lo) || !acpi_ec_read(offset + 1, &hi))
-		return false;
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
 
 	*rpm = (hi << 8) | lo;
 	return true;
@@ -8261,7 +8288,8 @@ static int fan2_get_speed(unsigned int *speed)
 		if (unlikely(!fan_select_fan2()))
 			return -EIO;
 
-		rc = !fan_read_rpm(fan_rpm_offset, &rpm);
+		rc = !fan_read_rpm(fan2_with_own_rpm_reg ? fan2_rpm_offset : fan_rpm_offset,
+				   &rpm);
 
 		fan_select_fan1(); /* play it safe */
 		if (rc)
@@ -8888,6 +8916,8 @@ static const struct attribute_group fan_driver_attr_group = {
 #define TPACPI_FAN_DECRPM	0x0020		/* For ECFW's with RPM in register as decimal */
 #define TPACPI_FAN_TPR		0x0040		/* Fan speed is in Ticks Per Revolution */
 #define TPACPI_FAN_NOACPI	0x0080		/* Don't use ACPI methods even if detected */
+#define TPACPI_FAN_2REG		0x0100		/* Fan2 RPM in EC regs 0x82/0x83, no fan select */
+#define TPACPI_FAN_UNLATCH	0x0200		/* RPM registers are not latched */
 
 static const struct tpacpi_quirk fan_quirk_table[] __initconst = {
 	TPACPI_QEC_IBM('1', 'Y', TPACPI_FAN_Q1),
@@ -8923,6 +8953,8 @@ static const struct tpacpi_quirk fan_quirk_table[] __initconst = {
 	TPACPI_Q_LNV3('R', '0', '0', TPACPI_FAN_NOACPI),/* E560 */
 	TPACPI_Q_LNV3('R', '1', '2', TPACPI_FAN_NOACPI),/* T495 */
 	TPACPI_Q_LNV3('R', '1', '3', TPACPI_FAN_NOACPI),/* T495s */
+	TPACPI_Q_LNV3('N', '4', 'D', TPACPI_FAN_2REG | TPACPI_FAN_UNLATCH),	/* X9-14 Gen 1 */
+	TPACPI_Q_LNV3('N', '4', 'C', TPACPI_FAN_2REG | TPACPI_FAN_UNLATCH),	/* X9-15 Gen 1 */
 };
 
 static int __init fan_init(struct ibm_init_struct *iibm)
@@ -8974,6 +9006,12 @@ static int __init fan_init(struct ibm_init_struct *iibm)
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
@@ -9008,9 +9046,16 @@ static int __init fan_init(struct ibm_init_struct *iibm)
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

