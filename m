Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914614;
	b=3e649JcTfrb3ti76GAswM3xOXKN5dvZ3YhowKbOxr7s6cuzRXgBqF6N1nbXNRUiPW6BS
	 UV2cKj1a05Y1JtgB5iKrVK/Xc1BI91p8BJdueB1MJ6UFM8FpprZMIo3D35yWHgVHA3FHh
	 0i+vEbnVqA86uKYtiOWehMJL+OsIV+LZS8K3ZhulguZAcwjjim7PlBW62ZhiMeJ6K8bNu
	 pHan+rn9nWjcnde8L2VdpcPZMf16HXWs2e+y2K70J+c0K7YD7Vqnv48F4syi+T9DPDZR7
	 n/XZcaxpaLin7O7co8N+l/xnjyf5GsHFdXTd2/46R/uyhxhByFoJddna1GxsO7EJMtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914614;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=9y3JBgDWa/LLXQlXr9ys0bEkt3Mr+mBrkmEuC8NVU70=;
	b=tkwRmveXxuWZhM7+Nhx6mmm3WSZ5eOS+6WrIaPk0Iq/GzOTeqA9BOr+3T94WKx2MAh++
	 pBE0HOadRlyL89TNyloEJI8JuhytOjcZ6RvUUtj9a/DSyBc4OT9YU4U/d0rfyJRqedxF+
	 QPlmlO2xgIfKVxNQVRjh94CIiB1wrYD7MSuhyhjr0YxqLDUAcnE2ClPchQog0aaSoKvFU
	 YmavIdMPApL5jdc1NZN84ViRmmnr932FJ7u0R2fsYrdI/B6CIvv1u6pR6FqwETqdbq6a1
	 W6HHLgyiQBuerMh2gD1Op7dGLXbCknSS163woa7yMjz6O8hfvn7z82NMKtEsGs+Gz5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AKlvwjyD;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFA9C606A327
	for <platform-driver-x86@vger.kernel.org>; Thu, 10 Dec 2026 14:56:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFA9C606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AKlvwjyD
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso749175f8f.1
        for <platform-driver-x86@vger.kernel.org>; Thu, 10 Dec 2026 06:56:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796914612; x=1797519412; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9y3JBgDWa/LLXQlXr9ys0bEkt3Mr+mBrkmEuC8NVU70=;
        b=AKlvwjyDLIO4gIUEq04MuxBSVhrTI1mmimM53CPXW8aFv/5TUrWufE5yjjKg2hmj7F
         AFK98cxJQUJaYj9mzUKtO79W5X01knp6shWJHAUWAeXpp/YIY9mZPxpcYupB7ys+EF5q
         33WqadGY90cpY5/krFKazaZrHIlL8/zBPf44qnNq7Zr3z44CF4O/kBoDGf92RWvk97ly
         BkkUG6+Ye16KJzGZgSLco1TWWv0eylJA0GTojGnClxvdKsKQUyoqEPGBfQTFq3eHyYQF
         n3vHqxtCCHuBob5Cvwi6vkNVMCyG/hKiNQUi4pPgaegEZ08du35KT5OJ4Aii1fq2EL33
         RTfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914612; x=1797519412;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9y3JBgDWa/LLXQlXr9ys0bEkt3Mr+mBrkmEuC8NVU70=;
        b=sESaSaYuOIkIjGetduiyKqWJb7Bt/JSd1Tq7acKIZY1j0nan9XkTkjJ+tqilfbBD0O
         wnddcz3uOu9ruls1vC+NcVsWXh3H2b3yzT4fXYylMN/ZGYZmAPOe84x3dmsG/dytPgsO
         bNwzlDzqcYr5lXoOqq1VxXBoMzEjhmrzx/ET09SZ2/ZNyBt6ak+/FqkBG0yZ/++VXEJ8
         nOVzDDVaUqg8yz2Zl9cFQbZByUlzeu1KE26ifNMn/ln4eVOC96UisXJ2eI6Zt8rqIMW1
         Blrz3l8a3PpU58Ebks+9WQHFqZGmoL1xvMQiGC0q1NvvvcU1KQlvbkk4mM1bns2Pk9Rs
         lq/Q==
X-Gm-Message-State: AB4q+uHqzY3/HyeqFTfgFU8bJen0n3rfxdovrs2IQtzM5A9erQfs5r8+
	OYwnG75nHtUJedbdkAkJQlIPG5ofYj7RrjwMU8eBmvJWOCjZ5pkC2lE3JG38xd2xC0Hb9wLU
