Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798459748;
	b=qvfTFlhxPqrHMWYpDS52Qo3UBcmgItEeifitBOnrjU9kDnTPVKSZGXUfF41NH7p3SvuA
	 KGf4tK/1Xhv/YNsQDEOv57HtQJ5velTFFbrmIDe4VHoEsKRNqUoBdC4UapqCyJ7HP9f0+
	 0HpsHYWSodnyVRTXMfR2dLVe3GWbe0vUOOOHNiGpbiw8MfdDMMWKie08WfLlsEhrKAD+R
	 i39BlgC9F0K/2GzqXBQ0jfnEV3oxJcNjUud0vCKCtXsqUm7u9n+4u83a4mPzl2MJe8GXK
	 +7WBGtL1Cutah4b1sttkP4ksuc5lSLbymdMKJ+NxyI4zg8gI796etKAZg/IPCT65vrg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798459748;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=IiJdG85sJ3mqsws39MDiJuEw+QI4XBDGy8PRVWvAdgw=;
	b=MElMIXkxY7fWl5n/peS041Etx4cTLgV6cu0VpGBl9JHBOcEj6dWGUQfAzbbLi2ifaugE
	 FBw5MGOxaXM3Rv4X83qJQbL/r6waFSjONr+XXedqMHcw9n2zAwa+k9bqyIZXMjnCfjBmz
	 zhFtqrV2zeiw4vPzeRxT9YtatFmn4G+BicIZxJi5JnkusmDXrOeDTAqJRZzMNdwxmrY3z
	 HMf8q8myyrYF0SIdzQnfqUYJONXEpDklDy5ayLDXkNtOmAoeR0cllcaLzpdqiTosAZmjF
	 RG9HVUpc3KZN5O3phQTDAOyLRZ/oZCU97z+BrwUCgjOECWewZ/fMpPJei5utNj40XwQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IlprjZWK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ECE3606A682
	for <platform-driver-x86@vger.kernel.org>; Mon, 28 Dec 2026 12:09:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IlprjZWK
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798459748;
	b=q1U5ZXGx2o5u+UYQvubKUNKxQcW15cN3/kanCPEhrzS6VmkqzbuOyRu2eoupJB+I3wuR
	 d9q6yE7+UnBcnuofEuc1mP0Sq/+er5nBD+95sx7I4CDHLiMgH2UOojPjYycj3Ao5Ng8Q3
	 HfjCaT1VzSgHLYIcWDW9AJP4J8kezFAk8YH6efendQ0eIfmQR0nyRoy0NnqIsY78U1aHK
	 YJmaA+L2AOwR9QfBzoN++y97OXK4930U6eDWHiG7G15QUCaFJAK/t7F81HCmAjj3uSLYn
	 zOTrDrsZvkASq5Gg3YJhJKriQtU0av4kR4JeADUL7fwH4I7uE7v+xe9i8CjlkqAC6ZQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798459748;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=IiJdG85sJ3mqsws39MDiJuEw+QI4XBDGy8PRVWvAdgw=;
	b=WkREatksFU0LkS3v1JdDKm4bsFSp8MBLrlqKG9FhN5XyKKGLAj4yjiO5Y2nN3g6qfxkm
	 vFjvaj8qWDtiZEWHlIadN5m0UELs8bTgItpQ9EhwL6/pl/9I6ctEQexwW5eWyxyzpUVor
	 15+Ih8ZLM6DuT+6UXoexvQ6wrWnT/4chtjxunibucdq2b7UXqmf0u1G4d/RCv1trq2iJr
	 XZyn9d0eUZ1JqOkHskWeJGGPsbawGH/H5UJ1k0USuW709BdFKF+cPzaRrjwIx+hcw6bhQ
	 hYP78TPl7H1VlVv37JBmuJUv8JKzuabofBTf1pz364hnmpduEPbn1LZNWj9QWFaAu2w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B57A61F000DA;
	Mon, 28 Dec 2026 12:09:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798459748;
	bh=IiJdG85sJ3mqsws39MDiJuEw+QI4XBDGy8PRVWvAdgw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=IlprjZWKZcO7V3YS6h9tMSX+DtHWv0cKZYDU1Qg8Ai0hiL3SVqLKFPGvr/O/IC++Z
	 b/VQLfk5dDo3WzInc9ZmJUviDmJev0B1wPof5aHIov6IkoJAeOxeN6AYRVMwINe4KO
	 cQBtV+m7yznKK17KWBbC1+GbTZfIh1G/so/YvzfSZxiKcezruiJB2HMRaZ7vmZ7ITG
	 RgNVL9Jpi2DRhtX4gxXuMOTKMLOaNMDmKQLQCp2nEwV5xn5iNsdwptQnvkThIck9eq
	 37jrtTVkHHvTcOUmdccg9rKfLb7fZ9ze8BgDJms1vfL4CQAdSTLL8zd4uf+iap7HDH
	 NqgSdUpxIwNFg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4218F58347;
	Mon, 28 Dec 2026 12:09:07 +0000 (UTC)
