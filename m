Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798384881;
	b=WIukW+WyM+GR9dCZfAWjN8xpiGXHTORuNrkamWa9DxAUnM2ZQC7bQsnhNT/turhniJ8l
	 LpUBjHoWJw/TQFlazLEU0exI1zXQJoyiA0mVpbHYSF83ChjPeNwGI5qQY4S0FBf7LaSEI
	 ea2Fob8ppEyK1I9ddXVM1jcdgoJAGVM1LbD5ggXU7E1UkWCQoRJ3dai6xV2UQsSbd2gsh
	 gIrZ+0GET8R0uRKkP31Awg0ZloCvvhO5ls7fcrn9v6ihsNFV5UXCTv5WJYPVHkeb4lUUx
	 u0/V2uSBz2KJpG9dPUd9RDW/EHt2yW/8THCJqJIv/Q5ww2OkAv8jdkPqCvh6+aXPHYw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798384881;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2+LX/wWRq3sSnlT5J7QXBjsRjkPijJOULLCYF24ZucM=;
	b=fcGZvReY3RJgO6beLUjETs8I8bUVDyz0bdL1V0QMGBaaemhcAwdpSKrKlZDcOxveGeVw
	 HfoZaJvyb7Wp2Fx7tFwuLwtVb/VZgEtEKs8OuA8tQF6pabdBJqZy3ykKLlVdl5/iREndd
	 5EpozlgNJ/ZTBENStP2bVyguol34DqJstXcgx1zTgUpy6vanzUiW/p32cTZo2jEcKSb4g
	 cDXsMR/MHbw7zq/B3AswMrlKB0ACD6miR5vwLs7ArJaWdd03/2nQhAvuQvzp2Nnt6vHB6
	 2OXjpU1TLqbxdC4a6wl60RBA6uBcbb6MSKNmyJ0glWzi7Hqi/P+f2EkdktHOV/TEOuw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cU8yubZ9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40C27606A338;
	Sun, 27 Dec 2026 15:21:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cU8yubZ9
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798384881;
	b=V+dsYrxPObiTo27GTabn4DjvfeDs2ih+UhHr+YSRH+1h+Fl5cytOElv2BmYFt+UhCdc6
	 RIYMeyWt6JXx1tetggFf+lIl2/Ubi8vuZffoeQ91u9WF30zEknAkFBFJuLnW9f0lCGXX+
	 wH21kQrNGjFW0zsy7cbTdKl5OxYs27962JeZFLZbq64HeXY0eWUmKHh4iAC3A3iYAvzLh
	 +LIF/swOWrl1BPsGn8aPcgHispJx81pbxdFxeiwnhAvCWCo7lT9aAFmFLgR/Gq/Qo07XK
	 ukq11bLbAzjdTZNec9pbl16YWRwXsA+HDD2HaqE193AJtE13hqS1lGgkizsqAF2rtiw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798384881;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2+LX/wWRq3sSnlT5J7QXBjsRjkPijJOULLCYF24ZucM=;
	b=1cGXmsLBDZ6bh0NWTPmMoczRiUpVLOzFpIQX0tz+I9xqxT+2gmpHIIInocY5KfDDlGtw
	 JW8sa1o2x46AMyjfLvk5qBxxrzmv1YzxiG7yXibec75BHHlXFBLEUFwVF1IBQyouSvwo2
	 r6xa3bcHyGWEGQ1T5EG1aHSetFvvfg7X2eF6bmPghYjz+DjJUFknBDsxYqDDB1ANjvinX
	 wqVTnz7aq49iVhG+b7JtPncNumsbXOtkrb11H/6UPE+y+G4n6MgBW+lgFaqHWopKj7P4U
	 7S6Kc6srg5lJDkCaIP0VpHCs/xImPIIqwaEO6FjK8qPwW+BgQfOXCI5h2otOyUzm12w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 59AEF1F000DB;
	Sun, 27 Dec 2026 15:21:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798384881;
	bh=2+LX/wWRq3sSnlT5J7QXBjsRjkPijJOULLCYF24ZucM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=cU8yubZ9DNN8Ld7laRmivhLS9j5+SWXnvsjsUJqLP3k8plGHouJsqTxLXvgGpGq/k
	 G6P461wCYxm39ZyQ6+2AvoQorKav5H1wNaGJafIJ6yKZh2eZPx3i6WrUeP+lcTbYc6
	 8AM9KaxQxZHz/qdznb31yC1SkYyxMfrJMAEKwuI+uUtbF6kErL+Udj9HrBjC9iURYB
	 IK9/T9CfhfwSqbUYMu9rbfYYvEefdzMs5P2Rs0gLbKjkZwwpPpTiuZI27lmSDe1neQ
	 GW+/LDh4jDM4J3ruZTsCYbKy0Lsu4RSOQ/y11u2mtnmiAsWpKGBHkkYA7pYSRsMptp
	 PJDJnHqb9evqg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C52AA58112;
	Sun, 27 Dec 2026 15:21:19 +0000 (UTC)
