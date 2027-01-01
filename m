Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798840293;
	b=MYFO0hjOawLh2VLXGxnztMVCcU9ofJZA3HrgCUgolJ4Z6/M5dep5GvYuvI1FOVCWsB8x
	 QnxO4balG7S5zLfwBE3OgzJU25gsMgKvCQ/GY4tnrhtyx8FfEiR+3CQ10sk7ak3iwc5VZ
	 cbvENUUK3pjqDSIw/GGZpyU7rKEr3XM1hXfV2N+55RpoKqcjR1aTO/g+ZiEjt8vecvA6G
	 XzBWGRbOS3gdCzE0xeOef40dKPmCs6JD/QNA5IuHwye2gMYPnjtDcAv42RcZjKoK/BYOq
	 +z2VFCCero5syX8CwTuPZn1LI61C7fS+5pc0dF3xa62rPhc0X8Hi/xU+rXpay1CB0/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798840293;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=phOTPP62JmfFwVRFsE7hMMJ7sbplC1zJkV3RmilfzII=;
	b=OA6pihqBt4j9QvBPhX0cqJymQm4YvjN3PGf3thSvA5nYnm22ZUyWPhsNwaelDuH4nO+t
	 LsX+xxeYu08F4V0TGIUtiBDELWRPg5XaMs1r662DE43Mks2AzPoedXg9SjQDUoIIDB+bp
	 So0KSAt84uzdR/32xOVFjJcqFHrszH1ajv9q/UCTD3W+gIEI+1sGgtsoXIN6B2Lh1t4uM
	 c1HNgIJHpWWjdlFY+equGwpFy+xLNZBYhh3fzdh8naBCHqKlmr++pZxkjf1j3Bx9bzMKU
	 QGVp7CbVhX7rTwpvCbxsbvybl/70HPGJkM8TlYi8WnFHWyLila37yjEmZkj4cPPQ3nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d7P+cEdX;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 387AB606A684
	for <platform-driver-x86@vger.kernel.org>; Fri,  1 Jan 2027 21:51:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 387AB606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d7P+cEdX
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4efc9afdbe8so5253987f8f.1
        for <platform-driver-x86@vger.kernel.org>; Fri, 01 Jan 2027 13:51:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798840291; x=1799445091; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=phOTPP62JmfFwVRFsE7hMMJ7sbplC1zJkV3RmilfzII=;
        b=d7P+cEdXz9CyHKVxCfQfSxv5t9Z+nGkTx7uHwI6P4bRRNN/KegY5KEHO2OaenO+bAO
         LCcZM7JURsNntOP3lHoBOPVdC7uMQjUUyxsLZIwEN4QGlkHbJVvJg8lSc4ZP2b3ZU3D/
         h/1m8zhzh1THty+/Tak8+eSdImGU1qoefnC+7zY1LFokGHAVuFHZTE4U+AhYUV5uba3t
         P3rlGIZaPtNmrnqMxYrFjdLUcIXLbeoWAQ9BO6U+QVPQNUsfQp9T9ps0wMIa+22ubfn2
         rmXICgN/5PNtsKMiSF+YHU8zYZR7ozfvBQ2vcZjdDx2q2dxJZ202ieTNr5NSzy3KcXs5
         q+YQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798840291; x=1799445091;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=phOTPP62JmfFwVRFsE7hMMJ7sbplC1zJkV3RmilfzII=;
        b=By3veeli6ziUkD2CK1vkCq1oUFq5/S5oHM5R1YUriivb3/2G9g3Cjm02tsQGZU9hyX
         ZAHYJ9qFjXDMf7/GPc71ZUyyJUJzwbvtq+AvysWZWzJfFAf6ObyIP8cx68THZY9sbCeu
         GBXW34ybckeYDufTRYTJsL7WdNF6TU1xoBPWjV+ThPKcnL/pligftFhv2SMEkg2+vwbb
         BxDH87tblemUZX8VfEEzWa1LBAH6eLLGLeb3UB/5KAB2+bbZlb0NXdUijDukIXg4nXoC
         GY7ZNulRPX0dY75Cbe+5qoxvmyitqfr4pAvsM6ndQ9fXmZSggUiQ+mfRe0bge0zCaK0p
         mNnw==
