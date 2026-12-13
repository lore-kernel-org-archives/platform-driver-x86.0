Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797199923;
	b=Wkig2bsm0u0+c5Jqai+Vh9LfzMk8Rxxy8i22Twisf+bCuydfWDX2kAZ5/L8XMBl2BVAa
	 OcmDZmIDYb1XljAjdXGfUqmnMSoT/7WEv24w9/PKGHCEbi7gi2OR90TZ2Ygws2gHF47tf
	 s6oFDAO5a8dIo5F6x1Q8hD5i2gbFsjETebL+dbPiezXbSP11Sq1dnlsqqqxzNqDHM1e4O
	 AFEAIRuzayvDXcMv97YE5jS/iz5NG3gcerFXKdOprdt+TwTARigRWgvfo9xPvxDBGN7qb
	 Hn52p3s3x3wrZcMNjGR5nQbhhkKSGVl8t8b3G4v3wVwaM4M4HkWoLTjFIW0yhGB+vgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797199923;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=9PujCsZH4aeM7ofyT/iRR4bDH08rWyYjpPX0MwlRK2Q=;
	b=JUDSiafF+6JW8l+iprhzErGPuqT71WHq5Y5fl524Lg6H1NNQlCMe24UWghrZg+efNvlK
	 dUKVGPK/xSJcV6upf9xscU3KFyvrGRk4iN8fKdx0xnZMFV4Z4OfWOiYjCkfKI0Ya2apa9
	 I8/q+5p2AIgFmAv72WGoOiAg65mV1jPzRSzbXS7jIKRPadEKnLZ6YpRDMS3aCG8anqaUh
	 mw+/ebGLN2iyRVQ42cPhBGLlKXSxYL7+nkN7aOzLDoBlAv0fAWnC3r45BPco1QfAAtxf8
	 GxhXykk04kGK01amVwQot9ib6/Jeh0cxSC8R4QUnUAhdyqmCBPSBB2NygV9fTweqymA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LBvJS99O;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F84B606A331
	for <platform-driver-x86@vger.kernel.org>; Sun, 13 Dec 2026 22:12:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F84B606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LBvJS99O
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38747f42472so4213347eec.0
        for <platform-driver-x86@vger.kernel.org>; Sun, 13 Dec 2026 14:12:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797199922; x=1797804722; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9PujCsZH4aeM7ofyT/iRR4bDH08rWyYjpPX0MwlRK2Q=;
        b=LBvJS99ORkNACuD3n5Qsm9sp1W8LNDDJKJLAXhl+zZrDkpRr5rO4VEDCnkkVreyzRQ
         AxvAzE7NciHfxs+kqtPXaPzpdZKy3BbuQIY5VpW/pwRWChZIQgEwXos5tnNJEaXL2QWa
         vXxapz4lFrPEIlVlvIn0SdJokAldbjVLd8MaAHPfnJl5GD1PPbgrtW+KS8HVr6xKnL2R
         Rsk5CX7ytL+V257qMwvFZSWCFJtTWw3iHgL3WVw2QnWf8gBYQh4zDSZ/MB8oBmcsbkMD
         Wt25Kr/pxdD0xh6VZUG0GhsiWo81tv/lvKcUMukYlRKGY1ruZpuXgbOXFwTQUeqXsijI
         MH8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797199922; x=1797804722;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9PujCsZH4aeM7ofyT/iRR4bDH08rWyYjpPX0MwlRK2Q=;
        b=QIYdWCIXqrQ5czA2Venw93bXA4IAxwVPI0j0rfl9extgoGhf9o7Rz/d319qxU1FdIq
         uAtCyxxDJYszUWIfySQW9JIpOx/67GxPrWD3RW/nuRnubmtkV2bJF3135RDN6+NCp0jR
         yBS3FgGpTxK+dr47GIeOvPAxL1KSdKVhhR6/HwaBt5PKZsy2oOlK0GyU7Cu1/Apz5Pfs
         JlYNwoMm9m90liMvVmR9zmpYdbb4vJ0hw6cki2VQOUpTVlZWx9O6haOBp9tX/ahkBD+F
         xEUsK35th8XOUPT9BBbS5rxMe02F+TYCQpI948WKBdmSWYbJy0OIDK0X7eC3pi6Z0BWv
         tO0w==
