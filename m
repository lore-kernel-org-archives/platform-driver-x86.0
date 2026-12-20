Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797771592;
	b=CqaMqXeztqFzUSuNGUFawih0A6bGrkarLsQTRs4oXFm1a8m97PDvGrZXaN8tPGdpgD5r
	 E7T4SzB6FEP0NNnTc0I7DvAj3CvgpFPZUJkVFD2VNJWuDM0SUr5WHXWuhmvUImfFVwMrb
	 THnGz8PPJn2coeVXkc6QY2Y2DSQaL+08LX2MNHBJHk4wjvmGH3G1LHiEcYaGVV40nntt6
	 htiP6Qf89pJhBrKoR/OTTTy0GWIjGtj/l7Eb19Fp9Syj+mzyxaaL4p0oRl47/Gci5DEnk
	 XQ5noLXB5phu9dGvRp5k1UCc3uD0ANlrqxJ2U0/Izf/GKk1wzxkHrphUUe9euv4IUTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797771592;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=7RGN5YNssGnDlIB2VX0ubZIl0dMZ9vzUzTzNteDqVRA=;
	b=O5cFLkseYRoRXjHBiDf33WStIvwotp5t6TpOpFhp0dxV3HLFLTGOwDii+9lgqnozv1Hv
	 9m9xvCphJvmLpTCuX0zJXVyy9xYJCwxiPRhFJXu+v4lgYAep7J+/mqDUOMqYhQ2bwNrSK
	 xX2TZtk5fMbhi4TrZGDwdY7zw9QiZnMHg2UVSuf5q3T/HJYFUD3gy7+lxpwEt6h93bxU/
	 lK0OjSIzzwfQ+hKTXjI20hU5/IZbnh3nYhRZV6kG02MK97OmHd23oDEWJ323ksF6jU0Kd
	 YOJXCHG2JcRkCUYOm91nHeQJX8B0XRGxaKxQv4lWJnlMwscOaML37ZiAfq3DMyl+B1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=azmX3z0O;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45332606A33A
	for <platform-driver-x86@vger.kernel.org>; Sun, 20 Dec 2026 12:59:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45332606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=azmX3z0O
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4efc3dab70bso98230f8f.3
        for <platform-driver-x86@vger.kernel.org>; Sun, 20 Dec 2026 04:59:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797771590; x=1798376390; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7RGN5YNssGnDlIB2VX0ubZIl0dMZ9vzUzTzNteDqVRA=;
        b=azmX3z0O6T4dI0ZreV+B0kFf8ODE/HBKnJR+BaRCw2JGCLpi1dr6rUdERO2QJUf3wh
         GZaJ0XMa/TN9w0coAgfcXO9Kx4X1wWNHv2PtYpBklB1fmhrGxygK417DinzCE7B5LB8H
         QZ7WcVlUVnj+ef6X0Qtffx3esjdxtTLOSbDqK2aHQM6Nc4fVpV1Ys6zC8y20q6URnpTA
         I64ucvRau1TDdfplQcTc4wd1csCNxiYurKSzaTY4slgux7pq27wDuBDivF6UrVq67+1W
         SVPsPooJlB26Zloivo+UqmVpgBBvO7tIf0zST0CkbcS3VyS+qjpQYWe5GCazO+oLQYLU
         I+5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797771590; x=1798376390;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7RGN5YNssGnDlIB2VX0ubZIl0dMZ9vzUzTzNteDqVRA=;
        b=Omzm6IPEqurChnALgkvvWIZKdY2Beu1uy5e57OOj8jqdr7wdJR6TkGDfzLl9jXJxcK
         oVOg8/DFyARA62Chc5jf0uBYcD2q2ZgKrWDChiMEkwHiCUg/FDa7FYFAJ7+12DA5Qfy7
         4TdS1xpyaHFbN3f4trH7wDHEHLL0/LXZXfZi6VHXu/QRj9nJG7AQUnuZufvKBnrvwgcr
         eht0NGJOcot8lLNBHyXskEDK9p7Mql3a4qwNFoexNCpTlFFYuWvm+7ZbKM88S5sHnMo3
         BjEs4YVTQrNGeUziTcbo1grrvwgEahpIMmgxu+2q7m0qLOTyJgH6WsU+JXUO+WbMyf0a
         Z8Ow==
