Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796993160;
	b=JoahKMh3ParcAczfoBjCnHPNraQhpyrKxmJ9t91Vu9UVXoxTtd3nIApIChmT2Y0zFjVZ
	 dJDHVOnUssolZ5s527pJVtp7bx5azg0kTgmMjgr6AQu6jal0s8mRNUDKWPXEO2WjQ60Ul
	 Y1fUGqmUq4uhQv/5pdBy6hr+qL+/DF1+ef+U6MpD7BPJ89KH44IjoBFs+cJuv2RFZtIgm
	 zxFU+cNeLfBKB9IUdOsACJZijy88JpOHYUcwXA3jZb90CMDQgLAEP5xflpCBUs3I4U1fK
	 3tD3gRwsxsUcvE++1lDpxK+8uLr0/KNkcosvtZzwirgoLoEOGhIA1E8Hg0IXjnvqd5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796993160;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:To:cc:
	 Subject:In-Reply-To:Message-ID:References:MIME-Version:Content-Type;
	bh=Aj6sbvf54T1GlT9FgvNf47SNDK5NJnENGP6W2uf8JOo=;
	b=W86HHMDzbXjNJA7uBtVSwQCtg0kXyo965GJHBeAsde5e5+3h7Q+7gWwXtYfRv0tYEWDB
	 3xB9lZvIU7ziWjRZd5fg8gFPbc72TguFZHfcIs5Bg3g9VH1OaKS4T/NLcEPnf/+9MHVNN
	 cShNlryg7z79HdPBaIGfntepDW2A76n3IJjOl/X96AGJyGyz8cjv+618DTR14/N5IAFIR
	 /STTRtPzjCDHZZtGlE3f1WkaTX1lrR/rNqyS2iI1qVgn+SgaVI5G5yVwzDiRictmqSYf/
	 K7DD47qSW9jf62/kBuw+/2zSD3xYoHwePe5ag4MFaw4Ximhh7Rbw/CVvmKTyVqgRbDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YUbxOK46;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24EC6606A31A
	for <platform-driver-x86@vger.kernel.org>; Fri, 11 Dec 2026 12:45:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24EC6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YUbxOK46
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796993159; x=1828529159;
  h=from:date:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=Aj6sbvf54T1GlT9FgvNf47SNDK5NJnENGP6W2uf8JOo=;
  b=YUbxOK46f70TdH+w2R00Zt/CHUcYckYQDvtK2dPg8NFZqxKDW/0bGYai
   wF9CYLr8EFycY5DpD/9hwC48SuWryiiJE4egkWfvsPbPkwP06fhAY784N
   tT3V6FmTuurUuxqHRNIFB0LseThIfZ5+q+ejp9vZctTIhxkUuL54MMTHT
   A9Fr3cBc243VcT9LtBFPZS09EAh6kB48dxMlcflgZMmdSximLvKGY0EbH
   Ky34QGzcdJ5Xj1RvITF9GCvljVXhJmG36c61l8hMoP2C172CApm4MT2v+
   v5ntXYZ5iMfohPSEE6296jph9I4Qpn18TY14jLDxHOapcEbOCZbITBLEs
   w==;
X-CSE-ConnectionGUID: NIARg0B4S5uBw7HF34wA4A==
X-CSE-MsgGUID: uGrzE78lQz2t0OkT8FFXVQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6029495"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="6029495"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 04:45:59 -0800
X-CSE-ConnectionGUID: Sos4ISHgQWS82SG8gnPdXQ==
X-CSE-MsgGUID: L5PNdwIUTK+uKBBiGHhPcg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="15868908"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.215])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 04:45:57 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Date: Fri, 11 Dec 2026 14:45:52 +0200 (EET)
To: =?ISO-8859-15?Q?Hasan-H=FCseyin_Kayisci?= <kayiscihasan@gmail.com>
cc: platform-driver-x86@vger.kernel.org, Hans de Goede <hansg@kernel.org>
Subject: Re: [PATCH 1/2] platform/x86: hp-wmi: Add fan speed readout for
 ZBook Studio G8
