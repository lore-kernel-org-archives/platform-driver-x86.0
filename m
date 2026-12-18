Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797587239;
	b=HFOEroD4Z3rEmVe02Ip0fZx6DslrtnoNKpRjHpLXhj3Oon09yJioaxdWEz4Ipg6JtxVj
	 TJQT+XcpV1GD9hUhz3LkoSmtF3QFdLnZI9K2g7yylch2ZVtDYswpnVvBSFz9ucvmfwlaj
	 k9SVfg6VIfCRfSKdqeugAKOV+Ai7FbEB/sB43WcKpnngZ+/EEJSYLX9H9/cF1JMD5GmfM
	 dx+IL7PuJFIyEl5f8mOq6r+y5AAxsxMq2T7OE0WC+Zq7cRJLX1JCzFm/A7si4NUdLMz0a
	 eG0B/vIIILAKPLeUaWJrCPnQXLEGsdqxmDwQ5FsVZDwGhEgc9NcqFsSG63E02dnWPmw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587239;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=H2bcygSgI978j/S/+J7CPRqIWgXndGiqE1ZRfLjIycs=;
	b=wiB6/dP4X0histEC2g9xxfwNJS5OJaqqwLZPo6HEFSc9kir4BSclrIxh5E+xyKpThyUl
	 JmYhI738bEnxpjXVsALhbN1Q3LkilAwkFatfRexALUSV/2MQn5owZ4rnh5ciuOSPLt4cN
	 Mgn+OWmwCkZu3ikAFX+T5dY8/UYV3AthF+H/51pDNk+KxawMrKc5K5QhkPx0f9eBtAWbU
	 qW/aAUTESJzpIqJA2JO+4EbLveZoP+s9vjzbk2O5Hgh4Z1sIYIkyB2Qi+uRy6P/G5Bpdd
	 RtvF3omphyFll07bIm0vmwUQtzG6OGxkq3OhdVq/WSfdvX8/9xECxSSPlh1Vm6BN4Ig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xmf8sqsF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9821A606A32D;
	Fri, 18 Dec 2026 09:47:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xmf8sqsF
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797587239;
	b=qzx6G+y8wYTqZJdeBaqPSD4/0JyZCcmiM/+CvR7RHS6PpbyePHA/LJicRVtFKbSs1KQi
	 9K6Ez9PL2NO5aoFk/b229HPe5tbOfTIBk0HYZmAvX6JWS654dNGHxArgQzKblIFLgfZMS
	 mkOoAy+x0a9zcYsuen/y40B5Lm1mlbt/TLVRdQ6fRRbn9jem1KnYA8G+oBD6a71ol7YPh
	 feJp0LGdFpcynnjcv2ruI1ngXqRngeA321N2V2odJNYd7B+mieglKWvmX6siUzt1bdlNe
	 u8CRaieqRWRlQu9GsGyi0gRB2mRw/L0MZEDGQzCQQQ+w9CKhoNGIrVcE1tWaZa/x3mQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797587239;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=H2bcygSgI978j/S/+J7CPRqIWgXndGiqE1ZRfLjIycs=;
	b=FLqr6fzarP4YZJCf8czEI1fsE0DsBOhokZ743MqBIpZXqvGC7dQTbms8XPyZzn9UlHrd
	 awL3SGdqBnoSW2lEa0jr7fils67Py+owFVYMFSM30mPJpeYCCgNlIJFgFXAe2un4eS3zo
	 nxHhDxSDJ52CcTPie+MbLKqAaTRACJf9r+YEMKnQkHqDtvKv4HR1axP5fKdwO6dciHdgb
	 bmsq5dIfPQXke+eHJG4DtPg3ixFQnpRWOrGes99PHoZgEdR3N9iK9hKkghWs1jfL/RNJn
	 sdU4Jl5pZDl6nymMe1K0FtAVTi4Ihzpp3B7M7dndHhAq9U1aEcG4vNX7XH8bk04ps0A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 88CB71F000D9;
	Fri, 18 Dec 2026 09:47:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797587239;
	bh=H2bcygSgI978j/S/+J7CPRqIWgXndGiqE1ZRfLjIycs=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=Xmf8sqsFRdaCGAn2DiXPdgZoWDBfXFOKP9P87IEeAlWNTBtftm7PjdOjtrPHfpoqC
	 UZoTXRhG4XFjyyKnnW14YCdbwh8F7m9nlIziCXlDbqpt7LRNCJwIIg+R2nkK5dy8oo
	 Gakk7NvFG4QgBWQ3SgcBBHz1jxLP6eV1emBYglpoD9gmggvP4ZAZqI5naGfrRqvKS5
	 MNCsin85sYNU9bULdynn/TzpTeRjzd13aZdgUiEniXKtdX0Samp6l7IEkVkniaDr7M
	 S3NZY4VpVPjzpCXPx43+R+8z77sAIsow/UedamrxJRlNkeKhV44t9AbGIzkWsFREu1
	 J85X4JgT1cSYQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 05145537D1;
	Fri, 18 Dec 2026 09:47:18 +0000 (UTC)
