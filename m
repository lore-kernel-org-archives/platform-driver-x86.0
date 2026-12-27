Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798378732;
	b=hwjzmcmQPf55vm9XJpRDfTxt1yuh/kNA1ahtzsPiOBV/Ig4u6GGViDSs6YtZYT7DY4oh
	 eJ45l/FvkIx9dH1hK9d/G3YS4t7vZ50huWElmHWdatDbFjv6uX5V99h24VtTVHZZXFRfM
	 4x+6toJ2eSrc/BJmcZfl97sfyhnuURret5zcIJoQJcAlhAaUjleE/w2ZS+9mvRxnELTST
	 89HrHNIRL1mhXp/ikSfsV8BhaBhLqjpqNw58/2rDXQFSt8SJ9eIOD9++BfKRM4IS6dbZ7
	 /UxSxuETSTwBuHPbm8BQ13W9F06rzcQLYiZDaUC9tkks5Nw6QkI2fwc/0Osh7WuURpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798378732;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=xKTvwwmTFEVl6+DhgjXGhr+k5YuPZCTWG9mfUr4ALMw=;
	b=VWe4DW5K6Q/Xmdjh/Kmbdi79kMhI00SUgHQl3t8JxFztNnm591Qy0C2OLdtgDOThQ9t5
	 sywr/xT+pY0HkmYxPRjInHdLGS8aARPcgwLW6Tgn3h4yr53+ntjcnq4zylYSnuS/h6TXw
	 W3LxonAfZ6TLvkb+RHwHZnr00PkAR09akMn+w0GL4MlMHA2jaIV87XejZQKCCvTVjyF1v
	 BykSpnek+5hzp9ybZEO727SN0iOCgLjhkW90JoVBo3tk+AXKFiEcJLEVeJzD+JnYp4PzE
	 SZijWDFakf/T6OkMUSbRAqq0rSQWJpSMMg7OGmyUK8LtOzOFLSTYQDoIV+8aJE7XQpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ghoul.dev;
	spf=pass smtp.mailfrom=ghoul.dev;
	dkim=pass header.d=ghoul.dev header.i=@ghoul.dev header.a=rsa-sha256 header.s=protonmail2 header.b="L/hE+xpj";
	arc=none smtp.remote-ip=185.70.43.20
Received: from mail-4320.protonmail.ch (mail-4320.protonmail.ch [185.70.43.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D5D3606A31A
	for <platform-driver-x86@vger.kernel.org>; Sun, 27 Dec 2026 13:38:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D5D3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ghoul.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ghoul.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ghoul.dev header.i=@ghoul.dev header.a=rsa-sha256 header.s=protonmail2 header.b=L/hE+xpj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ghoul.dev;
	s=protonmail2; t=1798378730; x=1798637930;
	bh=xKTvwwmTFEVl6+DhgjXGhr+k5YuPZCTWG9mfUr4ALMw=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=L/hE+xpjCXU4JK+Hdab1f2eeCesoxMiqyhzNPZEB0twu4Cv4Yw2VxBqXs9AayEhFW
	 9sO2XP6pMzhbpqz6cWygXWEdPhBI8+waGx3Q7Eds5gS+TV5NWouqeAWls/1Mk30Yzc
	 mue0wcsdNwUgip97BrtVTQthppaNksHnKZuV7/ylaX03GFXuX2gXUM3CkSnlyigKIo
	 wWaqjRB9Nnbn8rX9pgjA4HEUcOApl2PhrRmquURG5d0Fsy3b+jXgOwZOw9A+x49Dl2
	 rWL2CpHhCnYEfxfLPEXmiQeBvmEJbpmUTLL1Shi3AWj3OW80HzkIV9/lgMikZWv49w
	 hoTD6SkA8CGjw==
Date: Sun, 27 Dec 2026 13:38:40 +0000
To: Corentin Chary <corentin.chary@gmail.com>, "Luke D. Jones" <luke@ljones.dev>, Denis Benato <denis.benato@linux.dev>, Hans de Goede <hansg@kernel.org>, =?utf-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
From: Ahmed Yaseen <yaseen@ghoul.dev>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, kernel@lists.opengamingcollective.org, asusctl@lists.opengamingcollective.org, Ahmed Yaseen <yaseen@ghoul.dev>
Subject: [PATCH 1/2] platform/asus: asus-armoury: add power limits quirk for FX608JMI
Message-ID: <20261227-asus-armoury-gu405ap-fx608jmi-v1-1-606b320b946f@ghoul.dev>
In-Reply-To: <20261227-asus-armoury-gu405ap-fx608jmi-v1-0-606b320b946f@ghoul.dev>
References: <20261227-asus-armoury-gu405ap-fx608jmi-v1-0-606b320b946f@ghoul.dev>
Feedback-ID: 177610485:user:proton
X-Pm-Message-ID: b402a540a31be93dac3fbd2c245e1f9555a142dc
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

Add power limits for the ASUS TUF Gaming F16 (2025) FX608JMI. The limits
are taken from the device's ThrottleGear XML.

Link: https://github.com/OpenGamingCollective/asusctl/issues/124
Signed-off-by: Ahmed Yaseen <yaseen@ghoul.dev>
---
 drivers/platform/asus/asus-armoury.h | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/drivers/platform/asus/asus-armoury.h b/drivers/platform/asus/a=
sus-armoury.h
index 723cbec85915..3bf0e4910216 100644
--- a/drivers/platform/asus/asus-armoury.h
+++ b/drivers/platform/asus/asus-armoury.h
@@ -1201,6 +1201,31 @@ static const struct dmi_system_id power_limits[] =3D=
 {
 =09=09=09.requires_fan_curve =3D true,
 =09=09},
 =09},
+=09{
+=09=09.matches =3D {
+=09=09=09DMI_MATCH(DMI_BOARD_NAME, "FX608JMI"),
+=09=09},
+=09=09.driver_data =3D &(struct power_data) {
+=09=09=09.ac_data =3D &(struct power_limits) {
+=09=09=09=09.ppt_pl1_spl_min =3D 28,
+=09=09=09=09.ppt_pl1_spl_max =3D 70,
+=09=09=09=09.ppt_pl2_sppt_min =3D 32,
+=09=09=09=09.ppt_pl2_sppt_max =3D 90,
+=09=09=09=09.nv_dynamic_boost_min =3D 10,
+=09=09=09=09.nv_dynamic_boost_max =3D 15,
+=09=09=09=09.nv_temp_target_min =3D 75,
+=09=09=09=09.nv_temp_target_max =3D 87,
+=09=09=09},
+=09=09=09.dc_data =3D &(struct power_limits) {
+=09=09=09=09.ppt_pl1_spl_min =3D 25,
+=09=09=09=09.ppt_pl1_spl_max =3D 53,
+=09=09=09=09.ppt_pl2_sppt_min =3D 25,
+=09=09=09=09.ppt_pl2_sppt_max =3D 60,
+=09=09=09=09.nv_temp_target_min =3D 75,
+=09=09=09=09.nv_temp_target_max =3D 87,
+=09=09=09},
+=09=09},
+=09},
 =09{
 =09=09.matches =3D {
 =09=09=09DMI_MATCH(DMI_BOARD_NAME, "FX608JPR"),

--=20
2.56.1


