Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797493516;
	b=fiXOHciuXLaaAmN+h3i2OLJ5Qb75oV8Gc00AhuVLRDNWe5nuBzlgHRl8onj5w68NPH7g
	 15srN7/qVBu+bdz86RsbhK9NAHQGRwRZA64i43jSvtgRxYyut5I4hlrOJaUN9WCdB3kYa
	 rzZA3rFfJ9qV6vAKHH5uI9yv6H4LkT/0tM1/k8tRHjAch19Q2yMPZlBcDzVJZwg+vaVNv
	 FqQiYuScTkaxssvJo++kjgdYO3kcAuZAfeX3OvLIcGj9qxpoCHkK2UPoB2XkGAVjw/aEg
	 QRHCQtPpxZbVUx4iutY2qFivdTPRX7xW69A7AKISgb4eQrVahBFZ+mN7nm+7xt7IN3g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797493516;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:
	 In-Reply-To:References:Content-Type:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=DMwKO7BtBwRYdQ+ostQ8UxtQx3o6nHUE7NCbOyUI+H4=;
	b=yNppLqLtr/zZ0WBRCrn7gMJHuP8Om/No/Air/HKmO0BkSlW+tAxsMDnxo8JM+CK4rNLb
	 8bsaZ1GMrotCpluqgHnT9u1yVHdret3QElnfvGm/ituoE9ZHMLsHWlV3KoPY56LdV+zdW
	 EHJphABFDlk+mBepw6+belFSF3XGrN6TtROEvbjtVgj/Fz/Y02UdKv5OuOhPVQCXLbGRS
	 Ay6JRdabWGF5aFgfa9uIHqwkZ5WYK3JOc4BTXOvis88HisUAptP1CBtxbJG1CrD3dJ05S
	 Re38Oto1wbdJvC359lJz+gcW2U6atGgdo7sE2xQdJcoubisTzO8kb9n27DMItfI5KRA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bh3pmFU3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F288606A32F
	for <platform-driver-x86@vger.kernel.org>; Thu, 17 Dec 2026 07:45:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bh3pmFU3
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797493516;
	b=nkgEuq/2n3rmNjJU6+1bgAM7kLOusEHnWZVisg3OGaaZGleG2SwpRj4g7uqcf1El4vsw
	 bu9s8dp460gM4SnatxduUuPyxhNyWH14j6xFLiQ5VLAtBBgG/lORJzxmk35sZxtjZq4y2
	 4PF2ttgGfZCutlYiLTXPKVTrAbdXUqN0AQyMCjelYk0eqI38+P2r9cfuwVW5WuwJd2t1C
	 25/oqnFvyIa6yuSUbsKZ18JPHNwWtqlu3R6X3hzEhBecWhk5QWU9shW7fu9+4jo/px2VL
	 /EeIdsp3CG7veNqbyrLEoHtcCeQEXNX+Va+RBaAM60X6x+z7JzTlrb7Ip2gcPKk4iCA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797493516;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:
	 In-Reply-To:References:Content-Type:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=DMwKO7BtBwRYdQ+ostQ8UxtQx3o6nHUE7NCbOyUI+H4=;
	b=AN7Y14h1DaEXQOZMsCbVDPJmQQi7lrrwYGID/p2QIv6jbM+n7wWmakBm1cseSpFc5qDd
	 vxEUIhjmJL6xP/i+6jizftBOnG5AcVjwf3okPxzKSkI9JWCNctLPVFnSTbs04Xjo06XRl
	 V0eKDSY/9wq9P4xcX4E8zP4J27p289dWu5HyStaZ0XkvgHgaj9IKNWAo95PQaAzj9DJwG
	 LMYa43OiVoBzIGH/VZ31yW8T15RFO+Ar6/Kq0n1BTeATWDr1T9+bpLXhSnFJiI6nD4V5a
	 nC1d0OW3JloWabKMp6CQuz2XyHuu8cQrB56p6SLkZl9AAGpnok4buPQIHlS4wvoosBw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0615C1F01568;
	Thu, 17 Dec 2026 07:45:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797493515;
	bh=DMwKO7BtBwRYdQ+ostQ8UxtQx3o6nHUE7NCbOyUI+H4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:Reply-To;
	b=Bh3pmFU3xW+K0HrzCCDbW8IBbWfQHLQkUkLtWv5n+vqtVmWwWr5mKlh7rSIK9tCGj
	 ZK4LMzGAzx3bkjpbRRKUtt7pIkyPxF0XUluLqF+INq5xQMrDmpEaCCTbuaQkp0WBvh
	 6eC6/Cs3dhBBZsnPiAbZg7vghYCyUTBbT5f97zOiBLJtLmGbnwNYZqzyKxZQiC9wVW
	 xIR873BkP+VkCogv+PKUiK1yW5IEuRwTm9A5A5MBAxVPI/T63DsXJOrjCVCS4hwMW3
	 D1KNZbqizmELw+7eoIycLZ49Y2ebfdRiQjTWwy4AsNgBIZIyWlS9y6dvJtWOaqQy/z
	 6He4s+IBOJHMg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 858AA54AF2;
	Thu, 17 Dec 2026 07:45:14 +0000 (UTC)
