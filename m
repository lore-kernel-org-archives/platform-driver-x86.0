Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798729814;
	b=RLuFMlgEB45c3eKwZfwbdYn5xW98vaUaoSiwQHixhhqRZHcvIHPOfuSWYv8fCOkVvTiC
	 2Cbgh7e0ajPQGm7eULx/mdWxJbnmxOKglgItxBXwfqi58nqe3SRwQFWCAg5JMHu6oEfMC
	 6CFpUp4ws1g6E5u1VhC0OzPx/G6CujX2TDSb6LIama/68yfmRMr6rt+0Kjtu/lkgUE1KI
	 iZ5DsNlfWRjmj85oJFUY6ooG2uYlJVIP8I8OttHySBDP6K9+kPqDigQntUPZGMaLZonIj
	 zFlLy4f3ZXhxcsp7HUUvJ0obMv5fuSwImhCfaSvEh4UzSH+X/JoWRknQX6GWMn5LwNA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798729814;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=fEyJxNOcCYyeqca/YY3XqZNXeejUXYTaUF3y2bouhKw=;
	b=Y1zn7nBJ1k6ehddCWrxx0l6Nx3ufy/fLiv/V9FqzJwGynWakxFajy5q1eGQmBbV7BeFn
	 mEkve8Dt+2+nxBLLec6ETFc5FY9F3DTk37kSF6Rw8Jj3dkB34Za0qi3XW/gu8D/wqt1oE
	 Psv/coa+2t75dIHJE6N/oL627W3EK694vF/bZDfqFr6U6GWIsyDnPg1nm6gRSHOFdwpDT
	 cNcH+r8KNj4soyw1MwpuByVsVcc61KR2NZE67xTBeMhx/M668Rq0XbwnQMWdv6U/2bYel
	 WamwHH5z8p/9Evq24Kv8okz/hR3U/mpKjRHgdA+HbO6EGw83H2nidcowHrm4JOeBDhA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AMcJk2wZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.52
