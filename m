Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796697428;
	b=uUlnVuONmBa8gj0a8ZhGoxw8jf8c/CUuMawZLeONvqXPTjN+Zkk9QyKJqIU3eHC+2lJK
	 mEwdDSL/wNvhFCKMKtOtRDChCsm1wE7qC3GTaz109tMuW7zN5knlXPT/eEF5VpPW1n2aU
	 VOV8/pvIrgIx+jEZrT1qxqDc90UnqRjAzetQlX2i5IiJVmi8sYegE1SxhnnM5BKadmgwd
	 uqWX7RTWP7BUdxpi4bL9CuY6Ap+P2NpXWySHCAY9mpfIwTv6hqOjjoEkWxuO5o29oackO
	 5S3pWprfzQpMbW0gt+DlfNf6kHCAP9Hk9ACaUUi1hJ+ZAU5ObJIkffd7OHzgQn2i2Kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796697428;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Jd1VuFtqf9ZUKNn+pKhwXKkLWmakrhsYbtpvKg5YWMU=;
	b=xRbT3wqmEdKfGSKUO14SAQjHNsobBtb7807ZmJysn4T48V76WG5ESSKMV994M4kqsCZr
	 rbft3DgqaTu+ZuJbS0fVh6nxI9DS+Lo9Xwi2+Mn0whhVVLTKU/W8N2gTBFqafaDa6OSmk
	 3lart8LOpcHnQseNQ4I1BU5QmK3iNNaatYKBD2+bTv1697YYeV4Vj6DnxZG/62casWhdq
	 EUVzTQVH7Vm5Z9SvlvXUf3NoLecAZ6yxwaTR8XdkD5CG0Rb2TtDVoR6EELZzvlTUU7uDD
	 L57zwgtTksX0RmUpHN2JvBgqu7R+WnEU133PCITymcr9pJya9ahcSixITlTKbnSL3/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yrz3iyrA;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96E66606A338
	for <platform-driver-x86@vger.kernel.org>; Tue,  8 Dec 2026 02:37:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96E66606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yrz3iyrA
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so2996500f8f.1
        for <platform-driver-x86@vger.kernel.org>; Mon, 07 Dec 2026 18:37:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796697426; x=1797302226; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Jd1VuFtqf9ZUKNn+pKhwXKkLWmakrhsYbtpvKg5YWMU=;
        b=yrz3iyrAPhV7IvAKJxAJ9p9hYn8Ubi+EKFVgSTBYoZ7rwZVN6vtbM253BKUs2qUVXO
         FDLNUOd2+LoWMQaVrv8szwhomEGWLv0y5jS2ehAPwmui/kWZ3AgQnGICFTyjh9HeqaIo
         n3S1qmzVxzycekZp/yoztoKqyRIbDqb+tVHEFYBqOJal6+7mHpvW21BUCSiPfK9p+awL
         IVOYJlm8vY3p40Z/Rc8VEnzsccX0BB+OG1tbTZtEs4X/3KD2zrtLosTTy2lCJAEOBHLn
         F7SL40V9hqDWe7xDPePE+W/HJ+rktN2CytABssSZWZC/C6scConjxDNBlLztifldQcBK
         r2Eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796697426; x=1797302226;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Jd1VuFtqf9ZUKNn+pKhwXKkLWmakrhsYbtpvKg5YWMU=;
        b=dypUKh2HD/T0HG5owle/sufvK/vqu6zMWjqh8zmbU4GP/OqDQX/2KDM9DuRMKd8YG0
         Cbme8fPvM17gMm7d7fQ9Wu7pXsKFy+9hghW6cBs5sG/IM0HfMH8RT41MQh1/P8MeM8WY
         Nub4EtjnKU6g7tCfJ2Qrl3QwpsQ6GtIT2bHRAL0krmoPgmQ7NfeNWIOXK/x/SnkIcuv1
         8tukCQLxiNgZfhsFrcz4V3SQCQVMEzU0GjmrtvDTV6SDf0LRJAV8V6VMqxT6WrdEQidx
         Kzl7aq7kVgUnnp4Js3jrFAtud2syxh2gad8CADFvZBJBysbQ+vcVsdQ7WvqDmxTuz2M4
         r6OQ==
X-Forwarded-Encrypted: i=1; AL+hErFpQRkdroxWso1iueilZVs6/SgyE1icis9L5EFfTocy9bIUAxSMYJFCTUUGiNJByL7dyfJ38oX9ifPmqTdVdp6w6CQP@vger.kernel.org
X-Gm-Message-State: AB4q+uFlfWnjUBU3a7eaCIeGVKcKPFTERqaNPn2xZ38jAKuFNqwLNJd2
	qHnlNopRwdfyuBc5I293B7MCGDBzfgZk9zW3nhbLNW3vQ7j/LBC85cAh
