Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798384881;
	b=hb0bWptYou44DPPJOpG3sI7T5RJjZMRne/ps/fGXmljywoQCkDsBlEK7vz6NQcZXQHgt
	 3z+3/2AjbuBKmyMgh1p4G4nGn5KkjUIoZSdgZUMXuZguqu2T/0FmXwkDa9HgEbRC3YZ5R
	 +tAtTvOYPzV/dLvJkajP+HOZJFinDT7HFP8Ovgay3D3mdzJ0mCEZ9EM1g1ux1eRo+vIu+
	 ucfWmsr+y+yfqtRZXMcTiCGCllVJzBgKvQ1b87wHLgmK2KL0fQB6Sv6rkG/IUbXDKml82
	 kwla5naoM+CLa4apWdVFJjloxUs9vGfSkIxu1HCj13ugJZvo9KzRsxyYXcHR+KvTr4Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798384881;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=YIHu8Ldt75h4T4qdJ0A8aaeGWHqFHOfeg6p9JkOOxqU=;
	b=iUNIEZWPCxJfvvDsveKk1t48zlLnyaq6sslai0b94O6e6QkrJHyd/p3dfCQ9kRf24oAa
	 PWXz1PhaQ+2Ltf8O4taaRo2aNjwYdbE2DiZ87MC3zoZrNOXzoUkZdAjDbfMmDFx1ryLsB
	 ZNrQkGPpCKqcAz/umpbo2OmPOsWzx0OnIPhPU6rOAWVOBH4OOp4bkHG9H8tXKkHYE749E
	 xyR5triWptafPeO2ET6KPsRSMJ2oqVUD8uKcCgncOo8ziJy8B0eXdXeuQDRrXjldE1XJV
	 6qqfHxLcIL6G+DYYOzkYH+JyfWZtx8gEAqbWwDfNBNcRbZRJCUSsWXX7wD+fZpQh+rg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QDNfPqhW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7B09606A329;
	Sun, 27 Dec 2026 15:21:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QDNfPqhW
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798384880;
	b=1nbTPow/gEv/hZ/GYQAVRlhlfPkwQgHMjmrnFeRA5knQ/msDT2wKNi6cWChprmC3fJrb
	 h/015czScj9BdlmNpD/Zx3M+p/AGkQevODGtpjeW/0ti2ggZFDufgf9XptMdax91lCTo0
	 e3W5jW2HhElpOckqLAp5oqrTGNgdNbRng6NTp/KoruoQu2R9bZjxk9FQIHoYzF5ekur7D
	 lgwXKWf7goC6STwoYRLYL1VrXikqVaw/kiyV5cvKsZSZCl6+3o5JHCoEsRRVQKz5nXrvk
	 ww+KSRpBmQyODDDcJUtZLOOcvDVba7NawUwhmQfYGTBaM5QHynzgP6SstqeOANeksrQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798384880;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=YIHu8Ldt75h4T4qdJ0A8aaeGWHqFHOfeg6p9JkOOxqU=;
	b=U3WiBAIuPkvM//8CHGkbqJis0q2ilbqiycO0mWDdncIMNz0NfNCk1+oL0gXZLTFbihcG
	 qc8tAvdd9N0OExOrsp7QpSmYl2JP9AXBgrVZJIe3rRdkf3Efw7QIKhbgdmnwjUVxEDUro
	 6M0runExyygy4vWkNpHLsuTuzSN5rMvrHCxUYBAPMi/poP6BFeK2AiHollIROfSOsxP+9
	 oneydSQzrHeps93VLxHLoJMvB/GMTZwQxJ7/hu+4H+GKoPOtpJANvPXd9+N15GowtJQE7
	 AGc2DpKxpzcB2nLMHkIogUJr8ZmZ+lIF5AY3Uf/Zl47qIyWCfivVypAFmyKrdZSpkVA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 977241F000DD;
	Sun, 27 Dec 2026 15:21:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798384880;
	bh=YIHu8Ldt75h4T4qdJ0A8aaeGWHqFHOfeg6p9JkOOxqU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=QDNfPqhWoDM/z1LKjA3wfKJrcDYrsTGrVYUnaosQQLmmzsiZhkM6FD+XIy2qf0bqY
	 RplbIw6yUgsYphDhANItEZjMjFzMojG1J4/io8COLYF0F/wE/3CoIm8lcQQ3NSjrd3
	 7GceGkLjR8IIvooqcH3eG6yverFIwcUv+n/I9Yk7bkMjDs1izMFqj+B+//b9wqCb2z
	 9P7DziHhZYXAUEbdauQWO2KD2Y/k14yF2ywe3FnN04nmZDlasztXCntd0jCWe9eaoe
	 HdDBmStcQxA4pyBd/ip29PUNGft25Vd4ecjyZ8O3uq2SHtcg+ecsavETIKNaUD3Pq6
	 ZQ8GmUswa3hwg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1D5545810A;
	Sun, 27 Dec 2026 15:21:19 +0000 (UTC)
