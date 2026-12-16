Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=31.44.14.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429093;
	b=axa/MthJkPx9WB8zgIKPrM1WY1+JcWSwpb3kx4SAax3mcWrlnsZxwgJuRjbcIU1XJiAv
	 VLeYoQddhB2eNaSDs/IfdZaNsE4BxIUHa1z+mVguZG4qv99l9ryBbMjLJ9iH9+582/RqU
	 s69mWmTBpcY+3pgeUUDdv4FFY+Kam6fuiZOt8fyCrr+UtMHI3qhyArwKnRsrxZE4cF8wy
	 8ie0FKiSJUepQmnT0lltqvOmAN21+XgGtouItCgKBULFnPcbzatvDc9bjUaVKcFjf3BS2
	 cVrS1nlHouGYCDpmxiURoIEH+LUuP1NlAHEsiMh8lfi6YKtXFArnAob23ma0XWAWK9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429093;
	h=DMARC-Filter:Received:Received:X-Yandex-Fwd:DKIM-Signature:From:To:
	 Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lbzU03DWgYHfBsejFGWoywX61E+AUGN0m6xNj1nQfD4=;
	b=21TbQBlFQ9c00Dey6FlWH/g/EAm3XytKN7josyW7h0I11SoWD+9p2Nbs3fTJL3GB/ft3
	 5kMkLDxbHXCuq8A3Vzp5BN8LjdUv+zQOjYlGfgc92GRSpAvGYLLp1tGFex2JQIF7jE3WV
	 QXNiHqORaPtiOdEVTMceAkiXfFyYqT33ZnYlLEVX6bm/skPIP97LjHFVzbsMI14JjkXpF
	 xH10uQAwOaclI1VLNttXbgSl+UPKO0blkdMOHaxRb4J6ZgXFk/N0NWt08assVGAXKRz1i
	 zAs3oAmsI+IJ5+Yz0O0MXkwI5F45HG2ei0guQe6wr6rwM8eQ4gnljPO/vFCv8l6eYgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mfthesun.ru;
	spf=pass smtp.mailfrom=mfthesun.ru;
	dkim=pass header.d=mfthesun.ru header.i=@mfthesun.ru header.a=rsa-sha256 header.s=mail header.b=G1abikoc;
	arc=none smtp.remote-ip=31.44.14.18
