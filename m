Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261781;
	b=Yd3g4pzWIHvUu8TXIZ3V44cMPKrntxc6aGrtvK0EW77Etpxanc1sC51vdFGe1pUq4/4e
	 oOJrpJsPRDY8ImKgX8G6mHaq5BDINdw7+saekx3kO1xWLoGahn1g6c88DI7SzsoRErLCX
	 WzdzmDxjFSwTVuhL2ZH28dd47AshrABmZfAXhSw60ECoyZa9Q487fyr88PZfMW38pFp5Q
	 +eAYMBEcO1RkEgjQC6yVwV8D7GCzKk3m7GZbvguN85Z+PAtOiUmV3IEbXeyJxHVtRax/t
	 22xHBwbTL603EyjOdpqlQXPzjkaRRIyf6WG+KBiuJj4AR8kfsVve3+i00wVAjR9KOKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261781;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MYOeKYfyad5cZpVZ84OMGnHUwOQzbEAnH1VEj1ybHB8=;
	b=Z5cXJmmFD61fnPfVuGAebFTj7GSRY8of9E0SB5ECSk6P57fy0Z8X6LV3KUWL1RB6Guax
	 +QGpmyog14ze8eRBaLGZrCRcz77ME/E4t75fGxFY+yLogmmdv1K6Obl1ow3iIib32dgWr
	 /EzZjbalFQRQkME51eG4DItfAYC25RNXr4iVzRPlAcd4DYUh9bYbzzYOKfnZIWx8lwqhu
	 n4LN9qjn6g5OLB4EVff/agH7quHPBJGlrxbnoh7D4K5bi5UD2EpqO8Bg/nYSac/LrY8Gb
	 s+0wktaI6rVqkvgDpiAsiyyLVxaB6LRsWih3QZE+IJfs4VcdZa3bgrnmEIXUol1XNgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="vzgTNT/J";
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D8A0606A682
	for <platform-driver-x86@vger.kernel.org>; Mon, 14 Dec 2026 15:23:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D8A0606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vzgTNT/J
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-3869f03af6aso171070eec.1
        for <platform-driver-x86@vger.kernel.org>; Mon, 14 Dec 2026 07:23:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797261780; x=1797866580; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MYOeKYfyad5cZpVZ84OMGnHUwOQzbEAnH1VEj1ybHB8=;
        b=vzgTNT/JT6n1+gk5D91u/L01lzcNGUByWx2MTvynF08uASQUnh5vHYUEfp5u1osCH9
         rEGX8zH5kM+LvPz/vmmJDTju+ep5HWW0zi/odhNe2C3/8MAWojZuxdsN4JR81ghkF087
         UwIfDq5hn2Dgv5CmZ+IeYThmJkXeAApbbGb+X+Jcrb2BmjdeOQh7Kb/ASQpaLWlVkXIp
         TDjkpZT7ah8pbCnbP5eWcWc4x1rtTkbPMVRtEUkewavR/7Hbmpu+lLPfcoOJDfc5xSYW
         oVYcb/kljB0R8ciEsA/ANurZBUWhr2hx/71ppFL0R628e+cmaojePpcnnCEMa3X4xiWf
         PGww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797261780; x=1797866580;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MYOeKYfyad5cZpVZ84OMGnHUwOQzbEAnH1VEj1ybHB8=;
        b=qmrto/eDbVwiGqLA9kbkuA1OkB2xaIwwCupBmEMSEF/2w+XIssvWKw4VnwP24yINgU
         MBUvSmrKjAxUw9W2RBDOBrB44IJUox/USJav3dqnH3e6xiGiFKL1cPyMfrvGMXg8FBMz
         7l/3Z0obM72RVLS6auLaIrh/JhZCa/0Xlz49gCHdTcBUhujjwC3OQFFDm1Z2TMme+cDL
         rYdEJbTWXK7wvmzcEdz5HgITjqxV5ovVIkoD4SBZjjFDVJO778O9kBY8L7d+dxAlzX2L
         ZqaLBETXYTmlJAlRQhxWEB7IvRUy85pZiQVzDzgdlb4UkarvHZ975AvlEpa9T64Rh6+Y
         rwMA==
