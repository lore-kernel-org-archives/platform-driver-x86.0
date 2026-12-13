Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797199926;
	b=fJSpQpx0e6To8BiR3z33Cf7lRqx7rZ2I7Q2nHnzYc1oxf3lowB2O6XVd58VODg5HC/lJ
	 ozvTrqJ9XdKAm4bfxf5I/K6aCPgCNl0Fr+K8ZbhAJt5xnQWMfnvfzLQWEXCN45NEel4rQ
	 HpJO26ZGXer98L1ePYh6zyyJxljJOhXquUcvZ4pJKRjodxPkyPxqwVMy1MAFXiwwN1A/K
	 lVhLbFkQpAW+dCsyhHWBvNUMvwGwWNXtr3sBypyFTaKJQA9LvLBFCobaqougFMsF5wpx3
	 bzNEmradVCHg2XQdZIepfxCwSWd8Z2PHe3MWp8J2/4IGGRxcDg+bzZ2ClVNYzxpBA3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797199926;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=OXlNcL9IX6qnLXzoKYeFgxmWmdQ31XtcCySZ7oiuK/4=;
	b=XmIMshL40ZzQi/AlyqZ8JmiuCPFVuZoiKEJsJ66YdIBJesg/nn7s5Ia8nqRnLk2/825V
	 rrP6sIFtf7HfHGI8eriBEb0SybjpJITymm8YTdruRsO6v5qhTtN3nE3iPBU4L6hM/bfv2
	 BRIMChrqRWtCZrgsQRPHPIWzryKuBpA0ZYXsqlvr8w1dvKz1irm1fIiGXxkJ2Z7ZHBFhR
	 hlrDoQ5uKk4YJiO2jEjTOIGAkkEGehLyW4KZwyxA3d47THkNEf6wwAIiNegKeYQs25vXy
	 8JsSg7fb81UUXmdfuaHWh18CFx+nhHeYmxoJtwCZZZ0MbUfaPCGX39h2y9YuW8u3jvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VrsGZEAB;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEF21606A327
	for <platform-driver-x86@vger.kernel.org>; Sun, 13 Dec 2026 22:12:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEF21606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VrsGZEAB
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38692f62b22so4620846eec.0
        for <platform-driver-x86@vger.kernel.org>; Sun, 13 Dec 2026 14:12:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797199925; x=1797804725; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OXlNcL9IX6qnLXzoKYeFgxmWmdQ31XtcCySZ7oiuK/4=;
        b=VrsGZEABfX1Q0UbeE2hyDpi8W5Ho4PMj3NhZzDkFn2GQA67YM0OyXTGCkXY+enAFQG
         yTi778fK51fRnuztC+kiJUOYQSbMrqje7Z1uRDWmfIJYrcT/kkXuf5w+FhDHih9eLWXU
         cbYWIOMuXxR2NKLC/n0zVarouGFcGvlEtZZsbsGE+LqwRFDpufhgJe9O8TL7K2mpgFgb
         E6vPk1SxpHqDdQ82km+BrLCWtKnWOBwyDB/8EO4BWMdDTUvMFIC6G7P5vL5gT16dNapC
         8Ivi5JrncmbKBR57aJGvE8m2n97L1ZtlndaEdnv/5i8r6az+A2VkHC7a2CiKdbcNKiWA
         dZig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797199925; x=1797804725;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OXlNcL9IX6qnLXzoKYeFgxmWmdQ31XtcCySZ7oiuK/4=;
        b=2qPl/bVwQNxDtHI2w0pJDrDjOwALKEgGg4GyJkcXm1JfD/CbMF+grcT8YrI8XJ90sv
         XtsG/zYYPxwNI1FAvLgp5Vx92IGV0IKp7G8H0lqm+zo94kXrwDtpPFI2q8SD2N0qM3rr
         ku4jUlzVDzSNm/fK+uxb0NIxNv9izvbq6tZmLfUBRDxZdgu1axwa0PtIBRkEBaE/QCLy
         kvVbRXCl0QOm7GAUWoT4c4FdAhw5Ms9q/GvmiPvRjAl38UVbqXMhweEzy+is2HPbYmuA
         iT6uEfWPXGn5sROTRE3MRp2et05dIvm57FcAZeQgTXFbxvgniccqf5U5sC+h3xAF0HAn
         vYXA==
X-Forwarded-Encrypted: i=1; AL+hErFL8Ny9TIWcU6haFBvv65rm5GLlGO0IGTMhR7PlTdverOwcCAJ+2zgCJoK0jhihDSKunIRtKdMx1cc6RbkgTbNIy7eI@vger.kernel.org
X-Gm-Message-State: AB4q+uEuTryIhU4jnO4+0xq78l4gsBbpLCviWfPKb7NdybVK6hrtkmcf
	gk8JcJcYxlH/xfoF55H3vNUUg6/d8IFJXDWGdLrHPecIlLDvN+gjKesk
