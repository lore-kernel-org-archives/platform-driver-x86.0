Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797536565;
	b=5IaUhL03qFnuSoiSjcvh3CFbcJXpLcc5SiKALTkDOHHGJSq9jR33v4WVT3c5/9iGXRBE
	 PTpwplG6v4reXvlfVAC+Ii5wdAZ4uV796F9LRFu7ws8JkIQ/EmiVZ3oZ9kmDmo1EPNE80
	 PUR634QO+aI5R9YquM2f5toZBzTczKfoY31cCgLDOSv6l9QkdTNwDTpVXN8e/jUvAkLCt
	 AS3hqXcd0pXsgkUqTmhcPzfQSaWe5HaWUUd/SMmDU1QytiQ/ujouTSVlhNQ026lsZrEU0
	 phSdW8KFdIkPJwrU8rKHmL956SZuCCmN+TTS6OByZ660AzWs8Ja2jjNHmFqzUyVGaBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797536565;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=liij0HpeJ3f9dJuNWqQJPrdOSpFeT/zzvEsMoix95To=;
	b=ZE+fU1LaUGVFNDDstgbuzkOYnEWkcZldS1+tKYinxHPT6oq9GqoJbIKEx8oyhrs226ej
	 UHGyAT3FwHD1XKhAuCj3FVwrHVcsR4ACJ9d9U1CgnCndwcoqLkzsRqWGK04RypVRGc7Vm
	 kKbEAisn7gwbixNZgL7/0TwATtLYuwa+ZxA1UTKpkUyOGmFr+FsB+Q48URysjtUBt494u
	 mPNTHGt9uEnQUigNHNhvzswUJfRQK0mH81RTxlXT+3KpgIn5XAwQ6mDij+/hD7lu7Dm3E
	 X9KsRRIiV2eO1zZXlQajoDZEaPajEOWHcfzOGG0nOPC8OuRDAOdyCpQfYBumNXA7olg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wg0J8IVB;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2687B606A336
	for <platform-driver-x86@vger.kernel.org>; Thu, 17 Dec 2026 19:42:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2687B606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wg0J8IVB
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so6919705e9.3
        for <platform-driver-x86@vger.kernel.org>; Thu, 17 Dec 2026 11:42:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797536563; x=1798141363; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=liij0HpeJ3f9dJuNWqQJPrdOSpFeT/zzvEsMoix95To=;
        b=Wg0J8IVBqxeav9+Umq3HY+5nnzgHLZlftaxeKoD5tuAuVKHxxH0Lqu6FzeaUxs+VZ8
         glP+PDmWJoCCIrn4jNx/a2Gqhzv6iDjav54w0nhnv0qwvlpPqbGOBdeJvIwWpdrdT0+a
         +1qyjA56LA6SXeyTXWnPRL255pezCfB8eQ79a8WGyZP9XgiecUZrECjiMJ3XBEPCEcJm
         1ZRb/IVokkGS/Y1gNhzGIDIlS1JabyY4igWIV29eB+xM57XdLpCDCst20GX4zef90Qeu
         ku+xkrPwBjPIyeMeQuhidexESxRBGUX0NJMozJHHGpksFtZgk0GVyRkM/dyPJdhXtQKF
         QGUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797536563; x=1798141363;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=liij0HpeJ3f9dJuNWqQJPrdOSpFeT/zzvEsMoix95To=;
        b=lmtRlRk2pZHvAE5VHJTF1qeNIGHMTddktw25CyYZ5FW7jMjR+sNa2ux/3qp4wz393l
         gr/0nzOWExYZMcEV4eMJ5BS2vm+idk6Q0cFLDAmF2OsG1m638BxXsmltExebQFUiD7XM
         rEDYBvGfpGPjz6+ywHhB412Q/bP7PPtMbDE9Poyl008L/h1gfCbrYKjK4CnZyjWwxHgk
         HBC0UTbC8xQUD/HlKxrIj6UPrJA5Z0vOjoYfImJD2scwlHg/TMAM/GxfxWwjrz9IBM0Z
         1fjQgtBdaVuf/RpOaQRwJFIuDpnFp+0xNSvfZckZDFuI4lJzi6fygckNPcIbRdU9mxVw
         3NlA==
X-Forwarded-Encrypted: i=1; AL+hErFVSGvXOvh1K8ntsATaq2BXd6v5jXWqnLzAJSo0jqAKL6whz8U29aZR3z2Dcbna9ywzCEvxYcX9t7plgCbZYlwaVk16@vger.kernel.org
X-Gm-Message-State: AB4q+uExKAhgdWkRFfq+z252c6IzkHFsFRFr5tyQ8Uanq4z+4+8yTgv7
	MAl0Uo5sb0IAGIjppN8RPvpKX9FGtTdHMP2muTvnvebzu6YRd7lM1dlH
