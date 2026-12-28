Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798459749;
	b=HceY+lDw+Iob+KiHQPcPRj5QnQ+66UyAuE/Wf9DTD0WAne39i4Ix/raLhf2jf3+aAlx/
	 SzmBHjdJ8IaFqjO5kzqPUz3h+tCPdCsUqZ5Bm0aNFUwuZnqc3htKstyVK9pAsfjBi5vRH
	 +w66dxmN4uzjLRo/T6Ln37hYQC5rbPzHYmgQwC2EjG3+Mu+RJvs7MuSs4uhN8ruD7CT9u
	 C2VodYrOQ8SvMdf0Ziaf7sFANlneqKPHcyzHsnVln6oxzHHW0NVr7Ozmlk+CjkU33ELzd
	 3mwgCxUjrPxr3GsHjrRSubofMWRo/waOr4FCEPOLPyqitOb9HU0BA/yVSOvE89OSdRw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798459749;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=IwgIJ2UbvSlW4GP5yG+bmCITkHHAVEJAfk5ZIVdr0nU=;
	b=19elpl5taEUsKVgrMBnyps27/meMYA5sQFj2iDOq2b8EjooQnAh9RgSwZNJfrcDSyKQl
	 LQBLuPPSIGEzVPYvRhI2z4sngppZRYyD9t9YkycB7DSZTg3QTlcrxWpdznc9XKLpAr4/7
	 ZAEEbVz1COMnrn6vOU21SOD86cJM/Kw1fHzoM/0cFN8g3m3UTUuHcaWl2mVh7Vzo49pAW
	 10/V4VcQyk91GSgtqNKLd8N8qBfjrKTUO9Ltg8ma+3XfKMyl2tFFYGy2GX6gv4wizcNcg
	 06qHZbR5pTeZdvCLFvq8aCdBpcZfvjeFEu2IS9ncaonE84l/XZMvpHzh7OpgNUQYdvQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="cxei/5mr";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF41C606A682
	for <platform-driver-x86@vger.kernel.org>; Mon, 28 Dec 2026 12:09:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cxei/5mr
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798459749;
	b=PxtsQxHonLYMuCqccDY/OJ/rBA8PUyXOc7TJMDZuTxGffDRhSe31p3D+grpvLTkxh9sy
	 +TB0gcRVWuciM74wV9oZDasJ5c5Xm7B02Oh6TebWZvhhZtPlW1A3nZloswBkfPU9qeCse
	 5CxySGqzhamfCgWKVDjdg+RO2y5yGnWL48IcKwDMo3flN5Ps1BFPCK4ddwdamDMmuXY8e
	 lpB8Z2YCouregzue6IN011D1EFmdcWS7LqPsBTZg/sBxnTpy4W77lVh7Dx6MGOCgJYsbF
	 Ky/aWnqKfi3TyQuY9ny1Jd8HTiaV3RiCeIN4nU8BazuyIfFSOea3JYTw8aNPRphodtQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798459749;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=IwgIJ2UbvSlW4GP5yG+bmCITkHHAVEJAfk5ZIVdr0nU=;
	b=x/r27hIeZK/Fu9+mpvb06CPyEKnHrFyziO91RXm0dKEQPgGCc2mA+4oDwWnbH53XVPno
	 /Lzserjb23xPdTc9uwEtFgRxg+bVOw68D8Tj0JOSiX7Totvb7zqdQ46NyCRssj0W/2tZi
	 kyn3yfBAOh5YPhJ64QNFNFlHeVwX5jNjZ/2u3zIebuqaAaVyboT8iucHKZjxHzwkfa2xk
	 TSd44r+d4zLljT3yBXuim/oE+sSyM7L4cDQhC0+jokFvRWOr2/GhbGf8GI3FPafq4CttF
	 2HFSEf3BNLBOZx/SPu0VaRQSS4U5XcVWfSvrzKIVIojV+j0jc5EfCNqQiWEfoRftcTg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3D1CB1F000DC;
	Mon, 28 Dec 2026 12:09:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798459749;
	bh=IwgIJ2UbvSlW4GP5yG+bmCITkHHAVEJAfk5ZIVdr0nU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=cxei/5mr1tSeZx1J7nJ4a1fGoQj28E6kHsERVzeUvs/izYVoiY7rvfrePpTPKbRPn
	 mFHWa5LCJ0uMqnyGFxk8iAJ26wjnhKgmenWSBFWs/RCRPiUmoibCr5ORK2J+P7wfC/
	 7vvWIAD9gzkN8xJxFTUIR8Ur2gyaHkYkdwwG9lg/9eBjy13VvO964kt0tOSb9R9avH
	 4WvD0I+4UTXOapS7u+pSCwqd/kah1JC0eAKwE5ZdSp0YJ6rMDnj1goUQycfv/46GpR
	 sTIxNxChNiYhXsUL1za3Jjy7zmtphsZ9x4h//FpAnxd5digv52H/9hj8MB71UY3N0g
	 RDUZgt1PrRH9g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BDCBC5834F;
	Mon, 28 Dec 2026 12:09:07 +0000 (UTC)
