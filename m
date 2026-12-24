Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798077562;
	b=a0QF4MhnigNsqzXMkJgth4YxHfKHO+kt4dUOY6clrvOjN6KP6mlYczqV48MpBevKHA0B
	 FDH1xG5FPJU8PUPYMoi6fUi9vZR8EBxikG1clrxYpnw6ASXaf/JWJIQsqJRXcMyfRtq8e
	 V9f9agAYkiHwi7ZB/1l0SkglI1b3m03GMh3eBZ/fK/WjXxknJzYuVF1cyHzz/5UdzR3UN
	 ot1l/TKn0qSxe1C9Rme9Hj4rUrt3XK4NHTzRaTDukajeusjkevsqp7SibmTj9+K/Hk5+a
	 9ER6WJ/wnaFbhPDI/Zwl7HNOJTviqwxLIFUZ6R9EyuugXuDuKOeJHgFsfYuOl/FNh1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798077562;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=be8BCfW40IpedcE+iDaSez/rPlrHfhdlGFeut5PYSPA=;
	b=an7//bs4CyhB4P1XJDhKcNrdFudp7LWpEH6QW9PNSY5r+B0hV7Ean5j6He0wHwBfYWaS
	 /G2MkqpTM0+veeprMIa5qr6/hab/RR2/snP9EhQnJrX3f2pse1K01OnjjsWdp0hP7cfuS
	 rFCs3es8wrYpYaKCELy3KH3/iJzxiofRS6uIX0ZAnto48ks4aYY5RQpiSXN4CDqKr8FGH
	 Fdv7Gfl8DXisNelC+6fN2KJGw1pWMu/fK5S1cNRizypEybDvXvz8R9uvoJUX0El30L6Da
	 S2vsrUOmfEpJd2J/WVeM6R9wJwnf1rvRD/u4uBz/0U3EfXdb5uWhGTXiptsLJgwTgxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=esp3olkd;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B97B7606A33C
	for <platform-driver-x86@vger.kernel.org>; Thu, 24 Dec 2026 01:59:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B97B7606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=esp3olkd
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4efee1d20d1so1241173f8f.2
        for <platform-driver-x86@vger.kernel.org>; Wed, 23 Dec 2026 17:59:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798077560; x=1798682360; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=be8BCfW40IpedcE+iDaSez/rPlrHfhdlGFeut5PYSPA=;
        b=esp3olkdVRfwhUjcb3UdBlRxTNaMRh12M/fsA4VWwuF2JxSsXQIWI54rdxePZ7+2CV
         yHLxTlFfljet+AFPWn+tzOkUjRCb/omS4ANMoYcIcr2c7yAHR0Kmpa132oB2nd5UzuVn
         xPBew9mpK513JscDQxGN+gC1rVbYDmkpyL2v0YOwIM9UxId2oZ3zJVfwD8RMxBdKv771
         QXSJD9hWZPi7ZiCt4ozx69zrDFzfznnXJSSZXedf3XyC6dGehvmZlFIw4sobCDvielcy
         FdIrA+wBtQA3xjUsSefXYMLszS6iiUdCttnDDOWT95OtPqBsngIYC+FqRlCpTfKgJumG
         8j8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798077560; x=1798682360;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=be8BCfW40IpedcE+iDaSez/rPlrHfhdlGFeut5PYSPA=;
        b=Djwffd2NN4nLXJT44q86gY6sJvjv6SVTfcAe/GDwLMTwbFo8CWJoI9IFo/WqFiEJaw
         C7odGiy/rWSMNFMEpTH1CBukUfSk2fvEGAlk0SLT8XPGy8TCf6l1UwN4AF/1C7hB9Krf
         YcCFayZlok9wXVjnGB9hHd+5/H2uHNtgDm63cJZni39rgYW6mj4EuEwCqsXYpW5kzBpf
         Gc/GSwwHvS03qqpuu80PMMBOkCuNAmyuOR2kFG76pma0lyebw+ETomDmo0gl9R1Lr1yo
         S07tuy2WkTWgUQKnr+t56btk6kRhnYaA6mxexsp4O8Fvn6mcRCdT2EPDCVi6CRQ/xG3i
         EIzw==
X-Forwarded-Encrypted: i=1; AL+hErEQAQmFJYRsjGwDX9d2McOlV59ojm1alhsFRbnLOv5+7swBqaSW0Q+ogsU9LJb8qEOuZssyGRIklSpKIj5l5cAbuEAq@vger.kernel.org
X-Gm-Message-State: AB4q+uEFAhXxrNgifEuUwv/8Z0TchMh2TN4gPmehX7DQMwm3YEJTYWY5
	Uqg7ZU47JGpW+VFpQbQLDV35hKFjDGrH9dSoDg6KBAolf0rgInWoo4v1GYOTXwun
X-Gm-Gg: AZFdTZc3rIUVHT3ZM9tQ+phvyCBWg3pdvsLOEMycjC29qSvDYrpt2NnmsNccD+Wtc3z
	1YbGEMdBJuwww6sXXnAbCASFpB0Fw1yKCpQ5RukdYOybIkWutM1enV+kh84TnX8FQXakd66FgWf
	mVdgvo8qJW+19PLw4W83qWRrFrnXueXfQ4ezHKolFam4LOe+Q0dxQvdD2CMMx/DJtskoQ8o/hQE
	5p5K4m8BCNzWsZkmhyC5jU1DbSnTjoVFS2viICbn1k9a8uszxl9AuKdm79W7PoDGTstObbv37sm
	rNSQiDIa+Hkva3cX9H27nEHIwBavsLV5xerQMheXcyoEjP4goamipz/o5Q4P3au09lpVmIsx4p9
	FERfDoCJpsxwL0TcvPDb9e0Ydfx0+cwUrpou0Wuzbm6XYNG98ZH2NwAkiebO0OHIKg4wvrxPlOE
	MGGiXIjaUHpdBttE9sv+EVOcwE5QlAEebWmtteubEGkGil0J/jDALDpgUVkfbn66VA8gUc1XgGo
	CaVRZ+YMVbMPOWQddac2FHtB4CTJWYFoBGyeYrQw3UU8iJO6852ps03M+i8vSzEcA/oJnN58kUM
	VSSSFwzy1YlsaAWhuvq5hArPveu3/paZ1UTv0Acrf9JGVWI0VTOJZt49TLp+yW24i++p+Fyrkep
	BWOY/sfYThxuOvXdp0l2MmQcDb1ynPXxIKXbO5koXqQj/1Awu5cyfHl1I
