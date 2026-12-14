Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261784;
	b=4YDk7M66jpuo5Qv9mqIQa32P80mQU/hkuUpIw3bUMK+WQotVGClG+NYBxA9ap5PUALQK
	 vTI8leHz4etnU73x1qImCYC76q8JjiFhALTJAb8osdpiwshcpQG/cTWGBaosPrYwOxUi7
	 BmWcfhQfy2EeczDoXzOn+y0IK1U1Ln11zJ1VX0V14rtVLvO5sD9tNoNmYWdx9TdVDVQcr
	 /W+Rs3O2Xz7rVtOZNW0ZOzbTALQVQGEGGN7L92KqwgXmAOAJ4rZsUywzjJZOeZEYlVRaf
	 /Fn7wJMfGBvH0hBMYekoqybHSEq0lJEYcvvkODItDY8xuoVVfd7OdZYQe2YxBjM3RSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261784;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=K2jblJOdEAMmXsxZ6pWyWicCruj4B4TYYfC+a+vdhdM=;
	b=Mvgxr3A5WcpAQ46YgeTjlzqifF5TTMuUwSRQCswXLqZjqAjPTo/Hc8Ug0Tllh1x/FTBv
	 MiOJC3qhNIri6hynB6sNoS/hc4eV4N3l6IvgFWCHWr0tjWkgt+jyIeNMWJVVTWj5L5voW
	 ddp2JtzahR/seASBqxlobofmWAHZeZs7oBDoOpGl1ZTJ/fj7gF6nUNKhfWzHPkbv972S0
	 rV5OLvEv+Lb40RwZScSotrCJzQC5tVo6dSIY537+0Rtv0lNTFJ/fWnrHkfSk8xwFdJzLU
	 iSpxkaFjip7AjbU6e0pJ0lRrv6VjY95kkQBTyOu6WqTyG2PPDNZS61XTBsntB9CzU8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E29BUZbO;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CBC7606A327
	for <platform-driver-x86@vger.kernel.org>; Mon, 14 Dec 2026 15:23:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CBC7606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E29BUZbO
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38699cf08dfso5304872eec.1
        for <platform-driver-x86@vger.kernel.org>; Mon, 14 Dec 2026 07:23:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797261784; x=1797866584; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K2jblJOdEAMmXsxZ6pWyWicCruj4B4TYYfC+a+vdhdM=;
        b=E29BUZbO3qFri/XhgiNZYNiiQ3LF4zjADmiqqJR+CANkf3W+VDj8rFl+B5NJfmQrWS
         ByNkB8Dk/jfSYert63MEDFt6vNkv+pD82kN9/geI30q3rVFFBPZJ6nhIekZsWxloQMAd
         uWhtibp+IdClX1ibVQXD1SHEuG1utcYe0eXnGTbq/SFgRQ+qBaP3FWy/0vC1dxdUzIa0
         Gp/Iqa+WCfHI61zQuI6gxI/nh98fSBwjtFJp2nW9P+7uWMFAau/kBUujKxCeLAsskQzg
         wxA56D5sClR7ZE77QFt/POAx3A/+2J4Y/4CAAW+XIZnFfENdQcheFCIbPUBnMi51dj48
         2IVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797261784; x=1797866584;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=K2jblJOdEAMmXsxZ6pWyWicCruj4B4TYYfC+a+vdhdM=;
        b=YRhs4kMnfGI03e0qeZxRK5RhzXyTbMkUx2V6HjPVtgLSdDJKy57899gRjyPrPXKC4K
         UmAmtM8W6cO7kb2iJ8RY10lITdoSJQkgoTxeFc/lQT9DR9ftDhKNG10JQw2ySxulKbJs
         R4/jVd+7T0fygfmEDsyA5nnGbrTDyHlM0bhpXsNTnrMMxSY9DfOf+H2xM3n2uKY/f2Y2
         f8iIe1jea5I6zktLLYR2/x3v8uXX4sIRvM3NtmUALWUiCGZopMvLWOm1NRluKkJdR+YB
         MBML9omy4LQj35/K+i+AhyTgfWOx2nRGLWFJSUzJqzFXR67nqaL3JnQ2XRPJ4YggVFTE
         +4rw==
