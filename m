Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797042006;
	b=N96+ukqNbbUQW7nd5+jcU1jXDHFlhWCQhyoFLo9ZnOKbACTgpaXk3pcbct+/P7QzE0OR
	 y4DN4et12O4ABz2qkOwYezRCN+F976rjTsUSF1dA6lMnCuMsA9HMa1KRh0o6zrQBnF+nx
	 YZQ59/fgM7e/QSW6QvskgbOHcZf/zAuNK98cu0Ryvj0noG03S9h8Wb4VGP6y5QygjntKn
	 l5KEeMv7r+PGiTdrGqxWuyHja/Yo0vLdalWlKJ73uCbn3aDFbYvrt49jiVNSEni3dgFa6
	 XCYKBH+HzabUmFjzpSS58lIA14fn31kAo3dibmzhaFI/yRvHMhE9Q+mvysAp6TgxpQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797042006;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LWuxG0s64Mm7nK4h23VubBNyNwKFNfZ923xtdqRhNi4=;
	b=BH+9CnVA4GbelTvseAD7L6DYCZguyARAd5Cgej9m2r+UEEFRpX7WEx3oShiOxJEth7Od
	 yWnn54yzO1rbcfOvTYRtc7+IAhvYsziM0z9xNawvL2FOjnqXLP68QMz/SprV3PzD9+4Gu
	 2j0TSrgbPlEQb4j6E+zO3j8GqarcqUOvOluiT1j/WmLyxXxEvhIiWOw+h9wrtvGptS4Ro
	 Tci0+Mgh93BdicjVMaxPTWngj5AbTlEegX1JVRvtEfH+GAwkFLJuYRTf9kSuQY7ynDhSJ
	 8IAjlowfkt6yvtMRREZkcsa3tiS9vxgLGvIaNCBGsM/jbuolTeutzw3lpIWCXKJiL1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JkTAFF9h;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19510606A31A
	for <platform-driver-x86@vger.kernel.org>; Sat, 12 Dec 2026 02:20:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19510606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JkTAFF9h
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb6adaf0f1so12082465e9.0
        for <platform-driver-x86@vger.kernel.org>; Fri, 11 Dec 2026 18:20:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797042004; x=1797646804; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LWuxG0s64Mm7nK4h23VubBNyNwKFNfZ923xtdqRhNi4=;
        b=JkTAFF9hrY6ioS5OpZTAf0xxEWFyBcuzmsmhdkWNmHBi8Ok0MGuI70Cf59X80lZq3I
         wxB9DnCLknReyhmmZf5GEcicWFYVlkz4Ly2tWj9GjWRKlhsAT8Wawqt7vIvkJH3R8t9c
         FFgdX/CdfctJRf5vhVyFGjQIZh/0fbYiZ0vK9jap8chixAF4kuc8q2qrOeNBJAgJJCAq
         HbemveRIRmhX+8C5lgJqZdYUOU/gcXde0greFHAPugk2QmQfqLy0epF0o9GGo7HG22d/
         k7WH9JAY1FrwuDze8Pcqu5tcSDWqa0iovSaiOCF2B96/wFxTKzi4VkXY4WyIYtddQtbX
         tzug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797042004; x=1797646804;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LWuxG0s64Mm7nK4h23VubBNyNwKFNfZ923xtdqRhNi4=;
        b=w+8WEc4x6AguT/p6fHPBMjL8IctMDfGUNGxXfFexkY2u0V1oepiz6+iTO1p8tMiqfM
         V99RQZFwA4ebjnw98PnLJJtxakKxJT2O5Ri4dmYluKVULQ9mOgNELzM6eJUdViTl06TG
         LbchqSUq58qMp2n0BNo6ecb/YJm1zFNHmxsbedmoTSEIcYtGWBUm2/MkuYw8X+kzmuLm
         sn6pjFJCQYkMI75zluL6QZiEDwgOB0p+wWSCgsG9NylJLtG12qQE4fPnN5KGpAACoiDS
         2U/MoKcC3RJmUaTseUmxt0Ks+6Bv8h63fr9iFaWKrXEzYuPld5O2tlq4evGjyXD7pLUq
         sRCA==
X-Forwarded-Encrypted: i=1; AL+hErFV5qvS09XUiacrphL+jBgrRD1Uk68olc+XPykx8CUtvo/v0Rsg+18JSaqVaRQzFX58TYbpch0W5m9+T+umbTPEXh42@vger.kernel.org
X-Gm-Message-State: APuU4Z+PHRJCtPWF42nmUwW9Z1//l/8NuuwF1r9bSflm88O8nx3Mdn9d
	0nuvSVcsQh8XbzPAm8EW6YoEh+D43gTrEfuj7GhA35q3RczU00LYUJen
