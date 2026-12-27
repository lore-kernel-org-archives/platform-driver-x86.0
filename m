Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798384881;
	b=HFM9HVvZymHOqXMxhCMwNqberLOkysT8qm+StIaUWtqYPXj3OjhC1PL5mwQMZ4rLm3Fo
	 XnrAWtwxWpL1l2Eb1LjNxflBpoxs9sczg9c5iUkSAhXayXbd4Z8Sk7WjCmtmcn8CXsYzY
	 bk4YW428IEpbGAVdc9JM2Mbg3lv+2HnFTKPamsei3Uw0G2IbWUho6sfmMk4q1yl0lWC72
	 GVQOkIEC1+S/fNAVZ/HZNh4zjH3kyx6REUYcZbIrSCH3SfLGqYgGOTm7fsTqBxIlGNgyj
	 0woYNqxkSqTPcZ99EJlUoZBkyvbyeRqCWqezKwMxESgQu0ST1lTev2JnTw02rL11qDA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798384881;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=coGbPjtt6TIksEuXvhUy1CUKC7NB1W4P7h+Ybbkau/I=;
	b=tSrlhvkProNGPbsNahxVBhMJN0yWWKtXhnFyJW15NdxWoXjnahaOj4y2P8ph2RueFEQc
	 d+GuQVNN3UNvL7sP1/T8U0DR4kmzI8dFAoLMe5cQmPBdGV1RAB0JXZh3kEwSMKUAE0wB9
	 pBOEupcCyQe17jFDLOJ9IKGxy5PT1fkG9xK3Vdrz5CK2h5W2M+ef4TSv4yds1U51qxV/G
	 plwNIg1ZemHA7OE8TqdGnAGTY11XCVLqIrWPJNKjbA6m0Pk1S5+GlGCVaJNkvl1SyMt3G
	 xtpMhxpkApLcSAiohK7uJAz5uP2B2GeFH6bRdZbNamULXS/nM/gCRCFyRz19/If2Mcg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y2k0tQyn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2052606A69E;
	Sun, 27 Dec 2026 15:21:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y2k0tQyn
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798384881;
	b=WJ462LPlYetpcuLHK/vinJv1Qj75J2/scTdQQXbaYACu1THuOPcAHKdEQClqErQO6sPX
	 zSlXYKw7SPhc2cJFxCiDhaKyBcArMm4T9TsWjINjjR+p9/jUjQCeZS8qTGwPnKA05IPJ5
	 cEj2kYiFvJDYQq43YtNZzlC4r2N8D7F/d78mEeDC5EL8NFO2LjyvG48NF9nawz0oyVper
	 NQ73hrZ+NfC7wg2GzK8VKiE4XtikaFEtzDmHE7nj3dJfgINIeinWv4K2L7dt4Z6YjNQc7
	 EWNX1wXOXTrMGUdTIwu0rRrq3AMQ26sCG5B21CZZJxOQ7C+vVkbcUbQB4TuKHvN3QZw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798384881;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=coGbPjtt6TIksEuXvhUy1CUKC7NB1W4P7h+Ybbkau/I=;
	b=Ep5wJP6LR+N3nVC4CP71z4WFcVP1ayzwYTsVsUn8NA8mJ2qyEOfYdYVKR//QRnb4KCM5
	 nBJF1EUD1zk6JRgr3IJhvTwkuEXMsWdzOk7/cw0lxWtnIQKR05OzOZj/UR+uEKXryY9+Z
	 1eAKeAtfxJPBqGYd2Vg7eScXI6ZTMT7+8RmyxbbUv9iuWnUOPlUHCx9vnLXztAL7/5/q3
	 22p+7WEPYIHBQBvYlB1NO7Qwwob1fCwjuPfzTmkT4VA5YMPexQbagdr9XOBYDyUlaCQ/3
	 fai354uVVUcM3tmR+trQNeFBTzCT2+GwRsDYNRQ9akKuD3J9fIPDNOeJGXf1QD/Dqeg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0BD021F000DE;
	Sun, 27 Dec 2026 15:21:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798384881;
	bh=coGbPjtt6TIksEuXvhUy1CUKC7NB1W4P7h+Ybbkau/I=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Y2k0tQynNLN/ccxn+h6HHQ+t5nIfimYHs1FaOmmqfcAa7JJwAkGJqry9zERFW3mtE
	 H8HhCuYkZ5n6n5mXFtR3FCoVsiUTHmUMXFPEJtkLQbHceE8Zf43lUkeE3t4wv1XWwZ
	 0KGXeLm2FebFdgkaDsKbgJT51hW2uFgnzL1jVO+TlHitrh0rZpC0VCCx599tGN7Jpf
	 3eDgJe62P21DutI+G64OJXVaKUVGP81+VB1jUd8COUOzZ/17em0Sjxxv760DvLb5fO
	 2lzdavFmVsh1Yc6JO9cj50AJUnrFBht9YNTJwVFiTBELA1UV7bTExQf7G0nXbQKIF1
	 pLd9hxzOqzjIw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8203F58119;
	Sun, 27 Dec 2026 15:21:20 +0000 (UTC)
