Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798737884;
	b=VcEXFtrmqmIXY38FwhbvSBHSfXTb6nGSmNbSg9NOegnjaqXEcYdiYOvHHkHQ0V1YAUqu
	 EqgtFH9eMWGTirhc8ZAeXaJq5+neuCf+gzixZrKhbg9wlRxLFVOaT+kqU8XIQH/NWikyA
	 8sSOWwWSBBHl41h2m3b7g7wfN6JTM7FQDKuCKY2Nn6pk5nIoiN6XorBGpRzCZjWb8aNZM
	 PsMZep6kmpWKtJTh8eRBVjxOPVDCMAL24slaw6FRU1OK3WWNXP+3h5D58xZ5q+wM7OrOX
	 WR5BP5yWCp+zbtCqanVYToPZ2KPerfb1OJE79NITYImFgEXsbbcjHhktPCkdHUNGcuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798737884;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KUwD5qpecrQTShl39/608eP5v+JTVhKnqscg6nNZQ/I=;
	b=d5o/GdyiThydcTFr/ylFdlzbBGJdsNkWbtyT6UrFOE5sLey1UIZqp2Lpz9NpA1ihCx6Z
	 F3STXltLIn24UscKKtvYwZTjmKowD+jlNGvuB5PYXCPnseChHFLNn731Lx3yNBSH9Pqyl
	 btp9rNMbtFvnC4EgrQDKGvPr2MeyGUwj/G/cMDvUJEmPYM8End3lgllUOekbxLb49/f+6
	 yQc6xGUm4ga5VlzLFCGf9v1d2Zh1jGUMTW86SFUPYUaOTJNyVJHxDUuWCM7RBO1RqEqGi
	 Tkr3z3zWN3PytGlQPhkoA7Hkw9WNWf0QgmiPs861H1ud1UqZXmFO5Y91suH/6YSDHOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0rVSy1Ph;
	arc=none smtp.remote-ip=209.85.210.45
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B63D606A683
	for <platform-driver-x86@vger.kernel.org>; Thu, 31 Dec 2026 17:24:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B63D606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0rVSy1Ph
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-866d2f23036so4380292a34.1
        for <platform-driver-x86@vger.kernel.org>; Thu, 31 Dec 2026 09:24:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798737883; x=1799342683; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KUwD5qpecrQTShl39/608eP5v+JTVhKnqscg6nNZQ/I=;
        b=0rVSy1PhYzrnnvyPLvgWtR3K3eS0vCRJBdNawWUVUb0AQvHfkpYyoBCf/Pbm52gPN6
         0RjvE9UKKbLqT5cLcwLmsc8sZzOs74msNsBiKKqVDhZDmXhWs9Mkz3lqBVEQQrMZonNH
         km3mT3HT6/9TGUlDq3jYWGV4beISuRzsMDROENZXGqdz10rGR330g3X2UurchxtRfsnC
         QQ79KLHpbZ+i+FTBGgwgrK5rRJrLdNnIAe1//FgELwMymmreO2cxUlmqER7XPwo2khnB
         o5uU6p6KeoiAiCC1hYLVcPEPnTLp5pbQ58GnPTzMwXDpFOwKHW+kzqgBtUK+ZFSyWpix
         3iag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798737883; x=1799342683;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KUwD5qpecrQTShl39/608eP5v+JTVhKnqscg6nNZQ/I=;
        b=Es3MQh9ABXWM4G0gkBom71sF3OicFm1OAYuguLI7w4WUlizCBTDLVku1HN9IfknGEK
         HmiH+uuswtM07mn4m4SCLe6S82CgFBACyG6ACKKeG8FrEz962e7vhXMdy6p4BxmtKE90
         azhFCHb2vzvUBZKaJM5Cnx5gLDaUu9yGjVk0poxAoYjtrt36jTR3EkeQe2qmBafqwHlA
         49wwPIS3Hpr85quX2NHdxYHIqIN0ERlefVdDpTiyMNngH33V14pKaK/FTkth96RYI9T7
         bh6tLk1d3eyyXxgllCJrPgSw8O7ZXC8rdp3/Ik3B31BtA3AwNtYQW/y/1XFdAB9e1dJm
         7Teg==
X-Forwarded-Encrypted: i=1; AL+hErEXbOUyIcGROn192fWwNUYZFsebyduZA7LvoQOt86v9+ZVkCNZFuGRLTyF1YZ4iueAUPb7pgjG5Xm/57FmfIDIERePa@vger.kernel.org
X-Gm-Message-State: AB4q+uFAAQVbD511pSXjPNaecMWXHq2EvB1UWEtVi6xgBbBtV+CEzx4O
	L/uETXWsANBg/79oCw1AkKM+f0FvLiXI13pYuNvGo0FnluJM6Vt1cAJtyoUT5YqMlJQ=
