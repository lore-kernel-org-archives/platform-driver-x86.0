Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=31.209.137.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797021005;
	b=gcYzfQ7AhpljOWyS7QHr5tK3MOnBujBh2QSwI2jwmiP13DgnpWLzzayyNjt444kXgH2G
	 Dsjcj25WNCq/ncxBxq672CzJP5jMgvoZ6KBRgDK9n4D49MfuFXxNanEUwJUEzT2LiiP14
	 afdOV/VWtFYIUF2jplvUIG+o1/T9zpK4U2NSyvM9aTqb1b7yPIdmZTwamw4Z+RFsKx/Oy
	 +SrQs9/3XryHG/dguthOCtCaQVVL3t9U7Pic1JhjVwVVEG8nB4TcwWt3wMKwb2TUxaYBE
	 ycOXHqLgyAVR8jPFP8JOt0BpKwWhqFSTAbmWO/MtbQD8Hc7HPaeTrOumZK79AkOw6NQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797021005;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Filter:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:Content-Transfer-Encoding;
	bh=bOHiQF1SKNyazS1NSCQsNiC5IILdyEJTtJ2VWaWCfog=;
	b=5pIlLx2zlGRNV0BgAW/QNQ/LhjjJOdJXOq2mdCG5Tw5/fJrP8lATO+cYmH5ipQGJqOQx
	 AIxFOgoOlQD4QTAa24ZlEyoNpsEdGcim5rKVv9uuZKJmIi+j6C2Qd/7SblkPoDeiemm0t
	 sdF13A793YWJDsbb5rCknGBzc24wVvGY1EGudlzIhU5zZF1CZZ7IahVFUYD+bVXdqRMTj
	 EgivJj3Grs7x+9I+47/+sKSnhLFkrRU1luGflPndfmBjumW1z3Br3vAQUdXVaj1abzZCZ
	 40qmEKLQR5J5oWGsmalakmrEoW5hACw2WyeQsaKDndF3MbFNzH4s+KYv4oN3R+xKW5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=vivaldi.net;
	spf=pass smtp.mailfrom=vivaldi.net;
	dkim=pass header.d=vivaldi.net header.i=@vivaldi.net header.a=rsa-sha256 header.s=default header.b=PY4dsPSU;
	arc=none smtp.remote-ip=31.209.137.12
