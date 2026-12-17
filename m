Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797493516;
	b=00RrGedQ5EK7Z1IHEbDkHtGCvZAuJ558s1TQt+TMKhKFc13w2xxAeNNhjldJmmrQNYri
	 CT/dkW3X1M8z9Bax9Tny3Cw317WJrAFgam1B3KkTPXH71agb2lcgk6xGt6yGFbWM8p0Hg
	 V9tDkuULx8nG9b2bRWXgoCDOGwMeGR99GkBlC+Oap0fRH5tecw/LclPvuBXRTtnHkZc5b
	 IaSSJHtexXUJW5HzouAe5I5unhTuRpJvca7PISlpKihaOBgvNE4tJYte8U9GHGQdZCu1l
	 y8eh8725JY+7WhpJrib3pf86AeM+dfX0BRBL8M6O8ZjkZtpYtHT0G4LvoBIeHN0ydYg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797493516;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:
	 In-Reply-To:References:Content-Type:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=tCmvFqoD99VLltY9XtPIYd9wxabgL2V9m3WcrAY4Skg=;
	b=Jk0gwxMUUB3OTWN4PdZTDw1Mtq9CJbvidU9l5qJdtoXMktmKkULnch0H3+UFLpiu9k9a
	 j55li6bgqAlc6+GJXkIdJbeveoH8P82e7WMFu0Bzwf6tSaSXw8iPGJQwqE0W0BOBKgI//
	 0ZPP29vSPY/wXDXnK3Egt6yV42gIjpSq6aauOA1rQa1QWGBHfRRMiPl0TipAmohiZagwd
	 LNTOa8K20Y0cR+e5ySYLQxAyzXdTEkW95BlyPSnCOjr4s3RWea9JXJu3uJf2bXE/8xbw8
	 GToOU5oMI/TGa723KuR2XlKsLtVvTETciv9f7oyEZ/M4GpOAxMgODclbyXQAO3GWNWA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HG+5YoKd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F605606A331
	for <platform-driver-x86@vger.kernel.org>; Thu, 17 Dec 2026 07:45:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HG+5YoKd
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797493516;
	b=KySiRCZmRKAssHqkMYgjfEps3iieqtMB4pM7M/2v++OFDP7yXO9cngoPZFTJLaz/vghg
	 1NsePsy2O2qLmYbbxJJh8xOEHN4lBZZuwzFuSagUt0QDioaL/rwrr8jr1j9pEwMS8CyJW
	 pqT3veOHL1m4MRmNsIEYn0sXr8SlU6ApxQL0I4m46iNFi8JI1LcnKIRoCXQuN4MtSm5+4
	 aqSLQLBiZ8iAWm8REcR+RzZnnsuzJc4rS5zNo4WGGZJxlg8rH/fH4boy+jyn/g6iMcVc2
	 v2PkblDIJ+0h7TlCFWBTmOnfnER1Kg4RIp6Bcp9I8MeyFNYKr1hwjPOhBom+mY/h3EQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797493516;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:
	 In-Reply-To:References:Content-Type:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=tCmvFqoD99VLltY9XtPIYd9wxabgL2V9m3WcrAY4Skg=;
	b=11Ck/hBS6021gGtoWxE5gDWY9betKcednw5GwsWp3iWRW8ZtqMz4NxfuvvY+fdlfzoIB
	 1y8kJ6KKKDXZtyDPDT44Pj6Hu6+GYWIrHIkfPurZXYCpuuJP1KPKRrdtZl/Xe/bcdlO6M
	 NFVNokTAoiVnVqcX2bS9RPR3P6QIjdnX5D/cgjSk5mQroLyyj5bqxr9X24pjsd2JNF1nm
	 8lnWLaPQ+zS6IBsC0SYqUgxiB7idKVqdr3fWFlukD1QFQHB9rUT8w/LdQuGB6q2bNnOBz
	 dMInDLuKzPp664pdw65zAESQlKzhzd9lJLizJf18tWaWufrVPFmWZm1HGdQR+LTlaEQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3BBC51F01569;
	Thu, 17 Dec 2026 07:45:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797493516;
	bh=tCmvFqoD99VLltY9XtPIYd9wxabgL2V9m3WcrAY4Skg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:Reply-To;
	b=HG+5YoKd0eqGhugt7D9Dba6mZxAgmuxSlDOxCX9KgBI31n3n4zHuD7RRWtzuQXz8M
	 HnwmZ6us95Zr/eFTNkAg88c0WsfPkV79+gmMyaxuOtGMmoZTItpurg0s/ANSn6z3Od
	 sx/RjkjD38l8c1TtJHoqfD0o2DD1b7MOMVzflW4yMh9GKFatxSe3vr35PAXZtMTeNY
	 S8QdTff37PAMnz+64rbv4lWTHLMvR17o2h0rur5p8LoI4FDFq8dOn8sjNm3MhLdmod
	 9/qYVGQnQ4CmBiB8ru8FstBEbvxRAOUIN27/l9ZDd15Pnl7XzZdxPu+FaIPuaO7Dc/
	 hW2DM0BP0vXxw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BD41554AF5;
	Thu, 17 Dec 2026 07:45:14 +0000 (UTC)
