Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798549717;
	b=Vyvd8gy43/FfJGzPCcWKTDuiE/K3klgtZmQzIXsJTuTfq4kAjHcf8zn9st5Y8xjP4a4O
	 sb7TCkdOu7XtHMs4tIuGWn1i3dekSx7xQRayX/HzkQAZHye3SF4yk2A5WvqU/ddVxOsPN
	 AbpbFHd370q0oqoh5xajn34Vc8wNuqXMECQavt+SihAK1jM57e+OyGizLFsnScntFh01n
	 r3ksNrOARS2VzsmCnLaE4QwT6g6FZx72JpMs8uC1w2aP4KCj/UsZSqrvlULXkMm84XjQO
	 nxMHscALCAtLmp5qcyoBazEJTGZVubr+0SN/IZLpnM4KoonZNHt0geVzSH92Hnfxvxw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798549717;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-ZohoMailClient;
	bh=ZFiNib4CExVNUWFUT6/N94t9i0UZYhmzcUDHCJVeFkw=;
	b=hXoc0ft3eVUBuR+fN3ivmPrO7cXJk1M2gJPlw/W5HdSpq8sexRlARM182E2+V17J2OB1
	 KEXf4nSD+ceLw35pblxvXd1gSAjMXyhBnDAHgwVLinVbsF9GBAiQ2oUJ8cre8OzqoBiMS
	 CmgOYmR1N7h4GN4cRnFHqkY1MP+DVIsoR5Xr0/F/LVua7dBIs1QeDutb1F8no3rig/iR6
	 orbFsaGnDYy/ZUNLJa3+8eB+bQJLA7YK1USb9KwblL9dEovHGI+03tosuEgi+wVTEkj66
	 JRG+KQ75VqzJ3Uy5+GaAsXTpqhJGekgrS31mnPQOyHmrW5PoO3YSwgnfK87HgqaM/Ow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=diffumist.me;
	spf=pass smtp.mailfrom=diffumist.me;
	dkim=pass header.d=diffumist.me header.i=@diffumist.me header.a=rsa-sha256 header.s=zmail header.b=qPqiEJ3L;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.15
