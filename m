Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796702438;
	b=A+Aqn4wRizftjNWKC/5HSPdmtzqICdz/veyatAqI2fiuP/au9YOgHqkoCoPrKvSLKr8V
	 rmgCqt2KEuAAQcgWtufCJdHvVLmbd9b182FjiaLnPJMS+Iiv0Bgxwae8Z9+A03ZOenzV0
	 SBlYAZNmg4qDFNnsiwWSKndTsFClzb7AWT30WZB+ZkN1kekeEfh1mn8XgKzt796FlWPqY
	 g2stXC2+pFbzqD13W2wpNCL7Lt2VzVVngXdQcqc4nGwoP/7V3HR2lBG0qSUGFWBE0IGm3
	 yQRt3EqlpyHYx++uQpNYxcR0EK8yB9BAhtPjA1uEvpZ0G2dVYt8lG37ssvTYaf2ahRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796702438;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=F11yvXMiNv9F39Qiuf4vAalmb8RlIMhQopkxAuW2hGM=;
	b=rZ7U2j4U+rSjGDQikhTI9+EyvC5Yx0FJrYiu/Dnj0+u+9PDp5h3ILaZWYI6IvVn9uh/M
	 5+KOc9f+gfvWwmArrGOcFZOYcIOiM9vOgqvRhoLFtN14HDUX+2WGh/hQ8prDUj7w6ZwGc
	 P2YnFb7+uMBajRX6KOMUoQjHZOeSO8+BnbYYrrGvuyjjCprDFesXgeXKuNjqK11MCU5Eu
	 vTggJdbHYW2izxOoGzUgmE1zCgEWR7krl3s8F1PF6aJv3jjbk4XhU0MupJ3Cd7W8A4ayl
	 vFT2L2ZcN8wE/XRFqVTE4AtMepuZrbqkKeuLAfaEIykyTqw06iTGvFhVFcKo072/3ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Inv8O4KQ;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23A7D606A33A
	for <platform-driver-x86@vger.kernel.org>; Tue,  8 Dec 2026 04:00:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23A7D606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Inv8O4KQ
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-3866a784546so685418eec.0
        for <platform-driver-x86@vger.kernel.org>; Mon, 07 Dec 2026 20:00:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796702437; x=1797307237; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=F11yvXMiNv9F39Qiuf4vAalmb8RlIMhQopkxAuW2hGM=;
        b=Inv8O4KQvc4JZvk8bB+3zPJ47s7Y3HFAy2WAh7NdNfrfCrnvXpS7OPj3yl/XUsUBHb
         8ZSKU5VfWC5e6Qz1zm9pPvjZqLJ9sLiWkgVtHAoeJwPUdep14MHPwMCSAG3HYMLPq4YY
         mBY1EPKx1bVb8vefYqpi3jhKMQ5A2S2kyg5WuVgIkGDQXzINoOgWOcqFNMgsdblRE8ID
         oKR97g9iIsesVcRL/C7Wxce2svgEZvSKFspOuzhcFplDF0YPJlJuEgluFZn3GCOdd4MZ
         50fZs4BDljxdzrgYQxRZK90mI71b5UXb3Qtj3A0zSP40WpEq6rWul7twnRvqx8iR6b+f
         jCyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796702437; x=1797307237;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F11yvXMiNv9F39Qiuf4vAalmb8RlIMhQopkxAuW2hGM=;
        b=ZctM8uIiqQkr3JnaQmOVJOvbOR8D78eHGw5AuXE9IGNpgPmaCK6wyWT5SqV8tDcd7f
         j5+1aVn6w04e3jPEc/HWbR/2KGWTTJ0PRnc2NEHpjVJ/v9a2zTGl0kyI9UyqBAssyePV
         lYz/alkS/6fZy/ZYOUSStLiirWIVYY3UPFETv1x6cB5WRdlZdLu5FJvUEBggnmkz1pxd
         CHboRgSId2t88ZbMQCrPWU//S5+3Nc9j1I4DlqL7a6Sgn/WeSV4B+75oQtIGFTwGuDKX
         7JNyfMHVeCIS602MhsQSEplEPirbqHq3WBCGRTAbfadb7zUJtwcxqfowUnuxkuNJ0HfM
         cwzw==
X-Forwarded-Encrypted: i=1; AL+hErFFOxPkQ7kwUz0R5k5+gyLoKE8AkdkZUfpk7ZPy3GO25YI3F8xoMaC7PQfR0KrQNnENg5uuUPLPzx2Y8dWYrSdPBjWc@vger.kernel.org
X-Gm-Message-State: AB4q+uF9oxR+AhHccuS3GIvHaSGOUroeBE3yQuZ/aCp3hKWb5W3J5Tlo
	DgKi0b6b0vJbVVNSj5dYkko1FrI+rT7GS0DWQlIhahcJ2dgRUKnGkiS+
