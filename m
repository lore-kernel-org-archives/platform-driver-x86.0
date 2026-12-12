Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797050540;
	b=VOtucXihZKs7Jp5IA5YdZW2DcLWLrjYi0CBgV5rHXQwTUPSAzOxqIrcsMI0X4ZoOqyAR
	 UXqK7tskhf7IRe119t9emwF4Ws9ohvjNGZpTH9+FASh1p81F1klTPouDpOU6006b8/z2/
	 0XuaCEKwajVa/cAX0QSdr6aNRG7ewq1UclkdlT2J7o+pwplsSid4L9P33cCOuOmIVF3DD
	 5qgL+6+kYgfbVW0dGZAi6mdT93fyTqFoSnBYZQBcxVywOZn4gjKhkStlv/hRML1koH9tG
	 oaKXwEwWega2W2EqP+/K9mJlTPu8lpsmoPeigurqg4NgLcFMEJy1n7sB4vUJxVcIb4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797050540;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=N9D3BwTfSqPHDCpS60RtGlpeQ+N60GUL1QMh691OdBM=;
	b=a74kEwp/Lxl1sEuokTwobCwA0Chgjwg3GuHVdkHPDuSTdWqb2fwsWp0kb5y87A9j0pVa
	 1gSv+8/TpCJgicpZXqztjAKnlPV3jM/EsEqvIQ4Yl8fLPIp9/zLQG6se+BZdpyMnOp2Z9
	 OocCpl1ktgqp/faacsX3jsjlKSaROPyStUzyKOZ6SvgwRP3qq8NVY609I6r7dGF79cAN8
	 l7HKKyv+Kh7oTvBC3xFy2h37FdqWAKWtHBT1tGyecsyl4KjMOjVdb9FFi2Tim5tHvPa4J
	 mZVnel9Fa0GUxeBSSuBpsUB+JpPSLdIuKrfic+/y0Yv2SlIRaNsFnya3tPvTGhfX8lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zgT34iL4;
	arc=none smtp.remote-ip=209.85.210.44
