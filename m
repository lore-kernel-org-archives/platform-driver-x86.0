Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798840296;
	b=XagWJI6aLx9kj6K4pTE+4eYXZvrJlDgtJ/SaIEmOf6wJCqTnny4aA2wPt3tB+lHjF+Mv
	 N/6NxQBjzrQEfCOpddUfBN0J4LwpfiZRjGnw96VdF4mhzZsOihOUpvoOCDINf+jrCfEmJ
	 sv/dJT77OsPnwC0oXsj5W9ESbgiexLzvv/9RJx8unWUSkhO8/5WFS/YNrloM9x5zI+G7r
	 7wP6KDIcjm+jI5FvCEHs1z/xtTfJ5BE+wOrlQsRXBbHpHemHgbeOE81GEb+eWGA/j4WGB
	 i5TMiQdqM67vw9gbawZ7V7aBrjgredYeIHnSOxl8dmLCcqBvcJLfNiG9PQ5G665pEhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798840296;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1bTuTE6v6t8eKl3Ch5uncYMDlKU1ExkyjMJZ46RRO08=;
	b=jHSAAgFsd9I32iQUc0gfZ0M6zuSjJjcpF/IMU/so/peIndCsQ82EvYY6Q3t7eJztrn90
	 y0EhFmbN0JNZucJtZBmBuSgLAslPnPiZuGZIG7N08vTljfzOmFttaHdOz/Cl5oBuQyyWA
	 29wYBJSJY3Uc5MnBYUMlI0yr+B4aQ/Q2l3r6TtWMNe6dHeh3ok+wtHIF4TnivhDgwIC5n
	 921eT3sm/JJI8GMpuhBk1PoD6A78KZky8CQwJwb2nh0Bc4yvlyLorS2ANbjUnx4N1rvpt
	 I5Kjp7zozYyOmxOvs1S7iT/nFxmJYDk9XMUOrOBc2l8lbAQW4J14KjiNN55r5nISzMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aonVDPWu;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56597606A683
	for <platform-driver-x86@vger.kernel.org>; Fri,  1 Jan 2027 21:51:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56597606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aonVDPWu
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bf379eea15so30793685e9.2
        for <platform-driver-x86@vger.kernel.org>; Fri, 01 Jan 2027 13:51:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798840295; x=1799445095; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1bTuTE6v6t8eKl3Ch5uncYMDlKU1ExkyjMJZ46RRO08=;
        b=aonVDPWu7E2xf97xOi+nWPO1PA9CuuSnwNk39aEgE5ZT8VPj7HhGVGGuk+gYECvU1C
         svb1KsBXPWkNBXVyueNFbU2PbFaNBHDjUiYU/dxVOtwdL+nV5sxgLM9wpZ+33FrKBboZ
         E86ialbqAoqS79ZaNbNyLcPEoeypM09Ty48uHz12h/kwgrfefQ+Haiufm+ypZGyRP0T1
         hK1eEa7+sdWGtAxfVO+Ex9iBsfFYXplXsgBR+gSgYYrTguVs0ZIKT5aSHRWiAAzkFzlF
         jI4NkWovDa9tnsD0dSlt2QO5QKne9hXt4aFa71nsPubG24suK93ICXKbKRxRSFJxsS0s
         Sefw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798840295; x=1799445095;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1bTuTE6v6t8eKl3Ch5uncYMDlKU1ExkyjMJZ46RRO08=;
        b=zNG63u87UFyw9TgZPyNA1XaLzsXFbQq9VgJJLYN70R/OiNgSF09wmxY7yiatL2M7uz
         Jc/A0amOFZFOldC80pP2adCpIQcO8NSWaSDJi/LaQiCb4VrPq0AtbtYXqJg2lB1I03xm
         MsV7J0Tm3Kar9TJQ4uV3c65Ad0Uoq+PEPrdMzGBVaGBNnaq4SoekjqZ4fkV1VVxyHgTz
         oU/T1x9vlbaGn2fmLf4Mu7DlUtNU/NDX/ujeYp++08QO2tGYb1eOt+nKafKJxFUCpqn1
         XnFGQDCgcf8jJxDZLc1xbeMs6AQyYl6X+f7GhOV9a13nuNmteSHDsKhXMOx253sHg+x8
         2oLw==
