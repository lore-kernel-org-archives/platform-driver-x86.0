Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797377028;
	b=thKvz8WnFqnX2OPbjYklrLNwb69lz66z5kRQWo9vt5eZrRN5z69BHiz6idAOMi4+RaJP
	 68Ob5/YOTT40GkXdVbqCxi2cbx9Lsd38fnT/R9Xxbn8bd5y32BoRh5Hb90M0NMsJW6yl3
	 BLOTIa8g9UKdJ5ivhqKSONz+KvLZ4MwjQhZSiACBqTPfWgsxhNf0xmGpzSFBVQ8bR/xDq
	 14M+vHkLgao7dfAVemyk/NYflveKYHEbPOdO4goKacnyOPwhm/g0mnktvR/pM/4wH2QO+
	 5d2UUn4kszlvUzLv920Cn3K3BhQ1+c8kuFrqRkLYqWgYHkur5rZvgEWUqmZcBL9odZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797377028;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=JbXF7YLsTHge/Ial5fmkTMwnuVpiyE+WK77QPNdEqTc=;
	b=Caii1bsPOu6VCkXXwBB4XYCgwFr2bi0YbaymDKcKHrZhv7NJxAvMbXoUM2KiFJYdYuKw
	 ojdXCFYp0NIWSk8LPXLk1fbnJGTlpHGjXODfdGwCtCWGtspu19Vx75ihAFEm/YJFaD3/a
	 qYVO+Gj3jhCCZK9hZbrnTNI0bssaa07I1pPwJbpPg3SiAld06zKrtiduDiNKyI45oE/k7
	 8xb+dqWgaCy4q1HRqa+xBbX19kfCSwJM8jrCsMJHEPvgHOovJPVjcPQiss94SGMB9joDW
	 7di61tGVUr++hfeYHTe7c8dRszSf7S4noZISfJKmhHDFOKU0JP/X74DrcKgXXvkgm9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UFfkl1O7;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C804A606A338
	for <platform-driver-x86@vger.kernel.org>; Tue, 15 Dec 2026 23:23:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C804A606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UFfkl1O7
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so12746955e9.3
        for <platform-driver-x86@vger.kernel.org>; Tue, 15 Dec 2026 15:23:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797377026; x=1797981826; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JbXF7YLsTHge/Ial5fmkTMwnuVpiyE+WK77QPNdEqTc=;
        b=UFfkl1O75vo8FPFUI9LPx5T/vl9oNlNiNKgVmqy6VRqmdUfZnr37NEzEZz3SlGpcye
         gYi4pVfaRoW1jOsaT5mdKDdLv1eSLkU6i8oiRINYcvf6Grl9OfINGTwjSqvGzidMtZjd
         Cqxq5MGpEqVyuVJJXQKcFKV9uh9vLO18aaJV6+KCAQc35FBvgg/aqbOodedRIhA4vPAu
         WRSuW3d42bemanLya6da1guUbFNcbYxqjEabSAksftY9BtZ/GPZo0X+GMw7OStPNblhy
         78cMMPQSomHEXGG/Ru4Ka2LtBN+yK8necr/73FEZchXR6u3ioRj6WQFZxfIkhkkOOtP1
         /4eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797377026; x=1797981826;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JbXF7YLsTHge/Ial5fmkTMwnuVpiyE+WK77QPNdEqTc=;
        b=j7Fpj872Mtf4XEw2tUm6gwWwcFPsL+vvc+j7WaUfYdMaMrUQ2ohj6TNKKzlDvNGdfK
         iCMzPwdYHIIezR5VhOL1Thg4SfyDe+8718Yh3knZNkKhoekmke4ZvpRxEK0RfbIKhe76
         PtwXaSLQa6yyAUU4eF4rIy1q0IV92jBgZ750b7UZ0NRUmaenNMRDtngBRVz3vrUDv15R
         /Gz5gw2iUQwCQFX3wRPWKLxQ7/xqRB6HuTAfIrADxkaM3vyKLmevepJNpqSfg298qLJH
         xeVJ9Nb9nG1jFdobijJok4nrC2RxDujBoc0t4XLtKyxjQZKwIyTWlau82O3Y6tA4nD5Z
         DMSA==
