Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797377030;
	b=W4iMqkU3v5vhlsbyTfblGETn/3keeAkAahQIUVWi2Iw14IpDjVfdmVfTAZUSsbnBUvhM
	 YbyXfRXzlThn22xtDAEtFViQSNCXcvz9TU9sFbX8d9AFitWNaICxX+o5MkXR6+rdzd6oH
	 8h+uh+56QBzb9Eaxuo5FM+UbqsrY6rkt0exVbjwhR7XrsqNms764blz8q7fuUN0t6lQgU
	 zGktOA1ouhGtAQOZguygLRpGtxRHJCP2NEdgPXJXnHAcIIiKmCmoGL+Kx6XTsFpJvAfPq
	 EsiFDjyYtboX176dQ+enVpZeXpK4Ew4ejNVjMxvwrEEu9p3uLUV85u/NtVaDe2TcD1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797377030;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=7kqrk/SqS1/MV7s0AaeRaOreCbLivG2iebQp6LEP1JQ=;
	b=XiQQ+BdBNfpozMdOjKVFiqNUPKDuIoD6nf+5uJQpQ8HB5YmdpPywLgd+k1ZZBpRbvivR
	 QlU7xqC5mLE0C7KtTLnT+BRxYkAM0iGXWydpdFzl5xt75dXHgrZuMWV1oaL4cPxn8sl/c
	 4lR6AgN1MsVg0Y0X+u9q50uoVW1OcQ+so9SuN3shz7GL2ZnrAiFRKrroPxqXVvG90RnLS
	 0qEaE/qdxOW9MQuAlqmgKL5IjkUxMz6BULcSrEOxyt/g1hlY2TPYR5sMuMVIpE8Ab/kjk
	 osKlAZFH1fVatac0UFHcyQVgm3wdnMefxppfOj3SStE+ntCOE2gDtyXSeg/4QGtH3ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qev7xFPs;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3454606A69B
	for <platform-driver-x86@vger.kernel.org>; Tue, 15 Dec 2026 23:23:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3454606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qev7xFPs
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bc3442ac14so9708115e9.0
        for <platform-driver-x86@vger.kernel.org>; Tue, 15 Dec 2026 15:23:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797377028; x=1797981828; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7kqrk/SqS1/MV7s0AaeRaOreCbLivG2iebQp6LEP1JQ=;
        b=qev7xFPsvvgGmY7CQxY4OSWFz2tQBdOT+H468YcmYe4x76i2rinmTf1fqWQs8OQr3w
         dfq+X/8lEfCVSTHOsCTUrOo9tEV6lC+k7R/ES2nGNH/+5gfMa/n2O2bC7l2nAugrgZtH
         OKjeXhkwflKK35pIhZMAxH2O7R/6TbumpG1mxhwkznfeTh3YxWXASq8trdnp6nla6SF4
         sNE3JsWbv+6Yojd89ifp3x/vKL9DxQfkDe8cQ8MXQyTypwcDZoEdPsLcajlPNHQXne6R
         yNcv49YX+i8rkuu+4H6rK9+iBUQ1HkXAx68VKbeYNkK3QQt/VIeN86IjQKmm0z/I+RHl
         wgbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797377028; x=1797981828;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7kqrk/SqS1/MV7s0AaeRaOreCbLivG2iebQp6LEP1JQ=;
        b=DJTA7i9yVCoKsve6ntzVIZnjntFBVQI11sTNsvtaFEx/huE4PNTHPklVkqh8XSyMxD
         AvHT0KrgOFEpgsd8CA8yqEPaWZljOdsj7XRefZo56bUf4EinjgoI3cygCV8QXdLp/VUf
         w3luoXjEhSUtbO02zpT2N/Va1qbIdqnQFJJG662o+N1hokiOs+15fOVxBJm1BGSJLG97
         e88lpjor27wtvQvy7D12KhPVMSsqj3da2cQoxUXPlcoNY0GYjXABWZoaYsLlRmQlKGEm
         03DV6nt0VbQpUT/SH4U2JBW7Ude6D/hGz5WC8hT6K7J97d5rmzTS3Lf4tm6LrDjegxKX
         3yKg==
