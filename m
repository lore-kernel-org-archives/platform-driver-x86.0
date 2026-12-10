Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796880053;
	b=Ky7vZmH3COadxN9LwXQcWpb2Vx/udqqSyXRQafo/CBjh3yj0iugaRgbFGlsFihLDuc1Q
	 aSjZBbKOnW4P6OR0COIg5zjPmHhdodd6ULSpQmqxB4PAYkTXVa5IjzMxLIJ0tnNZDKq8n
	 96xGOXmtvJDCu72QFMxkKa0/gjG61gLGwmP6wuPGHoe48TMVxnCf83lHAEV20NRy2i6sD
	 V9SahNOykI0ZFn+VmWHHIueuhuFFg+/3ebEEeiNdAAi8uSz5KQoCOJNkghVDdA/CnvXKU
	 NpkDiOvXGd/aoPcj4IT9Pd5/IofY4/SDxrlhcUlnvvMj7Gtwu2+sqfjdvgD+gMN/pdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796880053;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=e+bE+cnVXtFfFU5fkJizyEgI2XP0T0mgydYtmI+HUHM=;
	b=CvROyLaaWbYG4Kn4YLWnnVF9Rwv53meq3I1pvlYttBdWKH1LdZeEOEShaWcOcuPUTEjq
	 lmtOybI6yY9GDf3dkazQM3EhVgO1aYxSdthmBtGzIMSm6jfJGl0wZI98q4+NfeACf0nZQ
	 CsXEqiH1WyVVZVLO1a8YXGocFNNHp0iXv5OS16XF+f2TU4Zf6siYhEC0IHBCNJ0deeyxj
	 a+OOZqGK+8FcMvwUS42ZnS8XLPV4IUOTvivUG5oZqdZ83/5VJ4N4uqjm3rsK5u6Ylpit/
	 4o7QGVb6T4VJI0L7FjeSMpOHzahKio5CNPC/u1OumvMVzR08lFpPoRsAxAQs3qHtEOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bcwd4sMd;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA1E0606A32D
	for <platform-driver-x86@vger.kernel.org>; Thu, 10 Dec 2026 05:20:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA1E0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bcwd4sMd
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38747f42472so2787353eec.0
        for <platform-driver-x86@vger.kernel.org>; Wed, 09 Dec 2026 21:20:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796880052; x=1797484852; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e+bE+cnVXtFfFU5fkJizyEgI2XP0T0mgydYtmI+HUHM=;
        b=bcwd4sMdYodSGIdKsnDLVA2J3ZMWpNkiDZRjXdO8hGHP9yuc4NIjRMR1du9B9Qz5jn
         uaf6MzIjud5q56tZ8cZJBcw7Z9MzSWf9TL4dUCjvEwtCh9Sm7S9zHLkCpqlF9MpwcDUf
         virnLkulh15kQJVs7LvoxiigbHKXyRWPQRrG9KJeMgPFuDT17B00deb7hnSZMJJa+z0X
         gy7ey8y7JOL8Am9xYOEOoivyCJIG2Hoy9AmkNjSP+uz1DEyrdeSi6/R5TgbahJFw5ycq
         I9Ckg0A9YBU19aC2lhXSZcHou0Ytp1BOz361aRvNavDG+Ybrev7EUlcm6sfqsc4WWShe
         FPrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796880052; x=1797484852;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=e+bE+cnVXtFfFU5fkJizyEgI2XP0T0mgydYtmI+HUHM=;
        b=T8FvvLl1rVLDFH6Vs2tBAFfE5wFlyb2VGSrgOJAinfeYpACIP4zURjypN1lvWvYWu5
         /X+lr5ORp6UZSNOyyTon5K4pRksjxNZEi7DgKSGr7SlUpe24n650+6a9Bp7bUEMyCMNZ
         LdeFy7APMtxH6PWO28KE4JVRgce0Px9monsFMj15cKgfbnxnW2L844LDhxCbs6AF5VyU
         5RLGOgwLHiGMCqGdxRkbwg9anMGNQ9bVSA49F97Rr4ER+UbYOLDyqsV1xhX8FRupMLoN
         yiXxZyYWtIviKi3328371AW5RJ4CyhOdCISWh7qlmW+UufkMFILoljStQal0RalvqAzZ
         d63g==