X-Gm-Gg: AZFdTZc4fD3wzVGgCF2WV1mjHCIl4JNfXAEGe8hf0v1eZhAbNUKwnRGmEWt5zxgeHNJ
	ha3SCnYC7YMshJxa3Gp57Vl5cNcBSpuzRfyOl38zb9oOJrVAtU+eksXls8UpopsDTv6FUl7U61m
	z8/59a4wCcEusmhdgt+Rox/O17C32x+9Q6OQqC4guPCvpnGRCT8zmadbi3+JxWbkCCS4Eqop1am
	11x0Hvnoct3TBzldwzXluySSMeixRfA5vrfA2f9S9Gvj8qCbPzPgAvq6mlirXUwb+nN75cC3n1B
	H6QNaLCjG+zfMUBTcBWsQkNBppVP5iDm5J5OaUTUr886aeAB2RjlAEExltn/oSuduayys0fudEj
	VGUyxQYjV38hDXELHptcpn4Pqz9MpJ1rXDQVEZwr2GpOw+LWpm89fz50FCc+F1XprvYVDFu3ryr
	YTJ1H1Niwlq8M5I+F8/sGKmT56iu+q0r1AQUSnnWzu5vVXsG/hoYaC/+eoW1CWeKIB3Yi4ajZjb
	MvMp37e4zPUcsdX4TMg20cMYSN8BLbNGl1MkJ+sdB33dlet3gz88n3OhfL5ch5j50jFK0xa0sHz
	BMQ83lqiXiomDEEdsJilt20z4RJlo37w9cgZyL0w50xu7hpjVQ==
X-Received: by 2002:a05:600c:5307:b0:4bb:65ed:b55c with SMTP id 5b1f17b1804b1-4bc34d695a7mr2937735e9.33.1797042004255;
        Fri, 11 Dec 2026 18:20:04 -0800 (PST)
Received: from asusbook.tailf73661.ts.net ([103.167.163.172])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342af5fd1sm9856657f8f.49.2026.12.11.18.20.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 18:20:03 -0800 (PST)
From: Abdullah Aamir <abu378072@gmail.com>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Corentin Chary <corentin.chary@gmail.com>,
	"Luke D . Jones" <luke@ljones.dev>,
	Denis Benato <denis.benato@linux.dev>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Abdullah Aamir <abu378072@gmail.com>
Subject: [RFC PATCH] platform/x86: asus-wmi: Support 256-level EC PWM kbd backlight on P5440FA
Date: Sat, 12 Dec 2026 07:19:50 +0500
Message-ID: <20261212021950.54526-1-abu378072@gmail.com>
X-Mailer: git-send-email 2.55.0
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

On the ASUS ExpertBook P5440FA (BIOS P5440FA.317), the WMI keyboard
backlight method (0x00050021 -> \_SB.PCI0.LPCB.EC0.SLKB) indexes a
4-byte lookup table (PWKB = {0x00, 0x55, 0xAA, 0xFF}) before writing
the resulting 8-bit duty cycle to the Embedded Controller:

    Method (SLKB, 1, NotSerialized) {
        KBLV = (Arg0 & 0x7F)
        If ((Arg0 & 0x80)) { Local0 = DerefOf (PWKB [KBLV]) }
        Else { Local0 = Zero }
        ST9E (0x1F, 0xFF, Local0)
        Return (One)
    }

The EC also exposes \_SB.PCI0.LPCB.EC0.ST8E(0x1F, 0x00) (used by _Q80
on lid close/open) to read back the exact 0..255 PWM duty cycle.

Because PWKB[1] is already 0x55 (33% duty cycle), the dimmest WMI
level is overly bright in dark environments and userspace cannot use
the full 8-bit PWM range supported by the hardware.

Add a kbd_led_ec_pwm quirk flag in struct quirk_entry and enable it
for the ASUS ExpertBook P5440FA in asus-nb-wmi. When standard WMI
keyboard backlight presence is detected and both ST9E/ST8E methods
resolve and read cleanly:
- Expose max_brightness = 255 on asus::kbd_backlight.
- Read/write EC PWM directly via ST8E/ST9E serialized under
  asus_wmi_eval_lock.
- Clamp brightness writes to asus->kbd_led.max_brightness instead of
  the fixed 3-level ASUS_EV_MAX_BRIGHTNESS.
- Step Fn+F3 / Fn+F4 along a 16-level perceptual curve (gamma ~1.8):
  because asus-wmi handles keyboard brightness hotkeys in-kernel
  rather than emitting KEY_KBDILLUM* events, stepping by +/-1 over
  0..255 would require 255 presses to span the range.

