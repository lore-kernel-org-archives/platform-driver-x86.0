Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797493516;
	b=1PjDfWvNfZZKi4eggPmUr0BUwRl9PCMsM0paUDV93/RbVp3ol3bnkEDbPgmgRjJwUe49
	 pmFzdfeB/58COcVmTDIiRb6vFwv3x2RkRln9ca3F8TyJbRFxKA2btNsCAQALGHmlE8/+L
	 CvkHSnUyXTvZPKLhKajzP3HrqjJsQa2EpWYnaiLVsxuhOEFS8Oqlw2Dc6LTJte2vPM9Dg
	 M9ViRNYDHI0kqqj4BBVKLO/oznNVVhEVJaNcdrZqicvBMOkUaMrhQOeMlxtKmhrA1tjXN
	 sG/L3V5ZLiw9QlPkeTB7xaydpXEMXZ1XJUVweTcDvdgFxCd3ULuf3ks2UF9ssu+J7wQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797493516;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:
	 In-Reply-To:References:Content-Type:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=jBsHyReslt57beI9h7aFQFJ1gKjOcTuLGiVCR5Jl+JE=;
	b=Ng6lkBzz92pfBwp/XQgFF6cQosjkeDPEpueOsKI8xERUybNVVoQsY1EtadFONagcffQK
	 9aXA/gu0O67pUGaakBWw1rCftXdlRUmgwXMICuCgW1jwonBBIpRQENo5o+4sq8AbkiXyc
	 jvsA+EUjJ7VFCibFH9CVybSG49ktoi3S/lnX3sVr8Utf7y2zdXUQQViIetMkBkDopfXn4
	 SXMJqzIgUGXepxrgoKpfIAQtBJQb0oK7TP+t8o8n/k94R+t45rt4LWEvJEpGSDYRXdlb8
	 GHYMF9xaoLqeQykvf9xpNdXxmtPCvMknXKz0Ew46GFXEAm308t7y4GdTrqrNoYXkABw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W1monlxw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C68C606A332
	for <platform-driver-x86@vger.kernel.org>; Thu, 17 Dec 2026 07:45:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W1monlxw
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797493516;
	b=zgFijjx48iVyC251FHnTVIZGleuWC9IQAIWOo13DAH5JbSt1T1171D06kIPB2KsPvbNW
	 WEazCELeAMyh5aqPeF2WheYWjHzB8sxiLemvWg3JwYxVI1NnolkFonOswXo8NLC+CoECq
	 q/g0C23WDf9NWL5MspHcLPUFbG6UeMHvxZ7vrKIYzoxVyBLWQ7simgTUgZ7hn6oIhZL3k
	 7c4SpjoB4zgOx7yz9h+0j2fNF4TQlotAJBXgLx7ubQ+CNY3g+B9lLwctQAjJGRH4926+1
	 Jn+t935zTgGHDwcJumSMeYu2klKQ0UnzDtIzOfUrQPdUoekMWsrb1CA7C24PVVNyGFA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797493516;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:
	 In-Reply-To:References:Content-Type:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=jBsHyReslt57beI9h7aFQFJ1gKjOcTuLGiVCR5Jl+JE=;
	b=woUWNNyly4t9DoNkaEKnB/XzNS/EuLuLC2vSmFAkHD1gJ8wbyRgPMve2wjeCRhrFDws5
	 iItZbonc4+ubMANt6d0f9Exq00aAJNSw/zoj3GixBYwCKxIrSyJyaH3Cl+EC3Y2+iwuGD
	 xqqbZM/MCb6Pb+ltsH3JHmGcM/Jl/igdGDThLaPsnieXnbLIxWfPXGVt3UvwhH3iwerEL
	 c3rVFR10b2XrAzHloGpmPZF6WB3IeonjLqr0wV412qvJmHKDNcQN0/4o0QYA+atNW0/B5
	 GNyS38Qi0HTwfl0b/Nf1dshShfrjSyZAD7PQDqyfsIQSJN+PD3MJeOb3k+E48V7l6UQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 739C01F00936;
	Thu, 17 Dec 2026 07:45:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797493516;
	bh=jBsHyReslt57beI9h7aFQFJ1gKjOcTuLGiVCR5Jl+JE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:Reply-To;
	b=W1monlxwYSWC0s/8Vruu3zMhpg3X+pX9S8ntPz12W8eZ+gL60PfUl8E0n8upnMvk6
	 BCmimunWogk80g5mmhNnVJhjQ1m9VSg0gM2IOsiq2nOLlrYL7dS4tLhHFZrIOCJR1u
	 keL25VwiUhZ1O2L3rj2cVmuCt8BfoHLxoWlTQsNB2fouTopIBzKsPja3Gq4QYEQUo0
	 AG8XanTzsron9suj1zkbWnoL2Lc+UiUGZlx55lfBE9aFIY8WbS2INfk6HLV1KBX4fB
	 Xy24Gty/umAv1HfDE4X4PhTdtcf5ZD3AUgtCdFUQpEF8AjGQ4HSYqfvs67K4Ege4Ef
	 43xs6CAVQxILw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id F30DC54AF9;
	Thu, 17 Dec 2026 07:45:14 +0000 (UTC)
