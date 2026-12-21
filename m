Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797874439;
	b=U5rXhne0X8DK8ZAK/l2mZKWERs9tO8cCUAfrbjKJkvfhlSUOa2F7jUYxHKAGQSEEHJO3
	 30r6vKorjPp7Y6kBfQ8DEPVH1lmF03B0E0qjjAuMrJZrMEbWEZ3tGOsFxCP0bZVWV0TyT
	 gNlwRRi1bLhpSxejok5efx1Aw0SzhKUkyeeoDZFl56j3NL+hwo6IrXPsz9bVbYrluefZd
	 gHXiGLFZP6XknUBCs/KkjmDjQAxaeRlki73OArnXcOzqnnj2oui1OHt+e2IQ6ibhJagdw
	 SllUnCgKFAyLgFqx2ES09wQgTWM7/ooHVapC8bK1jXavKTBD8/+z6NLK99Xy0/ZQIWw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874439;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=QA2syuLaQ9syCex+H62dwiJ86c0HprDLGWDZAQgiphI=;
	b=WaxesblEr6MCM4J+Gkd+TiPsWgVVNwZ1WYZOv6NO6gyOuqkV67uorf/m7NYCmAieeKj1
	 t3PPfPOWCoUvDQOn7h8HXA17a5DxtwJmbq5B1tkFCCNn3eLmYcEKSipmwVBx5qcJ78Jsj
	 rPM5wPsJJklrPcuN9A4aETP+brlcjTOcwrq/rcBTCccuT6l0tATX80st1JRUMN0HZSggK
	 2K+bHn9DPPxeyma7TBxgg7Ca1LYvnr9lnGOp5y1cEAdfZ2Nl9ALbF8cYP9yc9pVGernEK
	 KUrdOByk1faYqj6eS9qnyMzf7MiGn1Ww26PMuVJGO2X68QMHy8fAuDz5VFZ+RgWC/XA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q2iuc+kO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E5DC606EB02;
	Mon, 21 Dec 2026 17:33:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q2iuc+kO
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797874439;
	b=E3aqQwoeImoTrpodGtY8cyhSw37f6fpVpNeVf31w/caAie2ec5Y17J7JpfxoJ7NPmXod
	 pOaj//aqec4tq6dJxPxYfjYfdTD0/bTOc9fUKfyTWZBd8tnOgelf7u4W6po7eLmWOm6R6
	 VPfa0F+sIBOa7Uh3r9MpYx27dQuTuaMo2EusWhAJsZFvg9ZYJ7WSW7bE0F39380yST025
	 KNa6BJ5WcFS8msm8h4spnF72qV3NDJzJmt6hZ2OJg1LwN/xPuyZjqd5pyWAhQm7KUvz+X
	 aJ2Qq4vV9F5KomOK+Ecth6TkkKLKmjWyO/WoskYvySWqbxlfOzEqGxJIHRKCHSmj9bg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797874439;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=QA2syuLaQ9syCex+H62dwiJ86c0HprDLGWDZAQgiphI=;
	b=q9DduQnEadY8CBN69aGx5kiDkxm/wSqqr5ZI6feh1DLnFT2EtIBVJZmTiV5RCbL7fo54
	 OJOs8dgP/dFBidTBN4vnii92WkLym5PxyVJyeyLB4cxQ8aJoW8iBFkY++wMhmUggitj3X
	 xQJ0O6hosIhLL58e9WaCrp9gnv8eHGyFqFNhd+N0x+KNBdz2UkYIfsHOuLlRq4BXuubJI
	 G7Fq4//CzUTQKVGz7yvh0QFat5/v9Q98HOCNZRLPe8H2WuyMrZtU0TfiCEjxJyoNY5qEG
	 BV5Hm03C7IDAVhfrSErGtpunbX0ULNXJTBIp7Puyqlim/+UCSbBkpI5jjFlCsOdUi4Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 49DA01F00ACA;
	Mon, 21 Dec 2026 17:33:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874439;
	bh=QA2syuLaQ9syCex+H62dwiJ86c0HprDLGWDZAQgiphI=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=Q2iuc+kOxvliQmptKXQ0IOLeGDsY6rtmWTuyJAcPnfrg93X/t0sIwDdurwgzaqXMu
	 Gr0JAE3Z11hpaJ2C6Qxx2bUDClpsaV4iA4hmQ7LbXeJ8G8eUJ61f9u6KjlNYYrjPXF
	 PuI48p3KDPY50AZpj/ciqcbIGxmijaIQTvzQfrFnN4Icjl5G4lS6rh1WVBcjqP1/RN
	 ZLfg35Gnd3oLJn8HWzYPEmvqCKlZ5/UZDspBfilti3O/XPYMN3ShQy6lolhvjtQ3BW
	 S91EA+zPkcP8l7d1bGvlj8aZlpJIR4qJoYuMaNbxHquaAWx9x5tNlXtRCUkEFxzi6p
	 jpaSWSz5cNtbA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9EA9B563B6;
	Mon, 21 Dec 2026 17:33:57 +0000 (UTC)