X-Forwarded-Encrypted: i=1; AL+hErGAn9Q+eqkNmlrtyq2rUFtOHP5KgjtGx+FNoByKX2YGQ9XFFQYLTiog4O75VFkf4CHT2Y1gXtUOp2qeFrTLkmo37820@vger.kernel.org
X-Gm-Message-State: AB4q+uHOUiOQh6cU7D+2e7HyPclz/VjD8tT0KquIm8fZzY/tnJ046O2C
	Zw9e39KhcQIakBce9lXJkwpZRPZq5uMRIgFREtKDOpOnL5Te4wzK43cV
X-Gm-Gg: AZFdTZdQ4xWUbLN274r4B3seNFQp9u//O8r0s03oJpMu8/MK4++vOwz06SFEeFsz5YC
	l6qma1wwGa60rf5DPcueOj+Q0XoFTd3seEHAGqI18rMarwGAceLkq8cXGmCmbbRYiNbeD+SRfEK
	tCNKd9FdTxAaUisnAQPqINqsO16o+jAFSU1YeLZuQ2sevcWadaAvfWZXuXyZXU0ZyTQ5lQVhTzg
	DlPTBzgbSCRg25Bj9wdnHk4fI1+aHGzKn2F2Qb1WX576QXsl9SszMhXs/CXbvlUmIOo/XRHxZZB
	ZBdJeKQ/oUj6ZWdxNtkI7EjrQoqImUp00+XF1fGsWCrTJ40IiDf7hlklz7ESNVKD5uJTXKnpQAu
	Nb/Tw9OIlbBnab0EFnJt+RMn9/IAFHQdqlPon7cwDqe+tvnYJ4OY5EXcXAANdDdIcINOEyf+e/r
	PvcdjjqYVTU7OJVQYeDwH3z3t3PEXWtdyWWL8FsgyTkaDAvaWywGuHm/PDDez1qj8zu0k9XF106
	cAPcOTUa4j9+WtOamdMh7cnd/AAQLvgB3aQOop23QsK+IHnYB0zQk1czD8fJgLea7a0ICLYPQsp
	VTnY9Y+dODwAwFdJn6PsIFExoFm9+/BV2jYdSLnTSO7RZQyozAbH5Nk1KmU2iCn9DaQDhlQiAGf
	vKPQK6Sqjr3CS+l2Zpmm8nNoa326IEuEgJOc=
X-Received: by 2002:a05:600d:82c4:b0:4bd:b66a:f585 with SMTP id 5b1f17b1804b1-4bdcf8cc7famr550236375e9.18.1798840291543;
        Fri, 01 Jan 2027 13:51:31 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8013:8f63:31aa:646a:d6be:36ad])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb102b098sm872161115e9.7.2027.01.01.13.51.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 13:51:31 -0800 (PST)
From: Maurizio Casciano <mauriziocasciano7@gmail.com>
To: hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com,
	rafael@kernel.org
Cc: linux-acpi@vger.kernel.org,
	platform-driver-x86@vger.kernel.org,
	lenb@kernel.org,
	i@rong.moe,
	dmitry.torokhov@gmail.com,
	jekhor@gmail.com,
	andriy.shevchenko@linux.intel.com,
	bartosz.golaszewski@oss.qualcomm.com,
	dakr@kernel.org
Subject: [PATCH v10 2/3] ACPI: x86: Skip DRV2604 I2C client enumeration on Lenovo Yogabook YB1-X91
Date: Fri,  1 Jan 2027 22:51:23 +0100
Message-ID: <20270101215120.1106701-7-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270101215120.1106701-5-mauriziocasciano7@gmail.com>
References: <20270101215120.1106701-5-mauriziocasciano7@gmail.com>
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

From: Hans de Goede <johannes.goede@oss.qualcomm.com>

The drv260x driver for the TI DRV2604L haptics chip needs some
platform-data which is not provided by the ACPI tables.

Add a new ACPI_QUIRK_SKIP_SOME_I2C_CLIENTS quirk flag for devices where
skipping the enumeration of all I2C clients is undesirable and add
a new i2c_acpi_known_bad_ids[] acpi-device-id array with ACPI device-ids
for I2C clients where the platform code needs to add extra platform data.

