Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796596555;
	b=Dgcz0UJgCfwu3KPXcciZN2CQCGZrEdbnlPGwZM79mZeUaICcNcx/5zBCTr9gw3FmQYNE
	 9N+1hr23KYm9QavARkPuVZHbrwxmPoSL07arCmhN16gJDYlyY0Ptcx6nwzsstkZEo8qhH
	 gViKvb6lrMwVPgkVo78SUFO1xTkKb2Yl3DAGSRspmcMSQWLDTtqYqRndwBgeCYdUmdTgf
	 AV5q9SQk1RI/g+67YF2AYDTuAg7o9pkf5dO1KxAJau2IM1oZ25PPofI18Q/w+JybmjxZ+
	 vZFbcnI5x0vZ8Tigzk8Jof7vDbM/fX/5KL9vzYFrTEztDIiCWN9AIyBYnIRikVmFAqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796596555;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=hW1gqSnHI7njlpWXtO26HMQjyVnrQRcOp1S7lojpSxo=;
	b=1gZ/IMntSfo9VeJSSOaKmCbauw9O1UkR7XKro/9e62bhAiNpdLGoj03ACk9H7KF97pv2
	 dekfwDB6uxZMg9Eum2AH/sSNtRnm73P8V/7EV95pGpgSvh1OICuez9/vM+znru+NsaPD+
	 cccIyBvJOBh5MCH7xt3wSark72MJQsV+TV3GB2Hyaw8GyffmUqXoeVfnO40lXRR4+bAH9
	 28xqZeDGCBi7RZHlBCX3UYTbI450boE71gLvMAOzv/A8VlgCeWAzkt/42An+sADZU1t3/
	 a52Y15ZJ8mGogg1FXcvQSHm6pHFncJp+yd3UQ5hlIq375/A44cRF4UdZNIWLbvOchkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rUBF+bFt;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29694606A31F
	for <platform-driver-x86@vger.kernel.org>; Sun,  6 Dec 2026 22:35:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29694606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rUBF+bFt
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-3874cf36e63so4111990eec.0
        for <platform-driver-x86@vger.kernel.org>; Sun, 06 Dec 2026 14:35:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796596554; x=1797201354; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hW1gqSnHI7njlpWXtO26HMQjyVnrQRcOp1S7lojpSxo=;
        b=rUBF+bFtdIUIotAxmInxNMyHAQWplfLS5JHMwMvp4vzlmv5CIsOn6LWiMbE8f7CCjd
         IXf6M3RbBNf/tLWPOupvTQiWoLpcdWX8FJlrfViEc5Z1L9OitOUWIZCVF1rZJcBFK+/6
         pckLPLKbyTQ36EehlX8K9ZcvuAYrheiJDgvlHpEgOMkJcOFAbLT/CsZDv+w8zDjyj9wK
         58caiLnFMG2GvoPcfNBkricqI7gPvPq59XaX+VU2gnEx6zeH0xX3pNvnr6C/kdShj0F/
         3zm8MpM+GN3rw7buaMH5QpLXPYqSXmddDdgEhKYlAc5S/ZPI+gt2W7OYQleKJoYkgRPv
         ZZpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796596554; x=1797201354;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hW1gqSnHI7njlpWXtO26HMQjyVnrQRcOp1S7lojpSxo=;
        b=E5nKTzbC4BEmEUY1khVWfKQmwLGVxxR6OWMkSbrdPuYNulDjoxKRINQV9CrTag6NV2
         kdlzuO+uy4FF9YiInOcUlAwTsj1znPoj4E3VbPEXYM4bgmKx+1e+h6mfIYLLd6F+xuk2
         TOApKWJqUWTXWrzUkOfwTYFi3rtzGWkvXIUd4zx99Pi7mv8HXMZDYwHgClb9g7uW61xe
         Qbnv9/TvUsIAAPhM6vivMhuSwg2FoOuxSxXKldkLY7G3SQS9vbZFod6U98xeyi/xe5Ji
         g4zJTSrRXyPSSU3j4LMyQ3srnpGjihcei+EkdcOuloWl7uL14v8YFyQ24lvO6n/Ezt2m
         m9PA==
