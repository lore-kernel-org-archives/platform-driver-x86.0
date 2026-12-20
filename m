Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797802047;
	b=xp6nAiluVRhqAebsVOr20ufwOgFe9bWPNgnCdmTqk1AwIzG2LjgdpEx0OMixCl8yG3yP
	 a9vdtKIAxDPi12Cvnp1oNkX3tVq+HCKUll8cUKep4jl41iJDKy9iO2Z6bgeEbABwi33Sq
	 PZLHBtR4Dsu/OSAD+2pA79bF4TgYoIm7uIc0DtHSSn284hObRn1PmmB4A5qGsYn7pMR60
	 V+2CO/QoeI4O28eCL7XuFS91Z21fIdoGl2L4TwbzYqG+x5tLf2QubJLRCM0CWATPUxCQi
	 IT3zc3BoyA1wB4+8Px6Hupd1D+peftT/fuAMarGhlGHybltGkK+ayqIFZUQTgCZ9AgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797802047;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type;
	bh=qvVEomGsc4HZ4qIk/BsYH5wiMm40e0uYlAKW6eIvJ8E=;
	b=RuduLG8SLQQELOpHGu/oiU42JafMH7HtEVRiV2dH9oobj1qGvAt6on2OHXpTwPtgc35s
	 2GDy4vQV/FPSDPpOljUpRbkTryP5sOCsUX7vvEadYiZw92mclXsU865dFY5cR6zyrk3zL
	 FMse/ep3VB5qiSe1YepvnBOt8wcPGWQcQo1385EUiHF7hj6lXmvHYDbQXHfsRzJCJbWGr
	 afos80Og90GVqh4+3eTlo4r3utTU3SChFqQG/g5wfDUw39w6A/4WbUR0i52Gsa7q5/QEU
	 evRLS9mtz+UL+9GNCzU0Tf0Q3bW+QleD5wgfiI00c23krVWN20NdPg/F3J8DT1ewdnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yevsey.com;
	spf=pass smtp.mailfrom=yevsey.com;
	dkim=pass header.d=yevsey.com header.i=@yevsey.com header.a=rsa-sha256 header.s=protonmail2 header.b=mM5WmuzX;
	arc=none smtp.remote-ip=185.70.43.97
