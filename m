Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.207.19.206
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796033617;
	b=OZI5qQFBq/qbdGa3YfynaRwPVCY8I5kua7pqcZyltvAjCi+6yoSeoxIwT0fbeYAZn1t3
	 G6dmtjDnYxiDU/t2MwIjalLr7xn1TjmOZ8CzErEMMYmi/wjbrSLDEOFZqyuqgJZJdCJ6p
	 +W5tAbv3fPJ2ek9LwISK1A7NsKxSP7H6GXxsFwoiLpNdAq9nm2eotFsFsQ7Q/c0DWDNsr
	 XLNtm9hoK5D9kdT4+rgzB8q14H2Zfoknly6QmQaPfHlhZwXl2RB7OHRLJxDgQJG5/aEoc
	 CJvYPRhuEVKVXJ0X27/9jM9/MCVvYyJl+o8+OwL05J8UO3g848HH99LXxkVgvk6+20A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796033617;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=fcHZ4c+xGXigcuaSeu30NRQE6IKNUuTUQUnfeeiDReU=;
	b=SyrvH8T0/fcWpwsiCuX78G7l/EzJVBQIint5dojBRMU2dnmCyDHXxH1YHMlrwAo9cHUR
	 X8/b9tIgJ6MmODi+2wug/SBxGwB3QZ5HKyhxBAmLnpMG4yi+bMVzMZubtJsRfYdmu+zJG
	 cBMc2As+4pxaomFdcBqc0XJ5pNj3pkO/6p2DEvf/b/kj3WPrhbalY+AFfZNOuamVPoBGv
	 XrqQum0BfzwrJuS4IAFDoJyVHZBMEm6CBXSkWsiiNaVPBVI2+chGATabSlMqrZK6/WMLi
	 3Fj0xISoVtrpZAW12cPqggqxPP6odmmeUNPFsqgVoH1u/09QcYkFyHIdKq4PpNu5xLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sustech.edu.cn;
	spf=pass smtp.mailfrom=mail.sustech.edu.cn;
	dkim=pass header.d=mail.sustech.edu.cn header.i=@mail.sustech.edu.cn header.a=rsa-sha256 header.s=oemc2211 header.b=PRgepche;
	arc=none smtp.remote-ip=54.207.19.206
Received: from smtpbgbr1.qq.com (smtpbgbr1.qq.com [54.207.19.206])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3217606A330;
	Mon, 30 Nov 2026 10:13:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3217606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sustech.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sustech.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sustech.edu.cn header.i=@mail.sustech.edu.cn header.a=rsa-sha256 header.s=oemc2211 header.b=PRgepche
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mail.sustech.edu.cn;
	s=oemc2211; t=1796033561;
	bh=fcHZ4c+xGXigcuaSeu30NRQE6IKNUuTUQUnfeeiDReU=;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	b=PRgepchealcsjQ+gs/jmMgfSi+T1cEPUV6cjUZzpJ5EYT+E2ZOmNCbT7YG+cu7lr8
	 67XKElGFPrYUZTXupTqjjM+fXNo/4q5HOGA043cJ7DIHPMdGYJSBh7qJBrttZ+L+VT
	 dFbZTf+j2VxfLiPOhSkdJhquwP51t7uIH5JBpI6w=
X-QQ-mid: zesmtpgz5t1796033555tb6e12141
X-QQ-Originating-IP: h6Ee03WXxCnL+OwsehNUwNf1W7NNTLjBrtDyvOUUkL4=
Received: from sakura-NbF-XX.sustech.edu.cn ( [116.7.234.244])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Mon, 30 Nov 2026 18:12:34 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 5068162469942052670
EX-QQ-RecipientCnt: 7
From: Fuwei Xie <12313607@mail.sustech.edu.cn>
To: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Hans de Goede <hansg@kernel.org>
Cc: Fuwei Xie <12313607@mail.sustech.edu.cn>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Eren=20=C3=96zen?= <erenozen@protonmail.com>,
	Zheng Shuyang <yhshzh0@gmail.com>