From: Qianyou Wu via B4 Relay <devnull+qianywu.gmail.com@kernel.org>
Date: Mon, 28 Dec 2026 20:09:07 +0800
Subject: [PATCH v3 3/3] platform/x86: bitland-mifs-wmi: Support mic-mute
 LED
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
Message-Id: <20261228-b4-bitland-mifs-tm2424-v3-3-84f407de38f5@gmail.com>
References: <20261228-b4-bitland-mifs-tm2424-v3-0-84f407de38f5@gmail.com>
In-Reply-To: <20261228-b4-bitland-mifs-tm2424-v3-0-84f407de38f5@gmail.com>
To: Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 platform-driver-x86@vger.kernel.org
Cc: Mingyou Chen <qby140326@gmail.com>, Chris <chris@miget.com>, 
 Qianyou Wu <qianywu@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798459745; l=8247;
 i=qianywu@gmail.com; s=20261217; h=from:subject:message-id;
 bh=U7UdGGNXgednYcueQhHryzNoiBdQOMErkxb7CgywxDM=;
 b=CUoZr6XY3Hsf2D3lwMzw9VOeta9a9HXX0ezDq2NQaojO6Avj8WqcBFqWWE8mb7YLhZHYqJd/D
 DtrlZEykK+RB8UVK2hgkPAoJquJQtv3ve1UBMtePaOilsi0O2uqYIn/
X-Developer-Key: i=qianywu@gmail.com; a=ed25519;
 pk=Nthg+JDZMJ66YGVlWLzIr5xCrxmmrALxLFo1e+2MFcg=
X-Endpoint-Received: by B4 Relay for qianywu@gmail.com/20261217 with
 auth_id=1905
X-Original-From: Qianyou Wu <qianywu@gmail.com>
Reply-To: qianywu@gmail.com
Content-Transfer-Encoding: 7bit

From: Qianyou Wu <qianywu@gmail.com>

Xiaomi Book Pro 14 2026 (TM2424) firmware controls the microphone mute
indicator LED through WMI function 0x0A00, sub-command 0x05. Setting
the LED via WMAA executes a 150 ms sleep followed by a synthetic WMI
event (0x21 / KEY_MICMUTE).

Register the standard "platform::micmute" LED with default_trigger set
to "audio-micmute" when BITLAND_FEATURE_MICMUTE_LED is enabled on
tm2424_quirks, and suppress the synthetic 0x21 echo emitted immediately
after LED updates so the trigger cannot oscillate with userspace mute
toggles. Use a 64-bit monotonic ktime deadline gated on
BITLAND_FEATURE_MICMUTE_LED, armed under data->lock and cleared on WMI
error, avoiding 32-bit jiffies wraparound or mutex-wait skew.