Received: from mail-4397.protonmail.ch (mail-4397.protonmail.ch [185.70.43.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39857606A31A
	for <platform-driver-x86@vger.kernel.org>; Sun, 20 Dec 2026 21:27:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39857606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yevsey.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yevsey.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=yevsey.com header.i=@yevsey.com header.a=rsa-sha256 header.s=protonmail2 header.b=mM5WmuzX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yevsey.com;
	s=protonmail2; t=1797802042; x=1798061242;
	bh=qvVEomGsc4HZ4qIk/BsYH5wiMm40e0uYlAKW6eIvJ8E=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=mM5WmuzXXnCF2D2q6vtZ/0n8xx4i7vO/ni/V0HWaMCje1Grmxiub4AIPpNNwMVPaD
	 F8xV+O8EJyAdwCRW64WNaL7M9cp7VpLb8Y35b+ZIzbwUZ1UnXTUXvyx/baDOROfWED
	 vRjDpDN2zEg5BqEwcU/ouikp1Qo4zK9RBaGzXvlJ1nn9naP2GKqdbpr5SEOJMaCe04
	 IXPXpSknPp28GvhxZSbMSsgD/WpGjpP50SAJCGywU5wLczGj2qKgCJktaaMfvBvH+l
	 AyRZEbZq0D4LRH6XP/khFkgD/FafcDvLXQbpS68CVhbimb+V78e6hUCk9Y0ALwoSjz
	 15rSbyYCGrnfg==
Date: Sun, 20 Dec 2026 21:27:14 +0000
To: Nikita Kravets <teackot@gmail.com>, Hans de Goede <hansg@kernel.org>, =?utf-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@intel.com>
From: Yevsey Beylinson <yevsey.beylinson@yevsey.com>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, Yevsey Beylinson <yevsey.beylinson@yevsey.com>
Subject: [PATCH] platform/x86: msi-ec: Add support for MSI Prestige 16 AI+ C3MTG
Message-ID: <20261220212659.57015-1-yevsey.beylinson@yevsey.com>
Feedback-ID: 18122790:user:proton
X-Pm-Message-ID: 5aed12ebed42c2ac0030f4ff49370611bf8d7c07
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; protocol="application/pgp-signature"; micalg=pgp-sha256; boundary="------67d4badf7fb112c663fdf8697ae1cd83504f6d092420061829c8a6ce6ed0e994"; charset=utf-8

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------67d4badf7fb112c663fdf8697ae1cd83504f6d092420061829c8a6ce6ed0e994
Content-Type: multipart/mixed;
 boundary=674801e22d5a5961f98778379f4bf9bda4d0ab4c2fb40176b45b2f94f483
From: Yevsey Beylinson <yevsey.beylinson@yevsey.com>
To: Nikita Kravets <teackot@gmail.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@intel.com>
Cc: platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yevsey Beylinson <yevsey.beylinson@yevsey.com>
Subject: [PATCH] platform/x86: msi-ec: Add support for MSI Prestige 16 AI+ C3MTG
Date: Sun, 20 Dec 2026 14:26:59 -0700
Message-ID: <20261220212659.57015-1-yevsey.beylinson@yevsey.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0

--674801e22d5a5961f98778379f4bf9bda4d0ab4c2fb40176b45b2f94f483
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add EC configuration for the MSI Prestige 16 AI+ C3MTG-227US (MS-2622)
with EC firmware version 2622EMS1.112.

Verified charge_control, fn_win_swap, cooler_boost, fan_mode, cpu
telemetry, and mute/micmute LEDs on hardware. Shift mode is left
unsupported as power profiles are managed via Intel's SoC Power Slider.

Signed-off-by: Yevsey Beylinson <yevsey.beylinson@yevsey.com>
---
 drivers/platform/x86/msi-ec.c | 75 +++++++++++++++++++++++++++++++++++
 1 file changed, 75 insertions(+)

diff --git a/drivers/platform/x86/msi-ec.c b/drivers/platform/x86/msi-ec.c
index 5247c25fc..7b6f80a8d 100644
--- a/drivers/platform/x86/msi-ec.c
+++ b/drivers/platform/x86/msi-ec.c
@@ -1214,6 +1214,80 @@ static struct msi_ec_conf CONF14 __initdata = {
 	},
 };
 
+static const char * const ALLOWED_FW_15[] __initconst = {
+	"2622EMS1.112", // MSI Prestige 16 AI+ C3MTG (MS-2622)
+	NULL
+};
+
+static struct msi_ec_conf CONF15 __initdata = {
+	.allowed_fw = ALLOWED_FW_15,
+	.charge_con
trol = {
+		.address      = 0xd7,
+		.offset_start = 0x8a,
+		.offset_end   = 0x80,
+		.range_min    = 0x8a,
+		.range_max    = 0xe4,
+	},
+	.webcam = {
+		.address       = MSI_EC_ADDR_UNSUPP,
+		.block_address = MSI_EC_ADDR_UNSUPP,
+		.bit           = 1,
+	},
+	.fn_win_swap = {
+		.address = 0xe8,
+		.bit     = 4,
+	},
+	.cooler_boost = {
+		.address = 0x98,
+		.bit     = 7,
+	},
+	.shift_mode = {
+		.address = MSI_EC_ADDR_UNSUPP,
+		.modes = {
+			MSI_EC_MODE_NULL
+		},
+	},
+	.super_battery = {
+		.address = MSI_EC_ADDR_UNSUPP,
+		.mask    = 0x0f,
+	},
+	.fan_mode = {
+		.address = 0xd4,
+		.modes = {
+			{ FM_AUTO_NAME,     0x0d },
+			{ FM_SILENT_NAME,   0x1d },
+			{ FM_ADVANCED_NAME, 0x8d },
+			MSI_EC_MODE_NULL
+		},
+	},
+	.cpu = {
+		.rt_temp_address       = 0x68,
+		.rt_fan_speed_address  = 0x71,
+		.rt_fan_speed_base_min = 0x00,
+		.rt_fan_speed_base_max = 0x96,
+		.bs_fan_speed_address  = MSI_EC_ADDR_UNSUPP,
+		.bs_fan_speed_bas
e_min = 0x00,
+		.bs_fan_speed_base_max = 0x0f,
+	},
+	.gpu = {
+		.rt_temp_address      = MSI_EC_ADDR_UNSUPP,
+		.rt_fan_speed_address = MSI_EC_ADDR_UNSUPP,
+	},
+	.leds = {
+		.micmute_led_address = 0x2c,
+		.mute_led_address    = 0x2d,
+		.bit                 = 1,
+	},
+	.kbd_bl = {
+		.bl_mode_address  = MSI_EC_ADDR_UNSUPP,
+		.bl_modes         = { 0x00, 0x08 },
+		.max_mode         = 1,
+		.bl_state_address = MSI_EC_ADDR_UNSUPP,
+		.state_base_value = 0x80,
+		.max_state        = 3,
+	},
+};
+
 static struct msi_ec_conf *CONFIGS[] __initdata = {
 	&CONF0,
 	&CONF1,
@@ -1230,6 +1304,7 @@ static struct msi_ec_conf *CONFIGS[] __initdata = {
 	&CONF12,
 	&CONF13,
 	&CONF14,
+	&CONF15,
 	NULL
 };
 
-- 
2.56.1


--674801e22d5a5961f98778379f4bf9bda4d0ab4c2fb40176b45b2f94f483
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename="publickey -
 yevsey.beylinson@yevsey.com - 0xC3B29E79.asc"; name="publickey -
 yevsey.beylinson@yevsey.com - 0xC3B29E79.asc"
Content-Type: application/pgp-keys; filename="publickey -
 yevsey.beylinson@yevsey.com - 0xC3B29E79.asc"; name="publickey -
 yevsey.beylinson@yevsey.com - 0xC3B29E79.asc"

LS0tLS1CRUdJTiBQR1AgUFVCTElDIEtFWSBCTE9DSy0tLS0tCkNvbW1lbnQ6IGh0dHBzOi8vZ29w
ZW5wZ3Aub3JnClZlcnNpb246IEdvcGVuUEdQIDIuMTAuMAoKeHNCTkJHRGsrdU1CQ0FDa2prSXlq
Qk84SjNPalJjUkNJRWdVOEJYSk5Jak90MUduN1M5bkhqRmYrd3ppVit3NAo4Vmo3bVY0b3dla0xh
bkRTcGRQa0psOVNnQmszQ3A1K2lubjg4dVJXbG9zcjl1M0gwNElzY2tTc3FhcS92SjlnCjB3bXBL
Nkt0aG5wbVBtZjBZU3hvZFhsQk5FMVo2dGhrMExNcE1iSTV0TVhkOFNnV1ZPSGpQRmJOU2hpMk5X
RmwKUWphQkY2TFNxNTVkNi9oRE5GdlBXTDFCUVFZcVJWU0JRYWZidGxxQ3FRVWJtT1ZQNStDNXBm
MTlJUlpUMjhzMwovaXNJUnJ0eVZhK1Q4bE5JZ2x6d3llVXRaK1ZuZlltcHRQd3p2Ry9FL0RKSUdn
MHUzeDI1Z2FvYW9BVE9GVTJRCm5sRnIra1pwbkVjcUpLNWdsMFM4NWJlbnNzMDN3VlRhTHgrbkFC
RUJBQUhOT1hsbGRuTmxlUzVpWlhsc2FXNXoKYjI1QWVXVjJjMlY1TG1OdmJTQThlV1YyYzJWNUxt
SmxlV3hwYm5OdmJrQjVaWFp6WlhrdVkyOXRQc0xBalFRUQpBUWdBSUFVQ1lPVDY0d1lMQ1FjSUF3
SUVGUWdLQWdRV0FnRUFBaGtCQWhzREFoNEJBQ0VKRU9Wc3FjbW0yMWliCkZpRUV3N0tlZVlmd0NH
Z29TbkRrNVd5cHlhYmJXSnZpamdmL1crQlczU1pmOVhZSktQUUZWQk4zczFJZUliME0KeDBwQm4w
UWRLcVh5OGN5dTg0c05BNlQxVk95TG9taUcxS1JLZFUzVWUzZXBDTUJ1Q05uL3E0cG93MitjZzZV
SApCTnZ2Z3g4SHdkb1ZTZFpmSnpmbXpVK0IrSjFwcG1tQ3Q4SjZSNEMrdkFzOVZrNlFBTmpWaTdR
a2NHMGFyTVFqCmtsR2dLY2V5ckVobThQN2RTbzhXOTJHUWxOWm9DZ1B5dGZQNUppcG52b05wSjBP
eGNqWWdISHF3UTFVOWllaHgKQWpOM08raGgvOWZpRURXTVh6MWV2ZVBJcDZJV29yTW9NUExCQlEz
dXA5YWxVQ2s0dEVoRDJlKzI1OFpkN0FvTwp1VzhsNWZ4dTNqTUZIbXNkM3hIa1k0QU4zeXV4aHRX
bGRwL0IxWGMwOFRCNXptNmRrOXU3QVZDemRzN0FUUVJnCjVQcmpBUWdBMTJQSDkvT1Bwa2hCb2V4
VVNDMlI2NXN0ZmFreXdYbkwvZHJKWHVYTWgyUkJuS3NaL3VJZkR1S0cKbGgyWUQ1UUZ2cGdWMmtp
U0JpbEpJMVlXSTZaWi9uQlhVYndRSWwyNVg2aXVWT3VpTzNXUms0YTlPZnhmVVIrVAozaUlObUky
RWw1TCtRcWZRSWFWQkxzbFkwc1JiUjluQjBlblM4U1hRRktMN2pRdVN0a1FlaExmS1R5d25RZVdn
CkcrOG8yUkpDaXUvM2I2aWptRVJRcWxKRmdFbTl5UHZuNlhZWlphb3lhbE5aSlJVYXRWNjFhMzYx
TTY5U3FZL2IKeFVCa0xNS2Vxc3FUTGVES1ZhWVYvUytleEFjYU85ZWk2emhNeXJ0YWxhZVdrS1FG
SGtZUXBUd2FQMjVjR3E2TQpJeFBMaE83WW0yMzZlSDQ4a1MxSXBzT0xPVGd6V3dBUkFRQUJ3c0Iy
QkJnQkNBQUpCUUpnNVByakFoc01BQ0VKCkVPVnNxY21tMjFpYkZpRUV3N0tlZVlmd0NHZ29TbkRr
NVd5cHlhYmJXSnNJd1FmL1dzV3BoS3VsQStSdGdxT1gKVWRHMmlCZ3hPWlVxcjFUaHZYUjFyRHFS
RHM3NmYweEVHM3oxSjlCdy8rWUdlQ3hIRmNIYVlzeWNySFp6aGRlZApMRVhyeFg4NjluUUxDUmxy
eEE5dG1IU2ttQXdTSEJXOHNXdGdzZ2FVQlVEYXBOaHU4OUtlNFNycnVxZk0wRkJVClhlUUlEWURm
cnBsNkh6YUhMa0NtV3BXWnRyRkhCSnFzZ0tnd29HYU9qWGQrSHhyZmJHdklWNFZRNGJzbHk5RzEK
cUhYOXF0SVU2bC9WSFQ0RzE0d2NMZ0lsNzBRRm5iNnhyeUUwcVZOMTNyN20xNnBGZDVLMWJhTmVh
V21KcUlmNQpySWxkTGQrMTRBWFAycTloN0VtdVMyWURPbFgySllEUUpiM2ZDWFZhSEtBMDFOczk3
MG8xLzVsQ2x5MnU4VXhQCnhYR3BNQT09Cj1xR0ZzCi0tLS0tRU5EIFBHUCBQVUJMSUMgS0VZIEJM
T0NLLS0tLS0=
--674801e22d5a5961f98778379f4bf9bda4d0ab4c2fb40176b45b2f94f483--

--------67d4badf7fb112c663fdf8697ae1cd83504f6d092420061829c8a6ce6ed0e994
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----

wsCpBAEBCABdBYJrKEgwCRDlbKnJpttYmzUUAAAAAAAcABBzYWx0QG5vdGF0
aW9ucy5vcGVucGdwanMub3JniBJ3/ecEeWxdxK0I8uN1jhYhBMOynnmH8Aho
KEpw5OVsqcmm21ibAAC0Qwf7BrlVd1IkUfjqyQgZxdhn0LYlTFJm1CXAYcfC
n82e77nSWLw5taal5To73KChxsrVQpbHjb9dE2c6iX25SqIKHqNv4rIG8mp5
ysHwbtp1pyH93A5CeSP1I8XxkPFvh6D1O3iGcznHf7YU850pecwVbz5YCBbP
uChunSvPaSs41oFc6Emx889fVoCStZVMve8bEElztxi2YdtX4zfGugWkRdaX
rr9f2sN+pbRDUP0q3aRIdnXY+x5uplNRoZu2ln6XVjuntr68FKP2k7/iCWx4
BTGwD3t5n8V/pPu52H/KT5/iQX0hSoHsLslmMtF3CAIbhzEMXVKkDyq2l/5/
0X0dGQ==
=Hy+c
-----END PGP SIGNATURE-----


--------67d4badf7fb112c663fdf8697ae1cd83504f6d092420061829c8a6ce6ed0e994--

