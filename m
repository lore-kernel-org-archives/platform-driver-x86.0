Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797072596;
	b=f1FMD3hUwVcdQW/exSkvR8LAJB4mkEZFj/ts5lAqqkojzYIz7eVEysC1WodmbXvHuxKL
	 jkYfCfi2RbLScZxViZR803r3+WJG1LPILoiu4SNi0Qy13wRwyHIGep7Y6hYUZBt89BfHV
	 bHwnPot1Q8CVrxSsVY1Z5keTuA2s0Mh/woRCkVxm/UB2rUAL9Hscygha7wMFT0XKZWNSs
	 mz1W0PA3u+jvygtWiqwdN97U1Gyy8SNWDf5TYlnvLUZ6bjoHOLe+/cTdv1jl5XYRPSFz8
	 dPG1aBdKTrTjVaXwi6lPUyxM+fArSSy20mqAFnC6AEd/XjC/QPivmRsaOkXaaSDRjPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797072596;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bNWFML4rpH1QyYyfUGyGSaeyKZ5qo3dnkbajRTBVGak=;
	b=cfxcOJSMkP04oFSK6rASf9EXzvX35h5GFEyNE7L0nfv0nJEJkZvGwAtrYlk8bGvXFhI4
	 ga1Z/8ujU27vNj/eRvytfLEFr8uo7SUj3WoXa9pLi/oOg1leAOumbEGgmGtGOmoDnANEf
	 0e4Xg8iEVG3+Fm9yTc8O8EIKVYY2SJsHnec+dYsGUM22NnKR5GX3rnEC24NrKvMIhu5se
	 /0Lk4dS53elDUs9pUKrV68mSbFq8S5mDhUZTLwHIItWD9noQg2QY7XvWpvh1l/J32H6BH
	 Z3qGKioNQca5Z7mv0JY0RXoi67nMO3j0sE8zHhknMBo80J3N2IsCaRkHOONLcdo3CgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u41mQeL7;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A8F4606A325
	for <platform-driver-x86@vger.kernel.org>; Sat, 12 Dec 2026 10:49:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A8F4606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u41mQeL7
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c5552e47aa3so219789966b.3
        for <platform-driver-x86@vger.kernel.org>; Sat, 12 Dec 2026 02:49:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797072594; x=1797677394; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bNWFML4rpH1QyYyfUGyGSaeyKZ5qo3dnkbajRTBVGak=;
        b=u41mQeL7gGZtwRFlebhvAO6HcBCjgK9fkLqQo/9hEpqremoQdA+2zE8it81MCoMRwN
         7ZeESE6YmNwJBGRPB53Cfw0ctd+8c8v3dQA5cmtUfc/gaJ7UNzlL7GSXfE+GyLlhLMMI
         yWuhhno2erkE3A/7op0om08MGcrqAnRV8FXA+CxJMdiuX9K/oZXOzTloYNSchiZ/idP1
         zAEY9NTdFNVh8dQZz8biRX1rdVbD7+aZrl2uueUL8DulFDr2qs9Pz4BBZLySkjdcx0qs
         iLdWKGC1mln+5AQXXZhn/oClLTGLDVt8iaK4z1TulA8pU4GMKsRGmc3YnMsRrRyvjYnS
         NbKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797072594; x=1797677394;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bNWFML4rpH1QyYyfUGyGSaeyKZ5qo3dnkbajRTBVGak=;
        b=MIIRS2Yln3M3+UXv1iWjPHJdiaUnSSR3wyBwtwlFJp16+CFMk6pmCDTxc0U3VHHb/q
         K8J2zqYSWMMd7eUadJswduojlCeLGd55L+H9mDvSFYpt6JTg509Tk/kriwlFFQNJ1ekz
         p+82ZqvmZA4bHfNJN8zJkcKFjf4Yz6IdFkWa8jufbasvC/YmzlHcVkvjynXMPLyJZH2W
         I6BHdg19dHhZE53JEC5x3w1Js9JvUu2oJXtd0S6Jn4b7kozw8Ogqp8hj0tIVny93jkNO
         R5Z1l+UqVN4TEFoFylDaB9z/ZUAVUemtoXWVWJb3hAVORjoQHMeOu0FvJ9lEDQxTA3lE
         ca+A==
X-Forwarded-Encrypted: i=1; AL+hErFnCrxFCrt4ppkau+AWTYuy0Z9H45HUnsW5mqaycpXDIhPjU1GvE1u0cTdv17Ch3+SBwyA035TTUJaV+0xak6NTiCUK@vger.kernel.org
X-Gm-Message-State: APuU4Z9YwFGkZ9TDe5EFTZGss52WrJD6nKYzv/Uov76cWwOJgN3lU5YJ
	BPy9+IoYEqXFSsbY6Br2zHYnY57KJQWhawBdWtpznqJcQpkhCACHAaLX
X-Gm-Gg: AZFdTZdsPhX1iO3ywA4qNH190Kb8NkEghiJmMunzv3l+UJWuS7KK5Age4gZvcrhWZ5O
	MsWPkPDbCDuG+Iq/xzYp2Amt/ecgRxQXxfuDeEVmsT/EBqzteSOK5w/TAg8vyPyrBmu2TJwM2Mw
	Ke3RoW6d2mv+nJY8JVrx65dblb1t0Go+EPLlbfrqCblryAelDFjGYZeUQxRMi+M+Bq5ZsQbq6VI
	DVrOL3Z7IVS/nTxeRGeYbMtVTyrdD6SjdbkprBnegyUzUvLi9s2t0YjL/UQ8LNBqMRS39Hzl3cL
	cWO4cqdGLgprGmuYMjyhULADNuTBC7WGFSs42xipPnrM/f0CBoCTKH9K5MVL9rZLzm8MWP7rNGX
	mUGArVM1wnjTlY1kAV/cu0/FUFnscvkf7JZFQ08DXEtI0fQPCHtLCc/XSB2+gvh1umwafAEY6Sg
	+xsx7gkvgzF7C1R+vJ8FZ2/Pm+N73iJWm/7ZwyFapFotkQOA8QSyaLWr6RLzxqCXhGqsGBe4+re
	H9CjPZmWYPmVqv/AYh49bc9EhgJCER6DED1eimdgJBAsM0N+UWWvbK5+9zLK/CTidGPWn4KkQ3/
	YYwc6XYA69LJLMcRySYJHSJ5/RjZmeIO
X-Received: by 2002:a17:907:60ce:b0:c55:66c3:72 with SMTP id a640c23a62f3a-c55edb1a964mr65913066b.11.1797072593394;
        Sat, 12 Dec 2026 02:49:53 -0800 (PST)
Received: from ubuntu.lan ([91.122.61.222])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55de9c1b6dsm138575866b.4.2026.12.12.02.49.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:49:52 -0800 (PST)
From: yakovlevjunior@gmail.com
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Ayman Bagabas <ayman.bagabas@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>,
	=?UTF-8?q?Eren=20=C3=96zen?= <erenozen@protonmail.com>,
	Fuwei Xie <12313607@mail.sustech.edu.cn>,
	platform-driver-x86@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Denis Yakovlev <mfthesun@vivaldi.net>
Subject: [PATCH v4 2/4] platform/x86: huawei-wmi: add keyboard backlight LED and timeout
Date: Sat, 12 Dec 2026 13:49:48 +0300
Message-ID: <20261212104950.222459-1-yakovlevjunior@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261212080021.182584-1-mfthesun@vivaldi.net>
References: <20261212080021.182584-1-mfthesun@vivaldi.net>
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