From: Qianyou Wu via B4 Relay <devnull+qianywu.gmail.com@kernel.org>
To: Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 platform-driver-x86@vger.kernel.org
Cc: Mingyou Chen <qby140326@gmail.com>, Chris <chris@miget.com>, 
 Qianyou Wu <qianywu@gmail.com>
Subject: [PATCH RESEND 3/3] platform/x86: bitland-mifs-wmi: Support
 mic-mute LED on MIFS v2
Date: Thu, 17 Dec 2026 15:45:10 +0800
Message-Id: <20261217-bitland-mifs-v2-resend-3-1797493497@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797493513; l=5791;
 i=qianywu@gmail.com; s=20261217; h=from:subject:message-id;
 bh=/cPvY+DQE/O8I87ZiuAhKLEHGPhYQgSEfGH5Vb9fVBg=;
 b=YKyYxhQ7bHbAwWJKSeCdYbP/qGWDnaPeBi9vk2sd9h4JOIBZQu2LW3bpyXsUhSJx5xNF0ofyO
 5ipn9p7lkDxC+UIr0WXFEb3hX6G656AfnTIXBkzIcDEWivaputVScJ5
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
the trigger cannot oscillate with userspace mute toggles.

Signed-off-by: Qianyou Wu <qianywu@gmail.com>
---
 drivers/platform/x86/bitland-mifs-wmi.c | 87 +++++++++++++++++++++++++
 1 file changed, 87 insertions(+)

diff --git a/drivers/platform/x86/bitland-mifs-wmi.c b/drivers/platform/x86/bitland-mifs-wmi.c
index 78509fd..0d8fe91 100644
--- a/drivers/platform/x86/bitland-mifs-wmi.c
+++ b/drivers/platform/x86/bitland-mifs-wmi.c
@@ -22,6 +22,7 @@
 #include <linux/input-event-codes.h>
 #include <linux/input.h>
 #include <linux/input/sparse-keymap.h>
+#include <linux/jiffies.h>
 #include <linux/kernel.h>
 #include <linux/leds.h>
 #include <linux/module.h>
@@ -70,6 +71,10 @@ enum bitland_mifs_function {
 	WMI_FN_CPU_POWER		= 0x1700,
 };
 
+enum bitland_mifs_kbd_subcmd {
+	WMI_KBD_MIC_MUTE_LED	= 0x05,
+};
+
 enum bitland_mifs_battery_subcmd {
 	WMI_BAT_CHARGE_LIMIT	= 0x02,
 };
@@ -113,6 +118,7 @@ struct bitland_mifs_quirks {
 	bool no_kb_mode;
 	bool no_fan_boost;
 	bool has_charge_limit;
+	bool has_micmute_led;
 };
 
 static const struct bitland_profile_entry default_profile_entries[] = {
@@ -186,6 +192,7 @@ static const struct bitland_mifs_quirks tm2424_quirks = {
 	.no_kb_mode = true,
 	.no_fan_boost = true,
 	.has_charge_limit = true,
+	.has_micmute_led = true,
 };
 
 static const struct dmi_system_id bitland_mifs_dmi_table[] = {
@@ -309,12 +316,16 @@ struct bitland_fan_notify_data {
 	u16 speed;
 };
 
+/* Suppresses synthetic WMI 0x21 echo emitted after WMAA sets mic-mute LED */
+static unsigned long bitland_micmute_ignore_until;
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
@@ -1010,6 +1021,61 @@ static int bitland_battery_remove(struct power_supply *battery,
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
+
+	if (!laptop_micmute_led_get_raw(data, &cur) && cur == target)
+		return 0;
+
+	/* Suppress synthetic QV20(1, 0x21) generated after WMAA Sleep(150ms) */
+	WRITE_ONCE(bitland_micmute_ignore_until, jiffies + msecs_to_jiffies(500));
+	put_unaligned_le16(WMI_KBD_MIC_MUTE_LED, &input.payload[0]);
+	put_unaligned_le32(target ? 1 : 0, &input.payload[2]);
+
+	return bitland_mifs_wmi_call(data, &input, NULL);
+}
+
 static umode_t laptop_attr_is_visible(struct kobject *kobj,
 				      const struct attribute *attr, int idx)
 {
@@ -1237,6 +1303,22 @@ static int bitland_mifs_wmi_probe(struct wmi_device *wdev, const void *context)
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
@@ -1308,6 +1390,11 @@ static void bitland_mifs_wmi_notify(struct wmi_device *wdev,
 					     &brightness);
 		return;
 
+	case WMI_EVENT_MIC_MUTE:
+		if (time_before(jiffies, READ_ONCE(bitland_micmute_ignore_until)))
+			return;
+		break;
+
 	case WMI_EVENT_PERFORMANCE_PLAN:
 	case WMI_EVENT_PERFORMANCE_PLAN_ALT:
 		blocking_notifier_call_chain(&bitland_notifier_list,
-- 
2.56.1