Received: from smtp.vivaldi.net (smtp.vivaldi.net [31.209.137.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B50C1606A325
	for <platform-driver-x86@vger.kernel.org>; Fri, 11 Dec 2026 20:30:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B50C1606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=vivaldi.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vivaldi.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vivaldi.net header.i=@vivaldi.net header.a=rsa-sha256 header.s=default header.b=PY4dsPSU
Received: from localhost (localhost [127.0.0.1])
	by smtp.vivaldi.net (Postfix) with ESMTP id 75FF8FCC45;
	Fri, 11 Dec 2026 20:29:55 +0000 (UTC)
X-Virus-Scanned: Debian amavis at smtp.vivaldi.net
Received: from smtp.vivaldi.net ([127.0.0.1])
 by localhost (mxo-1.viv.dc01 [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JwA-FeqPnxHE; Fri, 11 Dec 2026 20:29:53 +0000 (UTC)
DKIM-Filter: OpenDKIM Filter v2.11.0 smtp.vivaldi.net 7A6B6FC306
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vivaldi.net;
	s=default; t=1797020993;
	bh=bOHiQF1SKNyazS1NSCQsNiC5IILdyEJTtJ2VWaWCfog=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=PY4dsPSUuTbeuQJtWdseRZVHXU3ZVy1NWrGxplB6ypS1eOIKcxaEDEYyPnXTmcnei
	 49cGJGPGQDarMdDxdGTACcBxKcQ223Gn3rJGToOp7rO0biMyh3UlncwlxGggFLAwKy
	 fmOBhkv8cwjISl1DSEk6TrDsyQeU4H9xwpi1ZeAV6cdV0rsO/m/qhvdqyapgrQ5O7h
	 IT+9lIHErO3m3DY7k+aia2UbRyBQ6CDk1s9pcwEWIWSY3ty8RTQOFAoGx3K97ynJjI
	 xYx80m6t1rgTyYoGdfFJbAtuCuPIeU1+x2flNHPyY/BHX2SUYl3TqGSXNW2xxnqzty
	 76soAy9qNdb6A==
From: Denis Yakovlev <mfthesun@vivaldi.net>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Ayman Bagabas <ayman.bagabas@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>,
	platform-driver-x86@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Denis Yakovlev <mfthesun@vivaldi.net>
Subject: [PATCH v2 5/5] platform/x86: huawei-wmi: add platform_profile support
Date: Fri, 11 Dec 2026 23:14:35 +0300
Message-ID: <20261211201436.79072-6-mfthesun@vivaldi.net>
In-Reply-To: <20261211201436.79072-1-mfthesun@vivaldi.net>
References: <20261210184549.20798-1-mfthesun@vivaldi.net>
 <20261211201436.79072-1-mfthesun@vivaldi.net>
Content-Transfer-Encoding: 8bit
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list

On HONOR MagicBook laptops that expose ACPI \STUB and support HWMI
commands 0x0E04 (get) and 0x0F04 (set), the embedded controller manages
Smart (0), Performance (1), and Hunter (3) thermal/power profiles.

Register a platform_profile handler ("huawei-wmi") supporting
balanced (0) and performance (1, also reading 3 as performance) when
\STUB is present and 0x0E04 returns a recognized mode. Also handle
Fn+P EC events 0x2a0 (Smart) and 0x2a1 (Performance) via
platform_profile_notify().

Tested on HONOR MagicBook Pro 16 DRA-XX.

Signed-off-by: Denis Yakovlev <mfthesun@vivaldi.net>
---
 drivers/platform/x86/Kconfig      |  1 +
 drivers/platform/x86/huawei-wmi.c | 95 +++++++++++++++++++++++++++++++
 2 files changed, 96 insertions(+)

diff --git a/drivers/platform/x86/Kconfig b/drivers/platform/x86/Kconfig
index 4e563c4be..b961d3f99 100644
--- a/drivers/platform/x86/Kconfig
+++ b/drivers/platform/x86/Kconfig
@@ -26,6 +26,7 @@ config HUAWEI_WMI
 	select INPUT_SPARSEKMAP
 	select LEDS_CLASS
 	select NEW_LEDS
+	select ACPI_PLATFORM_PROFILE
 	help
 	  This driver provides support for Huawei WMI hotkeys, battery charge
 	  control, fn-lock, mic-mute LED, and other extra features.
diff --git a/drivers/platform/x86/huawei-wmi.c b/drivers/platform/x86/huawei-wmi.c
index 02f2ecb0f..d2b296fb6 100644
--- a/drivers/platform/x86/huawei-wmi.c
+++ b/drivers/platform/x86/huawei-wmi.c
@@ -17,6 +17,7 @@
 #include <linux/module.h>
 #include <linux/mutex.h>
 #include <linux/platform_device.h>
+#include <linux/platform_profile.h>
 #include <linux/power_supply.h>
 #include <linux/sysfs.h>
 #include <linux/wmi.h>
@@ -41,6 +42,8 @@ enum {
 	FN_LOCK_SET			= 0x00000704, /* \SFRS */
 	FAN_SPEED_GET			= 0x00000802, /* \GFNS */
 	MICMUTE_LED_SET			= 0x00000b04, /* \SMLS */
+	PERF_MODE_GET			= 0x00000e04, /* \STUB */
+	PERF_MODE_SET			= 0x00000f04, /* \STUB */
 	KBDLIGHT_TIMEOUT_SET		= 0x00001106, /* \SKBT */
 	KBDLIGHT_TIMEOUT_GET		= 0x00001206, /* \GKBT */
 	KBDLIGHT_MODE_GET		= 0x00001306, /* \GKBM */
@@ -76,6 +79,7 @@ struct huawei_wmi {
 	bool kbd_available;
 	u8 kbd_saved_mode;
 	struct device *dev;
+	struct device *pp_dev;
 
 	struct mutex wmi_lock;
 };
@@ -102,6 +106,9 @@ static const struct key_entry huawei_wmi_keymap[] = {
 	{ KE_IGNORE, 0x293, { KEY_KBDILLUMTOGGLE } },
 	{ KE_IGNORE, 0x294, { KEY_KBDILLUMUP } },
 	{ KE_IGNORE, 0x295, { KEY_KBDILLUMUP } },
+	/* Performance mode changed by the EC (Fn+P): smart/performance */
+	{ KE_IGNORE, 0x2a0, { KEY_RESERVED } },
+	{ KE_IGNORE, 0x2a1, { KEY_RESERVED } },
 	/* Touchpad disabled by the EC, see 0x283 */
 	{ KE_KEY,    0x2a3, { KEY_TOUCHPAD_OFF } },
 	{ KE_KEY,    0x2a7, { KEY_REFRESH_RATE_TOGGLE } },
@@ -1090,6 +1097,8 @@ static void huawei_wmi_process_key(struct input_dev *idev, int code)
 
 	if (code >= 0x2b1 && code <= 0x2b4)
 		huawei_wmi_kbd_led_notify(code);
+	if ((code == 0x2a0 || code == 0x2a1) && huawei_wmi->pp_dev)
+		platform_profile_notify(huawei_wmi->pp_dev);
 
 	key = sparse_keymap_entry_from_scancode(idev, code);
 	if (!key) {
@@ -1250,6 +1259,89 @@ static void huawei_wmi_hwmon_setup(struct device *dev)
 			 PTR_ERR(hwmon));
 }
 
+/* Platform profile (\STUB / 0x0E04 get, 0x0F04 set) */
+
+static int huawei_wmi_pp_probe(void *drvdata, unsigned long *choices)
+{
+	set_bit(PLATFORM_PROFILE_BALANCED, choices);
+	set_bit(PLATFORM_PROFILE_PERFORMANCE, choices);
+	return 0;
+}
+
+static int huawei_wmi_pp_get(struct device *dev,
+			     enum platform_profile_option *profile)
+{
+	u8 ret[0x100] = { 0 };
+	int err;
+
+	err = huawei_wmi_cmd(PERF_MODE_GET, ret, sizeof(ret));
+	if (err)
+		return err;
+
+	switch (ret[1]) {
+	case 0:
+		*profile = PLATFORM_PROFILE_BALANCED;
+		break;
+	case 1:
+	case 3:
+		*profile = PLATFORM_PROFILE_PERFORMANCE;
+		break;
+	default:
+		return -EINVAL;
+	}
+
+	return 0;
+}
+
+static int huawei_wmi_pp_set(struct device *dev,
+			     enum platform_profile_option profile)
+{
+	u64 mode;
+
+	switch (profile) {
+	case PLATFORM_PROFILE_BALANCED:
+		mode = 0;
+		break;
+	case PLATFORM_PROFILE_PERFORMANCE:
+		mode = 1;
+		break;
+	default:
+		return -EOPNOTSUPP;
+	}
+
+	return huawei_wmi_cmd(PERF_MODE_SET | (mode << 16), NULL, 0);
+}
+
+static const struct platform_profile_ops huawei_wmi_pp_ops = {
+	.probe = huawei_wmi_pp_probe,
+	.profile_get = huawei_wmi_pp_get,
+	.profile_set = huawei_wmi_pp_set,
+};
+
+static void huawei_wmi_pp_setup(struct device *dev)
+{
+	enum platform_profile_option profile;
+	struct device *pp;
+	int err;
+
+	huawei_wmi->pp_dev = NULL;
+
+	if (!acpi_has_method(NULL, "\\STUB"))
+		return;
+
+	err = huawei_wmi_pp_get(dev, &profile);
+	if (err)
+		return;
+
+	pp = devm_platform_profile_register(dev, "huawei-wmi", huawei_wmi,
+					    &huawei_wmi_pp_ops);
+	if (IS_ERR(pp))
+		dev_warn(dev, "Failed to register platform_profile: %ld\n",
+			 PTR_ERR(pp));
+	else
+		huawei_wmi->pp_dev = pp;
+}
+
 /* Huawei driver */
 
 static const struct wmi_device_id huawei_wmi_events_id_table[] = {
@@ -1274,6 +1366,7 @@ static int huawei_wmi_probe(struct platform_device *pdev)
 		huawei_wmi_fn_lock_setup(&pdev->dev);
 		huawei_wmi_battery_setup(&pdev->dev);
 		huawei_wmi_hwmon_setup(&pdev->dev);
+		huawei_wmi_pp_setup(&pdev->dev);
 		huawei_wmi_debugfs_setup(&pdev->dev);
 	}
 
@@ -1299,6 +1392,7 @@ static int huawei_wmi_probe(struct platform_device *pdev)
 	}
 
 	huawei_wmi->kbd_available = false;
+	huawei_wmi->pp_dev = NULL;
 
 	if (wmi_has_guid(HWMI_METHOD_GUID)) {
 		huawei_wmi_debugfs_exit(&pdev->dev);
@@ -1321,6 +1415,7 @@ static void huawei_wmi_remove(struct platform_device *pdev)
 	}
 
 	huawei_wmi->kbd_available = false;
+	huawei_wmi->pp_dev = NULL;
 
 	if (wmi_has_guid(HWMI_METHOD_GUID)) {
 		huawei_wmi_debugfs_exit(&pdev->dev);
-- 
2.53.0

