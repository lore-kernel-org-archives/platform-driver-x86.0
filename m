Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797729537;
	b=Ee+wJ792OWSrR9tbC0IE7PcQCzN2kIuJSGLomxKFhQz80+r1xHbP5iWixNvGob5UEOV9
	 WuQBqss9uT8QaPwFFArPe9zCEsHt+FswHbi1eZ+dp0stM9KXNT2F0ZJ+IUleO2JQj6sXX
	 LpF4Ch7spkGMiMXQhNERgDNIpJmtKYZS4aeu4YIY+8ix2MeAs5QrtbMj9oqWPL9hbdsXw
	 82CaG4usOXzrvVvQFsetLTPPhtpSzxcXF3vke6ZVrn27OqGKT7SmHLpZ92k6B3cos7juS
	 /CrdSfm5Gau6S7x17Q2DbidD5y5cr4ZkiP0rbCYNpZsvXTPAIIWcPOulQsAGrztnN3w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797729537;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:
	 In-Reply-To:References:Content-Type:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=XkPCps7FohULWjBOikSJJoo8EvPbBFaUrd6R91VjvcU=;
	b=tpXIB1el1daFNQJxDH0WgT/Echl0lBZZiN1bJ/+ZhFLntTO4y4kZ5JJvRfA26VWXw/hq
	 ChOMBrDlB2W+AAE73n7zUcfWf6LHJ2Td4ZVwalPTV6abyfQzytPHd2/JMRU1jQVQHqk+v
	 N84F939C2UQYG5Os2ol7NQtAV738i4gJGFrn6PDuKWQzGWs8EquQkxxfF/6DWL259GJLD
	 GgnA7bK7GD4wEyBAyoHwpfRAQ9b73HN43dzVm7cBnj7ptCo5yLAlR4XcanRFp5XVRiMTm
	 /dg3J/CnEeAnWLgn/uYYRQvD3UW4m9oPF4sq2ZoqjdDY1OS3JD8sWMWxzeyuAJhSlMA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TruPZJEa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AE61606A339
	for <platform-driver-x86@vger.kernel.org>; Sun, 20 Dec 2026 01:18:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TruPZJEa
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797729537;
	b=PNw8uyPxz+n8i6fOzioW5rTf58gaKhEFWZ2LuR3dFpL/HhyzXusRhfufSaHPsX1pmc8n
	 pNS0qE1jBCkhiKdkE5UftGTsvFiXlzoEGeu0/51FHqNjUJolp6MHUi8j83/PG6e2S61V0
	 B12/IPotHFjNRq4LrwF/E67AyKXofw/yibedBcDZZmDGM0BAXYUfFnhffx8FSpxjjGOko
	 Q62588fRNFx59LSv1Ojerxi9UHd88pibU3WmOFEv9Ucgtk4PFCbDHkuAYjjWPyV1YTD6V
	 KQaLapp7iHuQC5ZfOhuGE6B0XFyxptBG91YQjLv5IJ0p2lfBAK1unpLFVruGLl/QdTg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797729537;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:
	 In-Reply-To:References:Content-Type:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=XkPCps7FohULWjBOikSJJoo8EvPbBFaUrd6R91VjvcU=;
	b=PP5ZwNcMuPTsDtDL9lZhnPG0eAohzmzl9gnoohiLQetY7xfc6egl6bHF9tfOZdgPyMhZ
	 rwDhvPmo55UTn1IV6g/QXo39u0nCA/2U/XMyuN4Zq++domfhqFjDY7XFFWIjnx2xLLwlU
	 FAVmwJacLbJTnq46b0QETknQNngE3Jry+cOUJ6O5bkdm5rGOd7B3AmriARfKNIPa875i9
	 R8zVE6iBsiE9Nkgyeyr90ZduAKP73NZwYEOZdwco+D6vNwcjdfE10GMlGI5q2eF2L07uV
	 IuEw0nsPl8WCpLp9ekCqGRKrvFyhnK+cLL6W2r++1rpn57TfO3DSwrGpFrrH5CHfzQA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 598E21F000DC;
	Sun, 20 Dec 2026 01:18:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797729537;
	bh=XkPCps7FohULWjBOikSJJoo8EvPbBFaUrd6R91VjvcU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:Reply-To;
	b=TruPZJEaeTtL2GOry8XU5JLnnIQ9ybD7ZmVIqwvWYivNnyr3ozN0LEsy5uyC4aSpM
	 QfEOYZC0gq+uVtNQ5aKinY86dlCZiKhr91lV0JFObbaCix8zGgFsduUkrI2ZpwM58U
	 l/TRBpPY0L67XE6WoWWa68gNwneq62yXctiV+N2dzIxDJRO0orP04doeJLVVdGF8ql
	 e+JJfacJue4iBCOb0ybrJbHpBemudSjWRubgfvn5tenmb4e0YMeu2Pg+W8S59DmSgk
	 Cn6ETKhWvDy14JCPm7zzWx3rw4ysNtmBJB7Lv8A+dK7y7r7xaY3391UHIcYrlRDf1X
	 6W3aVH26itBYA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E47CC55A90;
	Sun, 20 Dec 2026 01:18:55 +0000 (UTC)