X-Received: by 2002:a05:6000:1868:b0:4b7:7db4:2cd8 with SMTP id ffacd0b85a97d-4effe8b8ab0mr14232272f8f.35.1798077560211;
        Wed, 23 Dec 2026 17:59:20 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8040:25d9:b2fb:d7c2:3701:7c9e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff8a077ccsm18273532f8f.26.2026.12.23.17.59.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:59:19 -0800 (PST)
From: Maurizio Casciano <mauriziocasciano7@gmail.com>
To: hansg@kernel.org
Cc: ilpo.jarvinen@linux.intel.com,
	dmitry.torokhov@gmail.com,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v5 2/2] platform/x86: x86-android-tablets: Add Yoga Book TS3A227E
Date: Thu, 24 Dec 2026 02:59:11 +0100
Message-ID: <20261224015911.1697193-3-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261224015911.1697193-1-mauriziocasciano7@gmail.com>
References: <20261224015911.1697193-1-mauriziocasciano7@gmail.com>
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

The Yoga Book YB1-X91F/L firmware describes the TS3A227E headset
detector as a secondary resource of the RT5677 codec rather than as an
independent I2C device. No client is therefore created for it.

Instantiate the device on I2C1 at address 0x3b. Let its driver
request the active-low level interrupt. Match the button reference
to the nominal 2.7 V output of RT5677 MICBIAS1. With the Android
kernel's 2.8 V reference, a Blukar headset produced spurious
volume-down events on resume. This setting changes only the
detector reference.

Allow one second for the plug to seat before impedance detection.
At the default 90 ms the switch sometimes classified a JBL headset
as headphones. Repeating detection without touching the plug then
found the microphone. At 150 ms we also observed an incorrect button
event. One second is the next available setting and adds 910 ms
to the nominal insertion delay.

Make the detector optional to keep the BQ27542 client registered
when its interrupt provider is missing. The sound card still needs
the detector for safe jack routing. A failed setup leaves audio
unavailable until the tablet driver is loaded again.

OpenAI Codex assisted with trace analysis, code, testing and the
commit message.

Link: https://www.ti.com/lit/ds/symlink/ts3a227e.pdf
Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---
 .../platform/x86/x86-android-tablets/lenovo.c | 32 ++++++++++++++++++-
 1 file changed, 31 insertions(+), 1 deletion(-)

diff --git a/drivers/platform/x86/x86-android-tablets/lenovo.c b/drivers/platform/x86/x86-android-tablets/lenovo.c
index e45188094..34ff7f7dd 100644
--- a/drivers/platform/x86/x86-android-tablets/lenovo.c
+++ b/drivers/platform/x86/x86-android-tablets/lenovo.c
@@ -262,7 +262,19 @@ const struct x86_dev_info lenovo_yogabook_x90_info __initconst = {
 	.init = lenovo_yb1_x90_init,
 };
 
-/* Lenovo Yoga Book X91F/L Windows tablet needs manual instantiation of the fuel-gauge client */
+static const struct property_entry lenovo_yb1_ts3a227e_props[] = {
+	/* Match the nominal 2.7 V output of RT5677 MICBIAS1. */
+	PROPERTY_ENTRY_U32("ti,micbias", 6),
+	/* Allow the plug to seat before measuring its impedance. */
+	PROPERTY_ENTRY_U32("ti,debounce-insertion-ms", 1000),
+	{ }
+};
+
+static const struct software_node lenovo_yb1_ts3a227e_node = {
+	.properties = lenovo_yb1_ts3a227e_props,
+};
+
+/* Lenovo Yoga Book X91F/L Windows tablet needs extra platform descriptions. */
 static const struct x86_i2c_client_info lenovo_yogabook_x91_i2c_clients[] __initconst = {
 	{
 		/* BQ27542 fuel-gauge */
@@ -273,6 +285,24 @@ static const struct x86_i2c_client_info lenovo_yogabook_x91_i2c_clients[] __init
 			.swnode = &fg_bq25890_supply_node,
 		},
 		.adapter_path = "\\_SB_.PCI0.I2C1",
+	}, {
+		/* The jack-detection IC is described as a secondary RT5677 resource. */
+		.board_info = {
+			.type = "ts3a227e",
+			.addr = 0x3b,
+			.dev_name = "ts3a227e",
+			.swnode = &lenovo_yb1_ts3a227e_node,
+		},
+		.adapter_path = "\\_SB_.PCI0.I2C1",
+		.irq_data = {
+			.type = X86_ACPI_IRQ_TYPE_GPIOINT,
+			.chip = "INT33FF:00",
+			.index = 77,
+			.trigger = ACPI_LEVEL_SENSITIVE,
+			.polarity = ACPI_ACTIVE_LOW,
+			.con_id = "ts3a227e_irq",
+		},
+		.optional_gpio_irq = true,
 	},
 };
 
