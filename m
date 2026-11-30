Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796076756;
	b=lsnqL7fNjq+w8uEyXsB3fGhNHHk3/oinrnEaXMgMX1q3aOuehf7wja+LJUuXfqBYSKb5
	 WCAeGUWmfBu262BPvsYqbWK55LHQU7dsvg3ECjnoBbegs/hXTuQsqZIZboVSCplvZL3JN
	 /geV/WTJNkt/lMuqDERcsRCNqnqUHGdtTALKYNBjMnQYJds5olJRPETkiAfTbBfc8+jNx
	 W3Nd7BUeYiwugbeA5PWIWiatyJe4CCwYgy9S+co7oaDzy0shdIOAIGEgDjLLmqne0kfWE
	 7mw7gwkUbcMRwRRyQ206NeKujxKenkqzZiM5ZjQNEi3//tDEyXpDQiOHnaOiimTWxSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796076756;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=oCCayH/60egOXuw/vCj4anGh81WG7Nf8RoxTlQFmlsg=;
	b=Rxbvm4FpauMTVdRPDw5JyMrrKy9lB3PmxZ8hRg+yveRditrDZ6VEnQw67xU9JIEfKEkh
	 EC4pHw/yqxlNCAsXn3XysemUmRiv5q514J9YeVKVaolj3VW5f8gqPik+A0sFJpV9f5Cyv
	 HLTGqA4wHAhxbj2vkMNY4hoMsCmGqFxyGoStpoHRzRk72Gm8nZ7SNBqWz7EcGyYxEiid3
	 hTMRDxY7TXRIAvWPk5tlKLBqc5iPJnp57ccu7/0x22hIuN/7CvrvzTVwPbPog7xEmKZZu
	 xrogCpehCXollj0sALtxruGJJeF6RPz5XJMt2gYmmBJgzpdaOfPSg6YwihYQsSFksPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bWOLs8xl;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88D7A606A325
	for <platform-driver-x86@vger.kernel.org>; Mon, 30 Nov 2026 22:12:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88D7A606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bWOLs8xl
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4a2153c8525so90437015e9.3
        for <platform-driver-x86@vger.kernel.org>; Mon, 30 Nov 2026 14:12:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796076755; x=1796681555; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oCCayH/60egOXuw/vCj4anGh81WG7Nf8RoxTlQFmlsg=;
        b=bWOLs8xldH0ZsQkNlwgGCocDZaxdavwwZ8RJeqm1sWaI5bEHG5pbaY2HIEExEnyKAn
         mDkbpch0TUrbIMBrwKpxEgppYrEfDb6rgVH7pinDNt6byLDGNIpFeh22THYTgxIYO6v7
         JjU4QTk3jRgcSPJMnmAyw01BA/6OzJoNntJ0E6hKY6mI4U4wnkkbUmCcOgiIyqMbw42p
         xhBDil+71DfLnPlRFTOJDjfS0X57hfwXpuOjg0ehfJHTgLZxoQxbFNTeU9d8kuoQeV2r
         EBNfcNhWNK7v1fBNKq05BPs1TcKgIOcQLV3dr4/EfdrNF1RpGWsp2YDn1TXjarsfQ0QF
         e20g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796076755; x=1796681555;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oCCayH/60egOXuw/vCj4anGh81WG7Nf8RoxTlQFmlsg=;
        b=Jy8wj/tnJKFDQC7GI9JnUtzEPwB1SdYpCuOxcCDjN3QgRtOm6Tv4PXFSPANygaAymu
         ElTnxDrlMZ05kTGsxbJh0nhGNQSlGgpi095ZMkPV8kxB8lwwZQ4NNCbhPVMTx+Gj6Oa2
         a0b0VijarCZArrix9FLiq1Bg43qv/4dpxolxL8gY7xzGheQsxiw2hWmKKdCejtOR5vmD
         f+GbdDt2ZP761SGGyBsL9N58kTSjc+Cc5M2gk+GisbDlhlIWjLguzoXhGMc13Ozz9yOf
         bvIx1Kaa3CT2ow8BPkVv3GqaWVn0oepofp9VloCWXrcLs8/I8Mk/abrwrGFS+O7pOSk4
         0s1A==
X-Forwarded-Encrypted: i=1; AL+hErF7az9fa6DUEVEAy2A2IcVmNfTculMIVVCQBBzVA+uFOc94FeHeD7NSJxZdv8H7s+M121I1EGOsPfD4GlwtixWvAH6j@vger.kernel.org
X-Gm-Message-State: APuU4Z/NaS5YmYWGygksXFOwmlFTrcGWVgx2kzPobVIah9LzmTRNZ/px
	bJJdPrnRVtRmOdaNfmUIgBkM8oRQOc0Zd9Opr51y8yWDmePJlvo2qLJS