From: Peter Favrholdt via B4 Relay <devnull+linux.how.dk@kernel.org>
Date: Sun, 27 Dec 2026 16:21:18 +0100
Subject: [PATCH 2/6] platform/lenovo: ideapad-laptop: Add support for
 IDEA4003 ACPI VPC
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
Message-Id: <20261227-lenovo-arm64-83sr-v1-2-8e873b6646fc@how.dk>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798384877; l=6068;
 i=linux@how.dk; s=20261224; h=from:subject:message-id;
 bh=ieeLFssBDCF7Yyk5Spjy8BiezvqlgU7CrBlxSTdJC78=;
 b=pZHMQK2tKxGupKFHpJYsg7wmO7QrrKzE0uDMzqhblU1ZmIA+5PUc37aF5YXWsN05jEKGuEmg+
 9/T/I3uUGWCBSnd3s4j0R04ZiLHf7YD4urzxAbUigopoKN3JxOCQa63
X-Developer-Key: i=linux@how.dk; a=ed25519;
 pk=cbkfs6tFdODedO7bUx/BY9J8nSjRKU9ajNzIcwblsC8=
X-Endpoint-Received: by B4 Relay for linux@how.dk/20261224 with
 auth_id=1987
X-Original-From: Peter Favrholdt <linux@how.dk>
Reply-To: linux@how.dk
Content-Transfer-Encoding: 7bit

From: Peter Favrholdt <linux@how.dk>

Arm64 Lenovo laptops such as the Lenovo Yoga Pro 9 15N1X11 expose their
Virtual Power Controller under ACPI HID IDEA4003 instead of VPC2004.
IDEA4003 implements GBMD/SBMC battery conservation mode and pairs with
the standard Lenovo WMI event GUID (8FC0DE0C-B4E4-43FD-B0F3-8871711C1294)
for hotkeys and the physical camera privacy shutter switch
(SW_CAMERA_LENS_COVER, events 0x0c/0x0d), but does not expose the legacy
x86 _CFG, VPCR, or VPCW methods.

Allow IDEA4003 to probe without _CFG, gate legacy VPCR/VPCW operations
behind method availability, and add IDEA4003 to ideapad_device_ids so
battery conservation mode and WMI input switch events work on arm64
Lenovo laptops.

Signed-off-by: Peter Favrholdt <linux@how.dk>
---
 drivers/platform/lenovo/ideapad-laptop.c | 77 ++++++++++++++++++++------------
 1 file changed, 49 insertions(+), 28 deletions(-)