From: Peter Favrholdt via B4 Relay <devnull+linux.how.dk@kernel.org>
Date: Sun, 27 Dec 2026 16:21:20 +0100
Subject: [PATCH 4/6] platform/lenovo: wmi-other: Expose read-only fan RPM
 on Yoga Pro 9 15N1X11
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
Message-Id: <20261227-lenovo-arm64-83sr-v1-4-8e873b6646fc@how.dk>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798384877; l=3224;
 i=linux@how.dk; s=20261224; h=from:subject:message-id;
 bh=AWnvfYmGhTHLZJcUkBypDzeQG1FtS9wMmS5gHhZWcE0=;
 b=wKQ/zTfvjhIKrHdQyAU7sEa9txrVV1ghYp2vOaFN0KcMxYKDK4yULamHU5UN7geApvLjpRoTA
 IkA5OP9AuxmBMAUbT5ZHfaEDHaoWx2lanhEqEWc/CZVxCwzC1OT2Faz
X-Developer-Key: i=linux@how.dk; a=ed25519;
 pk=cbkfs6tFdODedO7bUx/BY9J8nSjRKU9ajNzIcwblsC8=
X-Endpoint-Received: by B4 Relay for linux@how.dk/20261224 with
 auth_id=1987
X-Original-From: Peter Favrholdt <linux@how.dk>
Reply-To: linux@how.dk
Content-Transfer-Encoding: 7bit

From: Peter Favrholdt <linux@how.dk>

The Lenovo Yoga Pro 9 15N1X11 (83SR) omits the LENOVO_FAN_TEST_DATA WMI
block (min_rpm/max_rpm) while accurately populating only its two
physical fans (fan1 and fan2) in capdata00.

Add an 83SR entry to a DMI quirk table that enables read-only fan RPM
reporting without requiring the global expose_all_fans module parameter
or affecting models that rely on LENOVO_FAN_TEST_DATA to filter
unpopulated fan slots.

Signed-off-by: Peter Favrholdt <linux@how.dk>
---
 drivers/platform/lenovo/wmi-other.c | 27 ++++++++++++++++++++++-----
 1 file changed, 22 insertions(+), 5 deletions(-)

diff --git a/drivers/platform/lenovo/wmi-other.c b/drivers/platform/lenovo/wmi-other.c
index 498be0a103..21ddecb929 100644
--- a/drivers/platform/lenovo/wmi-other.c
+++ b/drivers/platform/lenovo/wmi-other.c
@@ -32,6 +32,7 @@
 #include <linux/component.h>
 #include <linux/container_of.h>
 #include <linux/device.h>
+#include <linux/dmi.h>
 #include <linux/export.h>
 #include <linux/firmware_attributes.h>
 #include <linux/gfp_types.h>
@@ -231,6 +232,17 @@ MODULE_PARM_DESC(expose_all_fans,
 	"This option skips some capability checks and solely relies on per-channel ones "
 	"to expose fan attributes. Use with caution.");
 
+static const struct dmi_system_id lwmi_om_expose_all_fans_dmi_table[] = {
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
 static bool relax_fan_constraint;
 module_param(relax_fan_constraint, bool, 0444);
 MODULE_PARM_DESC(relax_fan_constraint,
@@ -324,11 +336,12 @@ static umode_t lwmi_om_hwmon_is_visible(const void *drvdata, enum hwmon_sensor_t
 				return 0644;
 
 			/*
-			 * Reaching here implies expose_all_fans is set.
-			 * See lwmi_om_hwmon_add().
+			 * Reaching here implies expose_all_fans or a DMI quirk
+			 * is active. See lwmi_om_hwmon_add().
 			 */
-			dev_warn_once(&priv->wdev->dev,
-				      "fan tuning disabled due to missing RPM constraint\n");
+			if (expose_all_fans)
+				dev_warn_once(&priv->wdev->dev,
+					      "fan tuning disabled due to missing RPM constraint\n");
 			return 0;
 		case hwmon_fan_div:
 		case hwmon_fan_input:
@@ -494,6 +507,7 @@ static const struct hwmon_chip_info lwmi_om_hwmon_chip_info = {
  */
 static void lwmi_om_hwmon_add(struct lwmi_om_priv *priv)
 {
+	bool expose_fans;
 	int i, valid;
 
 	if (WARN_ON(priv->hwmon_dev))
@@ -512,6 +526,9 @@ static void lwmi_om_hwmon_add(struct lwmi_om_priv *priv)
 	if (relax_fan_constraint)
 		dev_warn(&priv->wdev->dev, "fan RPM constraint relaxed. Use with caution\n");
 
+	expose_fans = expose_all_fans ||
+		      dmi_check_system(lwmi_om_expose_all_fans_dmi_table);
+
 	valid = 0;
 	for (i = 0; i < LWMI_FAN_NR; i++) {
 		if (!(priv->fan_info[i].supported & LWMI_SUPP_VALID))
@@ -519,7 +536,7 @@ static void lwmi_om_hwmon_add(struct lwmi_om_priv *priv)
 
 		valid++;
 
-		if (!expose_all_fans &&
+		if (!expose_fans &&
 		    (priv->fan_info[i].min_rpm < 0 || priv->fan_info[i].max_rpm < 0)) {
 			dev_dbg(&priv->wdev->dev, "missing RPM constraint for fan%d, hiding\n",
 				LWMI_FAN_ID(i));

-- 
2.55.0