X-Forwarded-Encrypted: i=1; AL+hErENx0iepeHGOwOuH8jnD++kvR05aafwh4JZR43wEbCYCELvra5c2j5Og++U7guILQZw+nGggiZ5ZbxFVnq24uAY+Dr1@vger.kernel.org
X-Gm-Message-State: AB4q+uFUE+WP9uwgqYABgZZNMI+ErVAs4VpohVnV4cMs/tZHsePqICLl
	d6F+X12RIjxSrnYmJIKJ3G0hqjBjH3A49b5Q7yPvEdGOJMJgFRw3PsjF
X-Gm-Gg: AZFdTZczsyGKGBoYZx5FRmMRD0tGSOPmknwJvCAGHCp7kkji+HfPXXMAi0vm9MEuSpQ
	+NBV0rLev4cIUsr4aL3rfUB54Cti2JcyOL2+ca9ynM2qPXYY6PM7YZ/Sn13P/SFVBOngrWMOQaI
	cIRjlsf089z1Hmcjw1U5iv/CO6AEBAJXQHn4uu/66tFZeI746Glc6N9ZsCKL0aKns5VBESTHz3u
	IPLl1FfqKZWs2kWlQsPLYnVJRPwjlHCqEoQvHJzmNiPFwwjjVzFQy+0DllVfTHcZM37C+9tQVX/
	mGrVVNHGE6oOwV7Zg0KJzUfQJTOzFB440HhIp39SBoOos9/B2SARmj667ogwvbLJSyN9dB0g7Tb
	Jx4SKTJUf5JnArZPT1LyFCHzySmG7krqETe33EGAgzxoS5YJsTt0xmXryg9OU4dSUuW03HDW1SE
	IHFYM3Mp9u+cUUNyH94oObJLDvzePCLi1qD9HyaivRMe81tAURZQpub5e/8H2TOh81eO8z99CAM
	eqh3feh0dTueHAMvJH8oh4PkjqTAXDS0vsm1PhGR9aUtBDH0FBGqN0Er4Zz8QC3TIwiXu9IrMQX
	R7POFYc/KFL/6fWo0duOscpWdPAYC4ECJzzPBXDZbNrzMgC8u4A5G8p7F3MbmAwpesF0RGVOe6k
	QiKhVIkYvwCnDKfdGCJEs2JzHjGnUSA==
X-Received: by 2002:a05:7301:9f11:b0:369:1401:c5c2 with SMTP id 5a478bee46e88-389fc968239mr4987379eec.26.1797199922139;
        Sun, 13 Dec 2026 14:12:02 -0800 (PST)
Received: from DESKTOP-5AM7B5E.tail07e0cd.ts.net (148-64-100-120.PUBLIC.monkeybrains.net. [148.64.100.120])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f6b3385bsm22955762eec.0.2026.12.13.14.12.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 14:12:01 -0800 (PST)
From: Bozhen Peng <bozhenpeng93@gmail.com>
To: Ilpo Jarvinen <ilpo.jarvinen@linux.intel.com>,
	Mingyou Chen <qby140326@gmail.com>,
	Ilya Gladyshev <ilya.gladyshev@linux.dev>
Cc: Hans de Goede <hansg@kernel.org>,
	Armin Wolf <W_Armin@gmx.de>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v7 1/4] platform/x86: bitland-mifs-wmi: Allow per-model hwmon configuration
Date: Sun, 13 Dec 2026 14:11:58 -0800
Message-ID: <179719980519.5549.12529939946814478355.wujie-hpt-v7-1@gmail.com>
In-Reply-To: <179719980518.5549.2797328429688097946.wujie-hpt-v7-0@gmail.com>
References: <179719980518.5549.2797328429688097946.wujie-hpt-v7-0@gmail.com>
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

The driver assumes every laptop has three fans and a CPU temperature
reading. On my WUJIE15 PRO, MIFS only reports two fan speeds.

