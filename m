Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914605;
	b=5cyptXksriroRpPLaagaFRV/k70fuYn/BzXCOn4DGr2f8Px++7LG2qfULRr+InNnzCGV
	 ZfK3k19UekRgNqmkH3SdG17edjKuMQ2QL7/0u1HfagvqBHsAKM3FvuPq1RJyt1iHXUlhR
	 XyQc9UgXYeXUa8aHefxCxtyITny4iNUhow0FztVGmaCuEX64DDDqZV5zWLk+AJsuy5ovv
	 U2Oc0xSTZpkrTY9GixzKStbGGrYTgLS8lBu0+dt/XnUT0+vBOtygTOkPByTLREp8GB6/r
	 jTTjqoDqWXkdnHqMuuj4pAiwIi+/O42xUSd0QRDSdhOcmOD1dWNwmOp052paHvVz0zA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914605;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=DkZiVjeXlqM4n0KgrScnEw8BfGgOwHowgs1eW33jI0c=;
	b=MCNNFpIpmH5kFkGNFpBaqBKcu3SWngFjRzeUKepYH342utbzSQpeyxs8Bt6HHwmlal/i
	 XQ3tILDtljm+9FFgqS9OX7Gg6B4L38/8WQ6JzCCQwDtbwTLgc/TfPwBQ+/zKoS2BqOMti
	 d9dzvQxERrlT0yDLOO2P7zvcpxl5jeTRer8Ciroc811RlVC1fhY+7lV1OXLBqKP5Dq8cu
	 G6+/hJ6UHMFFGt1/dfdFbIYXa/Sdfa+misRh4FVJRIyy0p1Ifq/AHPRL/QiVBJeLFyGKa
	 RsG3/E7crt/xlEv4OytaEXA+Xj66kmQWh9fx7+I7UbI8dj8Ai4r/rh0kda8Z/cKGaoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qzVMjovB;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B6E1606A31A
	for <platform-driver-x86@vger.kernel.org>; Thu, 10 Dec 2026 14:56:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B6E1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qzVMjovB
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-49412eb1474so1572349f8f.3
        for <platform-driver-x86@vger.kernel.org>; Thu, 10 Dec 2026 06:56:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796914604; x=1797519404; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DkZiVjeXlqM4n0KgrScnEw8BfGgOwHowgs1eW33jI0c=;
        b=qzVMjovBWzFNEPRJBGjpYq22iK0nWM9xfStUTeO1FLVlHFB0mpbc0gTWZvPsu1j1et
         kKsstc45NAlocJ8dxVHYPefgrPHZl1R+1+1QIg6X8MlShIe6XH81TxkULIMQ1HjjUdlE
         M4hu/3JYbYWaw28pzTtBRqU1WRku5kHH5HY3p+dUA6eDWBJt2/R6dS4C9YNGhis/2ehD
         xrDY/llRyN84HV3H0Gk5xGnJrVRh+c3vVdoNEf7YggLIirrxrDjZPQ4DsWxMK9qzosqO
         FaxXHmtVPpDnki0g5N9V9/AMfZpeXXFUkhcMStrPPsE9iEvTFGTsoVduXITfuHljn7sX
         f1DA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914604; x=1797519404;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DkZiVjeXlqM4n0KgrScnEw8BfGgOwHowgs1eW33jI0c=;
        b=cifQRGzWdu1vpz5ORJx3P2XJxIaoNaqqBdObBMS4E9sSjgsRNGurUTwY1HV+xj5qvF
         afncJrUXds28Q4CA6YW8bxuqrQoUAUX6IowKZhWhgb7b1aszRbpFHbX7eE81Ot4FyRJC
         6x51NBg9DfHmexRpuWehuE3TYDTqk9tqglvLj+lDUVCqLeFeYkCKM1Uorom7G+xOKUB+
         IfQfV5ZpOStKSvsPA7OlGqjS+3GfEV/b5q24ySqkdNy9y15bXTvebsJ3QC0c3anseeFk
         dWkVg0V61ov+s3LbUy1he3yCso7PdNJFyEa+wvL1zH3O0Q1w5yW8l9F324hE5LI8Ouzo
         cBeA==