From: Qianyou Wu via B4 Relay <devnull+qianywu.gmail.com@kernel.org>
Date: Mon, 28 Dec 2026 20:09:05 +0800
Subject: [PATCH v3 1/3] platform/x86: bitland-mifs-wmi: Describe optional
 features with bitflags
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261228-b4-bitland-mifs-tm2424-v3-1-84f407de38f5@gmail.com>
References: <20261228-b4-bitland-mifs-tm2424-v3-0-84f407de38f5@gmail.com>
In-Reply-To: <20261228-b4-bitland-mifs-tm2424-v3-0-84f407de38f5@gmail.com>
To: Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 platform-driver-x86@vger.kernel.org
Cc: Mingyou Chen <qby140326@gmail.com>, Chris <chris@miget.com>, 
 Qianyou Wu <qianywu@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798459745; l=9300;
 i=qianywu@gmail.com; s=20261217; h=from:subject:message-id;
 bh=lccfDQ0RAJHWCENjjj1qQBa36CoeekRXDTlrjAwrAiA=;
 b=6eq1TZ+AMw8D8l2fgcoxRH0A65mH+k+d/Ezk4RaxD6IQk4R+JfA2GKaluAO8VPUZUHiNZEzDI
 BYX56lXbGeTDEec6IfAcsyeya17CNFQIJQyRscPSCgYAL4Pp62y7WTy
X-Developer-Key: i=qianywu@gmail.com; a=ed25519;
 pk=Nthg+JDZMJ66YGVlWLzIr5xCrxmmrALxLFo1e+2MFcg=
X-Endpoint-Received: by B4 Relay for qianywu@gmail.com/20261217 with
 auth_id=1905
X-Original-From: Qianyou Wu <qianywu@gmail.com>
Reply-To: qianywu@gmail.com
Content-Transfer-Encoding: 7bit

From: Qianyou Wu <qianywu@gmail.com>

On Xiaomi Book Pro 14 2026 (TM2424), several WMI functions (GPU mode
0x0900, fan speeds 0x0D00, keyboard backlight 0x1200, max fan 0x1400,
and CPU temperature 0x1600) are not implemented and return 0xE000
(-EOPNOTSUPP), while 0x1000 is used for battery/power control rather
than RGB keyboard mode. Additionally, sysfs control attributes are
currently exposed on the BITLAND_WMI_EVENT device where no control
methods exist.

Add a supported_features bitmask to struct bitland_mifs_quirks, keeping
all existing features enabled by default on other models while leaving
them disabled on tm2424_quirks:
- Hide unsupported control sysfs attributes via .is_visible_const (and
  hide them on the event WMI device where pp_dev is unset).
- Skip registering non-functional hwmon and kbd_backlight LED devices,
  and guard notifier callbacks accordingly.
- Let WMI_EVENT_KBD_BRIGHTNESS fall through to the keymap when
  BITLAND_FEATURE_KBD_LED is unset, and mark CapsLock state events as
  KE_IGNORE.

