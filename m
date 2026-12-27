Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798377414;
	b=pppT9yP3y5xq0mCWZwm32Sgxc/0DsHFs+otLIf+gFdQb/saNqovNKdqDhWUvrfKwpGTA
	 dSpdHwQfpCrUvWpx4JK5wpTfqpDAsP658sEaAvhc/Z9bcT162BNoAvB0cazPt3jhS8iF+
	 d7Tsmm/NliO+SLE+mHcs35xsdbLf6e8a4MAI3+2EL6MdhravB8hDo1m0pWQ7JbYmNfV9W
	 DL8+RC+HZA2UZSSFTycd8+t+S11tXB10x64Y2297T0e2h9+9wM7Fz+6U68IW72zB6cCm+
	 xk6X4KKiyM9wzxqa80TsM41JMuA9c1AMdZWzsQaubsrH+rayyLW8jEGIQHAgH+hFUDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798377414;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=bUC40RF1Xj58RqsuE18lk9MKKW0I2o7mMCbh1M4P16g=;
	b=x/7NR1gQhhLzcS6wHMdpG8T3szyuTtFcYbewhWA7wZZCK/YT4xGBzy1L3BQU5UBFMdyH
	 FwilzutNV3ITh5OtZnyaU3FM/ak8K4Vc8DMM4NirbVXipl2pYy5vsjXJFolRS4JE63GkV
	 1wkxgEAPDCOnBtOHzsdXSykfKzYhowGOw5aPsnHwn7eDRPGSvBT8P9WMsxJ9mBtwGcuKz
	 T7elof/Z6hOm1K1CLT1iPCXYB7dpFQZwOLD+aD2rdr6PiI1sqrKUuIq5A1MR/UR8YdWmD
	 Liz5i3Cmk1tV1gdMC0JWYgPsoqk/SsUIFROW4Zap38+5wceeDQ1yBm33uJznQf6kYww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ghoul.dev;
	spf=pass smtp.mailfrom=ghoul.dev;
	dkim=pass header.d=ghoul.dev header.i=@ghoul.dev header.a=rsa-sha256 header.s=protonmail2 header.b=UIuXO3fj;
	arc=none smtp.remote-ip=109.224.244.20