X-Forwarded-Encrypted: i=1; AL+hErEusGthAKwStBitcNpby4kf77nGpBIbcSc+EgJe+47mybjtncWg/20DSHsF9sKiO86O23sjhgdYxtaeiSNwzJ65MrUz@vger.kernel.org
X-Gm-Message-State: AB4q+uFoLv1q0wcejM80EE43KyBaMiYkYQ6gr5cU5hZHC+NDNrtQHDvU
	zpdUGzflGjB7bZRvaQoM1OhXxQqONZ6C5Crq2dLgdTuUTw0eM/Co8+WL
X-Gm-Gg: AZFdTZcTHGU0+k6fzGnuPTWI1/q6i8rUq5zZcMneF9TF5VEGjy1ROk8gQTWjPEIQm0a
	VHMDZ7e+YmN/DljptjtiRMcsjMmBGqVNmxLwsgVRD7a4aYoR3WuuiHUcogWHS5f7gfUR8uKNYuH
	yQbDGeYffg+O4eTyPt6CTdvbWrBQ0s0SSyrxN/Odhx9BNDvQN4Zp3dO/9y6j5YQNBF7UryYqMyY
	sQD9fhW3jCakkn0Qx5cGVcPFp2c0G1hbZQ1Nm3s71BH9ntyq70sxgUUa0TbAVU+11dn9997zLou
	pTEh0EKfU1DmRsQEYeQt161Z6qOO6Zj+cW+g6f3sQDrTIxYxMZByQ3IOIJDh/wligXx0D3omkhd
	4dXvhdpCJeujuoNOT69jbtApTCDN0wtsA7iVrIq9JCv73KwEj9YdIbKuJEor5btBG2JL+0/A2kC
	ol2FjGPe+wI7PSFqzXGfRCfGl808vvLe50HXps6NUU3GjQ9QL4rQ2L7HKCVbRNWynoWSHIC2LcY
	78NxXQMHa8dzlJjUg1kM1If2ey9/dVcMiVa3hcK/eOiFMzdLGrHretMdNPXEhaBnn/Uk/Z1K33c
	5TF18q9Eqamss2KKHkodalMnCeLHBKyIL3R36jPwNqm4OCWhQLeP
X-Received: by 2002:a05:7300:30cb:b0:386:c6dd:261e with SMTP id 5a478bee46e88-389fc93a7demr7590153eec.19.1797261783315;
        Mon, 14 Dec 2026 07:23:03 -0800 (PST)
Received: from localhost.localdomain ([2409:40e2:1a6:f1b7:68d4:9ba9:241e:fa09])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7714a03sm29618931eec.25.2026.12.14.07.23.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:23:02 -0800 (PST)
From: Sourav Nayak <nonameblank007@gmail.com>
To: ilpo.jarvinen@linux.intel.com
Cc: linux-kernel@vger.kernel.org,
	nonameblank007@gmail.com,
	platform-driver-x86@vger.kernel.org
Subject: [PATCH v6 2/4] platform/x86: hp-wmi: fix fan freeze during load for Victus 15-fb0xxx (8A3D)
Date: Mon, 14 Dec 2026 20:50:48 +0530
Message-ID: <20261214152050.31388-3-nonameblank007@gmail.com>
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

On Victus 15-fb0xxx (8A3D) model, Calling hp_wmi_fan_speed_max_reset()
causes fans to freeze during loads at 0RPM in auto mode,

So, fix this regression by a flag to struct hp_wmi_fan_profile_params
and enable it for 8A3D in victus_s_ec_fan_profile_params.

When fan_speed_auto_reapply() is called, It disables maximum fan speed
via hp_wmi_fan_speed_max_set(0), and passes to active platform profile
to reactive curves via platform_profile_victus_s_set_ec().

