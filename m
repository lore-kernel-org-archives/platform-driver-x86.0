Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.121
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796280377;
	b=rmWr6ydI5zuCWxipSo76AFIgNOT5jaYF4FT4I1PREEbqhuMOWlgusrYqOhCntBr/EvLY
	 OpXYnyLATAV1TvFaGjvY9Rf+7zdqcvZgWKERoiXiOUJrxBw6b4jatrBR3nkhs/BgXdSHo
	 WJPvmGyee7xCtdeNf3B2z7T8pdlqK1rmFkGiMo3SzQyS79sDu0tUFOyOkItbxdni9u5Z/
	 huad1WN2L7Q5U0poPEB2A6oP6y6yFYk9J6ntikzQxPkCiQJX9TAaR11L+OrR2H47ShIIS
	 Gpyzr62PUyfFju/VkBfkSchpm95lAMyuNGzQHj9AbBaCzAMob/altoOjgLCUGjqTUdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796280377;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=6cIzkkltnZp13bpSH7qfiht6O2+EiFahkF1kXO/oqEE=;
	b=AEVPcx92Ov0N6efkTBmLvn/FHwwLBMuqUxvYJB4/bT4bSTpF9/87ewu9q2h0DeYtNNsX
	 734DlnayGuVMew57s84meDlvDci6OuLgqWtnOz1uRc/Jfg3JN35T0dJML7eHWXWHUPnXm
	 FGXKYdsPpM1VlmyaCjKhArzGvq0PDv88/dPpGSooyN36XpLJMWyQilry4Kk6Yxyqa8OA2
	 JTOt42FTAw2jcFFpgTsC4sGYZc6GotZXSBFMbbUtj3ovIhIjEF377i7r8pjl15/riD/Yi
	 RVyaldNoSdCn6nZBJnOyzFJqCQtMSj4dNeiw7exV/RaW7oEXcUMDzzxz6A7rJ+w3nfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pm.me;
	spf=pass smtp.mailfrom=pm.me;
	dkim=pass header.d=pm.me header.i=@pm.me header.a=rsa-sha256 header.s=protonmail3 header.b=lOAOqTk2;
	arc=none smtp.remote-ip=109.224.244.121
Received: from mail-244121.protonmail.ch (mail-244121.protonmail.ch [109.224.244.121])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C325B606A322
	for <platform-driver-x86@vger.kernel.org>; Thu,  3 Dec 2026 06:46:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C325B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pm.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pm.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pm.me header.i=@pm.me header.a=rsa-sha256 header.s=protonmail3 header.b=lOAOqTk2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pm.me;
	s=protonmail3; t=1796280373; x=1796539573;
	bh=6cIzkkltnZp13bpSH7qfiht6O2+EiFahkF1kXO/oqEE=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=lOAOqTk2QOd02Z9PcbP9Dqfr6b6szEwiW/MagZe1zEopykfNWGfbmpiukXSmh3lLR
	 2DO5aLu/lDzcOiGqhRGk+VDLJVc5cHYbDVbGa8u+bqxKE1bpcuTJOYVmh6Csym3CTb
	 0M6OBff3MgEXGUB/JbCdSw/pq+uNEQePWWwAByJLyZXNNT2RVj2kEUTb1trdx6MoNX
	 Gte2XlYqwZ5A4MN07EOFyUmLkiSw8bZ52yFiSIwl90Tg5mR5tV16gDdFYj/i0Oz96A
	 1xSPae4pKbHgibNIrRR2DEXGdarSjem/xFMKwUQbvNa1lqNpSyCTcwxyqfkFRXpBeC
	 iAULLR0tjjBVQ==
Date: Thu, 03 Dec 2026 06:46:10 +0000
To: Maximilian Luz <luzmaximilian@gmail.com>, Hans de Goede <hansg@kernel.org>, =?utf-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
From: Sergey Lebedev <lsa.uz@pm.me>
Cc: Andre Gilerson <andre.gilerson@gmail.com>, platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH] platform/surface: gpe: Add support for Surface Pro 11 with Intel
Message-ID: <20261203064605.32265-1-lsa.uz@pm.me>
Feedback-ID: 113843758:user:proton
X-Pm-Message-ID: 071a785e9e050220da1ad65482902684193779b8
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

Add the lid GPE used by the Surface Pro 11th Edition with Intel. Its
_L2E handler notifies LID0; without this entry the tablet does not wake
from suspend when the Type Cover is opened.

Andr=C3=A9 Gilerson found this GPE first and carries the same entry in his
linux-surface kernel:
https://github.com/AndreGilerson/linux-surface-kernel/commit/c0c80569eaa0

Signed-off-by: Sergey Lebedev <lsa.uz@pm.me>
---
Tested on the Surface Pro for Business 11th Edition with Intel, Ubuntu
7.0.0-44 with surface_gpe from v7.0 plus this entry. The SAM's own wake
sources were disabled for the test, so only the GPE could wake it.
Without the entry, opening the cover did not wake it from s2idle,
although gpe2E counted. With it, the open woke it: "Triggering wakeup
from IRQ 9", "ACPI non-EC GPE wakeup".

Tool use, per Documentation/process/generated-content.rst (Assisted-by
tags in commits were dropped in 7.4-rc1):

* My contributions to this series were prepared with Claude Code
  (claude-opus-5-5); work by others in it is their own.
* This replaces any Assisted-by tags in earlier versions.

 drivers/platform/surface/surface_gpe.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/drivers/platform/surface/surface_gpe.c b/drivers/platform/surf=
ace/surface_gpe.c
index 60c19283c79..04de8644102 100644
--- a/drivers/platform/surface/surface_gpe.c
+++ b/drivers/platform/surface/surface_gpe.c
@@ -27,6 +27,11 @@ static const struct property_entry lid_device_props_l17[=
] =3D {
 =09{},
 };
=20
+static const struct property_entry lid_device_props_l2E[] =3D {
+=09PROPERTY_ENTRY_U32("gpe", 0x2E),
+=09{},
+};
+
 static const struct property_entry lid_device_props_l4B[] =3D {
 =09PROPERTY_ENTRY_U32("gpe", 0x4B),
 =09{},
@@ -192,6 +197,15 @@ static const struct dmi_system_id dmi_lid_device_table=
[] =3D {
 =09=09},
 =09=09.driver_data =3D (void *)lid_device_props_l4B,
 =09},
+=09{
+=09=09.ident =3D "Surface Pro 11 (Intel)",
+=09=09.matches =3D {
+=09=09=09DMI_EXACT_MATCH(DMI_SYS_VENDOR, "Microsoft Corporation"),
+=09=09=09DMI_EXACT_MATCH(DMI_PRODUCT_NAME,
+=09=09=09=09=09"Surface Pro for Business 11th Edition with Intel"),
+=09=09},
+=09=09.driver_data =3D (void *)lid_device_props_l2E,
+=09},
 =09{ }
 };
=20
--=20
2.54.0