X-Forwarded-Encrypted: i=1; AL+hErFSuTJjsivccdNh4LNHWxk6u8HBcFXG+Wsf63BASytWDNaBbrzvqN2zym2RUWd0nx6WCkzhIncgxLrD1we/AV903mO9@vger.kernel.org
X-Gm-Message-State: AB4q+uGhv+67gGyPuwjsdS6851+19YA2Doas6OUMcLEQnOOEQkwbIBPb
	jDYh6u02rLi2OsauDSslk+ZkOKmOuW++hHObnK4Yj1MpwC5NnoaYP98Q
X-Gm-Gg: AZFdTZfVFWBjlcP2DHL3dS6O40zsKYM4hBTllU6neNgC6Cr4I8ixJW1rqlwEiic5NX0
	AmQ3Mc9XbPzxgsQajWsH85wRNJ/PB77hToPYtL3ildhbGS72BovlqbVVkP7PU9xQNO+EgVL9hIe
	R1gakhauVZtdeV1+EZgHylibYK/IiOmIhcX6ocjYuKDKDww2tpAD4bJALOUwmkfiI7FaZoedgxW
	4EresUva6buElK2xG3i++vCzJ3wKr96B3lLonuvyAKn9Cw6TnFWrJryjdRjsvqaFAyOcBH2Or0D
	LJUloSGrmNKYHCfi7lEcWVBQzwZHycf3t161Kam8S+/rvzZv6tNo/dxDeYNKazFy0PKCVZfAZu1
	QVkg1lGKVyWDmgGH2ShmbP7xMfrP3ru2rdSCmUyDEp6CaXNKX2hkdmPcTJ4z7USpdQnl/GL3mdk
	IsLmd06Mjb1iD+p9MpwniCQkatbCE5Z2esCVWLUwyia4Oi7vsWjI0iIEkR162o/SVsFYS9K6L9l
	mYIQ/yLH7+w5Fw2Yp6Gq2hpR19tth8KP/87U8MsZ7Qf7WFzy1E0dL+YWk8USOn/nUpYnkexzmFU
	soq7HnzTwOy/B0P4HsXhdfTLF8NN/ABja2ZIsXTodIiBMBDNcrRaqiaPivf3zrru3nebM4EexOM
	Wi8M6TTrVKmkyo/aZWBEO8HhK3c6/Ap0M9jRFWogFq0RyncnOxBaZJ57pXKqbXHms7LXWJqktpy
	t4SzdL
X-Received: by 2002:a05:6000:2307:b0:4ce:4963:cbe3 with SMTP id ffacd0b85a97d-4eee310520amr6935090f8f.17.1797771590423;
        Sun, 20 Dec 2026 04:59:50 -0800 (PST)