X-Gm-Gg: AZFdTZctte3gcFu8gb9xSuWQrbfi6Ma8k1and3yXP1BQAfiMLXuGgS8LsJR72Ht7OPJ
	Z+J6YeIGzmMSlKnWLUC2TML4SEc2Px8hmpx7rFR4cvpbPIzqo4IqWk1cLT1s15DnbPdC+nOjZGc
	Cbijy2Y5YUXWUroalMV841eODKc7WxM8n8zC/QDps03SxAoQIt52uxuqym28Qlmyk7LSZOg56xR
	FttkxQzm3Jvaf2i70R0NEdNe15QacXZhbUH4p8ElnYlD4aUnpn3yMrrRLLAe2HaRN2RF18OffNh
	mnZ3l/NPqSf/JQyybpJsm3w945pAIxkAeoP3kPTLTWGp2vVzUdIR2xJq0LqrzvFxP8HCfMvMSuz
	GAIKV42eUXUBOR+XgaoN+3gFcwMrO7MQSiK89WJC7xrcqYlEQRv3pZhGkrQsWxKrkLrnrJKGye3
	gsNN6Fn50/XdD/MtL6YNeJyAqbWuXcq2C21MxHjIJ++ISAK6Rq8ENzkmnBA3PomJCf7yKcuPuWV
	6BONX71ELpvvzs5f+NwTqtu837+P+3LkKFIPY6jx0lHCm0R1LxlcfRyY3pF8k9Gt1vKpvmStdu+
	y0vdbzllacTZdru0BIMuNAWO1TTPwNe5Mu+ltvGI8sl+tu4b/MfjPuquPdtimNNVkZQMFe+sSUR
	TYQ1HDv0Uwir09BSei1NjODTb0t/xR8bZSaxvc+AOcI0iJ9rtKGA7JiV4XgAKTCaDaOJjj8n67t
	0/ZmSH8mA1nOtANasDzqNFHym1QfSW0EUkw1/c+3W3h5WV6w==
X-Received: by 2002:a05:600c:4e86:b0:4bd:8168:edb5 with SMTP id 5b1f17b1804b1-4bd9e069893mr59994825e9.2.1797536563452;
        Thu, 17 Dec 2026 11:42:43 -0800 (PST)
Received: from fw13.fritz.box (62-178-148-172.cable.dynamic.surfer.at. [62.178.148.172])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897b559fsm220453795e9.13.2026.12.17.11.42.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:42:42 -0800 (PST)
From: =?UTF-8?q?Christoph=20M=C3=BCllner?= <christophm30@gmail.com>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Ayman Bagabas <ayman.bagabas@gmail.com>,
	=?UTF-8?q?Eren=20=C3=96zen?= <erenozen@protonmail.com>,
	Cian Ruane <cian.ruane1@gmail.com>,
	Denis Yakovlev <denis@mfthesun.ru>,
	Fuwei Xie <12313607@mail.sustech.edu.cn>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Christoph=20M=C3=BCllner?= <christophm30@gmail.com>
Subject: [PATCH v2 4/6] platform/x86: huawei-wmi: Report keyboard backlight changes on MateBook 16s
Date: Thu, 17 Dec 2026 20:42:34 +0100
Message-ID: <20261217194236.15777-5-christophm30@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217194236.15777-1-christophm30@gmail.com>
References: <20261217194236.15777-1-christophm30@gmail.com>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On the Huawei MateBook 16s (CREF-XX) the EC cycles through the levels of
the keyboard backlight when Fn+F3 is pressed. It doesn't send a WMI event
for this, but the keyboard controller sends the scancodes e0 77 and e0 f7,
which end up as an unknown key in atkbd. It sends the same scancodes for
other keys that the EC handles, like the microphone mute key and the Huawei
key, in addition to their WMI events.

Use an i8042 filter for these scancodes, read the level and report it with
led_classdev_notify_brightness_hw_changed() if it has changed. Keep track
of the level for this. This also gets rid of the atkbd warnings about the
unknown key.

The scancodes are known for this model only, so enable this with a quirk.

Signed-off-by: Christoph Müllner <christophm30@gmail.com>
---
Changes in v2 (was part of 2/5):
- Enable the filter with a quirk, as the base enables the backlight for
  another model, too
- Keep the state of the filter in struct huawei_wmi instead of in a static
  variable (Andy)
- Don't call serio_interrupt() without a port
- Don't return an error code as brightness
- Report a change only if the level has changed: the EC sends the
  scancodes for the microphone mute key and the Huawei key, too, so v1
  reported a change for these keys