Received: from mail-24420.protonmail.ch (mail-24420.protonmail.ch [109.224.244.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A527606A31A
	for <platform-driver-x86@vger.kernel.org>; Sun, 27 Dec 2026 13:16:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A527606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ghoul.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ghoul.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ghoul.dev header.i=@ghoul.dev header.a=rsa-sha256 header.s=protonmail2 header.b=UIuXO3fj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ghoul.dev;
	s=protonmail2; t=1798377410; x=1798636610;
	bh=bUC40RF1Xj58RqsuE18lk9MKKW0I2o7mMCbh1M4P16g=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=UIuXO3fj9u+tnVEZEkdcAxpkWCzsshuK+K2fksgcOvNQuwQZJMARwXoEQCWzoWzWJ
	 my7GbzdGptI65U9OBnuSHjpWYVfKwzk+w+A3imuJ7MnI0QMKl4e7xc1nbSgZtEGL/K
	 IeP01iggzKVQ0m721P0/r61IfyoToFWzXngKYRdnaLF4up278qRBsuohKOv9ISVCZm
	 W7z33akNE5W9XK/tjI4YEyVmunJEEh3ABe/htYK52PaGiGvxIaX64PD9Ki4Q8aDT+p
	 tz0MOhs7hsX1ACqpBsBo1RkARG89rnmNTPL0Eduvvcbr7FPqL7Kay3kyLbCJoDr0uG
	 824e7evSGsAiQ==
Date: Sun, 27 Dec 2026 13:16:44 +0000
To: =?utf-8?Q?Maksim_Va=C5=A1kievi=C4=8D?= <maksim.vashkievich@gmail.com>, =?utf-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, Hans de Goede <hansg@kernel.org>, Denis Benato <denis.benato@linux.dev>
From: Ahmed Yaseen <yaseen@ghoul.dev>
Cc: Corentin Chary <corentin.chary@gmail.com>, "Luke D . Jones" <luke@ljones.dev>, platform-driver-x86@vger.kernel.org
Subject: Re: [PATCH] platform/asus: asus-armoury: add power limits quirk for FX608JMR
Message-ID: <552c974b-08ed-44e2-afc4-06ca289daa71@ghoul.dev>
In-Reply-To: <20261227121138.22572-1-maksim.vashkievich@gmail.com>
References: <20261227121138.22572-1-maksim.vashkievich@gmail.com>
Feedback-ID: 177610485:user:proton
X-Pm-Message-ID: b10c85894e6387d0f9d0714f76fd77e47b6e859b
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

On 12/27/26 17:11, Maksim Va=C5=A1kievi=C4=8D wrote:
> Add power limits for the ASUS TUF Gaming F16 FX608JMR.
> The limit values were taken from the Armoury Crate app for Windows
> (manual mode sliders) on this laptop. All the values match those in
> the existing FX608JPR (related model) quirk entry.
>=20
> Tested on the laptop itself: the reported ranges match Armoury Crate
> both on AC and on battery. With a custom fan curve enabled, setting
> ppt_pl1_spl to 30W and 40W on AC resulted in a measured package power
> of 29W and 39W under load.
>=20
> Signed-off-by: Maksim Va=C5=A1kievi=C4=8D <maksim.vashkievich@gmail.com>

Thank you for your contribution!

Reviewed-by: Ahmed Yaseen <yaseen@ghoul.dev>

> ---
>  drivers/platform/asus/asus-armoury.h | 28 ++++++++++++++++++++++++++++
>  1 file changed, 28 insertions(+)
>=20
> diff --git a/drivers/platform/asus/asus-armoury.h b/drivers/platform/asus=
/asus-armoury.h
> index 723cbec85915..e3a409e89449 100644
> --- a/drivers/platform/asus/asus-armoury.h
> +++ b/drivers/platform/asus/asus-armoury.h
> @@ -1201,6 +1201,34 @@ static const struct dmi_system_id power_limits[] =
=3D {
>  =09=09=09.requires_fan_curve =3D true,
>  =09=09},
>  =09},
> +=09{
> +=09=09.matches =3D {
> +=09=09=09DMI_MATCH(DMI_BOARD_NAME, "FX608JMR"),
> +=09=09},
> +=09=09.driver_data =3D &(struct power_data) {
> +=09=09=09.ac_data =3D &(struct power_limits) {
> +=09=09=09=09.ppt_pl1_spl_min =3D 28,
> +=09=09=09=09.ppt_pl1_spl_max =3D 100,
> +=09=09=09=09.ppt_pl2_sppt_min =3D 28,
> +=09=09=09=09.ppt_pl2_sppt_max =3D 135,
> +=09=09=09=09.nv_dynamic_boost_min =3D 10,
> +=09=09=09=09.nv_dynamic_boost_max =3D 15,
> +=09=09=09=09.nv_temp_target_min =3D 75,
> +=09=09=09=09.nv_temp_target_max =3D 87,
> +=09=09=09=09.nv_tgp_min =3D 55,
> +=09=09=09=09.nv_tgp_max =3D 100,
> +=09=09=09},
> +=09=09=09.dc_data =3D &(struct power_limits) {
> +=09=09=09=09.ppt_pl1_spl_min =3D 25,
> +=09=09=09=09.ppt_pl1_spl_max =3D 53,
> +=09=09=09=09.ppt_pl2_sppt_min =3D 25,
> +=09=09=09=09.ppt_pl2_sppt_max =3D 65,
> +=09=09=09=09.nv_temp_target_min =3D 75,
> +=09=09=09=09.nv_temp_target_max =3D 87,
> +=09=09=09},
> +=09=09=09.requires_fan_curve =3D true,
> +=09=09},
> +=09},
>  =09{
>  =09=09.matches =3D {
>  =09=09=09DMI_MATCH(DMI_BOARD_NAME, "FX608JPR"),
> --
> 2.56.1