In-Reply-To: <20261122154225.61211-2-kayiscihasan@gmail.com>
Message-ID: <e987a745-74f3-7443-5d6a-39e3acb37091@linux.intel.com>
References: <20261122154225.61211-1-kayiscihasan@gmail.com> <20261122154225.61211-2-kayiscihasan@gmail.com>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="8323328-1273823735-1796993152=:1256"

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--8323328-1273823735-1796993152=:1256
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: QUOTED-PRINTABLE

On Sun, 22 Nov 2026, Hasan-H=C3=BCseyin Kayisci wrote:

> The HP ZBook Studio G8 (board 8873) doesn't support the gaming notebook
> fan WMI commands, so the hwmon device registered by hp-wmi exposes no
> fan speed at all, only a pwm1_enable attribute that fails with -EINVAL.
>=20
> Its firmware does report fan tachometer readings through the thermal
> status query (0x28, page 0x07), which returns a 16-bit tachometer period
> for each fan starting at byte 2. Convert the period to RPM the same way
> the firmware's own \_TZ.GFRM method does.
>=20
> Byte 0 of the reply is the index of the last fan with a non-zero
> reading rather than a fan count, so take the fan count from the board
> data instead. The firmware rejects the query unless the input size is
> exactly 4 bytes.
>=20
> Add a fan_count field to the fan profile parameters so boards can
> provide a static fan count, and only treat a board as supporting manual
> fan control when it also has a fan table, which this board doesn't.

This should tell upfront that all the existing users that provide=20
get_fan_speed set also fan table so it doesnt' change behavior for them.

> Tested on a ZBook Studio G8 with BIOS T92 01.25.00: fan1_input and
> fan2_input match the values from the EC tachometer registers.
>=20
> This patch was written with the help of an AI coding assistant (Claude
> Opus 5.5, via Claude Code), which disassembled the DSDT, probed the
> firmware interfaces, and drafted the code and this changelog. All of it
> was reviewed and tested on hardware by the submitter.

This paragraph is not necessary for the changelog, it should be under ---=
=20
line if you still want to say that.