X-Forwarded-Encrypted: i=1; AL+hErHSxEk77rv47sqLK/TRDuprUIK4qj3pfMsA9YXtK2zDZYsW4hzcF/jPsmiwW4SPBTEjA2Gmi7BCqGatARGxJOs0NnN3@vger.kernel.org
X-Gm-Message-State: AB4q+uHujlGV7iX8+ylz4fpUnEcMnA0CPU/xHLmGGY5kmp/LjqaSFXlE
	j0g7JuFs8lrHOpd+mNBGH3qF1tjvr0nchIj2XyleTJYunsvmZW6b/VaQ
X-Gm-Gg: AZFdTZcVl5N3V7HI+prKF5DFU3vkTlGNEe5eseDzeD2i33s5hLXffGBHXaIBptdz4xR
	GXHhI4qeNdRPAJeTboXzqS5QQt413lP826Rm+EiSSXdSfoNqAosRT9EIpRVmL+tw0SOI3EjMHQr
	W371zZMsjGvkgUJTptaiEbgCpu+yOgpHM/PAAiW82hUPSicLmjpifKW0Zf2NP9YEqUdT4+AccF7
	0X7lHr5hp18ZZBU+iy+4GwNCFn9C6Vu2k21//91cVVQS3sV3SWxIFWlTSFb7nFf277vome5crsd
	/ar+J3MKMT06AJVjdo1twAPSHOmWWSOdlqXPP+Lufi8CxpYIbeLCQEYG48gsl2WQHTyasyRBc9F
	tltMJQzlrB1C1BIUyBv6F4db60THruRK9TKQELhgVcaljLACEaVIHUsW3mKzsNmiWSGngxbaweC
	RIe3TFacOgtQ5L4uiUsR0MaMOgKBmxnrrT3H8vbUnEn5ksrPKDMeNYshKH+eAOFmRe7MjF2ehmm
	lyQnUqasnvuXvppj8smKxM88Z8cJ043mrvopwwcRwivhCiI/ghZ1tmOD1pIZ9PEnHqXqotn9jx3
	yswvbdyJT9zpE4CT8pNmOjzWga514eZ0APt+qvEbQ5o3XIDenLtLBQ==
X-Received: by 2002:a05:7301:fa0a:b0:36a:79cd:12df with SMTP id 5a478bee46e88-38a37172204mr378008eec.9.1797261779840;
        Mon, 14 Dec 2026 07:22:59 -0800 (PST)
Received: from localhost.localdomain ([2409:40e2:1a6:f1b7:68d4:9ba9:241e:fa09])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7714a03sm29618931eec.25.2026.12.14.07.22.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:22:59 -0800 (PST)
From: Sourav Nayak <nonameblank007@gmail.com>
To: ilpo.jarvinen@linux.intel.com
Cc: linux-kernel@vger.kernel.org,
	nonameblank007@gmail.com,
	platform-driver-x86@vger.kernel.org
Subject: [PATCH v6 1/4] platform/x86: hp-wmi: fix platform profile values for Victus 15-fb0xxx (8A3D)
Date: Mon, 14 Dec 2026 20:50:47 +0530
Message-ID: <20261214152050.31388-2-nonameblank007@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214152050.31388-1-nonameblank007@gmail.com>
References: <20261212174803.19785-1-nonameblank007@gmail.com>
 <20261214152050.31388-1-nonameblank007@gmail.com>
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

Currently Victus 15-fb0xxx (8A3D) takes victus_s_thermal_params,
which causes it to register as incorrect EC layout while cold boot.

- On other hand windows Omen Gaming Hub registers EC offset as 0x95,
- which is set in driver as HP_OMEN_EC_THERMAL_PROFILE_OFFSET.
- So, address it by adding victus_s_ec_thermal_params.

- Also perfcontrol modes as performance (0x01), default (0x00), quiet
(0x03) registers.

