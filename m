Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798384881;
	b=kQBaP/B7o4zgNn0EKMKGfrn1HCuOPKY79wMr9iiLLdfss0OeLpZJXjgaT27eWDE1DujO
	 NRPbW8oRm9mnTlbHQQs0CbP9sJfWnY6dzYzD9R7OtuWFWvQhEDPESb+Bb8N7I+xrwbJs+
	 kC8k2DYlK9aCMt7HPe+09fw9puPF1q1Pg5vJMxGvqJ+WQwcRihjDA4jwZD7BvuCIIPunX
	 arO+xQe/HgVpQ1XEMp8KEPJgtpVhWwJ6QDM9Sqd2bjwLpmM2yrH/2XXEYcVicUzWSggGm
	 DuPW4VQyBNPX2n23VZO/IoKHHRZMs2V+TrXCIBbtzzV1apDW3+L/9HYvohNzCJBKzIg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798384881;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=MmXmBvszCBMitZuhcB5RslUn52Pd8hoZQb7EXD8Tv0s=;
	b=xUg5as8E1+jYqx49fbgK9eHnVMqZIYSD0pEgnnKJMXRXK7xuKbiSx8MvvQOARHYxMzSp
	 3uCAvKmpL/BBkpQMdegQvmZODhCqfh9eBvboqLSwrOXeAwc965wmoKDuUSPVmENcBpcPj
	 SddBzD7+EFvOduBKD6EeKJmRFln5bw1KheGRFvuKGDKhWJvJDDJmASdcRbpcYBhXDMkwc
	 naCYwsasP9BjePHRuPbTusxNYWIunUxVyq/uPVwmUTFnlWP+v9IVr+toHzE+mvgpMZLhE
	 nqpT462js43uK0x2tDl5fm/qbYqm35SRt91Jg8tZJEnHoUOrU9+DGTGIEKtxRcA5hbw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PbPSigaW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73854606A683;
	Sun, 27 Dec 2026 15:21:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PbPSigaW
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798384881;
	b=XTb/5sTSEhirAT6fyEh6EVr+eSWe0b1Zeq3pzu3kAakRzOHoSH0SYMn6iyFLPBah6FpG
	 3HgtwH9Pr0unuQgsvgciR0z8uK787+CUPDt5IRhSYq7cLfsMtsNgu2dgp8VqgOZJoO6Dd
	 Q4voCMkyTcZejbbd3heM/P6JOxwFdhBiTmK/D9JHdbsyRI7He6flFFt0n82nLuQ8gVLnt
	 Pn/0QCeqLdT5RnaLqaPAYfI1jN1VesgLVkhE5JjxI/6RCDO3DonxuIAOnEiYMHdgQ7meB
	 vs8ix0aWVO0WvWq2YW+hKoYtXg/gl+JHBjnENbC7vgmrY+1za02plkB/3MPCGe7yV0g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798384881;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=MmXmBvszCBMitZuhcB5RslUn52Pd8hoZQb7EXD8Tv0s=;
	b=fClPia/QckBqJ1p5RtBG3YXoy6A4K+wiwmztI/P8Cj9VGbTPw1epis8ymc5S0I7cp+H0
	 a31wli20qJzygnWYlDmCmbW56Jia5JGl5PmhOVXaYOqHWESTDmhbqZ34ED/jqu17I9uig
	 NEvX48FzKtaDZoA8M2+Piqqsqu4AmgpGvz0J8Twr5EpjUciV2nvira5l+wFOvKKVXyJ0C
	 b2VGY6k3mQEfUS/oVMgS8yoM7WYCBlqLwa8SZn1zPFIUI0MjwMoEww86/2jbD4RKQYoKU
	 P8Mvwn14Yp7lftFf/Y6vSwqOCCRbm9ln9xz0qG5bNHrE9yF7CqRTZUOUNUBks/hjqjg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A456C1F008B4;
	Sun, 27 Dec 2026 15:21:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798384881;
	bh=MmXmBvszCBMitZuhcB5RslUn52Pd8hoZQb7EXD8Tv0s=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=PbPSigaWwOy/fmAoHXsHlotE1XyV7I3dsxlxZxKxTNz5lUodvGUVAXFsE9ppp+A8J
	 SsIrVmoAAojdMJ9aejop3be4+E9O3wIFz5y4i5G/eDXFIrtekJDYjom3LHfaXDzb22
	 KmFUaotuW1VYjR6adsC+P9vrzvUAI6UnaKPEfZ6889LRz7zdBipHGq076ynzU3ix9C
	 t4aObcI3hSPgW4ycAv0nq1VpGQ329NDz1p6xdhi0owViOQwKLuMrn2zzo7t1pfvMPP
	 tHe5QCYtqS20PknSKyyvjAPLfMBEbYpvmGIiPZIsLMmLs24hPhw0V00pMjNTmAYxxQ
	 QMmm8Yh8bl0wQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2730058116;
	Sun, 27 Dec 2026 15:21:20 +0000 (UTC)
