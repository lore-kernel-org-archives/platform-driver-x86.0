Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796458251;
	b=MYPWp26Z+p7sCLOnvkwflEAaZ5QkIyT1CVZQvANxGwG7GzmZvAXlKRDSrdkcVTIIe7uf
	 1ssuprP3zfW0tjxiLvpm4UOlx+07HyOlJpB8sPMv/1nZwywpMoXG06A5nDjrpbPFEtpQQ
	 afYBy0NYg3+mly2/dm4qHDQT1tLirgnxvhlsfYWmu2hn185NotxsYGnFgx6J/Tzi+AiUD
	 0yfMNlW1I4N7Azzat2SA9zIk+hCjQCRa2ywOMlJBvLEKcRNJkJGRwWMSBAgxXG09ByVue
	 DG1sx1WGhFuKWmxM8Nh0XyUmJrl8oCEtXwsPY7ioGXXoGV0L9fOx54l7cGPlauZvNDA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796458251;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=74mc4WAyq9wKo8wnCXRwOcp23gkO3fpTsOPQwm6zFiI=;
	b=FAJ9MsUmZ2wuXBflV+ENLY8Vg5rHpFzl95hVRSkYPcTUsARXdIVs8oSVH7EMn12Hmr9I
	 QukugCkZ8xYU7ERK/q49qquMRa9Ldyy5LwJguAt46hUNgwzPnCSuwraoCltmMEcw9DDK0
	 Itjkbbd7NC+NQSGJUTrNjElbYfPSUMCKwTAVcMhr9FU/npJvQYqTuGdx5Vc6ErZMLsFJ8
	 aNguNJWyMJSPelCxdFHa9GydxGHh+GeoCiE3VvC3VrEjEy4eYv7AeISS/n+/B4qzUf9w7
	 1Y0LKGBqvFPvLcTE5jsHsM1EHoO9/Q9QbUGJ3Gbs7jNtzg6/jELvKCaANlEPqT50H8w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JT42o2U+;
	arc=fail smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97F14606A32F;
	Sat,  5 Dec 2026 08:10:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JT42o2U+
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796458251;
	b=xm9z4r7BW7e4cuk0dS8VI25pWikiWsoMSUE/iOziJdTV81rI43WbMbVbvSVVdAaCPvKV
	 1MAOJnm0hmZQIDppbGpG8Tb5q14NSc118HsTkT0KeNKEXbI5I/GNryIBazBMPjpT/sq4S
	 zvORm2DzeTzpFFmz7jM0hU6M/S+NM90ElPuQ35tLtjZ/cUFFXACY1Jwx7/qVPiSkyHjlo
	 bCd2CgccVmFPJhO5n1d5Z56A4xcvBmj/flBLwOfAkeksaun4Gw1iGm+MYevjCy+XPdMjL
	 5evY0hKMOJSoXr8/51Y7P+cZgC+5AiX/NUT7VlDH4ipvgDHUip022QMf7OSvMnem22w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796458251;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=74mc4WAyq9wKo8wnCXRwOcp23gkO3fpTsOPQwm6zFiI=;
	b=jp2xCxx7LrG9l/1+/A800FHa/SrIP7EKtJJpor6E6Q3tcDaIbEajD2u1RYi36fKUs/JC
	 +sYQL6TjlDw+JA+1m8q2iJbp3mdm9G4ZAlMkSoNvvFsQ3SzyHekOUtsER//AlK/3DRdIv
	 GvTky16xNHF0YPWV2RyyATZLh6NCr34Iyb3qQoh/srcMh+KeDWKyhznnbW2XJh1chYDpy
	 hUYsWnREWreQACeWvlFhO/din2IEMQO5uXD/gfCP28WEp+4kDX1UxP++ExNklnX5D+Tjb
	 z3ruookafXF4f6VKLj2ZTmK1oqiIZpHpZV32jIQq0R1sd2ANZ2tQFM987S0FPDP/YcA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9CC2E1F00A07;
	Sat,  5 Dec 2026 08:10:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796458251;
	bh=74mc4WAyq9wKo8wnCXRwOcp23gkO3fpTsOPQwm6zFiI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=JT42o2U+iFnkZo4+F+zqZAC/rBhLQ18DhNTHRDh8dSUgnL664Duh8rX5pyqwtlEpE
	 x204jiLUrT79s59kOETL+CXT4pCC6YTgY2LQl0A5T8QYyQLrqkR7WWiQdISpg1Hf9Z
	 f0ArZz9Svm6+apDmAvAXoM/hGKsKaW+wmgSKM/mE5fqlS/kli2tXy4S0A2bCGXe0gZ
	 HR0iWg8m2eHgXm49+I/olSIAbK0bxDNsjx8xw9Kfu8YaXbBwUjUkLAJlkhwgx7InGv
	 NIY0bZ/OB3gqumRLFvpRvveWcwhYzfi6siXw8HJTqg2U26nfPiC6rxz1W8snRZkKdv
	 r4u76Auf8rX4Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 26A0F50218;
	Sat,  5 Dec 2026 08:10:50 +0000 (UTC)
