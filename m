Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=93.77.172.86
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797399623;
	b=VrJG/tYyRJtP6hitJ12ybjPaZAxcRkzh+EoeP3hW84HUmxBHHPtMT771W2mydalt8xa0
	 wYbv+XCc8bKDp7/xLhfpYXH18EYRMowd7xmsqRt7SmTkdm4aiBA/1ZNFOAs7N6ASFREaX
	 4mqZ6ooCsvD63uyytbS5cCeWlN8X/zYbSgKDs7iXpYJJskXxXUcoSl48RefJiZpzjk/Qz
	 yCK3bk8T2emjZuLhpWzcb2dZyRqQlEUHBgVmfibCj1URod2j1L4UgxCpfobt/yY6MZyj7
	 LR84bzMUvwiZZcMFKceVEad4xXlFcgUFDMhdArY/hyrRa0bbIi48Zq7+csCzytBc+yA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797399623;
	h=DMARC-Filter:Received:Received:X-Yandex-Fwd:DKIM-Signature:From:To:
	 Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0l0rCohtXatspHIDy3D9avIrUe8VfkCPBhaf/jSvA70=;
	b=t8NesnmJ9xRPtoVpeo81WYePwwco38GcvJnPBKyZZEXAbA/vFsWBKr37zvlVsCo1hOfu
	 eIa0hRGopCMaglmoxB5u1IUDWCYoRrjOhgi4sR+aQoKmmhXkNN+MbRslQ2GJK0y8HR/1V
	 pez+Ty3zp8Ba3ih9urHW0j38TL2yMTJu+tgrHAZSm6TaQab6o0eKtNW8ilMieRVOq2zZi
	 5Qoc9f1iEOHVKTjonHt/rVy5Sa6CgzudCbw0/bzzCW21UZgKwXTQYI8aUFRBN8AwlYecG
	 /WcRFLLqp25Pn5sFaZuwUpqYf2iuDKgHIhZyn8huqeSFS5s+Imj03vkr8MWF8dnWGBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mfthesun.ru;
	spf=pass smtp.mailfrom=mfthesun.ru;
	dkim=pass header.d=mfthesun.ru header.i=@mfthesun.ru header.a=rsa-sha256 header.s=mail header.b=DMyXmi4Z;
	arc=none smtp.remote-ip=93.77.172.86
Received: from forward501e.mail.yandex.net (forward501e.mail.yandex.net [93.77.172.86])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1D54606A31D;
	Wed, 16 Dec 2026 05:40:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1D54606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mfthesun.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mfthesun.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mfthesun.ru header.i=@mfthesun.ru header.a=rsa-sha256 header.s=mail header.b=DMyXmi4Z
Received: from mail-nwsmtp-smtp-production-main-51 (mail-nwsmtp-smtp-production-main-51.yp-c.yandex.net)
	by forward501e.mail.yandex.net (postfix) with ESMTPS id 51129C00ED;
	Wed, 16 Dec 2026 08:40:15 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-51 with ESMTPSA id BeRc2GOcuiE0-RcrX8IuF;
	Wed, 16 Dec 2026 08:40:14 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mfthesun.ru; s=mail;
	t=1797399614; bh=0l0rCohtXatspHIDy3D9avIrUe8VfkCPBhaf/jSvA70=;
	h=Message-ID:Date:In-Reply-To:Cc:Subject:References:To:From;
	b=DMyXmi4ZBqN4vnDaN7j3syJ+ftLBDKgGGnZD1ujW1YnejVd1sB8UApyMuhjZ4KGJV
	 YQ2sQOPiNPfd0GPP++jyGBiVf1RDcgJI6AXaDyvC2lYzTlLwq0d9ry0jTaTH/86Y22
	 FIJwZU2aRwH9tsIvR5SGD+/yDrXmmnfcKd2ehiOg=
Authentication-Results: mail-nwsmtp-smtp-production-main-51; dkim=pass header.i=@mfthesun.ru
From: Denis Yakovlev <denis@mfthesun.ru>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Ayman Bagabas <ayman.bagabas@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Fuwei Xie <12313607@mail.sustech.edu.cn>,
	Nikita Dubrovskih <testname142@gmail.com>,
	platform-driver-x86@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Denis Yakovlev <mfthesun@vivaldi.net>
Subject: [PATCH v9 3/5] platform/x86: huawei-wmi: add keyboard backlight LED and timeout
Date: Wed, 16 Dec 2026 08:30:51 +0300
Message-ID: <20261216053053.22756-4-denis@mfthesun.ru>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216053053.22756-1-denis@mfthesun.ru>
References: <20261216053053.22756-1-denis@mfthesun.ru>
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