Subject: [PATCH v4 5/5] platform/x86: huawei-wmi: bind hotkeys and key data on the WMI bus
Date: Mon, 30 Nov 2026 18:12:14 +0800
Message-ID: <D0C8617DA876A193+20261130101218.243426-6-12313607@mail.sustech.edu.cn>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261130101218.243426-1-12313607@mail.sustech.edu.cn>
References: <20261130101218.243426-1-12313607@mail.sustech.edu.cn>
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
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:mail.sustech.edu.cn:qybglogicsvrgz:qybglogicsvrgz3a-0
X-QQ-XMAILINFO: N3mCDtMDZQvgz4RT6a3wSnld5h3nH8RosH1diquQkesTDoe7ubJcFDcS
	t4Ngj/LNHxuT3ky6IjFUmiTJ7t1xosGCkAfDCBHvZYSOuaPFXIXoo1yXRw93TiZ6kpKD8MZ
	ZQekXIknwMoTIRxC1Xiwx6WkGUVAvJTYoMqBIkuNEKnacDBk67n5Fu3Y4PfZt1KWZw1E/fU
	Sc3BsorX9PZ2abxQLbQNKFTRhuXnYksVR+f0dwN9HU1NnswuvPx8l05p3V07fs9rXrV2Ns/
	ao5T0N92g5n/0uyj/aPcAoMXyT/fZEYWaL6rOsisNq5khAjrIZFoWPy8B+WZNaS9wYnKOj0
	jhCCzGulsvtEBUPYUDcIaepp1BvA5erugWjz7+YyCS7XFN/w8PfyBZuN6GWZcCtNgXIZmtQ
	KAm+JkVOfPof2DzPH7QqgUhiSJaA1PR47olTAYkYZ7zE1e+LMOusW5VC9NdsVYpECOZzLIU
	6mvC5DF/IQASEAy9skLcYy6F0I0cFDRbHPVB0HKPnSvSlVojvVqEhSm6gX2OQXRrn5TmRtb
	6RrIB4JQMjdsKrEHpsWiFRuRVpsttqPmOb/JfNmvW6bygMarj/pzDyTTjSAdkl704Pz6JlE
	IWI1CMmlVRv/B1tNAQR7RGTc1QMXRPgQCFuNsZBfn6jYTxLFGUzRLh8ebNqNQU0DQ+yoM2A
	OaHSRrYEwfJnJLChWU8Wnb0OGN1fXZZz2mVd8iUBXv5v3gbzL9lqE8Uz0krurfLOGrwcAX9
	6zyj6zCRLov1NRxYW9GJ6pMSdzS1SAeUtvPK1dqPZdveGI4aDNWDSKnHyFTP+VWsbPcicDE
	7t3ePA4cCaD+BrphuvixyC07Je4zoPJCaRf8auZrPCrEeX8GOcIj4g/CaSYwUCUSY3JqN69
	05kEGxWgjeUExMIuC1HlUQIO738oJXWWbxnAioEHUkPHAY0iKfbMNN3FSZ+hRqw2AOVm4e7
	kF7lbMEwuWpc1upsNGoJSN6NlTCrcEl3JKlsNBeOcKfS+uT371mgR4SklDdjZSKAa63PaLp
	Ku68lDnJ5NRQOgc73niVgRrDeCXn/pn6WHOp+4jZScCigcRzC9oSF38uyRmTrrOEaK6fHE4
	vzd/uBFh93lYWTSG5xuYXC/DnXfSQGGgtJTZGDz9edh
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
X-QQ-RECHKSPAM: 0

Register WMI drivers for both event GUIDs and the legacy key data
block. Resolve the 0x80 marker through the data block on the same
mapper before dispatching the resulting hotkey.

Keep the platform device as the parent of the existing userspace
interfaces. Event-only machines can bind independently. Serialize
profile event handling with method device detach so a hotkey cannot
access a removed profile. Handle system resume on the method device
which now owns the profile state.

Use the sized WMI interface for debugfs calls as well. Display the
marshalled reply bytes and use debugfs_remove() for subtree removal.

Treat 0x2a5 like 0x2a6 and re-read the firmware mode; FMB-P emits it
for TBF2-restricted transitions.

Signed-off-by: Fuwei Xie <12313607@mail.sustech.edu.cn>
---
 drivers/platform/x86/huawei-wmi.c | 509 +++++++++++++++---------------
 1 file changed, 257 insertions(+), 252 deletions(-)

diff --git a/drivers/platform/x86/huawei-wmi.c b/drivers/platform/x86/huawei-wmi.c
index 8eaa21757..38923b72c 100644
--- a/drivers/platform/x86/huawei-wmi.c
+++ b/drivers/platform/x86/huawei-wmi.c
@@ -15,6 +15,7 @@
 #include <linux/leds.h>
 #include <linux/module.h>
 #include <linux/mutex.h>
+#include <linux/notifier.h>
 #include <linux/platform_device.h>
 #include <linux/platform_profile.h>
 #include <linux/pm.h>
@@ -30,8 +31,8 @@
 #define HWMI_EVENT_GUID "ABBC0F5C-8EA1-11D1-A000-C90629100000"
 
 /* Legacy GUIDs */
-#define WMI0_EXPENSIVE_GUID "39142400-C6A3-40fa-BADB-8A2652834100"
-#define WMI0_EVENT_GUID "59142400-C6A3-40fa-BADB-8A2652834100"
+#define WMI0_EXPENSIVE_GUID "39142400-C6A3-40FA-BADB-8A2652834100"
+#define WMI0_EVENT_GUID "59142400-C6A3-40FA-BADB-8A2652834100"
 
 /* HWMI commands */
 
@@ -56,7 +57,8 @@ struct quirk_entry {
 	bool report_brightness;
 };
 