Tested on ASUS ExpertBook P5440FA (BIOS P5440FA.317): verified sysfs
0..255 read/write, Fn+F3/Fn+F4 hotkey stepping, and
brightness_hw_changed notifications (backported to the running 7.3
kernel; compile-tested against pdx86/for-next).

Signed-off-by: Abdullah Aamir <abu378072@gmail.com>
---
 drivers/platform/asus/asus-nb-wmi.c |  15 +++
 drivers/platform/asus/asus-wmi.c    | 165 ++++++++++++++++++++++++++--
 drivers/platform/asus/asus-wmi.h    |   1 +
 3 files changed, 171 insertions(+), 10 deletions(-)

diff --git a/drivers/platform/asus/asus-nb-wmi.c b/drivers/platform/asus/asus-nb-wmi.c
index ef8d6bca5..cfc731cd6 100644
--- a/drivers/platform/asus/asus-nb-wmi.c
+++ b/drivers/platform/asus/asus-nb-wmi.c
@@ -103,6 +103,12 @@ static struct quirk_entry quirk_asus_b9406caa = {
 	.kbd_led_no_readback = true,
 };
 
+/* P5440FA: EC supports 256-level keyboard backlight PWM via ST9E/ST8E */
+static struct quirk_entry quirk_asus_p5440fa = {
+	.wmi_backlight_set_devstate = true,
+	.kbd_led_ec_pwm = true,
+};
+
 static struct quirk_entry quirk_asus_q500a = {
 	.filter_i8042_e1_extended_codes = true,
 	.wmi_backlight_set_devstate = true,
@@ -195,6 +201,15 @@ static const struct dmi_system_id asus_quirks[] = {
 		},
 		.driver_data = &quirk_asus_b9406caa,
 	},
