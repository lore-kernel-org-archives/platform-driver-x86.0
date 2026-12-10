Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796880042;
	b=EmoLks+JZWqJcLt0V32CCGWdbCSSTUCq3RPErPhwL48gSm8w3aWHRu6CuAp4HADIgEI/
	 lk5OD42TLcaJdy+TDuRFkpe5HkPFwQUCdKCimTHfZnDfI+PTwuiJWBgME7XqTr9NrJREr
	 mdGml08s9skwID1Hw+uwJMfwUuyCJ8Uy3TzrEaVEC4H6yd837JRXrtvAYXXhfnkD9pPt/
	 eX5uCh1RVw5qwuJqg336XOqpSnFRLB8G0NrfbSjp2ePUgOhg/O6F4aE3Oyg4OLbHG5Pbt
	 FnEW6O0iKqGUBUbbUc1jJD/Jx4CqpDgHLihATK/emR6NCLPYSnhWOG73kd6gq0m8K3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796880042;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TRrqikKMVFQn8SC6fck3WP3MQne+FuFPoC5OAxntNPU=;
	b=KVZ2WSGeO1R9xdJtNrcJD42PU3aFwMNPo+/YLhvKLrdCnurN/OJMscwl9gkaQKjCy0NV
	 uIr3ftgLvJ2Owm+yaNIqfthR2cktW1yGGEtIn5dGW5mXMGm/+OhWLerxSD2TjYAEe9URK
	 xrzwU/UK5zOv8ul+NEZ5qHHqKEPFNXQwUJaFh8lfgB74b+o2yqVKcS95URIPncYyj39oV
	 sOWjkPYwK9XNRPqamgVIk3YTBFL61T67hQqufzGvCbTnCO5QRwbPTMmla2mhfRAK0paqr
	 XRYi2Frm8hO5CSKG3u68ZLS8fiP286JawfCSf65SxKkGGgl/7iqm/n3iVs5WwQHzEsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZORhR93L;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8316F606A32D
	for <platform-driver-x86@vger.kernel.org>; Thu, 10 Dec 2026 05:20:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8316F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZORhR93L
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-386bd881d39so3435128eec.1
        for <platform-driver-x86@vger.kernel.org>; Wed, 09 Dec 2026 21:20:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796880041; x=1797484841; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TRrqikKMVFQn8SC6fck3WP3MQne+FuFPoC5OAxntNPU=;
        b=ZORhR93LGCwY/5b/pFjEuA4KaHDsR0PxlCMTqu2Sa+UxeXx4OgOxDoQpuoVwVhxOlk
         Vw7OexUuqRSZMJ6rTL/tVy3sD41V54a6pD/6nLQXGYMT2aHExGJ5kT6xonSv44tKxIiK
         PMnYqA2gv+fKb00xcuQ0MXFE2QPete3l0vKk3QLyNjW0fE44TbkpsXtzSoGEeFDJujoL
         1Y9K3A+RtIj5UPafFtAkY7RdeBq1lwsNqPrsGh5D6xC5SlPVs7zUnVoblwpcfQlJ/1Iq
         dIIbauTtwlA9JX3wjLhRdr6q1FwLxcC7xJlpco6KwshQyf4i/aVo08AhAcAgB4eeiSW6
         m7JQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796880041; x=1797484841;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TRrqikKMVFQn8SC6fck3WP3MQne+FuFPoC5OAxntNPU=;
        b=filq5klQcunllv2qiXUTsCCVymUJmyKqhggXiVAamCVMRhUm0wf6I1q3dUa5GYSTUp
         snWka+lt+paAND65jCjArB1g4DN9ZOHINwwQzIbVIR6UqDMYQ9DqEPQffvky0ly5jIhT
         mhRY1PZsvHi0BBIefaSGfdcIjsJeAzESVmCTb8xPSfrNsgVDfwfTt59Zq8fF/pAcU1/8
         P4GrirhfX38TJuPcq2dg6IO5cjtnCf/eRPyOqqh0mmwLug+v+OI5ga1LLyPRtO5PBhqX
         PJq7mNTNgih5Qwk4e8D6NnSlrZ4lh77jKlT/G+l4k5CIAa9oAC0DUGcRtgUMng8Ez0Nc
         Ggbw==
X-Gm-Message-State: AB4q+uGOdbQiqbfb/cjd3tKWUCtM4fBAH9gzjXx7tZakETECPsquA39H
	VlR3cZ6GDth0MWvMF0rUI76LCeip9ALbYJCzdkChICpImYl8D1ofwPez
