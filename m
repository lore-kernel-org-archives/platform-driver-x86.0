Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797837780;
	b=4+nXX9p/Lia7teQzvuUoSgz1pL5DfC9GEpBFu/1i3U3KEbiV+8UWX8PsqggDAKMdifLf
	 9SjMWmnj1kk/A57mPTSgrcbiak/oqCDl4TsVDTpJ8Q6YOW0kOf4Z74AA1H/4/euDmskXv
	 ey8DUuUeAusVRMg7xBE94eB7IJ1nzEIiuXoDbGrZTuG9ropZNHMxOfu9J18On/R/fRYn3
	 p6O8ZdnQm8Zyeonv16modzMqz9FjKgJMJDk7B/ubI/vRuIoe6gNWCTlMUmPdUD3cvEr8I
	 WgbXzxamBUHKqepo9lfUYeCEyO5SkofZv7F68IPZws/EyMgA7+9SVLn2ISImZGVgX3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797837780;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=VQQ5Ef2HkJmpJ+CT7S4zfRXDnwSpHFgpStFkrBht6G0=;
	b=GhA+pTRZ7FAgEMHRPl1ZbEl5i2/6eurc9dBGso5h+Z4nWZbjShis+13R2pXtLRzKtYRE
	 xO3vTUrcYbII1kTitMJBYR9+nVr6+344n8tYl3UgIjV4TZCIPYPTziAISGGGu+XrHiKym
	 tqCw8SCwEkFQLa9CQz8m18AMAPLSME1RzSV9JpdO3f+IckmiSLNWDbA9mqh0RYkX75yXc
	 12Scqj+KMemgt+SjOjgmmnCl9hHNJ9anvWBrojxYOexkYAFVSS3Tk2/Lo0IalS9/FYBTC
	 2p2/7t5ifXaDrOxH7JskCUtL24UpjAjiry6Ld+bloTcUArJOIPTCV+5ZF7fOEG63Wmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ghoul.dev;
	spf=pass smtp.mailfrom=ghoul.dev;
	dkim=pass header.d=ghoul.dev header.i=@ghoul.dev header.a=rsa-sha256 header.s=protonmail2 header.b=pT6qjd5t;
	arc=none smtp.remote-ip=185.70.43.20
Received: from mail-4320.protonmail.ch (mail-4320.protonmail.ch [185.70.43.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01EBB606A333
	for <platform-driver-x86@vger.kernel.org>; Mon, 21 Dec 2026 07:22:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01EBB606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ghoul.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ghoul.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ghoul.dev header.i=@ghoul.dev header.a=rsa-sha256 header.s=protonmail2 header.b=pT6qjd5t
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ghoul.dev;
	s=protonmail2; t=1797837775; x=1798096975;
	bh=VQQ5Ef2HkJmpJ+CT7S4zfRXDnwSpHFgpStFkrBht6G0=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=pT6qjd5tztZHxrVD29IbG7/KKKxBUxTtSia7iO6Gvpe17WuABQOrdYnVMa4lYcpZm
	 cPzo3VUiuUyZ6d3u6PiFd6A35p+JMF/wEM6DvzeCFfLy0LB2DChcRF6A9yGYhUFcIB
	 mA0rqdCO2/IJ0UinScP9d7n9JV1npMHi2WqLKBieHQ52aX5kVOx2Qqd1y0WhU9MNs7
	 y/zslz8M0ybTQBoyOYnRTB/7hE6iLHqytoVhK0Xj7IcxdnZk2JlMjWFAUhGLn4wZtY
	 Tc4ZADSKzoqS5GZz7MdhTzhL8hTJ9HWXfT2VW6LIne+O5D0h22bOftemx6JCRjEzkT
	 r+mBm2mRsSt7g==
Date: Mon, 21 Dec 2026 07:22:50 +0000
To: Corentin Chary <corentin.chary@gmail.com>, "Luke D. Jones" <luke@ljones.dev>, Denis Benato <denis.benato@linux.dev>, Hans de Goede <hansg@kernel.org>, =?utf-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
From: Ahmed Yaseen <yaseen@ghoul.dev>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, kernel@lists.opengamingcollective.org, asusctl@lists.opengamingcollective.org, Ahmed Yaseen <yaseen@ghoul.dev>
Subject: [PATCH] platform/x86: asus-armoury: add TGP limits for FA401UM
Message-ID: <20261221-asus-armoury-fa401um-tgp-v1-1-b288fa32b9b0@ghoul.dev>
Feedback-ID: 177610485:user:proton
X-Pm-Message-ID: a7d076dc30b7e3bf3a9eea30a59091c27149c867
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

Add missing TGP limits for laptop model FA401UM.

Fixes: c55b84fa567e ("platform/x86: asus-armoury: add support for FA401UM")
Signed-off-by: Ahmed Yaseen <yaseen@ghoul.dev>
---
 drivers/platform/x86/asus-armoury.h | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/platform/x86/asus-armoury.h b/drivers/platform/x86/asu=
s-armoury.h
index 331c3bddf013..419ee41f1fca 100644
--- a/drivers/platform/x86/asus-armoury.h
+++ b/drivers/platform/x86/asus-armoury.h
@@ -491,6 +491,8 @@ static const struct dmi_system_id power_limits[] =3D {
 =09=09=09=09.nv_dynamic_boost_max =3D 15,
 =09=09=09=09.nv_temp_target_min =3D 75,
 =09=09=09=09.nv_temp_target_max =3D 87,
+=09=09=09=09.nv_tgp_min =3D 55,
+=09=09=09=09.nv_tgp_max =3D 95,
 =09=09=09},
 =09=09=09.dc_data =3D &(struct power_limits) {
 =09=09=09=09.ppt_pl1_spl_min =3D 25,

---
base-commit: 561661eadfca683c1d32746dbca951c60708cf75
change-id: 20261221-asus-armoury-fa401um-tgp-9a88207a084a

Best regards,
-- =20
Ahmed Yaseen <yaseen@ghoul.dev>