- Kconfig: depends on SERIO_I8042 if SERIO_I8042 (Andy)
- Blank line between the include groups (Andy)

 drivers/platform/x86/Kconfig      |   1 +
 drivers/platform/x86/huawei-wmi.c | 116 ++++++++++++++++++++++++++++--
 2 files changed, 112 insertions(+), 5 deletions(-)

diff --git a/drivers/platform/x86/Kconfig b/drivers/platform/x86/Kconfig
index bef2cfc39218..c46237f22672 100644
--- a/drivers/platform/x86/Kconfig
+++ b/drivers/platform/x86/Kconfig
@@ -22,6 +22,7 @@ config HUAWEI_WMI
 	depends on ACPI_EC
 	depends on ACPI_WMI
 	depends on INPUT
+	depends on SERIO_I8042 if SERIO_I8042
 	select INPUT_SPARSEKMAP
 	select LEDS_CLASS
 	select NEW_LEDS
diff --git a/drivers/platform/x86/huawei-wmi.c b/drivers/platform/x86/huawei-wmi.c
index 849f0df585f8..22c5d7298500 100644
--- a/drivers/platform/x86/huawei-wmi.c
+++ b/drivers/platform/x86/huawei-wmi.c
@@ -9,7 +9,9 @@
 #include <linux/cleanup.h>
 #include <linux/debugfs.h>
 #include <linux/delay.h>
+#include <linux/devm-helpers.h>
 #include <linux/dmi.h>
+#include <linux/i8042.h>
 #include <linux/input.h>
 #include <linux/input/sparse-keymap.h>
 #include <linux/leds.h>
@@ -17,8 +19,11 @@
 #include <linux/mutex.h>
 #include <linux/platform_device.h>
 #include <linux/power_supply.h>
+#include <linux/serio.h>
 #include <linux/sysfs.h>
 #include <linux/wmi.h>
+#include <linux/workqueue.h>
+
 #include <acpi/battery.h>
 
 /*
@@ -51,6 +56,9 @@ enum {
 #define KBD_BACKLIGHT_STEP		2
 /* Some models return the level in percent instead: off/low/high = 0/50/100. */
 #define KBD_BACKLIGHT_PERCENT_STEP	50
+/* Scancodes following 0xe0, sent when the EC has changed the level */
+#define KBD_BACKLIGHT_KEYDOWN		0x77
+#define KBD_BACKLIGHT_KEYUP		0xf7
 /* Level byte in the \GLIV result (KBLL) and in the \SLIV argument (SOCP) */
 #define KBD_BACKLIGHT_GET_LEVEL_OFFSET	2
 #define KBD_BACKLIGHT_SET_LEVEL_OFFSET	2
@@ -66,6 +74,7 @@ struct quirk_entry {
 	bool report_brightness:1;
 	bool kbd_backlight:1;
 	bool kbd_backlight_percent:1;
+	bool kbd_backlight_scancode:1;
 };
 
 static struct quirk_entry *quirks;
