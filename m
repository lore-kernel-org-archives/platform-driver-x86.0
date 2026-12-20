Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.119
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797803061;
	b=O9m0WM9NOI38WWARe1KZ0T/Qfdo0B+jiOOXjOQw5s2tUQkMjVz9hIgZVI67smqDe90Sg
	 I3nn7BgiPY+lL4EDvjHLrO0+7MHms7+B+kGbUvyGXa7SktNpNfQ+KXnykqH02ZWLvycXJ
	 nlEZBKrKx+AkZDbewsTj2epOWIrZbvYAPZTB75d78LL3JGNryj58dbShoKPNL01HUWNKc
	 IKSv5lKFGUELGM4MkVOrzEX4/8QITWizbuHDbV2dMzaxSJDNyqhLIK7YunqsqxU5/e4RM
	 D8eJfB9fQXeH4KJ6RSgnd7iI4Irk9VuHeRvWNz5QRybhLHCha1XozHFV3ORgTu19MOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797803061;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=2ZbK2dGFmd9TSSZzbiYHu1QYW6tHI4KgcGeWd14EaWE=;
	b=I5dneRCLWZl9NeHKvSyqGk7B/+7WYJ0Y2jP0jHIuT3iPbY2SLMYT5ttUmQdye3b4SnbE
	 P37lK8deacflAb6wdg4BuGakNuP7imALrbj0Mbl3z1a93uXc8HpmPo+hz+eHZ/VNUSaV0
	 UuDbHkOyzuoV58E2cvAS5P9/7DzItgPBcl7ahaC+b4kwT9DbI0AdiuA3vtobp4xtR0W7W
	 fgrD2QEfMKkKmhM+iQpcxhIwRyWCpTWBMbitzys4EtjPWncLt/vZvZyd0ULDVaSepahX8
	 AeT412z0m9CqCpyhRghpjNziAeaGz79cMtYu30FbNrn/4VnIalHxdcX3a/Uhb3dxC9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yevsey.com;
	spf=pass smtp.mailfrom=yevsey.com;
	dkim=pass header.d=yevsey.com header.i=@yevsey.com header.a=rsa-sha256 header.s=protonmail2 header.b=LIr1u2N2;
	arc=none smtp.remote-ip=109.224.244.119
Received: from mail-244119.protonmail.ch (mail-244119.protonmail.ch [109.224.244.119])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E318E606A31A
	for <platform-driver-x86@vger.kernel.org>; Sun, 20 Dec 2026 21:44:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E318E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yevsey.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yevsey.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=yevsey.com header.i=@yevsey.com header.a=rsa-sha256 header.s=protonmail2 header.b=LIr1u2N2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yevsey.com;
	s=protonmail2; t=1797803058; x=1798062258;
	bh=2ZbK2dGFmd9TSSZzbiYHu1QYW6tHI4KgcGeWd14EaWE=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=LIr1u2N2JpFn5TRkVBKAljxo0+AWSq/WJuyZCcoQ+hryhiNLQHtSyMPvm3jPk6Z9L
	 NZxOTcaDAMiHjTuQeBY3ti7gpD8zRPQys/RlNk5ypxRUEgJ3UuRHEVyQVNlHz5ksg0
	 qlFNAmOrf/PPLhszLFbruCzLnDD4M+akG5mZdT82d6ipf9HTFjswDOwnAa4hhe1g2u
	 14EAU+vbO5tAh54aywZXtn4qCzwcHTVk8nWB2hT1JvHXl6K6a0eALmeCxgGQH4hi2k
	 vt/55uCj9Cyy5N5I7o0YAqOFzlqlE6YF2fSNlnl7N5As1lC5S6RVCprf19HjlMcXVb
	 1IfuSUHEeB+Bw==
Date: Sun, 20 Dec 2026 21:44:14 +0000
To: Nikita Kravets <teackot@gmail.com>, Hans de Goede <hansg@kernel.org>, =?utf-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@intel.com>
From: Yevsey Beylinson <yevsey.beylinson@yevsey.com>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v2] platform/x86: msi-ec: Add support for MSI Prestige 16 AI+ C3MTG
Message-ID: <20261220214402.57430-1-yevsey.beylinson@yevsey.com>
In-Reply-To: <20261220212659.57015-1-yevsey.beylinson@yevsey.com>
References: <20261220212659.57015-1-yevsey.beylinson@yevsey.com>
Feedback-ID: 18122790:user:proton
X-Pm-Message-ID: ef1397f55138fcff5aa9cfd233c099da5757c415
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Add EC configuration for the MSI Prestige 16 AI+ C3MTG-227US (MS-2622)
with EC firmware version 2622EMS1.112.

