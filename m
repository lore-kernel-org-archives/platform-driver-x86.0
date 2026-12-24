Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798154986;
	b=vh4kDKCG3olxpLoukemzQR3B8HVnqg4curNY6evL5CdRzhtzIeGJr6hillkhVermBT7v
	 WsrEm2adF81ApVo4alxUV5DRnX2Y8Cy+4SvuaRaYSF0Bpm2ylmLbQwWEb/eOBgwdAUFht
	 XNAUljRFTJUQAdn/tE7tXCk29RNgB6jfM436/7XCqrpx+Sa0Wbul5bxy3PLnrR/X8yHXe
	 d5jniXzA3ULqIhjCNa6S0C2wW08bJYyUIX1fhdKMEB9pNT5cfdMGEhvYhI7ozlVYnCQGM
	 EfiV3Q1/Vm/5ZpQ6MoVpoXP/TbN8LgpwwKJnDFA+ICnuRybSOo3uhiq6mT7WpLZTI7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798154986;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OyxeVGk0xQsUudcA6diW3a1z0ZpICkrTBknSA2qZF6w=;
	b=0CFza8algyW1M2SDW1N1/IA07EoVKb2y8U8VieFwvz2Z/0iZJZuH2TgJhKwzmvtBcrsG
	 /sK3SC0ubbNJ2uY270Uf0AhotjOe1SBi7BL3J2/nSWpd7pBe5zMfXOvUColrIZ417GAa6
	 tp/j35RjhOV5jIuH8jLnwyS7lggeDqnzud5Y4Xcdfre9WtAIamJhGryPOl9KwXrHfB/Sm
	 8nk34N+Ni6ry/lA3S0b+zfTVhnudju1SizU/nwI60WDvJBCFdz6fxvc2FpkdjUFONkv8T
	 8Yxgf/VPDVucGnaQ+VJzPafodHxm7sE5w8a/cRka9P/IgDK/Zqrk+scQ4o7IFjBJn/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RJJVGxnE;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3919B606A320
	for <platform-driver-x86@vger.kernel.org>; Thu, 24 Dec 2026 23:29:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3919B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RJJVGxnE
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4f1506ad89cso431099f8f.1
        for <platform-driver-x86@vger.kernel.org>; Thu, 24 Dec 2026 15:29:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798154985; x=1798759785; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OyxeVGk0xQsUudcA6diW3a1z0ZpICkrTBknSA2qZF6w=;
        b=RJJVGxnEWC6o3Ylp/LszBAcRvnJyGYVLN1e+UjhxxTsb4kMYI4AyN3l47az/TYFSjx
         QfW+ExZMatARY+mXYQNOlfHf8QOnKZ4UuB8Z48mftfBd4iPnC1dqn/dBu8cVPJNwaCM1
         8vJXWqU1/Bq384VzRLtCG072MuFyPR7qg5jab0TmiE/gEpdokboHgAQhG1y2DHZWWGI4
         1UaCO2I8eLXvwitngULBxc63MQjCoBKBqu9EeZSiFROwL7hZ0VTCy/S4H7vNbhMCT2TJ
         uvGAeiqkjURT0j1bY/UpihmmoS8ut76mJOVLvQ/2HMFai/EvOxarZEVo5EQjjSo5OQwO
         2s6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798154985; x=1798759785;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OyxeVGk0xQsUudcA6diW3a1z0ZpICkrTBknSA2qZF6w=;
        b=RUvU23s8SMlQxsU9HNZCn1YfSipWIEChPnGiCcwmC24hr9NBd1GwTnHvdcJ9xJ4Jg8
         Omr0p58GecZlOTxSZhj6yr2xCbhZRAxIS8y8V1mZ5mCf8+NRZEvlhykR4Erm3hf8WgKN
         jPKuklB61TAtBbojeSxe1+sQVJTtWL7q9xmPNUG8Gv/D2nPC5oXcsQKauPotAkzk8Utt
         lwULGKb1MuEP1Uqqdm2rIj6fj+5JfD8X5EwiL49lL7JNgbptNjuEStlqxD/80AezcX4b
         IoW6S9d/1aJMD3cykYJVxL88q3kCddzZIIXPftU0D24MBT6czvDy++Q2oFgv+z3lXia5
         BxOQ==
