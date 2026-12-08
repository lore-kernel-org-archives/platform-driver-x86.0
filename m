Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796770699;
	b=NWBi5evpCJ89hl1vh8MN75YmJFQ5Ethxry6PVdk/mjZxAiaEHNhkEE9cuP0vbRjOSo73
	 DHLB3mZhykcStKG/EeBnb6bncS2XlfuPGdwqainAn2nK8ShprfeJVJM+yu+Skc+sg2gz/
	 fb7daE1+JbAgvzEwl/Spl2PWlnndRTWJnMkP8qxtWeoGSNy0pV/ZJr9uNBlgO9YbSQ6vH
	 WMuMjklm40bgXAYgxwnTs8u8Tn0XhErIqdQ768KVMHicGdSG1EQrtErIPUKEn6ZWDbjF/
	 bjLI+ihAEdr4Pbew7JlUMdpIqeb2eQ4TKW7K07HdUR1ew0AW2gU7ruTDSemRjhjz0GQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796770699;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=g2HVwHipKdKsDPT8paFtIdmqU8/cyf29OyYnjs+vRzc=;
	b=s144FEG/M/3Zq9mdhH+MiShOQ1TwKZJFHlR1L1vnLacV9tBxHZd7lql0SNvaxL5PwCj8
	 rvtCmiHl2NoSTLdJQQAi0R1LaeRHnuEwac4Safxz16eaFIiMxwvkJMMPwwieqZgcE79cD
	 vpmgmxgnYPznbL54zO3DE4McrMt79lez4JDaJEc4hvPyW6yGeo3BPGkN0ck/wNQLBhSQE
	 x8+7ZFxATQFvGKIu1hyjQyS+S9vVXA3yaZst13q3d8rzZ7TD1O1oPfZbWaWEDA8ONZ7Wx
	 17Wko3AsY3YfMo2pZ53rCKybeOwnxVRGK7ijW8nYrhjx87BT0ERqbNYuQcv8RO7rjVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MevRkC+N;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F9AD606A32D
	for <platform-driver-x86@vger.kernel.org>; Tue,  8 Dec 2026 22:58:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F9AD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MevRkC+N
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso2132105e9.1
        for <platform-driver-x86@vger.kernel.org>; Tue, 08 Dec 2026 14:58:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796770698; x=1797375498; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=g2HVwHipKdKsDPT8paFtIdmqU8/cyf29OyYnjs+vRzc=;
        b=MevRkC+NiEnXmU2AendVCWYj39oTnjuuHk0VPCPdFlQR2dzK+rSqxDw2Hi1mDGOVLB
         D/ff5wrZUlF9h7pjNtMymsxMZcSsUh+Mb7xynbtGrb0O7qOdG5II1fl3/9Fa79CQZ16F
         AwfuOlBwXoUPcKHB6tBfNXsm0glfbSVya1PskVS5cxlqWuLxBBIlsV6VFVQb8xExSB6z
         9I/O3rAK00gUqHXWNMWG0BRjsXxHr3jHYEtvyXHWvYQHemzUtkujfQhpfRyhjaTwWtzC
         DyOYpf4x+BFKDd2pYpDBGwQVN856SubwHKzvJuP1Ume0+ChU6r3YODS8VbwvovbJDgBB
         iYTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796770698; x=1797375498;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g2HVwHipKdKsDPT8paFtIdmqU8/cyf29OyYnjs+vRzc=;
        b=rihUAKBpdFRkxI1imQ0eqUV4fBjHUeUsKwAm5HlPTAuEnbQZ6MIU2+TPhSf60YIRG1
         74zZwKDHwXqwqY79llSvr4Rp0XWd/7KgnhnxsswH7080hffusMKPgKeMxMSYm0QBL9HG
         xAf8wluKjsyXLC9wDHWkYjtRoLVwMNjio7t0cEZShkF9XXz7NkP9s534vEKy/GfUUf5V
         +1p3ti5M5kqN1lNgyJwsBpeSQe+uvL+ukdfzgcy8aQW1d4/E/vmj066siUTk6iThOhxn
         KihyiIKED1plXHB4g7dSsZM1NdIdmG+PUGOXxDt2ge6gNGhlgefMTsIOqpgtonSVbstT
         PJkA==