From: Peter Favrholdt via B4 Relay <devnull+linux.how.dk@kernel.org>
Date: Sun, 27 Dec 2026 16:21:22 +0100
Subject: [PATCH 6/6] platform/lenovo: ideapad-laptop: Support WMI keyboard
 backlight OSD events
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
Message-Id: <20261227-lenovo-arm64-83sr-v1-6-8e873b6646fc@how.dk>
References: <20261227-lenovo-arm64-83sr-v1-0-8e873b6646fc@how.dk>
In-Reply-To: <20261227-lenovo-arm64-83sr-v1-0-8e873b6646fc@how.dk>
To: Sergio Melas <sergiomelas@gmail.com>, 
 Guenter Roeck <linux@roeck-us.net>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Mark Pearson <mpearson-lenovo@squebb.ca>, 
 "Derek J. Clark" <derekjohn.clark@gmail.com>, Rong Zhang <i@rong.moe>, 
 Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Ike Panhc <ikepanhc@gmail.com>, 
 Henrique de Moraes Holschuh <hmh@hmh.eng.br>, 
 Jackie Dong <xy-jackie@139.com>, Dave Carey <carvsdriver@gmail.com>
Cc: linux-hwmon@vger.kernel.org, linux-doc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, platform-driver-x86@vger.kernel.org, 
 ibm-acpi-devel@lists.sourceforge.net, Peter Favrholdt <linux@how.dk>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798384877; l=4406;
 i=linux@how.dk; s=20261224; h=from:subject:message-id;
 bh=LimXKPOxFJf8iHq2v9rp1cqaHsWKHZMWK7I9aHfRjnM=;
 b=0b6R8sRFqvHUfBX90axe8aMxX9SkZZBFY7RUhVCaaqXNlAZ1jcejvf5piCKLnvVIhlRIXcfnm
 nXdNYn5eTloD2ZnmBFZzUchK8dwTsAZm1HVk9Rkm3US09KaCF/6Dki/
X-Developer-Key: i=linux@how.dk; a=ed25519;
 pk=cbkfs6tFdODedO7bUx/BY9J8nSjRKU9ajNzIcwblsC8=
X-Endpoint-Received: by B4 Relay for linux@how.dk/20261224 with
 auth_id=1987
X-Original-From: Peter Favrholdt <linux@how.dk>
Reply-To: linux@how.dk
Content-Transfer-Encoding: 7bit

From: Peter Favrholdt <linux@how.dk>

On the Lenovo Yoga Pro 9 15N1X11 (83SR), the embedded controller manages
the tristate/auto keyboard backlight directly on Fn+Space and reports
state transitions over the Lenovo WMI event GUID
(8FC0DE0C-B4E4-43FD-B0F3-8871711C1294) using event codes 0x40..0x43
(Off, Low, High, Auto), without exposing ACPI read/write methods.

Register platform::kbd_backlight at probe time on DMI-matched models
when this WMI event GUID is present without EC VPC/KBLC methods
(treating software brightness writes as no-ops so systemd-backlight and
UPower/desktop OSD daemons bind cleanly at login), and report hardware
state transitions via led_classdev_notify_brightness_hw_changed().

Signed-off-by: Peter Favrholdt <linux@how.dk>
---
 drivers/platform/lenovo/ideapad-laptop.c | 54 ++++++++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)

