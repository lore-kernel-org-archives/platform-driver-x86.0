Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.119
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797797835;
	b=ttw4AoSH6E5ySmd7qeEvcU3AkZivl6aiHfJ7ktJDtPyqWFjMCnzZf9BOHzmhUdIVh6GR
	 Ul4w57WxE0zqHc2mjxt0BPpNNmSOFM08Me9D4/D7vj38ay9xFWsSXtnjvcv2DgupnYsKA
	 9n7CjeR0fZ62NI8kExz4N/7LZy1Up6vEost8t2w6pSH5MTnZFHbmiQ773S3zx/Xzm+6Vp
	 JwqX8ki1m5o97aVDiFVAcZ4Sla27DcumHmC1vHTxZrmthlv1gEeA0qhLChS8RejpVWoZT
	 HsRKDUK2WWfdpBy6V2ERzYEvWFbQNJqk3i8m5/xv1kjRQZNOyWTLjQTkRru8y4+z6Dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797797835;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=yzAxcZ+s6HygePKiOfDGxwiLhNWJknZbct98U5CkO0Q=;
	b=PMwNa2EUklTD1I/zdGevDPtBnJlpYftKQHE45yNz51Oy2FPxMrX+8q891W08AXt6iWuy
	 VOW5uDw8naIoWHXzLyx4QykH8INpvYtrydzpgJXIl1xuZ/keFZ/INerVgVwsNHYNn/RYZ
	 MF27u3gH+BUZR56tByApvd0NVwJsXNv2c2athULPyi2lBsHkKEK2gwsPggLZbavTQTALN
	 qBjpe3127uHsvI2dQ+OI7vNdIS53PEqF1gWGVYAANxOnfRqBQj0eQNnQdET1aoR6Opyo3
	 4koS9XK1hUv1P6s3ZykIqacI8ORtzc2PGyw/5cgc4ZP+SZ6tbjyCZa525imRjt6ENVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ghoul.dev;
	spf=pass smtp.mailfrom=ghoul.dev;
	dkim=pass header.d=ghoul.dev header.i=@ghoul.dev header.a=rsa-sha256 header.s=protonmail2 header.b=G7BiyG1Y;
	arc=none smtp.remote-ip=109.224.244.119
Received: from mail-244119.protonmail.ch (mail-244119.protonmail.ch [109.224.244.119])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEC11606A332
	for <platform-driver-x86@vger.kernel.org>; Sun, 20 Dec 2026 20:17:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEC11606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ghoul.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ghoul.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ghoul.dev header.i=@ghoul.dev header.a=rsa-sha256 header.s=protonmail2 header.b=G7BiyG1Y
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ghoul.dev;
	s=protonmail2; t=1797797832; x=1798057032;
	bh=yzAxcZ+s6HygePKiOfDGxwiLhNWJknZbct98U5CkO0Q=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=G7BiyG1Y/MoezzipQM5F6RoUeEhJNI7F//rNenhpvexC3o56vgiJQB623UrdnMwZf
	 gA61mAeb8iE6CDcq1m9BNX5wyNnMMC3MO/KZL9q1ZxkxyV8u4sTJ3Xu8BpIORXsDc/
	 jDBcLmhoP7Hd/poEjAoKdDLmiDy6KCeF9kx6N9qUMkH5rKgyzVxvzSvW9VNf+uOAuh
	 zxw3/f+/Edk/IqaL9d7t49+UXclbgxlrAOo9bagiJ8G5Bhj42Mhrk29KD7yR040dCI
	 qFysrWZ+f/GtJb3DI8u2tPxwOqQo9cY5A3xcgAB1/cYmE+QwknhcxqE1ns66478bqm
	 XNwSvq2XkmEBA==
Date: Sun, 20 Dec 2026 20:17:10 +0000
To: Corentin Chary <corentin.chary@gmail.com>, "Luke D. Jones" <luke@ljones.dev>, Denis Benato <denis.benato@linux.dev>, Hans de Goede <hansg@kernel.org>, =?utf-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
From: Ahmed Yaseen <yaseen@ghoul.dev>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, kernel@lists.opengamingcollective.org, asusctl@lists.opengamingcollective.org, Ahmed Yaseen <yaseen@ghoul.dev>
Subject: [PATCH 1/5] platform/asus: asus-armoury: add support for FX608JH
Message-ID: <20261221-asus-armoury-ppt-2026-12-v1-1-060c60965a68@ghoul.dev>
In-Reply-To: <20261221-asus-armoury-ppt-2026-12-v1-0-060c60965a68@ghoul.dev>
References: <20261221-asus-armoury-ppt-2026-12-v1-0-060c60965a68@ghoul.dev>
Feedback-ID: 177610485:user:proton
X-Pm-Message-ID: 615f4a658956d7794e8d752dcf5e6f4fb2d85266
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

Add TDP data for laptop model FX608JH.

Signed-off-by: Ahmed Yaseen <yaseen@ghoul.dev>
---
 drivers/platform/asus/asus-armoury.h | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/drivers/platform/asus/asus-armoury.h b/drivers/platform/asus/a=
sus-armoury.h
index 4e4b222adc05..8af26b8b9748 100644
--- a/drivers/platform/asus/asus-armoury.h
+++ b/drivers/platform/asus/asus-armoury.h
@@ -1201,6 +1201,34 @@ static const struct dmi_system_id power_limits[] =3D=
 {
 =09=09=09.requires_fan_curve =3D true,
 =09=09},
 =09},
+=09{
+=09=09.matches =3D {
+=09=09=09DMI_MATCH(DMI_BOARD_NAME, "FX608JH"),
+=09=09},
+=09=09.driver_data =3D &(struct power_data) {
+=09=09=09.ac_data =3D &(struct power_limits) {
+=09=09=09=09.ppt_pl1_spl_min =3D 28,
+=09=09=09=09.ppt_pl1_spl_max =3D 100,
+=09=09=09=09.ppt_pl2_sppt_min =3D 28,
+=09=09=09=09.ppt_pl2_sppt_max =3D 135,
+=09=09=09=09.nv_dynamic_boost_min =3D 10,
+=09=09=09=09.nv_dynamic_boost_max =3D 15,
+=09=09=09=09.nv_temp_target_min =3D 75,
+=09=09=09=09.nv_temp_target_max =3D 87,
+=09=09=09=09.nv_tgp_min =3D 55,
+=09=09=09=09.nv_tgp_max =3D 100,
+=09=09=09},
+=09=09=09.dc_data =3D &(struct power_limits) {
+=09=09=09=09.ppt_pl1_spl_min =3D 25,
+=09=09=09=09.ppt_pl1_spl_max =3D 53,
+=09=09=09=09.ppt_pl2_sppt_min =3D 25,
+=09=09=09=09.ppt_pl2_sppt_max =3D 65,
+=09=09=09=09.nv_temp_target_min =3D 75,
+=09=09=09=09.nv_temp_target_max =3D 87,
+=09=09=09},
+=09=09=09.requires_fan_curve =3D true,
+=09=09},
+=09},
 =09{
 =09=09.matches =3D {
 =09=09=09DMI_MATCH(DMI_BOARD_NAME, "FX608JPR"),

--=20
2.56.1


