Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797542204;
	b=hGiF+7NoZKjd2QdI3Iar0ebiLlhjCJomyXO/KfdKN4yrpEd59UV30xXDWXuY3jrp5tHP
	 H9/Q6OESlYAU8vcspTXtj79k7NJ8wh/aQN5Qmz4VbHLXCkO8txLWVCSd4S9+ocOoc07Kh
	 bvznmxMF7r9th1xvftn4eL0TWZ0wwLT+TclbE+zsfvkf4gP6chROL2f4ZRucMNoXEdWSA
	 aYBC8jZ1aqcFZpNLoFIJYDv321/rQ4vxWXRYYDa5Pg+1z1YvnudUCmPN36/Li2FVU7Dgw
	 xwMVYc98LFnt4JYw+PWUemuHRdSJWkBZww8znmy3IwNUXbX2o2QnKX28fzBQ2xRLlYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797542204;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ry0Fp9wpNmGKe6gv+IdMoVPiTdVYR7DFvXEWaA55htA=;
	b=dqBEaPjy9ft4dVQOV5T1uRMAyRsUf/XITWSdMoEe9XObK5YZKHXLYA8NYWQUfmv3NfhY
	 YitjpLgsZ+2ynYf8BF0y/RAJ0BK8FyWOrDfj5xKXhWAR51wgD1kvkNDrHI+PeS7DzY0Fy
	 WLBCSSMolnkj41NQvlcORmcBHZk6MtyyYHgeLJ4vx1B4ytEKu5ls36iytUg3UPkTn+76B
	 APFaX3yRv1UBoY7Y9WNXA+NiSz8hyjyouHhvEmSEy/ozMi/EuL/hP0VRAQGvS4oUuNNej
	 +kZe220P4eqpwZfmNOgj6d2/pOTIB5z9hCt+EZoUeME/nCcgghC/iSNrL7kWvi2DkSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QY8EYJoH;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71470606A68E
	for <platform-driver-x86@vger.kernel.org>; Thu, 17 Dec 2026 21:16:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71470606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QY8EYJoH
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b59eb092f9so857910a91.1
        for <platform-driver-x86@vger.kernel.org>; Thu, 17 Dec 2026 13:16:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797542204; x=1798147004; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ry0Fp9wpNmGKe6gv+IdMoVPiTdVYR7DFvXEWaA55htA=;
        b=QY8EYJoHn7ud9PmJHtLvhNfSKJaDabsghDfn892R6s/JIDYAYDk5FNmTTNqG3PgSqj
         osaloqwpKE2dU4XF8lKPLzozVG8/plIe8hH9CTcs5fWEfOHoI2B3/qOBGYKoIjRHpJ92
         iL37ps4FfjDElqE8CJaL3qMIegg08Io3VhgdDDorJ/zlM1/Dcm7cyn7gOBbhMsSd7SwO
         J78mXByiiGNwelGCZqwE+lc1+E1VghPn3t0m1K/DJOPAEJsU3UfMKMyc91XJ1NwBYAHD
         8jdbxVFR+nYs/nhD1Pqoh99lliI+J/uU0O0vI3LN+CFtdCXQpq4wNDYVAdVuaan6hgIz
         7fiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797542204; x=1798147004;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ry0Fp9wpNmGKe6gv+IdMoVPiTdVYR7DFvXEWaA55htA=;
        b=y0ZwpqvdPlvaz2tbceRgPcSS0ifZ0wl1Yo1EhMmip2A+PR2o6p6EnHHD83qCM6YfGg
         yhZWjB/DkEWqFJP6mH3rnCkRwxDe166JlrjEn9gyqPtci13rIbFOntj1xviIuva0s9cm
         fxa+zqil3ypB9945NH2Rr99QS36+zYlJqv10BG1GjL5/bpXyZJZUwnrinshYxLE22imc
         4nEZ3zQfwTa5ihK/EVwxf7uBHosndcgbH5KDqGPtmEb7Kw54CbijKv4pyZsmBr/sltzG
         ht7aTyuuHnVTTsaWgT57q7itz5gqg8zlMUR73GDIysLnZi2ULDHkPjrgojNntTDr5+8M
         W0vw==
X-Forwarded-Encrypted: i=1; AL+hErHP0DaB7jQ2Gp7uPIPqUbmWUFCYsEjfsSYYqc3eUrvCfJhLE4MQsrp/PkGuxDlMEhDk6jtHqimng2nn89W1qLNCe9NP@vger.kernel.org
X-Gm-Message-State: AB4q+uFJOg6HE2MNCDBtb4wfY08xCr8IrqmMCjdzJY1624FxQ7hIso31
	YeNLUiVEwz3fgg7D6Gwvfn3f4OpPwDbOZxhP1/m23VXs8rcio5QMAllb/gg4Iw==
X-Gm-Gg: AZFdTZe4wECv53An8PelD9oeQWIO2tYTBY8HsFP7mDmFTfh5AFq9+++UhlVZYyhJ0TR
	jXw6n2nlCdwz5kxbc0T0jO4yoUYrMrKEMwvecp6wxl5k9DKAVel/HX+Iib0ihCkJKxT0ptNpZrH
	G/uLrKJeR4OdpOuF3zSw7QnH4OJZlomW79r+ShnTeZK4z1DkFtVxnzk2LlR0cCrgZz27J7hqlvg
	7q6H299slUo1ANlYGunZAGUpRdAo9yRnWv2KHWGACdDRzThID43fZZwEsBDpNLjWZIbz/UWqTfD
	u2Fo9pdFlInr9LDJvu/xw8TUmd0VM3DxjhORACxancgTcET3Z+EnalOuDGwEw6fDs5RA2pCsP/N
	V+fGQUnTFEHhty+A40dAvwh9hyJtxVcwyqpH1WUq4EqK7zVEnLETKhEXjOQNFMJzEKKG0jSsh4t
	53GPtgGf70nIt6dm2A9oEQYtR9AJlmEtqSRDMTDr8J3XTkIg1Pf1MFiGTOr/eHKAhKyJmNfl0ad
	mHfhErPYNBC0yuiD4diA5i1UTXKXrF6Jt7KEOH3+pU3Wjrq41a13LT+OL8pdJ4DyM+Fcp2ydLQL
	KEC4+lmTliLQlYgKE6jDCYnIlzqdgXAqDqIanKFapQB3TjiDrtllefk4TFYv0V5nrtRTOQB/
X-Received: by 2002:a17:90b:3ec6:b0:3a0:d7f2:5a58 with SMTP id 98e67ed59e1d1-3b96fac3cb8mr1646339a91.3.1797542203600;
        Thu, 17 Dec 2026 13:16:43 -0800 (PST)
Received: from localhost.localdomain ([2409:40e2:13:cd9a:4afa:989b:9f70:8364])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b95c7c6955sm8729601a91.6.2026.12.17.13.16.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 13:16:43 -0800 (PST)
From: Sourav Nayak <nonameblank007@gmail.com>
To: ilpo.jarvinen@linux.intel.com
Cc: linux-kernel@vger.kernel.org,
	nonameblank007@gmail.com,
	platform-driver-x86@vger.kernel.org
Subject: [PATCH v2 1/2] platform/x86: hp-wmi: introduce board specific quirk params
Date: Fri, 18 Dec 2026 02:46:01 +0530
Message-ID: <20261217211602.24441-2-nonameblank007@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217211602.24441-1-nonameblank007@gmail.com>
References: <20261025073406.10085-1-nonameblank007@gmail.com>
 <20261217211602.24441-1-nonameblank007@gmail.com>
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