From: Qianyou Wu via B4 Relay <devnull+qianywu.gmail.com@kernel.org>
To: Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 platform-driver-x86@vger.kernel.org
Cc: Mingyou Chen <qby140326@gmail.com>, Chris <chris@miget.com>, 
 Qianyou Wu <qianywu@gmail.com>
Subject: [PATCH RESEND 1/3] platform/x86: bitland-mifs-wmi: Quirk-gate
 unsupported MIFS v1 features
Date: Thu, 17 Dec 2026 15:45:08 +0800
Message-Id: <20261217-bitland-mifs-v2-resend-1-1797493497@gmail.com>
In-Reply-To: <20261217-bitland-mifs-v2-resend-0-1797493497@gmail.com>
References: <20261217-bitland-mifs-v2-resend-0-1797493497@gmail.com>
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797493513; l=7436;
 i=qianywu@gmail.com; s=20261217; h=from:subject:message-id;
 bh=21idHlzGggli5lMGvgAFk4534CgKf8a4omP3hTOwvh8=;
 b=DsqKV9PL4XAB7l83rfDz/JxppaJtGkFujwRNQlG/R7hwBSyz+k58LJWCvUyAOPLs0Zn++KfHk
 ork0+6yHO03ANBC/hxIeSraYskldwA2zID9rlXkOUlotQSUU0NkqV8H
X-Developer-Key: i=qianywu@gmail.com; a=ed25519;
 pk=Nthg+JDZMJ66YGVlWLzIr5xCrxmmrALxLFo1e+2MFcg=
X-Endpoint-Received: by B4 Relay for qianywu@gmail.com/20261217 with
 auth_id=1905
X-Original-From: Qianyou Wu <qianywu@gmail.com>
Reply-To: qianywu@gmail.com
Content-Transfer-Encoding: 7bit

From: Qianyou Wu <qianywu@gmail.com>

On Xiaomi Book Pro 14 2026 (TM2424, MIFS v2 firmware), several legacy
MIFS v1 functions (GPU mode 0x0900, fan speeds 0x0D00, keyboard backlight
0x1200, max fan 0x1400, and CPU temperature 0x1600) are not implemented
and return 0xE000 (-EOPNOTSUPP), while 0x1000 is reassigned from RGB
keyboard mode to battery/power control. Additionally, sysfs control
attributes are currently exposed on the BITLAND_WMI_EVENT device where
no control methods exist.

Add per-model capability flags to struct bitland_mifs_quirks (enabled
for tm2424_quirks):
- Hide unsupported control sysfs attributes via .is_visible_const (and
  hide them on the event WMI device).
- Skip registering non-functional hwmon and kbd_backlight LED devices,
  and guard notifier callbacks accordingly.
- Let WMI_EVENT_KBD_BRIGHTNESS fall through to the keymap when
  no_kbd_led is set, and mark CapsLock state events as KE_IGNORE.

Signed-off-by: Qianyou Wu <qianywu@gmail.com>
---
 drivers/platform/x86/bitland-mifs-wmi.c | 104 +++++++++++++++++-------
 1 file changed, 76 insertions(+), 28 deletions(-)