From: Qianyou Wu via B4 Relay <devnull+qianywu.gmail.com@kernel.org>
To: Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 platform-driver-x86@vger.kernel.org
Cc: Mingyou Chen <qby140326@gmail.com>, Chris <chris@miget.com>, 
 Qianyou Wu <qianywu@gmail.com>
Subject: [PATCH RESEND 2/3] platform/x86: bitland-mifs-wmi: Support battery
 charge end threshold
Date: Thu, 17 Dec 2026 15:45:09 +0800
Message-Id: <20261217-bitland-mifs-v2-resend-2-1797493497@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797493513; l=8621;
 i=qianywu@gmail.com; s=20261217; h=from:subject:message-id;
 bh=Cr2eg38mTUKm14R89UADUSRvvgRR4KKVUCFoMKb5ZAs=;
 b=NUsVnBLe3PNXQjsyDuHSL9fK1QiwJ8HMZ0F32BSIBq7l6tlfItCS7WICAqUj6+glkH0k0K1ES
 jDn79Bn5GT4Cnl4PvDEVFQszhT/01Skwi6oDP95mW33ar+D5DCjqP1M
X-Developer-Key: i=qianywu@gmail.com; a=ed25519;
 pk=Nthg+JDZMJ66YGVlWLzIr5xCrxmmrALxLFo1e+2MFcg=
X-Endpoint-Received: by B4 Relay for qianywu@gmail.com/20261217 with
 auth_id=1905
X-Original-From: Qianyou Wu <qianywu@gmail.com>
Reply-To: qianywu@gmail.com
Content-Transfer-Encoding: 7bit

From: Qianyou Wu <qianywu@gmail.com>

MIFS v2 firmware on Xiaomi Book Pro 14 2026 (TM2424) exposes battery
charging limits through WMI function 0x1000, sub-command 0x02,
supporting discrete end thresholds of 40%, 50%, 60%, 70%, 80%, 90%,
and 100%.

Hook into the ACPI battery via devm_battery_hook_register() and
power_supply_register_extension() to expose the standard sysfs
charge_control_end_threshold property when has_charge_limit is enabled
in model quirks, and enable it on tm2424_quirks. Add depends on
ACPI_BATTERY to Kconfig.

Signed-off-by: Qianyou Wu <qianywu@gmail.com>
---
 drivers/platform/x86/Kconfig            |   1 +
 drivers/platform/x86/bitland-mifs-wmi.c | 166 ++++++++++++++++++++++++
 2 files changed, 167 insertions(+)

diff --git a/drivers/platform/x86/Kconfig b/drivers/platform/x86/Kconfig
index 78e39ca..720c121 100644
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
index dc0a79e..78509fd 100644
--- a/drivers/platform/x86/bitland-mifs-wmi.c
+++ b/drivers/platform/x86/bitland-mifs-wmi.c
@@ -11,6 +11,7 @@
 #include <linux/array_size.h>
 #include <linux/bits.h>
 #include <linux/container_of.h>
+#include <linux/delay.h>
 #include <linux/dev_printk.h>
 #include <linux/dmi.h>
 #include <linux/device.h>
@@ -35,6 +36,7 @@
 #include <linux/unaligned.h>
 #include <linux/units.h>
 #include <linux/wmi.h>
+#include <acpi/battery.h>
 
 #define BI_HOTKEY_CODE(id, low, high) \
 	(((u32)(high) << 24) | ((u32)(low) << 16) | ((u32)(id) << 8) | WMI_EVENT_TYPE_HOTKEY)
