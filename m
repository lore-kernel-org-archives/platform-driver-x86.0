Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797640279;
	b=Lu9/i8r6aVcPxw7why3eE09Oz37Kvr7Ne9l+P0rxonelaiq7m1vjc6zDAjTYa5+LvEOc
	 MqOY/BpCxOHLo7RYDVEuUmfEAs4EV63PvPOVcqRDz2pyk830qWK8i6gZsJHNEu5/YOUI9
	 LDeJxE9b40XduH+IHyJNYCA3jVk+XBfxCzxYkoyDe+da0ca1oFUxOxv7oq2803rBWsIqg
	 Wl4CAxiQl1qdeLkfpc7MCY6xLm4vYRVljwkFoNApOdBFaTgSeBXOkyXz/BZ01lBS6rlQe
	 SpsphaWyQMW9Fll+A/dESsOEUVylqpJjbvxvA+jK5QdVHVGEhP5niLPIlqgQ7va4OPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797640279;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ry0Fp9wpNmGKe6gv+IdMoVPiTdVYR7DFvXEWaA55htA=;
	b=vl399xdKy/kg59LDeHAmkVp5VomAX/DiMKEveXUAEdGAmFM9YkzCBfzVfJj0ac0i9kJo
	 AQ98xvBwQeCziu0FsoEz45vNtOj3NQ5qpkwbWeO5RNYOYAWYCbzsdCj4/fAzVHAF645xl
	 5kxEaC+ak3zSOMsV7sFTEm1vvTf28mIlpCzXbjEuMPwstJSkVQ3s36SLaoSgkiFqKpE7L
	 ghnQpowqyIG99g4u1s+gpjE1/CtxPGB2B4zRkIZq6wOS0kNCAbuJdzi54gdzTY2SeqBc9
	 3mRG+8eEJibYXT90eOng+CDaa70yWdjCZoTwKlyRK+vkNhkrxtqZWdPiLA40/z/so8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z4uLogJU;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CD6B606A331
	for <platform-driver-x86@vger.kernel.org>; Sat, 19 Dec 2026 00:31:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CD6B606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z4uLogJU
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38699cf08dfso3709978eec.1
        for <platform-driver-x86@vger.kernel.org>; Fri, 18 Dec 2026 16:31:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797640279; x=1798245079; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ry0Fp9wpNmGKe6gv+IdMoVPiTdVYR7DFvXEWaA55htA=;
        b=Z4uLogJUHbcao739H/1H0npAqwFL2IEeSY3SxZuKG+DeSjiJgB8jhWHOnCShESp6+P
         dKepV75TOT/dlbnGTHmGPHag8NQe88WRuNemNbkKsgG30v2ZZOykYxbBszq7xiWt+C4+
         OkYPriRePj+Aen5dT/lVyIgd/hSp3q88W7YtIg4Lm3+UkMvgwMUkiF7lSh1+0fVYKJ4K
         g0fymGMr/IJPK09yfIDUufFiG4oSwId1Xy3dGHUoxeYdpdyO3rLz2SlcWwgIaLY11g35
         g2qxvBfncmB+grEuIO3ZStI+euF1P66by3T7PZmkNDUpXHvyrEFggb2EQ0sLi5mAbCQ7
         yfjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797640279; x=1798245079;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ry0Fp9wpNmGKe6gv+IdMoVPiTdVYR7DFvXEWaA55htA=;
        b=RI5tLXso8xwGjer8fnqOcwV2IIGwkUq9Zk3+dZNn/rgBt99vm66iVxRzpNNpq0ct30
         tQM2f/40sfljf+bxk/LmMn0YEuln2pRE2rVSHcp8045BQl0w+0PbKRhFqeVYA9GiGZit
         Gumyf5eu0aKtdgQMUEvShg/BOpwIAN4uAoek6MLxi8E7VWkBz9pEcp8Ssf7GfqcCDUeO
         s6pYsEda6hDTQITagLP7yWciNYDPkn4mJGiMk+fXnpEzJXfRipQF6JkGVr8LZXkXk05t
         rQkTpk85y/TTTc9910/82p4iS9l+0ev7AAGRgvvNiREClrncWXRqNNzQvy9j00QxNudv
         LWgw==