From: Kristian Pios via B4 Relay <devnull+kristianism.pm.me@kernel.org>
Date: Tue, 22 Dec 2026 01:33:56 +0800
Subject: [PATCH v2] platform/x86: lenovo-wmi-hotkey-utilities: Add quirk
 for 83AY mic-mute LED
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261222-yoga-13irp8-micmute-led-v2-1-c99ac79ae83b@pm.me>
X-B4-Tracking: v=1; b=H4sIAANjKWsC/yXMyw6CMBBG4Vchs3YSmVqjvophQctfHCOXtGA0h
 Hen6PJbnLNQQlQkuhULRbw16dBnyKEg/6j7FqxNNslRzqWI8Hdoay6NxvHCnfpunsAvNAxrgrX
 OXF04Ua7HiKCf3/le/Z1m94Sf9h2t6wbJlxGTewAAAA==
X-Change-ID: 20261222-yoga-13irp8-micmute-led-e53f55b39bf4
To: Jackie Dong <xy-jackie@139.com>, 
 Mark Pearson <mpearson-lenovo@squebb.ca>, 
 "Derek J. Clark" <derekjohn.clark@gmail.com>, Rong Zhang <i@rong.moe>
Cc: Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797874435; l=5414;
 i=kristianism@pm.me; s=default; h=from:subject:message-id;
 bh=JRqm+qZUY+Nq/lwLgL5NLjGIU3VAwSkstwl7GNtqu7c=;
 b=G0HjIJ/7YASerp6kiWpZ1m2hhwKWFxoibINF4f4kb9mHRr48/ftcLVYqs9hxA7y+qR+IOoUWr
 556fd20w4fBDEvZxF7O0kCC+r9rSGQqWZ0TGNHvz4xqCNPMsrjJG5T+
X-Developer-Key: i=kristianism@pm.me; a=ed25519;
 pk=oREU8V9BgqmHD83SZ3Lr1E/NVgJpglUX5IWjxIkgBjo=
X-Endpoint-Received: by B4 Relay for kristianism@pm.me/default with
 auth_id=1922
X-Original-From: Kristian Pios <kristianism@pm.me>
Reply-To: kristianism@pm.me
Content-Transfer-Encoding: 7bit

From: Kristian Pios <kristianism@pm.me>

The Lenovo Yoga Slim 7 Carbon 13IRP8 (DMI product name 83AY) has a
microphone mute LED controlled through the Lenovo Utility Data WMI
SET_FEATURE command. The ACPI WMSK method implements SET_FEATURE ids
1 and 2 as SGOV(0x09070015, 0) and SGOV(0x09070015, 1), which drive
PCH GPIO line 661 (pin IMGCLKOUT_2, active low).

However, the firmware's GET_SUPPORT response for the mic-mute LED
version query (20) is 0, so the driver treats the LED as unsupported
and does not register platform::micmute. Toggling the GPIO directly
confirms that it drives the mic-mute LED.

Add a DMI quirk for 83AY to register the mic-mute LED despite the
zero version response. The existing SET_FEATURE path then lets the
audio-micmute LED trigger control the hardware.

Co-developed-by: Rong Zhang <i@rong.moe>
Signed-off-by: Rong Zhang <i@rong.moe>
Signed-off-by: Kristian Pios <kristianism@pm.me>
---
Thanks for the review, Rong. Changes in v2:
- Add the LENOVO driver maintainers to To/Cc.
- Use Kristian Pios as the full sign-off name.
- Include linux/bits.h for BIT().
- Rework force_led_version handling and reverse-xmas-tree ordering.
- Add Rong Zhang's Co-developed-by tag.
- Add in-kernel runtime test results.

Testing:
- Tested on Lenovo Yoga Slim 7 Carbon 13IRP8 (DMI 83AY), BIOS LDCN22WW,
  Linux 7.0.0-44-generic, with Secure Boot enabled and the MOK signing
  key enrolled. The test build uses the 7.0 devm_kzalloc equivalent
  because the running headers predate devm_kzalloc_obj.
- Loaded the patched module over the stock driver: platform::micmute was
  registered, PipeWire mute/unmute toggled the LED through ALSA numid 42
  and the audio-micmute trigger, and dmesg showed no ACPI/WMI errors.
- Ran an s2idle suspend/resume cycle with rtcwake: LED state survived,
  and mute/unmute still updated the LED afterward.
- Restored the stock module after testing.

Link: https://lore.kernel.org/all/20261218-yoga-13irp8-micmute-led-v1-1-e1994feb72f2@pm.me/
---
 drivers/platform/x86/lenovo/wmi-hotkey-utilities.c | 33 +++++++++++++++++++++-
 1 file changed, 32 insertions(+), 1 deletion(-)