From: Farhan via B4 Relay <devnull+khan.10.0412.gmail.com@kernel.org>
Date: Sat, 05 Dec 2026 13:10:49 +0500
Subject: [PATCH 1/3] platform/x86: uniwill-laptop: Optionally apply
 keyboard backlight levels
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
Message-Id: <20261205-rp15-v1-1-ae8475100ed4@gmail.com>
References: <20261205-rp15-v1-0-ae8475100ed4@gmail.com>
In-Reply-To: <20261205-rp15-v1-0-ae8475100ed4@gmail.com>
To: Armin Wolf <W_Armin@gmx.de>, Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Farhan <khan.10.0412@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796458248; l=3949;
 i=khan.10.0412@gmail.com; s=20261015; h=from:subject:message-id;
 bh=/3Vqdh6jjw0BPV6yX3qWldjTgNs5c5AOxH6v/ikSy8M=;
 b=VQBDJTb5cStwZmet418q7V3yFfjDVOU79sygTD3q0wkgJzN+sG9CsbZ16B/0pTVeRbIfNMxxJ
 g58Mr7vEs/fCsk5P5Cov0y+D7JW+ZVVd6jGYTLGNgx/nmsI4Wrmwf3h
X-Developer-Key: i=khan.10.0412@gmail.com; a=ed25519;
 pk=RYXGxEnc8JS0U9o2+L5ep74H0QzCy/meWJdVhjgwcQE=
X-Endpoint-Received: by B4 Relay for khan.10.0412@gmail.com/20261015 with
 auth_id=1749
X-Original-From: Farhan <khan.10.0412@gmail.com>
Reply-To: khan.10.0412@gmail.com
Content-Transfer-Encoding: 7bit

From: Farhan <khan.10.0412@gmail.com>

Once the driver has enabled manual control, the EC on some devices keeps
reporting UNIWILL_OSD_KB_LED_LEVEL* events when the keyboard backlight
keys are pressed, but no longer changes the backlight itself. The driver
then only notifies userspace about a brightness change that never
happened, so the keys appear to do nothing: brightness_hw_changed shows
the new level while the brightness attribute keeps the old one.

Add a device descriptor flag for such devices which makes the driver
write the reported level to the EC before notifying userspace.

Assisted-by: LLM
Signed-off-by: Farhan <khan.10.0412@gmail.com>
---
 drivers/platform/x86/uniwill/uniwill-acpi.c | 36 ++++++++++++++++++++---------
 1 file changed, 25 insertions(+), 11 deletions(-)

