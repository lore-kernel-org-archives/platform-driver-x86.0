Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798067998;
	b=TcAHKc71kHGZDFlw+vWG/WpRhOaBvR7mRMO9KD2l8YtwC0rhIvxcSM+Vdrg6wmZdpHy+
	 pOySJFlVYPGXrSiEwITwo+cqJk1FXOCzlqA0beAI1iAeD5ucEKUvwJ4xra20Zns4PNaUL
	 QhqQs3R8QnZ33A8gZEBGBzypf4m/1cuhtsadtqymMIuRRDslCtsge41EBKjPOb9bjL3MJ
	 WFz+2fVkQohjmSyHsOVB5BlA0cc0JM18QON/a91IAZGgeO/omUQU+ozAxv9mEA5jcgsBp
	 1G8gO3onXRULyRm4HCQae1YgZHQ0rF8MbUoX+RFAiAjiq7JKqU0MgAudMC+p6tgSXkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798067998;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=l6DrKPAhGyujI6dA5rLdQfA3mGcowQ3vIESJZqt7RBw=;
	b=TwZTZlV2h2dU7Cn3AfSyy5ttVOrB+xr7GXWVhBlfr4gr53UYugV2zl41vdm2mWKMqEfx
	 GBjzm4dSZ43oDSB0a07oLjYjIF6+Ca6raxc9B2dskxFudSbtoomtenb3Xo03EG4kWS5XW
	 CQV6cEzjlUtCtlIiIhzXj6Os9BemsegtPRauIziV+Eus+i+8JcV5WB6x4nMRGm03mLAFt
	 6mZdBo+xVeHzELyC8C0wbJSU5BgmSG3rrPAuvxrK3tjR8gOec8H+SKBiuaWVatUDA7hHq
	 LTi41DQnqne37iUAa+h06KFusdUl1V/Ca6DiaXGaMRIBoxz1StPqn5UCdhN4pBdq2rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LppPshCR;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E63BD606A339
	for <platform-driver-x86@vger.kernel.org>; Wed, 23 Dec 2026 23:19:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E63BD606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LppPshCR
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4ef523ef9aeso2076221f8f.1
        for <platform-driver-x86@vger.kernel.org>; Wed, 23 Dec 2026 15:19:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798067996; x=1798672796; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l6DrKPAhGyujI6dA5rLdQfA3mGcowQ3vIESJZqt7RBw=;
        b=LppPshCRvbfiD/gga1Etvpkt/1ogXXfPJA6uBF6owmGHdGaOa0ZzwG0n/cur8HvyOP
         lnlTm1bX0cg8pGZEbvmKdABy9AlhoMCeiYD/4tcl/1ZeVXjLakXA/Aox0Bb6ES3Jx0zv
         Lk2Y8TbHGaHMAjKEuAVlRQiUJVWdYJBEHc/ozvs6L2YK1FlEwOYEwGZoF5r3loBwyTGY
         XONtRDDCe9VoUUF1o7SS8uP9Znjpu+DmzC5B92lkgBKOvRhAHAdr/l5Qe1BJ9jh/L9uW
         zJOtolXSF59Ft3sxwhUDyIe/YfN+7e8oGlGk20US8lhcwObiDDhyWKyUJbt6KzLh/bMO
         BH/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798067996; x=1798672796;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=l6DrKPAhGyujI6dA5rLdQfA3mGcowQ3vIESJZqt7RBw=;
        b=aqNcHhkkQ+uu9k1WmkF1btoeM/ou/6OZ8YRAdtmHE2P7kvyJ1fM9kPdg5XpF9VNc9U
         8VLkhUP8BtwRCuorZtsk+y9w2G/gIG2fBIRLxEZSXlQ9pV3z41sC3LC5qjo1D+znPXCL
         reIaBhE2rYQ2tY/tmbNL8RqyHtLqFpn1stLzHE95nYAGE7f5kxG3kMSH7Isg32BG5LDw
         syHAjCpSR2TSCEj74bGkePB7mYtBFPDySuNyRilmdlT13nPuAQWh1ZHVZUJ0WDZX2AGt
         5df2RSvIJxmfXFxbDdRR+a0kvbUnX4Jxc5flv3WLWckuIuhAcDwkXH9jK7ZHLtCEnDFk
         iczA==
X-Forwarded-Encrypted: i=1; AL+hErGX/BkaUo4hK9zl/0JIRhZ8lwLCsLGN8Gn0AoQMBxcf+XzkItMwSAXj9HP8WhSNq+EIUboma2+plnjkIKH2hhmqQ5o+@vger.kernel.org
X-Gm-Message-State: AB4q+uFU8+GIzgUhW6EgBDXS9gdkrhnXxQuKeljueaji8fZK7KmnPygb
	/zIUKSq8X09HEuHK/ySSoXEbHWVldiGACtPxWAqPAYXBGj9xBP7D+nUUHPrMwJ6kHrY=