X-Forwarded-Encrypted: i=1; AL+hErGyi4e5JR7ikFndk1QNaKf9mr+MD0LzEbWPg6vzqMJyMaq7njFX897efmUgRMPJHPATKCJGclRc15G0u1gD+Zl4PrGp@vger.kernel.org
X-Gm-Message-State: AB4q+uFCJJaQyQreyVMcqq6vjmnUYGGvLy9MDa4a/NNGMU/efWvU+tOP
	X1QbUeqmxpAjT1vp+hUtW2mk9OWLmS7eVdSi6Pf+C3gdCOIBwhaR9/VO
X-Gm-Gg: AZFdTZcBKRC15aYoq0jrYkhV47orz3+C2pCf4ywV3wcSv2wvh1zhQbhDq0DsbnHYaOp
	rv5iCMo/ZDe/sl+nw/1QsB5U59nw29rnAsMRKveYHwsLI61spOETdgI4xyzIA1VtX8NIylLcPsa
	ywTgmGNWbdvqN22cgYKTrMIRsCgzZhzacEwrnvzWyeqn8OnKIT9U/HhuQUAMVO3p3c8o+TbV36v
	Dlr7l5vtcqqU6CcsjecfU+mix5ukxNOLHaY+s9CVkWoL0+zXslzZH86on8DHUwp8sAiMd9XUKhw
	eK5Nft54VIx3v1ZIf/L02yH4J/N3e9yvtbMH6aq6sfwjL/2js78jgCnFTLob62V4A7wTZSGEJVi
	7itFiVvcyppAK7S16/JjElkAniuzAWrSAAF5QK8QPmXmnlA8Q8MIPbq8MZll1XCDukuBbR/wwdc
	clACACJ4EuTc22imV46OKkmx0ceRdBd/4ZHkVbUlN1p1J+Hq6U/SESNVFbSOVAurLy2v1v8wun1
	vNjRhiseGFN+zNv/b+bTqCDaLWbRBaWe6r8u5Jl6KH/AUm4h7GU/oydZl8uxJ7F5mbIkAOVMRG0
	SS/wpQ8AFotm6K6cn4e+sz9W6k4sKOBoDMuuVOi+wlqGJ0OJESW8fSdw1/LIHmlY2REpagp+RUZ
	ogLodYudDnQEgrNii3MsRAlso5dlIu3PhggZfQKseqq7RstecYkU/rMwhWoyXfBI1N4xbjWiWa9
	nbAzOiYpha92cfmCWcwMGOVGCf
X-Received: by 2002:a05:600c:83c8:b0:4bc:3209:9983 with SMTP id 5b1f17b1804b1-4bd93488a6emr9250785e9.3.1797377026094;
        Tue, 15 Dec 2026 15:23:46 -0800 (PST)
Received: from fw13.fritz.box (62-178-148-172.cable.dynamic.surfer.at. [62.178.148.172])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1a2csm119698655e9.10.2026.12.15.15.23.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:23:45 -0800 (PST)
From: =?UTF-8?q?Christoph=20M=C3=BCllner?= <christophm30@gmail.com>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Ayman Bagabas <ayman.bagabas@gmail.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Guenter Roeck <linux@roeck-us.net>,
	platform-driver-x86@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Christoph=20M=C3=BCllner?= <christophm30@gmail.com>
Subject: [PATCH 2/5] platform/x86: huawei-wmi: Add keyboard backlight support for MateBook 16s
Date: Wed, 16 Dec 2026 00:23:38 +0100
Message-ID: <20261215232341.2420890-3-christophm30@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215232341.2420890-1-christophm30@gmail.com>
References: <20261215232341.2420890-1-christophm30@gmail.com>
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

The keyboard backlight of the Huawei MateBook 16s (CREF-XX) has three
levels, which the EC cycles through when Fn+F3 is pressed. There is no
LED device for it so far, and the key ends up as an unknown scancode in
atkbd.

Add an LED class device on top of the WMI commands 0x0602 (get level) and
0x0702 (set level). The EC uses the values 0, 2 and 4 for setting the
level, but the level is returned in percent.

The EC doesn't send a WMI event when the level changes, so use an i8042
filter for the scancodes of Fn+F3 and report the new level with
led_classdev_notify_brightness_hw_changed(). This also gets rid of the
atkbd warnings about the unknown key.