X-Gm-Gg: AZFdTZc+mOPn9kbwNCsW3FV0YjUILrx1MK+mJaZMYN+hRhT+AX+jrrzPdZL/rGwEZyY
	gnMMq1racR3togfvWLFCDT2OwLWlZozUFNRuXALKHY9lPtQAPLwHyBIHm3tRXWYhz4SGGyiOL2Z
	NloHZbVyr1JUoICaQtb0R4szoeiQq5lCNT+sacL0zRpxZw7nVQ5JnjR408MmJPQeMzzRz9OMJTK
	ApeWeqCVLpF+oKY8kQ8nd/so51CSUOz24CEQ6qKzMAW9AXyR1laos0N3K583EbBm9DNbkPBq89g
	iw/X8QnG7/zOnzyJZODRkbh0ezso1hBCgsTEh4GL7E0HT6roHq3cXGzhGnlfUih4U8w2TOwen+b
	KEN2PXdC4XQmKm5/gYRweEZuL/YyWHhprMPvMXQNUbs1XjiaKpGjYLVLPND5n8ybZetIE48Yg/F
	SSlLSn+qa2WSja0eqbZygkbdV7MUiEa476ORxprB8thtzTYc5L+iggIJkO+eKBkRqew20OgedYQ
	kdq2w1G6AD4pg1Ao812alOG3o4AT5SZ+2T7kNzqEIUCZ978H0sX+OYR9mgviYtZre45/BOl3FNH
	TmaShj3wbbm6lsoP0DUszR5GiN7T3xXiJpk7bYTo9rwvad4rk/jHWLawnECxfL/SejBkxy0iO21
	HCIC/tjbnH/SEvIch0v7VagNzynVZ4A==
X-Received: by 2002:a05:7300:640d:b0:387:55b4:75f8 with SMTP id 5a478bee46e88-389f6400d81mr6870649eec.39.1797199924890;
        Sun, 13 Dec 2026 14:12:04 -0800 (PST)
Received: from DESKTOP-5AM7B5E.tail07e0cd.ts.net (148-64-100-120.PUBLIC.monkeybrains.net. [148.64.100.120])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f6b3385bsm22955762eec.0.2026.12.13.14.12.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 14:12:04 -0800 (PST)
From: Bozhen Peng <bozhenpeng93@gmail.com>
To: Ilpo Jarvinen <ilpo.jarvinen@linux.intel.com>,
	Mingyou Chen <qby140326@gmail.com>,
	Ilya Gladyshev <ilya.gladyshev@linux.dev>
Cc: Hans de Goede <hansg@kernel.org>,
	Armin Wolf <W_Armin@gmx.de>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v7 4/4] platform/x86: bitland-mifs-wmi: Support WUJIE15 PRO HPT
Date: Sun, 13 Dec 2026 14:12:01 -0800
Message-ID: <179719980525.5549.1270524720331654241.wujie-hpt-v7-4@gmail.com>
In-Reply-To: <179719980518.5549.2797328429688097946.wujie-hpt-v7-0@gmail.com>
References: <179719980518.5549.2797328429688097946.wujie-hpt-v7-0@gmail.com>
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
Content-Transfer-Encoding: 7bit

My WUJIE15 PRO only charges over USB-C, so the default adapter
check would block performance mode even with the charger plugged in.

Match the HPT board by DMI and skip the adapter type check. Use
the firmware's profile mapping of performance (0), balanced (1)
and low-power (2). The firmware reports Fan 2 before Fan 1, so
label them in that order.

Signed-off-by: Bozhen Peng <bozhenpeng93@gmail.com>
---
 drivers/platform/x86/bitland-mifs-wmi.c | 31 +++++++++++++++++++++++++
 1 file changed, 31 insertions(+)

diff --git a/drivers/platform/x86/bitland-mifs-wmi.c b/drivers/platform/x86/bitland-mifs-wmi.c
index a524bdbb95ad6f96f2f815e0fef7cc492956ccfe..ad8a873be8457e96641ecdb15399aec9b8e423f3 100644
--- a/drivers/platform/x86/bitland-mifs-wmi.c
+++ b/drivers/platform/x86/bitland-mifs-wmi.c
@@ -191,6 +191,29 @@ static const struct bitland_mifs_quirks tm2424_quirks = {
 	.skip_ac_type_check = true,
 };
 
+static const struct bitland_profile_entry hpt_profile_entries[] = {
+	{ PLATFORM_PROFILE_LOW_POWER,   0x02 },
+	{ PLATFORM_PROFILE_BALANCED,    0x01 },
+	{ PLATFORM_PROFILE_PERFORMANCE, 0x00 },
+};
+
+/* The HPT firmware returns Fan 2 before Fan 1. */
+static const char *const hpt_fan_labels[] = { "Fan 2", "Fan 1" };
+
+static const struct bitland_hwmon_config hpt_hwmon_config = {
+	.fan_labels = hpt_fan_labels,
+	.num_fans = ARRAY_SIZE(hpt_fan_labels),
+};
+
+static const struct bitland_mifs_quirks hpt_quirks = {
+	.profile_entries = hpt_profile_entries,
+	.num_profile_entries = ARRAY_SIZE(hpt_profile_entries),
+	.supported_features = 0,
+	.hwmon = &hpt_hwmon_config,
+	.skip_ac_type_check = true,
+	.skip_profile_restore = true,
+};
+
 static const struct dmi_system_id bitland_mifs_dmi_table[] = {
 	{
 		.matches = {
@@ -221,6 +244,14 @@ static const struct dmi_system_id bitland_mifs_dmi_table[] = {
 		},
 		.driver_data = (void *)&tm2424_quirks,
 	},
+	{
+		.matches = {
+			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "MECHREVO"),
+			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "WUJIE15 PRO"),
+			DMI_EXACT_MATCH(DMI_BOARD_NAME, "WUJIE15 Series-HPT"),
+		},
+		.driver_data = (void *)&hpt_quirks,
+	},
 	{}
 };
 
