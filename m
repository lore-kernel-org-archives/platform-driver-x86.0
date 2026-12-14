Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.168.38.165
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797247722;
	b=Avk4eQweJeQprQewjneaNisf65l3/Kj9tpWhqHxk/K5joVHSxJJrrjZNlDFa75uMuVK6
	 DxFEhUcB7mP80zn1gR5FqyS94x1P4BBaahBsj173olcGm+bSBZSxWiKJmjNuCUnECQ3q2
	 sjrSw6jYGkohyCVxZ4rDefgyI6KXhASmfVBU3XPQ9uhr38JKFziEv/58RUDFg+Llx6AvD
	 dHZ0igM+kWODM5Sukz3F8rnaqdmJW17IEQSXxLS+SiwmxY11ak8oXApu4c95CZZCB1aic
	 /Yw2QhwMOZF4ZwOaolGZvnt647b0DiaVarPv6Ujbfkop+mLZLd87exTxaxk6+0ihX/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247722;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=xz9SXCyit5/C/PtnrRktbRl4LSyKNMmtna8t+pIq890=;
	b=NjMdz7Cfmtbh6GAPvLx+m+iOecu8MltwFjV88nIoE2wFqA4KVQ+IlOtWHjZW8JX3nrZk
	 1gmYLM+o73h/4IvK0tjtecS+Jj8OPnPgi/67DqWbjuFvqorkfk/foJZDu6YysEUzxZD9+
	 dzSHxLRXfZlAaELXuiXI1hO82vtKAVklZKfQ33R4hCOAzXFs4MKDCiUpug6GmubeL+FPJ
	 sxdcc3HLumLGIRxsP7Ttp2N+f3d4GeVNclmPzA40liup4Jbsn8qDfk3NylbywrvnkgkSm
	 AXsy72AMfI9BHr30Wj3WHvo8Ore+K3XvdwoN6bQCrtdZqwy/0CyXHUcOJoq0C7ou2HA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=durbhasigurukulam.com;
	spf=pass smtp.mailfrom=durbhasigurukulam.com;
	dkim=pass header.d=durbhasigurukulam.com header.i=@durbhasigurukulam.com header.a=rsa-sha256 header.s=mail2 header.b=w+G5ZwWC;
	arc=none smtp.remote-ip=104.168.38.165
Received: from mail.durbhasigurukulam.com (mail.durbhasigurukulam.com [104.168.38.165])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCB24606A338;
	Mon, 14 Dec 2026 11:28:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCB24606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=durbhasigurukulam.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=durbhasigurukulam.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=durbhasigurukulam.com header.i=@durbhasigurukulam.com header.a=rsa-sha256 header.s=mail2 header.b=w+G5ZwWC
DKIM-Signature: v=1; a=rsa-sha256; s=mail2; d=durbhasigurukulam.com; c=relaxed/relaxed;
	h=MIME-Version:Content-Type:Message-ID:Date:Subject:To:From; t=1797247702; bh=
	xz9SXCyit5/C/PtnrRktbRl4LSyKNMmtna8t+pIq890=; b=w+G5ZwWCVwsDy2GyqXjrw1r7nVE
	r1YV8gZMwqFxrZf80NqM4hrfDArlT0EirzR2+NDBnnlMkuUzQZu4pap+osTH/mgavRCesgsDgOK
	5xhmdHUI2RK7mXn/K36Jz+goS8ziDPaOsUeOgb5zKBTIyhjPwl9Usn068BCzpvplrh7d+hj13tY
	QXXQHk0NFP3GZCDa0kiEIxVhLXpyFYHWeD2sB5oGfeDr8wj7jSdCZBnS9hiOR6GEnoDQX8qk/s5
	0+wFa7L9MkgUzPlfXEGm5HDYOpnDXt/Xt01JrhIKgt9PcT5DQZbTJ8R8h+fLrWXpILqe7YZVJTX
	LDM0/jjU0l5PBjw==;
From: Vikas Kumawat <vikas@durbhasigurukulam.com>
To: Hans de Goede <hansg@kernel.org>,
 Ilpo =?utf-8?q?J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org,
 Vikas Kumawat <vikas@durbhasigurukulam.com>
Subject:
 [PATCH] platform/x86: hp-wmi: Add HP Victus 15-fb1xxx (board 8C30) support
Date: Mon, 14 Dec 2026 16:58:31 +0530
Message-ID: <179724771150.55090.3699610024239423995@durbhasigurukulam.com>
X-Mailer: dgpl-kernel-patch-sender/1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

The HP Victus 15 Gaming Laptop (15-fb1xxx, DMI board name 8C30) uses
the same WMI thermal profile and dual-fan configuration as other Victus-S
boards, but its DMI board name is missing from hp_wmi_feature_boards[].

Add DMI board name "8C30" mapped to victus_s_board_params so ACPI
platform_profile switching and Victus-S fan table / PWM controls are
enabled on this hardware.

Tested on Victus by HP Gaming Laptop 15-fb1xxx (board 8C30, BIOS F.03).

Signed-off-by: Vikas Kumawat <vikas@durbhasigurukulam.com>
---
 drivers/platform/x86/hp/hp-wmi.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/platform/x86/hp/hp-wmi.c b/drivers/platform/x86/hp/hp-wmi.c
index a1ebd75a5..39c437f32 100644
--- a/drivers/platform/x86/hp/hp-wmi.c
+++ b/drivers/platform/x86/hp/hp-wmi.c
@@ -305,6 +305,10 @@ static const struct dmi_system_id hp_wmi_feature_boards[] __initconst = {
 		.matches = { DMI_MATCH(DMI_BOARD_NAME, "8BD5") },
 		.driver_data = (void *)&victus_s_board_params,
 	},
+	{
+		.matches = { DMI_MATCH(DMI_BOARD_NAME, "8C30") },
+		.driver_data = (void *)&victus_s_board_params,
+	},
 	{
 		.matches = { DMI_MATCH(DMI_BOARD_NAME, "8C76") },
 		.driver_data = (void *)&omen_v1_board_params,
-- 
2.56.1