X-Gm-Gg: AZFdTZc/H+ZBMOKvaO38SejYONKNLi4jXlZjQhxiaCFiop7CR7/kxqHkxh09rArwKv4
	PIig8fH0d35vzdyDiPGBie0h8JKXe+WOoQK9l5smkgtZ+agzDDNjVTDB7M1FKvG4WPwNpp+LMXQ
	RRv71/rmwwmO+Xwdj1Yf2BIZQ6YL1Dk6S+mjcZvR9poiN5ggdc5FNCapTRMqqH2y3EQxU7BxHVm
	mPFUvkI6ydBZIwlKA63yq4cT72OKjiGdOacfLGez1c+h1hHp09cvnLydfkW0AOl7UN98fE+uzEe
	hkzBDG8UPedsc6QCAMeUCVkO+Z8sqPEJ0/RlJi/ttscj5w6njIPVIEnIXvmRn/y9FF2cZQBSr0U
	ZVKEUxfPI73E4oqRna8TbfdVtqvrxXrBek6RAJai1a+tMS1qMEYqoQrOmUGVONkiKEnN2bk1sFL
	yGOfqH54/HhUz6amLVaRyHUjPy/hPXv/GZp/5LXcM+rPgHbUnkL21QqSwwnTbxkh4zpOZ7++vTG
	YeAteOhjBwG5w9v9NT/rTOOlFtw15R3T9dVLWeKXCduQCDWgifoWW+AgwV7nbxq/dw/DZTjy5gE
	ofOUYx0YkJk9isHbMCAY0tzZawbXItwhBP4p7CnCajHUwKjdLbDRlN67/QjPSQFd
X-Received: by 2002:a05:6830:6414:b0:866:78a9:d719 with SMTP id 46e09a7af769-8668404d7f2mr18625333a34.13.1798737883188;
        Thu, 31 Dec 2026 09:24:43 -0800 (PST)
Received: from PANARCH.guest.local ([173.240.86.229])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1ab624sm35516052a34.4.2026.12.31.09.24.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 09:24:42 -0800 (PST)
From: Jacob Robertson <jdrober98@gmail.com>
To: dan.scally@ideasonboard.com,
	sakari.ailus@linux.intel.com
Cc: hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com,
	linux-media@vger.kernel.org,
	platform-driver-x86@vger.kernel.org
Subject: [PATCH] platform/x86: int3472: Add board data for Panasonic CF-33 Mk1
Date: Thu, 31 Dec 2026 11:24:41 -0600
Message-ID: <20261231172441.3932-1-jdrober98@gmail.com>
X-Mailer: git-send-email 2.98.0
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

The Panasonic CF-33 Mk1 is missing board data for the TPS68470 PMIC. This is required to power the OV8858 rear camera sensor and DW9714 VCM. Add table entries to configure the regulators and GPIOs.

Signed-off-by: Jacob Robertson <jdrober98@gmail.com>
---
 .../x86/intel/int3472/tps68470_board_data.c   | 108 ++++++++++++++++++
 1 file changed, 108 insertions(+)

diff --git a/drivers/platform/x86/intel/int3472/tps68470_board_data.c b/drivers/platform/x86/intel/int3472/tps68470_board_data.c
index 3710b485e0f0..4e8b94df199c 100644
--- a/drivers/platform/x86/intel/int3472/tps68470_board_data.c
+++ b/drivers/platform/x86/intel/int3472/tps68470_board_data.c
@@ -364,6 +364,88 @@ static const struct tps68470_regulator_platform_data intel_nvl_tps68470_pdata =
 	},
 };
 