Signed-off-by: Qianyou Wu <qianywu@gmail.com>
---
 drivers/platform/x86/bitland-mifs-wmi.c | 121 ++++++++++++++++++++++++++++++--
 1 file changed, 116 insertions(+), 5 deletions(-)

diff --git a/drivers/platform/x86/bitland-mifs-wmi.c b/drivers/platform/x86/bitland-mifs-wmi.c
index 49316b054..c7aa71346 100644
--- a/drivers/platform/x86/bitland-mifs-wmi.c
+++ b/drivers/platform/x86/bitland-mifs-wmi.c
@@ -9,6 +9,7 @@
 
 #include <linux/acpi.h>
 #include <linux/array_size.h>
+#include <linux/atomic.h>
 #include <linux/bits.h>
 #include <linux/container_of.h>
 #include <linux/delay.h>
@@ -23,7 +24,9 @@
 #include <linux/input.h>
 #include <linux/input/sparse-keymap.h>
 #include <linux/kernel.h>
+#include <linux/ktime.h>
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
@@ -109,6 +116,7 @@ struct bitland_profile_entry {
 #define BITLAND_FEATURE_HWMON		BIT(3)
 #define BITLAND_FEATURE_KBD_LED		BIT(4)
 #define BITLAND_FEATURE_CHARGE_LIMIT	BIT(5)
+#define BITLAND_FEATURE_MICMUTE_LED	BIT(6)
 
 #define BITLAND_DEFAULT_FEATURES (BITLAND_FEATURE_GPU_MODE | \
 				  BITLAND_FEATURE_RGB_MODE | \
@@ -193,7 +201,8 @@ static const struct bitland_profile_entry tm2424_profile_entries[] = {
 static const struct bitland_mifs_quirks tm2424_quirks = {
 	.profile_entries = tm2424_profile_entries,
 	.num_profile_entries = ARRAY_SIZE(tm2424_profile_entries),
-	.supported_features = BITLAND_FEATURE_CHARGE_LIMIT,
+	.supported_features = BITLAND_FEATURE_CHARGE_LIMIT |
+			      BITLAND_FEATURE_MICMUTE_LED,
 	.skip_ac_type_check = true,
 };
 
@@ -318,12 +327,16 @@ struct bitland_fan_notify_data {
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
@@ -335,9 +348,9 @@ struct bitland_mifs_wmi_data {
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
@@ -346,7 +359,7 @@ static int bitland_mifs_wmi_call(struct bitland_mifs_wmi_data *data,
 	__le16 function;
 	int ret;
 
-	guard(mutex)(&data->lock);
+	lockdep_assert_held(&data->lock);
 
 	ret = wmidev_invoke_method(data->wdev, 0, 1, &in_buf, &out_buf,
 				   sizeof(union bitland_mifs_output_buf));
@@ -391,6 +404,15 @@ static int bitland_mifs_wmi_call(struct bitland_mifs_wmi_data *data,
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
@@ -1026,6 +1048,70 @@ static int bitland_battery_remove(struct power_supply *battery,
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
@@ -1257,6 +1343,22 @@ static int bitland_mifs_wmi_probe(struct wmi_device *wdev, const void *context)
 			return ret;
 	}
 
+	if (drv_data->quirks->supported_features & BITLAND_FEATURE_MICMUTE_LED) {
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
 	if (drv_data->quirks->supported_features & BITLAND_FEATURE_CHARGE_LIMIT) {
 		drv_data->battery_hook.name = "Bitland MIFS Battery Hook";
 		drv_data->battery_hook.add_battery = bitland_battery_add;
@@ -1329,6 +1431,15 @@ static void bitland_mifs_wmi_notify(struct wmi_device *wdev,
 					     &brightness);
 		return;
 
+	case WMI_EVENT_MIC_MUTE:
+		if (data->quirks->supported_features & BITLAND_FEATURE_MICMUTE_LED) {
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
2.98.0