From: Kristian via B4 Relay <devnull+kristianism.pm.me@kernel.org>
Date: Fri, 18 Dec 2026 17:47:17 +0800
Subject: [PATCH] platform/x86: lenovo-wmi-hotkey-utilities: Add quirk for
 83AY mic-mute LED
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
Message-Id: <20261218-yoga-13irp8-micmute-led-v1-1-e1994feb72f2@pm.me>
X-B4-Tracking: v=1; b=H4sIACUBJWsC/yXMTQqDMBBA4avIrDvQiShTryJdpMlop9QfEi2Ke
 HejXX6L9zaIElQiVNkGQX4adegT6JaBe9u+FVSfDOZuSjLEuA6tRco1jIydum6eBL/ikRz7gos
 HebaQ6jFIo8t1rp9/x/n1ETedO9j3A77lqIF7AAAA
X-Change-ID: 20261218-yoga-13irp8-micmute-led-1c8d58591d8a
To: Jackie Dong <xy-jackie@139.com>
Cc: Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797587237; l=4799;
 i=kristianism@pm.me; s=default; h=from:subject:message-id;
 bh=xh1mJgfmeX1YnldoO+8BqtzKHAsqtkk5tWL9Wz+rJHU=;
 b=1SxPPKIXJTQAAvLihhN95/3ybZPaSgiEyB804nOEt2jHxgQQV4QQYjNUkM41kFl9nqc+JLQT1
 yUb8XeAxckCCVbjk/dYga0Raw+yhn7Z5Sd9f33YqJzquREJC69quPtS
X-Developer-Key: i=kristianism@pm.me; a=ed25519;
 pk=oREU8V9BgqmHD83SZ3Lr1E/NVgJpglUX5IWjxIkgBjo=
X-Endpoint-Received: by B4 Relay for kristianism@pm.me/default with
 auth_id=1922
X-Original-From: Kristian <kristianism@pm.me>
Reply-To: kristianism@pm.me
Content-Transfer-Encoding: 7bit

From: Kristian <kristianism@pm.me>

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

Signed-off-by: Kristian <kristianism@pm.me>
---
Add a DMI quirk for the Lenovo Yoga Slim 7 Carbon 13IRP8 (83AY) so the
mic-mute LED is registered even though the firmware returns 0 from the
mic-mute LED version GET_SUPPORT query.

Testing notes:
- Verified on Lenovo Yoga Slim 7 Carbon 13IRP8, BIOS LDCN22WW,
  Linux 7.0.0-44-generic.
- The LED is on PCH GPIO 661 (pin IMGCLKOUT_2). Exporting gpio661 and
  writing 0 lit the LED; writing 1 turned it off. The pin was restored
  to value 1.
- PipeWire source mute toggles ALSA numid 42 (Dmic0 Capture Switch),
  which /sys/class/sound/ctl-led/mic/card0/list binds to the
  audio-micmute trigger.
- The patched module path was not executed in-kernel because Secure
  Boot lockdown rejects unsigned modules on this machine. The change
  was compile-tested against the running 7.0 headers and passes
  checkpatch.
---
 drivers/platform/x86/lenovo/wmi-hotkey-utilities.c | 36 ++++++++++++++++++++--
 1 file changed, 33 insertions(+), 3 deletions(-)

diff --git a/drivers/platform/x86/lenovo/wmi-hotkey-utilities.c b/drivers/platform/x86/lenovo/wmi-hotkey-utilities.c
index b3a2549..2967eb0 100644
--- a/drivers/platform/x86/lenovo/wmi-hotkey-utilities.c
+++ b/drivers/platform/x86/lenovo/wmi-hotkey-utilities.c
@@ -8,6 +8,7 @@
 #include <linux/cleanup.h>
 #include <linux/dev_printk.h>
 #include <linux/device.h>
+#include <linux/dmi.h>
 #include <linux/leds.h>
 #include <linux/module.h>
 #include <linux/wmi.h>
@@ -42,9 +43,29 @@ enum hotkey_set_feature {
 
 #define LSH_ACPI_LED_MAX 2
 
+/*
+ * Firmware on some Ideapad models implements the mic-mute LED through the
+ * WMI SET_FEATURE command, but returns 0 from GET_SUPPORT for the mic-mute
+ * LED version query.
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
@@ -102,6 +123,7 @@ static int lenovo_super_hotkey_wmi_led_init(enum mute_led_type led_type, struct
 	struct acpi_buffer input;
 	int led_version, err = 0;
 	unsigned int wmiarg;
+	bool force_micmute_led;
 	acpi_status status;
 
 	switch (led_type) {
@@ -131,13 +153,16 @@ static int lenovo_super_hotkey_wmi_led_init(enum mute_led_type led_type, struct
 	 * Output parameters define: 0 means mute LED is not supported, Non-zero means
 	 * mute LED can be supported.
 	 */
-	if (led_version == 0)
-		return 0;
+	force_micmute_led = led_type == MIC_MUTE && led_version == 0 &&
+			    (wpriv->quirks & LSH_QUIRK_MICMUTE_LED);
 
+	if (led_version == 0 && !force_micmute_led)
+		return 0;
 
 	switch (led_type) {
 	case MIC_MUTE:
-		if (led_version != WMI_LUD_SUPPORT_MICMUTE_LED_VER) {
+		if (led_version != WMI_LUD_SUPPORT_MICMUTE_LED_VER &&
+		    !force_micmute_led) {
 			pr_warn("The MIC_MUTE LED of this device isn't supported.\n");
 			return 0;
 		}
@@ -190,11 +215,16 @@ static int lenovo_super_hotkey_wmi_leds_setup(struct device *dev)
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
base-commit: 93204efc930bd7e1d6c4ac323e77b7d1bd856023
change-id: 20261218-yoga-13irp8-micmute-led-1c8d58591d8a

Best regards,
--  
Kristian <kristianism@pm.me>