+/* Settings for Panasonic CF-33-1 Rugged Tablet */
+
+static struct regulator_consumer_supply int3477_core_consumer_supplies[] = {
+	REGULATOR_SUPPLY("dvdd", "i2c-INT3477:00"),
+};
+
+static struct regulator_consumer_supply int3477_ana_consumer_supplies[] = {
+	REGULATOR_SUPPLY("avdd", "i2c-INT3477:00"),
+};
+
+static struct regulator_consumer_supply int3477_vcm_consumer_supplies[] = {
+	REGULATOR_SUPPLY("vcc", "i2c-INT3477:00-VCM"),
+};
+
+static struct regulator_consumer_supply int3477_vsio_consumer_supplies[] = {
+	REGULATOR_SUPPLY("dovdd", "i2c-INT3477:00"),
+};
+
+static const struct regulator_init_data panasonic_cf33_1_tps68470_core_reg_init_data = {
+	.constraints = {
+		.min_uV = 1200000,
+		.max_uV = 1200000,
+		.apply_uV = true,
+		.valid_ops_mask = REGULATOR_CHANGE_STATUS,
+	},
+	.num_consumer_supplies = ARRAY_SIZE(int3477_core_consumer_supplies),
+	.consumer_supplies = int3477_core_consumer_supplies,
+};
+
+static const struct regulator_init_data panasonic_cf33_1_tps68470_ana_reg_init_data = {
+	.constraints = {
+		.min_uV = 2815200,
+		.max_uV = 2815200,
+		.apply_uV = true,
+		.valid_ops_mask = REGULATOR_CHANGE_STATUS,
+	},
+	.num_consumer_supplies = ARRAY_SIZE(int3477_ana_consumer_supplies),
+	.consumer_supplies = int3477_ana_consumer_supplies,
+};
+
+static const struct regulator_init_data panasonic_cf33_1_tps68470_vcm_reg_init_data = {
+	.constraints = {
+		.min_uV = 2815200,
+		.max_uV = 2815200,
+		.apply_uV = true,
+		.valid_ops_mask = REGULATOR_CHANGE_STATUS,
+	},
+	.num_consumer_supplies = ARRAY_SIZE(int3477_vcm_consumer_supplies),
+	.consumer_supplies = int3477_vcm_consumer_supplies,
+
+};
+
+static const struct regulator_init_data panasonic_cf33_1_tps68470_vio_reg_init_data = {
+	.constraints = {
+		.min_uV = 1800600,
+		.max_uV = 1800600,
+		.apply_uV = true,
+		.always_on = true,
+	},
+};
+
+static const struct regulator_init_data panasonic_cf33_1_tps68470_vsio_reg_init_data = {
+	.constraints = {
+		.min_uV = 1800600,
+		.max_uV = 1800600,
+		.apply_uV = true,
+		.valid_ops_mask = REGULATOR_CHANGE_STATUS,
+	},
+	.num_consumer_supplies = ARRAY_SIZE(int3477_vsio_consumer_supplies),
+	.consumer_supplies = int3477_vsio_consumer_supplies,	
+};
+
+static const struct tps68470_regulator_platform_data panasonic_cf33_1_pdata = {
+	.reg_init_data = {
+		[TPS68470_CORE] = &panasonic_cf33_1_tps68470_core_reg_init_data,
+		[TPS68470_ANA] = &panasonic_cf33_1_tps68470_ana_reg_init_data,
+		[TPS68470_VCM] = &panasonic_cf33_1_tps68470_vcm_reg_init_data,
+		[TPS68470_VIO] = &common_tps68470_vio_reg_init_data,
+		[TPS68470_VSIO] = &panasonic_cf33_1_tps68470_vsio_reg_init_data,
+	},
+};
+
 static struct gpiod_lookup_table surface_go_int347a_gpios = {
 	.dev_id = "i2c-INT347A:00",
 	.table = {
@@ -406,6 +488,15 @@ static struct gpiod_lookup_table intel_nvl_tps68470_gpios = {
 	}
 };
 
+static struct gpiod_lookup_table panasonic_cf33_1_int3477_gpios = {
+	.dev_id = "i2c-INT3477:00",
+	.table = {
+		GPIO_LOOKUP("tps68470-gpio", 9, "reset", GPIO_ACTIVE_LOW),
+		GPIO_LOOKUP("tps68470-gpio", 7, "powerdown", GPIO_ACTIVE_LOW),
+		{}
+	}
+};
+
 static const struct property_entry int3472_tps68470_daisy_chain_gpio_props[] = {
 	PROPERTY_ENTRY_BOOL("daisy-chain-enable"),
 	{ }
@@ -464,6 +555,15 @@ static const struct int3472_tps68470_board_data intel_nvl_tps68470_board_data =
 	},
 };
 
+static const struct int3472_tps68470_board_data panasonic_cf33_1_tps68470_board_data = {
+	.dev_name = "i2c-INT3472:05",
+	.tps68470_regulator_pdata = &panasonic_cf33_1_pdata,
+	.n_gpiod_lookups = 1,
+	.tps68470_gpio_lookup_tables ={
+		&panasonic_cf33_1_int3477_gpios,
+	},
+};
+
 /* Settings for Dell Latitude 5285 2-in-1 */
 
 /*
@@ -692,6 +792,14 @@ static const struct dmi_system_id int3472_tps68470_board_data_table[] = {
 		},
 		.driver_data = (void *)&dell_5285_tps68470_board_data,
 	},
+	{
+		.matches = {
+			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "Panasonic Corporation"),
+			DMI_EXACT_MATCH(DMI_PRODUCT_NAME,"CF-33-1"),
+		},
+		.driver_data = (void *)&panasonic_cf33_1_tps68470_board_data,
+
+	},
 	{ }
 };
 
-- 
2.98.0