Received: from fw13.fritz.box ([2001:871:21f:99f0:7b87:f321:ebc0:a36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef86d7efacsm6317713f8f.38.2026.12.20.04.59.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 04:59:49 -0800 (PST)
From: =?UTF-8?q?Christoph=20M=C3=BCllner?= <christophm30@gmail.com>
To: Armin Wolf <W_Armin@gmx.de>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Werner Sembach <wse@tuxedocomputers.com>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Christoph=20M=C3=BCllner?= <christophm30@gmail.com>
Subject: [PATCH v2] platform/x86: uniwill-laptop: Enable more SLIMBOOK Executive features
Date: Sun, 20 Dec 2026 13:59:47 +0100
Message-ID: <20261220125947.711333-1-christophm30@gmail.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The initial support for the SLIMBOOK Executive (13th Gen Intel) only
enabled the battery charge limit. Enable the following features as well,
which have now been verified on this machine:

- CPU temperature and both fans (hwmon): the values match the EC
  registers and follow coretemp under load; the machine has two fans
- keyboard backlight: white only, three levels (off/dim/bright) cycled
  by Fn+F6 with the KB_LED_LEVEL0/2/4 events, so the same settings as on
  the PHxPxxx devices are used (single color, maximum brightness 2);
  sysfs writes, brightness_hw_changed, suspend/resume and the UPower /
  GNOME idle dimming work
- Fn lock: with the attribute set, F1 to F12 give their media functions
  without Fn and the F-keys with Fn; the state is kept over suspend.
  There is no hotkey for it (Fn+Esc sends a plain Esc and no event), and
  the firmware sets the state at every start from the BIOS setup option
  "Fn Lock for F1 to F12", so a value written through sysfs lasts until
  the next restart or power-off
- super key lock: toggled by Fn+F2, sysfs and the hotkey stay in sync,
  the state is restored on resume
- AC auto boot: with the option enabled the machine powers on when the
  DC adapter is plugged in, with the option disabled it does not; the
  setting is retained while powered off
- USB power share: with the option enabled before power off, the left
  USB-C port charges a phone while the machine is off and the USB-A
  ports supply a small amount of power (the phone reports a charging
  problem); the right USB-C port supplies no power. With the option
  disabled, no port supplies power. The EC clears the setting when the
  machine is powered on again.

Touchpad toggle (no touchpad toggle gesture), USB-C power priority
(0x07CC has a different layout on this EC: it reports the power source)
and the charging profiles (the BIOS uses the charge limit register) are
not enabled. The machine has no lightbar and no discrete GPU.

Tested on BIOS N.1.10GRU10 (04/29/2025), EC firmware 1.26.

Signed-off-by: Christoph Müllner <christophm30@gmail.com>
---
Changes in v2:
- Enable Fn lock: the attribute works, only the hotkey is missing (Armin)
- Rebase on review-ilpo-next

v1: https://lore.kernel.org/r/20261208023702.3995197-1-christophm30@gmail.com/

 drivers/platform/x86/uniwill/uniwill-acpi.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/drivers/platform/x86/uniwill/uniwill-acpi.c b/drivers/platform/x86/uniwill/uniwill-acpi.c
index a72155ff0f48..6504294358fc 100644
--- a/drivers/platform/x86/uniwill/uniwill-acpi.c
+++ b/drivers/platform/x86/uniwill/uniwill-acpi.c
@@ -3164,7 +3164,17 @@ static struct uniwill_device_descriptor x4sp4nal_descriptor __initdata = {
 };
 
 static struct uniwill_device_descriptor slimbook_executive_rpl_descriptor __initdata = {
-	.features = UNIWILL_FEATURE_BATTERY_CHARGE_LIMIT,
+	.features = UNIWILL_FEATURE_FN_LOCK |
+		    UNIWILL_FEATURE_SUPER_KEY |
+		    UNIWILL_FEATURE_BATTERY_CHARGE_LIMIT |
+		    UNIWILL_FEATURE_CPU_TEMP |
+		    UNIWILL_FEATURE_PRIMARY_FAN |
+		    UNIWILL_FEATURE_SECONDARY_FAN |
+		    UNIWILL_FEATURE_KEYBOARD_BACKLIGHT |
+		    UNIWILL_FEATURE_AC_AUTO_BOOT |
+		    UNIWILL_FEATURE_USB_POWERSHARE,
+	.kbd_led_single_color = true,
+	.kbd_led_max_brightness = 2,
 };
 
 static const struct dmi_system_id uniwill_dmi_table[] __initconst = {

base-commit: eab8db4c8fd6cf14372469c2103d80e13bb2327b
-- 
2.56.1