X-Forwarded-Encrypted: i=1; AL+hErF1Id2cGN3+Zb+eHkvzO7I6In41kRbN2ccXL92ko//rZ8LolQCZCPOYPushZqSRcr/U+VZ3AKHg1flVcNzxs5eRb68u@vger.kernel.org
X-Gm-Message-State: AB4q+uG+dhzJvrsasH5agS3pOeUH70ezUenJxOEYbQ6WQhbohWmqsRgp
	+6Tb3gNGk1JKaPSuqbeyH2MGG/4ujHjBrGfAcUQIF+MtCUurz7Fs0tIt
X-Gm-Gg: AZFdTZcWueumqFA8/yPA0jHKnNB8b7AAIUUhzYfT6W5AIyiV/NR+FR26eyCBZUxizdm
	KfA7853aj0tTTQ+yrAE08kFvTUgekHNLbQ8FNGhawR8Cc8BvFrIn3Q7v5ZrIGfsMidOKUUCAdKk
	R48AbWYUW+E0aAz58kicl5R/Q1Z8745df9sQduVmwROUbnd1zy47yKrxzCcb5DjeW0CDs9bCw02
	ok1QYIBx5dJGaM4XSBwXkrNFtBeIDAYyJOnaaTac1cNE6HQAXymh107EpdSvRjP0RGGhV8vRCk+
	Ut/46kslVY83gs4WOjXA9bO7MajW4IpJb4dXQiPlNBkAxnabPjOdWq7TWgVh32mfMchktMWVmu2
	jBc/rwXcN8maGR7a9cKp8PaLDx+uAR0AGqzTuFzFUdewJxluPrDOHhmui2LeKjWdTuFbJMqA/P2
	mwWticjvkYKhr234MjtgZFl7lN1LluT2XINcaG23F8dN1lKeiLSy3dFPUm0qJIFtVc71ROxBdfY
	PyC2WmQ8NTsS19icETNMQIDljMjEn4X8036WJ0O/Gb/IqSEBDvVFcSrJB8ZxQHUwaifTEs3VvXA
	JSz7KuELDIJinDV/glxBEtRks2FtH4pa4pMl8St73BbXJWe3UJ5Sv2qQXH/0qtIQoqXEUXvXumr
	vw0Zvh7VaI0epuYFqpxGccDgBl+62XXwKpTM=
X-Received: by 2002:a05:600c:a06:b0:4bc:8888:bf00 with SMTP id 5b1f17b1804b1-4bdcf8b5dc6mr490187845e9.24.1798840294651;
        Fri, 01 Jan 2027 13:51:34 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8013:8f63:31aa:646a:d6be:36ad])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb102b098sm872161115e9.7.2027.01.01.13.51.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 13:51:33 -0800 (PST)
From: Maurizio Casciano <mauriziocasciano7@gmail.com>
To: hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com,
	rafael@kernel.org
Cc: linux-acpi@vger.kernel.org,
	platform-driver-x86@vger.kernel.org,
	lenb@kernel.org,
	i@rong.moe,
	dmitry.torokhov@gmail.com,
	jekhor@gmail.com,
	andriy.shevchenko@linux.intel.com,
	bartosz.golaszewski@oss.qualcomm.com,
	dakr@kernel.org
Subject: [PATCH v10 3/3] platform/x86: x86-android-tablets: Add Yoga Book haptics
Date: Fri,  1 Jan 2027 22:51:24 +0100
Message-ID: <20270101215120.1106701-8-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270101215120.1106701-5-mauriziocasciano7@gmail.com>
References: <20270101215120.1106701-5-mauriziocasciano7@gmail.com>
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

The Windows Yoga Book firmware omits the actuator properties needed
by drv260x. Add both DRV2604L clients to the X91 board data and use
the Cherryview GPIO nodes for their enable lines.

Use the wiring and client names described by Yauhen Kharuzhy [1].
Select LRA calibration with a rated voltage of 1800 mV as tested
on the X91L and keep the default overdrive clamp.