+	{
+		.callback = dmi_matched,
+		.ident = "ASUS ExpertBook P5440FA",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "ASUSTeK COMPUTER INC."),
+			DMI_MATCH(DMI_BOARD_NAME, "P5440FA"),
+		},
+		.driver_data = &quirk_asus_p5440fa,
+	},
 	{
 		.callback = dmi_matched,
 		.ident = "ASUSTeK COMPUTER INC. Q500A",
diff --git a/drivers/platform/asus/asus-wmi.c b/drivers/platform/asus/asus-wmi.c
index 552080ff5..f3c386de5 100644
--- a/drivers/platform/asus/asus-wmi.c
+++ b/drivers/platform/asus/asus-wmi.c
@@ -150,6 +150,12 @@ module_param(fnlock_default, bool, 0444);
 #define ASUS_USB0_PWR_EC0_CSEE_OFF	0xB7
 #define ASUS_USB0_PWR_EC0_CSEE_ON	0xB8
 
+#define ASUS_KBD_PWM_MAX_BRIGHTNESS	255
+#define ASUS_EC_METHOD_SET_PWM		"\\_SB.PCI0.LPCB.EC0.ST9E"
+#define ASUS_EC_METHOD_GET_PWM		"\\_SB.PCI0.LPCB.EC0.ST8E"
+#define ASUS_EC_REG_KBD_PWM		0x1F
+#define ASUS_EC_KBD_PWM_MASK		0xFF
+
 static const char * const ashs_ids[] = { "ATK4001", "ATK4002", NULL };
 
 static int throttle_thermal_policy_write(struct asus_wmi *);
@@ -259,7 +265,10 @@ struct asus_wmi {
 	int kbd_led_wk;
 	bool kbd_led_notify;
 	bool kbd_led_avail;
+	bool kbd_led_pwm;
 	bool kbd_led_registered;
+	acpi_handle kbd_pwm_set_handle;
+	acpi_handle kbd_pwm_get_handle;
 	struct led_classdev lightbar_led;
 	int lightbar_led_wk;
 	struct led_classdev micmute_led;
@@ -1894,19 +1903,141 @@ static enum led_brightness tpd_led_get(struct led_classdev *led_cdev)
 	return read_tpd_led_state(asus);
 }
 
+/* Perceptual 16-step curve (gamma ~1.8) for EC PWM hotkey stepping */
+static const u8 asus_kbd_pwm_steps[] = {
+	0, 6, 10, 16, 25, 36, 49, 63, 76, 94, 113, 134, 156, 179, 204, 229, 255
+};
+
+static void asus_kbd_pwm_set(struct asus_wmi *asus, int value)
+{
+	u8 pwm = clamp_val(value, 0, ASUS_KBD_PWM_MAX_BRIGHTNESS);
+	union acpi_object args[3] = {
+		{ .integer = { .type = ACPI_TYPE_INTEGER,
+			       .value = ASUS_EC_REG_KBD_PWM } },
+		{ .integer = { .type = ACPI_TYPE_INTEGER,
+			       .value = ASUS_EC_KBD_PWM_MASK } },
+		{ .integer = { .type = ACPI_TYPE_INTEGER,
+			       .value = pwm } },
+	};
+	struct acpi_object_list arg_list = {
+		.count = ARRAY_SIZE(args),
+		.pointer = args,
+	};
+	acpi_status status;
+
+	guard(mutex)(&asus_wmi_eval_lock);
+	status = acpi_evaluate_object(asus->kbd_pwm_set_handle, NULL,
+				      &arg_list, NULL);
+	if (ACPI_FAILURE(status))
+		dev_dbg(&asus->platform_device->dev,
+			"Failed to set keyboard backlight PWM: %#x\n", status);
+}
+
+static int asus_kbd_pwm_get(struct asus_wmi *asus, int *level)
+{
+	union acpi_object args[2] = {
+		{ .integer = { .type = ACPI_TYPE_INTEGER,
+			       .value = ASUS_EC_REG_KBD_PWM } },
+		{ .integer = { .type = ACPI_TYPE_INTEGER,
+			       .value = 0x00 } },
+	};
+	struct acpi_object_list arg_list = {
+		.count = ARRAY_SIZE(args),
+		.pointer = args,
+	};
+	unsigned long long res;
+	acpi_status status;
+
+	scoped_guard(mutex, &asus_wmi_eval_lock)
+		status = acpi_evaluate_integer(asus->kbd_pwm_get_handle, NULL,
+					       &arg_list, &res);
+	if (ACPI_FAILURE(status))
+		return -EIO;
+
+	if (level)
+		*level = min_t(unsigned long long, res,
+			       ASUS_KBD_PWM_MAX_BRIGHTNESS);
+	return 0;
+}
+
+static int asus_kbd_pwm_step_up(int current_val)
+{
+	size_t i;
+
+	for (i = 0; i < ARRAY_SIZE(asus_kbd_pwm_steps); i++) {
+		if (asus_kbd_pwm_steps[i] > current_val)
+			return asus_kbd_pwm_steps[i];
+	}
+	return ASUS_KBD_PWM_MAX_BRIGHTNESS;
+}
+
+static int asus_kbd_pwm_step_down(int current_val)
+{
+	int i;
+
+	for (i = ARRAY_SIZE(asus_kbd_pwm_steps) - 1; i >= 0; i--) {
+		if (asus_kbd_pwm_steps[i] < current_val)
+			return asus_kbd_pwm_steps[i];
+	}
+	return 0;
+}
+
+static void asus_kbd_pwm_init(struct asus_wmi *asus, int *led_val)
+{
+	acpi_handle set_handle, get_handle;
+	int val;
+
+	if (!asus->kbd_led_avail || !asus->driver->quirks->kbd_led_ec_pwm)
+		return;
+
+	if (!acpi_has_method(NULL, ASUS_EC_METHOD_SET_PWM) ||
+	    ACPI_FAILURE(acpi_get_handle(NULL, ASUS_EC_METHOD_SET_PWM,
+					 &set_handle)) ||
+	    ACPI_FAILURE(acpi_get_handle(NULL, ASUS_EC_METHOD_GET_PWM,
+					 &get_handle)))
+		return;
+
+	asus->kbd_pwm_set_handle = set_handle;
+	asus->kbd_pwm_get_handle = get_handle;
+	if (asus_kbd_pwm_get(asus, &val)) {
+		asus->kbd_pwm_set_handle = NULL;
+		asus->kbd_pwm_get_handle = NULL;
+		return;
+	}
+
+	asus->kbd_led_pwm = true;
+	asus->kbd_led.max_brightness = ASUS_KBD_PWM_MAX_BRIGHTNESS;
+	*led_val = val;
+	dev_dbg(&asus->platform_device->dev,
+		"Using 256-level EC PWM keyboard backlight control\n");
+}
+
 static void kbd_led_update(struct asus_wmi *asus)
 {
-	int ctrl_param = 0;
+	int value;
 
 	scoped_guard(spinlock_irqsave, &asus_ref.lock)
-		ctrl_param = 0x80 | (asus->kbd_led_wk & 0x7F);
-	asus_wmi_set_devstate(ASUS_WMI_DEVID_KBD_BACKLIGHT, ctrl_param, NULL);
+		value = asus->kbd_led_wk;
+
+	if (asus->kbd_led_pwm) {
+		asus_kbd_pwm_set(asus, value);
+		return;
+	}
+
+	asus_wmi_set_devstate(ASUS_WMI_DEVID_KBD_BACKLIGHT,
+			      0x80 | (value & 0x7F), NULL);
 }
 
 static int kbd_led_read(struct asus_wmi *asus, int *level, int *env)
 {
 	int retval;
 
+	if (asus->kbd_led_pwm) {
+		if (env)
+			*env = 0;
+		return asus_kbd_pwm_get(asus, level);
+	}
+
 	/*
 	 * bits 0-2: level
 	 * bit 7: light on/off
@@ -1938,7 +2069,8 @@ static void do_kbd_led_set(struct led_classdev *led_cdev, int value)
 	asus = container_of(led_cdev, struct asus_wmi, kbd_led);
 
 	scoped_guard(spinlock_irqsave, &asus_ref.lock)
-		asus->kbd_led_wk = clamp_val(value, 0, ASUS_EV_MAX_BRIGHTNESS);
+		asus->kbd_led_wk = clamp_val(value, 0,
+					     asus->kbd_led.max_brightness);
 
 	if (asus->kbd_led_avail)
 		kbd_led_update(asus);
@@ -1962,7 +2094,8 @@ static int kbd_led_set(struct led_classdev *led_cdev, enum led_brightness value)
 static void kbd_led_set_by_kbd(struct asus_wmi *asus, int value)
 {
 	scoped_guard(spinlock_irqsave, &asus_ref.lock) {
-		asus->kbd_led_wk = clamp_val(value, 0, ASUS_EV_MAX_BRIGHTNESS);
+		asus->kbd_led_wk = clamp_val(value, 0,
+					     asus->kbd_led.max_brightness);
 		asus->kbd_led_notify = true;
 	}
 	queue_work(asus->led_workqueue, &asus->kbd_led_work);
@@ -2188,6 +2321,7 @@ static int asus_wmi_led_init(struct asus_wmi *asus)
 	asus->kbd_led.max_brightness = ASUS_EV_MAX_BRIGHTNESS;
 	asus->kbd_led_avail = !asus->driver->quirks->kbd_led_no_wmi &&
 			      !kbd_led_read(asus, &led_val, NULL);
+	asus_kbd_pwm_init(asus, &led_val);
 	INIT_WORK(&asus->kbd_led_work, kbd_led_update_all);
 
 	if (asus->kbd_led_avail) {
@@ -4737,18 +4871,29 @@ static void asus_wmi_handle_event_code(int code, struct asus_wmi *asus)
 		led_value = asus->kbd_led_wk;
 
 	if (code == NOTIFY_KBD_BRTUP) {
-		kbd_led_set_by_kbd(asus, led_value + 1);
+		int next = asus->kbd_led_pwm ?
+			   asus_kbd_pwm_step_up(led_value) : led_value + 1;
+
+		kbd_led_set_by_kbd(asus, next);
 		return;
 	}
 	if (code == NOTIFY_KBD_BRTDWN) {
-		kbd_led_set_by_kbd(asus, led_value - 1);
+		int next = asus->kbd_led_pwm ?
+			   asus_kbd_pwm_step_down(led_value) : led_value - 1;
+
+		kbd_led_set_by_kbd(asus, next);
 		return;
 	}
 	if (code == NOTIFY_KBD_BRTTOGGLE) {
-		if (led_value >= ASUS_EV_MAX_BRIGHTNESS)
-			kbd_led_set_by_kbd(asus, 0);
+		int next;
+
+		if (led_value >= (int)asus->kbd_led.max_brightness)
+			next = 0;
+		else if (asus->kbd_led_pwm)
+			next = asus_kbd_pwm_step_up(led_value);
 		else
-			kbd_led_set_by_kbd(asus, led_value + 1);
+			next = led_value + 1;
+		kbd_led_set_by_kbd(asus, next);
 		return;
 	}
 
diff --git a/drivers/platform/asus/asus-wmi.h b/drivers/platform/asus/asus-wmi.h
index 14f2c6c8b..ea84733dc 100644
--- a/drivers/platform/asus/asus-wmi.h
+++ b/drivers/platform/asus/asus-wmi.h
@@ -42,6 +42,7 @@ struct quirk_entry {
 	bool wmi_ignore_fan;
 	bool filter_i8042_e1_extended_codes;
 	bool kbd_led_no_wmi;
+	bool kbd_led_ec_pwm;
 	int key_wlan_event;
 	enum asus_wmi_tablet_switch_mode tablet_switch_mode;
 	int wapf;
-- 
2.55.0