X-Forwarded-Encrypted: i=1; AL+hErH/Iy2ME2cq/G2QtOAa+vceejIbj2iNwoHs2JNAlgNyF//ZAKYtmm8L6pwU8uStHxze1cmPITL24ZR5aiSiLxulvo8G@vger.kernel.org
X-Gm-Message-State: AB4q+uE0P8PjvpB/7Ez1TTKfad8rOC0JZ0pgc30ku3w4oJxf7D4NP7Hd
	BjuqbvP91NMJ19+b+ERWOCWWEDYhPSM2SwksucaWaeLgHR30aU5pptia
X-Gm-Gg: AZFdTZevc6cLMv8rdZ9SBNP9tkcwv2pxWc1ih6oNCiSPD01u7pEheXR/YxKWLPb9tR+
	5JLsXlV2nw57xsJzpX063yIuxZnle4gzeNu5Sn9k4jTrfvDNCtrCPQECsKmotjbD4m/2rEFtV6v
	fCAtVlV2h+zl/139EMBzA4ZIKMWccP/LMHE2v6IZwYlVXWxMpNgmUwNhOOUxLXpHbo4lTPH8FQP
	Hozj8DvuHoPSSF1GUy4oZ4WiA/ZsLP4Y/34NgZEKG642Pi7h+kbQvs04H0oz+XflWAgWk20kUt4
	J5rHFbuitmu/x2bPRaYZVlBj9mLipQEFdjI/HQ/mZhmVneQuyvzczkgWPZiJwUfBAKudKwLK8YZ
	waS0kqt85LEYe9cef565Yiq/2OkaHDM0rFSwD0EXBcjSzcdZ7HvTxH0YFXbZcFcewI01BsVGYTg
	FfYwUjOuH11sTFa6m7CpOFJPd1LhUnr5wMA0X8wUqMAT5/X6u32AUhDv7NO6KuV5SBJoeZQWRsX
	n9dhluihkRRl/+0Lg88Qg28saSfpHaXo4Gjfv7uTdx/WVElJwdtv1jciwOJGn7S/1/J68hSzr2j
	93w7JLCuHJFeTP5+4zvj4YN7LygjmzvtfG2P7MgFxIfMORxyGR8vjMFR0eU4ReqJC+zXc54G0P4
	=
X-Received: by 2002:a05:7300:3b08:b0:386:b26b:d67a with SMTP id 5a478bee46e88-38a9a10cf42mr296366eec.12.1797640278406;
        Fri, 18 Dec 2026 16:31:18 -0800 (PST)