X-Forwarded-Encrypted: i=1; AL+hErGgkjRU4mYNQuhtMMDpXsmrultwOCsrqh+toRbZIdXEgDYzcIODBRSlyQq8MUsXZjbYw9kfNLDRKsRVRd46qvdXsNmH@vger.kernel.org
X-Gm-Message-State: AB4q+uEOtZr0z6rM6aEU5nNQxzNVp/NTnEiS4rsBqjoyPM2/eGOitEj6
	Im15KuEHqv+oq+UR5zsRAgedDySqlxOqhva9Im6538xDytsIwgKwQSvW
X-Gm-Gg: AZFdTZeOsAaLSl9gQjJjcwXn50gd527Q+Y39fS0CTaelLHqpR/eezjLnn9In+pyLJBA
	g7l84/mUBFP1jZZ3hOrpRnAMT8+M1VC/UJkioO39Dt1MYh0q+0p0DcvR7AyY7ByaQmMkctkfcuN
	0ovMKK+GeazABzYlPmMrnAAhMD0l/EYqArRl+lIpS0ZhAIxsmaDrrZqP8JKTQJcq2GVc00t8s3i
	Z4aGSlNJI1iPJLHvxmSQi0DkgiPcdFCMhxNHSFzk1JjSUiVG4SYgt7pOufgwu89c7+66mMQrmfw
	EWuFUusmfixAMih9G7YIW00lHVBVlEigOLeTgcPY7D3FvlvRWJaKNnfDZl592hcOy9lyYf/ohkF
	lMuwWld4XCsxctwix9Ml/2xze0WSGHAOI41jCmNRtBPwSCVZ4Ftuy9s/EGVu9DPlElwtuVAiIAR
	CNzwI53DORO7cKnbr/1q1XFGq40ygei50KmHDDds4kxgug58KRmVRue79e4Oo4StnUvLy/WgVnd
	hKu3wBVeu9Dcxu0YIvT3HPFpzzibGYdo7DgCcVCMptwo0vfG2E4Vs+PDVR8FZSCy5K9m2It+fVs
	cPUAXIVB5eX0VtwhZW9cLAqfBZvUyXdmi4+i2LvM35I6+Od3ZgsBruWiqEaDv2hN41LkX3luSaY
	xTZD3QL7OcONUUJzu1CklpE8T1gzYOUyRPqwPVFqsAnX3kbRDTnqdpuAf
X-Received: by 2002:a05:6000:1863:b0:4f1:5599:6873 with SMTP id ffacd0b85a97d-4f155996ba2mr2326805f8f.20.1798154984615;
        Thu, 24 Dec 2026 15:29:44 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8014:8396:64cf:5a07:cce5:f968])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff5baad8fsm24695550f8f.34.2026.12.24.15.29.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 15:29:43 -0800 (PST)
From: Maurizio Casciano <mauriziocasciano7@gmail.com>
To: hansg@kernel.org
Cc: mpearson-lenovo@squebb.ca,
	derekjohn.clark@gmail.com,
	i@rong.moe,
	linux-input@vger.kernel.org,
	ilpo.jarvinen@linux.intel.com,
	dmitry.torokhov@gmail.com,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v7 2/3] platform/x86: x86-android-tablets: Add Yoga Book TS3A227E
Date: Fri, 25 Dec 2026 00:29:34 +0100
Message-ID: <20261224232935.572695-3-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261224232935.572695-1-mauriziocasciano7@gmail.com>
References: <20261224232935.572695-1-mauriziocasciano7@gmail.com>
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

The Yoga Book YB1-X91F/L firmware describes the TS3A227E headset
detector as a secondary resource of the RT5677 codec rather than as an
independent I2C device. No client is therefore created for it.