X-Gm-Gg: AZFdTZes3U6fUIc4z1LYnXwnXy7iwYoOI/Gk2YV/8beKDJrgF7OGbPFEuJq5m8z/0TS
	wj5rzXaZXeLO7zOov1zWquEtz7fELaIalW53msGJil1cCqSv009UdHdZ8lCPiaPMjbcvGxd267M
	dBqexou21YVSr73VcJ32Px6ke98W6R3xdNrVFRMJiUdYdhVDOuXFeA7NLIIo9ZvM+nzmotXIWM9
	Kp4pQHHO9OWS2J9WmevyVMzbZ+3Xp7COl6OMHDh1q1iIzDVaNWZq5Lr7TxA6cJDva99ybpG2rCu
	zL4KeNJO0LCodoDCBYmWslaJqOA7HMgqe0gzz5h/swtXtyA97wMD3yh1slsA1trzo503TDQHnuX
	VfCFEhOrHctDAu+qqC35oH9o/4w5Qx+pznMP6wl4BEPMLORMsUNOTXN63CYZLUwafxSYd7qwteV
	1rwoixLeTe4DczbGLrlQYBmf5E5w/m/AU9cd8hXZcwM1LDZPQuMjuqkF9rT+n528i9k5Rsi03kK
	M8pxHtmZ+XAjg1Edg4y8RXnLj2YwpXbZ4iau64Rd9nGR4moTrfPn9EZFPWakEb+boqRZl4NnPRk
	QAs6oqmYVdiWZNehcRemCasuhasvpSEuxxSvm9s+cJub2sQr9YoWut8sQyozrPXU+n5TRSEMNgf
	1vUikDfotecvzluFqg3bKpsL/DONzU8QbEQ7u98010sNYF6ZwtbKjbr4EVZHMsiudoY9McSDf3j
	M/zTz+xnmM3P26eo1mQM8/HSEm
X-Received: by 2002:a05:6000:2286:b0:4a6:c5f4:cdf7 with SMTP id ffacd0b85a97d-4d1e291c30cmr24320610f8f.5.1796697425845;
        Mon, 07 Dec 2026 18:37:05 -0800 (PST)
Received: from fw13.fritz.box (62-178-148-172.cable.dynamic.surfer.at. [62.178.148.172])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435dbccsm29384531f8f.47.2026.12.07.18.37.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 18:37:05 -0800 (PST)
From: =?UTF-8?q?Christoph=20M=C3=BCllner?= <christophm30@gmail.com>
To: Armin Wolf <W_Armin@gmx.de>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Werner Sembach <wse@tuxedocomputers.com>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Christoph=20M=C3=BCllner?= <christophm30@gmail.com>
Subject: [PATCH] platform/x86: uniwill-laptop: Enable more SLIMBOOK Executive features
Date: Tue,  8 Dec 2026 03:37:02 +0100
Message-ID: <20261208023702.3995197-1-christophm30@gmail.com>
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

Fn lock (no such key on this keyboard), touchpad toggle (no touchpad
toggle gesture), USB-C power priority (0x07CC has a different layout on
this EC: it reports the power source) and the charging profiles (the
BIOS uses the charge limit register) are not enabled. The machine has
no lightbar and no discrete GPU.

Tested on BIOS N.1.10GRU10 (04/29/2025), EC firmware 1.26.

Signed-off-by: Christoph Müllner <christophm30@gmail.com>
---
 drivers/platform/x86/uniwill/uniwill-acpi.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/drivers/platform/x86/uniwill/uniwill-acpi.c b/drivers/platform/x86/uniwill/uniwill-acpi.c
index 6403621ae899..c250794fb902 100644
--- a/drivers/platform/x86/uniwill/uniwill-acpi.c
+++ b/drivers/platform/x86/uniwill/uniwill-acpi.c
@@ -3150,7 +3150,16 @@ static struct uniwill_device_descriptor x4sp4nal_descriptor __initdata = {
 };
 
 static struct uniwill_device_descriptor slimbook_executive_rpl_descriptor __initdata = {
-	.features = UNIWILL_FEATURE_BATTERY_CHARGE_LIMIT,
+	.features = UNIWILL_FEATURE_SUPER_KEY |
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
-- 
2.56.1