Received: from forward502d.mail.yandex.net (forward502d.mail.yandex.net [31.44.14.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ABA3606A31D;
	Wed, 16 Dec 2026 13:51:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6ABA3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mfthesun.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mfthesun.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mfthesun.ru header.i=@mfthesun.ru header.a=rsa-sha256 header.s=mail header.b=G1abikoc
Received: from mail-nwsmtp-smtp-production-main-84 (unknown)
	by forward502d.mail.yandex.net (postfix) with ESMTPS id 14A87C0295;
	Wed, 16 Dec 2026 16:51:30 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-84 with ESMTPSA id RpZS2nVXtqM0-WrTMApsa;
	Wed, 16 Dec 2026 16:51:28 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mfthesun.ru; s=mail;
	t=1797429089; bh=lbzU03DWgYHfBsejFGWoywX61E+AUGN0m6xNj1nQfD4=;
	h=Message-ID:Date:In-Reply-To:Cc:Subject:References:To:From;
	b=G1abikocfg8OP9wMxTRN4oye7tC+sleUIRs5zn4YwqaPYXcG8uX5BZJpU4rvH08By
	 +pTuIixF5jan2jp7Ongg1PMIgBgJ76HLGY8VOqI8Zv4iWmwiMicDuGraL0GkJ7NuQm
	 +2UVn9MAFBXWrrA55mXfL6ozZipuJwCxSlhVr2iQ=
Authentication-Results: mail-nwsmtp-smtp-production-main-84; dkim=pass header.i=@mfthesun.ru
From: Denis Yakovlev <denis@mfthesun.ru>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Ayman Bagabas <ayman.bagabas@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Fuwei Xie <12313607@mail.sustech.edu.cn>,
	Nikita Dubrovskih <testname142@gmail.com>,
	Cian Ruane <cian.ruane1@gmail.com>,
	platform-driver-x86@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Denis Yakovlev <mfthesun@vivaldi.net>
Subject: [PATCH v10 3/5] platform/x86: huawei-wmi: add keyboard backlight LED and timeout
Date: Wed, 16 Dec 2026 16:42:09 +0300
Message-ID: <20261216134211.61142-4-denis@mfthesun.ru>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216134211.61142-1-denis@mfthesun.ru>
References: <20261216134211.61142-1-denis@mfthesun.ru>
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

From: Denis Yakovlev <mfthesun@vivaldi.net>

HONOR MagicBook laptops such as the MagicBook Pro 16 (2024, DRA-XX)
control keyboard backlight via the HWMI methods \GKBM (0x1306), \SKBM
(0x1406), \GKBT (0x1206) and \SKBT (0x1106), and emit WMI events
0x2b1-0x2b4 when Fn+Space cycles modes (off, low, high, auto).

Extend huawei_wmi_kbd_backlight_setup() alongside the existing
\GLIV/\SLIV quirk path to register the platform::kbd_backlight LED class
device with max_brightness=2 (0=off, 1=low, 2=high) using
LED_BRIGHT_HW_CHANGED | LED_RETAIN_AT_SHUTDOWN when \GKBM/\SKBM are
present and report a known mode, and expose stop_timeout when \GKBT/\SKBT
are present.

The driver has no PM callbacks and leaves the EC state untouched during
suspend/resume and shutdown. The firmware preserves raw modes, including
AUTO, across s2idle. The stop_timeout ABI accepts decimal values with
s/m/h suffixes and reads back in seconds with an s suffix.

Tested on HONOR MagicBook Pro 16 DRA-XX, including HIGH, OFF and AUTO
across suspend/resume.

Signed-off-by: Denis Yakovlev <mfthesun@vivaldi.net>
---
 .../testing/sysfs-class-led-driver-huawei-wmi |  12 +
 drivers/platform/x86/huawei-wmi.c             | 253 +++++++++++++++++-
 2 files changed, 259 insertions(+), 6 deletions(-)
 create mode 100644 Documentation/ABI/testing/sysfs-class-led-driver-huawei-wmi

diff --git a/Documentation/ABI/testing/sysfs-class-led-driver-huawei-wmi b/Documentation/ABI/testing/sysfs-class-led-driver-huawei-wmi
new file mode 100644
index 000000000..dfeb0d53d
--- /dev/null
+++ b/Documentation/ABI/testing/sysfs-class-led-driver-huawei-wmi
@@ -0,0 +1,12 @@
+What:		/sys/class/leds/platform::kbd_backlight/stop_timeout
+Date:		December 2026
+KernelVersion:	7.5
+Contact:	platform-driver-x86@vger.kernel.org
+Description:
+		Read/write keyboard backlight auto-off timeout, provided by
+		the huawei-wmi driver. Accepted values are 0..65535 seconds,
+		with an optional suffix: 's' (seconds), 'm' (minutes), or
+		'h' (hours). Values are parsed in decimal.
+		Writing 0 or 0s disables automatic turn-off. Reading returns
+		the timeout in seconds followed by 's' (for example, "30s").
+		Exposed only when the ACPI \GKBT and \SKBT methods are present.
diff --git a/drivers/platform/x86/huawei-wmi.c b/drivers/platform/x86/huawei-wmi.c
index 1c7453890..fd7fdd77d 100644
--- a/drivers/platform/x86/huawei-wmi.c
+++ b/drivers/platform/x86/huawei-wmi.c
@@ -6,6 +6,7 @@
  */
 
 #include <linux/acpi.h>
+#include <linux/array_size.h>
 #include <linux/cleanup.h>
 #include <linux/debugfs.h>
 #include <linux/delay.h>
@@ -13,11 +14,15 @@
 #include <linux/input.h>
 #include <linux/input/sparse-keymap.h>
 #include <linux/leds.h>
+#include <linux/limits.h>
 #include <linux/module.h>
 #include <linux/mutex.h>
 #include <linux/platform_device.h>
 #include <linux/power_supply.h>
+#include <linux/sprintf.h>
+#include <linux/string.h>
 #include <linux/sysfs.h>
+#include <linux/unaligned.h>
 #include <linux/wmi.h>
 #include <acpi/battery.h>
 
@@ -44,8 +49,17 @@ enum {
 	MICMUTE_LED_SET			= 0x00000b04, /* \SMLS */
 	KBD_BACKLIGHT_GET		= 0x00000602, /* \GLIV */
 	KBD_BACKLIGHT_SET		= 0x00000702, /* \SLIV */
+	KBDLIGHT_TIMEOUT_SET		= 0x00001106, /* \SKBT */
+	KBDLIGHT_TIMEOUT_GET		= 0x00001206, /* \GKBT */
+	KBDLIGHT_MODE_GET		= 0x00001306, /* \GKBM */
+	KBDLIGHT_MODE_SET		= 0x00001406, /* \SKBM */
 };
 
+#define HWMI_KBD_EVENT_FIRST	0x2b1
+#define HWMI_KBD_EVENT_LAST	0x2b4
+#define HWMI_KBD_VALUE_OFFSET	1
+#define HWMI_KBD_ARG_OFFSET	2
+
 /* The EC stores the keyboard backlight level doubled: off/low/high = 0/2/4. */
 #define KBD_BACKLIGHT_MAX		2
 #define KBD_BACKLIGHT_STEP		2
@@ -79,6 +93,7 @@ struct huawei_wmi {
 	struct huawei_wmi_debug debug;
 	struct led_classdev cdev;
 	struct led_classdev kbd_cdev;
+	bool kbd_available;
 	struct device *dev;
 
 	struct mutex wmi_lock;
@@ -108,6 +123,11 @@ static const struct key_entry huawei_wmi_keymap[] = {
 	{ KE_IGNORE, 0x295, { KEY_KBDILLUMUP } },
 	/* Touchpad disabled by the EC, see 0x283 */
 	{ KE_KEY,    0x2a3, { KEY_TOUCHPAD_OFF } },
+	/* Keyboard backlight mode changed by the EC (Fn+Space) */
+	{ KE_IGNORE, 0x2b1, { KEY_KBDILLUMTOGGLE } },
+	{ KE_IGNORE, 0x2b2, { KEY_KBDILLUMTOGGLE } },
+	{ KE_IGNORE, 0x2b3, { KEY_KBDILLUMTOGGLE } },
+	{ KE_IGNORE, 0x2b4, { KEY_KBDILLUMTOGGLE } },
 	// Ignore Ambient Light Sensoring
 	{ KE_KEY,    0x2c1, { KEY_RESERVED } },
 	{ KE_END,	 0 }
@@ -375,22 +395,238 @@ static int huawei_wmi_kbd_backlight_set(struct led_classdev *led_cdev,
 	return huawei_wmi_cmd(arg.cmd, NULL, 0);
 }
 
-static void huawei_wmi_kbd_backlight_setup(struct device *dev)
+#define HWMI_KBD_MODE_OFF	0x02
+#define HWMI_KBD_MODE_LOW	0x03
+#define HWMI_KBD_MODE_HIGH	0x04
+#define HWMI_KBD_MODE_AUTO	0x10
+
+static int huawei_wmi_kbd_mode_to_brightness(u8 mode)
+{
+	switch (mode) {
+	case HWMI_KBD_MODE_OFF:
+		return 0;
+	case HWMI_KBD_MODE_LOW:
+	case HWMI_KBD_MODE_AUTO:
+		return 1;
+	case HWMI_KBD_MODE_HIGH:
+		return 2;
+	default:
+		return -EINVAL;
+	}
+}
+
+static int huawei_wmi_kbd_mode_get(u8 *mode)
+{
+	u8 ret[HWMI_BUF_SIZE] = {};
+	int err;
+
+	err = huawei_wmi_cmd(KBDLIGHT_MODE_GET, ret, sizeof(ret));
+	if (err)
+		return err;
+
+	*mode = ret[HWMI_KBD_VALUE_OFFSET];
+	return 0;
+}
+
+static int huawei_wmi_kbd_mode_set(u8 mode)
+{
+	union hwmi_arg arg;
+
+	arg.cmd = KBDLIGHT_MODE_SET;
+	arg.args[HWMI_KBD_ARG_OFFSET] = mode;
+	return huawei_wmi_cmd(arg.cmd, NULL, 0);
+}
+
+static enum led_brightness huawei_wmi_kbd_led_get(struct led_classdev *led_cdev)
+{
+	u8 mode;
+	int brightness;
+
+	if (huawei_wmi_kbd_mode_get(&mode))
+		return 0;
+
+	brightness = huawei_wmi_kbd_mode_to_brightness(mode);
+	return brightness < 0 ? 0 : brightness;
+}
+
+static int huawei_wmi_kbd_led_set(struct led_classdev *led_cdev,
+				  enum led_brightness brightness)
+{
+	static const u8 modes[] = {
+		HWMI_KBD_MODE_OFF, HWMI_KBD_MODE_LOW, HWMI_KBD_MODE_HIGH,
+	};
+
+	if (brightness >= ARRAY_SIZE(modes))
+		return -EINVAL;
+
+	return huawei_wmi_kbd_mode_set(modes[brightness]);
+}
+
+static int huawei_wmi_kbd_timeout_get(u16 *seconds)
+{
+	u8 ret[HWMI_BUF_SIZE] = {};
+	int err;
+
+	err = huawei_wmi_cmd(KBDLIGHT_TIMEOUT_GET, ret, sizeof(ret));
+	if (err)
+		return err;
+
+	*seconds = get_unaligned_le16(ret + HWMI_KBD_VALUE_OFFSET);
+	return 0;
+}
+
+static int huawei_wmi_kbd_timeout_set(u16 seconds)
+{
+	union hwmi_arg arg;
+
+	arg.cmd = KBDLIGHT_TIMEOUT_SET;
+	put_unaligned_le16(seconds, &arg.args[HWMI_KBD_ARG_OFFSET]);
+	return huawei_wmi_cmd(arg.cmd, NULL, 0);
+}
+
+static ssize_t stop_timeout_show(struct device *dev,
+				 struct device_attribute *attr, char *buf)
+{
+	u16 seconds;
+	int err;
+
+	err = huawei_wmi_kbd_timeout_get(&seconds);
+	if (err)
+		return err;
+
+	return sysfs_emit(buf, "%us\n", seconds);
+}
+
+static ssize_t stop_timeout_store(struct device *dev,
+				  struct device_attribute *attr,
+				  const char *buf, size_t count)
+{
+	u32 multiplier = 1;
+	u64 seconds;
+	char suffix;
+	int length;
+	int err;
+
+	err = sscanf(buf, "%llu%n %c%n", &seconds, &length, &suffix, &length);
+	if (err < 1)
+		return -EINVAL;
+
+	if (err > 1) {
+		switch (suffix) {
+		case 's':
+			break;
+		case 'm':
+			multiplier = 60;
+			break;
+		case 'h':
+			multiplier = 3600;
+			break;
+		default:
+			return -EINVAL;
+		}
+	}
+
+	if (strspn(buf + length, " \t\r\n") != strlen(buf + length))
+		return -EINVAL;
+
+	if (seconds > U16_MAX / multiplier)
+		return -ERANGE;
+
+	err = huawei_wmi_kbd_timeout_set(seconds * multiplier);
+	if (err)
+		return err;
+
+	return count;
+}
+
+static DEVICE_ATTR_RW(stop_timeout);
+
+static umode_t huawei_wmi_kbd_attr_is_visible(struct kobject *kobj,
+					      struct attribute *attr, int n)
+{
+	if (!acpi_has_method(NULL, "\\GKBT") || !acpi_has_method(NULL, "\\SKBT"))
+		return 0;
+
+	return attr->mode;
+}
+
+static struct attribute *huawei_wmi_kbd_attrs[] = {
+	&dev_attr_stop_timeout.attr,
+	NULL
+};
+
+static const struct attribute_group huawei_wmi_kbd_group = {
+	.is_visible = huawei_wmi_kbd_attr_is_visible,
+	.attrs = huawei_wmi_kbd_attrs,
+};
+
+static const struct attribute_group *huawei_wmi_kbd_groups[] = {
+	&huawei_wmi_kbd_group,
+	NULL
+};
+
+static void huawei_wmi_kbd_led_setup(struct device *dev)
 {
 	struct huawei_wmi *huawei = dev_get_drvdata(dev);
+	u8 mode;
+	int err;
 
-	if (!quirks || !quirks->kbd_backlight)
+	if (!acpi_has_method(NULL, "\\GKBM") || !acpi_has_method(NULL, "\\SKBM"))
 		return;
 
-	if (huawei_wmi_cmd(KBD_BACKLIGHT_GET, NULL, 0))
+	err = huawei_wmi_kbd_mode_get(&mode);
+	if (err || huawei_wmi_kbd_mode_to_brightness(mode) < 0)
 		return;
 
 	huawei->kbd_cdev.name = "platform::kbd_backlight";
 	huawei->kbd_cdev.max_brightness = KBD_BACKLIGHT_MAX;
-	huawei->kbd_cdev.brightness_get = &huawei_wmi_kbd_backlight_get;
-	huawei->kbd_cdev.brightness_set_blocking = &huawei_wmi_kbd_backlight_set;
+	huawei->kbd_cdev.brightness_set_blocking = huawei_wmi_kbd_led_set;
+	huawei->kbd_cdev.brightness_get = huawei_wmi_kbd_led_get;
+	huawei->kbd_cdev.flags = LED_BRIGHT_HW_CHANGED | LED_RETAIN_AT_SHUTDOWN;
+	huawei->kbd_cdev.groups = huawei_wmi_kbd_groups;
+
+	if (!devm_led_classdev_register(dev, &huawei->kbd_cdev))
+		huawei->kbd_available = true;
+}
+
+static void huawei_wmi_kbd_led_notify(int code)
+{
+	static const u8 modes[] = {
+		HWMI_KBD_MODE_OFF, HWMI_KBD_MODE_LOW,
+		HWMI_KBD_MODE_HIGH, HWMI_KBD_MODE_AUTO,
+	};
+	int brightness;
+
+	if (!huawei_wmi || !huawei_wmi->kbd_available)
+		return;
+
+	brightness = huawei_wmi_kbd_mode_to_brightness(modes[code - HWMI_KBD_EVENT_FIRST]);
+	if (brightness < 0)
+		return;
 
-	devm_led_classdev_register(dev, &huawei->kbd_cdev);
+	led_classdev_notify_brightness_hw_changed(&huawei_wmi->kbd_cdev, brightness);
+}
+
+static void huawei_wmi_kbd_backlight_setup(struct device *dev)
+{
+	struct huawei_wmi *huawei = dev_get_drvdata(dev);
+
+	huawei->kbd_available = false;
+
+	if (quirks && quirks->kbd_backlight) {
+		if (huawei_wmi_cmd(KBD_BACKLIGHT_GET, NULL, 0))
+			return;
+
+		huawei->kbd_cdev.name = "platform::kbd_backlight";
+		huawei->kbd_cdev.max_brightness = KBD_BACKLIGHT_MAX;
+		huawei->kbd_cdev.brightness_get = &huawei_wmi_kbd_backlight_get;
+		huawei->kbd_cdev.brightness_set_blocking = &huawei_wmi_kbd_backlight_set;
+
+		devm_led_classdev_register(dev, &huawei->kbd_cdev);
+		return;
+	}
+
+	huawei_wmi_kbd_led_setup(dev);
 }
 
 /* Battery protection */
@@ -895,6 +1131,9 @@ static void huawei_wmi_process_key(struct input_dev *idev, int code)
 		kfree(response.pointer);
 	}
 
+	if (code >= HWMI_KBD_EVENT_FIRST && code <= HWMI_KBD_EVENT_LAST)
+		huawei_wmi_kbd_led_notify(code);
+
 	key = sparse_keymap_entry_from_scancode(idev, code);
 	if (!key) {
 		dev_info(&idev->dev, "Unknown key pressed, code: 0x%04x\n", code);
@@ -1003,6 +1242,7 @@ static int huawei_wmi_probe(struct platform_device *pdev)
 	}
 
 	if (has_method_guid) {
+		huawei_wmi->kbd_available = false;
 		huawei_wmi_debugfs_exit(&pdev->dev);
 		huawei_wmi_battery_exit(&pdev->dev);
 		huawei_wmi_fn_lock_exit(&pdev->dev);
@@ -1023,6 +1263,7 @@ static void huawei_wmi_remove(struct platform_device *pdev)
 	}
 
 	if (wmi_has_guid(HWMI_METHOD_GUID)) {
+		huawei_wmi->kbd_available = false;
 		huawei_wmi_debugfs_exit(&pdev->dev);
 		huawei_wmi_battery_exit(&pdev->dev);
 		huawei_wmi_fn_lock_exit(&pdev->dev);
-- 
2.53.0

