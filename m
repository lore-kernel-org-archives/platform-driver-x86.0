Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=93.77.172.85
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797089526;
	b=DBR9xBv3NYq2Uh9aOowN6VsgE7lvimb4DZ2Lzt8blSWznznYTz1ok0/WqwFtGpx6veGc
	 VcpK4hsmSxk0lAGB0O8icklpcDitiMNLvfOpkXYmBE+2kWm4wJ+pm7o7r5TdyWifkbrLh
	 xJdrTcLgKYA6qWdaO9Xsdzl0Ipy+gDukxkK+TxHrvqXNz0Puf0HowWI1/U/EBtabXoiqi
	 8fWMrqqGN1+7wvbyu+Ar7Bu34Al7Y++Wj7FCU0HQEpfnUk0Cba3DOh5cnreJKckafhMDb
	 UJVFD+jN/BTIOHZNQrE2S2JyGX4UTQjvcvmGzmP94GhuE+oXx5OuqT5RZCSXg7HzC+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797089526;
	h=DMARC-Filter:Received:Received:X-Yandex-Fwd:DKIM-Signature:From:To:
	 Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bNWFML4rpH1QyYyfUGyGSaeyKZ5qo3dnkbajRTBVGak=;
	b=r5AJLppb0c6uGSA0OZVvm5gnzXCwiUbg7kJBjKRWF+pOJPwRKbV1yPW93pNqMaKSTwYB
	 74dUdWye8yDQdL6nvV3JtGzrKNSsAxvJ8AdcRqJ6GDBoc79ewtBrdSbrOzm7MYwtfkY3D
	 HVQbxV6nEpH1N3GhXcDbaYwR9cMwisRUrIFOafpJQC2RRUV8U6LKWkRkux/qxHWeOxcYF
	 Z5EbsqXhd/tolb5okegnWv4dmVPlRXHdkTUvdUZUQ1Me0jFnXJV/1dN5b8DDGRWLBj2v9
	 Ly5zep6AVaky5ZfzCbYaUgow6SWAALxL0a0aVvd7Wh1fK6ej/T5ZWUz2xfkgfMLrVNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mfthesun.ru;
	spf=pass smtp.mailfrom=mfthesun.ru;
	dkim=pass header.d=mfthesun.ru header.i=@mfthesun.ru header.a=rsa-sha256 header.s=mail header.b=J85Cx+1u;
	arc=none smtp.remote-ip=93.77.172.85
Received: from forward500e.mail.yandex.net (forward500e.mail.yandex.net [93.77.172.85])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 066C1606A31A;
	Sat, 12 Dec 2026 15:32:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 066C1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mfthesun.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mfthesun.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mfthesun.ru header.i=@mfthesun.ru header.a=rsa-sha256 header.s=mail header.b=J85Cx+1u
Received: from mail-nwsmtp-smtp-production-main-38 (mail-nwsmtp-smtp-production-main-38.yp-c.yandex.net)
	by forward500e.mail.yandex.net (postfix) with ESMTPS id 4FF1CC0205;
	Sat, 12 Dec 2026 18:31:56 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-38 with ESMTPSA id qVX4M8aaO4Y0-eWOEIrwR;
	Sat, 12 Dec 2026 18:31:55 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mfthesun.ru; s=mail;
	t=1797089515; bh=bNWFML4rpH1QyYyfUGyGSaeyKZ5qo3dnkbajRTBVGak=;
	h=Message-ID:Date:In-Reply-To:Cc:Subject:References:To:From;
	b=J85Cx+1usKHE3zIXd3kUk+hwEYxjb0ltAmFhauU/QfaACED++k6TOxk2cm59x/ikT
	 2+Yb2d37QNUAs41WgdnylY+jR0FnJqroShCfl2mYX6Du+D1qQLS0y41jWODgW4xwnl
	 Y7qxuD3L292gdHZSbSJdZN3ZxvY0+ZplKhCrFLWY=
Authentication-Results: mail-nwsmtp-smtp-production-main-38; dkim=pass header.i=@mfthesun.ru
From: Denis Yakovlev <denis@mfthesun.ru>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Ayman Bagabas <ayman.bagabas@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>,
	=?UTF-8?q?Eren=20=C3=96zen?= <erenozen@protonmail.com>,
	Fuwei Xie <12313607@mail.sustech.edu.cn>,
	Nikita Dubrovskih <testname142@gmail.com>,
	platform-driver-x86@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Denis Yakovlev <mfthesun@vivaldi.net>