X-Gm-Message-State: AB4q+uEOg2oOlLz2uie+FGSGjUf6EQdM3B+1IPZJUGgNcPcEa1AZq7Ka
	SDFzuK0aPI+TmK5tGFeCnDopS+iMEb/yEbIYLFGWOg6/CfovyzLxGwKKs8aXzyaNKC6Nlo9P
X-Gm-Gg: AZFdTZc/+FeoSqPsRQTEJl1si7Td1CJqfjU1eI6L8H6S14ECMu5oNnK9sKFZdMQ9ceh
	NIAFEB+NGgj2KLtTBaXqtcJW5OpEEjWo/nffuupzO3JBp1OHv4k9+MimFenm888fQXEVEXJv09n
	KiVEno8LD552XtPKFmjuUE4QBQOF0F5ivTZy5hkpoH9pUGvadC6/JczOBCsZe8Vj3EicHQCHAmQ
	Ccdz+lSQL32VkE1sbCi50VYcTTkJfVD5CZUqDWKEdsKhOMCEpnqqTh6YPtO+z5dtO3dBNKptpzt
	jt5QoYHyML9GD6Vda7fg0qwDdslSkCWoU/rbPz+Dg7yy8eeij9Eh4csTAtDF+2Iyh9HAc8cL/2P
	Of0K22BGb/VBAWZRWX1YqJy6hFGSKOQS9/NK3Hd+mjXWC+jvpEfMpo0xSZxIeolB2qScPYtzise
	xM2AgB4jMXAYgAaQq4xCkzt9CtffUqiRFmD8eV8xzHKj2EdobcxHGhnmTjzmdHnsSPm/uHgafWN
	aZN44SfiICernHqgEqQR57ZJul0Wy+nbiTHN03GMETBTkqJNASjxz8amDx1nyT1m/80KoXDniX4
	7hK2LKu0uP4j/1YZpRmT12+aBHgCWw==
X-Received: by 2002:a05:6000:420c:b0:492:a72:9303 with SMTP id ffacd0b85a97d-4e04c020ecdmr10555180f8f.22.1796914603775;
        Thu, 10 Dec 2026 06:56:43 -0800 (PST)
Received: from archlinux ([83.123.30.227])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a521b70sm14113975f8f.58.2026.12.10.06.56.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:56:43 -0800 (PST)
From: Martiya Aryan Mehr <martiya.ar@gmail.com>
X-Google-Original-From: Martiya Aryan Mehr <Martiya.ar@gmail.com>
To: platform-driver-x86@vger.kernel.org
Cc: hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com,
	qby140326@gmail.com,
	ilya.gladyshev@linux.dev,
	bozhenpeng93@gmail.com,
	Martiya Aryan Mehr <Martiya.ar@gmail.com>
Subject: [PATCH v2 1/2] platform/x86: bitland-mifs-wmi: add feature flags for attributes
Date: Thu, 10 Dec 2026 18:25:47 +0330
Message-ID: <20261210145548.28536-2-Martiya.ar@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210145548.28536-1-Martiya.ar@gmail.com>
References: <20261210145548.28536-1-Martiya.ar@gmail.com>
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

Add a feature bitmask to the quirk data to describe which optional
features are supported by each Bitland model. Use it to control sysfs
attribute visibility, keyboard brightness notifications and keyboard
LED registration.

TM2309 does not support keyboard mode or keyboard LED controls, so
mark those features unavailable for this model.

Register the sysfs attribute group after selecting the DMI quirks so
that the visibility callback uses the model-specific feature set.

Signed-off-by: Martiya Aryan Mehr <Martiya.ar@gmail.com>
---
 drivers/platform/x86/bitland-mifs-wmi.c | 96 ++++++++++++++++++++-----
 1 file changed, 79 insertions(+), 17 deletions(-)

diff --git a/drivers/platform/x86/bitland-mifs-wmi.c b/drivers/platform/x86/bitland-mifs-wmi.c
index e0f7911fa..f6ef193d7 100644
--- a/drivers/platform/x86/bitland-mifs-wmi.c
+++ b/drivers/platform/x86/bitland-mifs-wmi.c
@@ -12,9 +12,9 @@
 #include <linux/bits.h>
 #include <linux/container_of.h>
 #include <linux/dev_printk.h>
-#include <linux/dmi.h>
 #include <linux/device.h>
 #include <linux/device/devres.h>