Received: from sender5-op-o15.zoho.com (sender5-op-o15.zoho.com [165.173.182.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB978606A31F
	for <platform-driver-x86@vger.kernel.org>; Tue, 29 Dec 2026 13:08:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB978606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=diffumist.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=diffumist.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=diffumist.me header.i=@diffumist.me header.a=rsa-sha256 header.s=zmail header.b=qPqiEJ3L
ARC-Seal: i=1; a=rsa-sha256; t=1798549710; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=Z0Ks2GiFRtxAIOsMv0pkUwiUwos7Rfz9IJlMJt2kVoChzxtg/pi49PiyhrU2FrnXYQHf7J9UJiaxjrTsXksGT4zypApxf0qKqRHiwqvIlBS4og5IgENZB60Z+7wHtjC4iX8LOLh+y7WfWVvvUOitlCBMKymqshyTtjx4BLFBTgQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798549710; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=ZFiNib4CExVNUWFUT6/N94t9i0UZYhmzcUDHCJVeFkw=; 
	b=JqpHLpSIMKOliBpY29neToPxUpLtS5kbfz6FwbK2xFbk2FsJSpNw/jnBGMt37mm9LUQkJ8uRO4OHR9YhoqYIEdYeCX3Ox5W4RHZVMg/kTSILgypD+IN2dtpC+nAJ4rEXlesdWag12gLHR+uyjOh2Ix3+T/S2TvyG2Pt/ia+h+pE=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=diffumist.me;
	spf=pass  smtp.mailfrom=me@diffumist.me;
	dmarc=pass header.from=<git@diffumist.me>
DKIM-Signature: a=rsa-sha256; b=qPqiEJ3LkrhcGlboTWxpx8FC1yUUi0lYbLtvL1q465kUy2PHntF2T4qvzuF0Ja1QBU9NKoFFSHfypQtfqZOaEFs4mBqondgHOTG4wQ7cY3qRzqfhTT/60MULJ6SpQ5CVT/4re4E/52usq7zt/TjdzRUJWbLdJLCgCA0x9gtG318=; c=relaxed/relaxed; s=zmail; d=diffumist.me; v=1; bh=ZFiNib4CExVNUWFUT6/N94t9i0UZYhmzcUDHCJVeFkw=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798549706895899.5610069468673;
	Tue, 29 Dec 2026 05:08:26 -0800 (PST)
From: Diffumist <git@diffumist.me>
To: Armin Wolf <W_Armin@gmx.de>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org,
	Diffumist <git@diffumist.me>
Subject: [PATCH] platform/x86: uniwill-laptop: Add support for MECHREVO WUJIE14XA
Date: Tue, 29 Dec 2026 21:08:16 +0800
Message-ID: <20261229130816.663651-1-git@diffumist.me>
X-Mailer: git-send-email 2.56.1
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
X-ZohoMailClient: External

Add support for the MECHREVO WUJIE14XA (board WUJIE14-GX4HRXL).

Tested on BIOS N.1.14MRO19:
- hwmon: CPU temperature, primary and secondary fan RPM/PWM
- keyboard backlight: single-color white with 2 brightness levels
- battery: charge_types and health extension
- platform attributes: fn_lock, touchpad_toggle_enable, ac_auto_boot,
  usb_powershare_high
- WMI hotkeys input device

Signed-off-by: Diffumist <git@diffumist.me>
---
 drivers/platform/x86/uniwill/uniwill-acpi.c | 22 +++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/drivers/platform/x86/uniwill/uniwill-acpi.c b/drivers/platform/x86/uniwill/uniwill-acpi.c
index 992a25e99..9d04c386a 100644
--- a/drivers/platform/x86/uniwill/uniwill-acpi.c
+++ b/drivers/platform/x86/uniwill/uniwill-acpi.c
@@ -2797,6 +2797,20 @@ static struct uniwill_device_descriptor mechrevo_yilong15pro_descriptor __initda
 	.kbd_led_max_brightness = 4,
 };
 
+static struct uniwill_device_descriptor mechrevo_wujie14xa_descriptor __initdata = {
+	.features = UNIWILL_FEATURE_FN_LOCK |
+		    UNIWILL_FEATURE_TOUCHPAD_TOGGLE |
+		    UNIWILL_FEATURE_BATTERY_CHARGE_MODES |
+		    UNIWILL_FEATURE_CPU_TEMP |
+		    UNIWILL_FEATURE_PRIMARY_FAN |
+		    UNIWILL_FEATURE_SECONDARY_FAN |
+		    UNIWILL_FEATURE_KEYBOARD_BACKLIGHT |
+		    UNIWILL_FEATURE_AC_AUTO_BOOT |
+		    UNIWILL_FEATURE_USB_POWERSHARE,
+	.kbd_led_single_color = true,
+	.kbd_led_max_brightness = 2,
+};
+
 static struct uniwill_device_descriptor mechrevo_wujie15xpro_descriptor __initdata = {
 	.features = UNIWILL_FEATURE_FN_LOCK |
 		    UNIWILL_FEATURE_SUPER_KEY |
@@ -3184,6 +3198,14 @@ static const struct dmi_system_id uniwill_dmi_table[] __initconst = {
 		},
 		.driver_data = &machenike_l16p_descriptor,
 	},
+	{
+		.ident = "MECHREVO WUJIE14XA",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "MECHREVO"),
+			DMI_EXACT_MATCH(DMI_BOARD_NAME, "WUJIE14-GX4HRXL"),
+		},
+		.driver_data = &mechrevo_wujie14xa_descriptor,
+	},
 	{
 		.ident = "MECHREVO WUJIE Series 15 X Pro",
 		.matches = {
-- 
2.56.1