X-Gm-Message-State: APuU4Z+mGz8Jt6aOTeLmbEpQ1V/OUIodxpXkI+etCyLyAc6sNDBIp7vJ
	yDk4K5kgpLOZgLtfTdGwy8VvS3K4VxQRwy3FKlS0ETOzVVjiC4vsIAiI3Z4dwVAHsH6lxg==
X-Gm-Gg: AZFdTZfHf+lJZQL6FIzni5VTSgMQg7TUyhm8BEFngT0zAJgx5NAHbbsSJPPzcg3fPUN
	Fc7ASYKKsW31J6Ym4DZfOi+4TkRR9Jga3MQ5p2i6NRo3lvSJCYoO5zg0MI2aYmbWnnAYoxUMvGD
	X/WfCvTMaUOQESs4pUWb5F7cUEUXbPdzVd1NtpZKjvFyQbdiabPcZry0wuQNa/Rp8Plhf84va+D
	whV0dIoUswj2+8IpsfD6XM5O41jWDycYnI02hHnU12vG3V+S38CCLc1W++SRFmxyvt4SKP9O6Lg
	Nq2WcZ84HJFRsRa8+c1p/KpqdNvdz4NsQ+kMsOvRAYzUHerT0CIsKUq8WYkTXXntghCP7t5oUdF
	KzpVnIpiO/WBCJpJUw+XJFCO29hfPdPeUCkVmuGHjYoqTVdr/3F6EcCAWZcs0cMveNV38AcQYzw
	sPKNMLWRkDxv+UHDrYuA+afDvNYyHFp9vBNaCUCPiH7DtkO4ENn6SxoPS2GtsZuaOlrlHoITw2O
	PHKiRbVYMe+cQbF4uaWr0yONlHLsy5Ug/CIB+GZEPaRPXJOnXiSD+uepQG0u4+xgA2v9O396KKm
	c7gbczZOhN5v4dk+7zBbeV9C
X-Received: by 2002:a05:600c:348e:b0:4bb:694e:496c with SMTP id 5b1f17b1804b1-4bc0ed2ee58mr14494535e9.22.1796770697376;
        Tue, 08 Dec 2026 14:58:17 -0800 (PST)
Received: from archlinux ([84.17.43.237])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02df9eb39sm1762723f8f.36.2026.12.08.14.58.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 14:58:16 -0800 (PST)
From: Martiya Aryan Mehr <martiya.ar@gmail.com>
X-Google-Original-From: Martiya Aryan Mehr <Martiya.ar@gmail.com>
To: platform-driver-x86@vger.kernel.org
Cc: hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com,
	qby140326@gmail.com,
	ilya.gladyshev@linux.dev
Subject: [PATCH] platform/x86: bitland-mifs-wmi: add TM2309 charge limit support
Date: Wed,  9 Dec 2026 02:28:08 +0330
Message-ID: <20261208225808.32930-1-Martiya.ar@gmail.com>
X-Mailer: git-send-email 2.56.1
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

On Xiaomi Redmi Book Pro 16 2024 (TM2309), WMI function 0x1000 is
used by the firmware WMAA battery interface rather than RGB keyboard
mode. Subcommand 2 controls the fixed 80% charge limit: GET reports 1
when enabled, and SET writes 1 to enable it or 0 to disable it.

Expose the setting through the power-supply CHARGE_TYPES property,
using Standard and Long Life. Attach the extension to BAT0 through
the ACPI battery hook and advertise only those two charge types.
After a successful write, defer power_supply_changed() for two seconds
because the EC updates BAT0 after 0.6-1 seconds and an immediate
notification can hit the one-second ACPI _BST cache.

The same WMI function is used for RGB keyboard mode on other Bitland
machines. On TM2309 its keyboard-mode GET is unsupported, so only
expose kb_mode when GET succeeds. Do not register the keyboard LED
on this model because its brightness command is also unsupported.

Add an ACPI_BATTERY dependency for the battery hook API.

Link: https://lore.kernel.org/all/20261008-xiaomi-charge-limit-0x10-uselessfire@gmail.com/
Link: https://lore.kernel.org/all/20261008-bitland-kb-mode-v1-uselessfire@gmail.com/