Suggested-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Link: https://lore.kernel.org/r/20260611-x86-tablets-yogabook-v3-1-de407672e4df@gmail.com/ [1]
Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---
OpenAI Codex assisted with the code, validation and description.

 .../platform/x86/x86-android-tablets/lenovo.c | 45 ++++++++++++++++++-
 1 file changed, 44 insertions(+), 1 deletion(-)

diff --git a/drivers/platform/x86/x86-android-tablets/lenovo.c b/drivers/platform/x86/x86-android-tablets/lenovo.c
index e45188094f030..8e1c3b48e25bb 100644
--- a/drivers/platform/x86/x86-android-tablets/lenovo.c
+++ b/drivers/platform/x86/x86-android-tablets/lenovo.c
@@ -26,6 +26,8 @@
 #include <linux/rmi.h>
 #include <linux/spi/spi.h>
 
+#include <dt-bindings/input/ti-drv260x.h>
+
 #include "shared-psy-info.h"
 #include "x86-android-tablets.h"
 
@@ -262,7 +264,31 @@ const struct x86_dev_info lenovo_yogabook_x90_info __initconst = {
 	.init = lenovo_yb1_x90_init,
 };
 
-/* Lenovo Yoga Book X91F/L Windows tablet needs manual instantiation of the fuel-gauge client */
+/* Lenovo Yoga Book X91F/L (Windows) */
+static const struct property_entry lenovo_yb1_right_vibrator_props[] = {
+	PROPERTY_ENTRY_U32("mode", DRV260X_LRA_MODE),
+	PROPERTY_ENTRY_U32("library-sel", DRV260X_LIB_EMPTY),
+	PROPERTY_ENTRY_U32("vib-rated-mv", 1800),
+	PROPERTY_ENTRY_GPIO("enable-gpios", &cherryview_gpiochip_nodes[0], 79, GPIO_ACTIVE_HIGH),
+	{ }
+};
+
+static const struct software_node lenovo_yb1_right_vibrator_node = {
+	.properties = lenovo_yb1_right_vibrator_props,
+};
+
+static const struct property_entry lenovo_yb1_left_vibrator_props[] = {
+	PROPERTY_ENTRY_U32("mode", DRV260X_LRA_MODE),
+	PROPERTY_ENTRY_U32("library-sel", DRV260X_LIB_EMPTY),
+	PROPERTY_ENTRY_U32("vib-rated-mv", 1800),
+	PROPERTY_ENTRY_GPIO("enable-gpios", &cherryview_gpiochip_nodes[1], 47, GPIO_ACTIVE_HIGH),
+	{ }
+};
+
+static const struct software_node lenovo_yb1_left_vibrator_node = {
+	.properties = lenovo_yb1_left_vibrator_props,
+};
+
 static const struct x86_i2c_client_info lenovo_yogabook_x91_i2c_clients[] __initconst = {
 	{
 		/* BQ27542 fuel-gauge */
@@ -273,12 +299,29 @@ static const struct x86_i2c_client_info lenovo_yogabook_x91_i2c_clients[] __init
 			.swnode = &fg_bq25890_supply_node,
 		},
 		.adapter_path = "\\_SB_.PCI0.I2C1",
+	}, {
+		.board_info = {
+			.type = "drv2604l",
+			.addr = 0x5a,
+			.dev_name = "drv2604l.0",
+			.swnode = &lenovo_yb1_right_vibrator_node,
+		},
+		.adapter_path = "\\_SB_.PCI0.I2C1",
+	}, {
+		.board_info = {
+			.type = "drv2604l",
+			.addr = 0x5a,
+			.dev_name = "drv2604l.1",
+			.swnode = &lenovo_yb1_left_vibrator_node,
+		},
+		.adapter_path = "\\_SB_.PCI0.I2C4",
 	},
 };
 
 const struct x86_dev_info lenovo_yogabook_x91_info __initconst = {
 	.i2c_client_info = lenovo_yogabook_x91_i2c_clients,
 	.i2c_client_count = ARRAY_SIZE(lenovo_yogabook_x91_i2c_clients),
+	.gpiochip_type = X86_GPIOCHIP_CHERRYVIEW,
 };
 
 /* Lenovo Yoga Tablet 2 1050F/L's Android factory image has everything hardcoded */
