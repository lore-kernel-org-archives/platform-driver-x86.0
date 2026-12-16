Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797438453;
	b=ctnLla6JYZrWWXSAelep338I9ofiQRDCy0OvGO6oBL3wiC4NK4vOGrOObS304et/NPfn
	 mOU90mwvUlkgVxWcTwu+6HQ6YCc9WKikCA/F9/4PlePfq7Xu4w47GIRwdBw2Cg1fQHHYt
	 GUXEBM9zzojo7EAXAw/w59ATbG8MsaEcP5nLZeM+rq9eUndzzmGVTfMDg4lRLUOpUq0mF
	 wlC8tHQrSURkaqEIxO9n/AjhVGZ/BCKsJeIpZHZMLhJlotG/PiYwY/JhHUltpKl2Je/fy
	 qVqKyqs2O4YDiFzTCoULZqi9gxiCR3TeVHCH1L401XEbWjKcyszY3EG5Pl2zT2dzByw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438453;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GphsnA5+ZeokzdQJ7sD1uisocJkKfo0lB7oYH0WR4/g=;
	b=OzEVA/5vmqHqgKMBIIT0AiDhqVsAfCLiQa94lktMVoa/qNCba4w9ZD7pTvoU+FROzQ90
	 M4Q8Hs36HTED8xmzMe7Jsn061d93TZsjj8JltEUZEYLQwx5pOorKBMq1GJSpMThzr3ZJa
	 5/9xSg98jl+dmr2clvf5Q/GTszXhzq95LGc1VRqQqj+tzVp9DKwLowPcUiDhUln7Ev46j
	 wOyvbcDw+MB8XkzmJAhFW85z2KNZu2BvU8jBMHNiK6masLYGSRbYj3XM4TRkFxCOBouKc
	 ncZl/EFR0rFFZf7ylBH6MK9QdQ5JbjVgo0J/fXItXwCUMco02j+aRSMgqsTb57SQxqg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HvnImhs4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CE35606A31D;
	Wed, 16 Dec 2026 16:27:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HvnImhs4
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797438452;
	b=2z9OUgd3OE5CU5aDic6v3HlYoE6XIfJ2OPNS1Q5JdlMfUr3Qfe8zf5/LQaE/+pBvSAqv
	 +HgxXUwgykIQ75ic9hlCsDRq4Y9+ZYzdcARw/ohxozyZulummebr3TorYPM0dUdqFNni8
	 UYTqgb4IulrTgBbfEwe63RQlm7KMESLoEmwBSEWgzTrmoZe1Zjj31zQWiVkrux9LO0vXy
	 WDYtKRQP0/PQYavIOYhWN3gT+jQeONIW7T/dlAm+lvT/q4/zi8iuG5cEG8s8Eamph+7T0
	 cupAF2kieE1QZADUzzGOwP4Q3YUphCBGYYF6nSwkDPDIXEmmrs/7k8Zj3JBZhfuAXkQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797438452;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GphsnA5+ZeokzdQJ7sD1uisocJkKfo0lB7oYH0WR4/g=;
	b=sFEFIr7SkhrADbOfZTDXPT4v9k0WCvqoiql96RC8H8KCQsv5tk9G3tNbxJfsMG7A0mdj
	 nvEVcOFUibNy9h8GSpoldZ5eKyiTneyjfWm/WuGHDMZMRhc8EPw2s8jwqKzmKax3DDAdF
	 uxTw0YoRmpOpkPcUfAieEwVVsF1UIKPGY5bZJBD5OATHnhL4sEGfDpjH1VmGA1Zbo6033
	 AEk4QFiYHpY8H2SJx7fYWEC4P4nG/T7aFsuH4epT6QTTiZMC3nB2KPMmew0GcR3D3DgMg
	 smQfCBW8QLWE/zEl14dj9k4cGbSXro7pNtEkDeaL9aMbUP1K1D0hNYKIF+Co0KCYqAg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4F3231F01565;
	Wed, 16 Dec 2026 16:27:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797438452;
	bh=GphsnA5+ZeokzdQJ7sD1uisocJkKfo0lB7oYH0WR4/g=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=HvnImhs41iYW7RqxzjlwbyqWivEJgsp2dysPX//KPnwDlV8fzZC/bwWol97F7ikGT
	 IfYTapGcAHE71Fuh7cKQO3CfSS7HK0owA1MJBpt4ZAsuLMrnULip3r1YCHFrHPGVaj
	 539nE6UV4Mhn7Ap7wcB4wQ/E2CaSXrlI0tWnHD5nVT4XF0p0FqHfG1kuiOd1ymt/FN
	 2utUnCGRYxpBoZ5MkS99VBJHf40E4rpEt0Acs/EXt0r2/TXAz2tYgRdxtqLFRyU6cj
	 BzqsF5KseRLZbR1QbylF8QuRlj9Rli65a/rXa9LKir6vR11k82NZ139/gc9EgU5JlA
	 J/cNwp2PXcGOg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9F28A54789;
	Wed, 16 Dec 2026 16:27:31 +0000 (UTC)
