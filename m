Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797100042;
	b=SVkAR7OGezN3Gpgg6eUdtmUoljr79pICy+/MHQ0v8PnLojibALwwmhxR4yWEOSQOmy23
	 MIvtnMpuhgXBtEZ4WWChrcSF9xVsVfhCCZn0mCgPhDK05+lfoxYFSme9ybIgU+k0A13q+
	 VSjguvno5zvPNAJRSwA2v1L0y774ByW4uAcnWH3HnzNWRJztHHTwtYinDj8b7AqsXWEvd
	 STw/afbE3NAUVJT47VV6i2F2P7dfQUl3rzUzja8I62ItKy33FNli56FWBgNpeUh5x0gvX
	 lG0XWlqKx9VdJZl5AbFsQLJConmAfQ7lIfsoYkhhiAE7qNn00dcWrPMpL3GnnEiZZJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797100042;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Message-ID:In-Reply-To:
	 References:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Correlation-ID;
	bh=7v0CilhftzdqQhBTBuKRar+qx9Oz0NYf7OpdO+PlTnI=;
	b=gDZ8u1kk/agBHye16JAzi/MZecF+hCmENvS1CRSwuD34fwGq/pNLrtOELOEv+1FXz7bx
	 tAouGUtjR+1YpnsOUMwIAaWQ0wqHteg7pC+VE1Q0LwAPlpEVRitmoQYACxe7vpj2Il1BE
	 V8lcDhprOoKqxrKNk32rdApNYuNGBc+MlkIAK0OZ7+b+W7+nlyzbH4ZPFA1jGjBZe0QjF
	 6NBrJWze7nxIWfuYN3mUfi/+xjhjMk2Fag05EGawsro1Y1Dhe2HIiPkC5keHhDXy8ZYF2
	 lx1scmuLx9INNXQyLjrPkzxE3n6YyycEAdpomKpG6MIZQRIY+k+F9lPrnYicSGvHxIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=BSzeVPeU;
	arc=none smtp.remote-ip=95.215.58.134
Received: from mta1.migadu.com (out-134.mta1.migadu.com [95.215.58.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD915606A31A
	for <platform-driver-x86@vger.kernel.org>; Sat, 12 Dec 2026 18:27:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD915606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=BSzeVPeU
X-Envelope-To: platform-driver-x86@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=7v0CilhftzdqQhBTBuKRar+qx9Oz0NYf7OpdO+PlTnI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797100038; v=1; x=1797704838;
 b=BSzeVPeUS5EjTyQcaDp/R8EGPO5cgExxvcOjs+Fi+uGEn/LHekrXK54OYcYxOfObF2dZc++p
 KgHPlQlPQFr2tH0rZEjrLlCisAnuOU53ORirKM4zWROKm3dyfDIQ3ymIrYkz0jNDd/dNYKN44Ut
 REHjOg0rBRC7/Xm32h25zQQQ=
X-Envelope-To: platform-driver-x86@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id b5c872f744ca9bbd;
	Sat, 12 Dec 2026 18:27:18 +0000
X-Mizu-Trace-ID: b5c872f744ca9bbd
X-Migadu-Flow: FLOW_OUT
Date: Sat, 12 Dec 2026 19:27:18 +0100
From: Denis Benato <denis.benato@linux.dev>
To: Fedor Rodichev <fedorrodicev@gmail.com>
Cc: Corentin Chary <corentin.chary@gmail.com>,
	"Luke D . Jones" <luke@ljones.dev>, Hans de Goede <hansg@kernel.org>,
	=?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
Message-ID: <b0df2b82-581f-4943-8c4a-360ffbc6e54b@linux.dev>
In-Reply-To: <20261212182323.894024-1-fedorrodicev@gmail.com>
References: <20261212182323.894024-1-fedorrodicev@gmail.com>
Subject: Re: [PATCH] platform/asus: asus-armoury: add power limits quirk for
 FX707VV
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Correlation-ID: <b0df2b82-581f-4943-8c4a-360ffbc6e54b@linux.dev>

12 dic 2026 19:23:33 Fedor Rodichev <fedorrodicev@gmail.com>:

> Add a power limits quirk entry for the ASUS TUF Gaming F17 FX707VV
> (Intel Core i7-13620H, NVIDIA GeForce RTX 4060 Laptop GPU).
>
> Without this entry the driver logs "No matching power limits found for
> this system" and reading the PPT and NVIDIA power attributes returns
> -ENODEV.
>
> Limits and defaults were read from the ASUS Armoury Crate configuration
> (ThrottleGear_FX707VV.xml, v1.0.3):
> - AC: PL1 28-135 W (default 115 W), PL2 28-135 W, NVIDIA Dynamic Boost
> =C2=A0 5-25 W, NVIDIA Thermal Target 75-87 C
> - DC: PL1 25-45 W, PL2 35-60 W, NVIDIA Thermal Target 75-87 C
>
> The issue was diagnosed and this patch was drafted with the help of an
> AI coding assistant (Gemini); I reviewed and tested the result on
> hardware (BIOS FX707VV.332, 2025-10-01).
>

Reviewed-by: Denis Benato <denis.benato@linux.dev>

> Signed-off-by: Fedor Rodichev <fedorrodicev@gmail.com>
> ---
> drivers/platform/asus/asus-armoury.h | 27 +++++++++++++++++++++++++++
> 1 file changed, 27 insertions(+)
>
> diff --git a/drivers/platform/asus/asus-armoury.h b/drivers/platform/asus=
/asus-armoury.h
> index 8a14c1a30..12297a647 100644
> --- a/drivers/platform/asus/asus-armoury.h
> +++ b/drivers/platform/asus/asus-armoury.h
> @@ -1227,6 +1227,33 @@ static const struct dmi_system_id power_limits[] =
=3D {
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 .requi=
res_fan_curve =3D true,
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 },
> =C2=A0=C2=A0=C2=A0 },
> +=C2=A0=C2=A0 {
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 .matches =3D {
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 DMI_MATCH(D=
MI_BOARD_NAME, "FX707VV"),
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 },
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 .driver_data =3D &(struct power_dat=
a) {
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 .ac_data =
=3D &(struct power_limits) {
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0 .ppt_pl1_spl_min =3D 28,
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0 .ppt_pl1_spl_def =3D 115,
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0 .ppt_pl1_spl_max =3D 135,
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0 .ppt_pl2_sppt_min =3D 28,
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0 .ppt_pl2_sppt_max =3D 135,
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0 .nv_dynamic_boost_min =3D 5,
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0 .nv_dynamic_boost_max =3D 25,
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0 .nv_temp_target_min =3D 75,
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0 .nv_temp_target_max =3D 87,
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 },
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 .dc_data =
=3D &(struct power_limits) {
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0 .ppt_pl1_spl_min =3D 25,
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0 .ppt_pl1_spl_max =3D 45,
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0 .ppt_pl2_sppt_min =3D 35,
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0 .ppt_pl2_sppt_max =3D 60,
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0 .nv_temp_target_min =3D 75,
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0 .nv_temp_target_max =3D 87,
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 },
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 .requires_f=
an_curve =3D true,
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 },
> +=C2=A0=C2=A0 },
> =C2=A0=C2=A0=C2=A0 {
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 .matches =3D {
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 DMI_MA=
TCH(DMI_BOARD_NAME, "FX707ZC4"),
> --
> 2.56.1

