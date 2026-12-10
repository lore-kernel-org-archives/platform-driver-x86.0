Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=31.209.137.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796929441;
	b=GlCtbDE3ylKSmmW8RMZOavJv2n5sIZDmWlUKKYqa1kCCvRPkSTzNKst6N7sXdPNyXUeg
	 fheLySqVU6k7m7L0fIvatrR7l5ChK5vIn+m+UegxVu09RTAk4wGZnzhIbDZvGEBT091lW
	 DaOqXtj0+LxnP1fkIVZY3f1IJvrsHJKTi6FHWYADhawZhJtUSo++UFe8XmWY0w5XZ5djF
	 6pdu3aojsvVlQWHCActJLEFCvchtDsxNxJ5qcQw2uAB0+1oIU2ncsho3SvP2B4KYDFTJs
	 5vgt9qn42E+s6BPWMYfOkgLvqbnElJgW0FZXeOmbe1a+x724dge5AJzZ5GrUeumw8Zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796929441;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Filter:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:Content-Transfer-Encoding;
	bh=ozYszzLZzWa3qh/AzG2vx/Chhgys50NiUr/fesjkIT8=;
	b=yBTtV6z29g2nT3KDsFgE3sLtdHtIp1kXQ5tH5l7tf+sQ7JLhwCYZ0qbTaux1tlN7YyOw
	 QQvDsTQiRf1A5CQXcdTV7h3dtipIRpkIQNzSWz0vnPu+o8kMSU0wdWH0gG11sgdecaj74
	 gpKeBxbqky7856WTE0EfW31JXjR1ttGNKwfvkWCaF0XmaR4ohNGzoeowthxmCd/hIt71y
	 mtC/4QKk9vcmisw1/X3cCSd7hHzzk0u5QKzMpUdHHG6Bsdzj54rK8OtLcqcTJGFjB5jie
	 WABbaLVwjRzcdG1OSk4YPd/jz2/vk8rRN/i+TIW4lQK6PuhgFDWqLmisacqnHdIXnfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=vivaldi.net;
	spf=pass smtp.mailfrom=vivaldi.net;
	dkim=pass header.d=vivaldi.net header.i=@vivaldi.net header.a=rsa-sha256 header.s=default header.b=H1luhUNW;
	arc=none smtp.remote-ip=31.209.137.12