Received: from localhost.localdomain ([2409:40e2:100c:59c0:6ebb:87f6:2351:42c9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a366873sm493529eec.18.2026.12.18.16.31.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 16:31:18 -0800 (PST)
From: Sourav Nayak <nonameblank007@gmail.com>
To: ilpo.jarvinen@linux.intel.com
Cc: linux-kernel@vger.kernel.org,
	nonameblank007@gmail.com,
	platform-driver-x86@vger.kernel.org
Subject: [PATCH v3 1/2] platform/x86: hp-wmi: introduce board specific quirk params
Date: Sat, 19 Dec 2026 05:59:03 +0530
Message-ID: <20261219002904.13466-2-nonameblank007@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219002904.13466-1-nonameblank007@gmail.com>
References: <20261217211602.24441-1-nonameblank007@gmail.com>
 <20261219002904.13466-1-nonameblank007@gmail.com>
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

Currently, board firmware flags are stored directly on issue
based hp_wmi_*{} structs. While this approach is fine adding
more flags overtime makes it messier.

So, move flags into a dedicated hp_wmi_board_quirk_params referenced
via hp_wmi_board_params.quirks, drop the redundant
victus_s_ec_fan_profile_params variant, and access the flags
through hp_wmi_board_quirks_*() helpers.

No functional changes intended.

Signed-off-by: Sourav Nayak <nonameblank007@gmail.com>
---
 drivers/platform/x86/hp/hp-wmi.c | 70 +++++++++++++++++++++-----------
 1 file changed, 46 insertions(+), 24 deletions(-)

diff --git a/drivers/platform/x86/hp/hp-wmi.c b/drivers/platform/x86/hp/hp-wmi.c
index 7f203d761c80..5fc6820c3cab 100644
--- a/drivers/platform/x86/hp/hp-wmi.c
+++ b/drivers/platform/x86/hp/hp-wmi.c
@@ -121,7 +121,6 @@ struct thermal_profile_params {
 	u8 balanced;
 	u8 low_power;
 	u8 ec_tp_offset;
-	bool restore_on_resume;
 };
 
 static const struct thermal_profile_params victus_s_thermal_params = {
@@ -136,7 +135,6 @@ static const struct thermal_profile_params victus_s_ec_thermal_params = {
 	.balanced	= HP_VICTUS_THERMAL_PROFILE_DEFAULT,
 	.low_power	= HP_VICTUS_THERMAL_PROFILE_QUIET,
 	.ec_tp_offset	= HP_OMEN_EC_THERMAL_PROFILE_OFFSET,
-	.restore_on_resume = true,
 };
 
 static const struct thermal_profile_params omen_v1_thermal_params = {
@@ -162,19 +160,24 @@ static const struct thermal_profile_params omen_v1_no_ec_thermal_params = {
 
 struct hp_wmi_fan_profile_params {
 	int (*get_fan_speed)(int fan);
-	bool fan_speed_auto_reapply;
 	bool fan_table;
 };
 
-struct hp_wmi_board_params {
-	const struct thermal_profile_params *thermal_profile;
-	const struct hp_wmi_fan_profile_params *fan_profile;
+struct hp_wmi_board_quirk_params {
+	bool fan_speed_auto_reapply;
 	/*
 	 * Set when SET_POWER_LIMITS applies HP_POWER_LIMIT_DEFAULT as a literal
 	 * 0 W CPU limit instead of restoring the defaults, so the power limits
 	 * must not be refreshed on power source changes.
 	 */
 	bool no_power_limit_reset;
+	bool restore_on_resume;
+};
+
+struct hp_wmi_board_params {
+	const struct thermal_profile_params *thermal_profile;
+	const struct hp_wmi_fan_profile_params *fan_profile;
+	const struct hp_wmi_board_quirk_params *quirks;
 };
 
 static int hp_wmi_get_fan_speed_victus_s(int fan);
@@ -184,10 +187,13 @@ static const struct hp_wmi_fan_profile_params victus_s_fan_profile_params = {
 	.fan_table	= true,
 };
 
-static const struct hp_wmi_fan_profile_params victus_s_ec_fan_profile_params = {
-	.get_fan_speed	= hp_wmi_get_fan_speed_victus_s,
-	.fan_speed_auto_reapply = true,
-	.fan_table	= true,
+static const struct hp_wmi_board_quirk_params victus_s_ec_board_quirks = {
+	.fan_speed_auto_reapply	= true,
+	.restore_on_resume	= true,
+};
+
+static const struct hp_wmi_board_quirk_params omen_v1_legacy_no_pl_reset_quirks = {
+	.no_power_limit_reset	= true,
 };
 
 static const struct hp_wmi_board_params victus_s_board_params = {
@@ -197,7 +203,8 @@ static const struct hp_wmi_board_params victus_s_board_params = {
 
 static const struct hp_wmi_board_params victus_s_ec_board_params = {
 	.thermal_profile	= &victus_s_ec_thermal_params,
-	.fan_profile		= &victus_s_ec_fan_profile_params,
+	.fan_profile		= &victus_s_fan_profile_params,
+	.quirks				= &victus_s_ec_board_quirks,
 };
 
 static const struct hp_wmi_board_params omen_v1_board_params = {
@@ -213,7 +220,7 @@ static const struct hp_wmi_board_params omen_v1_legacy_board_params = {
 static const struct hp_wmi_board_params omen_v1_legacy_no_pl_reset_board_params = {
 	.thermal_profile	= &omen_v1_legacy_thermal_params,
 	.fan_profile		= &victus_s_fan_profile_params,
-	.no_power_limit_reset	= true,
+	.quirks				= &omen_v1_legacy_no_pl_reset_quirks,
 };
 
 static const struct hp_wmi_board_params omen_v1_no_ec_board_params = {
@@ -231,9 +238,31 @@ static const struct thermal_profile_params *hp_wmi_thermal_profile(void)
 	return active_board_params->thermal_profile;
 }
 
-static bool hp_wmi_thermal_profile_restore_on_resume(void)
+static const struct hp_wmi_board_quirk_params *hp_wmi_board_quirks(void)
+{
+	if (!active_board_params)
+		return NULL;
+
+	return active_board_params->quirks;
+}
+
+static bool hp_wmi_board_quirks_fan_speed_auto_reapply(void)
+{
+	const struct hp_wmi_board_quirk_params *params = hp_wmi_board_quirks();
+
+	return params && params->fan_speed_auto_reapply;
+}
+
+static bool hp_wmi_board_quirks_no_power_limit_reset(void)
 {
-	const struct thermal_profile_params *params = hp_wmi_thermal_profile();
+	const struct hp_wmi_board_quirk_params *params = hp_wmi_board_quirks();
+
+	return params && params->no_power_limit_reset;
+}
+
+static bool hp_wmi_board_quirks_restore_on_resume(void)
+{
+	const struct hp_wmi_board_quirk_params *params = hp_wmi_board_quirks();
 
 	return params && params->restore_on_resume;
 }
@@ -2351,13 +2380,6 @@ static bool hp_wmi_fan_control_supported(void)
 	return params && params->get_fan_speed;
 }
 
-static bool hp_wmi_fan_speed_auto_reapply(void)
-{
-	const struct hp_wmi_fan_profile_params *params = hp_wmi_fan_profile();
-
-	return params && params->fan_speed_auto_reapply;
-}
-
 static bool hp_wmi_fan_table_supported(void)
 {
 	const struct hp_wmi_fan_profile_params *params = hp_wmi_fan_profile();
@@ -2724,7 +2746,7 @@ static int victus_s_powersource_event(struct notifier_block *nb,
 	 */
 
 	if (actual_profile == PLATFORM_PROFILE_PERFORMANCE &&
-	    !active_board_params->no_power_limit_reset) {
+	    !hp_wmi_board_quirks_no_power_limit_reset()) {
 		pr_debug("Triggering CPU PL1/PL2 actualization\n");
 		err = victus_s_set_cpu_pl1_pl2(HP_POWER_LIMIT_DEFAULT,
 					       HP_POWER_LIMIT_DEFAULT);
@@ -2983,7 +3005,7 @@ static int hp_wmi_resume_handler(struct device *device)
 				  hp_wmi_get_hw_state(HPWMI_WWAN));
 
 	if (!IS_ERR_OR_NULL(platform_profile_device) &&
-	    hp_wmi_thermal_profile_restore_on_resume()) {
+	    hp_wmi_board_quirks_restore_on_resume()) {
 		int err;
 
 		guard(mutex)(&active_platform_profile_lock);
@@ -3049,7 +3071,7 @@ static int hp_wmi_apply_fan_settings(struct hp_wmi_hwmon_priv *priv)
 		 * the active platform profile, so the EC firmware
 		 * thermal curves regain control.
 		 */
-		if (hp_wmi_fan_speed_auto_reapply()) {
+		if (hp_wmi_board_quirks_fan_speed_auto_reapply()) {
 			ret = hp_wmi_fan_speed_max_set(0);
 			if (ret < 0)
 				return ret;
-- 
2.56.1

