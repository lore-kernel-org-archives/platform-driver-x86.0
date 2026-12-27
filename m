Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798378738;
	b=0qb0pt0koyuP7eQ2p7IhrdWc/MlwU4sWKeHtWrHJJiYGBUlTZkV0MDS7GIHUdwzJ5jaN
	 kxI+QWJyLgO2SV4qTJV1kVxB9QLz3HFIPw94vxeXnlgFJgf1JPCC7g1HgsEsPpTfOOgd5
	 nUA39y6cPBfcnVbrhKz+JQ8NMWFoyC+O7fRgel8wQuwyV3xNmc3Ex6evJqivbYDDsxayp
	 OVqFG9BjO1E33stX76rLWtcXvk2CJGUKaIW9o3R+GgwKTSCxb25D8WD/6/bow3bqFRCTz
	 WA27MLMLIuCoeGIkuUJwuKjyI62znOIDakcXJpRr6atke1fS0fcUTnnCxYEv7NvVyXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798378738;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=prnxCCqnsFBhW9lEismbDjj7oUyC+O0Fw5yOAPIbRgA=;
	b=Yr5Z9B6zBu3nIJzVe9Em9aIw/6sJHelYcHe+oQ8+1QVy6x0RORsAx6qm0TIjMqN95EYp
	 ZZG6hTNfHWreqIss+3g01PFSKZsQy4Inaw5AvIiIFS7sLL57TEPRwEDrzDB7ZuJXSJvCB
	 pVzVCnF9Po0aIs1PCVtkSFDzdr3/bYxvC+Zoaq7yo8G1IVBgeYUJBDu7wh2cOInvHsND9
	 UNJmSr6Vr3qg+jSYf6gdPkUeOvogNfY7FGJ5JyGakL1+NVBEUTTIEhhfJZWSFVlm3r3pX
	 JkF/Xcgoc1op2W2Ev/wZzfn7KWU4QuGR4pRIEz+8yCmnVAmw18RIo8+ItSFjrusJp6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ghoul.dev;
	spf=pass smtp.mailfrom=ghoul.dev;
	dkim=pass header.d=ghoul.dev header.i=@ghoul.dev header.a=rsa-sha256 header.s=protonmail2 header.b=EqCup8iM;
	arc=none smtp.remote-ip=79.135.106.116
Received: from mail-106116.protonmail.ch (mail-106116.protonmail.ch [79.135.106.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BC54606A32E;
	Sun, 27 Dec 2026 13:38:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BC54606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ghoul.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ghoul.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ghoul.dev header.i=@ghoul.dev header.a=rsa-sha256 header.s=protonmail2 header.b=EqCup8iM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ghoul.dev;
	s=protonmail2; t=1798378735; x=1798637935;
	bh=prnxCCqnsFBhW9lEismbDjj7oUyC+O0Fw5yOAPIbRgA=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=EqCup8iM/sBBYOTbNsSAYuMh3DCgsaLF2L8la7yUjviOYi3XL+bivcgsNskp3918f
	 DVyPtsqhhnq0go6p2LdrrJJcuUl+nlPX9gYu6VQVGLQHoSwJaqCGNsxYSK6MJ2u4da
	 Tm3lVQQFffwomBuE1yjlw26pWOZrGn17iLE30msriKE1Pe04+NopjPtJwujOC+7jJr
	 9TI71fmTvPvyXIWLaD25ihUbNfuHeTzHbC7n+DwhUuuoHZFzz+VAr8SitzPVdPsaum
	 Ry6xp0C8/K0quZWX7PP5gimTC1yFviuIPf7oeggEeIO3j+Ea6B1450lXe9NtIcHl75
	 Tqij0REDKrR+A==
Date: Sun, 27 Dec 2026 13:38:48 +0000
To: Corentin Chary <corentin.chary@gmail.com>, "Luke D. Jones" <luke@ljones.dev>, Denis Benato <denis.benato@linux.dev>, Hans de Goede <hansg@kernel.org>, =?utf-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
From: Ahmed Yaseen <yaseen@ghoul.dev>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, kernel@lists.opengamingcollective.org, asusctl@lists.opengamingcollective.org, Ahmed Yaseen <yaseen@ghoul.dev>
Subject: [PATCH 2/2] platform/asus: asus-armoury: add power limits quirk for GU405AP
Message-ID: <20261227-asus-armoury-gu405ap-fx608jmi-v1-2-606b320b946f@ghoul.dev>
In-Reply-To: <20261227-asus-armoury-gu405ap-fx608jmi-v1-0-606b320b946f@ghoul.dev>
References: <20261227-asus-armoury-gu405ap-fx608jmi-v1-0-606b320b946f@ghoul.dev>
Feedback-ID: 177610485:user:proton
X-Pm-Message-ID: c098f5cb04bd51f329d3ab17e0dc060760a17e96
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

Add power limits for the ASUS ROG Zephyrus G14 (2026) GU405AP. The
limits are taken from the device's ThrottleGear XML.

Link: https://github.com/OpenGamingCollective/asusctl/issues/124
Signed-off-by: Ahmed Yaseen <yaseen@ghoul.dev>
---
 drivers/platform/asus/asus-armoury.h | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/drivers/platform/asus/asus-armoury.h b/drivers/platform/asus/a=
sus-armoury.h
index 3bf0e4910216..f9cf9134ef77 100644
--- a/drivers/platform/asus/asus-armoury.h
+++ b/drivers/platform/asus/asus-armoury.h
@@ -1788,6 +1788,31 @@ static const struct dmi_system_id power_limits[] =3D=
 {
 =09=09=09.requires_fan_curve =3D true,
 =09=09},
 =09},
+=09{
+=09=09.matches =3D {
+=09=09=09DMI_MATCH(DMI_BOARD_NAME, "GU405AP"),
+=09=09},
+=09=09.driver_data =3D &(struct power_data) {
+=09=09=09.ac_data =3D &(struct power_limits) {
+=09=09=09=09.ppt_pl1_spl_min =3D 40,
+=09=09=09=09.ppt_pl1_spl_max =3D 75,
+=09=09=09=09.ppt_pl2_sppt_min =3D 55,
+=09=09=09=09.ppt_pl2_sppt_max =3D 90,
+=09=09=09=09.nv_dynamic_boost_min =3D 0,
+=09=09=09=09.nv_dynamic_boost_max =3D 15,
+=09=09=09=09.nv_temp_target_min =3D 75,
+=09=09=09=09.nv_temp_target_max =3D 87,
+=09=09=09},
+=09=09=09.dc_data =3D &(struct power_limits) {
+=09=09=09=09.ppt_pl1_spl_min =3D 33,
+=09=09=09=09.ppt_pl1_spl_max =3D 35,
+=09=09=09=09.ppt_pl2_sppt_min =3D 42,
+=09=09=09=09.ppt_pl2_sppt_max =3D 53,
+=09=09=09=09.nv_temp_target_min =3D 75,
+=09=09=09=09.nv_temp_target_max =3D 87,
+=09=09=09},
+=09=09},
+=09},
 =09{
 =09=09.matches =3D {
 =09=09=09DMI_MATCH(DMI_BOARD_NAME, "GU603Z"),

--=20
2.56.1