-static struct quirk_entry *quirks;
+static struct quirk_entry quirk_unknown = {};
+static struct quirk_entry *quirks = &quirk_unknown;
 
 struct huawei_wmi_debug {
 	struct dentry *root;
@@ -77,7 +79,14 @@ struct huawei_wmi {
 	enum platform_profile_option reported_profile;
 };
 
-static struct huawei_wmi *huawei_wmi;
+/* The existing platform device owns the system-wide userspace paths. */
+static struct platform_device *huawei_pdev;
+
+static BLOCKING_NOTIFIER_HEAD(huawei_wmi_keycode_chain);
+
+/* Pins the method driver's profile state while a hotkey is being handled. */
+static DEFINE_MUTEX(huawei_profile_event_lock);
+static struct huawei_wmi *huawei_profile_owner;
 
 static const struct key_entry huawei_wmi_keymap[] = {
 	{ KE_KEY,    0x281, { KEY_BRIGHTNESSDOWN } },
@@ -121,8 +130,6 @@ static int __init dmi_matched(const struct dmi_system_id *dmi)
 	return 1;
 }
 
-static struct quirk_entry quirk_unknown = {
-};
 
 static struct quirk_entry quirk_battery_reset = {
 	.battery_reset = true,
@@ -323,7 +330,7 @@ static void huawei_wmi_profile_setup(struct huawei_wmi *huawei)
 	platform_profile_notify(dev);
 }
 
-/* Call after removing the WMI event handlers. */
+/* Call after detaching the method device from the hotkey handler. */
 static void huawei_wmi_profile_exit(struct huawei_wmi *huawei)
 {
 	if (!huawei->profile_dev)
@@ -338,6 +345,8 @@ static void huawei_wmi_profile_exit(struct huawei_wmi *huawei)
 static int huawei_wmi_micmute_led_set(struct led_classdev *led_cdev,
 		enum led_brightness brightness)
 {
+	struct huawei_wmi *huawei = container_of(led_cdev, struct huawei_wmi, cdev);
+
 	/* This is a workaround until the "legacy" interface is implemented. */
 	if (quirks && quirks->ec_micmute) {
 		char *acpi_method;
@@ -379,11 +388,16 @@ static int huawei_wmi_micmute_led_set(struct led_classdev *led_cdev,
 		arg.cmd = MICMUTE_LED_SET;
 		arg.args[2] = brightness;
 
-		guard(mutex)(&huawei_wmi->wmi_lock);
-		return huawei_wmi_cmd(huawei_wmi, arg.cmd, NULL, 0);
+		guard(mutex)(&huawei->wmi_lock);
+		return huawei_wmi_cmd(huawei, arg.cmd, NULL, 0);
 	}
 }
 
+static void huawei_wmi_led_unregister(void *data)
+{
+	led_classdev_unregister(data);
+}
+
 static void huawei_wmi_leds_setup(struct device *dev)
 {
 	struct huawei_wmi *huawei = dev_get_drvdata(dev);
@@ -392,21 +406,22 @@ static void huawei_wmi_leds_setup(struct device *dev)
 	huawei->cdev.max_brightness = 1;
 	huawei->cdev.brightness_set_blocking = &huawei_wmi_micmute_led_set;
 	huawei->cdev.default_trigger = "audio-micmute";
-	huawei->cdev.dev = dev;
 	huawei->cdev.flags = LED_CORE_SUSPENDRESUME;
 
-	devm_led_classdev_register(dev, &huawei->cdev);
+	if (!led_classdev_register(dev, &huawei->cdev))
+		devm_add_action_or_reset(&huawei->wdev->dev, huawei_wmi_led_unregister,
+					 &huawei->cdev);
 }
 
 /* Battery protection */
 
-static int huawei_wmi_battery_get(int *start, int *end)
+static int huawei_wmi_battery_get(struct huawei_wmi *huawei, int *start, int *end)
 {
 	u8 data[0xff];
 	int len;
 
-	scoped_guard(mutex, &huawei_wmi->wmi_lock)
-		len = huawei_wmi_cmd(huawei_wmi, BATTERY_THRESH_GET, data, sizeof(data));
+	scoped_guard(mutex, &huawei->wmi_lock)
+		len = huawei_wmi_cmd(huawei, BATTERY_THRESH_GET, data, sizeof(data));
 	if (len < 0)
 		return len;
 	if (len < 2)
@@ -423,7 +438,7 @@ static int huawei_wmi_battery_get(int *start, int *end)
 	return 0;
 }
 
-static int huawei_wmi_battery_set(int start, int end)
+static int huawei_wmi_battery_set(struct huawei_wmi *huawei, int start, int end)
 {
 	union hwmi_arg arg;
 	int err;
@@ -441,24 +456,29 @@ static int huawei_wmi_battery_set(int start, int end)
 	 * make sure these values make their way to EC memory.
 	 */
 	if (quirks && quirks->battery_reset && start == 0 && end == 100) {
-		err = huawei_wmi_battery_set(0, 0);
+		err = huawei_wmi_battery_set(huawei, 0, 0);
 		if (err)
 			return err;
 
 		msleep(1000);
 	}
 
-	guard(mutex)(&huawei_wmi->wmi_lock);
-	return huawei_wmi_cmd(huawei_wmi, arg.cmd, NULL, 0);
+	guard(mutex)(&huawei->wmi_lock);
+	return huawei_wmi_cmd(huawei, arg.cmd, NULL, 0);
 }
 
+/*
+ * The per-battery files belong to the ACPI battery. They access the platform
+ * controller only while its battery hook is registered.
+ */
 static ssize_t charge_control_start_threshold_show(struct device *dev,
 		struct device_attribute *attr,
 		char *buf)
 {
+	struct huawei_wmi *huawei = platform_get_drvdata(huawei_pdev);
 	int err, start;
 
-	err = huawei_wmi_battery_get(&start, NULL);
+	err = huawei_wmi_battery_get(huawei, &start, NULL);
 	if (err)
 		return err;
 
@@ -469,9 +489,10 @@ static ssize_t charge_control_end_threshold_show(struct device *dev,
 		struct device_attribute *attr,
 		char *buf)
 {
+	struct huawei_wmi *huawei = platform_get_drvdata(huawei_pdev);
 	int err, end;
 
-	err = huawei_wmi_battery_get(NULL, &end);
+	err = huawei_wmi_battery_get(huawei, NULL, &end);
 	if (err)
 		return err;
 
@@ -482,9 +503,10 @@ static ssize_t charge_control_thresholds_show(struct device *dev,
 		struct device_attribute *attr,
 		char *buf)
 {
+	struct huawei_wmi *huawei = dev_get_drvdata(dev);
 	int err, start, end;
 
-	err = huawei_wmi_battery_get(&start, &end);
+	err = huawei_wmi_battery_get(huawei, &start, &end);
 	if (err)
 		return err;
 
@@ -495,16 +517,17 @@ static ssize_t charge_control_start_threshold_store(struct device *dev,
 		struct device_attribute *attr,
 		const char *buf, size_t size)
 {
+	struct huawei_wmi *huawei = platform_get_drvdata(huawei_pdev);
 	int err, start, end;
 
-	err = huawei_wmi_battery_get(NULL, &end);
+	err = huawei_wmi_battery_get(huawei, NULL, &end);
 	if (err)
 		return err;
 
 	if (sscanf(buf, "%d", &start) != 1)
 		return -EINVAL;
 
-	err = huawei_wmi_battery_set(start, end);
+	err = huawei_wmi_battery_set(huawei, start, end);
 	if (err)
 		return err;
 
@@ -515,16 +538,17 @@ static ssize_t charge_control_end_threshold_store(struct device *dev,
 		struct device_attribute *attr,
 		const char *buf, size_t size)
 {
+	struct huawei_wmi *huawei = platform_get_drvdata(huawei_pdev);
 	int err, start, end;
 
-	err = huawei_wmi_battery_get(&start, NULL);
+	err = huawei_wmi_battery_get(huawei, &start, NULL);
 	if (err)
 		return err;
 
 	if (sscanf(buf, "%d", &end) != 1)
 		return -EINVAL;
 
-	err = huawei_wmi_battery_set(start, end);
+	err = huawei_wmi_battery_set(huawei, start, end);
 	if (err)
 		return err;
 
@@ -535,12 +559,13 @@ static ssize_t charge_control_thresholds_store(struct device *dev,
 		struct device_attribute *attr,
 		const char *buf, size_t size)
 {
+	struct huawei_wmi *huawei = dev_get_drvdata(dev);
 	int err, start, end;
 
 	if (sscanf(buf, "%d %d", &start, &end) != 2)
 		return -EINVAL;
 
-	err = huawei_wmi_battery_set(start, end);
+	err = huawei_wmi_battery_set(huawei, start, end);
 	if (err)
 		return err;
 
@@ -585,7 +610,7 @@ static void huawei_wmi_battery_setup(struct device *dev)
 	struct huawei_wmi *huawei = dev_get_drvdata(dev);
 
 	huawei->battery_available = true;
-	if (huawei_wmi_battery_get(NULL, NULL)) {
+	if (huawei_wmi_battery_get(huawei, NULL, NULL)) {
 		huawei->battery_available = false;
 		return;
 	}
@@ -694,7 +719,7 @@ static int huawei_acpi_fn_lock_set(int on)
 	return 0;
 }
 
-static int huawei_wmi_fn_lock_get(int *on)
+static int huawei_wmi_fn_lock_get(struct huawei_wmi *huawei, int *on)
 {
 	u8 data[0xff];
 	int len;
@@ -702,8 +727,8 @@ static int huawei_wmi_fn_lock_get(int *on)
 	if (acpi_has_method(NULL, "\\GFRS"))
 		return huawei_acpi_fn_lock_get(on);
 
-	scoped_guard(mutex, &huawei_wmi->wmi_lock)
-		len = huawei_wmi_cmd(huawei_wmi, FN_LOCK_GET, data, sizeof(data));
+	scoped_guard(mutex, &huawei->wmi_lock)
+		len = huawei_wmi_cmd(huawei, FN_LOCK_GET, data, sizeof(data));
 	if (len < 0)
 		return len;
 	if (!len)
@@ -719,7 +744,7 @@ static int huawei_wmi_fn_lock_get(int *on)
 	return 0;
 }
 
-static int huawei_wmi_fn_lock_set(int on)
+static int huawei_wmi_fn_lock_set(struct huawei_wmi *huawei, int on)
 {
 	union hwmi_arg arg;
 
@@ -731,8 +756,8 @@ static int huawei_wmi_fn_lock_set(int on)
 	arg.cmd = FN_LOCK_SET;
 	arg.args[2] = on + 1; // 0 undefined, 1 off, 2 on.
 
-	guard(mutex)(&huawei_wmi->wmi_lock);
-	return huawei_wmi_cmd(huawei_wmi, arg.cmd, NULL, 0);
+	guard(mutex)(&huawei->wmi_lock);
+	return huawei_wmi_cmd(huawei, arg.cmd, NULL, 0);
 }
 
 static ssize_t fn_lock_state_show(struct device *dev,
@@ -741,7 +766,7 @@ static ssize_t fn_lock_state_show(struct device *dev,
 {
 	int err, on;
 
-	err = huawei_wmi_fn_lock_get(&on);
+	err = huawei_wmi_fn_lock_get(dev_get_drvdata(dev), &on);
 	if (err)
 		return err;
 
@@ -758,7 +783,7 @@ static ssize_t fn_lock_state_store(struct device *dev,
 			on < 0 || on > 1)
 		return -EINVAL;
 
-	err = huawei_wmi_fn_lock_set(on);
+	err = huawei_wmi_fn_lock_set(dev_get_drvdata(dev), on);
 	if (err)
 		return err;
 
@@ -772,7 +797,7 @@ static void huawei_wmi_fn_lock_setup(struct device *dev)
 	struct huawei_wmi *huawei = dev_get_drvdata(dev);
 
 	huawei->fn_lock_available = true;
-	if (huawei_wmi_fn_lock_get(NULL)) {
+	if (huawei_wmi_fn_lock_get(huawei, NULL)) {
 		huawei->fn_lock_available = false;
 		return;
 	}
@@ -790,69 +815,26 @@ static void huawei_wmi_fn_lock_exit(struct device *dev)
 
 /* debugfs */
 
-static void huawei_wmi_debugfs_call_dump(struct seq_file *m, void *data,
-		union acpi_object *obj)
-{
-	struct huawei_wmi *huawei = m->private;
-	int i;
-
-	switch (obj->type) {
-	case ACPI_TYPE_INTEGER:
-		seq_printf(m, "0x%llx", obj->integer.value);
-		break;
-	case ACPI_TYPE_STRING:
-		seq_printf(m, "\"%.*s\"", obj->string.length, obj->string.pointer);
-		break;
-	case ACPI_TYPE_BUFFER:
-		seq_puts(m, "{");
-		for (i = 0; i < obj->buffer.length; i++) {
-			seq_printf(m, "0x%02x", obj->buffer.pointer[i]);
-			if (i < obj->buffer.length - 1)
-				seq_puts(m, ",");
-		}
-		seq_puts(m, "}");
-		break;
-	case ACPI_TYPE_PACKAGE:
-		seq_puts(m, "[");
-		for (i = 0; i < obj->package.count; i++) {
-			huawei_wmi_debugfs_call_dump(m, huawei, &obj->package.elements[i]);
-			if (i < obj->package.count - 1)
-				seq_puts(m, ",");
-		}
-		seq_puts(m, "]");
-		break;
-	default:
-		dev_err(huawei->dev, "Unexpected obj type, got %d\n", obj->type);
-		return;
-	}
-}
-
-/* The raw debugfs dump also prints the original ACPI object types. */
-static acpi_status huawei_wmi_debugfs_call(struct huawei_wmi *huawei,
-					   struct acpi_buffer *in, struct acpi_buffer *out)
-{
-	guard(mutex)(&huawei->wmi_lock);
-	return wmidev_evaluate_method(huawei->wdev, 0, 1, in, out);
-}
-
 static int huawei_wmi_debugfs_call_show(struct seq_file *m, void *data)
 {
 	struct huawei_wmi *huawei = m->private;
-	struct acpi_buffer out = { ACPI_ALLOCATE_BUFFER, NULL };
-	struct acpi_buffer in;
-
-	in.length = sizeof(u64);
-	in.pointer = &huawei->debug.arg;
+	u64 arg = READ_ONCE(huawei->debug.arg);
+	struct wmi_buffer in = { .length = sizeof(arg), .data = &arg };
+	struct wmi_buffer out;
+	int err;
 
-	if (ACPI_FAILURE(huawei_wmi_debugfs_call(huawei, &in, &out)))
-		return -ENODEV;
+	scoped_guard(mutex, &huawei->wmi_lock)
+		err = wmidev_invoke_method(huawei->wdev, 0, 1, &in, &out, 0);
+	if (err)
+		return err;
 
-	union acpi_object *obj __free(kfree) = out.pointer;
+	u8 *bytes __free(kfree) = out.data;
 
-	if (!obj)
-		return -EIO;
+	seq_putc(m, '{');
+	for (size_t i = 0; i < out.length; i++)
+		seq_printf(m, "%s0x%02x", i ? "," : "", bytes[i]);
+	seq_putc(m, '}');
 
-	huawei_wmi_debugfs_call_dump(m, huawei, obj);
 	return 0;
 }
 
@@ -874,40 +856,98 @@ static void huawei_wmi_debugfs_exit(struct device *dev)
 {
 	struct huawei_wmi *huawei = dev_get_drvdata(dev);
 
-	debugfs_remove_recursive(huawei->debug.root);
+	debugfs_remove(huawei->debug.root);
 }
 
 /* Input */
 
-static void huawei_wmi_process_key(struct input_dev *idev, int code)
+/* WMI0 reports 0x80 and provides the actual scancode in a sibling data block. */
+struct huawei_wmi_keycode {
+	struct wmi_device *event;
+	u32 code;
+};
+
+struct huawei_wmi_keyblock {
+	struct wmi_device *wdev;
+	struct notifier_block notifier;
+};
+
+static int huawei_wmi_query_keycode(struct notifier_block *nb, unsigned long action, void *data)
+{
+	struct huawei_wmi_keyblock *block = container_of(nb, struct huawei_wmi_keyblock, notifier);
+	struct huawei_wmi_keycode *key = data;
+	struct wmi_buffer out;
+
+	if (block->wdev->dev.parent != key->event->dev.parent)
+		return NOTIFY_DONE;
+
+	if (wmidev_query_block(block->wdev, 0, &out, sizeof(__le32)))
+		return NOTIFY_BAD;
+
+	u8 *buf __free(kfree) = out.data;
+
+	key->code = le32_to_cpup((const __le32 *)buf);
+	return NOTIFY_STOP;
+}
+
+static int huawei_wmi_keyblock_probe(struct wmi_device *wdev, const void *context)
+{
+	struct huawei_wmi_keyblock *block;
+
+	block = devm_kzalloc(&wdev->dev, sizeof(*block), GFP_KERNEL);
+	if (!block)
+		return -ENOMEM;
+
+	block->wdev = wdev;
+	block->notifier.notifier_call = huawei_wmi_query_keycode;
+	dev_set_drvdata(&wdev->dev, block);
+
+	return blocking_notifier_chain_register(&huawei_wmi_keycode_chain, &block->notifier);
+}
+
+static void huawei_wmi_keyblock_remove(struct wmi_device *wdev)
+{
+	struct huawei_wmi_keyblock *block = dev_get_drvdata(&wdev->dev);
+
+	blocking_notifier_chain_unregister(&huawei_wmi_keycode_chain, &block->notifier);
+}
+
+static const struct wmi_device_id huawei_wmi_keyblock_ids[] = {
+	{ WMI0_EXPENSIVE_GUID },
+	{}
+};
+MODULE_DEVICE_TABLE(wmi, huawei_wmi_keyblock_ids);
+
+static struct wmi_driver huawei_wmi_keyblock_driver = {
+	.driver.name = "huawei-wmi-keyblock",
+	.id_table = huawei_wmi_keyblock_ids,
+	.probe = huawei_wmi_keyblock_probe,
+	.remove = huawei_wmi_keyblock_remove,
+	.no_singleton = true,
+};
+
+static void huawei_wmi_input_notify(struct wmi_device *wdev, const struct wmi_buffer *data)
 {
+	struct input_dev *idev = dev_get_drvdata(&wdev->dev);
+	u32 code = le32_to_cpup(data->data);
 	const struct key_entry *key;
 
-	/*
-	 * WMI0 uses code 0x80 to indicate a hotkey event.
-	 * The actual key is fetched from the method WQ00
-	 * using WMI0_EXPENSIVE_GUID.
-	 */
 	if (code == 0x80) {
-		struct acpi_buffer response = { ACPI_ALLOCATE_BUFFER, NULL };
-		union acpi_object *obj;
-		acpi_status status;
+		struct huawei_wmi_keycode keycode = { .event = wdev };
 
-		status = wmi_query_block(WMI0_EXPENSIVE_GUID, 0, &response);
-		if (ACPI_FAILURE(status))
+		if (blocking_notifier_call_chain(&huawei_wmi_keycode_chain, 0, &keycode) !=
+		    NOTIFY_STOP)
 			return;
-
-		obj = (union acpi_object *)response.pointer;
-		if (obj && obj->type == ACPI_TYPE_INTEGER)
-			code = obj->integer.value;
-
-		kfree(response.pointer);
+		code = keycode.code;
 	}
 
 	/* A delayed mode event may describe an earlier switch. */
-	if ((code == 0x2a0 || code == 0x2a1 || code == 0x2a6) &&
-	    huawei_wmi_profile_sync(huawei_wmi))
-		return;
+	if (code == 0x2a0 || code == 0x2a1 || code == 0x2a5 || code == 0x2a6) {
+		guard(mutex)(&huawei_profile_event_lock);
+
+		if (huawei_profile_owner && huawei_wmi_profile_sync(huawei_profile_owner))
+			return;
+	}
 
 	key = sparse_keymap_entry_from_scancode(idev, code);
 	if (!key) {
@@ -916,127 +956,98 @@ static void huawei_wmi_process_key(struct input_dev *idev, int code)
 	}
 
 	if (quirks && !quirks->report_brightness &&
-			(key->sw.code == KEY_BRIGHTNESSDOWN ||
-			key->sw.code == KEY_BRIGHTNESSUP))
+	    (key->sw.code == KEY_BRIGHTNESSDOWN || key->sw.code == KEY_BRIGHTNESSUP))
 		return;
 
 	sparse_keymap_report_entry(idev, key, 1, true);
 }
 
-static void huawei_wmi_input_notify(union acpi_object *obj, void *context)
-{
-	struct input_dev *idev = (struct input_dev *)context;
-
-	if (obj && obj->type == ACPI_TYPE_INTEGER)
-		huawei_wmi_process_key(idev, obj->integer.value);
-	else
-		dev_err(&idev->dev, "Bad response type\n");
-}
-
-static int huawei_wmi_input_setup(struct device *dev, const char *guid)
+static int huawei_wmi_input_probe(struct wmi_device *wdev, const void *context)
 {
 	struct input_dev *idev;
-	acpi_status status;
 	int err;
 
-	idev = devm_input_allocate_device(dev);
+	idev = input_allocate_device();
 	if (!idev)
 		return -ENOMEM;
 
 	idev->name = "Huawei WMI hotkeys";
 	idev->phys = "wmi/input0";
 	idev->id.bustype = BUS_HOST;
-	idev->dev.parent = dev;
+	idev->dev.parent = &huawei_pdev->dev;
 
 	err = sparse_keymap_setup(idev, huawei_wmi_keymap, NULL);
-	if (err)
-		return err;
-
-	err = input_register_device(idev);
-	if (err)
+	if (!err)
+		err = input_register_device(idev);
+	if (err) {
+		input_free_device(idev);
 		return err;
+	}
 
-	status = wmi_install_notify_handler(guid, huawei_wmi_input_notify, idev);
-	if (ACPI_FAILURE(status))
-		return -EIO;
-
+	dev_set_drvdata(&wdev->dev, idev);
 	return 0;
 }
 
-static void huawei_wmi_input_exit(struct device *dev, const char *guid)
+static void huawei_wmi_input_remove(struct wmi_device *wdev)
 {
-	wmi_remove_notify_handler(guid);
+	input_unregister_device(dev_get_drvdata(&wdev->dev));
 }
 
-/* Huawei driver */
-
-static const struct wmi_device_id huawei_wmi_events_id_table[] = {
-	{ .guid_string = WMI0_EVENT_GUID },
-	{ .guid_string = HWMI_EVENT_GUID },
-	{  }
+static const struct wmi_device_id huawei_wmi_event_ids[] = {
+	{ WMI0_EVENT_GUID },
+	{ HWMI_EVENT_GUID },
+	{}
+};
+MODULE_DEVICE_TABLE(wmi, huawei_wmi_event_ids);
+
+static struct wmi_driver huawei_wmi_event_driver = {
+	.driver.name = "huawei-wmi-events",
+	.id_table = huawei_wmi_event_ids,
+	.probe = huawei_wmi_input_probe,
+	.remove = huawei_wmi_input_remove,
+	.notify_new = huawei_wmi_input_notify,
+	.min_event_size = sizeof(__le32),
+	.no_singleton = true,
 };
 
-static int huawei_wmi_probe(struct platform_device *pdev)
+/* The method device supplies the laptop-wide controls on the platform device. */
+static int huawei_wmi_method_probe(struct wmi_device *wdev, const void *context)
 {
-	const struct wmi_device_id *guid;
-	struct wmi_device **method = dev_get_platdata(&pdev->dev);
-	int err;
+	struct device *dev = &huawei_pdev->dev;
+	struct huawei_wmi *huawei;
 
-	huawei_wmi = devm_kzalloc(&pdev->dev, sizeof(*huawei_wmi), GFP_KERNEL);
-	if (!huawei_wmi)
+	huawei = devm_kzalloc(&wdev->dev, sizeof(*huawei), GFP_KERNEL);
+	if (!huawei)
 		return -ENOMEM;
 
-	huawei_wmi->wdev = method ? *method : NULL;
-	platform_set_drvdata(pdev, huawei_wmi);
-	huawei_wmi->dev = &pdev->dev;
-	mutex_init(&huawei_wmi->wmi_lock);
-	huawei_wmi->reported_profile = PLATFORM_PROFILE_LAST;
-
-	for (guid = huawei_wmi_events_id_table; *guid->guid_string; guid++) {
-		if (!wmi_has_guid(guid->guid_string))
-			continue;
-
-		err = huawei_wmi_input_setup(&pdev->dev, guid->guid_string);
-		if (!err)
-			continue;
-
-		dev_err(&pdev->dev, "Failed to setup input on %s\n", guid->guid_string);
-		while (guid != huawei_wmi_events_id_table) {
-			guid--;
-			if (wmi_has_guid(guid->guid_string))
-				huawei_wmi_input_exit(&pdev->dev, guid->guid_string);
-		}
-		return err;
-	}
-
-	if (huawei_wmi->wdev) {
-		huawei_wmi_leds_setup(&pdev->dev);
-		huawei_wmi_fn_lock_setup(&pdev->dev);
-		huawei_wmi_battery_setup(&pdev->dev);
-		huawei_wmi_debugfs_setup(&pdev->dev);
-		huawei_wmi_profile_setup(huawei_wmi);
-	}
+	huawei->wdev = wdev;
+	huawei->dev = dev;
+	mutex_init(&huawei->wmi_lock);
+	huawei->reported_profile = PLATFORM_PROFILE_LAST;
 
+	dev_set_drvdata(&wdev->dev, huawei);
+	platform_set_drvdata(huawei_pdev, huawei);
+	huawei_wmi_leds_setup(dev);
+	huawei_wmi_fn_lock_setup(dev);
+	huawei_wmi_battery_setup(dev);
+	huawei_wmi_debugfs_setup(dev);
+	scoped_guard(mutex, &huawei_profile_event_lock)
+		huawei_profile_owner = huawei;
+	huawei_wmi_profile_setup(huawei);
 	return 0;
 }
 
-static void huawei_wmi_remove(struct platform_device *pdev)
+static void huawei_wmi_method_remove(struct wmi_device *wdev)
 {
-	const struct wmi_device_id *guid = huawei_wmi_events_id_table;
-
-	while (*guid->guid_string) {
-		if (wmi_has_guid(guid->guid_string))
-			huawei_wmi_input_exit(&pdev->dev, guid->guid_string);
-
-		guid++;
-	}
-
-	huawei_wmi_profile_exit(huawei_wmi);
-	if (huawei_wmi->wdev) {
-		huawei_wmi_debugfs_exit(&pdev->dev);
-		huawei_wmi_battery_exit(&pdev->dev);
-		huawei_wmi_fn_lock_exit(&pdev->dev);
-	}
+	struct huawei_wmi *huawei = dev_get_drvdata(&wdev->dev);
+
+	scoped_guard(mutex, &huawei_profile_event_lock)
+		huawei_profile_owner = NULL;
+	huawei_wmi_profile_exit(huawei);
+	huawei_wmi_debugfs_exit(huawei->dev);
+	huawei_wmi_battery_exit(huawei->dev);
+	huawei_wmi_fn_lock_exit(huawei->dev);
+	platform_set_drvdata(huawei_pdev, NULL);
 }
 
 /* CREM-WXX9 can leave Turbo during s2idle without a WMI event. */
@@ -1048,94 +1059,88 @@ static int huawei_wmi_resume(struct device *dev)
 
 static DEFINE_SIMPLE_DEV_PM_OPS(huawei_wmi_pm, NULL, huawei_wmi_resume);
 
-static struct platform_driver huawei_wmi_driver = {
-	.driver = {
-		.name = "huawei-wmi",
-		.pm = pm_sleep_ptr(&huawei_wmi_pm),
-	},
-	.probe = huawei_wmi_probe,
-	.remove = huawei_wmi_remove,
+static const struct wmi_device_id huawei_wmi_method_ids[] = {
+	{ HWMI_METHOD_GUID },
+	{}
 };
+MODULE_DEVICE_TABLE(wmi, huawei_wmi_method_ids);
 
-/*
- * Keep the platform device and its existing userspace paths on both
- * method-capable and older event-only machines.
- */
-static struct platform_device *legacy_pdev;
+static struct wmi_driver huawei_wmi_method_driver = {
+	.driver.name = "huawei-wmi-method",
+	.driver.pm = pm_sleep_ptr(&huawei_wmi_pm),
+	.id_table = huawei_wmi_method_ids,
+	.probe = huawei_wmi_method_probe,
+	.remove = huawei_wmi_method_remove,
+};
 
-static int huawei_wmi_method_probe(struct wmi_device *wdev, const void *context)
+static int huawei_wmi_probe(struct platform_device *pdev)
 {
-	struct platform_device *pdev;
+	int err;
 
-	pdev = platform_device_register_data(NULL, "huawei-wmi", PLATFORM_DEVID_NONE,
-					     &wdev, sizeof(wdev));
-	if (IS_ERR(pdev))
-		return PTR_ERR(pdev);
+	if (pdev != huawei_pdev)
+		return -ENODEV;
 
-	dev_set_drvdata(&wdev->dev, pdev);
-	return 0;
+	err = wmi_driver_register(&huawei_wmi_keyblock_driver);
+	if (err)
+		return err;
+
+	err = wmi_driver_register(&huawei_wmi_event_driver);
+	if (err) {
+		wmi_driver_unregister(&huawei_wmi_keyblock_driver);
+		return err;
+	}
+
+	/* Receive profile changes from the time the method driver takes its first sample. */
+	err = wmi_driver_register(&huawei_wmi_method_driver);
+	if (err) {
+		wmi_driver_unregister(&huawei_wmi_event_driver);
+		wmi_driver_unregister(&huawei_wmi_keyblock_driver);
+	}
+	return err;
 }
 
-static void huawei_wmi_method_remove(struct wmi_device *wdev)
+static void huawei_wmi_remove(struct platform_device *pdev)
 {
-	platform_device_unregister(dev_get_drvdata(&wdev->dev));
+	wmi_driver_unregister(&huawei_wmi_event_driver);
+	wmi_driver_unregister(&huawei_wmi_method_driver);
+	wmi_driver_unregister(&huawei_wmi_keyblock_driver);
 }
 
-static const struct wmi_device_id huawei_wmi_method_ids[] = {
-	{ HWMI_METHOD_GUID },
-	{ }
-};
-MODULE_DEVICE_TABLE(wmi, huawei_wmi_method_ids);
-
-static struct wmi_driver huawei_wmi_method_driver = {
-	.driver.name = "huawei-wmi-method",
-	.id_table = huawei_wmi_method_ids,
-	.probe = huawei_wmi_method_probe,
-	.remove = huawei_wmi_method_remove,
+static struct platform_driver huawei_wmi_driver = {
+	.driver.name = "huawei-wmi",
+	.probe = huawei_wmi_probe,
+	.remove = huawei_wmi_remove,
 };
 
-static __init int huawei_wmi_init(void)
+static int __init huawei_wmi_init(void)
 {
 	int err;
 
-	quirks = &quirk_unknown;
 	dmi_check_system(huawei_quirks);
 	if (battery_reset != -1)
 		quirks->battery_reset = battery_reset;
 	if (report_brightness != -1)
 		quirks->report_brightness = report_brightness;
 
-	err = platform_driver_register(&huawei_wmi_driver);
-	if (err)
-		return err;
+	huawei_pdev = platform_device_register_simple("huawei-wmi", PLATFORM_DEVID_NONE, NULL, 0);
+	if (IS_ERR(huawei_pdev))
+		return PTR_ERR(huawei_pdev);
 
-	if (wmi_has_guid(HWMI_METHOD_GUID)) {
-		err = wmi_driver_register(&huawei_wmi_method_driver);
-	} else {
-		legacy_pdev = platform_device_register_simple("huawei-wmi", PLATFORM_DEVID_NONE,
-							      NULL, 0);
-		err = PTR_ERR_OR_ZERO(legacy_pdev);
-	}
+	err = platform_driver_register(&huawei_wmi_driver);
 	if (err)
-		platform_driver_unregister(&huawei_wmi_driver);
-
+		platform_device_unregister(huawei_pdev);
 	return err;
 }
 
-static __exit void huawei_wmi_exit(void)
+static void __exit huawei_wmi_exit(void)
 {
-	if (legacy_pdev)
-		platform_device_unregister(legacy_pdev);
-	else
-		wmi_driver_unregister(&huawei_wmi_method_driver);
-
 	platform_driver_unregister(&huawei_wmi_driver);
+	platform_device_unregister(huawei_pdev);
 }
 
 module_init(huawei_wmi_init);
 module_exit(huawei_wmi_exit);
 
-MODULE_DEVICE_TABLE(wmi, huawei_wmi_events_id_table);
 MODULE_AUTHOR("Ayman Bagabas <ayman.bagabas@gmail.com>");
 MODULE_DESCRIPTION("Huawei WMI laptop extras driver");
 MODULE_LICENSE("GPL v2");
-- 
2.55.0

