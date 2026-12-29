Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798545567;
	b=eYfOovyR3C2Sh0GpqcZ2ALHcdHwtLcz48BTSQZy+Eftvh3iG86X+SH9wFGbYoFlFW3ND
	 wzBQ//y8mwhV+tnNSPOGsYEEm2+tcAY6RVRbsSyAe3wu6cN6VBqzX0OIzCIu8Cqo0gSjL
	 1PsAaQ/pmzofjx+H1iQ1aLLPQi/ihkHfuOg3zCeJ7+96nirRN9yCoTjdsIZ0qHga9E5A+
	 GXlrf8GWPKijFyPIsfkuGGYTAlsIu4dQ9xBktHMMSbctgK8Y+AgF1ADOHCkaU8PzmEVU0
	 O30mSboyhRGqABuOc36AVwvz4cWOEgVAtl9nednhbet4EBqT6SPPtYqZ+Ly4NWPGNnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798545567;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=T9RNyo5Esvi30tKSGOmezMPbuVuMH3ak/JWLaKZFx/I=;
	b=tNXguCVAAOtry/pEEe8Z/xMTNieGm55Yq9jMvQCJNTQQT/ELSAJxdd8R1QwWNe5Fx/Lt
	 Wll9g6vcH01HBTpLUqdpGF1dtgVs/jCkPUn45/RFSJ8Ls4YWZkHLcYUkVShmacwsbiCdL
	 akoq+VrmnrE5fzBDjfCjZu4fAV6XiKhO/hrQkxmy+IsBmCMfco8E2y0100OQZCV0DV3A0
	 w+2m6cDGAiK73eCbron4ulSC/Nzmo51eceTPYvX+toNoaDyFNAweLt3qI+c9OFEy1EHhx
	 aj3DpNgiWbBezmY2k10Rs0YIe78zuOvL+7InxBmWSaIRrYueTmatEMFm7NKDgMUOvAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="EDnhic/l";
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49BA6606A685
	for <platform-driver-x86@vger.kernel.org>; Tue, 29 Dec 2026 11:59:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49BA6606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EDnhic/l
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4f16b07fb09so1193211f8f.3
        for <platform-driver-x86@vger.kernel.org>; Tue, 29 Dec 2026 03:59:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798545566; x=1799150366; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T9RNyo5Esvi30tKSGOmezMPbuVuMH3ak/JWLaKZFx/I=;
        b=EDnhic/lqsFvXtrKzqcBoifnQVofEteAIsBi/FeDt+3ZCJ9RgvwexARonj4S4Wx5EW
         umCzEsvNDHGw7+kyrxWUnRXGdlJ2F4sRXCpkqv8arLfgEuY83G0iKxYIZH/khHgm8xAc
         T831zV496vIdZ/Xx2Mackp/BsCP5bPozVPue4NQgsO6dVRi/ARpFeeJrTfsv6/Eh518Y
         ApjOo7WFBhIOLwFc6wj9CykJLv8rFIqIN/dSN/5/uN6UkM6qrOOSGEoMA35I+GPiOI60
         b7swP3LCApjf5fveDUChVlDebunyCi60DPhtRIRPKWl0tTOJhZu6HNr43wGhTH9ps1dZ
         5uZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798545566; x=1799150366;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=T9RNyo5Esvi30tKSGOmezMPbuVuMH3ak/JWLaKZFx/I=;
        b=fTbegFiwLmVAnx1i446jlKz0i0XvH0AShMfSpSb5+ZFiLDYTHWe7io6LuwMNJzUYqX
         Jqp2+plz5Y7LfORZK+soOkezkmPJWSlq4DL+jMgBrjz749IoFCFi3FfyKlBmPFoLHMhq
         jafUA13ZRbKJPuN4GEVLqVzEFrgy6xkiWTuiBzai21LjjZdml/FciLzDQZ/SDJsLeCz1
         ReQsvdBKnz7ZZBNJDq222DsXE2o2yR8T6VNRzINtjWMZlpnENpyaDD4H+FtvWklp1iFY
         LxCB6yBKfrHv/EjneNPD1DHmPQb12RsLRjXZlTszz93hw7pllshSGSGZVEfVLL8JMGI/
         0qdg==
X-Gm-Message-State: AB4q+uH79Ob7BgimqLsRRZpTK+Zwc0UfCVC6rFheEC/SABoeU3OxF0dm
	KwYfbOOgKfofLwO98n+8sDYBn7Jx4eEDvsuV3CasRMZk82QF6nxZB9tb2jEsew==
X-Gm-Gg: AZFdTZdbzjqTmx0EOyLELWOKJuKlsrLvMVZf7+ji8pKcXW1X+qJx2HUY35ocWVkO0G7
	ng7PAUbrlKgb06jx6SRm3rgmm5BbgU7r4e5dtpwhGaJa0ACmEf6+RdYwMyxvhl8AEjdnVOmr7Tb
	mwrAZAmDiTQ6Q4IIeyDT5EA54qiDedBrqMOKmRPH67hSsbtWB/cJFPNKtsf7wx+LECU1n8Ep26x
	LsCSrfcgev22mGohBAydWd11tgg02+hMV5WcXs7A8MHPlCQ1m9PlaIgzn1s8tLCDhmeIkKN3yHJ
	n3/lqIkJf1Ye7EXdgv9u947miv2AJDDRDdIM9dZtNIDGbQKUv4WxovRZGxgD8GWr1Jls+dcNmbQ
	pKB/mQbVgEz8xTNxkpPfr4DfyVEUqHvWxwi8fe04rvI8xxvfA2RQLF9zPa80s2eZTiGQUs33cfL
	ak+U8WNNIxZIgiRNWF/Ou1xv/BroVfoVScuYfHxNz79Sx1pEkIiS9NGF8Z3jOsOHzWB+r/c+3oZ
	g0hi7JYSIwDs0sSAMXeXke4CUhlRQeYqnY1dlfA33TztsCkqdSL4XTLn6AWCpci6RsuluCnFU36
	s05d1yFpGPC8/7xBzYsKfw7TdC713Z5GjjKtCfxL3tWKz8JjANYx0awROimqbZNXKLDTgO0rwg+
	cT/0EfnqiVH0UD1qPvB0SgKasfEEw1ysrBN8=