@@ -58,6 +60,7 @@ enum bitland_mifs_function {
 	WMI_FN_TP_LOCK			= 0x0C00,
 	WMI_FN_FAN_SPEEDS		= 0x0D00,
 	WMI_FN_RGB_KB_MODE		= 0x1000,
+	WMI_FN_BATTERY			= 0x1000,
 	WMI_FN_RGB_KB_COLOR		= 0x1100,
 	WMI_FN_RGB_KB_BRIGHTNESS	= 0x1200,
 	WMI_FN_SYSTEM_AC_TYPE		= 0x1300,
@@ -67,6 +70,10 @@ enum bitland_mifs_function {
 	WMI_FN_CPU_POWER		= 0x1700,
 };
 
+enum bitland_mifs_battery_subcmd {
+	WMI_BAT_CHARGE_LIMIT	= 0x02,
+};
+
 enum bitland_mifs_return_code {
 	WMI_RETURN_CODE_SUCCESS			= 0x8000,
 	WMI_RETURN_CODE_UNKNOWN_FUNCTION	= 0xE000,
@@ -105,6 +112,7 @@ struct bitland_mifs_quirks {
 	bool no_gpu_mode;
 	bool no_kb_mode;
 	bool no_fan_boost;
+	bool has_charge_limit;
 };
 
 static const struct bitland_profile_entry default_profile_entries[] = {
@@ -177,6 +185,7 @@ static const struct bitland_mifs_quirks tm2424_quirks = {
 	.no_gpu_mode = true,
 	.no_kb_mode = true,
 	.no_fan_boost = true,
+	.has_charge_limit = true,
 };
 
 static const struct dmi_system_id bitland_mifs_dmi_table[] = {
@@ -304,7 +313,9 @@ struct bitland_mifs_wmi_data {
 	struct wmi_device *wdev;
 	struct mutex lock;		/* Protects WMI calls */
 	struct mutex profile_lock;	/* Serializes profile changes */
+	struct mutex battery_lock;	/* Serializes charge threshold updates */
 	struct led_classdev kbd_led;
+	struct acpi_battery_hook battery_hook;
 	struct notifier_block notifier;
 	struct notifier_block ac_notifier;
 	struct input_dev *input_dev;
@@ -857,6 +868,148 @@ static const DEVICE_ATTR_RW(gpu_mode);
 static const DEVICE_ATTR_RW(kb_mode);
 static const DEVICE_ATTR_WO(fan_boost);
 
+struct bitland_charge_limit_entry {
+	u8 wmi_val;
+	u8 percent;
+};
+
+static const struct bitland_charge_limit_entry bitland_charge_limit_map[] = {
+	{ 0x00, 100 },
+	{ 0x04, 90 },
+	{ 0x01, 80 },
+	{ 0x05, 70 },
+	{ 0x06, 60 },
+	{ 0x07, 50 },
+	{ 0x08, 40 },
+};
+
+static int bitland_charge_limit_get(struct bitland_mifs_wmi_data *data, int *pct)
+{
+	struct bitland_mifs_input input = {
+		.operation = cpu_to_le16(WMI_METHOD_GET),
+		.function = cpu_to_le16(WMI_FN_BATTERY),
+	};
+	struct bitland_mifs_output_head_rc res;
+	u32 code;
+	size_t i;
+	int ret;
+
+	put_unaligned_le16(WMI_BAT_CHARGE_LIMIT, &input.payload[0]);
+	ret = bitland_mifs_wmi_call(data, &input, &res);
+	if (ret)
+		return ret;
+
+	code = get_unaligned_le32(&res.data[2]);
+	for (i = 0; i < ARRAY_SIZE(bitland_charge_limit_map); i++) {
+		if (bitland_charge_limit_map[i].wmi_val == code) {
+			*pct = bitland_charge_limit_map[i].percent;
+			return 0;
+		}
+	}
+
+	return -EPROTO;
+}
+
+static int bitland_charge_limit_set(struct bitland_mifs_wmi_data *data, int pct)
+{
+	struct bitland_mifs_input input = {
+		.operation = cpu_to_le16(WMI_METHOD_SET),
+		.function = cpu_to_le16(WMI_FN_BATTERY),
+	};
+	int code = -EINVAL;
+	size_t i;
+	int ret;
+
+	for (i = 0; i < ARRAY_SIZE(bitland_charge_limit_map); i++) {
+		if (bitland_charge_limit_map[i].percent == pct) {
+			code = bitland_charge_limit_map[i].wmi_val;
+			break;
+		}
+	}
+	if (code < 0)
+		return -EINVAL;
+
+	guard(mutex)(&data->battery_lock);
+
+	put_unaligned_le16(WMI_BAT_CHARGE_LIMIT, &input.payload[0]);
+
+	/* Reset to 100% (0x00) first so Q_EC.LONL latches when switching thresholds */
+	put_unaligned_le32(0, &input.payload[2]);
+	ret = bitland_mifs_wmi_call(data, &input, NULL);
+	if (ret || code == 0)
+		return ret;
+
+	msleep(80);
+	put_unaligned_le32(code, &input.payload[2]);
+	return bitland_mifs_wmi_call(data, &input, NULL);
+}
+
+static int bitland_psy_ext_get_prop(struct power_supply *psy,
+				    const struct power_supply_ext *ext,
+				    void *drv_data,
+				    enum power_supply_property psp,
+				    union power_supply_propval *val)
+{
+	struct bitland_mifs_wmi_data *data = drv_data;
+
+	if (psp != POWER_SUPPLY_PROP_CHARGE_CONTROL_END_THRESHOLD)
+		return -EINVAL;
+
+	return bitland_charge_limit_get(data, &val->intval);
+}
+
+static int bitland_psy_ext_set_prop(struct power_supply *psy,
+				    const struct power_supply_ext *ext,
+				    void *drv_data,
+				    enum power_supply_property psp,
+				    const union power_supply_propval *val)
+{
+	struct bitland_mifs_wmi_data *data = drv_data;
+
+	if (psp != POWER_SUPPLY_PROP_CHARGE_CONTROL_END_THRESHOLD)
+		return -EINVAL;
+
+	return bitland_charge_limit_set(data, val->intval);
+}
+
+static int bitland_psy_prop_is_writeable(struct power_supply *psy,
+					 const struct power_supply_ext *ext,
+					 void *drv_data,
+					 enum power_supply_property psp)
+{
+	return psp == POWER_SUPPLY_PROP_CHARGE_CONTROL_END_THRESHOLD;
+}
+
+static const enum power_supply_property bitland_psy_ext_props[] = {
+	POWER_SUPPLY_PROP_CHARGE_CONTROL_END_THRESHOLD,
+};
+
+static const struct power_supply_ext bitland_battery_ext = {
+	.name			= DRV_NAME,
+	.properties		= bitland_psy_ext_props,
+	.num_properties		= ARRAY_SIZE(bitland_psy_ext_props),
+	.get_property		= bitland_psy_ext_get_prop,
+	.set_property		= bitland_psy_ext_set_prop,
+	.property_is_writeable	= bitland_psy_prop_is_writeable,
+};
+
+static int bitland_battery_add(struct power_supply *battery,
+			       struct acpi_battery_hook *hook)
+{
+	struct bitland_mifs_wmi_data *data =
+		container_of(hook, struct bitland_mifs_wmi_data, battery_hook);
+
+	return power_supply_register_extension(battery, &bitland_battery_ext,
+					       &data->wdev->dev, data);
+}
+
+static int bitland_battery_remove(struct power_supply *battery,
+				  struct acpi_battery_hook *hook)
+{
+	power_supply_unregister_extension(battery, &bitland_battery_ext);
+	return 0;
+}
+
 static umode_t laptop_attr_is_visible(struct kobject *kobj,
 				      const struct attribute *attr, int idx)
 {
@@ -1009,6 +1162,10 @@ static int bitland_mifs_wmi_probe(struct wmi_device *wdev, const void *context)
 	if (ret)
 		return ret;
 
+	ret = devm_mutex_init(&wdev->dev, &drv_data->battery_lock);
+	if (ret)
+		return ret;
+
 	dev_set_drvdata(&wdev->dev, drv_data);
 
 	drv_data->quirks = &default_quirks;
@@ -1080,6 +1237,15 @@ static int bitland_mifs_wmi_probe(struct wmi_device *wdev, const void *context)
 			return ret;
 	}
 
+	if (drv_data->quirks->has_charge_limit) {
+		drv_data->battery_hook.name = "Bitland MIFS Battery Hook";
+		drv_data->battery_hook.add_battery = bitland_battery_add;
+		drv_data->battery_hook.remove_battery = bitland_battery_remove;
+		ret = devm_battery_hook_register(&wdev->dev, &drv_data->battery_hook);
+		if (ret)
+			return ret;
+	}
+
 	drv_data->notifier.notifier_call = bitland_notifier_callback;
 	return devm_blocking_notifier_chain_register(&wdev->dev,
 						     &bitland_notifier_list,
-- 
2.56.1