X-Gm-Gg: AZFdTZfS7WAjvjwYNCOQGzgixuoalKsAgJY4jQ0s87ncfA/l1gGwZ7DquRig+Ml4yiK
	BJ3Li2y3Y1RD9nJQCtIelehJK9aYqHHxWT9qgSGEi92CSfiR6csqvs3VATHodsQrOAz/uUIYqGV
	OxtWnskhAY7USzd3UOmgbZdrmVEwzJUSCYJuALOzIRsAujFIXph3Xq70uxps/rwaon9GhoPgI1r
	oVbpiH4qlOrjcnFy7+993Vje+aw+ouMqUgnY1jqCVaCveLg3G0kkuTX8n13cj20n+IS1k3egYc+
	SSQCphvTW6klKkC+nJa1fBjePr5f/ztIiQQyU+TLtaJlq7RcfXE8Bq/FvS16NuspAoSP4eDuQm7
	4Hxvy8KU2OkyjlZ5UG20uQtEox4OFWUEEd+tdd4CeeFge8y3YyD7d98Cmvbjv+44QUPc1pTWIRL
	YAaRArT0/uD5NbaOI9xTDnJCQcVj8w+QAeD0bcK1l73MYp11lsC5nCD827+Aw9Z1JfnTM5BcRsa
	2WAQmrfFzNAABTz2Tg40EXNwdWLY93FUEkf8pJIQP0GXsZuHg+9bEZ1UvkMqIN4L3S9LefLUvT/
	Lyog6NwTiXzprN1LTuOeWCzbF2Obeg==
X-Received: by 2002:a05:6000:440c:b0:4ce:6b61:1405 with SMTP id ffacd0b85a97d-4e1b7328de2mr4277778f8f.1.1796914612050;
        Thu, 10 Dec 2026 06:56:52 -0800 (PST)
Received: from archlinux ([83.123.30.227])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a521b70sm14113975f8f.58.2026.12.10.06.56.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:56:51 -0800 (PST)
From: Martiya Aryan Mehr <martiya.ar@gmail.com>
X-Google-Original-From: Martiya Aryan Mehr <Martiya.ar@gmail.com>
To: platform-driver-x86@vger.kernel.org
Cc: hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com,
	qby140326@gmail.com,
	ilya.gladyshev@linux.dev,
	bozhenpeng93@gmail.com,
	Martiya Aryan Mehr <Martiya.ar@gmail.com>
Subject: [PATCH v2 2/2] platform/x86: bitland-mifs-wmi: add TM2309 charge limit support
Date: Thu, 10 Dec 2026 18:25:48 +0330
Message-ID: <20261210145548.28536-3-Martiya.ar@gmail.com>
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

On Xiaomi Redmi Book Pro 16 2024 (TM2309), WMI function 0x1000 is
used by the firmware WMAA battery interface rather than the RGB
keyboard-mode interface used by other Bitland systems. Subcommand 2
controls the fixed 80% charge limit: GET returns 1 when enabled, and
SET writes 1 to enable it or 0 to disable it.

Expose the setting through POWER_SUPPLY_PROP_CHARGE_TYPES on BAT0,
mapping the firmware state to POWER_SUPPLY_CHARGE_TYPE_STANDARD and
POWER_SUPPLY_CHARGE_TYPE_LONGLIFE. Register the power-supply extension
through the ACPI battery hook and advertise only those two charge
types.

The EC updates BAT0 0.6-1 seconds after a successful WMI write. Delay
power_supply_changed() by two seconds to avoid notifying consumers
while the ACPI _BST cache still contains the previous state.

The battery hook API requires ACPI_BATTERY, so add that dependency to
BITLAND_MIFS_WMI.

Testing:
Built the in-tree driver against platform-drivers-x86 for-next at
651456dcd86b and tested the charge-limit feature on Xiaomi Redmi
Book Pro 16 2024 (TM2309). Verified Standard and Long Life selection
through /sys/class/power_supply/BAT0/charge_types and confirmed
that Long Life enforces the 80% charge limit.

Signed-off-by: Martiya Aryan Mehr <Martiya.ar@gmail.com>
---
 drivers/platform/x86/Kconfig            |   1 +
 drivers/platform/x86/bitland-mifs-wmi.c | 247 +++++++++++++++++++++++-
 2 files changed, 247 insertions(+), 1 deletion(-)

diff --git a/drivers/platform/x86/Kconfig b/drivers/platform/x86/Kconfig
index 78e39cafe..720c1211e 100644
--- a/drivers/platform/x86/Kconfig
+++ b/drivers/platform/x86/Kconfig
@@ -111,6 +111,7 @@ config GIGABYTE_WMI
 
 config BITLAND_MIFS_WMI
 	tristate "Bitland MIFS (MiInterface) WMI driver"