Derive the fan count from the label array and make the temperature
input optional. That way all models can share one hwmon channel list.

Signed-off-by: Bozhen Peng <bozhenpeng93@gmail.com>
---
 drivers/platform/x86/bitland-mifs-wmi.c | 54 ++++++++++++++++++++-----
 1 file changed, 45 insertions(+), 9 deletions(-)

diff --git a/drivers/platform/x86/bitland-mifs-wmi.c b/drivers/platform/x86/bitland-mifs-wmi.c
index e0f7911faadd10c52e21cc4e19d362c2c2c0aa41..e03f98c87344ff3e5f20e8971e56ea5c333f03b8 100644
--- a/drivers/platform/x86/bitland-mifs-wmi.c
+++ b/drivers/platform/x86/bitland-mifs-wmi.c
@@ -94,9 +94,16 @@ struct bitland_profile_entry {
 	bool battery;	/* Set in place of the AC entry while on battery */
 };
 
+struct bitland_hwmon_config {
+	const char *const *fan_labels;
+	size_t num_fans;
+	bool has_cpu_temp;
+};
+
 struct bitland_mifs_quirks {
 	const struct bitland_profile_entry *profile_entries;
 	size_t num_profile_entries;
+	const struct bitland_hwmon_config *hwmon;
 
 	bool return_code_at_end;
 	bool skip_ac_type_check;
@@ -596,12 +603,39 @@ static const struct platform_profile_ops laptop_profile_ops = {
 	.profile_set = laptop_profile_set,
 };
 
-static const char *const fan_labels[] = {
+static const char *const default_fan_labels[] = {
 	"CPU", /* 0 */
 	"GPU", /* 1 */
 	"SYS", /* 2 */
 };
 
+static const struct bitland_hwmon_config default_hwmon_config = {
+	.fan_labels = default_fan_labels,
+	.num_fans = ARRAY_SIZE(default_fan_labels),
+	.has_cpu_temp = true,
+};
+
+static const struct bitland_hwmon_config *
+bitland_hwmon_config(const struct bitland_mifs_wmi_data *data)
+{
+	return data->quirks->hwmon ?: &default_hwmon_config;
+}
+
+static umode_t laptop_hwmon_is_visible(const void *drvdata, enum hwmon_sensor_types type,
+				       u32 attr, int channel)
+{
+	const struct bitland_hwmon_config *config = bitland_hwmon_config(drvdata);
+
+	switch (type) {
+	case hwmon_temp:
+		return config->has_cpu_temp ? 0444 : 0;
+	case hwmon_fan:
+		return channel >= 0 && channel < config->num_fans ? 0444 : 0;
+	default:
+		return 0;
+	}
+}
+
 static int laptop_hwmon_read(struct device *dev, enum hwmon_sensor_types type,
 			     u32 attr, int channel, long *val)
 {
@@ -647,13 +681,15 @@ static int laptop_hwmon_read_string(struct device *dev,
 				    enum hwmon_sensor_types type, u32 attr,
 				    int channel, const char **str)
 {
-	if (type == hwmon_fan && attr == hwmon_fan_label) {
-		if (channel >= 0 && channel < ARRAY_SIZE(fan_labels)) {
-			*str = fan_labels[channel];
-			return 0;
-		}
-	}
-	return -EINVAL;
+	struct bitland_mifs_wmi_data *data = dev_get_drvdata(dev);
+	const struct bitland_hwmon_config *config = bitland_hwmon_config(data);
+
+	if (type != hwmon_fan || attr != hwmon_fan_label ||
+	    channel < 0 || channel >= config->num_fans)
+		return -EINVAL;
+
+	*str = config->fan_labels[channel];
+	return 0;
 }
 
 static const struct hwmon_channel_info *laptop_hwmon_info[] = {
@@ -665,7 +701,7 @@ static const struct hwmon_channel_info *laptop_hwmon_info[] = {
 };
 
 static const struct hwmon_ops laptop_hwmon_ops = {
-	.visible = 0444,
+	.is_visible = laptop_hwmon_is_visible,
 	.read = laptop_hwmon_read,
 	.read_string = laptop_hwmon_read_string,
 };