X-Forwarded-Encrypted: i=1; AL+hErFKEpxkS0l79zfqy5emXjmLcDVhtLhVPmMiJePaDGVlVCjF2STbjEUADPC15QMDyiRZ7FFW0V8V05d3gDgvN2CrWwor@vger.kernel.org
X-Gm-Message-State: AB4q+uEz34Ikc5DH8UYvdbH33tw+VTc37z7qtUSF+v1fvjY5bzAGVwrs
	Cqxzc/wqpZaV/N0cQzA2akTJ+tE2MXJZg5LgFXMW+Uez3uIs8tjupacm
X-Gm-Gg: AZFdTZd3BCIGxiQheG2Dxkvasx3xZX6ZAmWnv1mhfgHQyPLr9CfuaVx6q7GVRZUuPmB
	at/LnMk09rUeNCph8SzMn9iNkoRidJUbWxjH4sMgzhzrPTSFyXlYDrsa5sfv0klcPQily/2KaTE
	Dndk2hIIWCruZJFVstqz/lGEbBbEtjYlKLIGMK3QIkx94o3enK/nAJ5YrUqLDu5KZAIGKoNcK1z
	lyPGW9X/pUq0A+tOWERQLRy9fg18drJruaPx4+U3HVDG9sl00ueypVmapgP5bGBLx7oy7Ilk8SH
	/S6JU9vIO/41vTU6oh38ynNdeSjxxeKu62AosEuAAayx4lbWc2vdDTwppUyjqzyymDG/Cyz+3Dd
	lifBwIfy04Ive/ofuFKC+icG2PLfMZPmx+Bg2UUIz1tsmw6F5vFf7AV+ConqRhF76so6lRAhPY3
	G/SbFeKGCTGgS38PtxPDVxwy65hvJo+zh/RdSNl48Cy0akqlkyN/+jdr+LPQPDrGlFsrGp4luxZ
	0atuT8HtePaK0C8D+vhg4kEPHtIaSyUMvDckTOEo9n/KEkq5t9tRDqXQGEhQP/HGgtMcXlxQIpd
	3VCgNcrQSYqR/NZbNkn+ZBvctDrSeUPbUH44tMZo72aXBl4Ovlt5i8OrRdJSRsv8VAizKElZ5Vu
	abOJwJIfZeeOpT6ufTh4KJQ664U/CpXm1iHq0IRhLdZUdCT5Axg+Yaj9Ty5qDRaYtvvrTIVXVr0
	GabU/MCpvruxXxV3b9Vrd2UUWv
X-Received: by 2002:a05:600c:8286:b0:4bd:8168:edb4 with SMTP id 5b1f17b1804b1-4bd92f71643mr13139045e9.35.1797377028019;
        Tue, 15 Dec 2026 15:23:48 -0800 (PST)
Received: from fw13.fritz.box (62-178-148-172.cable.dynamic.surfer.at. [62.178.148.172])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1a2csm119698655e9.10.2026.12.15.15.23.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:23:47 -0800 (PST)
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
Subject: [PATCH 4/5] platform/x86: huawei-wmi: Add platform profile support for MateBook 16s
Date: Wed, 16 Dec 2026 00:23:40 +0100
Message-ID: <20261215232341.2420890-5-christophm30@gmail.com>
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

The Huawei MateBook 16s (CREF-XX) has a turbo mode, which is toggled by
the EC when Fn+P is pressed. It can also be controlled with the WMI
commands 0x0e04 (get) and 0x0f04 (set).

In turbo mode the EC cools more aggressively. Under full load on the
tested machine the fans ran at about 4200 instead of 3000 rpm, and the
CPU stayed at 77 instead of 83 degrees Celsius. The sustained CPU power
was 45 W in both modes.

Register a platform profile with the choices balanced and performance.
The EC sends the WMI events 0x2a0 and 0x2a1 when the mode has changed, so
use them to notify user space.

The turbo mode is not available on battery. There the EC refuses any
change of the mode and sends the event 0x2a6. So return -EBUSY in this
case, and ignore the event.

The EC also turns the turbo mode off when the system is suspended, and
reports this with the event 0x2a0. The driver doesn't restore the mode on
resume, so the profile is balanced then, until user space sets it again.