diff --git a/drivers/platform/x86/lenovo/wmi-hotkey-utilities.c b/drivers/platform/x86/lenovo/wmi-hotkey-utilities.c
index b3a2549..b48c1da 100644
--- a/drivers/platform/x86/lenovo/wmi-hotkey-utilities.c
+++ b/drivers/platform/x86/lenovo/wmi-hotkey-utilities.c
@@ -5,9 +5,11 @@
  *  Copyright (C) 2025	Lenovo
  */
 
+#include <linux/bits.h>
 #include <linux/cleanup.h>
 #include <linux/dev_printk.h>
 #include <linux/device.h>
+#include <linux/dmi.h>
 #include <linux/leds.h>
 #include <linux/module.h>
 #include <linux/wmi.h>
@@ -42,9 +44,29 @@ enum hotkey_set_feature {
 
 #define LSH_ACPI_LED_MAX 2
 
+/*
+ * The Lenovo Yoga Slim 7 Carbon 13IRP8 (83AY) implements the mic-mute LED
+ * through the WMI SET_FEATURE command, but returns 0 from GET_SUPPORT for
+ * the mic-mute LED version query.
+ */
+#define LSH_QUIRK_MICMUTE_LED	BIT(0)
+
+static const struct dmi_system_id lsh_wmi_dmi_quirks[] = {
+	{
+		/* Lenovo Yoga Slim 7 Carbon 13IRP8 */
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "LENOVO"),
+			DMI_MATCH(DMI_PRODUCT_NAME, "83AY"),
+		},
+		.driver_data = (void *)LSH_QUIRK_MICMUTE_LED,
+	},
+	{}
+};
+
 struct lenovo_super_hotkey_wmi_private {
 	struct led_classdev cdev[LSH_ACPI_LED_MAX];
 	struct wmi_device *led_wdev;
+	unsigned long quirks;
 };
 
 enum mute_led_type {
@@ -100,6 +122,7 @@ static int lenovo_super_hotkey_wmi_led_init(enum mute_led_type led_type, struct
 	struct lenovo_super_hotkey_wmi_private *wpriv = dev_get_drvdata(dev);
 	struct acpi_buffer output = { ACPI_ALLOCATE_BUFFER, NULL };
 	struct acpi_buffer input;
+	int force_led_version = 0;
 	int led_version, err = 0;
 	unsigned int wmiarg;
 	acpi_status status;
@@ -107,6 +130,8 @@ static int lenovo_super_hotkey_wmi_led_init(enum mute_led_type led_type, struct
 	switch (led_type) {
 	case MIC_MUTE:
 		wmiarg = WMI_LUD_GET_MICMUTE_LED_VER;
+		if (wpriv->quirks & LSH_QUIRK_MICMUTE_LED)
+			force_led_version = WMI_LUD_SUPPORT_MICMUTE_LED_VER;
 		break;
 	case AUDIO_MUTE:
 		wmiarg = WMI_LUD_GET_AUDIOMUTE_LED_VER;
@@ -131,10 +156,11 @@ static int lenovo_super_hotkey_wmi_led_init(enum mute_led_type led_type, struct
 	 * Output parameters define: 0 means mute LED is not supported, Non-zero means
 	 * mute LED can be supported.
 	 */
+	if (led_version == 0)
+		led_version = force_led_version;
 	if (led_version == 0)
 		return 0;
 
-
 	switch (led_type) {
 	case MIC_MUTE:
 		if (led_version != WMI_LUD_SUPPORT_MICMUTE_LED_VER) {
@@ -190,11 +216,16 @@ static int lenovo_super_hotkey_wmi_leds_setup(struct device *dev)
 static int lenovo_super_hotkey_wmi_probe(struct wmi_device *wdev, const void *context)
 {
 	struct lenovo_super_hotkey_wmi_private *wpriv;
+	const struct dmi_system_id *dmi_id;
 
 	wpriv = devm_kzalloc_obj(&wdev->dev, *wpriv);
 	if (!wpriv)
 		return -ENOMEM;
 
+	dmi_id = dmi_first_match(lsh_wmi_dmi_quirks);
+	if (dmi_id)
+		wpriv->quirks = (unsigned long)dmi_id->driver_data;
+
 	dev_set_drvdata(&wdev->dev, wpriv);
 	wpriv->led_wdev = wdev;
 	return lenovo_super_hotkey_wmi_leds_setup(&wdev->dev);

---
base-commit: b066eaaed50ccb04e93a71a1e5015d50a3fd8fbf
change-id: 20261222-yoga-13irp8-micmute-led-e53f55b39bf4

Best regards,
--  
Kristian Pios <kristianism@pm.me>