From: Peter Favrholdt via B4 Relay <devnull+linux.how.dk@kernel.org>
Date: Sun, 27 Dec 2026 16:21:21 +0100
Subject: [PATCH 5/6] platform/lenovo: wmi-gamezone: Probe thermal mode when
 SmartFan version query returns 0
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261227-lenovo-arm64-83sr-v1-5-8e873b6646fc@how.dk>
References: <20261227-lenovo-arm64-83sr-v1-0-8e873b6646fc@how.dk>
In-Reply-To: <20261227-lenovo-arm64-83sr-v1-0-8e873b6646fc@how.dk>
To: Sergio Melas <sergiomelas@gmail.com>, 
 Guenter Roeck <linux@roeck-us.net>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Mark Pearson <mpearson-lenovo@squebb.ca>, 
 "Derek J. Clark" <derekjohn.clark@gmail.com>, Rong Zhang <i@rong.moe>, 
 Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Ike Panhc <ikepanhc@gmail.com>, 
 Henrique de Moraes Holschuh <hmh@hmh.eng.br>, 
 Jackie Dong <xy-jackie@139.com>, Dave Carey <carvsdriver@gmail.com>
Cc: linux-hwmon@vger.kernel.org, linux-doc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, platform-driver-x86@vger.kernel.org, 
 ibm-acpi-devel@lists.sourceforge.net, Peter Favrholdt <linux@how.dk>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798384877; l=1834;
 i=linux@how.dk; s=20261224; h=from:subject:message-id;
 bh=ZhvDleYLOH0KaesdcIVlYGiO8PPPzFLtohqAMKTE/FY=;
 b=3ExDcRBFTpYSWpdgRRovFykwftS+Xo8nKGiLo2IoRI/KAa0gGihCOIqjXCbVAcl6qsgjJlsWB
 y6wYMKDVwI9B6zqsCcjNZOacOfr9Xi4fnVm6FrRK5etx7TvqBWjCcit
X-Developer-Key: i=linux@how.dk; a=ed25519;
 pk=cbkfs6tFdODedO7bUx/BY9J8nSjRKU9ajNzIcwblsC8=
X-Endpoint-Received: by B4 Relay for linux@how.dk/20261224 with
 auth_id=1987
X-Original-From: Peter Favrholdt <linux@how.dk>
Reply-To: linux@how.dk
Content-Transfer-Encoding: 7bit

From: Peter Favrholdt <linux@how.dk>

On the Lenovo Yoga Pro 9 15N1X11 (83SR), GZFD.WMAA stubs method 0x2B
(LWMI_GZ_METHOD_ID_SMARTFAN_SUP) to Return (Zero) even though methods
0x2C (SMARTFAN_SET) and 0x2D (SMARTFAN_GET) are fully implemented and
backed by the embedded controller thermal mode register.

When SMARTFAN_SUP returns a version < 1, probe lwmi_gz_thermal_mode_get()
and register the low-power, balanced, and performance platform profiles
if a valid quiet/balanced/performance mode is returned, while keeping the
custom profile gated behind profile_support_ver >= 1.

Signed-off-by: Peter Favrholdt <linux@how.dk>
---
 drivers/platform/lenovo/wmi-gamezone.c | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/drivers/platform/lenovo/wmi-gamezone.c b/drivers/platform/lenovo/wmi-gamezone.c
index 94a57b0160..cb6d2ac053 100644
--- a/drivers/platform/lenovo/wmi-gamezone.c
+++ b/drivers/platform/lenovo/wmi-gamezone.c
@@ -331,13 +331,21 @@ static int lwmi_gz_platform_profile_probe(void *drvdata, unsigned long *choices)
 	if (ret)
 		return ret;
 
-	if (profile_support_ver < 1)
-		return -ENODEV;
+	if (profile_support_ver < 1) {
+		enum thermal_mode mode;
+
+		ret = lwmi_gz_thermal_mode_get(priv->wdev, &mode);
+		if (ret || (mode != LWMI_GZ_THERMAL_MODE_QUIET &&
+			    mode != LWMI_GZ_THERMAL_MODE_BALANCED &&
+			    mode != LWMI_GZ_THERMAL_MODE_PERFORMANCE))
+			return -ENODEV;
+	}
 
 	set_bit(PLATFORM_PROFILE_LOW_POWER, choices);
 	set_bit(PLATFORM_PROFILE_BALANCED, choices);
 	set_bit(PLATFORM_PROFILE_PERFORMANCE, choices);
-	set_bit(PLATFORM_PROFILE_CUSTOM, choices);
+	if (profile_support_ver >= 1)
+		set_bit(PLATFORM_PROFILE_CUSTOM, choices);
 
 	priv->extreme_supported = lwmi_gz_extreme_supported(profile_support_ver);
 	if (priv->extreme_supported)

-- 
2.55.0


