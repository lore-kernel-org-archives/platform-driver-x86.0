Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797797869;
	b=CRfjg6n1lWC5XT6Iskdcf85EOKT+NsqkfbQbZk90/xt3JrRLKSgGlDpNfOxXV8LvtGxT
	 dkvMAXaqpX4MbSOKzZHhuhzRUVeWWpY4T3f5aFp4Lp5B8I86CzITaLe3ShnH2Tnxue0Ss
	 UahIWSJFxwwiuMjvqj9TtT9rpPMCBcV1qzS5xCY1xZ3g5M/t6n+q/BBKI8VS7Ik9s6hle
	 cMKZSm9EuhdyVutu9zyN1IzwBFnYkDS7tIhWvvZoClk5VbBspf0s/oqJ7o9A0+sITc9sm
	 +DF+j0YEDYhy+yVf1UIvI1XSjFvo8p1nSQ03xk+I7vIJE9s4fRRuix4gJJdVjwDT3ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797797869;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=1WIoFSnvUlRy/h4HCrhe4hH3wIQqwQWoE4vC97eGgiE=;
	b=kcliRzBVDCyT7Ym4bQzYhyRHvDoahpQiCBM/Uhcq/OGDwzMYgfUJ6zvM5B7xclgQ/TV2
	 pPpk35LBdv/llhJJSzFidJVm0kIB+Q9wX4dP4XEgTH2xdjftQoHKKkL1dQFTw6sfDs+sh
	 1+cOl+lnQUdyHQave1yzxmqHHIS/S6fitwsMYfNFjOWiTQoOyOttcP90FMXF+eSIFyiCH
	 ZiUojBY3pnnSy51ImXqmlTZRTAkKHTXL94XoCQ4TESfujeuIV99FPF+pa+0cT6338XieU
	 iIVVFkj1V/iHnwFujoiVCMWE1mUIoqIuZX8qHbvu9g1GVOXtcG6Fo7007gWR4F5ZDdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ghoul.dev;
	spf=pass smtp.mailfrom=ghoul.dev;
	dkim=pass header.d=ghoul.dev header.i=@ghoul.dev header.a=rsa-sha256 header.s=protonmail2 header.b=oJ80RMg7;
	arc=none smtp.remote-ip=185.70.43.18
Received: from mail-4318.protonmail.ch (mail-4318.protonmail.ch [185.70.43.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEDFF606A31A;
	Sun, 20 Dec 2026 20:17:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEDFF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ghoul.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ghoul.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ghoul.dev header.i=@ghoul.dev header.a=rsa-sha256 header.s=protonmail2 header.b=oJ80RMg7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ghoul.dev;
	s=protonmail2; t=1797797867; x=1798057067;
	bh=1WIoFSnvUlRy/h4HCrhe4hH3wIQqwQWoE4vC97eGgiE=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=oJ80RMg7dVcpwnUEccOWyWqXBjtGYe7odjRvxCssW92ve+WxfW5Qxgy4bBKlv+Ct0
	 qWu25jOAleha1s3tmS2l+u33chg2s5MWH4C3CNdSg2Ov7RFUMqxvYsxfX9ooxcQfYz
	 95+r9meObNKqBZdFQQbK1oQzQ2X3NBq9CryJh8GZNXgRKeMv8b2cvZ0n+85L6tCA3f
	 JloOzfNY0k8SNHTI1pOux7yMOv3kISGShC09H1J3Z+tw0ksE72n5g1B5eOmaa1KrmO
	 SbkHAg+GfPBBscgPUYFaKNxEe3IHYXDwjNA2n1vBETFWRTuc11MwLIdOq96BKgEySS
	 O9ADmPbIoDg9w==
Date: Sun, 20 Dec 2026 20:17:39 +0000
To: Corentin Chary <corentin.chary@gmail.com>, "Luke D. Jones" <luke@ljones.dev>, Denis Benato <denis.benato@linux.dev>, Hans de Goede <hansg@kernel.org>, =?utf-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
From: Ahmed Yaseen <yaseen@ghoul.dev>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, kernel@lists.opengamingcollective.org, asusctl@lists.opengamingcollective.org, Ahmed Yaseen <yaseen@ghoul.dev>
Subject: [PATCH 5/5] platform/asus: asus-armoury: add support for G615LW
Message-ID: <20261221-asus-armoury-ppt-2026-12-v1-5-060c60965a68@ghoul.dev>
In-Reply-To: <20261221-asus-armoury-ppt-2026-12-v1-0-060c60965a68@ghoul.dev>
References: <20261221-asus-armoury-ppt-2026-12-v1-0-060c60965a68@ghoul.dev>
Feedback-ID: 177610485:user:proton
X-Pm-Message-ID: 9012e772ba9cbf2972768f6921fa15895549691c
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

Add TDP data for laptop model G615LW.

Signed-off-by: Ahmed Yaseen <yaseen@ghoul.dev>
---
 drivers/platform/asus/asus-armoury.h | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/drivers/platform/asus/asus-armoury.h b/drivers/platform/asus/a=
sus-armoury.h
index 674af204e303..f8cace559b79 100644
--- a/drivers/platform/asus/asus-armoury.h
+++ b/drivers/platform/asus/asus-armoury.h
@@ -2644,6 +2644,35 @@ static const struct dmi_system_id power_limits[] =3D=
 {
 =09=09=09.requires_fan_curve =3D true,
 =09=09},
 =09},
+=09{
+=09=09.matches =3D {
+=09=09=09DMI_MATCH(DMI_BOARD_NAME, "G615LW"),
+=09=09},
+=09=09.driver_data =3D &(struct power_data) {
+=09=09=09.ac_data =3D &(struct power_limits) {
+=09=09=09=09.ppt_pl1_spl_min =3D 28,
+=09=09=09=09.ppt_pl1_spl_def =3D 140,
+=09=09=09=09.ppt_pl1_spl_max =3D 175,
+=09=09=09=09.ppt_pl2_sppt_min =3D 28,
+=09=09=09=09.ppt_pl2_sppt_max =3D 175,
+=09=09=09=09.nv_temp_target_min =3D 75,
+=09=09=09=09.nv_temp_target_max =3D 87,
+=09=09=09=09.nv_dynamic_boost_min =3D 5,
+=09=09=09=09.nv_dynamic_boost_max =3D 25,
+=09=09=09=09.nv_tgp_min =3D 80,
+=09=09=09=09.nv_tgp_max =3D 150,
+=09=09=09},
+=09=09=09.dc_data =3D &(struct power_limits) {
+=09=09=09=09.ppt_pl1_spl_min =3D 25,
+=09=09=09=09.ppt_pl1_spl_max =3D 55,
+=09=09=09=09.ppt_pl2_sppt_min =3D 25,
+=09=09=09=09.ppt_pl2_sppt_max =3D 70,
+=09=09=09=09.nv_temp_target_min =3D 75,
+=09=09=09=09.nv_temp_target_max =3D 87,
+=09=09=09},
+=09=09=09.requires_fan_curve =3D true,
+=09=09},
+=09},
 =09{
 =09=09.matches =3D {
 =09=09=09DMI_MATCH(DMI_BOARD_NAME, "G634J"),

--=20
2.56.1