From: =?utf-8?q?Kutluk_Ka=C4=9Fan_T=C3=BCrkay_via_B4_Relay?= <devnull+qaghan.proton.me@kernel.org>
Date: Wed, 16 Dec 2026 19:26:28 +0300
Subject: [PATCH] platform/x86: acer-wmi-battery: Add Predator PHN16-73 to
 health mode table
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
Message-Id: <20261216-phn16-73-acer-wmi-battery-v1-1-25bda1318cb2@proton.me>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMwQrCMBCE4Vcpe3bBpFitryIekjixKxjLJmpL6
 bsb9TLwHeZfKEMFmY7NQoqXZHmkCrNpKAwuXcFyqSa7tZ2xpuNxSHX3LbsA5fdd2LtSoDP72Ia
 D6XfofaT6HxVRpl/7dP47P/0NoXyDtK4fOgct/X0AAAA=
X-Change-ID: 20261216-phn16-73-acer-wmi-battery-bf3c8195e9bf
To: Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Frederik Harwath <frederik@harwath.name>, 
 Jelle van der Waa <jelle@vdwaa.nl>, 
 =?utf-8?q?Kutluk_Ka=C4=9Fan_T=C3=BCrkay?= <qaghan@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1180; i=qaghan@proton.me;
 h=from:subject:message-id;
 bh=UjHl42x6+dTjM/QOdsOO+BFilLzKyLOqSbIQimKdT+U=;
 b=owGbwMvMwCWm+1L2RKR8znbG02pJDNlKu1/eYZvDKGcuH3bx5lzhYAGRR5mVx87d/c15yMJ+7
 X5VmxXZHaUsDGJcDLJiiizWOZ9P9STN+tbNss8DZg4rE8gQBi5OAZjIQ12G/45Joqlb4m+7fEmJ
 Srkv6MboLlSlExfl1qCe9v78P36nRQz/9Gau2uLScMHTILbdn7N6j4wBzyP7zcqMe0T7b17N05r
 ECQA=
X-Developer-Key: i=qaghan@proton.me; a=openpgp;
 fpr=3B6CF3CA8C629AF68B04BE482DE91DC8591F6CB7
X-Endpoint-Received: by B4 Relay for qaghan@proton.me/default with
 auth_id=1900
X-Original-From: =?utf-8?q?Kutluk_Ka=C4=9Fan_T=C3=BCrkay?= <qaghan@proton.me>
Reply-To: qaghan@proton.me
Content-Transfer-Encoding: 8bit

From: Kutluk Kağan Türkay <qaghan@proton.me>

Add the Acer Predator PHN16-73 to the DMI table for the battery health mode
to work without the force module parameter.

Tested on a PHN16-73 (BIOS V1.28): switching between Long_Life and
Standard stops and resumes charging above 80% as expected.

Signed-off-by: Kutluk Kağan Türkay <qaghan@proton.me>
---
 drivers/platform/x86/acer-wmi-battery.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/platform/x86/acer-wmi-battery.c b/drivers/platform/x86/acer-wmi-battery.c
index f49e85a66..f74d516e2 100644
--- a/drivers/platform/x86/acer-wmi-battery.c
+++ b/drivers/platform/x86/acer-wmi-battery.c
@@ -381,6 +381,12 @@ static const struct dmi_system_id acer_wmi_battery_health_mode_table[] __initcon
 			DMI_MATCH(DMI_PRODUCT_NAME, "Predator PHN16-71"),
 		},
 	},
+	{
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Acer"),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Predator PHN16-73"),
+		},
+	},
 	{
 		.matches = {
 			DMI_MATCH(DMI_SYS_VENDOR, "Acer"),

---
base-commit: e3a6a03b2eae1417a60aaf995e16191c47390ac5
change-id: 20261216-phn16-73-acer-wmi-battery-bf3c8195e9bf

Best regards,
--  
Kutluk Kağan Türkay <qaghan@proton.me>


