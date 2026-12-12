Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797097766;
	b=lzrQBy8eeG2I6s38jKv1GXxLQYoMjJKEiy4MgEuDPf2Vl7BayB2M9Rra+zPipRgYZnxi
	 3dEm8UzpafyrgxlSobGgz8/WLTCWm6dDHvnixlcSyzwwJ7ICe/bZrXVA5pRU24UjMjCTa
	 frB8K//gOvWPp4aYYOEkyKf4/HlmQcnClLlM8QhCdLka0MovT3GTi0MLBGj62QZiqQxNO
	 4Qj7fZYXjUlmy2R18TBO1hUV1WYhEaeVMTl29kLvyNUQPxE77vHLX8sSub8zcBSEpXgTN
	 XsCNeya8BoQEeBOdPg5Y3b8ePn2UViDTlJQNkkqTLUaRpU+gBKgYtsVP1ptUIE5HKew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797097766;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YhAzA8wgAJ7V5FfhnVtTgFqBYGi9ZoGKO4zFuadZAxM=;
	b=J5MHQHehbINHYSt6wPNixouDX01yAhWjOztFju+bm6sN1AlydQXjJ5dRQgQRMlTvQm/B
	 i5vUXsDBKKfcEoyZr4Mttyie+DLzGMaxVmJIQUOfhCmFWkSy/+r7rpbaETygbJ6Y1Jqp7
	 23NASLyC83updHSrXuMjJN89SvOkSdfHl/RMBfMqxr2WRqNn/jQMV6kK1aY/j9Qrx/+Ef
	 8MjdFJb+5XLTosoCxq3LyjKBbdg8sIUR5RLS8/sKTqIp0D2Uojay8rDbTzcbi5UKu/5c5
	 rMBZyt9pGQ1DzMOXN681pJ/12ahVE2qNaXw2U4oeZKllzS7xWsxY2XIIPphWU2cSZDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ba2rulwr;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 741C0606A339
	for <platform-driver-x86@vger.kernel.org>; Sat, 12 Dec 2026 17:49:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 741C0606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ba2rulwr
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-3874cf7625cso2091471eec.0
        for <platform-driver-x86@vger.kernel.org>; Sat, 12 Dec 2026 09:49:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797097766; x=1797702566; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YhAzA8wgAJ7V5FfhnVtTgFqBYGi9ZoGKO4zFuadZAxM=;
        b=Ba2rulwrry1Yr+t3CghY69ag5aP+DtJ5YhWwwFyJwxsVLvXdlpkYB900UG7b+CUQnm
         ddocKVr2ReLLoDOEZmLBQ3Zne6GKUGOPbTgK2FPZwT6GqjXwavonrsgsR3rIpp1hdLzR
         t52rTgu7BbF+C4fz4dphMNVr2LlZN9J4zgkRfdmtVVPI2lcvZGdUAd/D7LS3ZGiYRCfl
         IJUmfSuuEHR4k9MgIz/G9IkYBW3vLwefql0BgJ0AAhjYjWvbKEVehPLbTc1ZU6LDFrp2
         2zctYIkixsh2j1kb+al2M5usXzJstfibeEbRt3cl94NAeoA81gm5GjYjJQw0TRZWNtVa
         LyMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797097766; x=1797702566;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YhAzA8wgAJ7V5FfhnVtTgFqBYGi9ZoGKO4zFuadZAxM=;
        b=OaPX/qabSCnJo30i5jL3z6A92bI8bC/EvMWnx4ogmIA8EgzXPI0YLQZ1atIXglmHJE
         lZqOiI5+wmOrqqt9inVHZbauu0HgiWOI9g9nsyFvutQoAv9Vz418BtmLD1icNbyJkv28
         xJjcMh9CUKpZxJiFnzE/wcZOOn5zwk12yvhgV4ckgIiusvYa97rM0R36qXPDTTJitwAI
         B2OCWnIh9bixDwklLVqeZulo/2D/keGRBPJSGjWECZx3vp0jmcO8PVSNOjpLtQbnfIWY
         Na5pB3cP8n5317NQ5/aB3hStCzc+So2pOLdgCBvqPuHZXiQ50gnMFETrwDlBsLpLn9AX
         hImw==
X-Forwarded-Encrypted: i=1; AL+hErG0w8+9Mf78MvJgW8/BLccEvpczY11IkQU2tjmaGOKBBitRvY8vkQPlAlAtHh6Suyg1RfSp7/uy+vM4wA6by+viNqnP@vger.kernel.org
X-Gm-Message-State: AB4q+uH+7dLJBm4EjiTa8q0GHWuOEcLGcWuFG5JLhj6daLNeAYYcPkZg
	mSuWEdV6D7k9AWLIFF+5sJshuh1DDylQHReaWd/pTwpUqVN9k1OWBHi1
X-Gm-Gg: AZFdTZdgSrP9ZOsJ68FfQ3c99XyHu5DfkKzNs1qyl++R2qQyAI1Q0OU/1YPMdjzPBSI
	GtwuyZTs/Ho+9Fksd2dnc64NwV8bafpeO9PcayLAIKR4OtslO1DVtnRiwWt5z8BGLtK6f4R5FUm
	dT/yATSI8WxS2eME/aOgU+ipqluP1y5hUv/NWkRqL+1zE3gVuEWvYdKwOcPp18IdeeJVKZ6ATvQ
	CljnTQzE6QxXBSyNbXR5Cju+lRsSwlBXzXYrMavVTvP8Rz+Zsc5NaihTHmM2vHqurHQra+VDVvD
	Yul0Kd4m6at1DZCh1kBz19+R5F9gcuwl97pkU4ckAGfMvrJMVCbE/IjgKZGLe156+DRyCJEh7Pz
	CI5ouxr3b10o+0THD7Ik49jF4EFjD8KdX7ny7G8okzy0Vu6PvebqogXRVTnNJrvrSJEoLe9h+Oz
	lGjqs3IGA2iIkFPbq1J8G7Dt7zEgM2va4FzXtGhPvjF2Pa0TjFL1hZTdkTWDiWaNk/HJ9YcEOIk
	d7loVbKPs2DjA9HjtGV3UDxq/zs7jx2Lca203VHb4UE6UrhzFCR2l1LtrSufPvQ7yPMH7dlDg7t
	OrpFEwckrI00MC3ovn+aEWIvRrpiwmPiR6HIoFQ3f3OJXKxEJw/s
X-Received: by 2002:a05:7300:72cf:b0:385:fa10:ee3d with SMTP id 5a478bee46e88-389fc9450eamr1504168eec.19.1797097765545;
        Sat, 12 Dec 2026 09:49:25 -0800 (PST)
Received: from localhost.localdomain ([2409:40e2:1a0:f106:d368:4364:49b5:6015])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f770a967sm10400264eec.26.2026.12.12.09.49.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 09:49:25 -0800 (PST)
From: Sourav Nayak <nonameblank007@gmail.com>
To: ilpo.jarvinen@linux.intel.com
Cc: linux-kernel@vger.kernel.org,
	nonameblank007@gmail.com,
	platform-driver-x86@vger.kernel.org
Subject: [PATCH v5 2/4] platform/x86: hp-wmi: fix fan freeze during load for Victus 15-fb0xxx (8A3D)
Date: Sat, 12 Dec 2026 23:18:01 +0530
Message-ID: <20261212174803.19785-3-nonameblank007@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212174803.19785-1-nonameblank007@gmail.com>
References: <20261123152917.14260-3-nonameblank007@gmail.com>
 <20261212174803.19785-1-nonameblank007@gmail.com>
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
index 4586129a898a..117ed0d33250 100644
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