From: Qianyou Wu via B4 Relay <devnull+qianywu.gmail.com@kernel.org>
To: Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 platform-driver-x86@vger.kernel.org
Cc: Mingyou Chen <qby140326@gmail.com>, Chris <chris@miget.com>, 
 Qianyou Wu <qianywu@gmail.com>
Subject: [PATCH v2 3/3] platform/x86: bitland-mifs-wmi: Support mic-mute
 LED on MIFS v2
Date: Sun, 20 Dec 2026 09:18:54 +0800
Message-Id: <20261220-bitland-mifs-v2-v2-3-1797729526@gmail.com>
In-Reply-To: <20261220-bitland-mifs-v2-v2-0-1797729526@gmail.com>
References: <20261220-bitland-mifs-v2-v2-0-1797729526@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797729534; l=7801;
 i=qianywu@gmail.com; s=20261217; h=from:subject:message-id;
 bh=c0ROn6E4tF+gKMesbHAcsrTPLG9mpDDn9nkQ96eCycs=;
 b=aXXYoGnxzPhoT5lHB1DMpRBpD+a7ugVS6vCPdOkEWckAADn5/T0ZqZfhzbWjQHxXGVC4Wx4OE
 jP5keOuHEjzAK7Be1ou9LQS2gD18SYBvKPJnEXRPTEX3Gao79M2Iyoe
X-Developer-Key: i=qianywu@gmail.com; a=ed25519;
 pk=Nthg+JDZMJ66YGVlWLzIr5xCrxmmrALxLFo1e+2MFcg=
X-Endpoint-Received: by B4 Relay for qianywu@gmail.com/20261217 with
 auth_id=1905
X-Original-From: Qianyou Wu <qianywu@gmail.com>
Reply-To: qianywu@gmail.com
Content-Transfer-Encoding: 7bit

From: Qianyou Wu <qianywu@gmail.com>

MIFS v2 firmware on Xiaomi Book Pro 14 2026 (TM2424) controls the
microphone mute indicator LED through WMI function 0x0A00, sub-command
0x05. Setting the LED via WMAA executes a 150 ms sleep followed by a
synthetic WMI event (0x21 / KEY_MICMUTE).

Register the standard "platform::micmute" LED with default_trigger set
to "audio-micmute" when has_micmute_led is enabled on tm2424_quirks, and
suppress the synthetic 0x21 echo emitted immediately after LED updates so
the trigger cannot oscillate with userspace mute toggles. Use a 64-bit
monotonic ktime deadline gated on has_micmute_led, armed under data->lock
and cleared on WMI error, avoiding 32-bit jiffies wraparound or
mutex-wait skew.

Signed-off-by: Qianyou Wu <qianywu@gmail.com>
---
 drivers/platform/x86/bitland-mifs-wmi.c | 119 +++++++++++++++++++++++-
 1 file changed, 115 insertions(+), 4 deletions(-)

diff --git a/drivers/platform/x86/bitland-mifs-wmi.c b/drivers/platform/x86/bitland-mifs-wmi.c
index c35db31..8002b6e 100644
--- a/drivers/platform/x86/bitland-mifs-wmi.c
+++ b/drivers/platform/x86/bitland-mifs-wmi.c
@@ -9,6 +9,7 @@
 
 #include <linux/acpi.h>
 #include <linux/array_size.h>
+#include <linux/atomic.h>
 #include <linux/bits.h>
 #include <linux/container_of.h>
 #include <linux/delay.h>