Subject: [PATCH v5 2/4] platform/x86: huawei-wmi: add keyboard backlight LED and timeout
Date: Sat, 12 Dec 2026 18:25:40 +0300
Message-ID: <20261212152542.309865-3-denis@mfthesun.ru>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261212152542.309865-1-denis@mfthesun.ru>
References: <20261212080021.182584-1-mfthesun@vivaldi.net>
 <20261212152542.309865-1-denis@mfthesun.ru>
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

Raw EC modes, including AUTO, are preserved across suspend/resume using
driver PM callbacks. The stop_timeout ABI accepts decimal values with
s/m/h/d suffixes and reads back in seconds with an s suffix.

Tested on HONOR MagicBook Pro 16 DRA-XX.

Signed-off-by: Denis Yakovlev <mfthesun@vivaldi.net>
---
 .../testing/sysfs-class-led-driver-huawei-wmi |  12 +
 drivers/platform/x86/huawei-wmi.c             | 340 +++++++++++++++++-
 2 files changed, 344 insertions(+), 8 deletions(-)
 create mode 100644 Documentation/ABI/testing/sysfs-class-led-driver-huawei-wmi

diff --git a/Documentation/ABI/testing/sysfs-class-led-driver-huawei-wmi b/Documentation/ABI/testing/sysfs-class-led-driver-huawei-wmi
new file mode 100644
index 000000000..11757daa7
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
+		with an optional suffix: 's' (seconds), 'm' (minutes),
+		'h' (hours), or 'd' (days). Values are parsed in decimal.
+		Writing 0 or 0s disables automatic turn-off. Reading returns
+		the timeout in seconds followed by 's' (for example, "30s").
+		Exposed only when the ACPI \GKBT and \SKBT methods are present.
diff --git a/drivers/platform/x86/huawei-wmi.c b/drivers/platform/x86/huawei-wmi.c
index 6671bdca1..19c3bcbf3 100644
--- a/drivers/platform/x86/huawei-wmi.c
+++ b/drivers/platform/x86/huawei-wmi.c
@@ -39,6 +39,10 @@ enum {
 	FN_LOCK_GET			= 0x00000604, /* \GFRS */
 	FN_LOCK_SET			= 0x00000704, /* \SFRS */
 	MICMUTE_LED_SET			= 0x00000b04, /* \SMLS */
+	KBDLIGHT_TIMEOUT_SET		= 0x00001106, /* \SKBT */
+	KBDLIGHT_TIMEOUT_GET		= 0x00001206, /* \GKBT */
+	KBDLIGHT_MODE_GET		= 0x00001306, /* \GKBM */
+	KBDLIGHT_MODE_SET		= 0x00001406, /* \SKBM */
 };
 
 union hwmi_arg {
@@ -65,9 +69,15 @@ struct huawei_wmi {
 
 	struct huawei_wmi_debug debug;
 	struct led_classdev cdev;
+	struct led_classdev kbd_cdev;
+	bool kbd_available;
+	bool kbd_suspended;
+	u8 kbd_saved_mode;
 	struct device *dev;
 
 	struct mutex wmi_lock;
+	/* Serializes keyboard backlight changes with suspend/resume. */
+	struct mutex kbd_lock;
 };
 
 static struct huawei_wmi *huawei_wmi;
@@ -94,6 +104,11 @@ static const struct key_entry huawei_wmi_keymap[] = {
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
@@ -311,6 +326,248 @@ static int huawei_wmi_micmute_led_set(struct led_classdev *led_cdev,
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
+	u8 ret[0x100] = { 0 };
+	int err;
+
+	err = huawei_wmi_cmd(KBDLIGHT_MODE_GET, ret, sizeof(ret));
+	if (err)
+		return err;
+
+	*mode = ret[1];
+	return 0;
+}
+
+static int huawei_wmi_kbd_mode_set(u8 mode)
+{
+	union hwmi_arg arg;
+
+	arg.cmd = KBDLIGHT_MODE_SET;
+	arg.args[2] = mode;
+	return huawei_wmi_cmd(arg.cmd, NULL, 0);
+}
+
+static enum led_brightness huawei_wmi_kbd_led_get(struct led_classdev *led_cdev)
+{
+	u8 mode;
+	int b;
+
+	if (huawei_wmi_kbd_mode_get(&mode))
+		return 0;
+
+	b = huawei_wmi_kbd_mode_to_brightness(mode);
+	return b < 0 ? 0 : b;
+}
+
+static int huawei_wmi_kbd_led_set(struct led_classdev *led_cdev,
+				  enum led_brightness brightness)
+{
+	static const u8 modes[] = {
+		HWMI_KBD_MODE_OFF, HWMI_KBD_MODE_LOW, HWMI_KBD_MODE_HIGH,
+	};
+	int err;
+
+	if (brightness >= ARRAY_SIZE(modes))
+		return -EINVAL;
+
+	mutex_lock(&huawei_wmi->kbd_lock);
+	if (huawei_wmi->kbd_suspended)
+		err = 0;
+	else
+		err = huawei_wmi_kbd_mode_set(modes[brightness]);
+	mutex_unlock(&huawei_wmi->kbd_lock);
+
+	return err;
+}
+
+static int huawei_wmi_kbd_timeout_get(u16 *seconds)
+{
+	u8 ret[0x100] = { 0 };
+	int err;
+
+	err = huawei_wmi_cmd(KBDLIGHT_TIMEOUT_GET, ret, sizeof(ret));
+	if (err)
+		return err;
+
+	*seconds = ret[1] | (ret[2] << 8);
+	return 0;
+}
+
+static int huawei_wmi_kbd_timeout_set(u16 seconds)
+{
+	union hwmi_arg arg;
+
+	arg.cmd = KBDLIGHT_TIMEOUT_SET;
+	arg.args[2] = seconds & 0xff;
+	arg.args[3] = (seconds >> 8) & 0xff;
+	return huawei_wmi_cmd(arg.cmd, NULL, 0);
+}
+
+static ssize_t stop_timeout_show(struct device *dev,
+				 struct device_attribute *attr, char *buf)
+{
+	u16 seconds = 0;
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
+	u32 seconds = 0;
+	size_t len = count;
+	u32 max;
+	int err;
+	size_t i;
+
+	if (len && buf[len - 1] == '\n')
+		len--;
+
+	if (len) {
+		switch (buf[len - 1]) {
+		case 's':
+			len--;
+			break;
+		case 'm':
+			multiplier = 60;
+			len--;
+			break;
+		case 'h':
+			multiplier = 3600;
+			len--;
+			break;
+		case 'd':
+			multiplier = 86400;
+			len--;
+			break;
+		}
+	}
+
+	if (!len)
+		return -EINVAL;
+
+	max = U16_MAX / multiplier;
+	for (i = 0; i < len; i++) {
+		u32 digit;
+
+		if (buf[i] < '0' || buf[i] > '9')
+			return -EINVAL;
+
+		digit = buf[i] - '0';
+		if (seconds > max / 10 ||
+		    (seconds == max / 10 && digit > max % 10))
+			return -ERANGE;
+		seconds = seconds * 10 + digit;
+	}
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
+	u8 mode = 0;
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
+
+	huawei->kbd_cdev.name = "platform::kbd_backlight";
+	huawei->kbd_cdev.max_brightness = 2;
+	huawei->kbd_cdev.brightness_set_blocking = huawei_wmi_kbd_led_set;
+	huawei->kbd_cdev.brightness_get = huawei_wmi_kbd_led_get;
+	huawei->kbd_cdev.flags = LED_BRIGHT_HW_CHANGED;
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
+	int b;
+
+	if (!huawei_wmi || !huawei_wmi->kbd_available)
+		return;
+
+	b = huawei_wmi_kbd_mode_to_brightness(modes[code - 0x2b1]);
+	if (b < 0)
+		return;
+
+	mutex_lock(&huawei_wmi->kbd_cdev.led_access);
+	huawei_wmi->kbd_cdev.brightness = b;
+	led_classdev_notify_brightness_hw_changed(&huawei_wmi->kbd_cdev, b);
+	mutex_unlock(&huawei_wmi->kbd_cdev.led_access);
+}
+
 static void huawei_wmi_leds_setup(struct device *dev)
 {
 	struct huawei_wmi *huawei = dev_get_drvdata(dev);
@@ -827,6 +1084,9 @@ static void huawei_wmi_process_key(struct input_dev *idev, int code)
 		kfree(response.pointer);
 	}
 
+	if (code >= 0x2b1 && code <= 0x2b4)
+		huawei_wmi_kbd_led_notify(code);
+
 	key = sparse_keymap_entry_from_scancode(idev, code);
 	if (!key) {
 		dev_info(&idev->dev, "Unknown key pressed, code: 0x%04x\n", code);
@@ -902,28 +1162,47 @@ static int huawei_wmi_probe(struct platform_device *pdev)
 	platform_set_drvdata(pdev, huawei_wmi);
 	huawei_wmi->dev = &pdev->dev;
 
+	if (wmi_has_guid(HWMI_METHOD_GUID)) {
+		mutex_init(&huawei_wmi->wmi_lock);
+		mutex_init(&huawei_wmi->kbd_lock);
+
+		huawei_wmi_leds_setup(&pdev->dev);
+		huawei_wmi_kbd_led_setup(&pdev->dev);
+		huawei_wmi_fn_lock_setup(&pdev->dev);
+		huawei_wmi_battery_setup(&pdev->dev);
+		huawei_wmi_debugfs_setup(&pdev->dev);
+	}
+
 	while (*guid->guid_string) {
 		if (wmi_has_guid(guid->guid_string)) {
 			err = huawei_wmi_input_setup(&pdev->dev, guid->guid_string);
 			if (err) {
 				dev_err(&pdev->dev, "Failed to setup input on %s\n", guid->guid_string);
-				return err;
+				goto err_input;
 			}
 		}
 
 		guid++;
 	}
 
-	if (wmi_has_guid(HWMI_METHOD_GUID)) {
-		mutex_init(&huawei_wmi->wmi_lock);
+	return 0;
 
-		huawei_wmi_leds_setup(&pdev->dev);
-		huawei_wmi_fn_lock_setup(&pdev->dev);
-		huawei_wmi_battery_setup(&pdev->dev);
-		huawei_wmi_debugfs_setup(&pdev->dev);
+err_input:
+	while (guid > huawei_wmi_events_id_table) {
+		guid--;
+		if (wmi_has_guid(guid->guid_string))
+			huawei_wmi_input_exit(&pdev->dev, guid->guid_string);
 	}
 
-	return 0;
+	huawei_wmi->kbd_available = false;
+
+	if (wmi_has_guid(HWMI_METHOD_GUID)) {
+		huawei_wmi_debugfs_exit(&pdev->dev);
+		huawei_wmi_battery_exit(&pdev->dev);
+		huawei_wmi_fn_lock_exit(&pdev->dev);
+	}
+
+	return err;
 }
 
 static void huawei_wmi_remove(struct platform_device *pdev)
@@ -937,6 +1216,8 @@ static void huawei_wmi_remove(struct platform_device *pdev)
 		guid++;
 	}
 
+	huawei_wmi->kbd_available = false;
+
 	if (wmi_has_guid(HWMI_METHOD_GUID)) {
 		huawei_wmi_debugfs_exit(&pdev->dev);
 		huawei_wmi_battery_exit(&pdev->dev);
@@ -944,9 +1225,52 @@ static void huawei_wmi_remove(struct platform_device *pdev)
 	}
 }
 
+static int huawei_wmi_suspend(struct device *dev)
+{
+	struct huawei_wmi *huawei = dev_get_drvdata(dev);
+	int err;
+
+	if (!huawei->kbd_available)
+		return 0;
+
+	mutex_lock(&huawei->kbd_lock);
+	err = huawei_wmi_kbd_mode_get(&huawei->kbd_saved_mode);
+	if (!err) {
+		huawei->kbd_suspended = true;
+		err = huawei_wmi_kbd_mode_set(HWMI_KBD_MODE_OFF);
+		if (err)
+			huawei->kbd_suspended = false;
+	}
+	mutex_unlock(&huawei->kbd_lock);
+
+	flush_work(&huawei->kbd_cdev.set_brightness_work);
+	return err;
+}
+
+static int huawei_wmi_resume(struct device *dev)
+{
+	struct huawei_wmi *huawei = dev_get_drvdata(dev);
+	int err;
+
+	if (!huawei->kbd_available)
+		return 0;
+
+	mutex_lock(&huawei->kbd_lock);
+	err = huawei_wmi_kbd_mode_set(huawei->kbd_saved_mode);
+	huawei->kbd_suspended = false;
+	mutex_unlock(&huawei->kbd_lock);
+
+	flush_work(&huawei->kbd_cdev.set_brightness_work);
+	return err;
+}
+
+static DEFINE_SIMPLE_DEV_PM_OPS(huawei_wmi_pm_ops,
+				huawei_wmi_suspend, huawei_wmi_resume);
+
 static struct platform_driver huawei_wmi_driver = {
 	.driver = {
 		.name = "huawei-wmi",
+		.pm = &huawei_wmi_pm_ops,
 	},
 	.probe = huawei_wmi_probe,
 	.remove = huawei_wmi_remove,
-- 
2.53.0