Signed-off-by: Christoph Müllner <christophm30@gmail.com>
---
 drivers/platform/x86/Kconfig      |   5 +-
 drivers/platform/x86/huawei-wmi.c | 126 ++++++++++++++++++++++++++++++
 2 files changed, 129 insertions(+), 2 deletions(-)

diff --git a/drivers/platform/x86/Kconfig b/drivers/platform/x86/Kconfig
index f804e751ecaf..1841a5211494 100644
--- a/drivers/platform/x86/Kconfig
+++ b/drivers/platform/x86/Kconfig
@@ -24,13 +24,14 @@ config HUAWEI_WMI
 	depends on HWMON || HWMON=n
 	depends on INPUT
 	depends on SERIO_I8042 || SERIO_I8042=n
+	select ACPI_PLATFORM_PROFILE
 	select INPUT_SPARSEKMAP
 	select LEDS_CLASS
 	select NEW_LEDS
 	help
 	  This driver provides support for Huawei WMI hotkeys, battery charge
-	  control, fn-lock, mic-mute LED, keyboard backlight, fan speeds, and
-	  other extra features.
+	  control, fn-lock, mic-mute LED, keyboard backlight, fan speeds,
+	  platform profile, and other extra features.
 
 	  To compile this driver as a module, choose M here: the module
 	  will be called huawei-wmi.
diff --git a/drivers/platform/x86/huawei-wmi.c b/drivers/platform/x86/huawei-wmi.c
index 7bf36165025b..6aac80e38cb7 100644
--- a/drivers/platform/x86/huawei-wmi.c
+++ b/drivers/platform/x86/huawei-wmi.c
@@ -19,6 +19,7 @@
 #include <linux/module.h>
 #include <linux/mutex.h>
 #include <linux/platform_device.h>
+#include <linux/platform_profile.h>
 #include <linux/power_supply.h>
 #include <linux/serio.h>
 #include <linux/sysfs.h>