diff --git a/drivers/platform/x86/uniwill/uniwill-acpi.c b/drivers/platform/x86/uniwill/uniwill-acpi.c
index e2a6a704e..1f1d62c39 100644
--- a/drivers/platform/x86/uniwill/uniwill-acpi.c
+++ b/drivers/platform/x86/uniwill/uniwill-acpi.c
@@ -408,6 +408,7 @@ struct uniwill_data {
 	struct mc_subled led_mc_subled_info[LED_CHANNELS];
 	bool kbd_led_single_color;
 	u8 kbd_led_max_brightness;
+	bool kbd_led_apply_level;
 	unsigned int last_kbd_status;
 	union {
 		struct {
@@ -434,6 +435,12 @@ struct uniwill_device_descriptor {
 	unsigned int features;
 	bool kbd_led_single_color;
 	u8 kbd_led_max_brightness;
+	/*
+	 * Some ECs only report the new keyboard backlight level when the
+	 * brightness keys are pressed while the driver controls the EC,
+	 * but do not apply it themselves.
+	 */
+	bool kbd_led_apply_level;
 	u8 lightbar_max_intensity;
 	/* Executed during driver probing */
 	int (*probe)(struct uniwill_data *data);
@@ -1670,6 +1677,17 @@ static int uniwill_led_init(struct uniwill_data *data)
 							 &init_data);
 }
 
+#define KBD_LED_MASK	(KBD_BRIGHTNESS_MASK | KBD_APPLY | KBD_POWER_OFF)
+
+static int uniwill_kbd_led_write_brightness(struct uniwill_data *data, int brightness)
+{
+	/* KBD_POWER_OFF is always implicitly cleared */
+	unsigned int regval = FIELD_PREP(KBD_BRIGHTNESS_MASK, brightness) | KBD_APPLY;
+
+	/* We must ensure that the "apply" bit is always written */
+	return regmap_write_bits(data->regmap, EC_ADDR_KBD_STATUS, KBD_LED_MASK, regval);
+}
+
 static int uniwill_notify_kbd_led(struct uniwill_data *data, int brightness)
 {
 	struct led_classdev *led_cdev;
@@ -1708,6 +1726,12 @@ static int uniwill_notify_kbd_led(struct uniwill_data *data, int brightness)
 
 	guard(mutex)(&led_cdev->led_access);
 
+	if (data->kbd_led_apply_level) {
+		ret = uniwill_kbd_led_write_brightness(data, brightness);
+		if (ret < 0)
+			return ret;
+	}
+
 	/* Sync the LED brightness with the actual hardware state */
 	ret = led_update_brightness(led_cdev);
 	if (ret < 0)
@@ -1718,17 +1742,6 @@ static int uniwill_notify_kbd_led(struct uniwill_data *data, int brightness)
 	return 0;
 }
 
-#define KBD_LED_MASK	(KBD_BRIGHTNESS_MASK | KBD_APPLY | KBD_POWER_OFF)
-
-static int uniwill_kbd_led_write_brightness(struct uniwill_data *data, int brightness)
-{
-	/* KBD_POWER_OFF is always implicitly cleared */
-	unsigned int regval = FIELD_PREP(KBD_BRIGHTNESS_MASK, brightness) | KBD_APPLY;
-
-	/* We must ensure that the "apply" bit is always written */
-	return regmap_write_bits(data->regmap, EC_ADDR_KBD_STATUS, KBD_LED_MASK, regval);
-}
-
 static int uniwill_kbd_led_read_brightness(struct uniwill_data *data)
 {
 	unsigned int regval;
@@ -2442,6 +2455,7 @@ static int uniwill_probe(struct platform_device *pdev)
 	data->features = device_descriptor.features;
 	data->kbd_led_single_color = device_descriptor.kbd_led_single_color;
 	data->kbd_led_max_brightness = device_descriptor.kbd_led_max_brightness;
+	data->kbd_led_apply_level = device_descriptor.kbd_led_apply_level;
 	data->lightbar_max_intensity = device_descriptor.lightbar_max_intensity;
 
 	/*

-- 
2.53.0