diff --git a/drivers/platform/x86/bitland-mifs-wmi.c b/drivers/platform/x86/bitland-mifs-wmi.c
index e0f7911..dc0a79e 100644
--- a/drivers/platform/x86/bitland-mifs-wmi.c
+++ b/drivers/platform/x86/bitland-mifs-wmi.c
@@ -100,6 +100,11 @@ struct bitland_mifs_quirks {
 
 	bool return_code_at_end;
 	bool skip_ac_type_check;
+	bool no_hwmon;
+	bool no_kbd_led;
+	bool no_gpu_mode;
+	bool no_kb_mode;
+	bool no_fan_boost;
 };
 
 static const struct bitland_profile_entry default_profile_entries[] = {
@@ -167,6 +172,11 @@ static const struct bitland_mifs_quirks tm2424_quirks = {
 	.profile_entries = tm2424_profile_entries,
 	.num_profile_entries = ARRAY_SIZE(tm2424_profile_entries),
 	.skip_ac_type_check = true,
+	.no_hwmon = true,
+	.no_kbd_led = true,
+	.no_gpu_mode = true,
+	.no_kb_mode = true,
+	.no_fan_boost = true,
 };
 
 static const struct dmi_system_id bitland_mifs_dmi_table[] = {
@@ -847,13 +857,37 @@ static const DEVICE_ATTR_RW(gpu_mode);
 static const DEVICE_ATTR_RW(kb_mode);
 static const DEVICE_ATTR_WO(fan_boost);
 
+static umode_t laptop_attr_is_visible(struct kobject *kobj,
+				      const struct attribute *attr, int idx)
+{
+	struct device *dev = kobj_to_dev(kobj);
+	struct bitland_mifs_wmi_data *data = dev_get_drvdata(dev);
+
+	if (!data || !data->pp_dev)
+		return 0;
+
+	if (attr == &dev_attr_gpu_mode.attr && data->quirks->no_gpu_mode)
+		return 0;
+	if (attr == &dev_attr_kb_mode.attr && data->quirks->no_kb_mode)
+		return 0;
+	if (attr == &dev_attr_fan_boost.attr && data->quirks->no_fan_boost)
+		return 0;
+
+	return attr->mode;
+}
+
 static const struct attribute *const laptop_attrs[] = {
 	&dev_attr_gpu_mode.attr,
 	&dev_attr_kb_mode.attr,
 	&dev_attr_fan_boost.attr,
 	NULL,
 };
-ATTRIBUTE_GROUPS(laptop);
+
+static const struct attribute_group laptop_group = {
+	.is_visible_const = laptop_attr_is_visible,
+	.attrs_const = laptop_attrs,
+};
+__ATTRIBUTE_GROUPS(laptop);
 
 static const struct key_entry bitland_mifs_wmi_keymap[] = {
 	{ KE_KEY, BI_HOTKEY_CODE(WMI_EVENT_OPEN_APP, 1, 0), { KEY_PROG1 } },
@@ -879,6 +913,9 @@ static const struct key_entry bitland_mifs_wmi_keymap[] = {
 	{ KE_KEY, BI_HOTKEY_CODE(WMI_EVENT_SWITCHVIDEOMODE, 0, 0), { KEY_SWITCHVIDEOMODE } },
 	{ KE_KEY, BI_HOTKEY_CODE(WMI_EVENT_REFRESH_RATE, 0, 0), { KEY_REFRESH_RATE_TOGGLE } },
 
+	{ KE_IGNORE, BI_HOTKEY_CODE(WMI_EVENT_CAPSLOCK_STATE, 0, 0), {} },
+	{ KE_IGNORE, BI_HOTKEY_CODE(WMI_EVENT_CAPSLOCK_STATE, 1, 0), {} },
+
 	/* Mic-mute key */
 	{ KE_KEY,    BI_HOTKEY_CODE(WMI_EVENT_MIC_MUTE, 0, 0), { KEY_MICMUTE } },
 	{ KE_KEY,    BI_HOTKEY_CODE(WMI_EVENT_MIC_MUTE, 1, 0), { KEY_MICMUTE } },
@@ -920,9 +957,11 @@ static int bitland_notifier_callback(struct notifier_block *nb,
 
 	switch (action) {
 	case BITLAND_NOTIFY_KBD_BRIGHTNESS:
-		brightness = data;
-		led_classdev_notify_brightness_hw_changed(&data_ctx->kbd_led,
-							  *brightness);
+		if (!data_ctx->quirks->no_kbd_led) {
+			brightness = data;
+			led_classdev_notify_brightness_hw_changed(&data_ctx->kbd_led,
+								  *brightness);
+		}
 		break;
 	case BITLAND_NOTIFY_PLATFORM_PROFILE:
 		platform_profile_notify(data_ctx->pp_dev);
@@ -932,10 +971,11 @@ static int bitland_notifier_callback(struct notifier_block *nb,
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
 
@@ -1014,26 +1054,31 @@ static int bitland_mifs_wmi_probe(struct wmi_device *wdev, const void *context)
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
-	ret = devm_led_classdev_register_ext(&wdev->dev, &drv_data->kbd_led, &init_data);
-	if (ret)
-		return ret;
+	if (!drv_data->quirks->no_hwmon) {
+		drv_data->hwmon_dev =
+			devm_hwmon_device_register_with_info(&wdev->dev,
+							     "bitland_mifs",
+							     drv_data,
+							     &laptop_chip_info,
+							     NULL);
+		if (IS_ERR(drv_data->hwmon_dev))
+			return PTR_ERR(drv_data->hwmon_dev);
+	}
+
+	if (!drv_data->quirks->no_kbd_led) {
+		drv_data->kbd_led.max_brightness = 3;
+		drv_data->kbd_led.brightness_set_blocking = laptop_kbd_led_set;
+		drv_data->kbd_led.brightness_get = laptop_kbd_led_get;
+		drv_data->kbd_led.brightness = laptop_kbd_led_get(&drv_data->kbd_led);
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
@@ -1073,6 +1118,7 @@ static void bitland_mifs_wmi_report_key(struct wmi_device *wdev, u32 payload)
 static void bitland_mifs_wmi_notify(struct wmi_device *wdev,
 				    const struct wmi_buffer *buffer)
 {
+	struct bitland_mifs_wmi_data *data = dev_get_drvdata(&wdev->dev);
 	const struct bitland_mifs_event *event = buffer->data;
 	struct bitland_fan_notify_data fan_data;
 	u8 brightness;
@@ -1088,6 +1134,8 @@ static void bitland_mifs_wmi_notify(struct wmi_device *wdev,
 
 	switch (event->event_id) {
 	case WMI_EVENT_KBD_BRIGHTNESS:
+		if (data->quirks->no_kbd_led)
+			break;
 		brightness = event->value_low;
 		blocking_notifier_call_chain(&bitland_notifier_list,
 					     BITLAND_NOTIFY_KBD_BRIGHTNESS,
-- 
2.56.1



