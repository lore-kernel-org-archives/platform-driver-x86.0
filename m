Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797797858;
	b=oApJniXhSSKl+6IVfKeLiiH4we3YCeS6xhlfQlmDXW247ejzWMHUVxP1xP94lAMZ89sj
	 69Lf6ipkkuJ4RdHklRG9Cs94UXREYUChw/ajcQAxoLwirAZS1Rm7k8hP77uUEAPWKKOv5
	 J3Cz2aDcmg8G5vVQd20qittv3q2MI1m1p17KkFei4klF3aNKzW0pSJ6/hXnhelScIYFs+
	 QMjJHKNrghRL33ujsCmzyZJlhf4IBtHyHcT46I2BXY6GkYC7XnL8rTF2b503luM02xRce
	 F/ZYsevJrnnqvLP1ZL1zCVwfhVUKOb2hE5PSBD8m5tIwHcipRWrihNKoKGtPty+5WiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797797858;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=qqCTGp4H2YaN8vVvEG5d71WJPuScc4c9GoolsKxfMvY=;
	b=R8imQ36gl1mjHAL9hnMLbk9flCVNMElJt1AzJJZMgmVt3uzhp8G1s5jauiWbbs5hJaMf
	 Dzhcoi6eQBQD9YXykpSUMBJcOzd64AO4w4E6Gpd9vHEHW7D4nLzkQHRabz6aGM11NN0G/
	 ALxdIDvV+2GW5HKejbwUkPZTffzdFFdwWDR5y7ANF5PiP27Q0kdVSNWHkXipB4Ktpihvj
	 qFRXuzvRsu7s+wnNP/0YpjEMVSiEzpBCyh41O1X0A5jZK/I9p1bfGcjG4tixYNOpaULBf
	 fwgaT0jRLNzDBL95A6JpeW86/0nEUOastZFY1iUtjn53cjFW+UcS2yxUq6LTcZuyO1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ghoul.dev;
	spf=pass smtp.mailfrom=ghoul.dev;
	dkim=pass header.d=ghoul.dev header.i=@ghoul.dev header.a=rsa-sha256 header.s=protonmail2 header.b=XJnCprSN;
	arc=none smtp.remote-ip=185.70.43.18
Received: from mail-4318.protonmail.ch (mail-4318.protonmail.ch [185.70.43.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFF7B606A333
	for <platform-driver-x86@vger.kernel.org>; Sun, 20 Dec 2026 20:17:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFF7B606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ghoul.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ghoul.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ghoul.dev header.i=@ghoul.dev header.a=rsa-sha256 header.s=protonmail2 header.b=XJnCprSN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ghoul.dev;
	s=protonmail2; t=1797797856; x=1798057056;
	bh=qqCTGp4H2YaN8vVvEG5d71WJPuScc4c9GoolsKxfMvY=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=XJnCprSNNUNWciTxE6p+hh87K6SAZQAjosK4Ks7sR0H6e8585E0qrJ0nnt0AtsEhA
	 SZeAsJ5FySY+zgQgy1yLLQB1rw8DKtYAB0BVDp1F32btse+2i2S+ek3Xn9vbkxD+H/
	 SFSjmvAFLYHN2PM7JDka7NPtGY0AP60W+Npw0eWxzvTVU8XdoP3Y0nym8WPiLqmkCR
	 9H1Ll4ydcftCuquiiXSQHZchInjzcpwFudZiNaNfx6JpQorxyltnZqbt2xGs2DbZd6
	 Q6I2SvM+g8DW+boeqX54DOa7VN47pOmYlVXqrX08EmBxBd6tXou/HyLgmIUSQ6zc0s
	 tKDQpc/YrCeHw==
Date: Sun, 20 Dec 2026 20:17:31 +0000
To: Corentin Chary <corentin.chary@gmail.com>, "Luke D. Jones" <luke@ljones.dev>, Denis Benato <denis.benato@linux.dev>, Hans de Goede <hansg@kernel.org>, =?utf-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
From: Ahmed Yaseen <yaseen@ghoul.dev>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, kernel@lists.opengamingcollective.org, asusctl@lists.opengamingcollective.org, Ahmed Yaseen <yaseen@ghoul.dev>
Subject: [PATCH 4/5] platform/asus: asus-armoury: add support for GU606AR
Message-ID: <20261221-asus-armoury-ppt-2026-12-v1-4-060c60965a68@ghoul.dev>
In-Reply-To: <20261221-asus-armoury-ppt-2026-12-v1-0-060c60965a68@ghoul.dev>
References: <20261221-asus-armoury-ppt-2026-12-v1-0-060c60965a68@ghoul.dev>
Feedback-ID: 177610485:user:proton
X-Pm-Message-ID: d48935845ce2ab236100461e03d2bc2013a571bb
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

Add TDP data for laptop model GU606AR.

Signed-off-by: Ahmed Yaseen <yaseen@ghoul.dev>
---
 drivers/platform/asus/asus-armoury.h | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/drivers/platform/asus/asus-armoury.h b/drivers/platform/asus/a=
sus-armoury.h
index df5b1a1986ae..674af204e303 100644
--- a/drivers/platform/asus/asus-armoury.h
+++ b/drivers/platform/asus/asus-armoury.h
@@ -2071,6 +2071,32 @@ static const struct dmi_system_id power_limits[] =3D=
 {
 =09=09=09.requires_fan_curve =3D true,
 =09=09},
 =09},
+=09{
+=09=09.matches =3D {
+=09=09=09DMI_MATCH(DMI_BOARD_NAME, "GU606AR"),
+=09=09},
+=09=09.driver_data =3D &(struct power_data) {
+=09=09=09.ac_data =3D &(struct power_limits) {
+=09=09=09=09.ppt_pl1_spl_min =3D 60,
+=09=09=09=09.ppt_pl1_spl_max =3D 75,
+=09=09=09=09.ppt_pl2_sppt_min =3D 90,
+=09=09=09=09.ppt_pl2_sppt_max =3D 95,
+=09=09=09=09.nv_dynamic_boost_min =3D 5,
+=09=09=09=09.nv_dynamic_boost_max =3D 25,
+=09=09=09=09.nv_temp_target_min =3D 75,
+=09=09=09=09.nv_temp_target_max =3D 87,
+=09=09=09},
+=09=09=09.dc_data =3D &(struct power_limits) {
+=09=09=09=09.ppt_pl1_spl_min =3D 45,
+=09=09=09=09.ppt_pl1_spl_max =3D 60,
+=09=09=09=09.ppt_pl2_sppt_min =3D 60,
+=09=09=09=09.ppt_pl2_sppt_def =3D 90,
+=09=09=09=09.ppt_pl2_sppt_max =3D 95,
+=09=09=09=09.nv_temp_target_min =3D 75,
+=09=09=09=09.nv_temp_target_max =3D 87,
+=09=09=09},
+=09=09},
+=09},
 =09{
 =09=09.matches =3D {
 =09=09=09DMI_MATCH(DMI_BOARD_NAME, "GV301Q"),

--=20
2.56.1