> Signed-off-by: Hasan-H=C3=BCseyin Kayisci <kayiscihasan@gmail.com>
> ---
>  drivers/platform/x86/hp/hp-wmi.c | 96 +++++++++++++++++++++++++++-----
>  1 file changed, 82 insertions(+), 14 deletions(-)
>=20
> diff --git a/drivers/platform/x86/hp/hp-wmi.c b/drivers/platform/x86/hp/h=
p-wmi.c
> index 0069af868..c4896435c 100644
> --- a/drivers/platform/x86/hp/hp-wmi.c
> +++ b/drivers/platform/x86/hp/hp-wmi.c
> @@ -39,6 +39,7 @@
>  #include <linux/slab.h>
>  #include <linux/string.h>
>  #include <linux/types.h>
> +#include <linux/unaligned.h>
>  #include <linux/workqueue.h>
> =20
>  #include <acpi/battery.h>
> @@ -148,6 +149,8 @@ static const struct thermal_profile_params omen_v1_no=
_ec_thermal_params =3D {
> =20
>  struct hp_wmi_fan_profile_params {
>  =09int (*get_fan_speed)(int fan);
> +=09/* Number of fans, 0 to query it with HPWMI_FAN_COUNT_GET_QUERY */
> +=09int fan_count;
>  =09bool fan_table;
>  };
> =20
> @@ -183,6 +186,21 @@ static const struct hp_wmi_board_params omen_v1_no_e=
c_board_params =3D {
>  =09.fan_profile=09=09=3D &victus_s_fan_profile_params,
>  };
> =20
> +static int hp_wmi_get_fan_speed_thermal_status(int fan);
> +
> +/*
> + * Business notebooks (e.g. ZBook) without the gaming fan commands, whic=
h
> + * report fan tachometer readings through the thermal status query.
> + */
> +static const struct hp_wmi_fan_profile_params thermal_status_fan_profile=
_params =3D {
> +=09.get_fan_speed=09=3D hp_wmi_get_fan_speed_thermal_status,
> +=09.fan_count=09=3D 2,
> +};
> +
> +static const struct hp_wmi_board_params thermal_status_board_params =3D =
{
> +=09.fan_profile=09=09=3D &thermal_status_fan_profile_params,
> +};
> +
>  static const struct hp_wmi_board_params *active_board_params;
> =20
>  static const struct thermal_profile_params *hp_wmi_thermal_profile(void)
> @@ -243,8 +261,13 @@ static const char * const victus_thermal_profile_boa=
rds[] =3D {
>  =09"8A26",
>  };
> =20
> -/* DMI board-specific feature data for Omen and Victus laptops. */
> +/* DMI board-specific feature data for Omen, Victus and ZBook laptops. *=
/
>  static const struct dmi_system_id hp_wmi_feature_boards[] __initconst =
=3D {
> +=09{
> +=09=09/* HP ZBook Studio 15.6 inch G8 Mobile Workstation PC */
> +=09=09.matches =3D { DMI_MATCH(DMI_BOARD_NAME, "8873") },
> +=09=09.driver_data =3D (void *)&thermal_status_board_params,
> +=09},
>  =09{
>  =09=09.matches =3D { DMI_MATCH(DMI_BOARD_NAME, "8902") },
>  =09=09.driver_data =3D (void *)&omen_v1_legacy_board_params,
> @@ -437,6 +460,7 @@ enum hp_wmi_commandtype {
>  =09HPWMI_HOTKEY_QUERY=09=09=3D 0x0c,
>  =09HPWMI_FEATURE2_QUERY=09=09=3D 0x0d,
>  =09HPWMI_WIRELESS2_QUERY=09=09=3D 0x1b,
> +=09HPWMI_THERMAL_STATUS_QUERY=09=3D 0x28,
>  =09HPWMI_POSTCODEERROR_QUERY=09=3D 0x2a,
>  =09HPWMI_BATTERY_CHARGE_MODE=09=3D 0x2b,
>  =09HPWMI_SYSTEM_DEVICE_MODE=09=3D 0x40,
> @@ -856,6 +880,43 @@ static int hp_wmi_get_fan_speed_victus_s(int fan)
>  =09return fan_data[fan] * 100;
>  }
> =20
> +/*
> + * Thermal status query, fan tachometer page. The output holds a 16-bit
> + * tachometer period per fan starting at byte 2. Byte 0 is the index of =
the
> + * last fan with a non-zero reading, so it can't be used as the fan coun=
t.
> + * The period is converted to RPM the same way the firmware does in its =
own
> + * \_TZ fan speed methods.
> + */
> +#define HP_THERMAL_STATUS_FAN_TACH=090x07
> +#define HP_THERMAL_STATUS_TACH_OFFSET=092
> +#define HP_THERMAL_STATUS_MAX_FANS=092
> +#define HP_FAN_TACH_PERIOD_TO_RPM=090x3c000
> +
> +static int hp_wmi_get_fan_speed_thermal_status(int fan)
> +{
> +=09u8 data[128] =3D { HP_THERMAL_STATUS_FAN_TACH };
> +=09int ret, offset;
> +=09u16 period;
> +
> +=09if (fan < 0 || fan >=3D HP_THERMAL_STATUS_MAX_FANS)
> +=09=09return -EINVAL;
> +
> +=09/* The firmware rejects any input size other than 4 bytes */
> +=09ret =3D hp_wmi_perform_query(HPWMI_THERMAL_STATUS_QUERY, HPWMI_READ,
> +=09=09=09=09   data, sizeof(u32), sizeof(data));
> +=09if (ret)
> +=09=09return ret < 0 ? ret : -EINVAL;
> +
> +=09offset =3D HP_THERMAL_STATUS_TACH_OFFSET + fan * sizeof(period);

Why is offset int?

> +=09period =3D get_unaligned_le16(&data[offset]);
> +
> +=09/* A stopped fan reports an empty period */
> +=09if (!period)
> +=09=09return 0;
> +
> +=09return DIV_ROUND_CLOSEST(HP_FAN_TACH_PERIOD_TO_RPM, period);

Add include.

> +}
> +
>  static int hp_wmi_read_int(int query)
>  {
>  =09int val =3D 0, ret;
> @@ -2271,7 +2332,7 @@ static bool hp_wmi_fan_control_supported(void)
>  {
>  =09const struct hp_wmi_fan_profile_params *params =3D hp_wmi_fan_profile=
();
> =20
> -=09return params && params->get_fan_speed;
> +=09return params && params->get_fan_speed && params->fan_table;
>  }
> =20
>  static bool hp_wmi_fan_table_supported(void)
> @@ -2291,6 +2352,16 @@ static int hp_wmi_get_active_fan_speed(int fan)
>  =09return params->get_fan_speed(fan);
>  }
> =20
> +static int hp_wmi_read_fan_speed(int fan)
> +{
> +=09const struct hp_wmi_fan_profile_params *params =3D hp_wmi_fan_profile=
();
> +
> +=09if (params && params->get_fan_speed)
> +=09=09return params->get_fan_speed(fan);
> +
> +=09return hp_wmi_get_fan_speed(fan);
> +}
> +
>  static int victus_s_gpu_thermal_profile_get(bool *ctgp_enable,
>  =09=09=09=09=09    bool *ppab_enable,
>  =09=09=09=09=09    u8 *dstate,
> @@ -2963,13 +3034,8 @@ static umode_t hp_wmi_hwmon_is_visible(const void =
*data,
>  =09case hwmon_fan:
>  =09=09if (priv->fan_count <=3D 0)
>  =09=09=09return 0;
> -=09=09if (hp_wmi_fan_control_supported()) {
> -=09=09=09if (hp_wmi_get_active_fan_speed(channel) >=3D 0)
> -=09=09=09=09return 0444;
> -=09=09} else {
> -=09=09=09if (hp_wmi_get_fan_speed(channel) >=3D 0)
> -=09=09=09=09return 0444;
> -=09=09}
> +=09=09if (hp_wmi_read_fan_speed(channel) >=3D 0)
> +=09=09=09return 0444;

Please do refactoring of existing code in own commit. I'm not entirely=20
convinced this particular context is identical to what was done before,=20
or the refactoring at least seems to result in code that is more messy=20
with those parallel wrappers.

>  =09=09break;
>  =09default:
>  =09=09return 0;
> @@ -2988,10 +3054,7 @@ static int hp_wmi_hwmon_read(struct device *dev, e=
num hwmon_sensor_types type,
>  =09priv =3D dev_get_drvdata(dev);
>  =09switch (type) {
>  =09case hwmon_fan:
> -=09=09if (hp_wmi_fan_control_supported())
> -=09=09=09ret =3D hp_wmi_get_active_fan_speed(channel);
> -=09=09else
> -=09=09=09ret =3D hp_wmi_get_fan_speed(channel);
> +=09=09ret =3D hp_wmi_read_fan_speed(channel);

Refactoring existing code.

>  =09=09if (ret < 0)
>  =09=09=09return ret;
>  =09=09*val =3D ret;
> @@ -3122,6 +3185,7 @@ static void hp_wmi_hwmon_keep_alive_handler(struct =
work_struct *work)
> =20
>  static int hp_wmi_setup_fan_settings(struct hp_wmi_hwmon_priv *priv)
>  {
> +=09const struct hp_wmi_fan_profile_params *params;
>  =09u8 fan_data[128] =3D { 0 };
>  =09struct victus_s_fan_table *fan_table;
>  =09u8 min_rpm, max_rpm;
> @@ -3131,7 +3195,11 @@ static int hp_wmi_setup_fan_settings(struct hp_wmi=
_hwmon_priv *priv)
> =20
>  =09/* Default behaviour on hwmon init is automatic mode */
>  =09priv->mode =3D PWM_MODE_AUTO;
> -=09priv->fan_count =3D hp_wmi_get_fan_count_userdefine_trigger();
> +=09params =3D hp_wmi_fan_profile();
> +=09if (params && params->fan_count)
> +=09=09priv->fan_count =3D params->fan_count;
> +=09else
> +=09=09priv->fan_count =3D hp_wmi_get_fan_count_userdefine_trigger();
> =20
>  =09/* Bypass devices without fan control support. */
>  =09if (!hp_wmi_fan_table_supported())
>=20
> base-commit: 9c82959c37bf69c2ace8a0f975cf2129ec1fd982
>=20

--=20
 i.

--8323328-1273823735-1796993152=:1256--