X-Gm-Message-State: AB4q+uH6qFFf9qoasyr0c4sCpbPK+FZyWyqhXzfQO0s/4yPjvw0vQEBt
	hPGASSNDGUY/FKC92k2DX4EKn1OkjFVWMRba7jmNjh0xuZ28+XIdnFxl
X-Gm-Gg: AZFdTZfU4Xnpw3afVKwrRKyfH/n2jWqVeGqUiifN6AD0gRjAxoWPgb/lvA3ngrwMlhv
	N524JTs0C4bPsMMcLJb49fvkHwDiHTIKCpIpTCKSEywYmQADrSeB8dCR9xlqFPgOwvWUko4MoGu
	3kbQy7xZRqDfCVvNfjyWwFPo3dfvYrITTbJRVUicThZUooEKfCXCZcz2N7o2wCa612OieGIWRhg
	ZlO7izIVP+8InDsqtS57gFTz4rXbrfA0e9nubUEbR2njGw+VhqA68/YQKZb1okR7x5TBrZpHAf4
	0rChioQIioyNl9A/FlTTlFP+2ea2NDE8eTrktR65EgK/HrlCh9L3BAjHbzCWVZ4Pwt7WgH5GFIb
	GrliTUH7i3lnQwskd/n+/DkLv/CmbDKSkX+3nOykVXVwoeZG8hpe9FVnDeWyeKo7EzrJkUxdPJh
	i35bD7gp1B2Ug9MdbrQtQVZ4KA/K9ODE/Jxztb9Ll5gGsAfMsHUk2jVsLGi6zQMSd6+KrFSbW2s
	efLcAO9bhE/NDCrWgltbJWC2q0BDSUTiO676v+H5qQ8MoFo23lWF7LFEVhoUCzZ9U64YFGgpDpC
	8/92CbL85BcwAGBDuql6J1C9DXPUL++ow2B4MxRzzWp9F7+DyBciNhQx
X-Received: by 2002:a05:7301:5781:b0:389:cc82:330b with SMTP id 5a478bee46e88-389cc823cb1mr2554500eec.24.1796880051823;
        Wed, 09 Dec 2026 21:20:51 -0800 (PST)
Received: from omen ([2402:a00:152:504f:2f3b:f6ca:4963:58d6])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef98d97sm15735279eec.18.2026.12.09.21.20.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 21:20:51 -0800 (PST)
From: Megh Rana <meghrana2007@gmail.com>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Krishna Chomal <krishna.chomal108@gmail.com>,
	David William Richmond Davies-Jones <david@exultantmonkey.co.uk>,
	Megh Rana <meghrana2007@gmail.com>
Subject: [PATCH 4/4] platform/x86: hp-wmi: Add support for OMEN 16-am0xxx (8D2F)
Date: Thu, 10 Dec 2026 10:49:43 +0530
Message-ID: <20261210051943.20472-5-meghrana2007@gmail.com>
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

The HP OMEN Gaming Laptop 16-am0xxx (DMI board 8D2F, Intel Core Ultra 7
255H) currently fails to register platform_profile support because it is
absent from hp_wmi_feature_boards[] and its firmware WMI dispatcher
(HWMC) returns HPWMI_RET_UNKNOWN_CMDTYPE (0x04) for command 0x4C.

Inspection of the ACPI DSDT (BIOS F.13) shows the Victus S / OMEN v1
methods are implemented:
- GM1A (SET_PERFORMANCE_MODE) writes the thermal mode byte to EC0.HPCM
  at EC offset 0x95 (0x30/0x31), matching omen_v1_legacy_thermal_params,
  and GM21/GM22 manage GPU thermal modes (NPCF CTGP and DBAC/DBDC).
- GM2D, GM2E, GM26, GM27, and GM2F implement dual-fan RPM reading,
  manual speed setting, max fan toggle, and a 2-fan 12-entry fan table
  (1800..5200 RPM CPU, 1600..5200 RPM GPU), matching
  victus_s_fan_profile_params, except GM2E expects 0xff instead of 0x00
  in SRP1/SRP2 to release control back to the EC thermal curve.