X-Gm-Gg: AZFdTZdXe5G5JZTOgKoz33J7w94O81t2XkPooG+oGM3GBfY8ARim53AKv0IcVhN0u/A
	mFQfJHPsHXB4x/a8XhVciresv3rksz6GefEplVHMkcAy+WYzvM4WgXSI/IuG6WxcrhbGCkgTX0C
	KXgDAGzl5QlUTdtyOggSwxtRxnDuQ36A5iXSTvK+oFuqYbTvek2AImt4yks8alrXQJA2qPRpFvC
	nZVo5Asm8pMAOqBzm7qpbxmmeZ3TbnhmBVISn3J6kfHiXZeJQpV1vaJevvzIDgIf1PA9V70PrwF
	mpKOSNtRk5sbrKYMyHLZkn6oK6c/bW6O7fY9P1yI4fSW3VHC10tZ9/Rwg3dVQ+34YINwRqITD7w
	kEybT5cJqs214EorxM6XZMeuugtPwIdmJbLWWk2gz2qfk0SSLeEQbAz4cvsNrcqzAks8gb0Hpgb
	1ecvQIjjkx6o4spaYy3I/BkJAF3u/hpRUzD8czhI2Q5c78106J8tQOJe+sq9cFuQh/gGkbTMkQB
	O83tMVKya9bd6THx+uS61bOXvE5tAjjteB6Sbg3atJwgVky6uXYVaqhzAvLzCwgFG/9/wjjn4Gy
	KctmmmGFL3Qoh9Vb5CXhjmsWANPFxXpr8W/xoxDEzPRRtSpsVBQ2Nv1UHz4/JfXceGFx3snFv7A
	ptcBk6XQSHQr/4tJYu55KjZryGJvlmTo=
X-Received: by 2002:a05:7301:1a83:b0:387:4916:5f2c with SMTP id 5a478bee46e88-38752153968mr13207201eec.31.1796702437094;
        Mon, 07 Dec 2026 20:00:37 -0800 (PST)
Received: from DESKTOP-5AM7B5E.tail07e0cd.ts.net (148-64-100-120.PUBLIC.monkeybrains.net. [148.64.100.120])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bb842sm45739461eec.15.2026.12.07.20.00.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 20:00:36 -0800 (PST)
From: Bozhen Peng <bozhenpeng93@gmail.com>
To: Ilpo Jarvinen <ilpo.jarvinen@linux.intel.com>,
	Mingyou Chen <qby140326@gmail.com>,
	Ilya Gladyshev <ilya.gladyshev@linux.dev>
Cc: Hans de Goede <hansg@kernel.org>,
	Armin Wolf <W_Armin@gmx.de>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v6 4/4] platform/x86: bitland-mifs-wmi: Support WUJIE15 PRO HPT
Date: Mon,  7 Dec 2026 20:00:33 -0800
Message-ID: <179667650889.19611.9148605470025808819.wujie-hpt-v6-4@gmail.com>
In-Reply-To: <179667650883.19611.10414382341627136950.wujie-hpt-v6-0@gmail.com>
References: <179667650883.19611.10414382341627136950.wujie-hpt-v6-0@gmail.com>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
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
index 5300dd1245f6fb3649676bd8b6ab0136ab2284ac..30de72926ff9906be7b818bb68a7b5f15dedb079 100644
--- a/drivers/platform/x86/bitland-mifs-wmi.c
+++ b/drivers/platform/x86/bitland-mifs-wmi.c
@@ -101,6 +101,7 @@ struct bitland_hwmon_config {
 };
 
 static const struct bitland_hwmon_config default_hwmon_config;
+static const struct bitland_hwmon_config hpt_hwmon_config;
 
 #define BITLAND_FEATURE_GPU_MODE BIT(0)
 #define BITLAND_FEATURE_RGB_MODE BIT(1)
@@ -193,6 +194,21 @@ static const struct bitland_mifs_quirks tm2424_quirks = {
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
@@ -223,6 +239,14 @@ static const struct dmi_system_id bitland_mifs_dmi_table[] = {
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
 
@@ -627,6 +651,9 @@ static const char *const default_fan_labels[] = {
 	"SYS", /* 2 */
 };
 
+/* The HPT firmware returns Fan 2 before Fan 1. */
+static const char *const hpt_fan_labels[] = { "Fan 2", "Fan 1" };
+
 static const struct bitland_hwmon_config *
 bitland_hwmon_config(const struct bitland_mifs_wmi_data *data)
 {
@@ -697,6 +724,12 @@ static const struct hwmon_channel_info *laptop_hwmon_info[] = {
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
@@ -708,12 +741,23 @@ static const struct hwmon_chip_info laptop_chip_info = {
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