Verified charge_control, fn_win_swap, cooler_boost, fan_mode, cpu
telemetry, and mute/micmute LEDs on hardware. Shift mode is left
unsupported as power profiles are managed via Intel's SoC Power Slider.

Signed-off-by: Yevsey Beylinson <yevsey.beylinson@yevsey.com>
---
Changes in v2:
- Fix Ilpo J=C3=A4rvinen's email address (@linux.intel.com) and strip
  accidental PGP key/signature attachments.
 drivers/platform/x86/msi-ec.c | 75 +++++++++++++++++++++++++++++++++++
 1 file changed, 75 insertions(+)

diff --git a/drivers/platform/x86/msi-ec.c b/drivers/platform/x86/msi-ec.c
index 5247c25fc..7b6f80a8d 100644
--- a/drivers/platform/x86/msi-ec.c
+++ b/drivers/platform/x86/msi-ec.c
@@ -1214,6 +1214,80 @@ static struct msi_ec_conf CONF14 __initdata =3D {
 =09},
 };
=20
+static const char * const ALLOWED_FW_15[] __initconst =3D {
+=09"2622EMS1.112", // MSI Prestige 16 AI+ C3MTG (MS-2622)
+=09NULL
+};
+
+static struct msi_ec_conf CONF15 __initdata =3D {
+=09.allowed_fw =3D ALLOWED_FW_15,
+=09.charge_control =3D {
+=09=09.address      =3D 0xd7,
+=09=09.offset_start =3D 0x8a,
+=09=09.offset_end   =3D 0x80,
+=09=09.range_min    =3D 0x8a,
+=09=09.range_max    =3D 0xe4,
+=09},
+=09.webcam =3D {
+=09=09.address       =3D MSI_EC_ADDR_UNSUPP,
+=09=09.block_address =3D MSI_EC_ADDR_UNSUPP,
+=09=09.bit           =3D 1,
+=09},
+=09.fn_win_swap =3D {
+=09=09.address =3D 0xe8,
+=09=09.bit     =3D 4,
+=09},
+=09.cooler_boost =3D {
+=09=09.address =3D 0x98,
+=09=09.bit     =3D 7,
+=09},
+=09.shift_mode =3D {
+=09=09.address =3D MSI_EC_ADDR_UNSUPP,
+=09=09.modes =3D {
+=09=09=09MSI_EC_MODE_NULL
+=09=09},
+=09},
+=09.super_battery =3D {
+=09=09.address =3D MSI_EC_ADDR_UNSUPP,
+=09=09.mask    =3D 0x0f,
+=09},
+=09.fan_mode =3D {
+=09=09.address =3D 0xd4,
+=09=09.modes =3D {
+=09=09=09{ FM_AUTO_NAME,     0x0d },
+=09=09=09{ FM_SILENT_NAME,   0x1d },
+=09=09=09{ FM_ADVANCED_NAME, 0x8d },
+=09=09=09MSI_EC_MODE_NULL
+=09=09},
+=09},
+=09.cpu =3D {
+=09=09.rt_temp_address       =3D 0x68,
+=09=09.rt_fan_speed_address  =3D 0x71,
+=09=09.rt_fan_speed_base_min =3D 0x00,
+=09=09.rt_fan_speed_base_max =3D 0x96,
+=09=09.bs_fan_speed_address  =3D MSI_EC_ADDR_UNSUPP,
+=09=09.bs_fan_speed_base_min =3D 0x00,
+=09=09.bs_fan_speed_base_max =3D 0x0f,
+=09},
+=09.gpu =3D {
+=09=09.rt_temp_address      =3D MSI_EC_ADDR_UNSUPP,
+=09=09.rt_fan_speed_address =3D MSI_EC_ADDR_UNSUPP,
+=09},
+=09.leds =3D {
+=09=09.micmute_led_address =3D 0x2c,
+=09=09.mute_led_address    =3D 0x2d,
+=09=09.bit                 =3D 1,
+=09},
+=09.kbd_bl =3D {
+=09=09.bl_mode_address  =3D MSI_EC_ADDR_UNSUPP,
+=09=09.bl_modes         =3D { 0x00, 0x08 },
+=09=09.max_mode         =3D 1,
+=09=09.bl_state_address =3D MSI_EC_ADDR_UNSUPP,
+=09=09.state_base_value =3D 0x80,
+=09=09.max_state        =3D 3,
+=09},
+};
+
 static struct msi_ec_conf *CONFIGS[] __initdata =3D {
 =09&CONF0,
 =09&CONF1,
@@ -1230,6 +1304,7 @@ static struct msi_ec_conf *CONFIGS[] __initdata =3D {
 =09&CONF12,
 =09&CONF13,
 =09&CONF14,
+=09&CONF15,
 =09NULL
 };
=20
--=20
2.56.1