Testing:
- Tested on TM2309 using the existing DKMS build with the same
  battery-extension implementation; Long Life was enabled through
  /sys/class/power_supply/BAT0/charge_types.
- The integrated in-tree patch has not been built or tested on
  hardware.

Signed-off-by: Martiya Aryan Mehr <Martiya.ar@gmail.com>
---
 drivers/platform/x86/Kconfig            |   1 +
 drivers/platform/x86/bitland-mifs-wmi.c | 332 ++++++++++++++++++++++--
 2 files changed, 312 insertions(+), 21 deletions(-)

diff --git a/drivers/platform/x86/Kconfig b/drivers/platform/x86/Kconfig
index 78e39ca..582082a 100644
--- a/drivers/platform/x86/Kconfig
+++ b/drivers/platform/x86/Kconfig
@@ -112,6 +112,7 @@ config GIGABYTE_WMI
 config BITLAND_MIFS_WMI
 	tristate "Bitland MIFS (MiInterface) WMI driver"
 	depends on ACPI_WMI
+	depends on ACPI_BATTERY
 	depends on HWMON
 	depends on INPUT
 	depends on LEDS_CLASS
diff --git a/drivers/platform/x86/bitland-mifs-wmi.c b/drivers/platform/x86/bitland-mifs-wmi.c
index e0f7911..b386161 100644
--- a/drivers/platform/x86/bitland-mifs-wmi.c
+++ b/drivers/platform/x86/bitland-mifs-wmi.c
@@ -18,6 +18,7 @@
 #include <linux/err.h>
 #include <linux/hwmon.h>
 #include <linux/init.h>
+#include <linux/jiffies.h>
 #include <linux/input-event-codes.h>
 #include <linux/input.h>
 #include <linux/input/sparse-keymap.h>
@@ -35,6 +36,9 @@
 #include <linux/unaligned.h>
 #include <linux/units.h>
 #include <linux/wmi.h>
+#include <linux/workqueue.h>
+
+#include <acpi/battery.h>
 
 #define BI_HOTKEY_CODE(id, low, high) \
 	(((u32)(high) << 24) | ((u32)(low) << 16) | ((u32)(id) << 8) | WMI_EVENT_TYPE_HOTKEY)