@@ -22,8 +23,10 @@
 #include <linux/input-event-codes.h>
 #include <linux/input.h>
 #include <linux/input/sparse-keymap.h>
+#include <linux/ktime.h>
 #include <linux/kernel.h>
 #include <linux/leds.h>
+#include <linux/lockdep.h>
 #include <linux/math.h>
 #include <linux/minmax.h>
 #include <linux/module.h>
@@ -72,6 +75,10 @@ enum bitland_mifs_function {
 	WMI_FN_CPU_POWER		= 0x1700,
 };
 
+enum bitland_mifs_kbd_subcmd {
+	WMI_KBD_MIC_MUTE_LED	= 0x05,
+};
+
 enum bitland_mifs_battery_subcmd {
 	WMI_BAT_CHARGE_LIMIT	= 0x02,
 };
@@ -115,6 +122,7 @@ struct bitland_mifs_quirks {
 	bool no_kb_mode;
 	bool no_fan_boost;
 	bool has_charge_limit;
+	bool has_micmute_led;
 };
 
 static const struct bitland_profile_entry default_profile_entries[] = {
@@ -188,6 +196,7 @@ static const struct bitland_mifs_quirks tm2424_quirks = {
 	.no_kb_mode = true,
 	.no_fan_boost = true,
 	.has_charge_limit = true,
+	.has_micmute_led = true,
 };
 
 static const struct dmi_system_id bitland_mifs_dmi_table[] = {
@@ -311,12 +320,16 @@ struct bitland_fan_notify_data {
 	u16 speed;
 };
 
+/* Suppresses synthetic WMI 0x21 echo emitted after WMAA sets mic-mute LED */
+static atomic64_t bitland_micmute_ignore_until = ATOMIC64_INIT(0);
+
 struct bitland_mifs_wmi_data {
 	struct wmi_device *wdev;
 	struct mutex lock;		/* Protects WMI calls */
 	struct mutex profile_lock;	/* Serializes profile changes */
 	struct mutex battery_lock;	/* Serializes charge threshold updates */
 	struct led_classdev kbd_led;
+	struct led_classdev micmute_led;
 	struct acpi_battery_hook battery_hook;
 	struct notifier_block notifier;
 	struct notifier_block ac_notifier;
@@ -328,9 +341,9 @@ struct bitland_mifs_wmi_data {
 	bool profile_saved;
 };
 
-static int bitland_mifs_wmi_call(struct bitland_mifs_wmi_data *data,
-				 const struct bitland_mifs_input *input,
-				 struct bitland_mifs_output_head_rc *output)
+static int bitland_mifs_wmi_call_locked(struct bitland_mifs_wmi_data *data,
+					const struct bitland_mifs_input *input,
+					struct bitland_mifs_output_head_rc *output)
 {
 	struct wmi_buffer in_buf = { .length = sizeof(*input), .data = (void *)input };
 	struct wmi_buffer out_buf = { 0 };
@@ -339,7 +352,7 @@ static int bitland_mifs_wmi_call(struct bitland_mifs_wmi_data *data,
 	__le16 function;
 	int ret;
 
-	guard(mutex)(&data->lock);
+	lockdep_assert_held(&data->lock);
 
 	ret = wmidev_invoke_method(data->wdev, 0, 1, &in_buf, &out_buf,
 				   sizeof(union bitland_mifs_output_buf));
@@ -384,6 +397,15 @@ fn_ok:
 	return 0;
 }
 
+static int bitland_mifs_wmi_call(struct bitland_mifs_wmi_data *data,
+				 const struct bitland_mifs_input *input,
+				 struct bitland_mifs_output_head_rc *output)
+{
+	guard(mutex)(&data->lock);
+
+	return bitland_mifs_wmi_call_locked(data, input, output);
+}
+
 static int laptop_profile_get(struct device *dev,
 			      enum platform_profile_option *profile)
 {
@@ -1019,6 +1041,70 @@ static int bitland_battery_remove(struct power_supply *battery,
 	return 0;
 }
 
+static int laptop_micmute_led_get_raw(struct bitland_mifs_wmi_data *data, bool *on)
+{
+	struct bitland_mifs_input input = {
+		.operation = cpu_to_le16(WMI_METHOD_GET),
+		.function = cpu_to_le16(WMI_FN_KBD_TYPE),
+	};
+	struct bitland_mifs_output_head_rc res;
+	int ret;
+
+	put_unaligned_le16(WMI_KBD_MIC_MUTE_LED, &input.payload[0]);
+	ret = bitland_mifs_wmi_call(data, &input, &res);
+	if (ret)
+		return ret;
+
+	*on = !!get_unaligned_le32(&res.data[2]);
+	return 0;
+}
+
+static enum led_brightness laptop_micmute_led_get(struct led_classdev *led_cdev)
+{
+	struct bitland_mifs_wmi_data *data =
+		container_of(led_cdev, struct bitland_mifs_wmi_data, micmute_led);
+	bool on = false;
+	int ret;
+
+	ret = laptop_micmute_led_get_raw(data, &on);
+	if (ret)
+		return ret;
+
+	return on ? LED_ON : LED_OFF;
+}
+
+static int laptop_micmute_led_set(struct led_classdev *led_cdev,
+				  enum led_brightness value)
+{
+	struct bitland_mifs_wmi_data *data =
+		container_of(led_cdev, struct bitland_mifs_wmi_data, micmute_led);
+	struct bitland_mifs_input input = {
+		.operation = cpu_to_le16(WMI_METHOD_SET),
+		.function = cpu_to_le16(WMI_FN_KBD_TYPE),
+	};
+	bool target = !!value;
+	bool cur;
+	int ret;
+
+	if (!laptop_micmute_led_get_raw(data, &cur) && cur == target)
+		return 0;
+
+	put_unaligned_le16(WMI_KBD_MIC_MUTE_LED, &input.payload[0]);
+	put_unaligned_le32(target ? 1 : 0, &input.payload[2]);
+
+	guard(mutex)(&data->lock);
+
+	/* Suppress synthetic QV20(1, 0x21) generated after WMAA Sleep(150ms) */
+	atomic64_set(&bitland_micmute_ignore_until,
+		     ktime_get_ns() + 500 * NSEC_PER_MSEC);
+
+	ret = bitland_mifs_wmi_call_locked(data, &input, NULL);
+	if (ret)
+		atomic64_set(&bitland_micmute_ignore_until, 0);
+
+	return ret;
+}
+
 static umode_t laptop_attr_is_visible(struct kobject *kobj,
 				      const struct attribute *attr, int idx)
 {
@@ -1246,6 +1332,22 @@ static int bitland_mifs_wmi_probe(struct wmi_device *wdev, const void *context)
 			return ret;
 	}
 
+	if (drv_data->quirks->has_micmute_led) {
+		bool cur_micmute = false;
+
+		drv_data->micmute_led.name = "platform::micmute";
+		drv_data->micmute_led.max_brightness = LED_ON;
+		drv_data->micmute_led.default_trigger = "audio-micmute";
+		drv_data->micmute_led.brightness_set_blocking = laptop_micmute_led_set;
+		drv_data->micmute_led.brightness_get = laptop_micmute_led_get;
+		drv_data->micmute_led.flags = LED_CORE_SUSPENDRESUME;
+		if (!laptop_micmute_led_get_raw(drv_data, &cur_micmute))
+			drv_data->micmute_led.brightness = cur_micmute ? LED_ON : LED_OFF;
+		ret = devm_led_classdev_register(&wdev->dev, &drv_data->micmute_led);
+		if (ret)
+			return ret;
+	}
+
 	if (drv_data->quirks->has_charge_limit) {
 		drv_data->battery_hook.name = "Bitland MIFS Battery Hook";
 		drv_data->battery_hook.add_battery = bitland_battery_add;
@@ -1317,6 +1419,15 @@ static void bitland_mifs_wmi_notify(struct wmi_device *wdev,
 					     &brightness);
 		return;
 
+	case WMI_EVENT_MIC_MUTE:
+		if (data->quirks->has_micmute_led) {
+			u64 until = atomic64_read(&bitland_micmute_ignore_until);
+
+			if (until && ktime_get_ns() < until)
+				return;
+		}
+		break;
+
 	case WMI_EVENT_PERFORMANCE_PLAN:
 	case WMI_EVENT_PERFORMANCE_PLAN_ALT:
 		blocking_notifier_call_chain(&bitland_notifier_list,
-- 
2.56.1