Also, active_platform_profile_lock prevents concurrent profile chanage
to be overwritten via hp_wmi_apply_fan_settings() with stale value.

Test data:

auto/max:
hp-isa-0000
Adapter: ISA adapter
fan1: 5400 RPM
fan2: 5200 RPM

mannual[255]:
hp-isa-0000
Adapter: ISA adapter
fan1: 5800 RPM
fan2: 5800 RPM

Signed-off-by: Sourav Nayak <nonameblank007@gmail.com>
---
 drivers/platform/x86/hp/hp-wmi.c | 31 +++++++++++++++++++++++++++++--
 1 file changed, 29 insertions(+), 2 deletions(-)

diff --git a/drivers/platform/x86/hp/hp-wmi.c b/drivers/platform/x86/hp/hp-wmi.c
index 9917bae8a8b5..84d9f76139d8 100644
--- a/drivers/platform/x86/hp/hp-wmi.c
+++ b/drivers/platform/x86/hp/hp-wmi.c
@@ -155,6 +155,7 @@ static const struct thermal_profile_params omen_v1_no_ec_thermal_params = {
 
 struct hp_wmi_fan_profile_params {
 	int (*get_fan_speed)(int fan);
+	bool fan_speed_auto_reapply;
 	bool fan_table;
 };
 
@@ -170,6 +171,12 @@ static const struct hp_wmi_fan_profile_params victus_s_fan_profile_params = {
 	.fan_table	= true,
 };
 
+static const struct hp_wmi_fan_profile_params victus_s_ec_fan_profile_params = {
+	.get_fan_speed	= hp_wmi_get_fan_speed_victus_s,
+	.fan_speed_auto_reapply = true,
+	.fan_table	= true,
+};
+
 static const struct hp_wmi_board_params victus_s_board_params = {
 	.thermal_profile	= &victus_s_thermal_params,
 	.fan_profile		= &victus_s_fan_profile_params,
@@ -177,7 +184,7 @@ static const struct hp_wmi_board_params victus_s_board_params = {
 
 static const struct hp_wmi_board_params victus_s_ec_board_params = {
 	.thermal_profile	= &victus_s_ec_thermal_params,
-	.fan_profile		= &victus_s_fan_profile_params,
+	.fan_profile		= &victus_s_ec_fan_profile_params,
 };
 
 static const struct hp_wmi_board_params omen_v1_board_params = {
@@ -2286,6 +2293,13 @@ static bool hp_wmi_fan_control_supported(void)
 	return params && params->get_fan_speed;
 }
 
+static bool hp_wmi_fan_speed_auto_reapply(void)
+{
+	const struct hp_wmi_fan_profile_params *params = hp_wmi_fan_profile();
+
+	return params && params->fan_speed_auto_reapply;
+}
+
 static bool hp_wmi_fan_table_supported(void)
 {
 	const struct hp_wmi_fan_profile_params *params = hp_wmi_fan_profile();
@@ -2959,7 +2973,20 @@ static int hp_wmi_apply_fan_settings(struct hp_wmi_hwmon_priv *priv)
 				 secs_to_jiffies(KEEP_ALIVE_DELAY_SECS));
 		return 0;
 	case PWM_MODE_AUTO:
-		if (hp_wmi_fan_control_supported()) {
+		/*
+		 * Victus models like 8A3D, calling
+		 * hp_wmi_fan_speed_max_reset() freezes fans at 0 RPM
+		 * under load. Instead, disable max fans and re-apply
+		 * the active platform profile, so the EC firmware
+		 * thermal curves regain control.
+		 */
+		if (hp_wmi_fan_speed_auto_reapply()) {
+			ret = hp_wmi_fan_speed_max_set(0);
+			if (ret < 0)
+				return ret;
+			guard(mutex)(&active_platform_profile_lock);
+			ret = platform_profile_victus_s_set_ec(active_platform_profile);
+		} else if (hp_wmi_fan_control_supported()) {
 			ret = hp_wmi_get_fan_count_userdefine_trigger();
 			if (ret < 0)
 				return ret;
-- 
2.56.1