Instantiate the device on I2C1 at address 0x3b. Let its driver
request the active-low level interrupt. Match the button reference
to the nominal 2.7 V output of RT5677 MICBIAS1. With the Android
kernel's 2.8 V reference, a Blukar headset produced spurious
volume-down events on resume. This setting changes only the
detector reference.

Allow one second for the plug to seat before impedance detection.
At the default 90 ms the switch sometimes classified a JBL headset
as headphones. Repeating detection without touching the plug then
found the microphone. At 150 ms we also observed an incorrect button
event. One second is the next available setting and adds 910 ms
to the nominal insertion delay.

Request pinctrl-cherryview before the one-shot probe looks up the
interrupt GPIO. The client driver supplies the trigger flags.
Make the detector optional to keep the BQ27542 client registered
when its interrupt provider is missing. The sound card still needs
the detector for safe jack routing. A failed setup leaves audio
unavailable until the tablet driver is loaded again.

OpenAI Codex assisted with trace analysis, code, testing and the
commit message.

Link: https://www.ti.com/lit/ds/symlink/ts3a227e.pdf
Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---
 .../platform/x86/x86-android-tablets/lenovo.c | 36 ++++++++++++++++++-
 1 file changed, 35 insertions(+), 1 deletion(-)

diff --git a/drivers/platform/x86/x86-android-tablets/lenovo.c b/drivers/platform/x86/x86-android-tablets/lenovo.c
index e45188094f030..eed9860adf54f 100644
--- a/drivers/platform/x86/x86-android-tablets/lenovo.c
+++ b/drivers/platform/x86/x86-android-tablets/lenovo.c
@@ -262,7 +262,19 @@ const struct x86_dev_info lenovo_yogabook_x90_info __initconst = {
 	.init = lenovo_yb1_x90_init,
 };
 
-/* Lenovo Yoga Book X91F/L Windows tablet needs manual instantiation of the fuel-gauge client */
+static const struct property_entry lenovo_yb1_ts3a227e_props[] = {
+	/* Match the nominal 2.7 V output of RT5677 MICBIAS1. */
+	PROPERTY_ENTRY_U32("ti,micbias", 6),
+	/* Allow the plug to seat before measuring its impedance. */
+	PROPERTY_ENTRY_U32("ti,debounce-insertion-ms", 1000),
+	{ }
+};
+
+static const struct software_node lenovo_yb1_ts3a227e_node = {
+	.properties = lenovo_yb1_ts3a227e_props,
+};
+
+/* Lenovo Yoga Book X91F/L Windows tablet needs extra platform descriptions. */
 static const struct x86_i2c_client_info lenovo_yogabook_x91_i2c_clients[] __initconst = {
 	{
 		/* BQ27542 fuel-gauge */
@@ -273,10 +285,32 @@ static const struct x86_i2c_client_info lenovo_yogabook_x91_i2c_clients[] __init
 			.swnode = &fg_bq25890_supply_node,
 		},
 		.adapter_path = "\\_SB_.PCI0.I2C1",
+	}, {
+		/* The jack-detection IC is described as a secondary RT5677 resource. */
+		.board_info = {
+			.type = "ts3a227e",
+			.addr = 0x3b,
+			.dev_name = "ts3a227e",
+			.swnode = &lenovo_yb1_ts3a227e_node,
+		},
+		.adapter_path = "\\_SB_.PCI0.I2C1",
+		.irq_data = {
+			.type = X86_ACPI_IRQ_TYPE_GPIOINT,
+			.chip = "INT33FF:00",
+			.index = 77,
+			.con_id = "ts3a227e_irq",
+		},
+		.optional_gpio_irq = true,
 	},
 };
 
+static const char * const lenovo_yb1_x91_modules[] __initconst = {
+	"pinctrl-cherryview",
+	NULL
+};
+
 const struct x86_dev_info lenovo_yogabook_x91_info __initconst = {
+	.modules = lenovo_yb1_x91_modules,
 	.i2c_client_info = lenovo_yogabook_x91_i2c_clients,
 	.i2c_client_count = ARRAY_SIZE(lenovo_yogabook_x91_i2c_clients),
 };