X-Forwarded-Encrypted: i=1; AL+hErEJh4JVeYmZo+g0ZhqIjQ5XhwTBnydXyhKgu8XYPw6gVUF3nR65myNDs9LHVcii4/N04ltOE+dxNEdRVkrk1nONBDv3@vger.kernel.org
X-Gm-Message-State: AB4q+uH8WQnMJgs3x6Zwc/yNoRhfKo2jNgKYmknnR6HzaAOy84TL6+DO
	5G55nuhNiPVRCZDYi7qNc4UO2oKR7XB3KpPkiIS5XAU2E+0p3fDvV1rD
X-Gm-Gg: AZFdTZeRpx28VVD23OPmvBev20hTjjz7ir5Z+XGI0wRC07qNZtFoj2aL/aOmREaUoeG
	Y5rvRI88ofZf0Jtyvff/yGaNoZccwrYk08VYasbVh0nvbHU+bwO8AqRQ4imFJytXTqMcYX+0qcA
	fMINlGeJlFPxebGuUSzdy22x3lKvAukwBzhpR/u4YYIzlOnCcCZBap/uzIoCIJGglFXBy6OC8CR
	eudZe4YV8XhS5TuOWosg/P9jFwXhRQS8Ns3SLUMVk196B9ixlFrPlNgyD96oSCHlLWRCDIa5MAz
	okOwfl8sXzZbaREW2yCttqFmKX8M75YrfAStWWghrQqZT/dRawY1sZN+uQjQAk5yhKcv8G25wR/
	P0sKBjFrTd06uwVaCG0/7S2T6jDXDk6SsOEwtZq89WwBNPEFA67tSoleR4uwnUwTRH7PZeOhcjS
	3zrU5Itd16TjnbA0pmBr5NIxYn6ltQH0twzltzYOW4vcIBq1ysg3sQC7HdMBC4jHFKWfd8aS6w9
	uSfRN0bfUhSpZSUlN+L01LPDSfoX+z6us+tKP1RkEwexLhctSWkaXgw43caLx6z4MigLqgdSCVX
	QpgjC9mxlG7SuDul3xa7PW8tO1cjtmCA6JuOuYqfxmcUcTHczTgL6+RutMeJYk/7rtrpLreF8fN
	02O9P2imXCgYUOGJaRhzESc2bumor5A==
X-Received: by 2002:a05:693c:69c9:b0:387:6fdc:9e45 with SMTP id 5a478bee46e88-3876fdca6b5mr4421498eec.31.1796596554334;
        Sun, 06 Dec 2026 14:35:54 -0800 (PST)
Received: from ?IPV6:2607:f598:b3da:290:e468:4155:5271:1f1f? ([2607:f598:b3da:290:e468:4155:5271:1f1f])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521c102esm35905223eec.13.2026.12.06.14.35.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 14:35:54 -0800 (PST)
Message-ID: <79755c8e-f3f0-43e8-b549-3f1885434e45@gmail.com>
Date: Sun, 6 Dec 2026 14:35:53 -0800
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Bozhen Peng <bozhenpeng93@gmail.com>
Subject: [PATCH v5 4/4] platform/x86: bitland-mifs-wmi: Support WUJIE15 PRO
 HPT
To: Ilpo Jarvinen <ilpo.jarvinen@linux.intel.com>,
 Mingyou Chen <qby140326@gmail.com>, Ilya Gladyshev <ilya.gladyshev@linux.dev>
Cc: Hans de Goede <hansg@kernel.org>, Armin Wolf <W_Armin@gmx.de>,
 platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
References: <1877df10-8cce-426e-942a-789de5f65f80@gmail.com>
Content-Language: en-US
In-Reply-To: <1877df10-8cce-426e-942a-789de5f65f80@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

My WUJIE15 PRO HPT uses performance (0), balanced (1) and low-power (2).
It has only USB-C power input, so I use the existing quirk to skip the
circular-hole adapter check.

I leave the resume profile to the firmware, which preserves the
selected profile on AC and switches performance to balanced when
I unplug the charger during sleep.

I expose its two fans in Fan 2/Fan 1 order, omit the unimplemented CPU
temperature input and leave the unsupported GPU mode, RGB mode and
fan-boost controls hidden. Keyboard backlight brightness stays available.

Signed-off-by: Bozhen Peng <bozhenpeng93@gmail.com>
---
 drivers/platform/x86/bitland-mifs-wmi.c | 44 +++++++++++++++++++++++++
 1 file changed, 44 insertions(+)

