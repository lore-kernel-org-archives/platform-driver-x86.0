Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797797843;
	b=2Liqcc469/lqd9HBVmWxbkzNyHcAXWthOJQDMbqFwYKRPyKcvcB5KSl0uUWp4oW/fCfc
	 xAd2F/7T6QP1NhMcF0CLS5Q+SfBHtGfhHrnu6JmIYo0fRc0n40SZpy32ko5wXXPf0nXgD
	 bsbAWyBUjUqCa9hjJzpAIUtAr6mw3DM0oJGe/ydtwHvfSmi1r4Vrhdr+9+XKE7X25GcBl
	 G7cVBg9vWGsK95fenIbASUDg7pde0E+sdLYHdYDJs1VtkPnLTsigx2gCwCudaaX0+X9N/
	 cBCXaMAkOwHJZyNWPwR2ZMSDCYpZskx30Lo2SMw9mpGaBFJ1EFp+R8+/Z330f/aXOtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797797843;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=0zdJ6mCZIeszgq2NOt9xB2wmVRSrbhtRJCz6zAAL1xY=;
	b=DrD/ul00BQHhwhOJl41LlYWLmDzgPdiU8QlR/RZ1soFa7YvNJCmbmC3xrzzwf8JLdqTe
	 Q9IuLVlilAZxu22QJH64mc9MlpsqpTwc8DWfVp88Jyw09cZt42U/9Ta0+Rw5QF4+O8o6T
	 9NZU2Q4NS3e1+sGoI7mtdVUGD6N7Nz0zohp+gd1/9j/4ZhOoF0cCW0JZ77nlMULNvfi3u
	 QFYQrjZJNSdhA9KYaK3skMvDRBQHi74+UbaNYS/4DC8RolF43wMSEQmo8A7FZtxXDxvVZ
	 NT/rCN3blHPNmYyV6UcMczLSxCju36vz+GvFNqpFEvxRHZiNYPae8CMbXdJZht1Y+9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ghoul.dev;
	spf=pass smtp.mailfrom=ghoul.dev;
	dkim=pass header.d=ghoul.dev header.i=@ghoul.dev header.a=rsa-sha256 header.s=protonmail2 header.b=mpMwNEny;
	arc=none smtp.remote-ip=185.70.43.20
Received: from mail-4320.protonmail.ch (mail-4320.protonmail.ch [185.70.43.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22137606A31A
	for <platform-driver-x86@vger.kernel.org>; Sun, 20 Dec 2026 20:17:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22137606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ghoul.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ghoul.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ghoul.dev header.i=@ghoul.dev header.a=rsa-sha256 header.s=protonmail2 header.b=mpMwNEny
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ghoul.dev;
	s=protonmail2; t=1797797841; x=1798057041;
	bh=0zdJ6mCZIeszgq2NOt9xB2wmVRSrbhtRJCz6zAAL1xY=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=mpMwNEnyMmozefbz3I5fyU59w6ig+kpEdcjRbzQS9avmbkC3KwIdFOMs3bqQUea/E
	 /FPmqxxEKG5L9CFwX4JeyRu2z8eRV0r0zi2ES2TAh8VvkCdhR8qwVxsTgZnM9dM+Co
	 VIamOQxacd2ROefrkgE9tGqKmXVBPHkfq+hx3HxDkA3jypjZpX+PIHi/BDpWEVFs/E
	 YTx3nSlYLZhcWhV5MSNHgcgqmt9DeUahtSSXOpk8QVPRtE046YxHCkUefbvItvoWRy
	 qWxkg5/hnGpYnr4ILE4XlxGy3BqRj3o9miSfj3aDUEHM6nnGEocP6iI+ALKmR6Kp1O
	 LWdfu96vYZNXg==
Date: Sun, 20 Dec 2026 20:17:16 +0000
To: Corentin Chary <corentin.chary@gmail.com>, "Luke D. Jones" <luke@ljones.dev>, Denis Benato <denis.benato@linux.dev>, Hans de Goede <hansg@kernel.org>, =?utf-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
From: Ahmed Yaseen <yaseen@ghoul.dev>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, kernel@lists.opengamingcollective.org, asusctl@lists.opengamingcollective.org, Ahmed Yaseen <yaseen@ghoul.dev>
Subject: [PATCH 2/5] platform/asus: asus-armoury: add support for FX608LM
Message-ID: <20261221-asus-armoury-ppt-2026-12-v1-2-060c60965a68@ghoul.dev>
In-Reply-To: <20261221-asus-armoury-ppt-2026-12-v1-0-060c60965a68@ghoul.dev>
References: <20261221-asus-armoury-ppt-2026-12-v1-0-060c60965a68@ghoul.dev>
Feedback-ID: 177610485:user:proton
X-Pm-Message-ID: 0108d6533cff28569e091a6bea7fff34d29251b0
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

Add TDP data for laptop model FX608LM.

Signed-off-by: Ahmed Yaseen <yaseen@ghoul.dev>
---
 drivers/platform/asus/asus-armoury.h | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/drivers/platform/asus/asus-armoury.h b/drivers/platform/asus/a=
sus-armoury.h
index 8af26b8b9748..4deb4a55e0b3 100644
--- a/drivers/platform/asus/asus-armoury.h
+++ b/drivers/platform/asus/asus-armoury.h
@@ -1257,6 +1257,34 @@ static const struct dmi_system_id power_limits[] =3D=
 {
 =09=09=09.requires_fan_curve =3D true,
 =09=09},
 =09},
+=09{
+=09=09.matches =3D {
+=09=09=09DMI_MATCH(DMI_BOARD_NAME, "FX608LM"),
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
 =09=09=09DMI_MATCH(DMI_BOARD_NAME, "FX707VV"),

--=20
2.56.1