X-Gm-Gg: AZFdTZd30DXp2iVUCOv+uDdmMQzTiO9SvPrIsyOa1Jvux1EN6JbC6MiBpXNaWD2xaUd
	sRYyPBD5R7wUQ9qO6w9XqyMhj385AR/huWhnViXbPUPcBebK6cQkm6Ixnw8W2/bFrxXj7Q5cpQF
	Ujdr7szK9FCPlAehr3DUaMztOlYbW2ft70gYwkH1+/nhcxnomIthtM9/OP2n4GOv1dt0z4lvz46
	YyKV0JQeF59jqqHvx5nCamJdrOgRH/pHEC1ZDSIfw8DP2DYZWybZg5bV5A/1rkLSmqpzm2dTiMu
	nY0NP1BOQ/XL7Alo72IHBgpYfv6p1A5uZrcUPIB4iVOatMNeamj6R2oj5wn88yosvCM6FRTS6rL
	9t6Z+AM1SaMvThBXDGIZePzgp81X8tzpDTBC67ACwXL+EjFnsnv8fN1Aq/ZfqG+HuRmfjRvxjCQ
	Zklpj3SkRtZZVfBiIolYs+mUN5usKxprX7beaMvTItj2+La7QBi9jOwg5YrygvLrGxU0t5wkAuB
	fsI2QzGivnLUND4MvvMAn/ehGTbOh4kgh62VNmXfRvDn4ljlJDIiqrjFjdp+0WTVhyo3fOeSUln
	NP4cc5hUP9wk08Nb7OuX3y3p00usnazyTyePTbG91Fona26coX95B8xW+sh9nU2Vjpz1KRwK0iy
	iv+6F2XGUNN/OfCRCHh+c6ZKqkQOScly95uEfNSDLk8yYOhNF+x60793drBBJet6+jK99FXSgoZ
	aCxk0bMqJU/rDv4VMglbfLrjMy
X-Received: by 2002:a05:600c:4e02:b0:4bb:5d39:95fa with SMTP id 5b1f17b1804b1-4bb88811c82mr664787325e9.12.1796076754913;
        Mon, 30 Nov 2026 14:12:34 -0800 (PST)
Received: from fw13.fritz.box (62-178-148-172.cable.dynamic.surfer.at. [62.178.148.172])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b33a596f9csm37186352f8f.12.2026.11.30.14.12.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 14:12:34 -0800 (PST)
From: =?UTF-8?q?Christoph=20M=C3=BCllner?= <christophm30@gmail.com>
To: Armin Wolf <W_Armin@gmx.de>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Werner Sembach <wse@tuxedocomputers.com>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Christoph=20M=C3=BCllner?= <christophm30@gmail.com>
Subject: [PATCH] platform/x86: uniwill-laptop: Add SLIMBOOK Executive (13th Gen Intel)
Date: Mon, 30 Nov 2026 23:12:29 +0100
Message-ID: <20261130221229.4146100-1-christophm30@gmail.com>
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

The SLIMBOOK Executive with 13th Gen Intel CPUs (DMI product SKU
"Executive-RPL") is based on a Uniwill barebone: it provides the INOU0000
ACPI device with the ECRR/ECRW methods, the ABBC0F6x WMI GUIDs and reports
EC project ID 0x18 (PHXPXXX).

The BIOS setup option "Battery Maximum Limit" (Mobility 100%, Balanced
80%, Desktop 60%) is stored in bits 6:0 of EC register 0x07B9, which is
the register used by the charge limit feature of this driver. The DSDT
names this field CGLM and _BST reports the "charge limiting" state when it
holds a value between 1 and 99. The charging profile register (0x07A6)
is not touched by the BIOS option.

The existing descriptor for PHxPxxx based devices uses the charging
profile interface (0x07A6). This machine uses the charge limit register
instead, because that is where its BIOS stores the user's setting, so a
separate descriptor is used. Enable only the battery charge limit for
now, as the other features have not been verified on this machine.

Match on the product SKU, since the product name "Executive" is also used
by other generations of this model. The product name is matched as well,
so that the module alias (which cannot encode the SKU) does not cover all
SLIMBOOK machines.

Tested on BIOS N.1.10GRU10 (04/29/2025), EC firmware 1.26:
- charge_control_end_threshold reads back the value set in the BIOS
  (100/80/60) and the EC stops charging at the threshold written at
  runtime (71% -> 75%, no overshoot); writing 100 resumes charging
- the limit is enforced during s2idle and S3 and still set after resume
- the value is retained across warm reboot and power off; the BIOS only
  overwrites it when its setup option is changed
- UPower's charge threshold support works with the end-only threshold

Signed-off-by: Christoph Müllner <christophm30@gmail.com>
---
 drivers/platform/x86/uniwill/uniwill-acpi.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/drivers/platform/x86/uniwill/uniwill-acpi.c b/drivers/platform/x86/uniwill/uniwill-acpi.c
index 7fb52b574190..6229b4da0097 100644
--- a/drivers/platform/x86/uniwill/uniwill-acpi.c
+++ b/drivers/platform/x86/uniwill/uniwill-acpi.c
@@ -3072,6 +3072,10 @@ static struct uniwill_device_descriptor x4sp4nal_descriptor __initdata = {
 	.kbd_led_max_brightness = 2,
 };
 
+static struct uniwill_device_descriptor slimbook_executive_rpl_descriptor __initdata = {
+	.features = UNIWILL_FEATURE_BATTERY_CHARGE_LIMIT,
+};
+
 static const struct dmi_system_id uniwill_dmi_table[] __initconst = {
 	{
 		.ident = "AiStone X4SP4NAL",
@@ -3576,6 +3580,15 @@ static const struct dmi_system_id uniwill_dmi_table[] __initconst = {
 		},
 		.driver_data = &pfxnuxx_pfxluxx_phxprxx_descriptor,
 	},
+	{
+		.ident = "SLIMBOOK Executive (13th Gen Intel)",
+		.matches = {
+			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "SLIMBOOK"),
+			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "Executive"),
+			DMI_EXACT_MATCH(DMI_PRODUCT_SKU, "Executive-RPL"),
+		},
+		.driver_data = &slimbook_executive_rpl_descriptor,
+	},
 	{ }
 };
 MODULE_DEVICE_TABLE(dmi, uniwill_dmi_table);

base-commit: 61c0dac952b9308884936d05cce97565a5c89af4
-- 
2.56.1