@@ -82,6 +91,9 @@ struct huawei_wmi {
 	struct huawei_wmi_debug debug;
 	struct led_classdev cdev;
 	struct led_classdev kbd_cdev;
+	struct work_struct kbd_hotkey_work;
+	bool kbd_scancode_extended;
+	int kbd_level;
 	struct device *dev;
 
 	struct mutex wmi_lock;
@@ -150,6 +162,7 @@ static struct quirk_entry quirk_kbd_backlight = {
 static struct quirk_entry quirk_matebook_16s = {
 	.kbd_backlight = true,
 	.kbd_backlight_percent = true,
+	.kbd_backlight_scancode = true,
 };
 
 static const struct dmi_system_id huawei_quirks[] = {
@@ -368,12 +381,14 @@ static void huawei_wmi_leds_setup(struct device *dev)
 
 /* Keyboard backlight */
 
-static enum led_brightness huawei_wmi_kbd_backlight_get(struct led_classdev *led_cdev)
+static int huawei_wmi_kbd_backlight_read(void)
 {
 	u8 ret[HWMI_BUF_SIZE];
+	int err;
 
-	if (huawei_wmi_cmd(KBD_BACKLIGHT_GET, ret, sizeof(ret)))
-		return 0;
+	err = huawei_wmi_cmd(KBD_BACKLIGHT_GET, ret, sizeof(ret));
+	if (err)
+		return err;
 
 	if (quirks && quirks->kbd_backlight_percent)
 		return ret[KBD_BACKLIGHT_GET_LEVEL_OFFSET] / KBD_BACKLIGHT_PERCENT_STEP;
@@ -381,15 +396,98 @@ static enum led_brightness huawei_wmi_kbd_backlight_get(struct led_classdev *led
 	return ret[KBD_BACKLIGHT_GET_LEVEL_OFFSET] / KBD_BACKLIGHT_STEP;
 }
 
+static enum led_brightness huawei_wmi_kbd_backlight_get(struct led_classdev *led_cdev)
+{
+	return max(huawei_wmi_kbd_backlight_read(), 0);
+}
+
 static int huawei_wmi_kbd_backlight_set(struct led_classdev *led_cdev,
 					enum led_brightness brightness)
 {
+	struct huawei_wmi *huawei = container_of(led_cdev, struct huawei_wmi, kbd_cdev);
 	union hwmi_arg arg;
+	int err;
 
 	arg.cmd = KBD_BACKLIGHT_SET;
 	arg.args[KBD_BACKLIGHT_SET_LEVEL_OFFSET] = brightness * KBD_BACKLIGHT_STEP;
 
-	return huawei_wmi_cmd(arg.cmd, NULL, 0);
+	err = huawei_wmi_cmd(arg.cmd, NULL, 0);
+	if (err)
+		return err;
+
+	huawei->kbd_level = brightness;
+
+	return 0;
+}
+
+static void huawei_wmi_kbd_hotkey_work(struct work_struct *work)
+{
+	struct huawei_wmi *huawei = container_of(work, struct huawei_wmi, kbd_hotkey_work);
+	int level;
+
+	/* The scancodes are sent for other hotkeys of the EC as well */
+	level = huawei_wmi_kbd_backlight_read();
+	if (level < 0 || level == huawei->kbd_level)
+		return;
+
+	huawei->kbd_level = level;
+	led_classdev_notify_brightness_hw_changed(&huawei->kbd_cdev, level);
+}
+
+static bool huawei_wmi_i8042_filter(unsigned char data, unsigned char str,
+				    struct serio *port, void *context)
+{
+	struct huawei_wmi *huawei = context;
+
+	if (str & I8042_STR_AUXDATA)
+		return false;
+
+	if (data == 0xe0) {
+		huawei->kbd_scancode_extended = true;
+		return true;
+	}
+
+	if (!huawei->kbd_scancode_extended)
+		return false;
+
+	huawei->kbd_scancode_extended = false;
+
+	switch (data) {
+	case KBD_BACKLIGHT_KEYDOWN:
+		return true;
+	case KBD_BACKLIGHT_KEYUP:
+		schedule_work(&huawei->kbd_hotkey_work);
+		return true;
+	default:
+		/* Pass on the filtered 0xe0 before the current byte */
+		if (port)
+			serio_interrupt(port, 0xe0, 0);
+		return false;
+	}
+}
+
+static void huawei_wmi_i8042_filter_remove(void *data)
+{
+	i8042_remove_filter(huawei_wmi_i8042_filter);
+}
+
+static void huawei_wmi_kbd_hotkey_setup(struct device *dev)
+{
+	struct huawei_wmi *huawei = dev_get_drvdata(dev);
+	int err;
+
+	if (devm_work_autocancel(dev, &huawei->kbd_hotkey_work, huawei_wmi_kbd_hotkey_work))
+		return;
+
+	huawei->kbd_scancode_extended = false;
+
+	err = i8042_install_filter(huawei_wmi_i8042_filter, huawei);
+	if (err) {
+		dev_warn(dev, "Failed to set up keyboard backlight hotkey: %d\n", err);
+		return;
+	}
+
+	devm_add_action_or_reset(dev, huawei_wmi_i8042_filter_remove, NULL);
 }
 
 static void huawei_wmi_kbd_backlight_setup(struct device *dev)
@@ -402,12 +500,20 @@ static void huawei_wmi_kbd_backlight_setup(struct device *dev)
 	if (huawei_wmi_cmd(KBD_BACKLIGHT_GET, NULL, 0))
 		return;
 
+	huawei->kbd_level = huawei_wmi_kbd_backlight_read();
+
 	huawei->kbd_cdev.name = "platform::kbd_backlight";
 	huawei->kbd_cdev.max_brightness = KBD_BACKLIGHT_MAX;
 	huawei->kbd_cdev.brightness_get = &huawei_wmi_kbd_backlight_get;
 	huawei->kbd_cdev.brightness_set_blocking = &huawei_wmi_kbd_backlight_set;
+	if (quirks->kbd_backlight_scancode)
+		huawei->kbd_cdev.flags |= LED_BRIGHT_HW_CHANGED;
+
+	if (devm_led_classdev_register(dev, &huawei->kbd_cdev))
+		return;
 
-	devm_led_classdev_register(dev, &huawei->kbd_cdev);
+	if (quirks->kbd_backlight_scancode)
+		huawei_wmi_kbd_hotkey_setup(dev);
 }
 
 /* Battery protection */
-- 
2.56.1