And finally use this to add a new quirk for the Lenovo Yogabook YB1-X91
skipping instantiation of the DRV2604 I2C clients. These clients will
instead be instantiated by the x86-android-tablets code, with
the necessary platform data added. The x86-android-tablets code already
instantiates the missing fuel-gauge on these tablets.

Signed-off-by: Hans de Goede <johannes.goede@oss.qualcomm.com>
Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---
OpenAI Codex assisted with adapting the initializer and testing.

 drivers/acpi/x86/utils.c | 26 +++++++++++++++++++++++++-
 1 file changed, 25 insertions(+), 1 deletion(-)

diff --git a/drivers/acpi/x86/utils.c b/drivers/acpi/x86/utils.c
index b6ef5dfb662a6..5b1e8b274d8a6 100644
--- a/drivers/acpi/x86/utils.c
+++ b/drivers/acpi/x86/utils.c
@@ -282,6 +282,7 @@ bool force_storage_d3(void)
 #define ACPI_QUIRK_SKIP_ACPI_AC_AND_BATTERY			BIT(4)
 #define ACPI_QUIRK_USE_ACPI_AC_AND_BATTERY			BIT(5)
 #define ACPI_QUIRK_SKIP_GPIO_EVENT_HANDLERS			BIT(6)
+#define ACPI_QUIRK_SKIP_SOME_I2C_CLIENTS			BIT(7)
 
 static const struct dmi_system_id acpi_quirk_skip_dmi_ids[] = {
 	/*
@@ -355,7 +356,7 @@ static const struct dmi_system_id acpi_quirk_skip_dmi_ids[] = {
 					ACPI_QUIRK_SKIP_GPIO_EVENT_HANDLERS),
 	},
 	{
-		/* Lenovo Yoga Book X90F/L */
+		/* Lenovo Yoga Book X90F/L (Android BIOS / ACPI tables) */
 		.matches = {
 			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "Intel Corporation"),
 			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "CHERRYVIEW D1 PLATFORM"),
@@ -366,6 +367,15 @@ static const struct dmi_system_id acpi_quirk_skip_dmi_ids[] = {
 					ACPI_QUIRK_SKIP_ACPI_AC_AND_BATTERY |
 					ACPI_QUIRK_SKIP_GPIO_EVENT_HANDLERS),
 	},
+	{
+		/* Lenovo Yoga Book X91F/L (Windows BIOS / ACPI tables) */
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "LENOVO"),
+			/* Exclude the ending F/L to match both variants */
+			DMI_MATCH(DMI_PRODUCT_NAME, "Lenovo YB1-X91"),
+		},
+		.driver_data = (void *)(ACPI_QUIRK_SKIP_SOME_I2C_CLIENTS),
+	},
 	{
 		/* Lenovo Yoga Tablet 2 1050F/L */
 		.matches = {
@@ -473,6 +483,16 @@ static const struct acpi_device_id i2c_acpi_known_good_ids[] = {
 	{ }
 };
 
+/*
+ * On some devices the tables are mostly ok and instantiating i2c-clients
+ * should only be skipped for some devices because the drivers require extra
+ * platform data which will be provided by the x86-android-tablets code.
+ */
+static const struct acpi_device_id i2c_acpi_known_bad_ids[] = {
+	{ .id = "DRV2604" }, /* TI DRV2604L haptics */
+	{ }
+};
+
 bool acpi_quirk_skip_i2c_client_enumeration(struct acpi_device *adev)
 {
 	const struct dmi_system_id *dmi_id;
@@ -483,6 +503,10 @@ bool acpi_quirk_skip_i2c_client_enumeration(struct acpi_device *adev)
 		return false;
 
 	quirks = (unsigned long)dmi_id->driver_data;
+
+	if (quirks & ACPI_QUIRK_SKIP_SOME_I2C_CLIENTS)
+		return !acpi_match_device_ids(adev, i2c_acpi_known_bad_ids);
+
 	if (!(quirks & ACPI_QUIRK_SKIP_I2C_CLIENTS))
 		return false;
 