@@ -48,6 +49,8 @@ enum {
 	KBD_BACKLIGHT_SET		= 0x00000702, /* \SLIV */
 	FAN_SPEED_GET			= 0x00000802, /* \GFNS */
 	MICMUTE_LED_SET			= 0x00000b04, /* \SMLS */
+	TURBO_GET			= 0x00000e04, /* \GTUB */
+	TURBO_SET			= 0x00000f04, /* \STUB */
 };
 
 union hwmi_arg {
@@ -62,6 +65,7 @@ struct quirk_entry {
 	bool battery_off_stale;
 	bool kbd_backlight;
 	bool fans;
+	bool platform_profile;
 };
 
 static struct quirk_entry *quirks;
@@ -79,6 +83,7 @@ struct huawei_wmi {
 	struct led_classdev cdev;
 	struct led_classdev kbd_cdev;
 	struct work_struct kbd_hotkey_work;
+	struct device *ppdev;
 	struct device *dev;
 
 	struct mutex wmi_lock;
@@ -144,6 +149,7 @@ static struct quirk_entry quirk_matebook_16s = {
 	.battery_off_stale = true,
 	.kbd_backlight = true,
 	.fans = true,
+	.platform_profile = true,
 };
 
 static const struct dmi_system_id huawei_quirks[] = {
@@ -522,6 +528,107 @@ static int huawei_wmi_hwmon_setup(struct device *dev)
 	return PTR_ERR_OR_ZERO(hwmon);
 }
 
+/* Platform profile */
+
+enum {
+	TURBO_OFF	= 0,
+	TURBO_ON	= 1,
+};
+
+/* Sent when the turbo mode has changed, no matter if by Fn+P or by software */
+#define TURBO_EVENT_OFF		0x2a0
+#define TURBO_EVENT_ON		0x2a1
+
+/* Sent when the EC has refused to change the turbo mode */
+#define TURBO_EVENT_REFUSED	0x2a6
+
+static int huawei_wmi_platform_profile_probe(void *drvdata, unsigned long *choices)
+{
+	__set_bit(PLATFORM_PROFILE_BALANCED, choices);
+	__set_bit(PLATFORM_PROFILE_PERFORMANCE, choices);
+
+	return 0;
+}
+
+static int huawei_wmi_platform_profile_get(struct device *dev,
+					   enum platform_profile_option *profile)
+{
+	u8 ret[0x100] = { 0 };
+	int err;
+
+	err = huawei_wmi_cmd(TURBO_GET, ret, sizeof(ret));
+	if (err)
+		return err;
+
+	switch (ret[1]) {
+	case TURBO_OFF:
+		*profile = PLATFORM_PROFILE_BALANCED;
+		return 0;
+	case TURBO_ON:
+		*profile = PLATFORM_PROFILE_PERFORMANCE;
+		return 0;
+	default:
+		return -EINVAL;
+	}
+}
+
+static int huawei_wmi_platform_profile_set(struct device *dev,
+					   enum platform_profile_option profile)
+{
+	enum platform_profile_option cur;
+	union hwmi_arg arg;
+	int err;
+
+	/* The EC refuses any change on battery, even to the current mode */
+	err = huawei_wmi_platform_profile_get(dev, &cur);
+	if (!err && profile == cur)
+		return 0;
+
+	arg.cmd = TURBO_SET;
+
+	switch (profile) {
+	case PLATFORM_PROFILE_BALANCED:
+		arg.args[2] = TURBO_OFF;
+		break;
+	case PLATFORM_PROFILE_PERFORMANCE:
+		arg.args[2] = TURBO_ON;
+		break;
+	default:
+		return -EOPNOTSUPP;
+	}
+
+	err = huawei_wmi_cmd(arg.cmd, NULL, 0);
+	if (err && power_supply_is_system_supplied() == 0)
+		return -EBUSY;
+
+	return err;
+}
+
+static const struct platform_profile_ops huawei_wmi_platform_profile_ops = {
+	.probe = huawei_wmi_platform_profile_probe,
+	.profile_get = huawei_wmi_platform_profile_get,
+	.profile_set = huawei_wmi_platform_profile_set,
+};
+
+static int huawei_wmi_platform_profile_setup(struct device *dev)
+{
+	struct huawei_wmi *huawei = dev_get_drvdata(dev);
+	struct device *ppdev;
+
+	if (!quirks || !quirks->platform_profile)
+		return 0;
+
+	ppdev = devm_platform_profile_register(dev, "huawei-wmi", NULL,
+					       &huawei_wmi_platform_profile_ops);
+	if (IS_ERR(ppdev))
+		return PTR_ERR(ppdev);
+
+	/* The event handler is already installed */
+	WRITE_ONCE(huawei->ppdev, ppdev);
+
+	return 0;
+}
+
 /* Battery protection */
 
 static int huawei_wmi_battery_get(int *start, int *end)
@@ -1046,6 +1153,18 @@ static void huawei_wmi_process_key(struct input_dev *idev, int code)
 		kfree(response.pointer);
 	}
 
+	if (code == TURBO_EVENT_OFF || code == TURBO_EVENT_ON) {
+		struct device *ppdev = READ_ONCE(huawei_wmi->ppdev);
+
+		if (ppdev) {
+			platform_profile_notify(ppdev);
+			return;
+		}
+	}
+
+	if (code == TURBO_EVENT_REFUSED && quirks && quirks->platform_profile)
+		return;
+
 	key = sparse_keymap_entry_from_scancode(idev, code);
 	if (!key) {
 		dev_info(&idev->dev, "Unknown key pressed, code: 0x%04x\n", code);
@@ -1146,6 +1265,10 @@ static int huawei_wmi_probe(struct platform_device *pdev)
 		if (err)
 			dev_warn(&pdev->dev, "Failed to set up hwmon: %d\n", err);
 
+		err = huawei_wmi_platform_profile_setup(&pdev->dev);
+		if (err)
+			dev_warn(&pdev->dev, "Failed to set up platform profile: %d\n", err);
+
 		huawei_wmi_fn_lock_setup(&pdev->dev);
 		huawei_wmi_battery_setup(&pdev->dev);
 		huawei_wmi_debugfs_setup(&pdev->dev);
@@ -1170,6 +1293,9 @@ static void huawei_wmi_remove(struct platform_device *pdev)
 		huawei_wmi_battery_exit(&pdev->dev);
 		huawei_wmi_fn_lock_exit(&pdev->dev);
 	}
+
+	/* Freed after this, but huawei_wmi outlives the device */
+	WRITE_ONCE(huawei_wmi->ppdev, NULL);
 }
 
 static struct platform_driver huawei_wmi_driver = {
-- 
2.56.1

