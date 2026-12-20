Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797797853;
	b=AbwB4HX/UOxwqi59IU0/MOyA0Ky/a94uuBp7TNgX/uukDEZkLIvDiJA3yq+ji3jUFmb7
	 HmE8X9k6tZ3DuPyMFXLqJlRjeGAJN3NEFVYo8HNfyYoO/MBcWcX4082y6/vFzYJ/jEGbp
	 ONWvWZ5fN+Hd0v3PORCN2CTGGN++Py4S6Y7nIgptfpZqk93xVRPcEvF51K8ZCo3xxd7Os
	 9ZvAOWwD0PH5EVs9hq44qNczj39D4p0/99O3Xa0L/3sjiQON4GFTd10I3AqRNGazBrSRU
	 THzDPKJhiQhuPPw65+1ZYNLj0CFQ9aX6PCwIebsYE4kxjw3W1ANwr57mAblIp865RKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797797853;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=AYcdosGh2eHaNC9DBb4F/iSIzGbhNVNRiP4fFtb3G5E=;
	b=O9qfXtw1LHinGQEjlQZiawMlKQmve10eGERN2Fq1xSlCifuHuXdf4iXfMHADlhztdR6y
	 W3ZuWgm7ReeZZWtcjwIjs7H3RCMc2XIJ8cC5jZ/S/m6YdGiX1UMybSv1SuU/AJmyqMuXJ
	 34uPuKkwslt6TMgFtZjloinKjTtZLVJCdHwddW7vVa8qab5XidWXAoExiecOycljtTFaM
	 oDk/asr9nGCbQsk8kgsPIQjazaQQBYLmrFnha5iUE2aXD630hNMz9sDbkNW9WyRLfd5q1
	 NhK2paBktj4NNVd8KmIrZgDKsysXIgCs/YmlE1Wteo5eYhkEbVTQpi0XSH7OnTsRQ2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ghoul.dev;
	spf=pass smtp.mailfrom=ghoul.dev;
	dkim=pass header.d=ghoul.dev header.i=@ghoul.dev header.a=rsa-sha256 header.s=protonmail2 header.b=JJpxuFE7;
	arc=none smtp.remote-ip=109.224.244.22
Received: from mail-24422.protonmail.ch (mail-24422.protonmail.ch [109.224.244.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94EA6606A32F;
	Sun, 20 Dec 2026 20:17:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94EA6606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ghoul.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ghoul.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ghoul.dev header.i=@ghoul.dev header.a=rsa-sha256 header.s=protonmail2 header.b=JJpxuFE7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ghoul.dev;
	s=protonmail2; t=1797797850; x=1798057050;
	bh=AYcdosGh2eHaNC9DBb4F/iSIzGbhNVNRiP4fFtb3G5E=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=JJpxuFE78334/AHav7B8BDZU3H8yKgMwUFa6I8+8QXngO2fkd9YQL8j1kw4+bCnIf
	 UabS4ydGI55zk69qcsHKy/BUVK1j/iANgoTcfZJWyG23byxchTFztSBiy65RSbcNJR
	 1dt+xuZPdE2n9GAX0v/n2DFY8p4c5Mwa0V5B8PsKrkNFDlIwjvFPQrNMyRDxq0+N7u
	 Z3nFcJOthWg0Ndk+yHV6PYk3oGKtzefdns+CXDrWZnUVJFv08VgodP+7ksLUj7wWlC
	 kVWAdN1Dqyzypl46CVDT4Unnxmnglbnc/Fd/uZGc4Drm6/Ysp/AVJXT2RWOac+u69I
	 JX1VdPRjSFV4A==
Date: Sun, 20 Dec 2026 20:17:22 +0000
To: Corentin Chary <corentin.chary@gmail.com>, "Luke D. Jones" <luke@ljones.dev>, Denis Benato <denis.benato@linux.dev>, Hans de Goede <hansg@kernel.org>, =?utf-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
From: Ahmed Yaseen <yaseen@ghoul.dev>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, kernel@lists.opengamingcollective.org, asusctl@lists.opengamingcollective.org, Ahmed Yaseen <yaseen@ghoul.dev>
Subject: [PATCH 3/5] platform/asus: asus-armoury: add support for GA403UH
Message-ID: <20261221-asus-armoury-ppt-2026-12-v1-3-060c60965a68@ghoul.dev>
In-Reply-To: <20261221-asus-armoury-ppt-2026-12-v1-0-060c60965a68@ghoul.dev>
References: <20261221-asus-armoury-ppt-2026-12-v1-0-060c60965a68@ghoul.dev>
Feedback-ID: 177610485:user:proton
X-Pm-Message-ID: 0c983777efb489f62d608b0e30105dd725fdea37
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

Add TDP data for laptop model GA403UH.

Signed-off-by: Ahmed Yaseen <yaseen@ghoul.dev>
---
 drivers/platform/asus/asus-armoury.h | 32 ++++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)

diff --git a/drivers/platform/asus/asus-armoury.h b/drivers/platform/asus/a=
sus-armoury.h
index 4deb4a55e0b3..df5b1a1986ae 100644
--- a/drivers/platform/asus/asus-armoury.h
+++ b/drivers/platform/asus/asus-armoury.h
@@ -1504,6 +1504,38 @@ static const struct dmi_system_id power_limits[] =3D=
 {
 =09=09=09.requires_fan_curve =3D true,
 =09=09},
 =09},
+=09{
+=09=09.matches =3D {
+=09=09=09DMI_MATCH(DMI_BOARD_NAME, "GA403UH"),
+=09=09},
+=09=09.driver_data =3D &(struct power_data) {
+=09=09=09.ac_data =3D &(struct power_limits) {
+=09=09=09=09.ppt_pl1_spl_min =3D 15,
+=09=09=09=09.ppt_pl1_spl_max =3D 80,
+=09=09=09=09.ppt_pl2_sppt_min =3D 25,
+=09=09=09=09.ppt_pl2_sppt_max =3D 80,
+=09=09=09=09.ppt_pl3_fppt_min =3D 35,
+=09=09=09=09.ppt_pl3_fppt_max =3D 80,
+=09=09=09=09.nv_dynamic_boost_min =3D 0,
+=09=09=09=09.nv_dynamic_boost_max =3D 15,
+=09=09=09=09.nv_temp_target_min =3D 75,
+=09=09=09=09.nv_temp_target_max =3D 87,
+=09=09=09=09.nv_tgp_min =3D 55,
+=09=09=09=09.nv_tgp_max =3D 85,
+=09=09=09},
+=09=09=09.dc_data =3D &(struct power_limits) {
+=09=09=09=09.ppt_pl1_spl_min =3D 15,
+=09=09=09=09.ppt_pl1_spl_max =3D 35,
+=09=09=09=09.ppt_pl2_sppt_min =3D 25,
+=09=09=09=09.ppt_pl2_sppt_max =3D 35,
+=09=09=09=09.ppt_pl3_fppt_min =3D 35,
+=09=09=09=09.ppt_pl3_fppt_max =3D 65,
+=09=09=09=09.nv_temp_target_min =3D 75,
+=09=09=09=09.nv_temp_target_max =3D 87,
+=09=09=09},
+=09=09=09.requires_fan_curve =3D true,
+=09=09},
+=09},
 =09{
 =09=09.matches =3D {
 =09=09=09DMI_MATCH(DMI_BOARD_NAME, "GA403UI"),

--=20
2.56.1