X-Gm-Gg: AZFdTZd/X/hF7LzGGTzCAqY3ChKKvwYGqEwW3dBJGgXXe1auhhoYJz4bfZsXcPBH9IH
	6m5LC0uZe3lKbg03ux4lFEgEp6teDC6owjTob9eHeXvHdhDAI4wFjjawkvdtKuSUGoQDBUZacwR
	rcoWpi/EEdvdR4glyNRO4q+GFvmg0TqqwZ1LzCdGL0Ru+jm6e4SZFDfWe3yHwkb7FNn4aPnj0pg
	GXRWgl5yKCBPEUPMvwLwZwxxNYb0XoZTrG4S1WPhoolmolwt/e53Ewn5zDhPqzun0XNSd+o7MgI
	0iTiHmhYwfNV8hG7v91msjfjKcgJCbphRaAAMQ2UJf43x+iGKw46p4ablCoqQBnOPGARWHCznWM
	qbdMLwCfYt3jIEHVsUGNRZt5ODcc2y1AEYFtVxICwu+gZHSd7/+q6z0TJs16Im/YQmAw2znXZCK
	WqcxbbCy4aGn6MBLMYFHwI52Dk/bVdH4UWVdfCnPQmBN0/2Dzok8fX941vDQA3BtQRiUvYlDxgE
	secV0aMf0btx/BwlyvFiR7R0Se9YyihXIDYuFNi/ba5WELXKf4t4qAhiWlU54xsAKzdGkHBz89A
	N2pwmDgk3cr51Q9Vjoo3f+FJs+crv63MoVQ0WcrPc1d6mI4rX7nHh+5D
X-Received: by 2002:a05:693c:65cf:b0:376:6530:248f with SMTP id 5a478bee46e88-389bc59bd73mr4961937eec.24.1796880040656;
        Wed, 09 Dec 2026 21:20:40 -0800 (PST)
Received: from omen ([2402:a00:152:504f:2f3b:f6ca:4963:58d6])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef98d97sm15735279eec.18.2026.12.09.21.20.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 21:20:40 -0800 (PST)
From: Megh Rana <meghrana2007@gmail.com>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Krishna Chomal <krishna.chomal108@gmail.com>,
	David William Richmond Davies-Jones <david@exultantmonkey.co.uk>,
	Megh Rana <meghrana2007@gmail.com>
Subject: [PATCH 1/4] platform/x86: hp-wmi: Allow boards to skip the power limit refresh
Date: Thu, 10 Dec 2026 10:49:40 +0530
Message-ID: <20261210051943.20472-2-meghrana2007@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210051943.20472-1-meghrana2007@gmail.com>
References: <20261210051943.20472-1-meghrana2007@gmail.com>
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

When the power source changes while the performance profile is active,
victus_s_powersource_event() refreshes CPU power limits by calling
victus_s_set_cpu_pl1_pl2() with HP_POWER_LIMIT_DEFAULT (0x00). Some
Victus S boards treat zero as a request to restore firmware defaults.

On newer HP OMEN boards such as 8D2F (BIOS F.13), firmware handles
HPWMI_SET_POWER_LIMITS_QUERY (0x29) in performance mode (HPCM == 0x31)
literally as a 0 W limit, setting MSR PKG_POWER_LIMIT PL1 and PL2 to 0
and locking all CPU cores to 400 MHz even after reconnecting AC power.

Add a no_power_limit_reset flag to struct hp_wmi_board_params and skip
victus_s_set_cpu_pl1_pl2() in victus_s_powersource_event() when set.

The firmware analysis and this change were prepared with assistance from
an AI coding assistant, and tested on affected hardware by the author.

Signed-off-by: Megh Rana <meghrana2007@gmail.com>
---
 drivers/platform/x86/hp/hp-wmi.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/platform/x86/hp/hp-wmi.c b/drivers/platform/x86/hp/hp-wmi.c
index a1ebd75a5..784395c97 100644
--- a/drivers/platform/x86/hp/hp-wmi.c
+++ b/drivers/platform/x86/hp/hp-wmi.c
@@ -154,6 +154,12 @@ struct hp_wmi_fan_profile_params {
 struct hp_wmi_board_params {
 	const struct thermal_profile_params *thermal_profile;
 	const struct hp_wmi_fan_profile_params *fan_profile;
+	/*
+	 * Set when SET_POWER_LIMITS interprets HP_POWER_LIMIT_DEFAULT as a
+	 * literal 0 W CPU limit instead of restoring firmware defaults, so power
+	 * limits must not be refreshed on AC/battery transitions.
+	 */
+	bool no_power_limit_reset;
 };
 
 static int hp_wmi_get_fan_speed_victus_s(int fan);
@@ -2632,7 +2638,8 @@ static int victus_s_powersource_event(struct notifier_block *nb,
 	 * Seen on HP 16-s1034nf (board 8C9C) with F.11 and F.13 BIOS versions.
 	 */
 
-	if (actual_profile == PLATFORM_PROFILE_PERFORMANCE) {
+	if (actual_profile == PLATFORM_PROFILE_PERFORMANCE &&
+	    !active_board_params->no_power_limit_reset) {
 		pr_debug("Triggering CPU PL1/PL2 actualization\n");
 		err = victus_s_set_cpu_pl1_pl2(HP_POWER_LIMIT_DEFAULT,
 					       HP_POWER_LIMIT_DEFAULT);
-- 
2.56.1