diff --git a/drivers/platform/x86/bitland-mifs-wmi.c b/drivers/platform/x86/bitland-mifs-wmi.c
index 1ba7375ae025261122797ca87b4a71ee0d4d5fa1..cbcc7670d0d0f9e3552db1d5d6216c622f27bc51 100644
--- a/drivers/platform/x86/bitland-mifs-wmi.c
+++ b/drivers/platform/x86/bitland-mifs-wmi.c
@@ -101,6 +101,7 @@ struct bitland_hwmon_config {
 };
 
 static const struct bitland_hwmon_config default_hwmon_config;
+static const struct bitland_hwmon_config hpt_hwmon_config;
 
 enum bitland_feature {
 	BITLAND_FEATURE_GPU_MODE = BIT(0),
@@ -195,6 +196,21 @@ static const struct bitland_mifs_quirks tm2424_quirks = {
 	.skip_ac_type_check = true,
 };
 
+static const struct bitland_profile_entry hpt_profile_entries[] = {
+	{ PLATFORM_PROFILE_LOW_POWER,   0x02 },
+	{ PLATFORM_PROFILE_BALANCED,    0x01 },
+	{ PLATFORM_PROFILE_PERFORMANCE, 0x00 },
+};
+
+static const struct bitland_mifs_quirks hpt_quirks = {
+	.profile_entries = hpt_profile_entries,
+	.num_profile_entries = ARRAY_SIZE(hpt_profile_entries),
+	.supported_features = 0,
+	.hwmon = &hpt_hwmon_config,
+	.skip_ac_type_check = true,
+	.skip_profile_restore = true,
+};
+
 static const struct dmi_system_id bitland_mifs_dmi_table[] = {
 	{
 		.matches = {
@@ -225,6 +241,14 @@ static const struct dmi_system_id bitland_mifs_dmi_table[] = {
 		},
 		.driver_data = (void *)&tm2424_quirks,
 	},
+	{
+		.matches = {
+			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "MECHREVO"),
+			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "WUJIE15 PRO"),
+			DMI_EXACT_MATCH(DMI_BOARD_NAME, "WUJIE15 Series-HPT"),
+		},
+		.driver_data = (void *)&hpt_quirks,
+	},
 	{}
 };
 
@@ -629,6 +653,9 @@ static const char * const default_fan_labels[] = {
 	"SYS", /* 2 */
 };
 
+/* The HPT firmware returns Fan 2 before Fan 1. */
+static const char * const hpt_fan_labels[] = { "Fan 2", "Fan 1" };
+
 static const struct bitland_hwmon_config *
 bitland_hwmon_config(const struct bitland_mifs_wmi_data *data)
 {
@@ -699,6 +726,12 @@ static const struct hwmon_channel_info *laptop_hwmon_info[] = {
 	NULL
 };
 
+static const struct hwmon_channel_info *hpt_hwmon_info[] = {
+	HWMON_CHANNEL_INFO(fan, HWMON_F_INPUT | HWMON_F_LABEL,
+			   HWMON_F_INPUT | HWMON_F_LABEL),
+	NULL
+};
+
 static const struct hwmon_ops laptop_hwmon_ops = {
 	.visible = 0444,
 	.read = laptop_hwmon_read,
@@ -710,12 +743,23 @@ static const struct hwmon_chip_info laptop_chip_info = {
 	.info = laptop_hwmon_info,
 };
 
+static const struct hwmon_chip_info hpt_chip_info = {
+	.ops = &laptop_hwmon_ops,
+	.info = hpt_hwmon_info,
+};
+
 static const struct bitland_hwmon_config default_hwmon_config = {
 	.chip_info = &laptop_chip_info,
 	.fan_labels = default_fan_labels,
 	.num_fans = ARRAY_SIZE(default_fan_labels),
 };
 
+static const struct bitland_hwmon_config hpt_hwmon_config = {
+	.chip_info = &hpt_chip_info,
+	.fan_labels = hpt_fan_labels,
+	.num_fans = ARRAY_SIZE(hpt_fan_labels),
+};
+
 static int laptop_kbd_led_set(struct led_classdev *led_cdev,
 			      enum led_brightness value)
 {