Received: from mail-ot1-f44.google.com (mail-ot1-f44.google.com [209.85.210.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6C56606A325
	for <platform-driver-x86@vger.kernel.org>; Sat, 12 Dec 2026 04:42:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6C56606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zgT34iL4
Received: by mail-ot1-f44.google.com with SMTP id 46e09a7af769-8479f46ecd8so783479a34.0
        for <platform-driver-x86@vger.kernel.org>; Fri, 11 Dec 2026 20:42:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797050539; x=1797655339; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=N9D3BwTfSqPHDCpS60RtGlpeQ+N60GUL1QMh691OdBM=;
        b=zgT34iL4OKKPR/DgbQo4sW4lstMhk2D1u1ZMiJCFv2XD5uY99xWN9J5HJfggul49MT
         6lSj+ofLAM07EgGVSP3D97lh0mHjf+oT4mIb327U9ALAQDLafbjWDtMEBrvKyPs4B/01
         VBLe0zROUyQa1PXTgN6aFyJfMXu/3nPSGZXtiYX/D8zqxAfqoVyrqIBw8ODoGs4weWw2
         V8Ciq9jWS9u7hCsa7iAhUlKsO0fAdnBdRil/YZAoXGk5rAiA9f++XhRcQhiV3Bpr4wfK
         8EBh4nEJmpd4kwBRPlT5McqiGkBLWhcEmlE4DbQT3mW2u6FdHHdRRjG2G+u70j4LowdM
         hiVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797050539; x=1797655339;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N9D3BwTfSqPHDCpS60RtGlpeQ+N60GUL1QMh691OdBM=;
        b=Fwng+gG9DPCLyy860Nr1iJ+UdfmSg+fb0poIkSryGbbvFVALhKdWBKAcR1PxzK2cxq
         orEjjBcItSoX+M6cTOEWETSHireG3/cBdinjcWPS8Bfg/sKIvaN/d/u78AYGEyIV0OiH
         fxv41IWwF5aI4fmY9L35wMz5ImWOifg1ewPt3aKwRkPQBEL4ItwGLnJ460W1CdDNOfCZ
         Kewb43GlFdB99ewNvhBtXVkSQnSZwxtidDy3PY5GgPcQlRuMdCB0NIStt7A/uPAz1pJN
         u2cx7Lx+/EN/AcrSWq6PjDrlOZiY1M8ydhcElk55dQk6b+C+Ix5TvvwXjoXuCPUNX92y
         /VFQ==
X-Gm-Message-State: APuU4Z+ITXShbg1MhHkCW8HBQ4nHu/a8OxCQ49z0/Shb63aFBh7iF4fD
	XWqQ1qrHAsNYDtmYaRTU9B4dM8M1JvTe7SLRlgsTKpQ+nPSb3wfs1NVssgk65+1n
X-Gm-Gg: AZFdTZe0REzytJO1OwkfPWVwpLoS4LukAk6nuPXJb0KCOVOKTv4vtu9vuIdzxRf8MRF
	59tPweM9G2O/qot1ipEuHS473gbv/xi1soJkdJX0wN2hiUs77UqZDzn8gx7oCHamTlM0SbyBqAJ
	WzBudReWJrvKCaqxyjymqxd+IIDAkfAkJhxDF+9NPFFyseEv94nYLOFQJ97IJaN0+XOlleunVeF
	m/GQN+vxJZCjsUsX5d4bR0IXRgR3HyCMMg5qWma8pRDaTG+j5DKVYy6DidSmAnKWlOuUFJOQrD8
	b86pDqg96tFOA3+lZRpOyLmkguotF9JuNLqAMgYF8896YpYXVC6uylca8bJtNKrVJuPSYx90L4V
	edCbE9jev9bzLX3g1CbXjA1KLmy46KTWv4A/zZxlT2TVHXzst9R2+a9qQUIHl0m5yrF9nYgxeXI
	KBhu/CGd4g6UM4/ZCfMSWazr5eZYZpdkR9uXUoznn3kM/XzmyHT9zNrpIyNkIE9stEsOlv4Z2lg
	UQGRVxx2NoE5dhTzFkVnoZrGQAqBIq72GDGwnmQGDAliv3iwXpOS0Mb8weYj3TGP826BaOQAxJ0
	QWrkaAEc+cdqv2kphP6wcoKYx4gxhnDttAFsjIYbdiB+4eS+TdDXQFUkYpnPCaYIl8rwfdSFLEJ
	emJM/QvsPUAt8kWUE7mw=
X-Received: by 2002:a05:6830:2b13:b0:862:b2c2:9abb with SMTP id 46e09a7af769-8645bf4266dmr4983828a34.15.1797050538643;
        Fri, 11 Dec 2026 20:42:18 -0800 (PST)
Received: from brand8arry55-ThinkPad-X1-Tablet-3rd ([2806:2f0:74e1:feb4:64ea:c9c1:5b92:5b70])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646fd3cc2dsm546311a34.13.2026.12.11.20.42.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 20:42:18 -0800 (PST)
From: Brandon C Roque <fiestasymaswilly@gmail.com>
To: platform-driver-x86@vger.kernel.org,
	hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com
Cc: dan.scally@ideasonboard.com,
	sakari.ailus@linux.intel.com,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Brandon C Roque <fiestasymaswilly@gmail.com>
Subject: [PATCH] platform/x86: int3472: Add board data for ThinkPad X1 Tablet Gen 3
Date: Fri, 11 Dec 2026 22:41:51 -0600
Message-ID: <20261212044151.20540-1-fiestasymaswilly@gmail.com>
X-Mailer: git-send-email 2.55.0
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

The Lenovo ThinkPad X1 Tablet Gen 3 (20KKS0S901) has an OV8858 rear
camera (ACPI HID INT3477) with a DW9714 VCM, powered by a TPS68470 PMIC
(INT3472:05) whose CLDB is of the "Windows" control_logic_type. Without
board data the PMIC driver fails with -ENODEV ("No board-data found for
this model") and the rear camera never probes.

The wiring is the same as the one already used for the Dell Latitude
5285: CORE feeds dvdd, ANA feeds avdd, VSIO feeds dovdd, GPIO9 is the
sensor reset and GPIO7 the powerdown line, both active low. In addition,
the VCM regulator supplies the "vcc" input of the DW9714 focus
actuator, which is needed to avoid I2C errors when the lens driver
probes.

No static clock consumers are added: _DEP on the sensor works on this
model, so the sensor clock is provided through the regular path.

The OV8858 sensor and INT3477 are already handled by ov8858 and
ipu-bridge, so only the board data is missing.

Tested on real hardware with kernel 7.3: ipu3-cio2 finds the sensor,
ov8858 detects revision 0xb2, the dw9714 probes without errors, and
libcamera captures frames from the "Internal back camera".

Signed-off-by: Brandon C Roque <fiestasymaswilly@gmail.com>
---
 .../x86/intel/int3472/tps68470_board_data.c   | 98 +++++++++++++++++++
 1 file changed, 98 insertions(+)

diff --git a/drivers/platform/x86/intel/int3472/tps68470_board_data.c b/drivers/platform/x86/intel/int3472/tps68470_board_data.c
index 90094732e..7ee5227a1 100644
--- a/drivers/platform/x86/intel/int3472/tps68470_board_data.c
+++ b/drivers/platform/x86/intel/int3472/tps68470_board_data.c
@@ -617,6 +617,97 @@ static const struct int3472_tps68470_board_data dell_5285_tps68470_board_data =
 	},
 };
 
+/* Settings for Lenovo ThinkPad X1 Tablet Gen 3 */
+
+static struct regulator_consumer_supply lenovo_x1_tablet3_ana_consumer_supplies[] = {
+	REGULATOR_SUPPLY("avdd", "i2c-INT3477:00"),
+};
+
+static struct regulator_consumer_supply lenovo_x1_tablet3_core_consumer_supplies[] = {
+	REGULATOR_SUPPLY("dvdd", "i2c-INT3477:00"),
+};
+
+static struct regulator_consumer_supply lenovo_x1_tablet3_vcm_consumer_supplies[] = {
+	REGULATOR_SUPPLY("vcc", "i2c-INT3477:00-VCM"),
+};
+
+static struct regulator_consumer_supply lenovo_x1_tablet3_vsio_consumer_supplies[] = {
+	REGULATOR_SUPPLY("dovdd", "i2c-INT3477:00"),
+};
+
+static const struct regulator_init_data lenovo_x1_tablet3_tps68470_core_reg_init_data = {
+	.constraints = {
+		.min_uV = 1200000,
+		.max_uV = 1200000,
+		.apply_uV = 1,
+		.valid_ops_mask = REGULATOR_CHANGE_STATUS,
+	},
+	.num_consumer_supplies = ARRAY_SIZE(lenovo_x1_tablet3_core_consumer_supplies),
+	.consumer_supplies = lenovo_x1_tablet3_core_consumer_supplies,
+};
+
+static const struct regulator_init_data lenovo_x1_tablet3_tps68470_ana_reg_init_data = {
+	.constraints = {
+		.min_uV = 2815200,
+		.max_uV = 2815200,
+		.apply_uV = 1,
+		.valid_ops_mask = REGULATOR_CHANGE_STATUS,
+	},
+	.num_consumer_supplies = ARRAY_SIZE(lenovo_x1_tablet3_ana_consumer_supplies),
+	.consumer_supplies = lenovo_x1_tablet3_ana_consumer_supplies,
+};
+
+static const struct regulator_init_data lenovo_x1_tablet3_tps68470_vcm_reg_init_data = {
+	.constraints = {
+		.min_uV = 2815200,
+		.max_uV = 2815200,
+		.apply_uV = 1,
+		.valid_ops_mask = REGULATOR_CHANGE_STATUS,
+	},
+	.num_consumer_supplies = ARRAY_SIZE(lenovo_x1_tablet3_vcm_consumer_supplies),
+	.consumer_supplies = lenovo_x1_tablet3_vcm_consumer_supplies,
+};
+
+static const struct regulator_init_data lenovo_x1_tablet3_tps68470_vsio_reg_init_data = {
+	.constraints = {
+		.min_uV = 1800600,
+		.max_uV = 1800600,
+		.apply_uV = 1,
+		.valid_ops_mask = REGULATOR_CHANGE_STATUS,
+	},
+	.num_consumer_supplies = ARRAY_SIZE(lenovo_x1_tablet3_vsio_consumer_supplies),
+	.consumer_supplies = lenovo_x1_tablet3_vsio_consumer_supplies,
+};
+
+static const struct tps68470_regulator_platform_data lenovo_x1_tablet3_tps68470_pdata = {
+	.reg_init_data = {
+		[TPS68470_CORE] = &lenovo_x1_tablet3_tps68470_core_reg_init_data,
+		[TPS68470_ANA] = &lenovo_x1_tablet3_tps68470_ana_reg_init_data,
+		[TPS68470_VCM] = &lenovo_x1_tablet3_tps68470_vcm_reg_init_data,
+		[TPS68470_VIO] = &common_tps68470_vio_reg_init_data,
+		[TPS68470_VSIO] = &lenovo_x1_tablet3_tps68470_vsio_reg_init_data,
+	},
+};
+
+static struct gpiod_lookup_table lenovo_x1_tablet3_int3477_gpios = {
+	.dev_id = "i2c-INT3477:00",
+	.table = {
+		/* Same secondary-camera GPIOs as the Dell Latitude 5285 */
+		GPIO_LOOKUP("tps68470-gpio", 9, "reset", GPIO_ACTIVE_LOW),
+		GPIO_LOOKUP("tps68470-gpio", 7, "powerdown", GPIO_ACTIVE_LOW),
+		{ }
+	}
+};
+
+static const struct int3472_tps68470_board_data lenovo_x1_tablet3_tps68470_board_data = {
+	.dev_name = "i2c-INT3472:05",
+	.tps68470_regulator_pdata = &lenovo_x1_tablet3_tps68470_pdata,
+	.n_gpiod_lookups = 1,
+	.tps68470_gpio_lookup_tables = {
+		&lenovo_x1_tablet3_int3477_gpios,
+	},
+};
+
 static const struct dmi_system_id int3472_tps68470_board_data_table[] = {
 	{
 		.matches = {
@@ -684,6 +775,13 @@ static const struct dmi_system_id int3472_tps68470_board_data_table[] = {
 		},
 		.driver_data = (void *)&dell_5285_tps68470_board_data,
 	},
+	{
+		.matches = {
+			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "LENOVO"),
+			DMI_EXACT_MATCH(DMI_PRODUCT_VERSION, "ThinkPad X1 Tablet 3rd"),
+		},
+		.driver_data = (void *)&lenovo_x1_tablet3_tps68470_board_data,
+	},
 	{ }
 };
 
-- 
2.55.0