diff --git a/drivers/platform/lenovo/ideapad-laptop.c b/drivers/platform/lenovo/ideapad-laptop.c
index 830359d99a..658110ba86 100644
--- a/drivers/platform/lenovo/ideapad-laptop.c
+++ b/drivers/platform/lenovo/ideapad-laptop.c
@@ -238,6 +238,7 @@ struct ideapad_private {
 		bool usb_charging         : 1;
 		bool ymc_ec_trigger       : 1;
 		bool has_vpc_ec           : 1;
+		bool kbd_bl_wmi_osd       : 1;
 	} features;
 	struct {
 		int initialized; /*  0: initializion pending/ongoing/failed
@@ -1902,6 +1903,9 @@ static int ideapad_kbd_bl_brightness_parse(struct ideapad_private *priv, unsigne
 
 static int ideapad_kbd_bl_hw_brightness_get(struct ideapad_private *priv)
 {
+	if (priv->features.kbd_bl_wmi_osd)
+		return priv->kbd_bl.last_hw_brightness;
+
 	return ideapad_kbd_bl_kblc(priv, KBD_BL_OP_GET_BRIGHTNESS, 0);
 }
 
@@ -1927,6 +1931,9 @@ static int ideapad_kbd_bl_hw_brightness_set(struct ideapad_private *priv,
 {
 	int ret;
 
+	if (priv->features.kbd_bl_wmi_osd)
+		return 0;
+
 	guard(mutex)(&priv->kbd_bl.mutex);
 
 	ret = ideapad_kbd_bl_kblc(priv, KBD_BL_OP_SET_BRIGHTNESS, hw_brightness);
@@ -2107,6 +2114,25 @@ static int ideapad_kbd_bl_init(struct ideapad_private *priv)
 	return 0;
 }
 
+static void ideapad_kbd_bl_wmi_notify(struct ideapad_private *priv,
+				      unsigned int hw_brightness)
+{
+	int brightness;
+
+	if (unlikely(priv->kbd_bl.initialized <= 0))
+		return;
+
+	guard(mutex)(&priv->kbd_bl.mutex);
+
+	brightness = ideapad_kbd_bl_brightness_parse(priv, hw_brightness);
+	if (brightness < 0 || priv->kbd_bl.last_hw_brightness == hw_brightness)
+		return;
+
+	ideapad_kbd_bl_notify_hw_control(priv, hw_brightness);
+	priv->kbd_bl.last_hw_brightness = hw_brightness;
+	led_classdev_notify_brightness_hw_changed(&priv->kbd_bl.led, brightness);
+}
+
 static void ideapad_kbd_bl_exit(struct ideapad_private *priv)
 {
 	if (priv->kbd_bl.initialized <= 0)
@@ -2213,6 +2239,17 @@ static void ideapad_sync_touchpad_state(struct ideapad_private *priv, bool send_
 	priv->r_touchpad_val = value;
 }
 
+static const struct dmi_system_id kbd_bl_wmi_osd_dmi_table[] = {
+	{
+		/* Lenovo Yoga Pro 9 15N1X11 */
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "LENOVO"),
+			DMI_MATCH(DMI_PRODUCT_NAME, "83SR"),
+		},
+	},
+	{ }
+};
+
 static const struct dmi_system_id ymc_ec_trigger_quirk_dmi_table[] = {
 	{
 		/* Lenovo Yoga 7 14ARB7 */
@@ -2739,6 +2776,17 @@ static int ideapad_check_features(struct ideapad_private *priv)
 		}
 	}
 
+#if IS_ENABLED(CONFIG_ACPI_WMI)
+	if (!priv->features.kbd_bl && !priv->features.has_vpc_ec &&
+	    dmi_check_system(kbd_bl_wmi_osd_dmi_table) &&
+	    wmi_has_guid("8FC0DE0C-B4E4-43FD-B0F3-8871711C1294")) {
+		priv->features.kbd_bl = true;
+		priv->features.kbd_bl_wmi_osd = true;
+		priv->kbd_bl.type = KBD_BL_TRISTATE_AUTO;
+		priv->kbd_bl.last_hw_brightness = KBD_BL_AUTO_MODE_HW_BRIGHTNESS;
+	}
+#endif
+
 	return 0;
 }
 
@@ -2813,6 +2861,12 @@ static void ideapad_wmi_notify(struct wmi_device *wdev, union acpi_object *data)
 		if (data->integer.value == 0x02 || data->integer.value == 0x03)
 			ideapad_fn_lock_led_notify(priv, data->integer.value == 0x02);
 
+		/* 0x40..0x43 keyboard backlight OSD (Off / Low / High / Auto) */
+		if (data->integer.value >= 0x40 && data->integer.value <= 0x43) {
+			ideapad_kbd_bl_wmi_notify(priv, data->integer.value - 0x40);
+			break;
+		}
+
 		ideapad_input_report(priv,
 				     data->integer.value | IDEAPAD_WMI_KEY);
 

-- 
2.55.0


