Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.12.121.168
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796577336;
	b=S7IV1ApGYPmAAuL9aMEwezXOrwd2zbdaQNUVMzKvHaj5s1dC0Z865dCD0o+1OdcqgfRC
	 Ir87rGihzeC0XJ/adaIEy67Lp+RT6qFIZQtY/37/NjmgfpmNn2IAQw3JlG1F6Vma4sq1T
	 otuNsXrf0IW7t80S+v2SrkKae5hj8oLGKAsWUfeO5x8GuF+aoHsPjsg6JQ3p0AE4TZWAj
	 1C+o8ignWN3pKSCIczbZpAX+5q+wv6w1rKwYuBNfxX5xcd8OOJSUwEVdpjOiCscngGzxt
	 tNEDZJEWMqToqjVwLqv40TqCoKQVVva8PhQiYJGoHRgt0nUP6P5aaCgBIbpaJQg6dWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796577336;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Type;
	bh=QmJ3szSFvxikqDG2uSaA1vlpAps03tQzXyx/d2eIHJ4=;
	b=RUdQybIXRCHPTyWsJl8tQvXm7YZx6Zqws+pEYMyK+9onDEKVacu3yXXtjIXrakaFq/zr
	 l+1YQeTB34wPv3toOFdr4NBFxbBuEUoMhSVcDXhS5invZ4nQl0EPyhkLmLtzv8yMnEjXt
	 d1QlhpDSDwRe0Y7q0kcDAEFpDWa2Io6LfVrxAfBeVKjhdYxtBzVpZQAoODiGkZnJ6MPn1
	 t3Lw+3IVbesNaEAKpnfg4eAFRneMngxXnWk6I1JJjMLpPEr1wzVBJGXO9yE+S2uScwdYZ
	 wP+yNSE/MLhGskusekNyUJVQ7nKPLBMWtcCo9RWAsb/DryutHm+LrJiHm4I+cUOGRZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=barrensea.org;
	spf=pass smtp.mailfrom=barrensea.org;
	dkim=pass header.d=barrensea.org header.i=@barrensea.org header.a=rsa-sha256 header.s=mail header.b=kduZy2l4;
	arc=none smtp.remote-ip=198.12.121.168
Received: from mail.barrensea.org (mail.barrensea.org [198.12.121.168])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0C29606A31F;
	Sun,  6 Dec 2026 17:15:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0C29606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=barrensea.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=barrensea.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=barrensea.org header.i=@barrensea.org header.a=rsa-sha256 header.s=mail header.b=kduZy2l4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=barrensea.org;
	s=mail; t=1796577329;
	bh=b4UNA0P+/nv5BeT9K4m9qs6wvnZ6DkwvBHzXto1Uo1U=;
	h=From:To:Cc:Subject;
	b=kduZy2l4nAkDc0KcZ/28UTQAqdOECNiwflOePGmdFedXiqvWltjtDxb1n93E+DeaO
	 Ik9GD6Fjty1prkrIofNUI849GXMtas4GES1rpfj8rcRaoUhSp0Trl7BEfCZS8yOkC+
	 M1yxOY9OmiLErhZV2lkGY1mQgKCxYQrPnR6Mudd9tZzLJfKCsfAEq4WyaUON3VOxvE
	 9StquWS/GimifiSvxyk6LUuEsKEyUw/GaUXx8iYnD0dXRc1vRqbAad6rDL0aagkcMB
	 a5Ta6GeSV+0LyzIQunxAF1teWkL83M3DLPImZwQaDJuTR/RHpM9ebTntkvOoma0Yas
	 ieAqUMEpXsBRw==
From: Yifei Yao <donplat@barrensea.org>
To: Ilpo =?utf-8?Q?J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,Armin
 Wolf <W_Armin@gmx.de>
Cc: Hans de Goede <hansg@kernel.org>, platform-driver-x86@vger.kernel.org,
 LKML <linux-kernel@vger.kernel.org>,donplat@barrensea.org
Subject: [PATCH v6] platform/x86: uniwill-laptop: Add support for MECHREVO
 WUJIE Series 15 X Pro
Date: Mon, 07 Dec 2026 01:15:25 +0800
Message-ID: <87ik168h5e.fsf@barrensea.org>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain


This is v6, rebased on top of for-next.

Thanks to Armin for reviewing this patch.

From 583a8058bf5826e68ec6dd03d600fb0d865704f7 Mon Sep 17 00:00:00 2001
From: Yifei Yao <donplat@barrensea.org>
Date: Sat, 5 Dec 2026 11:21:24 +0800
Subject: [PATCH] platform/x86: uniwill-laptop: Add support for MECHREVO WUJIE
 Series 15 X Pro

Add support for the MECHREVO WUJIE Series 15 X Pro (WUJIE
Series-X5SP4NAG).

Signed-off-by: Yifei Yao <donplat@barrensea.org>
Reviewed-by: Armin Wolf <W_Armin@gmx.de>
---
 drivers/platform/x86/uniwill/uniwill-acpi.c | 23 +++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/drivers/platform/x86/uniwill/uniwill-acpi.c b/drivers/platform/x86/uniwill/uniwill-acpi.c
index e2a6a704e942..ca945f94fbe9 100644
--- a/drivers/platform/x86/uniwill/uniwill-acpi.c
+++ b/drivers/platform/x86/uniwill/uniwill-acpi.c
@@ -2797,6 +2797,20 @@ static struct uniwill_device_descriptor mechrevo_yilong15pro_descriptor __initda
 	.kbd_led_max_brightness = 4,
 };
 
+static struct uniwill_device_descriptor mechrevo_wujie15xpro_descriptor __initdata = {
+	.features = UNIWILL_FEATURE_FN_LOCK |
+		    UNIWILL_FEATURE_SUPER_KEY |
+		    UNIWILL_FEATURE_CPU_TEMP |
+		    UNIWILL_FEATURE_PRIMARY_FAN |
+		    UNIWILL_FEATURE_SECONDARY_FAN |
+		    UNIWILL_FEATURE_BATTERY_CHARGE_MODES |
+		    UNIWILL_FEATURE_KEYBOARD_BACKLIGHT |
+		    UNIWILL_FEATURE_AC_AUTO_BOOT |
+		    UNIWILL_FEATURE_USB_POWERSHARE,
+	.kbd_led_single_color = false,
+	.kbd_led_max_brightness = 4,
+};
+
 static struct uniwill_device_descriptor mechrevo_jiaolong_series_x6xr55xk __initdata = {
 	.features = UNIWILL_FEATURE_FN_LOCK |
 		    UNIWILL_FEATURE_SUPER_KEY |
@@ -3166,6 +3180,15 @@ static const struct dmi_system_id uniwill_dmi_table[] __initconst = {
 		},
 		.driver_data = &machenike_l16p_descriptor,
 	},
+	{
+		.ident = "MECHREVO WUJIE Series 15 X Pro",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "MECHREVO"),
+			DMI_EXACT_MATCH(DMI_BOARD_NAME, "WUJIE Series-X5SP4NAG"),
+		},
+		.driver_data = &mechrevo_wujie15xpro_descriptor,
+	},
+
 	{
 		.ident = "MECHREVO Yilong15Pro",
 		.matches = {
-- 
2.56.0