Limit this to the tested model.

Signed-off-by: Christoph Müllner <christophm30@gmail.com>
---
 drivers/platform/x86/Kconfig      |   4 +-
 drivers/platform/x86/huawei-wmi.c | 130 ++++++++++++++++++++++++++++++
 2 files changed, 133 insertions(+), 1 deletion(-)

diff --git a/drivers/platform/x86/Kconfig b/drivers/platform/x86/Kconfig
index 78e39cafea91..84cb73e66131 100644
--- a/drivers/platform/x86/Kconfig
+++ b/drivers/platform/x86/Kconfig
@@ -22,12 +22,14 @@ config HUAWEI_WMI
 	depends on ACPI_EC
 	depends on ACPI_WMI
 	depends on INPUT
+	depends on SERIO_I8042 || SERIO_I8042=n
 	select INPUT_SPARSEKMAP
 	select LEDS_CLASS
 	select NEW_LEDS
 	help
 	  This driver provides support for Huawei WMI hotkeys, battery charge
-	  control, fn-lock, mic-mute LED, and other extra features.
+	  control, fn-lock, mic-mute LED, keyboard backlight, and other extra
+	  features.
 
 	  To compile this driver as a module, choose M here: the module
 	  will be called huawei-wmi.
diff --git a/drivers/platform/x86/huawei-wmi.c b/drivers/platform/x86/huawei-wmi.c
index 8cf99cc4dfb4..f406cec86f12 100644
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
@@ -17,8 +19,10 @@
 #include <linux/mutex.h>
 #include <linux/platform_device.h>
 #include <linux/power_supply.h>
+#include <linux/serio.h>
 #include <linux/sysfs.h>
 #include <linux/wmi.h>
+#include <linux/workqueue.h>
 #include <acpi/battery.h>
 
 /*
@@ -38,6 +42,8 @@ enum {
 	BATTERY_THRESH_SET		= 0x00001003, /* \SBTT */
 	FN_LOCK_GET			= 0x00000604, /* \GFRS */
 	FN_LOCK_SET			= 0x00000704, /* \SFRS */
+	KBD_BACKLIGHT_GET		= 0x00000602, /* \GLIV */
+	KBD_BACKLIGHT_SET		= 0x00000702, /* \SLIV */
 	MICMUTE_LED_SET			= 0x00000b04, /* \SMLS */
 };
 
@@ -51,6 +57,7 @@ struct quirk_entry {
 	bool ec_micmute;
 	bool report_brightness;
 	bool battery_off_stale;
+	bool kbd_backlight;
 };
 
 static struct quirk_entry *quirks;