@@ -58,6 +62,7 @@ enum bitland_mifs_function {
 	WMI_FN_TP_LOCK			= 0x0C00,
 	WMI_FN_FAN_SPEEDS		= 0x0D00,
 	WMI_FN_RGB_KB_MODE		= 0x1000,
+	WMI_FN_XIAOMI_BATTERY		= 0x1000,
 	WMI_FN_RGB_KB_COLOR		= 0x1100,
 	WMI_FN_RGB_KB_BRIGHTNESS	= 0x1200,
 	WMI_FN_SYSTEM_AC_TYPE		= 0x1300,
@@ -100,6 +105,8 @@ struct bitland_mifs_quirks {
 
 	bool return_code_at_end;
 	bool skip_ac_type_check;
+	bool has_battery_charge_limit;
+	bool no_kbd_led;
 };
 
 static const struct bitland_profile_entry default_profile_entries[] = {
@@ -153,6 +160,8 @@ static const struct bitland_mifs_quirks tm2309_quirks = {
 	.profile_entries = tm2309_profile_entries,
 	.num_profile_entries = ARRAY_SIZE(tm2309_profile_entries),
 	.skip_ac_type_check = true,
+	.has_battery_charge_limit = true,
+	.no_kbd_led = true,
 };
 
 static const struct bitland_profile_entry tm2424_profile_entries[] = {
@@ -294,6 +303,10 @@ struct bitland_mifs_wmi_data {
 	struct wmi_device *wdev;
 	struct mutex lock;		/* Protects WMI calls */
 	struct mutex profile_lock;	/* Serializes profile changes */
+	struct mutex battery_lock;	/* Serializes battery operations */
+	struct acpi_battery_hook battery_hook;
+	struct delayed_work battery_changed_work;
+	struct power_supply *battery;
 	struct led_classdev kbd_led;
 	struct notifier_block notifier;
 	struct notifier_block ac_notifier;
@@ -361,6 +374,222 @@ fn_ok:
 	return 0;
 }
 
+/*
+ * On Xiaomi TM2309 WMI function 0x10 is the battery interface, not
+ * the RGB keyboard mode interface used by other Bitland systems.
+ */
+static int bitland_battery_charge_limit_get(struct bitland_mifs_wmi_data *data,
+					    bool *enabled)
+{
+	struct bitland_mifs_input input = {
+		.operation = cpu_to_le16(WMI_METHOD_GET),
+		.function = cpu_to_le16(WMI_FN_XIAOMI_BATTERY),
+	};
+	struct bitland_mifs_output_head_rc output;
+	u32 value;
+	int ret;
+
+	put_unaligned_le16(2, input.payload);
+
+	ret = bitland_mifs_wmi_call(data, &input, &output);
+	if (ret)
+		return ret;
+
+	value = get_unaligned_le32(&output.data[2]);
+	if (value > 1)
+		return -EPROTO;
+
+	*enabled = !!value;
+	return 0;
+}
+
+static int bitland_battery_charge_limit_set(struct bitland_mifs_wmi_data *data,
+					    bool enabled)
+{
+	struct bitland_mifs_input input = {
+		.operation = cpu_to_le16(WMI_METHOD_SET),
+		.function = cpu_to_le16(WMI_FN_XIAOMI_BATTERY),
+	};
+
+	put_unaligned_le16(2, input.payload);
+	put_unaligned_le32(enabled ? 1 : 0, &input.payload[2]);
+
+	/* TM2309's SET response contains only the return code. */
+	return bitland_mifs_wmi_call(data, &input, NULL);
+}
+
+static void bitland_battery_changed_work(struct work_struct *work)
+{
+	struct bitland_mifs_wmi_data *data =
+		container_of(to_delayed_work(work),
+			     struct bitland_mifs_wmi_data,
+			     battery_changed_work);
+	struct power_supply *battery;
+
+	mutex_lock(&data->battery_lock);
+	battery = data->battery;
+	mutex_unlock(&data->battery_lock);
+
+	if (battery)
+		power_supply_changed(battery);
+}
+
+static void bitland_battery_cancel_work(void *data)
+{
+	cancel_delayed_work_sync(data);
+}
+
+static int bitland_battery_ext_get_property(struct power_supply *psy,
+					    const struct power_supply_ext *ext,
+					    void *ext_data,
+					    enum power_supply_property psp,
+					    union power_supply_propval *val)
+{
+	struct bitland_mifs_wmi_data *data = ext_data;
+	bool enabled;
+	int ret;
+
+	if (psp != POWER_SUPPLY_PROP_CHARGE_TYPES)
+		return -EINVAL;
+
+	mutex_lock(&data->battery_lock);
+	ret = bitland_battery_charge_limit_get(data, &enabled);
+	mutex_unlock(&data->battery_lock);
+	if (ret)
+		return ret;
+
+	val->intval = enabled ? POWER_SUPPLY_CHARGE_TYPE_LONGLIFE
+			      : POWER_SUPPLY_CHARGE_TYPE_STANDARD;
+	return 0;
+}
+
+static int bitland_battery_ext_set_property(struct power_supply *psy,
+					    const struct power_supply_ext *ext,
+					    void *ext_data,
+					    enum power_supply_property psp,
+					    const union power_supply_propval *val)
+{
+	struct bitland_mifs_wmi_data *data = ext_data;
+	bool enable, enabled;
+	int ret;
+
+	if (psp != POWER_SUPPLY_PROP_CHARGE_TYPES)
+		return -EINVAL;
+
+	switch (val->intval) {
+	case POWER_SUPPLY_CHARGE_TYPE_STANDARD:
+		enable = false;
+		break;
+	case POWER_SUPPLY_CHARGE_TYPE_LONGLIFE:
+		enable = true;
+		break;
+	default:
+		return -EINVAL;
+	}
+
+	mutex_lock(&data->battery_lock);
+
+	ret = bitland_battery_charge_limit_get(data, &enabled);
+	if (ret)
+		goto out_unlock;
+
+	/* Avoid an unnecessary firmware write when the requested state is set. */
+	if (enabled == enable) {
+		ret = 0;
+		goto out_unlock;
+	}
+
+	ret = bitland_battery_charge_limit_set(data, enable);
+	if (!ret) {
+		/*
+		 * The EC updates BAT0 0.6-1 s after the WMI write. Delay
+		 * notification to avoid the one-second ACPI _BST cache.
+		 */
+		mod_delayed_work(system_percpu_wq, &data->battery_changed_work,
+				 msecs_to_jiffies(2000));
+	}
+
+out_unlock:
+	mutex_unlock(&data->battery_lock);
+	return ret;
+}
+
+static int bitland_battery_ext_property_is_writeable(struct power_supply *psy,
+						     const struct power_supply_ext *ext,
+						     void *ext_data,
+						     enum power_supply_property psp)
+{
+	return psp == POWER_SUPPLY_PROP_CHARGE_TYPES;
+}
+
+static const enum power_supply_property bitland_battery_properties[] = {
+	POWER_SUPPLY_PROP_CHARGE_TYPES,
+};
+
+static const struct power_supply_ext bitland_battery_extension = {
+	.name = DRV_NAME,
+	.properties = bitland_battery_properties,
+	.num_properties = ARRAY_SIZE(bitland_battery_properties),
+	.charge_types = BIT(POWER_SUPPLY_CHARGE_TYPE_STANDARD) |
+			BIT(POWER_SUPPLY_CHARGE_TYPE_LONGLIFE),
+	.get_property = bitland_battery_ext_get_property,
+	.set_property = bitland_battery_ext_set_property,
+	.property_is_writeable = bitland_battery_ext_property_is_writeable,
+};
+
+static int bitland_battery_add(struct power_supply *battery,
+			       struct acpi_battery_hook *hook)
+{
+	struct bitland_mifs_wmi_data *data =
+		container_of(hook, struct bitland_mifs_wmi_data, battery_hook);
+	int ret;
+
+	/* The WMI battery command is verified for BAT0 on TM2309 only. */
+	if (!battery->desc || !battery->desc->name ||
+	    strcmp(battery->desc->name, "BAT0"))
+		return 0;
+
+	mutex_lock(&data->battery_lock);
+	if (data->battery) {
+		ret = data->battery == battery ? 0 : -EBUSY;
+		goto out_unlock;
+	}
+
+	ret = power_supply_register_extension(battery,
+					      &bitland_battery_extension,
+					      &data->wdev->dev, data);
+	if (!ret)
+		data->battery = battery;
+
+out_unlock:
+	mutex_unlock(&data->battery_lock);
+	return ret;
+}
+
+static int bitland_battery_remove(struct power_supply *battery,
+				  struct acpi_battery_hook *hook)
+{
+	struct bitland_mifs_wmi_data *data =
+		container_of(hook, struct bitland_mifs_wmi_data, battery_hook);
+
+	mutex_lock(&data->battery_lock);
+	if (data->battery != battery) {
+		mutex_unlock(&data->battery_lock);
+		return 0;
+	}
+	mutex_unlock(&data->battery_lock);
+
+	power_supply_unregister_extension(battery, &bitland_battery_extension);
+	cancel_delayed_work_sync(&data->battery_changed_work);
+
+	mutex_lock(&data->battery_lock);
+	if (data->battery == battery)
+		data->battery = NULL;
+	mutex_unlock(&data->battery_lock);
+
+	return 0;
+}
+
 static int laptop_profile_get(struct device *dev,
 			      enum platform_profile_option *profile)
 {
@@ -769,26 +998,38 @@ static const char *const kb_mode_strings[] = {
 	"custom",	/* 3 */
 };
 
-static ssize_t kb_mode_show(struct device *dev, struct device_attribute *attr,
-			    char *buf)
+static int bitland_kb_mode_get(struct bitland_mifs_wmi_data *data, u8 *mode)
 {
-	struct bitland_mifs_wmi_data *data = dev_get_drvdata(dev);
 	struct bitland_mifs_input input = {
 		.operation = cpu_to_le16(WMI_METHOD_GET),
 		.function = cpu_to_le16(WMI_FN_RGB_KB_MODE),
 	};
 	struct bitland_mifs_output_head_rc res;
-	u8 mode_val;
 	int ret;
 
 	ret = bitland_mifs_wmi_call(data, &input, &res);
 	if (ret)
 		return ret;
 
-	mode_val = res.data[0];
-	if (mode_val >= ARRAY_SIZE(kb_mode_strings))
+	if (res.data[0] >= ARRAY_SIZE(kb_mode_strings))
 		return -EPROTO;
 
+	*mode = res.data[0];
+
+	return 0;
+}
+
+static ssize_t kb_mode_show(struct device *dev, struct device_attribute *attr,
+			    char *buf)
+{
+	struct bitland_mifs_wmi_data *data = dev_get_drvdata(dev);
+	u8 mode_val;
+	int ret;
+
+	ret = bitland_kb_mode_get(data, &mode_val);
+	if (ret)
+		return ret;
+
 	return sysfs_emit(buf, "%s\n", kb_mode_strings[mode_val]);
 }
 
@@ -849,12 +1090,20 @@ static const DEVICE_ATTR_WO(fan_boost);
 
 static const struct attribute *const laptop_attrs[] = {
 	&dev_attr_gpu_mode.attr,
-	&dev_attr_kb_mode.attr,
 	&dev_attr_fan_boost.attr,
 	NULL,
 };
 ATTRIBUTE_GROUPS(laptop);
 
+static const struct attribute *const kb_mode_attrs[] = {
+	&dev_attr_kb_mode.attr,
+	NULL,
+};
+
+static const struct attribute_group kb_mode_group = {
+	.attrs_const = kb_mode_attrs,
+};
+
 static const struct key_entry bitland_mifs_wmi_keymap[] = {
 	{ KE_KEY, BI_HOTKEY_CODE(WMI_EVENT_OPEN_APP, 1, 0), { KEY_PROG1 } },
 
@@ -920,9 +1169,11 @@ static int bitland_notifier_callback(struct notifier_block *nb,
 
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
@@ -953,6 +1204,7 @@ static int bitland_mifs_wmi_probe(struct wmi_device *wdev, const void *context)
 		.devname_mandatory = true,
 	};
 	const struct dmi_system_id *dmi_id;
+	u8 kb_mode;
 	int ret;
 
 	drv_data = devm_kzalloc_obj(&wdev->dev, *drv_data);
@@ -969,6 +1221,10 @@ static int bitland_mifs_wmi_probe(struct wmi_device *wdev, const void *context)
 	if (ret)
 		return ret;
 
+	ret = devm_mutex_init(&wdev->dev, &drv_data->battery_lock);
+	if (ret)
+		return ret;
+
 	dev_set_drvdata(&wdev->dev, drv_data);
 
 	drv_data->quirks = &default_quirks;
@@ -995,6 +1251,17 @@ static int bitland_mifs_wmi_probe(struct wmi_device *wdev, const void *context)
 		return input_register_device(drv_data->input_dev);
 	}
 
+	/* Probe keyboard mode and expose it only if GET succeeds. */
+	ret = bitland_kb_mode_get(drv_data, &kb_mode);
+	if (ret) {
+		dev_dbg(&wdev->dev,
+			"kb_mode not supported (%d), hiding it\n", ret);
+	} else {
+		ret = devm_device_add_group(&wdev->dev, &kb_mode_group);
+		if (ret)
+			return ret;
+	}
+
 	/* Register platform profile */
 	drv_data->pp_dev = devm_platform_profile_register(&wdev->dev, DRV_NAME, drv_data,
 							  &laptop_profile_ops);
@@ -1023,17 +1290,40 @@ static int bitland_mifs_wmi_probe(struct wmi_device *wdev, const void *context)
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
+	if (drv_data->quirks->has_battery_charge_limit) {
+		INIT_DELAYED_WORK(&drv_data->battery_changed_work,
+				  bitland_battery_changed_work);
+
+		ret = devm_add_action_or_reset(&wdev->dev,
+					       bitland_battery_cancel_work,
+					       &drv_data->battery_changed_work);
+		if (ret)
+			return ret;
+
+		drv_data->battery_hook.name = "Bitland MIFS Battery Extension";
+		drv_data->battery_hook.add_battery = bitland_battery_add;
+		drv_data->battery_hook.remove_battery = bitland_battery_remove;
+
+		ret = devm_battery_hook_register(&wdev->dev, &drv_data->battery_hook);
+		if (ret)
+			return ret;
+	}
+
+	if (!drv_data->quirks->no_kbd_led) {
+		/* Register keyboard LED */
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

base-commit: 651456dcd86b1c066076ab895490e8557e2dcf9e
-- 
2.56.1