Received: from mail-oa1-f52.google.com (mail-oa1-f52.google.com [209.85.160.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 847C5606A31F
	for <platform-driver-x86@vger.kernel.org>; Thu, 31 Dec 2026 15:10:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 847C5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AMcJk2wZ
Received: by mail-oa1-f52.google.com with SMTP id 586e51a60fabf-49429181ce9so4886429fac.0
        for <platform-driver-x86@vger.kernel.org>; Thu, 31 Dec 2026 07:10:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798729812; cv=none;
        d=google.com; s=arc-20260327;
        b=pSl2957Id2tonVNR8lvgdmkHPolj3OH+kAbB8iD4Xk5nrTbFs5y2Q0PQiiFhFFOtxz
         6z2/XbaYC0zol8KTBI7emZi8wp0BQls74Sk98FGXBqMF1Fig8iW4vZVZXII5SL0yUqoC
         5A7YvRe7evAJ0qpqX7FpOw64ZIwPe1O9wL6Z0GLrmYOaFztWOu2DgW7YexqqHs7x8l0K
         X/LrpM1zS+4mBTXIOxCuDZ80FcKEfjHctpvbG3H0sLRLnAS7gq8TYd0X+BrXEsRIuuPq
         AmQCk0ggsqXnCyM7CLZyKz70wZFbK/7ydPVqnyGAMNv6rMU4sLLGt0hDVdI4KDrNtEeP
         U8KQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=fEyJxNOcCYyeqca/YY3XqZNXeejUXYTaUF3y2bouhKw=;
        fh=gj6JgqlOvv6aRg8GQPg0eBUmx9GlMlVG//XFHHNFfv0=;
        b=X1C4ICOnFiSg35O6Xpmbj8a69cnuD8eQ2ktEJ+ZovY2ST6aNSAkStl/i24J4tOr0hV
         QgXY5NkqlzDNVcc8tCqdVxOZsvRfu0zE+MCpZfYT6AAgj8isjY+7udw00y3s0nTFI96s
         M9yPbMYgDmbsHdZ5hvpv1qvMn+XEvl8NRdrQsyPepepWbhIdlzQTH+Uo02raxhIDEfcK
         F4GqkXU/Njv+Wy3t5xip3eI2u9hL1rScN9AVpVagIoYTnWCCZ1tO3T/wutchgB05faA1
         hptSI7pfGtzLOSgYViTCUm7oxRlxIOEZiLTICWQYL+iAKqFrgoWw6Sn2UbU0pGJIOIqp
         R9eA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798729812; x=1799334612; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fEyJxNOcCYyeqca/YY3XqZNXeejUXYTaUF3y2bouhKw=;
        b=AMcJk2wZbzrSg1NmEsKJvNHqI+jYzeF8GJstwZaWOLJsMCQbWbTQvJrz2IhKcrbumg
         eX6dmhLFtp2KyJmKrd7WLxWMMJXmemiPOh4AzCicL1okyHyZFP5S5HU7OttJBS/h4Qod
         u455Sm4qBnJqgfr4Do3WmnKvmUTSBd5ig4Jpqx6azgx9bMYmFBBnF/gcWVyDImAqsB/K
         h3LkUtPEQiYGB2oQEaYSKrGKzaOCKLbrRep5OoCljoPX3c2DaRjR9FZnGpgOoazUWr4k
         rks+d63yW3iFIbrY7Gyxon8K7WBk/zxe6bWL6fJ0QVyPWEp3U+fLTlu7btm5OgHDQjuA
         lsVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798729812; x=1799334612;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=fEyJxNOcCYyeqca/YY3XqZNXeejUXYTaUF3y2bouhKw=;
        b=QeGPZ9ivudF4JDckpOXhCSzYrqI4BoWm1DMU06k96LzsUSHHcGrMI213fOQXCTMBsn
         lcyJjXUl07QKKGliWhTm2CjsuiOhostGKThWOE1xbCwV9MRGohWVk6dJQRGKUgytjiK5
         047VguOXGRidvUdrTMq+A1vR9a31W7nB8DdLNmlid+MzJ6LbJbJJu4dlUfhmakww8aaM
         RNkRuUb1NMRqOhYK64c0hgJ5M+nrT3gEA8cOTOmJ2oaVtEUaGCRtoZylhuXwCtimBqtp
         EmAy/4gy7Ql7uHrvDIhVMaQdFKEosdx9jKYU6SYRkYpatIYh9wCOUGPOsDAfzYvRCWxq
         rcqQ==
X-Forwarded-Encrypted: i=1; AL+hErGKlFOSmxxGSzQTfVr6EALiLdE/MDUhnC86FXlUvvD8v+thBLadTAmHi7yD8+WV+2GcnegfeHmo9nyu3/e2PN71+BWO@vger.kernel.org
X-Gm-Message-State: AB4q+uGakQH/LGAVqvcnRaf2r9f/VARrDcpCsunQtjTvDqhqjmy3kBwP
	DLMQ97PS/UjdJXZ/GwIrudENXyzpy1+hjE1pTBYiyTocfUOApZOqG++dxsN8ROGrURV0wrhoN3q
	YZjoddTc4z24mcG3S9I7zWexkwT1NlgvIIxf+HwWD9gxm
X-Gm-Gg: AZFdTZeK6w00UmWVOERbt+2/nTExZij61k4tXj9yUP7G4bjgYvHKxNSrQ6n7Bgw5Ky0
	iEjxTkXNb8e+SFW6kkM+CcvPZsvxzSAN4FklyobMhCqJc8KJ3zX2Q0hgjVwA/vMdZR28r7gbzmx
	MNfKg81p6EQm9STWUg+ecfNWSAd3QjX4R9mls7jKWgpw1XooW/jQlFFIFkUcK/x37u3DQMak94G
	QXi6CkXUZcqJh1MlpGejA/y14mhCFjePqDTuihmnPCFNuQl+Z855rvAoSSXYSo/B6cRW4JEBsb5
	v3wK34MPPMZ5E8TJ7k0dg4/M8NB3hBYs+hLlHiW0i9lmtigc5pQMP89hXOHSc7XdwGefk1O0ZhX
	FZOG0Q3oTNDPBZ6JEjOeUlao+JFryxashA5qb+3s8QioCWnrPlBIsfJ2HKg==
X-Received: by 2002:a05:6808:bc7:b0:589:312:cef0 with SMTP id
 5614622812f47-589a40af1afmr22625832b6e.63.1798729811798; Thu, 31 Dec 2026
 07:10:11 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 31 Dec 2026 15:10:10 +0000
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 31 Dec 2026 07:09:51 -0800
In-Reply-To: <CABSrMeiweC7cX2zBoQTMnchR1yZvOKByoin8+s_fvLtRwGND2A@mail.gmail.com>
References: <CABSrMeiweC7cX2zBoQTMnchR1yZvOKByoin8+s_fvLtRwGND2A@mail.gmail.com>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Jiatao Shen <qq2524715857@gmail.com>
Date: Thu, 31 Dec 2026 15:10:10 +0000
X-Gm-Features: Aa3M54oKqs0bk-SrdwYqDV18FF0ZnlRRH_YoQB2PNzXscj9tp241E9uc-dviqVs
Message-ID: <CABSrMehnU1ET=_2F=GRi5WG0RfveCf-WtHUBWS6EqA6ppi5esg@mail.gmail.com>
Subject: [RFC PATCH 1/2] platform/x86: bitland-mifs-wmi: probe optional WMI
 features before exposing them
To: qby140326@gmail.com, ilya.gladyshev@linux.dev, hansg@kernel.org, 
	ilpo.jarvinen@linux.intel.com
Cc: matias.civadda2342001@gmail.com, platform-driver-x86@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Currently bitland-mifs-wmi unconditionally registers platform_profile,
hwmon (fan1-3 and CPU temperature), and kbd_backlight LED devices, and
attaches the laptop sysfs attribute group (gpu_mode, kb_mode, fan_boost)
to both the control WMI device and the event WMI device.

On systems whose firmware implements only a subset of MIFS functions
(such as the TIMI Redmi Book Pro 14 2022 / TM2107 with BIOS RMARB4B0P1111,
whose SMM dispatcher only implements 0x0800..0x0C00):
- Querying hwmon or kb_mode fails with -EIO; querying gpu_mode fails
  with -EOPNOTSUPP.
- laptop_kbd_led_get() returns -EIO (-5), which is assigned directly to
  kbd_led.brightness as 4294967291 and causes repeated dmesg errors
  ("Setting an LED's brightness failed (-5)").
- Control sysfs attributes (gpu_mode, kb_mode, fan_boost) are also
  erroneously exposed on the WMI event device (46C93E13-...).

Probe each optional WMI feature with a read-only GET call during control
device probe before registering or exposing it:
- Probe WMI_FN_SYSTEM_PER_MODE before registering platform_profile.
- Probe WMI_FN_FAN_SPEEDS and WMI_FN_CPU_THERMOMETER independently and
  use hwmon_ops.is_visible to expose only supported sensor channels (and
  skip registering hwmon if neither is supported).
- Probe WMI_FN_RGB_KB_BRIGHTNESS before registering kbd_backlight.
- Probe WMI_FN_GPU_MODE, WMI_FN_RGB_KB_MODE, and WMI_FN_MAX_FAN_SWITCH
  (falling back to fan speed support for write-only fan_boost), and use
  attribute_group.is_visible_const to hide unsupported attributes and
  all control attributes on the WMI event device.
- Guard notifier callbacks when optional devices are not registered.

Tested on TIMI Redmi Book Pro 14 2022 (TM2107, BIOS RMARB4B0P1111):
unsupported hwmon, kbd_backlight, gpu_mode, kb_mode, and fan_boost are
cleanly omitted on both WMI devices with zero dmesg errors.

Signed-off-by: Jiatao Shen <qq2524715857@gmail.com>
---
 drivers/platform/x86/bitland-mifs-wmi.c | 166 +++++++++++++++++-------
 1 file changed, 122 insertions(+), 44 deletions(-)

diff --git a/drivers/platform/x86/bitland-mifs-wmi.c
b/drivers/platform/x86/bitland-mifs-wmi.c
index e0f7911..b6a66f3 100644
--- a/drivers/platform/x86/bitland-mifs-wmi.c
+++ b/drivers/platform/x86/bitland-mifs-wmi.c
@@ -301,8 +301,14 @@ struct bitland_mifs_wmi_data {
 	struct device *hwmon_dev;
 	struct device *pp_dev;
 	const struct bitland_mifs_quirks *quirks;
+	enum bitland_wmi_device_type dev_type;
 	enum platform_profile_option saved_profile;
 	bool profile_saved;
+	bool has_fan_speeds;
+	bool has_cpu_temp;
+	bool has_gpu_mode;
+	bool has_kb_mode;
+	bool has_fan_boost;
 };

 static int bitland_mifs_wmi_call(struct bitland_mifs_wmi_data *data,
@@ -361,6 +367,17 @@ fn_ok:
 	return 0;
 }

+static bool bitland_mifs_fn_supported(struct bitland_mifs_wmi_data *data,
+				      enum bitland_mifs_function fn)
+{
+	struct bitland_mifs_input input = {
+		.operation = cpu_to_le16(WMI_METHOD_GET),
+		.function = cpu_to_le16(fn),
+	};
+
+	return bitland_mifs_wmi_call(data, &input, NULL) == 0;
+}
+
 static int laptop_profile_get(struct device *dev,
 			      enum platform_profile_option *profile)
 {
@@ -664,8 +681,24 @@ static const struct hwmon_channel_info
*laptop_hwmon_info[] = {
 	NULL
 };

+static umode_t laptop_hwmon_is_visible(const void *drvdata,
+				       enum hwmon_sensor_types type,
+				       u32 attr, int channel)
+{
+	const struct bitland_mifs_wmi_data *data = drvdata;
+
+	switch (type) {
+	case hwmon_temp:
+		return data->has_cpu_temp ? 0444 : 0;
+	case hwmon_fan:
+		return data->has_fan_speeds ? 0444 : 0;
+	default:
+		return 0;
+	}
+}
+
 static const struct hwmon_ops laptop_hwmon_ops = {
-	.visible = 0444,
+	.is_visible = laptop_hwmon_is_visible,
 	.read = laptop_hwmon_read,
 	.read_string = laptop_hwmon_read_string,
 };
@@ -853,7 +886,31 @@ static const struct attribute *const laptop_attrs[] = {
 	&dev_attr_fan_boost.attr,
 	NULL,
 };
-ATTRIBUTE_GROUPS(laptop);
+
+static umode_t laptop_attr_is_visible(struct kobject *kobj,
+				      const struct attribute *attr, int idx)
+{
+	struct device *dev = kobj_to_dev(kobj);
+	struct bitland_mifs_wmi_data *data = dev_get_drvdata(dev);
+
+	if (data->dev_type != BITLAND_WMI_CONTROL)
+		return 0;
+
+	if (attr == &dev_attr_gpu_mode.attr)
+		return data->has_gpu_mode ? attr->mode : 0;
+	if (attr == &dev_attr_kb_mode.attr)
+		return data->has_kb_mode ? attr->mode : 0;
+	if (attr == &dev_attr_fan_boost.attr)
+		return data->has_fan_boost ? attr->mode : 0;
+
+	return 0;
+}
+
+static const struct attribute_group laptop_group = {
+	.attrs_const = laptop_attrs,
+	.is_visible_const = laptop_attr_is_visible,
+};
+__ATTRIBUTE_GROUPS(laptop);

 static const struct key_entry bitland_mifs_wmi_keymap[] = {
 	{ KE_KEY, BI_HOTKEY_CODE(WMI_EVENT_OPEN_APP, 1, 0), { KEY_PROG1 } },
@@ -920,22 +977,26 @@ static int bitland_notifier_callback(struct
notifier_block *nb,

 	switch (action) {
 	case BITLAND_NOTIFY_KBD_BRIGHTNESS:
-		brightness = data;
-		led_classdev_notify_brightness_hw_changed(&data_ctx->kbd_led,
-							  *brightness);
+		if (data_ctx->kbd_led.dev) {
+			brightness = data;
+			led_classdev_notify_brightness_hw_changed(&data_ctx->kbd_led,
+								  *brightness);
+		}
 		break;
 	case BITLAND_NOTIFY_PLATFORM_PROFILE:
-		platform_profile_notify(data_ctx->pp_dev);
+		if (data_ctx->pp_dev)
+			platform_profile_notify(data_ctx->pp_dev);
 		break;
 	case BITLAND_NOTIFY_PLATFORM_PROFILE_CYCLE:
 		if (data_ctx->pp_dev)
 			platform_profile_cycle();
 		break;
 	case BITLAND_NOTIFY_HWMON:
-		fan_info = data;
-
-		hwmon_notify_event(data_ctx->hwmon_dev, hwmon_fan,
-				   hwmon_fan_input, fan_info->channel);
+		if (data_ctx->hwmon_dev) {
+			fan_info = data;
+			hwmon_notify_event(data_ctx->hwmon_dev, hwmon_fan,
+					   hwmon_fan_input, fan_info->channel);
+		}
 		break;
 	}

@@ -960,6 +1021,7 @@ static int bitland_mifs_wmi_probe(struct
wmi_device *wdev, const void *context)
 		return -ENOMEM;

 	drv_data->wdev = wdev;
+	drv_data->dev_type = dev_type;

 	ret = devm_mutex_init(&wdev->dev, &drv_data->lock);
 	if (ret)
@@ -995,46 +1057,62 @@ static int bitland_mifs_wmi_probe(struct
wmi_device *wdev, const void *context)
 		return input_register_device(drv_data->input_dev);
 	}

-	/* Register platform profile */
-	drv_data->pp_dev = devm_platform_profile_register(&wdev->dev,
DRV_NAME, drv_data,
-							  &laptop_profile_ops);
-	if (IS_ERR(drv_data->pp_dev))
-		return PTR_ERR(drv_data->pp_dev);
+	/* Probe optional sysfs attribute capabilities */
+	drv_data->has_fan_speeds = bitland_mifs_fn_supported(drv_data,
WMI_FN_FAN_SPEEDS);
+	drv_data->has_cpu_temp = bitland_mifs_fn_supported(drv_data,
WMI_FN_CPU_THERMOMETER);
+	drv_data->has_gpu_mode = bitland_mifs_fn_supported(drv_data, WMI_FN_GPU_MODE);
+	drv_data->has_kb_mode = bitland_mifs_fn_supported(drv_data,
WMI_FN_RGB_KB_MODE);
+	drv_data->has_fan_boost = drv_data->has_fan_speeds ||
+				  bitland_mifs_fn_supported(drv_data, WMI_FN_MAX_FAN_SWITCH);
+
+	/* Register platform profile only when supported by firmware */
+	if (bitland_mifs_fn_supported(drv_data, WMI_FN_SYSTEM_PER_MODE)) {
+		drv_data->pp_dev = devm_platform_profile_register(&wdev->dev, DRV_NAME,
+								  drv_data,
+								  &laptop_profile_ops);
+		if (IS_ERR(drv_data->pp_dev))
+			return PTR_ERR(drv_data->pp_dev);
+
+		if (bitland_has_battery_entries(drv_data->quirks)) {
+			drv_data->ac_notifier.notifier_call = bitland_ac_notify;
+			ret = register_acpi_notifier(&drv_data->ac_notifier);
+			if (ret)
+				return ret;
+
+			ret = devm_add_action_or_reset(&wdev->dev,
+						       bitland_ac_notifier_unregister,
+						       &drv_data->ac_notifier);
+			if (ret)
+				return ret;
+		}
+	}

-	if (bitland_has_battery_entries(drv_data->quirks)) {
-		drv_data->ac_notifier.notifier_call = bitland_ac_notify;
-		ret = register_acpi_notifier(&drv_data->ac_notifier);
-		if (ret)
-			return ret;
+	/* Register hwmon only when fan speed or CPU temperature is supported */
+	if (drv_data->has_fan_speeds || drv_data->has_cpu_temp) {
+		drv_data->hwmon_dev = devm_hwmon_device_register_with_info(&wdev->dev,
+									   "bitland_mifs",
+									   drv_data,
+									   &laptop_chip_info,
+									   NULL);
+		if (IS_ERR(drv_data->hwmon_dev))
+			return PTR_ERR(drv_data->hwmon_dev);
+	}

-		ret = devm_add_action_or_reset(&wdev->dev,
-					       bitland_ac_notifier_unregister,
-					       &drv_data->ac_notifier);
+	/* Register keyboard LED only when supported by firmware */
+	if (bitland_mifs_fn_supported(drv_data, WMI_FN_RGB_KB_BRIGHTNESS)) {
+		drv_data->kbd_led.max_brightness = 3;
+		drv_data->kbd_led.brightness_set_blocking = laptop_kbd_led_set;
+		drv_data->kbd_led.brightness_get = laptop_kbd_led_get;
+		drv_data->kbd_led.brightness = laptop_kbd_led_get(&drv_data->kbd_led);
+		drv_data->kbd_led.flags = LED_CORE_SUSPENDRESUME |
+					  LED_BRIGHT_HW_CHANGED |
+					  LED_REJECT_NAME_CONFLICT;
+		ret = devm_led_classdev_register_ext(&wdev->dev, &drv_data->kbd_led,
+						     &init_data);
 		if (ret)
 			return ret;
 	}

-	/* Register hwmon */
-	drv_data->hwmon_dev = devm_hwmon_device_register_with_info(&wdev->dev,
-								   "bitland_mifs",
-								   drv_data,
-								   &laptop_chip_info,
-								   NULL);
-	if (IS_ERR(drv_data->hwmon_dev))
-		return PTR_ERR(drv_data->hwmon_dev);
-
-	/* Register keyboard LED */
-	drv_data->kbd_led.max_brightness = 3;
-	drv_data->kbd_led.brightness_set_blocking = laptop_kbd_led_set;
-	drv_data->kbd_led.brightness_get = laptop_kbd_led_get;
-	drv_data->kbd_led.brightness = laptop_kbd_led_get(&drv_data->kbd_led);
-	drv_data->kbd_led.flags = LED_CORE_SUSPENDRESUME |
-				  LED_BRIGHT_HW_CHANGED |
-				  LED_REJECT_NAME_CONFLICT;
-	ret = devm_led_classdev_register_ext(&wdev->dev, &drv_data->kbd_led,
&init_data);
-	if (ret)
-		return ret;
-
 	drv_data->notifier.notifier_call = bitland_notifier_callback;
 	return devm_blocking_notifier_chain_register(&wdev->dev,
 						     &bitland_notifier_list,
-- 
2.56.1.windows.1