- GM29 (SET_POWER_LIMITS) with HP_POWER_LIMIT_DEFAULT (0x00) when
  HPCM == 0x31 sets MSR PKG_POWER_LIMIT PL1 and PL2 to 0 W and throttles
  all CPU cores to 400 MHz even after reconnecting AC power, requiring
  no_power_limit_reset.
- GM10 (0x10) arms a 120s countdown in EC 0x63 after which firmware
  reverts EC 0x95 to 0x00 and clears EC 0x62, requiring
  profile_keepalive.

Add victus_s_ff_fan_profile_params with fan_auto_speed = 0xff,
omen_v1_legacy_ff_board_params enabling no_power_limit_reset and
profile_keepalive, and map DMI board 8D2F to it in
hp_wmi_feature_boards[].

Tested on an HP OMEN Gaming Laptop 16-am0xxx (board 8D2F, BIOS F.13,
EC 75.54) running Linux 7.4-rc2: low-power/balanced/performance switch
cleanly via sysfs and tuned-ppd D-Bus, EC offset 0x95 (0x30/0x31) and
platform_profile read back correctly across module reloads and across
165s in performance mode, hwmon exposes fan1_input, fan2_input, pwm1,
pwm2, and pwm1_enable (manual 1700..5200 RPM, max 5200 RPM, and clean EC
auto restore via 0xff under load), and setting no_power_limit_reset
preserves 77 W RAPL limits across AC unplug/reconnect in performance
mode.

The firmware analysis and this patch were prepared with assistance from
an AI coding assistant, and reviewed and tested on the hardware by the
author.

Signed-off-by: Megh Rana <meghrana2007@gmail.com>
---
 drivers/platform/x86/hp/hp-wmi.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/drivers/platform/x86/hp/hp-wmi.c b/drivers/platform/x86/hp/hp-wmi.c
index ad972556d..a76fd23e8 100644
--- a/drivers/platform/x86/hp/hp-wmi.c
+++ b/drivers/platform/x86/hp/hp-wmi.c
@@ -179,6 +179,12 @@ static const struct hp_wmi_fan_profile_params victus_s_fan_profile_params = {
 	.fan_table	= true,
 };
 
+static const struct hp_wmi_fan_profile_params victus_s_ff_fan_profile_params = {
+	.get_fan_speed	= hp_wmi_get_fan_speed_victus_s,
+	.fan_auto_speed	= 0xff,
+	.fan_table	= true,
+};
+
 static const struct hp_wmi_board_params victus_s_board_params = {
 	.thermal_profile	= &victus_s_thermal_params,
 	.fan_profile		= &victus_s_fan_profile_params,
@@ -194,6 +200,13 @@ static const struct hp_wmi_board_params omen_v1_legacy_board_params = {
 	.fan_profile		= &victus_s_fan_profile_params,
 };
 
+static const struct hp_wmi_board_params omen_v1_legacy_ff_board_params = {
+	.thermal_profile	= &omen_v1_legacy_thermal_params,
+	.fan_profile		= &victus_s_ff_fan_profile_params,
+	.no_power_limit_reset	= true,
+	.profile_keepalive	= true,
+};
+
 static const struct hp_wmi_board_params omen_v1_no_ec_board_params = {
 	.thermal_profile	= &omen_v1_no_ec_thermal_params,
 	.fan_profile		= &victus_s_fan_profile_params,
@@ -363,6 +376,10 @@ static const struct dmi_system_id hp_wmi_feature_boards[] __initconst = {
 		.matches = { DMI_MATCH(DMI_BOARD_NAME, "8D26") },
 		.driver_data = (void *)&omen_v1_legacy_board_params,
 	},
+	{
+		.matches = { DMI_MATCH(DMI_BOARD_NAME, "8D2F") },
+		.driver_data = (void *)&omen_v1_legacy_ff_board_params,
+	},
 	{
 		.matches = { DMI_MATCH(DMI_BOARD_NAME, "8D3F") },
 		.driver_data = (void *)&omen_v1_legacy_board_params,
-- 
2.56.1