X-Gm-Gg: AZFdTZdGE3Trf7kcfgEy3u4nTj47cXaOzcL+nTeaqFSh8PtT/aTofI4EikOvMFE5rPe
	GO+HIxpx9mUzgJsDZrYzCge6iCE8VuZhUusuYL+gwRaEgPguCqz9Zn1fCU1EbfWqEj5uWgfQy4e
	aXngy6X5eLUedY09Dp9zCUTAhn7/usgBRmDrQNhQ2Zxevpu7ssq4dMRqb9Rxj0GFc/QGpg6jbkF
	D9AMd3Mx9MWg71c9vTjf9zlN3/UlEt0FMW6ElFslWkymFuGEggdFTIl+1A+wAltZz6ZPcsXicf8
	GiimNVi2djnHezY2YhrLFnMp68FUvBoGweAVWER5g2O2fvaML+JQwRqIsjhVVwEYpmDPD685tj4
	YAWSZGVqcAhvKm1/k9qrS0745hDuKLMxTZSmgOh7SR9fiAn/NoMyGtrtVbiazx3+CZCdZsNlCzw
	LHZqDZAb9grOkA5MT2EwPaWPIS+PzIufRANaO6aPf3Jo9oRNnf4io87jYbS6adKZisjxGLbyTU7
	oz9raVey7i6W1hZNETbmFNScjYRIFRIH2ADe683HDarBYd47pr2eZo70uxVlIktomx0R6w6fHIy
	96T90fKrxAjYyHGZIJOkAafgpFU/VH/aAryv+kB7OD0vhMRw8nVUyiDUc9cajEth9vAHUasvbd0
	daIYPlCooD9Rz65VD1ELAX3MMf02fcbWDojlF
X-Received: by 2002:a05:6000:430b:b0:4f1:4c59:10dc with SMTP id ffacd0b85a97d-4f14c591143mr3012525f8f.29.1798067996203;
        Wed, 23 Dec 2026 15:19:56 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8040:25d9:b2fb:d7c2:3701:7c9e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee238c2f9sm33882911f8f.57.2026.12.23.15.19.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 15:19:55 -0800 (PST)
From: Maurizio Casciano <mauriziocasciano7@gmail.com>
To: hansg@kernel.org
Cc: ilpo.jarvinen@linux.intel.com,
	dmitry.torokhov@gmail.com,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 2/3] platform/x86: x86-android-tablets: Add Yoga Book TS3A227E
Date: Thu, 24 Dec 2026 00:19:44 +0100
Message-ID: <20261223231945.1332841-3-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261223231945.1332841-1-mauriziocasciano7@gmail.com>
References: <20261223231945.1332841-1-mauriziocasciano7@gmail.com>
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

Instantiate the device on I2C1 at address 0x3b, describe its GPIO
interrupt and match the button reference to the nominal 2.7 V
output of RT5677 MICBIAS1. With the 2.8 V reference from the Android
kernel, a Blukar headset produced spurious volume-down events on
resume. This setting changes the detector reference only.

Allow one second for the plug to seat before impedance detection.
At the default 90 ms the switch sometimes classified a JBL headset
as headphones. Repeating detection without touching the plug then
found the microphone. At 150 ms we also observed an incorrect button
event. One second is the next available setting and adds 910 ms
to the nominal insertion delay.

OpenAI Codex assisted with trace analysis, code, testing and the
commit message.

Link: https://www.ti.com/lit/ds/symlink/ts3a227e.pdf
Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---
 .../platform/x86/x86-android-tablets/lenovo.c | 31 ++++++++++++++++++-
 1 file changed, 30 insertions(+), 1 deletion(-)

diff --git a/drivers/platform/x86/x86-android-tablets/lenovo.c b/drivers/platform/x86/x86-android-tablets/lenovo.c
index 99b03d7..5cc7699 100644
--- a/drivers/platform/x86/x86-android-tablets/lenovo.c
+++ b/drivers/platform/x86/x86-android-tablets/lenovo.c
@@ -142,6 +142,18 @@ static const struct software_node * const lenovo_yb1_x91_drv2604_nodes[] = {
 	&lenovo_yb1_x91_drv2604_1_node,
 };
 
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
 static const struct x86_i2c_client_info lenovo_yb1_x90_i2c_clients[] __initconst = {
 	{
 		/* BQ27542 fuel-gauge */
@@ -297,7 +309,7 @@ const struct x86_dev_info lenovo_yogabook_x90_info __initconst = {
 	.init = lenovo_yb1_x90_init,
 };
 
-/* Lenovo Yoga Book X91F/L Windows tablet needs manual instantiation of the fuel-gauge client */
+/* Lenovo Yoga Book X91F/L Windows tablet needs extra platform descriptions. */
 static const struct x86_i2c_client_info lenovo_yogabook_x91_i2c_clients[] __initconst = {
 	{
 		/* BQ27542 fuel-gauge */
@@ -308,6 +320,23 @@ static const struct x86_i2c_client_info lenovo_yogabook_x91_i2c_clients[] __init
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
+			.trigger = ACPI_EDGE_SENSITIVE,
+			.polarity = ACPI_ACTIVE_LOW,
+			.con_id = "ts3a227e_irq",
+		},
 	},
 };
 