Received: from smtp.vivaldi.net (smtp.vivaldi.net [31.209.137.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01D18606A33E
	for <platform-driver-x86@vger.kernel.org>; Thu, 10 Dec 2026 19:04:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01D18606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=vivaldi.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vivaldi.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vivaldi.net header.i=@vivaldi.net header.a=rsa-sha256 header.s=default header.b=H1luhUNW
Received: from localhost (localhost [127.0.0.1])
	by smtp.vivaldi.net (Postfix) with ESMTP id 04631FCE1C;
	Thu, 10 Dec 2026 19:03:51 +0000 (UTC)
X-Virus-Scanned: Debian amavis at smtp.vivaldi.net
Received: from smtp.vivaldi.net ([127.0.0.1])
 by localhost (mxo-1.viv.dc01 [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 25tcse37WpWl; Thu, 10 Dec 2026 19:03:48 +0000 (UTC)
DKIM-Filter: OpenDKIM Filter v2.11.0 smtp.vivaldi.net CBB50FCE11
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vivaldi.net;
	s=default; t=1796929428;
	bh=ozYszzLZzWa3qh/AzG2vx/Chhgys50NiUr/fesjkIT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=H1luhUNWoKpYpZX8j/6GHfgThyxw7tROR+lDA+cU42FUJLG85cRWRXD13INkgbByd
	 8bQRdxIeDsIuPSHTR/75Y+wYlv/MovGk2b1zE6CxHxHOokY5KfothKpSbhXU5q4TYt
	 9Tn+MOsC3Y9R8IzKKNHTd8UR2ck8ORJD/Q3zlUvkbAfMC2dlPtzewl+jjXmbQZnNe5
	 B7Cac+Z8xfOu9aHDjkveER9GK1SOcXU4rYrAGPs6G0+nIMOyq95iwAvusjD4KoOZ2K
	 PKytD7WtgKw9FcTuOwf0DByhNIkTB3wbMDV2/oEY4MhdXDOv3seh8U4Y1FgjchoHaE
	 4/LI5Rpfkq5cA==
From: Denis Yakovlev <mfthesun@vivaldi.net>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Ayman Bagabas <ayman.bagabas@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>,
	platform-driver-x86@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Denis Yakovlev <mfthesun@vivaldi.net>
Subject: [PATCH 5/5] platform/x86: huawei-wmi: add platform_profile support
Date: Thu, 10 Dec 2026 21:57:41 +0300
Message-ID: <20261210185741.22939-3-mfthesun@vivaldi.net>
In-Reply-To: <20261210185741.22939-1-mfthesun@vivaldi.net>
References: <20261210184549.20798-1-mfthesun@vivaldi.net>
 <20261210185741.22939-1-mfthesun@vivaldi.net>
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
 drivers/platform/x86/huawei-wmi.c | 91 +++++++++++++++++++++++++++++++
 2 files changed, 92 insertions(+)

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
index 20a3b8d1e..cfd03e9b6 100644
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
@@ -74,6 +77,7 @@ struct huawei_wmi {
 	struct led_classdev kbd_cdev;
 	bool kbd_available;
 	struct device *dev;
+	struct device *pp_dev;
 
 	struct mutex wmi_lock;
 };
@@ -100,6 +104,9 @@ static const struct key_entry huawei_wmi_keymap[] = {
 	{ KE_IGNORE, 0x293, { KEY_KBDILLUMTOGGLE } },
 	{ KE_IGNORE, 0x294, { KEY_KBDILLUMUP } },
 	{ KE_IGNORE, 0x295, { KEY_KBDILLUMUP } },
+	/* Performance mode changed by the EC (Fn+P): smart/performance */
+	{ KE_IGNORE, 0x2a0, { KEY_RESERVED } },
+	{ KE_IGNORE, 0x2a1, { KEY_RESERVED } },
 	/* Touchpad disabled by the EC, see 0x283 */
 	{ KE_KEY,    0x2a3, { KEY_TOUCHPAD_OFF } },
 	{ KE_KEY,    0x2a7, { KEY_REFRESH_RATE_TOGGLE } },
@@ -1035,6 +1042,8 @@ static void huawei_wmi_process_key(struct input_dev *idev, int code)
 
 	if (code >= 0x2b1 && code <= 0x2b4)
 		huawei_wmi_kbd_led_notify(code);
+	if ((code == 0x2a0 || code == 0x2a1) && huawei_wmi->pp_dev)
+		platform_profile_notify(huawei_wmi->pp_dev);
 
 	key = sparse_keymap_entry_from_scancode(idev, code);
 	if (!key) {
@@ -1177,6 +1186,87 @@ static void huawei_wmi_hwmon_setup(struct device *dev)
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
+	u8 ret[0x100] = { 0 };
+	struct device *pp;
+	int err;
+
+	if (!acpi_has_method(NULL, "\\STUB"))
+		return;
+
+	err = huawei_wmi_cmd(PERF_MODE_GET, ret, sizeof(ret));
+	if (err || (ret[1] != 0 && ret[1] != 1 && ret[1] != 3))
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
@@ -1212,6 +1302,7 @@ static int huawei_wmi_probe(struct platform_device *pdev)
 		huawei_wmi_fn_lock_setup(&pdev->dev);
 		huawei_wmi_battery_setup(&pdev->dev);
 		huawei_wmi_hwmon_setup(&pdev->dev);
+		huawei_wmi_pp_setup(&pdev->dev);
 		huawei_wmi_debugfs_setup(&pdev->dev);
 	}
 
-- 
2.53.0