Signed-off-by: Qianyou Wu <qianywu@gmail.com>
---
 drivers/platform/x86/bitland-mifs-wmi.c | 115 ++++++++++++++++++++++++--------
 1 file changed, 87 insertions(+), 28 deletions(-)

diff --git a/drivers/platform/x86/bitland-mifs-wmi.c b/drivers/platform/x86/bitland-mifs-wmi.c
index e0f7911fa..f6b7d793e 100644
--- a/drivers/platform/x86/bitland-mifs-wmi.c
+++ b/drivers/platform/x86/bitland-mifs-wmi.c
@@ -94,9 +94,22 @@ struct bitland_profile_entry {
 	bool battery;	/* Set in place of the AC entry while on battery */
 };
 
+#define BITLAND_FEATURE_GPU_MODE	BIT(0)
+#define BITLAND_FEATURE_RGB_MODE	BIT(1)
+#define BITLAND_FEATURE_FAN_BOOST	BIT(2)
+#define BITLAND_FEATURE_HWMON		BIT(3)
+#define BITLAND_FEATURE_KBD_LED		BIT(4)
+
+#define BITLAND_DEFAULT_FEATURES (BITLAND_FEATURE_GPU_MODE | \
+				  BITLAND_FEATURE_RGB_MODE | \
+				  BITLAND_FEATURE_FAN_BOOST | \
+				  BITLAND_FEATURE_HWMON | \
+				  BITLAND_FEATURE_KBD_LED)
+
 struct bitland_mifs_quirks {
 	const struct bitland_profile_entry *profile_entries;
 	size_t num_profile_entries;
+	u32 supported_features;
 
 	bool return_code_at_end;
 	bool skip_ac_type_check;
@@ -112,6 +125,7 @@ static const struct bitland_profile_entry default_profile_entries[] = {
 static const struct bitland_mifs_quirks default_quirks = {
 	.profile_entries = default_profile_entries,
 	.num_profile_entries = ARRAY_SIZE(default_profile_entries),
+	.supported_features = BITLAND_DEFAULT_FEATURES,
 };
 
 static const struct bitland_profile_entry tm2107_profile_entries[] = {
@@ -123,6 +137,7 @@ static const struct bitland_profile_entry tm2107_profile_entries[] = {
 static const struct bitland_mifs_quirks tm2107_quirks = {
 	.profile_entries = tm2107_profile_entries,
 	.num_profile_entries = ARRAY_SIZE(tm2107_profile_entries),
+	.supported_features = BITLAND_DEFAULT_FEATURES,
 	.return_code_at_end = true,
 	.skip_ac_type_check = true,
 };
@@ -136,6 +151,7 @@ static const struct bitland_profile_entry tm2135_profile_entries[] = {
 static const struct bitland_mifs_quirks tm2135_quirks = {
 	.profile_entries = tm2135_profile_entries,
 	.num_profile_entries = ARRAY_SIZE(tm2135_profile_entries),
+	.supported_features = BITLAND_DEFAULT_FEATURES,
 	.skip_ac_type_check = true,
 };
 
@@ -152,6 +168,7 @@ static const struct bitland_profile_entry tm2309_profile_entries[] = {
 static const struct bitland_mifs_quirks tm2309_quirks = {
 	.profile_entries = tm2309_profile_entries,
 	.num_profile_entries = ARRAY_SIZE(tm2309_profile_entries),
+	.supported_features = BITLAND_DEFAULT_FEATURES,
 	.skip_ac_type_check = true,
 };
 
@@ -847,13 +864,41 @@ static const DEVICE_ATTR_RW(gpu_mode);
 static const DEVICE_ATTR_RW(kb_mode);
 static const DEVICE_ATTR_WO(fan_boost);
 
+static umode_t laptop_attr_is_visible(struct kobject *kobj,
+				      const struct attribute *attr, int idx)
+{
+	struct bitland_mifs_wmi_data *data = dev_get_drvdata(kobj_to_dev(kobj));
+	u32 features;
+
+	if (!data->pp_dev)
+		return 0;
+
+	features = data->quirks->supported_features;
+	if (attr == &dev_attr_gpu_mode.attr &&
+	    !(features & BITLAND_FEATURE_GPU_MODE))
+		return 0;
+	if (attr == &dev_attr_kb_mode.attr &&
+	    !(features & BITLAND_FEATURE_RGB_MODE))
+		return 0;
+	if (attr == &dev_attr_fan_boost.attr &&
+	    !(features & BITLAND_FEATURE_FAN_BOOST))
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
@@ -879,6 +924,9 @@ static const struct key_entry bitland_mifs_wmi_keymap[] = {
 	{ KE_KEY, BI_HOTKEY_CODE(WMI_EVENT_SWITCHVIDEOMODE, 0, 0), { KEY_SWITCHVIDEOMODE } },
 	{ KE_KEY, BI_HOTKEY_CODE(WMI_EVENT_REFRESH_RATE, 0, 0), { KEY_REFRESH_RATE_TOGGLE } },
 
+	{ KE_IGNORE, BI_HOTKEY_CODE(WMI_EVENT_CAPSLOCK_STATE, 0, 0), {} },
+	{ KE_IGNORE, BI_HOTKEY_CODE(WMI_EVENT_CAPSLOCK_STATE, 1, 0), {} },
+
 	/* Mic-mute key */
 	{ KE_KEY,    BI_HOTKEY_CODE(WMI_EVENT_MIC_MUTE, 0, 0), { KEY_MICMUTE } },
 	{ KE_KEY,    BI_HOTKEY_CODE(WMI_EVENT_MIC_MUTE, 1, 0), { KEY_MICMUTE } },
@@ -920,9 +968,11 @@ static int bitland_notifier_callback(struct notifier_block *nb,
 
 	switch (action) {
 	case BITLAND_NOTIFY_KBD_BRIGHTNESS:
-		brightness = data;
-		led_classdev_notify_brightness_hw_changed(&data_ctx->kbd_led,
-							  *brightness);
+		if (data_ctx->quirks->supported_features & BITLAND_FEATURE_KBD_LED) {
+			brightness = data;
+			led_classdev_notify_brightness_hw_changed(&data_ctx->kbd_led,
+								  *brightness);
+		}
 		break;
 	case BITLAND_NOTIFY_PLATFORM_PROFILE:
 		platform_profile_notify(data_ctx->pp_dev);
@@ -932,10 +982,11 @@ static int bitland_notifier_callback(struct notifier_block *nb,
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
 
@@ -1014,26 +1065,31 @@ static int bitland_mifs_wmi_probe(struct wmi_device *wdev, const void *context)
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
+	if (drv_data->quirks->supported_features & BITLAND_FEATURE_HWMON) {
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
+	if (drv_data->quirks->supported_features & BITLAND_FEATURE_KBD_LED) {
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
@@ -1073,6 +1129,7 @@ static void bitland_mifs_wmi_report_key(struct wmi_device *wdev, u32 payload)
 static void bitland_mifs_wmi_notify(struct wmi_device *wdev,
 				    const struct wmi_buffer *buffer)
 {
+	struct bitland_mifs_wmi_data *data = dev_get_drvdata(&wdev->dev);
 	const struct bitland_mifs_event *event = buffer->data;
 	struct bitland_fan_notify_data fan_data;
 	u8 brightness;
@@ -1088,6 +1145,8 @@ static void bitland_mifs_wmi_notify(struct wmi_device *wdev,
 
 	switch (event->event_id) {
 	case WMI_EVENT_KBD_BRIGHTNESS:
+		if (!(data->quirks->supported_features & BITLAND_FEATURE_KBD_LED))
+			break;
 		brightness = event->value_low;
 		blocking_notifier_call_chain(&bitland_notifier_list,
 					     BITLAND_NOTIFY_KBD_BRIGHTNESS,

-- 
2.98.0