+#include <linux/dmi.h>
 #include <linux/err.h>
 #include <linux/hwmon.h>
 #include <linux/init.h>
@@ -94,9 +94,22 @@ struct bitland_profile_entry {
 	bool battery;	/* Set in place of the AC entry while on battery */
 };
 
+enum bitland_mifs_feature {
+	BITLAND_FEATURE_GPU_MODE		= BIT(0),
+	BITLAND_FEATURE_KBD_MODE		= BIT(1),
+	BITLAND_FEATURE_KBD_LED		= BIT(2),
+	BITLAND_FEATURE_FAN_BOOST		= BIT(3),
+};
+
+#define BITLAND_DEFAULT_FEATURES (BITLAND_FEATURE_GPU_MODE | \
+				  BITLAND_FEATURE_KBD_MODE | \
+				  BITLAND_FEATURE_KBD_LED | \
+				  BITLAND_FEATURE_FAN_BOOST)
+
 struct bitland_mifs_quirks {
 	const struct bitland_profile_entry *profile_entries;
 	size_t num_profile_entries;
+	u32 supported_features;
 
 	bool return_code_at_end;
 	bool skip_ac_type_check;
@@ -110,6 +123,7 @@ static const struct bitland_profile_entry default_profile_entries[] = {
 };
 
 static const struct bitland_mifs_quirks default_quirks = {
+	.supported_features = BITLAND_DEFAULT_FEATURES,
 	.profile_entries = default_profile_entries,
 	.num_profile_entries = ARRAY_SIZE(default_profile_entries),
 };
@@ -121,6 +135,7 @@ static const struct bitland_profile_entry tm2107_profile_entries[] = {
 };
 
 static const struct bitland_mifs_quirks tm2107_quirks = {
+	.supported_features = BITLAND_DEFAULT_FEATURES,
 	.profile_entries = tm2107_profile_entries,
 	.num_profile_entries = ARRAY_SIZE(tm2107_profile_entries),
 	.return_code_at_end = true,
@@ -134,6 +149,7 @@ static const struct bitland_profile_entry tm2135_profile_entries[] = {
 };
 
 static const struct bitland_mifs_quirks tm2135_quirks = {
+	.supported_features = BITLAND_DEFAULT_FEATURES,
 	.profile_entries = tm2135_profile_entries,
 	.num_profile_entries = ARRAY_SIZE(tm2135_profile_entries),
 	.skip_ac_type_check = true,
@@ -150,6 +166,9 @@ static const struct bitland_profile_entry tm2309_profile_entries[] = {
 };
 
 static const struct bitland_mifs_quirks tm2309_quirks = {
+	.supported_features = (BITLAND_DEFAULT_FEATURES &
+			       ~(BITLAND_FEATURE_KBD_MODE |
+				 BITLAND_FEATURE_KBD_LED)),
 	.profile_entries = tm2309_profile_entries,
 	.num_profile_entries = ARRAY_SIZE(tm2309_profile_entries),
 	.skip_ac_type_check = true,
@@ -164,6 +183,7 @@ static const struct bitland_profile_entry tm2424_profile_entries[] = {
 };
 
 static const struct bitland_mifs_quirks tm2424_quirks = {
+	.supported_features = BITLAND_DEFAULT_FEATURES,
 	.profile_entries = tm2424_profile_entries,
 	.num_profile_entries = ARRAY_SIZE(tm2424_profile_entries),
 	.skip_ac_type_check = true,
@@ -853,7 +873,38 @@ static const struct attribute *const laptop_attrs[] = {
 	&dev_attr_fan_boost.attr,
 	NULL,
 };
-ATTRIBUTE_GROUPS(laptop);
+
+static umode_t laptop_attr_is_visible(struct kobject *kobj,
+				      const struct attribute *attr, int n)
+{
+	struct device *dev = kobj_to_dev(kobj);
+	struct bitland_mifs_wmi_data *data = dev_get_drvdata(dev);
+	u32 features;
+
+	if (!data || !data->quirks)
+		return 0;
+
+	features = data->quirks->supported_features;
+
+	if (attr == &dev_attr_gpu_mode.attr &&
+	    !(features & BITLAND_FEATURE_GPU_MODE))
+		return 0;
+
+	if (attr == &dev_attr_kb_mode.attr &&
+	    !(features & BITLAND_FEATURE_KBD_MODE))
+		return 0;
+
+	if (attr == &dev_attr_fan_boost.attr &&
+	    !(features & BITLAND_FEATURE_FAN_BOOST))
+		return 0;
+
+	return attr->mode;
+}
+
+static const struct attribute_group laptop_group = {
+	.is_visible_const = laptop_attr_is_visible,
+	.attrs_const = laptop_attrs,
+};
 
 static const struct key_entry bitland_mifs_wmi_keymap[] = {
 	{ KE_KEY, BI_HOTKEY_CODE(WMI_EVENT_OPEN_APP, 1, 0), { KEY_PROG1 } },
@@ -920,9 +971,12 @@ static int bitland_notifier_callback(struct notifier_block *nb,
 
 	switch (action) {
 	case BITLAND_NOTIFY_KBD_BRIGHTNESS:
-		brightness = data;
-		led_classdev_notify_brightness_hw_changed(&data_ctx->kbd_led,
-							  *brightness);
+		if (data_ctx->quirks->supported_features &
+		    BITLAND_FEATURE_KBD_LED) {
+			brightness = data;
+			led_classdev_notify_brightness_hw_changed(&data_ctx->kbd_led,
+								  *brightness);
+		}
 		break;
 	case BITLAND_NOTIFY_PLATFORM_PROFILE:
 		platform_profile_notify(data_ctx->pp_dev);
@@ -995,6 +1049,10 @@ static int bitland_mifs_wmi_probe(struct wmi_device *wdev, const void *context)
 		return input_register_device(drv_data->input_dev);
 	}
 
+	ret = devm_device_add_group(&wdev->dev, &laptop_group);
+	if (ret)
+		return ret;
+
 	/* Register platform profile */
 	drv_data->pp_dev = devm_platform_profile_register(&wdev->dev, DRV_NAME, drv_data,
 							  &laptop_profile_ops);
@@ -1023,17 +1081,22 @@ static int bitland_mifs_wmi_probe(struct wmi_device *wdev, const void *context)
 	if (IS_ERR(drv_data->hwmon_dev))
 		return PTR_ERR(drv_data->hwmon_dev);
 
-	/* Register keyboard LED */
-	drv_data->kbd_led.max_brightness = 3;
-	drv_data->kbd_led.brightness_set_blocking = laptop_kbd_led_set;
-	drv_data->kbd_led.brightness_get = laptop_kbd_led_get;
-	drv_data->kbd_led.brightness = laptop_kbd_led_get(&drv_data->kbd_led);
-	drv_data->kbd_led.flags = LED_CORE_SUSPENDRESUME |
-				  LED_BRIGHT_HW_CHANGED |
-				  LED_REJECT_NAME_CONFLICT;
-	ret = devm_led_classdev_register_ext(&wdev->dev, &drv_data->kbd_led, &init_data);
-	if (ret)
-		return ret;
+	/* Register keyboard LED if supported */
+	if (drv_data->quirks->supported_features & BITLAND_FEATURE_KBD_LED) {
+		drv_data->kbd_led.max_brightness = 3;
+		drv_data->kbd_led.brightness_set_blocking = laptop_kbd_led_set;
+		drv_data->kbd_led.brightness_get = laptop_kbd_led_get;
+		drv_data->kbd_led.brightness =
+			laptop_kbd_led_get(&drv_data->kbd_led);
+		drv_data->kbd_led.flags = LED_CORE_SUSPENDRESUME |
+					  LED_BRIGHT_HW_CHANGED |
+					  LED_REJECT_NAME_CONFLICT;
+		ret = devm_led_classdev_register_ext(&wdev->dev,
+						     &drv_data->kbd_led,
+						     &init_data);
+		if (ret)
+			return ret;
+	}
 
 	drv_data->notifier.notifier_call = bitland_notifier_callback;
 	return devm_blocking_notifier_chain_register(&wdev->dev,
@@ -1155,7 +1218,6 @@ static struct wmi_driver bitland_mifs_wmi_driver = {
 	.no_singleton = true,
 	.driver = {
 		.name = DRV_NAME,
-		.dev_groups = laptop_groups,
 		.pm = pm_sleep_ptr(&bitland_mifs_wmi_pm_ops),
 	},
 	.id_table = bitland_mifs_wmi_id_table,
-- 
2.56.1

