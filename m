Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796993297;
	b=uTDi8c5FrN3rPi2J3XKLyTxo91hHukNUM+4oFfuzzAPFOBfPUNKhtbJmDWb6Y3/WqgFF
	 95p6XcC+H/ZHGXn6EybSXdv3WzCibvHPYpvU98iqx1ehN2O2XoMzBZauUhTGWlRAfvW8i
	 x8zoY3swpVGqEujDRyZHRAoE4iSBhWqx4/e9WvgchX6Y+Q1EbhT3jBUoa34pAW/8u/RqJ
	 2pjHtHyfKC0ljpJprvPQbiz3rI2tqGLfvGtu5f3vMyPxRRDS0k8Q53H8+ZlTHHg+Rq/Yz
	 SsRJe8bi5NOQHyA8RLxClNRILBzwrdqBjJ4ZQWz8lO3USG2ujXwL34rRAkLwr1JDZHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796993297;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:To:cc:
	 Subject:In-Reply-To:Message-ID:References:MIME-Version:Content-Type;
	bh=jNLiJ6wFb6nzKJKFeOznIFtfcYnV6mPYt7zE3RaLTsY=;
	b=hVnClAUFFEYjfTNu+X7FftQasuJ/F+7Rftk3S7YTeN/bE4eM6MBlqDhVQJGIkMhB8dDS
	 t+l64Wk9YwueausWrDca4Dxi0gj76giSS3uTPyfPsBsMITBGEkwRsbE5tLwiQ0/CXS3Xd
	 CY1gIFTmX5+7ahu5eHaMCOmnSKAvSb84c4E6yYQ0X2iCWCs96247Xf/p73w3LRueXrZuJ
	 9RwAdk5gWvh2+gtYEWRG5FykGd+lVq7nXMQx1dgIqNCJqOUVqx3ZEf+DYnOi7OJzAoJ/h
	 qfRnPhJ1yLqhVjAmqLjMVoE0pwUxbtFSnM9dQxaJn1bKC0x5MPHb5nwiB42HIXDJ4zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=glLXrDrO;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BB2E606A325
	for <platform-driver-x86@vger.kernel.org>; Fri, 11 Dec 2026 12:48:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BB2E606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=glLXrDrO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796993297; x=1828529297;
  h=from:date:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=jNLiJ6wFb6nzKJKFeOznIFtfcYnV6mPYt7zE3RaLTsY=;
  b=glLXrDrO4eSdb7FfVdZJnRZc+fRWDN2KZ/2CE7VFu4yXwS2VCAtXSAhj
   rH1tH57/lLkhKaEQYHDV+pM93sIoAToeUghoFI+sHOvOcua9NyzApoYvV
   SI+2Tfh8MgcFIAf7N69Yhb0BA8/MGCjX0/qYwngAut8Spx4cGa2tNm5Bi
   qBrl4j7Erw6ABuQBX53F7DIhYtmIeJ0ZFKuU13c5tzfMgIMn7Dz1B/Qtd
   4g0zRdb7X1AezZrzx8KBN8DJC9a4OeEsBdONtZ+yl8+CCt2KU6Eq8+l90
   J7JcWVzrkTizDsU7lA9mtX464jjC6rR7Zl3pmkgxClc5Wz9fLa+A2GGAJ
   g==;
X-CSE-ConnectionGUID: X9PAsFzbTaiocGaj1FbPPQ==
X-CSE-MsgGUID: EFFwhWzcRDOxWQuO/6EUYw==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5917062"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="5917062"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 04:48:17 -0800
X-CSE-ConnectionGUID: qJaR0r1jSPmiKW0TsSPsqA==
X-CSE-MsgGUID: hLrPkZilQ9+Dfw8T3HpuCQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="16024359"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.215])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 04:48:15 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Date: Fri, 11 Dec 2026 14:48:10 +0200 (EET)
To: =?ISO-8859-15?Q?Hasan-H=FCseyin_Kayisci?= <kayiscihasan@gmail.com>
cc: platform-driver-x86@vger.kernel.org, Hans de Goede <hansg@kernel.org>
Subject: Re: [PATCH 2/2] platform/x86: hp-wmi: Support max fan mode on ZBook
 Studio G8
In-Reply-To: <20261122154225.61211-3-kayiscihasan@gmail.com>
Message-ID: <7bebda28-9e4a-b94e-b0b0-34dac7824e15@linux.intel.com>
References: <20261122154225.61211-1-kayiscihasan@gmail.com> <20261122154225.61211-3-kayiscihasan@gmail.com>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="8323328-790419671-1796993290=:1256"

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--8323328-790419671-1796993290=:1256
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: QUOTED-PRINTABLE

On Sun, 22 Nov 2026, Hasan-H=C3=BCseyin Kayisci wrote:

> On the ZBook Studio G8 the HPWMI_FAN_SPEED_MAX_SET_QUERY command fails,
> so writing pwm1_enable fails with -EINVAL and hwmon init logs "Failed
> to apply initial fan settings: -22".
>=20
> The EC on this board has a fan mode register at offset 0x2d, which the
> DPTF IETM.IMOK method writes on Windows. The low nibble selects the mode
> for the CPU fan and the high nibble for the GPU fan. Mode 0 is the
> automatic fan curve and mode 1 holds the fans at the highest fixed
> level the EC offers (about 4700 RPM on this machine, versus about 4100
> RPM reached in automatic mode under sustained full CPU load). The EC
> also accepts mode 2, a lower fixed level, which has no hwmon
> equivalent and isn't exposed. Writes of other values are ignored.
>=20
> Add an optional set_fan_speed_max callback to the fan profile
> parameters and implement it for this board by writing the EC fan mode
> register, so pwm1_enable 0 (full speed) and 2 (automatic) work. Manual
> control (pwm1_enable 1) stays unsupported: the EC ignores host writes to
> its fan target registers.
>=20
> Tested on a ZBook Studio G8 with BIOS T92 01.25.00.
>=20
> This patch was written with the help of an AI coding assistant (Claude
> Opus 5.5, via Claude Code), which found the register by disassembling
> the DSDT and probing the EC, and drafted the code and this changelog.
> All of it was reviewed and tested on hardware by the submitter.

This paragraph should not be part of changelog.

> Signed-off-by: Hasan-H=C3=BCseyin Kayisci <kayiscihasan@gmail.com>
> ---
>  drivers/platform/x86/hp/hp-wmi.c | 34 ++++++++++++++++++++++++++++++--
>  1 file changed, 32 insertions(+), 2 deletions(-)
>=20
> diff --git a/drivers/platform/x86/hp/hp-wmi.c b/drivers/platform/x86/hp/h=
p-wmi.c
> index c4896435c..9e1729af4 100644
> --- a/drivers/platform/x86/hp/hp-wmi.c
> +++ b/drivers/platform/x86/hp/hp-wmi.c
> @@ -63,6 +63,15 @@ enum hp_ec_offsets {
>  =09HP_OMEN_EC_THERMAL_PROFILE_OFFSET=09=09=3D 0x95,
>  };
> =20
> +/*
> + * EC fan mode register on ZBook boards, also written by the DPTF IETM.I=
MOK
> + * method. Low nibble is the CPU fan, high nibble the GPU fan. 0 selects=
 the
> + * automatic fan curve, 1 the highest fixed fan level.
> + */
> +#define HP_EC_FAN_MODE_OFFSET=090x2d
> +#define HP_EC_FAN_MODE_AUTO=090x00
> +#define HP_EC_FAN_MODE_MAX=090x11
> +
>  #define HP_FAN_SPEED_AUTOMATIC=09 0x00
>  #define HP_POWER_LIMIT_DEFAULT=09 0x00
>  #define HP_POWER_LIMIT_NO_CHANGE 0xFF
> @@ -151,6 +160,8 @@ struct hp_wmi_fan_profile_params {
>  =09int (*get_fan_speed)(int fan);
>  =09/* Number of fans, 0 to query it with HPWMI_FAN_COUNT_GET_QUERY */
>  =09int fan_count;
> +=09/* Optional, defaults to HPWMI_FAN_SPEED_MAX_SET_QUERY */
> +=09int (*set_fan_speed_max)(int enabled);

Order the function pointers next to each other.

>  =09bool fan_table;
>  };
> =20
> @@ -187,14 +198,17 @@ static const struct hp_wmi_board_params omen_v1_no_=
ec_board_params =3D {
>  };
> =20
>  static int hp_wmi_get_fan_speed_thermal_status(int fan);
> +static int hp_wmi_ec_fan_speed_max_set(int enabled);
> +static const struct hp_wmi_fan_profile_params *hp_wmi_fan_profile(void);
> =20
>  /*
>   * Business notebooks (e.g. ZBook) without the gaming fan commands, whic=
h
>   * report fan tachometer readings through the thermal status query.
>   */
>  static const struct hp_wmi_fan_profile_params thermal_status_fan_profile=
_params =3D {
> -=09.get_fan_speed=09=3D hp_wmi_get_fan_speed_thermal_status,
> -=09.fan_count=09=3D 2,
> +=09.get_fan_speed=09=09=3D hp_wmi_get_fan_speed_thermal_status,
> +=09.fan_count=09=09=3D 2,
> +=09.set_fan_speed_max=09=3D hp_wmi_ec_fan_speed_max_set,
>  };
> =20
>  static const struct hp_wmi_board_params thermal_status_board_params =3D =
{
> @@ -1226,10 +1240,26 @@ static int omen_thermal_profile_get(void)
>  =09return data;
>  }
> =20
> +static int hp_wmi_ec_fan_speed_max_set(int enabled)
> +{
> +=09int ret;
> +
> +=09ret =3D ec_write(HP_EC_FAN_MODE_OFFSET,
> +=09=09       enabled ? HP_EC_FAN_MODE_MAX : HP_EC_FAN_MODE_AUTO);
> +=09if (ret)
> +=09=09return ret;
> +
> +=09return enabled;
> +}
> +
>  static int hp_wmi_fan_speed_max_set(int enabled)
>  {
> +=09const struct hp_wmi_fan_profile_params *params =3D hp_wmi_fan_profile=
();
>  =09int ret;
> =20
> +=09if (params && params->set_fan_speed_max)
> +=09=09return params->set_fan_speed_max(enabled);
> +
>  =09ret =3D hp_wmi_perform_query(HPWMI_FAN_SPEED_MAX_SET_QUERY, HPWMI_GM,
>  =09=09=09=09   &enabled, sizeof(enabled), 0);
> =20
>=20

--=20
 i.

--8323328-790419671-1796993290=:1256--