diff --git a/drivers/platform/lenovo/ideapad-laptop.c b/drivers/platform/lenovo/ideapad-laptop.c
index bc41e7a328..830359d99a 100644
--- a/drivers/platform/lenovo/ideapad-laptop.c
+++ b/drivers/platform/lenovo/ideapad-laptop.c
@@ -237,6 +237,7 @@ struct ideapad_private {
 		bool ctrl_ps2_aux_port    : 1;
 		bool usb_charging         : 1;
 		bool ymc_ec_trigger       : 1;
+		bool has_vpc_ec           : 1;
 	} features;
 	struct {
 		int initialized; /*  0: initializion pending/ongoing/failed
@@ -2668,7 +2669,11 @@ static int ideapad_check_features(struct ideapad_private *priv)
 	priv->features.ymc_ec_trigger =
 		ymc_ec_trigger || dmi_check_system(ymc_ec_trigger_quirk_dmi_table);
 
-	if (!read_ec_data(handle, VPCCMD_R_FAN, &val))
+	priv->features.has_vpc_ec = acpi_has_method(handle, "VPCR") &&
+				    acpi_has_method(handle, "VPCW");
+
+	if (priv->features.has_vpc_ec &&
+	    !read_ec_data(handle, VPCCMD_R_FAN, &val))
 		priv->features.fan_mode = true;
 
 	if (acpi_has_method(handle, "GBMD") && acpi_has_method(handle, "SBMC")) {
@@ -2867,9 +2872,15 @@ static int ideapad_acpi_add(struct platform_device *pdev)
 	unsigned long cfg;
 	int err, i;
 
-	if (!adev || eval_int(adev->handle, "_CFG", &cfg))
+	if (!adev)
 		return -ENODEV;
 
+	if (eval_int(adev->handle, "_CFG", &cfg)) {
+		if (!acpi_dev_hid_uid_match(adev, "IDEA4003", NULL))
+			return -ENODEV;
+		cfg = 0;
+	}
+
 	priv = devm_kzalloc_obj(&pdev->dev, *priv);
 	if (!priv)
 		return -ENOMEM;
@@ -2918,19 +2929,21 @@ static int ideapad_acpi_add(struct platform_device *pdev)
 			dev_info(&pdev->dev, "FnLock control not available\n");
 	}
 
-	/*
-	 * On some models without a hw-switch (the yoga 2 13 at least)
-	 * VPCCMD_W_RF must be explicitly set to 1 for the wifi to work.
-	 */
-	if (!priv->features.hw_rfkill_switch)
-		write_ec_cmd(priv->adev->handle, VPCCMD_W_RF, 1);
+	if (priv->features.has_vpc_ec) {
+		/*
+		 * On some models without a hw-switch (the yoga 2 13 at least)
+		 * VPCCMD_W_RF must be explicitly set to 1 for the wifi to work.
+		 */
+		if (!priv->features.hw_rfkill_switch)
+			write_ec_cmd(priv->adev->handle, VPCCMD_W_RF, 1);
 
-	for (i = 0; i < IDEAPAD_RFKILL_DEV_NUM; i++)
-		if (test_bit(ideapad_rfk_data[i].cfgbit, &priv->cfg))
-			ideapad_register_rfkill(priv, i);
+		for (i = 0; i < IDEAPAD_RFKILL_DEV_NUM; i++)
+			if (test_bit(ideapad_rfk_data[i].cfgbit, &priv->cfg))
+				ideapad_register_rfkill(priv, i);
 
-	ideapad_sync_rfk_state(priv);
-	ideapad_sync_touchpad_state(priv, false);
+		ideapad_sync_rfk_state(priv);
+		ideapad_sync_touchpad_state(priv, false);
+	}
 
 	err = ideapad_dytc_profile_init(priv);
 	if (err) {
@@ -2940,18 +2953,21 @@ static int ideapad_acpi_add(struct platform_device *pdev)
 			dev_info(&pdev->dev, "DYTC interface is not available\n");
 	}
 
-	if (acpi_video_get_backlight_type() == acpi_backlight_vendor) {
+	if (priv->features.has_vpc_ec &&
+	    acpi_video_get_backlight_type() == acpi_backlight_vendor) {
 		err = ideapad_backlight_init(priv);
 		if (err && err != -ENODEV)
 			goto backlight_failed;
 	}
 
-	status = acpi_install_notify_handler(adev->handle,
-					     ACPI_DEVICE_NOTIFY,
-					     ideapad_acpi_notify, priv);
-	if (ACPI_FAILURE(status)) {
-		err = -EIO;
-		goto notification_failed;
+	if (priv->features.has_vpc_ec) {
+		status = acpi_install_notify_handler(adev->handle,
+						     ACPI_DEVICE_NOTIFY,
+						     ideapad_acpi_notify, priv);
+		if (ACPI_FAILURE(status)) {
+			err = -EIO;
+			goto notification_failed;
+		}
 	}
 
 	err = ideapad_shared_init(priv);
@@ -2963,9 +2979,10 @@ static int ideapad_acpi_add(struct platform_device *pdev)
 	return 0;
 
 shared_init_failed:
-	acpi_remove_notify_handler(priv->adev->handle,
-				   ACPI_DEVICE_NOTIFY,
-				   ideapad_acpi_notify);
+	if (priv->features.has_vpc_ec)
+		acpi_remove_notify_handler(priv->adev->handle,
+					   ACPI_DEVICE_NOTIFY,
+					   ideapad_acpi_notify);
 
 notification_failed:
 	ideapad_backlight_exit(priv);
@@ -2998,9 +3015,10 @@ static void ideapad_acpi_remove(struct platform_device *pdev)
 
 	ideapad_shared_exit(priv);
 
-	acpi_remove_notify_handler(priv->adev->handle,
-				   ACPI_DEVICE_NOTIFY,
-				   ideapad_acpi_notify);
+	if (priv->features.has_vpc_ec)
+		acpi_remove_notify_handler(priv->adev->handle,
+					   ACPI_DEVICE_NOTIFY,
+					   ideapad_acpi_notify);
 
 	ideapad_backlight_exit(priv);
 	ideapad_dytc_profile_exit(priv);
@@ -3020,8 +3038,10 @@ static int ideapad_acpi_resume(struct device *dev)
 {
 	struct ideapad_private *priv = dev_get_drvdata(dev);
 
-	ideapad_sync_rfk_state(priv);
-	ideapad_sync_touchpad_state(priv, false);
+	if (priv->features.has_vpc_ec) {
+		ideapad_sync_rfk_state(priv);
+		ideapad_sync_touchpad_state(priv, false);
+	}
 
 	if (priv->dytc)
 		dytc_profile_refresh(priv);
@@ -3033,6 +3053,7 @@ static SIMPLE_DEV_PM_OPS(ideapad_pm, NULL, ideapad_acpi_resume);
 
 static const struct acpi_device_id ideapad_device_ids[] = {
 	{"VPC2004", 0},
+	{"IDEA4003", 0},
 	{"", 0},
 };
 MODULE_DEVICE_TABLE(acpi, ideapad_device_ids);

-- 
2.55.0