Register a platform::kbd_backlight LED class device with max_brightness=2
(0=off, 1=low, 2=high) using LED_BRIGHT_HW_CHANGED when \GKBM/\SKBM
are present and report a known mode, and expose stop_timeout when
\GKBT/\SKBT are present.

The driver has no PM callbacks and leaves the EC state untouched during
suspend/resume. The firmware preserves raw modes, including AUTO, across
s2idle. The stop_timeout ABI accepts decimal values with s/m/h suffixes
and reads back in seconds with an s suffix.

Tested on HONOR MagicBook Pro 16 DRA-XX, including HIGH, OFF and AUTO
across suspend/resume.

Signed-off-by: Denis Yakovlev <mfthesun@vivaldi.net>
---
 .../testing/sysfs-class-led-driver-huawei-wmi |  12 +
 drivers/platform/x86/huawei-wmi.c             | 242 ++++++++++++++++++
 2 files changed, 254 insertions(+)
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
index 91261dad5..bb01eabcf 100644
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
 
@@ -39,8 +44,17 @@ enum {
 	FN_LOCK_GET			= 0x00000604, /* \GFRS */
 	FN_LOCK_SET			= 0x00000704, /* \SFRS */
 	MICMUTE_LED_SET			= 0x00000b04, /* \SMLS */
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
 union hwmi_arg {
 	u64 cmd;
 	u8 args[8];
@@ -65,6 +79,8 @@ struct huawei_wmi {
 
 	struct huawei_wmi_debug debug;
 	struct led_classdev cdev;
+	struct led_classdev kbd_cdev;
+	bool kbd_available;
 	struct device *dev;
 
 	struct mutex wmi_lock;
@@ -94,6 +110,11 @@ static const struct key_entry huawei_wmi_keymap[] = {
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
@@ -311,6 +332,219 @@ static int huawei_wmi_micmute_led_set(struct led_classdev *led_cdev,
 	}
 }
 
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
+	u8 ret[0x100] = {};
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
+	u8 ret[0x100] = {};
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
+{
+	struct huawei_wmi *huawei = dev_get_drvdata(dev);
+	u8 mode;
+	int err;
+
+	huawei->kbd_available = false;
+
+	if (!acpi_has_method(NULL, "\\GKBM") || !acpi_has_method(NULL, "\\SKBM"))
+		return;
+
+	err = huawei_wmi_kbd_mode_get(&mode);
+	if (err || huawei_wmi_kbd_mode_to_brightness(mode) < 0)
+		return;
+	huawei->kbd_cdev.name = "platform::kbd_backlight";
+	huawei->kbd_cdev.max_brightness = 2;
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
+
+	led_classdev_notify_brightness_hw_changed(&huawei_wmi->kbd_cdev, brightness);
+}
+
 static void huawei_wmi_leds_setup(struct device *dev)
 {
 	struct huawei_wmi *huawei = dev_get_drvdata(dev);
@@ -827,6 +1061,9 @@ static void huawei_wmi_process_key(struct input_dev *idev, int code)
 		kfree(response.pointer);
 	}
 
+	if (code >= HWMI_KBD_EVENT_FIRST && code <= HWMI_KBD_EVENT_LAST)
+		huawei_wmi_kbd_led_notify(code);
+
 	key = sparse_keymap_entry_from_scancode(idev, code);
 	if (!key) {
 		dev_info(&idev->dev, "Unknown key pressed, code: 0x%04x\n", code);
@@ -906,6 +1143,7 @@ static int huawei_wmi_probe(struct platform_device *pdev)
 		mutex_init(&huawei_wmi->wmi_lock);
 
 		huawei_wmi_leds_setup(&pdev->dev);
+		huawei_wmi_kbd_led_setup(&pdev->dev);
 		huawei_wmi_fn_lock_setup(&pdev->dev);
 		huawei_wmi_battery_setup(&pdev->dev);
 		huawei_wmi_debugfs_setup(&pdev->dev);
@@ -932,6 +1170,8 @@ static int huawei_wmi_probe(struct platform_device *pdev)
 			huawei_wmi_input_exit(&pdev->dev, guid->guid_string);
 	}
 
+	huawei_wmi->kbd_available = false;
+
 	if (wmi_has_guid(HWMI_METHOD_GUID)) {
 		huawei_wmi_debugfs_exit(&pdev->dev);
 		huawei_wmi_battery_exit(&pdev->dev);
@@ -952,6 +1192,8 @@ static void huawei_wmi_remove(struct platform_device *pdev)
 		guid++;
 	}
 
+	huawei_wmi->kbd_available = false;
+
 	if (wmi_has_guid(HWMI_METHOD_GUID)) {
 		huawei_wmi_debugfs_exit(&pdev->dev);
 		huawei_wmi_battery_exit(&pdev->dev);
-- 
2.53.0