For boards like 8A3D not sharing balanced and low-power as 0x00 in GPU
CTGP/PPAB states they can -ENVAL for boot and module loads at incorrect
state, So check for params low_power != balanced to not regress boards
with same readbacks in cold boot or module loads. e.g., 8C78 (0x00/0x01)

Fixes: dcabd63cd12c11 ("platform/x86: hp-wmi: Add Victus 15-fb0xxx support")
Signed-off-by: Sourav Nayak <nonameblank007@gmail.com>
---
 drivers/platform/x86/hp/hp-wmi.c | 32 +++++++++++++++++++++++++++++++-
 1 file changed, 31 insertions(+), 1 deletion(-)

diff --git a/drivers/platform/x86/hp/hp-wmi.c b/drivers/platform/x86/hp/hp-wmi.c
index 0069af86800e..9917bae8a8b5 100644
--- a/drivers/platform/x86/hp/hp-wmi.c
+++ b/drivers/platform/x86/hp/hp-wmi.c
@@ -125,6 +125,13 @@ static const struct thermal_profile_params victus_s_thermal_params = {
 	.ec_tp_offset	= HP_EC_OFFSET_UNKNOWN,
 };
 
+static const struct thermal_profile_params victus_s_ec_thermal_params = {
+	.performance	= HP_VICTUS_THERMAL_PROFILE_PERFORMANCE,
+	.balanced	= HP_VICTUS_THERMAL_PROFILE_DEFAULT,
+	.low_power	= HP_VICTUS_THERMAL_PROFILE_QUIET,
+	.ec_tp_offset	= HP_OMEN_EC_THERMAL_PROFILE_OFFSET,
+};
+
 static const struct thermal_profile_params omen_v1_thermal_params = {
 	.performance	= HP_OMEN_V1_THERMAL_PROFILE_PERFORMANCE,
 	.balanced	= HP_OMEN_V1_THERMAL_PROFILE_DEFAULT,
@@ -168,6 +175,11 @@ static const struct hp_wmi_board_params victus_s_board_params = {
 	.fan_profile		= &victus_s_fan_profile_params,
 };
 
+static const struct hp_wmi_board_params victus_s_ec_board_params = {
+	.thermal_profile	= &victus_s_ec_thermal_params,
+	.fan_profile		= &victus_s_fan_profile_params,
+};
+
 static const struct hp_wmi_board_params omen_v1_board_params = {
 	.thermal_profile	= &omen_v1_thermal_params,
 	.fan_profile		= &victus_s_fan_profile_params,
@@ -251,7 +263,7 @@ static const struct dmi_system_id hp_wmi_feature_boards[] __initconst = {
 	},
 	{
 		.matches = { DMI_MATCH(DMI_BOARD_NAME, "8A3D") },
-		.driver_data = (void *)&victus_s_board_params,
+		.driver_data = (void *)&victus_s_ec_board_params,
 	},
 	{
 		.matches = { DMI_MATCH(DMI_BOARD_NAME, "8A44") },
@@ -2390,6 +2402,24 @@ static int platform_profile_victus_s_get_ec(enum platform_profile_option *profil
 	if (ret)
 		return ret;
 
+	/*
+	 * Boards like 8A3D use distinct EC thermal profile values
+	 * (0x00, 0x01, 0x03) without sharing balanced and low-power
+	 * modes via GPU CTGP/PPAB states, so skip comparing them.
+	 */
+	if (params->low_power != params->balanced) {
+		if (tp == params->performance)
+			*profile = PLATFORM_PROFILE_PERFORMANCE;
+		else if (tp == params->balanced)
+			*profile = PLATFORM_PROFILE_BALANCED;
+		else if (tp == params->low_power)
+			*profile = PLATFORM_PROFILE_LOW_POWER;
+		else
+			return -EINVAL;
+
+		return 0;
+	}
+
 	/*
 	 * Boards like 8C78 have tp == 0x0 || tp == 0x1 after cold boot,
 	 * but logically it should have tp == 0x30 || tp == 0x31, as
-- 
2.56.1