@@ -66,6 +73,8 @@ struct huawei_wmi {
 
 	struct huawei_wmi_debug debug;
 	struct led_classdev cdev;
+	struct led_classdev kbd_cdev;
+	struct work_struct kbd_hotkey_work;
 	struct device *dev;
 
 	struct mutex wmi_lock;
@@ -129,6 +138,7 @@ static struct quirk_entry quirk_matebook_x = {
 
 static struct quirk_entry quirk_matebook_16s = {
 	.battery_off_stale = true,
+	.kbd_backlight = true,
 };
 
 static const struct dmi_system_id huawei_quirks[] = {
@@ -336,6 +346,121 @@ static void huawei_wmi_leds_setup(struct device *dev)
 	devm_led_classdev_register(dev, &huawei->cdev);
 }
 
+/* Keyboard backlight */
+
+#define KBD_BACKLIGHT_MAX	2
+
+/* Scancodes following 0xe0, sent when the EC has changed the backlight level */
+#define KBD_BACKLIGHT_KEYDOWN	0x77
+#define KBD_BACKLIGHT_KEYUP	0xf7
+
+static enum led_brightness huawei_wmi_kbd_backlight_get(struct led_classdev *led_cdev)
+{
+	u8 ret[0x100] = { 0 };
+	int err;
+
+	err = huawei_wmi_cmd(KBD_BACKLIGHT_GET, ret, sizeof(ret));
+	if (err)
+		return err;
+
+	/* The level is returned in percent: 0, 50 or 100 */
+	return min(ret[2] / 50, KBD_BACKLIGHT_MAX);
+}
+
+static int huawei_wmi_kbd_backlight_set(struct led_classdev *led_cdev,
+					enum led_brightness brightness)
+{
+	union hwmi_arg arg;
+
+	/* The EC takes 0, 2 or 4 */
+	arg.cmd = KBD_BACKLIGHT_SET;
+	arg.args[2] = brightness * 2;
+
+	return huawei_wmi_cmd(arg.cmd, NULL, 0);
+}
+
+static void huawei_wmi_kbd_hotkey_work(struct work_struct *work)
+{
+	struct huawei_wmi *huawei = container_of(work, struct huawei_wmi, kbd_hotkey_work);
+	int brightness;
+
+	brightness = huawei_wmi_kbd_backlight_get(&huawei->kbd_cdev);
+	if (brightness < 0)
+		return;
+
+	led_classdev_notify_brightness_hw_changed(&huawei->kbd_cdev, brightness);
+}
+
+static bool huawei_wmi_i8042_filter(unsigned char data, unsigned char str,
+				    struct serio *port, void *context)
+{
+	struct huawei_wmi *huawei = context;
+	static bool extended;
+
+	if (str & I8042_STR_AUXDATA)
+		return false;
+
+	if (data == 0xe0) {
+		extended = true;
+		return true;
+	}
+
+	if (!extended)
+		return false;
+
+	extended = false;
+
+	switch (data) {
+	case KBD_BACKLIGHT_KEYDOWN:
+		return true;
+	case KBD_BACKLIGHT_KEYUP:
+		schedule_work(&huawei->kbd_hotkey_work);
+		return true;
+	default:
+		/* Pass on the filtered 0xe0 before the current byte */
+		serio_interrupt(port, 0xe0, 0);
+		return false;
+	}
+}
+
+static void huawei_wmi_i8042_filter_remove(void *data)
+{
+	i8042_remove_filter(huawei_wmi_i8042_filter);
+}
+
+static int huawei_wmi_kbd_backlight_setup(struct device *dev)
+{
+	struct huawei_wmi *huawei = dev_get_drvdata(dev);
+	int err;
+
+	if (!quirks || !quirks->kbd_backlight)
+		return 0;
+
+	huawei->kbd_cdev.name = "huawei::kbd_backlight";
+	huawei->kbd_cdev.max_brightness = KBD_BACKLIGHT_MAX;
+	huawei->kbd_cdev.brightness_get = huawei_wmi_kbd_backlight_get;
+	huawei->kbd_cdev.brightness_set_blocking = huawei_wmi_kbd_backlight_set;
+	/* Don't turn off the backlight at shutdown */
+	huawei->kbd_cdev.flags = LED_BRIGHT_HW_CHANGED | LED_RETAIN_AT_SHUTDOWN;
+
+	err = devm_led_classdev_register(dev, &huawei->kbd_cdev);
+	if (err)
+		return err;
+
+	err = devm_work_autocancel(dev, &huawei->kbd_hotkey_work,
+				   huawei_wmi_kbd_hotkey_work);
+	if (err)
+		return err;
+
+	err = i8042_install_filter(huawei_wmi_i8042_filter, huawei);
+	if (err) {
+		dev_warn(dev, "Failed to set up keyboard backlight hotkey: %d\n", err);
+		return 0;
+	}
+
+	return devm_add_action_or_reset(dev, huawei_wmi_i8042_filter_remove, NULL);
+}
+
 /* Battery protection */
 
 static int huawei_wmi_battery_get(int *start, int *end)
@@ -951,6 +1076,11 @@ static int huawei_wmi_probe(struct platform_device *pdev)
 		mutex_init(&huawei_wmi->wmi_lock);
 
 		huawei_wmi_leds_setup(&pdev->dev);
+
+		err = huawei_wmi_kbd_backlight_setup(&pdev->dev);
+		if (err)
+			dev_warn(&pdev->dev, "Failed to set up keyboard backlight: %d\n", err);
+
 		huawei_wmi_fn_lock_setup(&pdev->dev);
 		huawei_wmi_battery_setup(&pdev->dev);
 		huawei_wmi_debugfs_setup(&pdev->dev);
-- 
2.56.1