X-Received: by 2002:a05:6000:186f:b0:4f1:5b9e:9270 with SMTP id ffacd0b85a97d-4f15b9e9a49mr20496247f8f.13.1798545565662;
        Tue, 29 Dec 2026 03:59:25 -0800 (PST)
Received: from 1Z10 ([2a02:b123:8010:c32a:b9be:3c1b:5ce4:5220])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef02241455sm63870006f8f.23.2026.12.29.03.59.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 03:59:25 -0800 (PST)
From: Maurizio Casciano <mauriziocasciano7@gmail.com>
To: hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com
Cc: platform-driver-x86@vger.kernel.org,
	i@rong.moe,
	dmitry.torokhov@gmail.com,
	jekhor@gmail.com,
	rafael@kernel.org,
	lenb@kernel.org,
	linux-acpi@vger.kernel.org
Subject: [PATCH v8 2/2] platform/x86: x86-android-tablets: Add Yoga Book haptics
Date: Tue, 29 Dec 2026 12:58:16 +0100
Message-ID: <20261229115813.791807-6-mauriziocasciano7@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229115813.791807-4-mauriziocasciano7@gmail.com>
References: <20261229115813.791807-4-mauriziocasciano7@gmail.com>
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

Describe the two DRV2604L controllers under the Halo keyboard as
I2C clients with their enable GPIOs, LRA calibration mode and rated
voltage. This supplies the missing properties before drv260x probes.

Match the X91F and X91L product names exactly as in the ACPI quirk.
A substring match can also select a machine where ACPI still owns
the addresses, making client registration fail and rolling back
the fuel gauge.

Yauhen Kharuzhy previously described the actuator wiring and client
names for the Yoga Book. Use the 1800 mV setting tested on the X91L
and leave the overdrive clamp at the driver default.

Suggested-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Link: https://lore.kernel.org/r/20260611-x86-tablets-yogabook-v3-1-de407672e4df@gmail.com/
Link: https://lore.kernel.org/r/b92b6bf7-a4ad-4c72-82ba-d96a84f2b38a@kernel.org/
Signed-off-by: Maurizio Casciano <mauriziocasciano7@gmail.com>
---
This change belongs to the two-patch X91 actuator series.

I asked OpenAI Codex to simplify the board changes following review,
verify firmware assumptions and test in KVM and on an X91L. It
helped write the code, tests and descriptions and analyze traces.

 .../platform/x86/x86-android-tablets/dmi.c    | 12 ++++--
 .../platform/x86/x86-android-tablets/lenovo.c | 43 +++++++++++++++++++
 2 files changed, 52 insertions(+), 3 deletions(-)

diff --git a/drivers/platform/x86/x86-android-tablets/dmi.c b/drivers/platform/x86/x86-android-tablets/dmi.c
index 2ab53030e5a40..d4c241937f34c 100644
--- a/drivers/platform/x86/x86-android-tablets/dmi.c
+++ b/drivers/platform/x86/x86-android-tablets/dmi.c
@@ -106,10 +106,16 @@ const struct dmi_system_id x86_android_tablet_ids[] __initconst = {
 		.driver_data = (void *)&lenovo_yogabook_x90_info,
 	},
 	{
-		/* Lenovo Yoga Book X91F / X91L */
+		/* Lenovo Yoga Book X91F */
 		.matches = {
-			/* Inexact match to match F + L versions */
-			DMI_MATCH(DMI_PRODUCT_NAME, "Lenovo YB1-X91"),
+			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "Lenovo YB1-X91F"),
+		},
+		.driver_data = (void *)&lenovo_yogabook_x91_info,
+	},
+	{
+		/* Lenovo Yoga Book X91L */
+		.matches = {
+			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "Lenovo YB1-X91L"),
 		},
 		.driver_data = (void *)&lenovo_yogabook_x91_info,
 	},
diff --git a/drivers/platform/x86/x86-android-tablets/lenovo.c b/drivers/platform/x86/x86-android-tablets/lenovo.c
index e45188094f030..ec33c4cc4e6b1 100644
--- a/drivers/platform/x86/x86-android-tablets/lenovo.c
+++ b/drivers/platform/x86/x86-android-tablets/lenovo.c
@@ -26,6 +26,8 @@
 #include <linux/rmi.h>
 #include <linux/spi/spi.h>
 
+#include <dt-bindings/input/ti-drv260x.h>
+
 #include "shared-psy-info.h"
 #include "x86-android-tablets.h"
 
@@ -107,6 +109,30 @@ static const struct software_node lenovo_yb1_x90_hideep_ts_node = {
 	.properties = lenovo_yb1_x90_hideep_ts_props,
 };
 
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
 static const struct x86_i2c_client_info lenovo_yb1_x90_i2c_clients[] __initconst = {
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