+	depends on ACPI_BATTERY
 	depends on ACPI_WMI
 	depends on HWMON
 	depends on INPUT
diff --git a/drivers/platform/x86/bitland-mifs-wmi.c b/drivers/platform/x86/bitland-mifs-wmi.c
index f6ef193d7..27d39498c 100644
--- a/drivers/platform/x86/bitland-mifs-wmi.c
+++ b/drivers/platform/x86/bitland-mifs-wmi.c
@@ -7,6 +7,7 @@
 
 #define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
 
+#include <acpi/battery.h>
 #include <linux/acpi.h>
 #include <linux/array_size.h>
 #include <linux/bits.h>
@@ -34,6 +35,7 @@
 #include <linux/types.h>
 #include <linux/unaligned.h>
 #include <linux/units.h>
+#include <linux/workqueue.h>
 #include <linux/wmi.h>
 
 #define BI_HOTKEY_CODE(id, low, high) \
@@ -45,6 +47,11 @@
 #define BITLAND_MIFS_GUID	"B60BFB48-3E5B-49E4-A0E9-8CFFE1B3434B"
 #define BITLAND_EVENT_GUID	"46C93E13-EE9B-4262-8488-563BCA757FEF"
 
+#define BITLAND_BATTERY_CHARGE_LIMIT_SELECTOR 2
+#define BITLAND_BATTERY_CHARGE_LIMIT_ENABLED 1
+#define BITLAND_BATTERY_CHARGE_LIMIT_DISABLED 0
+#define BITLAND_BATTERY_CHANGED_DELAY_MS 2000
+
 enum bitland_mifs_operation {
 	WMI_METHOD_GET	= 0xFA00,
 	WMI_METHOD_SET	= 0xFB00,
@@ -58,6 +65,8 @@ enum bitland_mifs_function {
 	WMI_FN_TP_LOCK			= 0x0C00,
 	WMI_FN_FAN_SPEEDS		= 0x0D00,
 	WMI_FN_RGB_KB_MODE		= 0x1000,
+	/* Function 0x1000 is battery control on TM2309, not keyboard mode. */
+	WMI_FN_XIAOMI_BATTERY		= 0x1000,
 	WMI_FN_RGB_KB_COLOR		= 0x1100,
 	WMI_FN_RGB_KB_BRIGHTNESS	= 0x1200,
 	WMI_FN_SYSTEM_AC_TYPE		= 0x1300,
@@ -99,6 +108,7 @@ enum bitland_mifs_feature {
 	BITLAND_FEATURE_KBD_MODE		= BIT(1),
 	BITLAND_FEATURE_KBD_LED		= BIT(2),
 	BITLAND_FEATURE_FAN_BOOST		= BIT(3),
+	BITLAND_FEATURE_BATTERY_CHARGE_LIMIT	= BIT(4),
 };
 
 #define BITLAND_DEFAULT_FEATURES (BITLAND_FEATURE_GPU_MODE | \
@@ -168,7 +178,8 @@ static const struct bitland_profile_entry tm2309_profile_entries[] = {
 static const struct bitland_mifs_quirks tm2309_quirks = {
 	.supported_features = (BITLAND_DEFAULT_FEATURES &
 			       ~(BITLAND_FEATURE_KBD_MODE |
-				 BITLAND_FEATURE_KBD_LED)),
+				 BITLAND_FEATURE_KBD_LED)) |
+			      BITLAND_FEATURE_BATTERY_CHARGE_LIMIT,
 	.profile_entries = tm2309_profile_entries,
 	.num_profile_entries = ARRAY_SIZE(tm2309_profile_entries),
 	.skip_ac_type_check = true,
@@ -314,6 +325,10 @@ struct bitland_mifs_wmi_data {
 	struct wmi_device *wdev;
 	struct mutex lock;		/* Protects WMI calls */
 	struct mutex profile_lock;	/* Serializes profile changes */
+	struct mutex battery_lock;	/* Protects battery state */
+	struct acpi_battery_hook battery_hook;
+	struct delayed_work battery_changed_work;
+	struct power_supply *battery;
 	struct led_classdev kbd_led;
 	struct notifier_block notifier;
 	struct notifier_block ac_notifier;
@@ -556,6 +571,210 @@ static int platform_profile_probe(void *drvdata, unsigned long *choices)
 	return 0;
 }
 
+static int bitland_battery_get_charge_limit(struct bitland_mifs_wmi_data *data,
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
+	put_unaligned_le16(BITLAND_BATTERY_CHARGE_LIMIT_SELECTOR, input.payload);
+
+	ret = bitland_mifs_wmi_call(data, &input, &output);
+	if (ret)
+		return ret;
+
+	value = get_unaligned_le32(&output.data[2]);
+	if (value > BITLAND_BATTERY_CHARGE_LIMIT_ENABLED)
+		return -EPROTO;
+
+	*enabled = value == BITLAND_BATTERY_CHARGE_LIMIT_ENABLED;
+	return 0;
+}
+
+static int bitland_battery_set_charge_limit(struct bitland_mifs_wmi_data *data,
+					    bool enabled)
+{
+	struct bitland_mifs_input input = {
+		.operation = cpu_to_le16(WMI_METHOD_SET),
+		.function = cpu_to_le16(WMI_FN_XIAOMI_BATTERY),
+	};
+
+	put_unaligned_le16(BITLAND_BATTERY_CHARGE_LIMIT_SELECTOR, input.payload);
+	put_unaligned_le32(enabled ? BITLAND_BATTERY_CHARGE_LIMIT_ENABLED :
+				   BITLAND_BATTERY_CHARGE_LIMIT_DISABLED,
+			   &input.payload[2]);
+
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
+	scoped_guard(mutex, &data->battery_lock) {
+		battery = data->battery;
+	}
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
+	guard(mutex)(&data->battery_lock);
+
+	ret = bitland_battery_get_charge_limit(data, &enabled);
+	if (ret)
+		return ret;
+
+	val->intval = enabled ? POWER_SUPPLY_CHARGE_TYPE_LONGLIFE :
+				POWER_SUPPLY_CHARGE_TYPE_STANDARD;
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
+	guard(mutex)(&data->battery_lock);
+
+	ret = bitland_battery_get_charge_limit(data, &enabled);
+	if (ret)
+		return ret;
+
+	if (enabled == enable)
+		return 0;
+
+	ret = bitland_battery_set_charge_limit(data, enable);
+	if (!ret)
+		mod_delayed_work(system_percpu_wq,
+				 &data->battery_changed_work,
+				 msecs_to_jiffies(BITLAND_BATTERY_CHANGED_DELAY_MS));
+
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
+	.name = "bitland-mifs-battery",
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
+	if (!battery->desc || !battery->desc->name ||
+	    strcmp(battery->desc->name, "BAT0"))
+		return 0;
+
+	scoped_guard(mutex, &data->battery_lock) {
+		if (data->battery)
+			return data->battery == battery ? 0 : -EBUSY;
+
+		data->battery = battery;
+	}
+
+	ret = power_supply_register_extension(battery,
+					      &bitland_battery_extension,
+					      &data->wdev->dev, data);
+	if (ret) {
+		scoped_guard(mutex, &data->battery_lock) {
+			if (data->battery == battery)
+				data->battery = NULL;
+		}
+	}
+
+	return ret;
+}
+
+static int bitland_battery_remove(struct power_supply *battery,
+				  struct acpi_battery_hook *hook)
+{
+	struct bitland_mifs_wmi_data *data =
+		container_of(hook, struct bitland_mifs_wmi_data, battery_hook);
+
+	scoped_guard(mutex, &data->battery_lock) {
+		if (data->battery != battery)
+			return 0;
+	}
+
+	power_supply_unregister_extension(battery, &bitland_battery_extension);
+	cancel_delayed_work_sync(&data->battery_changed_work);
+
+	scoped_guard(mutex, &data->battery_lock) {
+		if (data->battery == battery)
+			data->battery = NULL;
+	}
+
+	return 0;
+}
+
 static int bitland_mifs_wmi_suspend(struct device *dev)
 {
 	struct bitland_mifs_wmi_data *data = dev_get_drvdata(dev);
@@ -1023,6 +1242,10 @@ static int bitland_mifs_wmi_probe(struct wmi_device *wdev, const void *context)
 	if (ret)
 		return ret;
 
+	ret = devm_mutex_init(&wdev->dev, &drv_data->battery_lock);
+	if (ret)
+		return ret;
+
 	dev_set_drvdata(&wdev->dev, drv_data);
 
 	drv_data->quirks = &default_quirks;
@@ -1053,6 +1276,28 @@ static int bitland_mifs_wmi_probe(struct wmi_device *wdev, const void *context)
 	if (ret)
 		return ret;
 
+	/* Register battery charge limit support if available */
+	if (drv_data->quirks->supported_features &
+	    BITLAND_FEATURE_BATTERY_CHARGE_LIMIT) {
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
+		ret = devm_battery_hook_register(&wdev->dev,
+						 &drv_data->battery_hook);
+		if (ret)
+			return ret;
+	}
+
 	/* Register platform profile */
 	drv_data->pp_dev = devm_platform_profile_register(&wdev->dev, DRV_NAME, drv_data,
 							  &laptop_profile_ops);
-- 
2.56.1

