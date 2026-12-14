Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797252032;
	b=ydjNuryYpG1d1zN4rWbkeN9nS9tBdV202i2cYEoyLR1zcdGKBlFMggA5i+u77k/9kHp5
	 X01D16M/ja8QGCtRAbamqdc3Ds+Q/SUg31pJ2lJKn34Wb3R4quufp5OU0tigb5+ZDItvS
	 bHMoYDZU0ysAeE2qrzL1WqSG4j03aH1KeRV0lBZ7Yzk9PSVkmfckUOxQJIMBI7ppG8+0r
	 jslbSLGMdqCmHeAo9lacy99tvx14nHHByFQfsUgL900oJh4IiUTHaGEhgVSzhWoJz3I3N
	 H8Dck5D1DxJrBa66oyPDAH/Y8/SYOTs1OyppGYx12Km/5ho8Xh1ZPnIi0N7N1QStmNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797252032;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:To:cc:
	 Subject:In-Reply-To:Message-ID:References:MIME-Version:Content-Type;
	bh=7jAMf356bNNjYsPy+Dw++OEOAPLZ4Cd3D1ebNI0Czdg=;
	b=J68h+x9/4Ni4zY4dqta993rH5SZztwG3GWHfKhB1uwQB8WqAmw3WeMQEa3bIrcYinu7h
	 bTCx/t8aVsXmhIhjdFSj9ZCbwgkeZ8B2h8hA7I831+fqc9qoeyZxZBjP6wAj88qHSN5aD
	 7IiID3T2keYHg6JUUDE+yL5PKsf7pXcfJh2Ncrr+uE2NqI+RQ4xyjTvwrfuhwpEDK03AM
	 ClLiN7NSDNjYtHy+woAHm5Y/PtnuLoRTRStUd74HSYOsFAauN32/nxO6Pxl/qjNvi/gie
	 x1Yg0pcD54QOIqOePe8cNkObM7mFbfYntPFWumNH5UCCKjJmO4bfW4hnTPripZPwCwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=b4UFy+1C;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D3F3606A31D;
	Mon, 14 Dec 2026 12:40:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D3F3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=b4UFy+1C
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797252031; x=1828788031;
  h=from:date:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=7jAMf356bNNjYsPy+Dw++OEOAPLZ4Cd3D1ebNI0Czdg=;
  b=b4UFy+1CCrsWr1xP1BEZEYzD6+ybjeK6SU96j/dWetBi077vKPess8ZZ
   2hetG3n7p2I7LHV1z8yzJrNg0WmJjtm5CsNQTWoijwTiLMl++X4K7i1a2
   S85ybTOZXq02KAMPkOR68Z5KiG3V0yRPT6aFuCBf3tgIaoNbqEOrZdhRN
   zk8Rhjry5Se9y/wlF2RgNYGeSDr2rz7Zo9+TVK/w8rC5fgOljo1lTzGkG
   hE8PmbSL/jn4TA+JwkWCJds3ZmXSoEJ1Jn7IVeow7PNvB/dprnBq940lQ
   c7zUXB8nTmJkVHGckAYhdESJXj7625maq17ANXGs4qGTZSX5HtZNSRwSZ
   w==;
X-CSE-ConnectionGUID: QAEvX4y6RNONpZKC84jS+w==
X-CSE-MsgGUID: 6K+OK7T4TPKdedssfKM0+Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6198744"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6198744"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 04:40:30 -0800
X-CSE-ConnectionGUID: lwzk71jYS0irUIzSs3is6Q==
X-CSE-MsgGUID: BLBlZx1GTgSsm1+GPES7SA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="16563943"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.177])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 04:40:29 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Date: Mon, 14 Dec 2026 14:40:24 +0200 (EET)
To: =?ISO-8859-15?Q?Eren_=D6zen?= <erenozen@protonmail.com>
cc: Hans de Goede <hansg@kernel.org>, platform-driver-x86@vger.kernel.org, 
    LKML <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] platform/x86: huawei-wmi: Set battery charge thresholds
 through \SBCM
In-Reply-To: <20261112-huawei-wmi-charge-mode-v1-1-89974ab1e859@protonmail.com>
Message-ID: <8b98320a-cb35-e631-7f35-9d30b6428c13@linux.intel.com>
References: <20261112-huawei-wmi-charge-mode-v1-1-89974ab1e859@protonmail.com>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="8323328-1813500419-1797252024=:1197"

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--8323328-1813500419-1797252024=:1197
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: QUOTED-PRINTABLE

On Thu, 12 Nov 2026, Eren =C3=96zen via B4 Relay wrote:

> From: Eren =C3=96zen <erenozen@protonmail.com>
>=20
> Newer Huawei firmware implements \GBCM/\SBCM ("battery charge mode",
> HWMI functions 0x1603 and 0x1503) next to \GBTT/\SBTT. Besides a pair
> of thresholds, they hold a charge mode and a parameter byte of unknown
> meaning.
>=20
> On the HUAWEI MateBook 16 (CREM-WXX9, BIOS 2.32), the charge mode
> decides whether the EC uses the thresholds returned by \GBTT. With the
> charger connected and the battery above the end threshold, the battery
> discharged in charge modes 1, 2 and 3, but charged in modes 0 and 4.
>=20
> The driver disables the limit by writing 0/100 through \SBTT, which
> stores it as 0/0. On this machine that switches the EC to charge mode 4
> ("smart charge" in Huawei's PC Manager), after which \GBTT reports
> 40/70 and so does the driver. In this mode, with the charger connected,
> the battery charged from 75% to 87% in 20 minutes and was still
> charging (at 81% it had not started charging).
>=20
> A later \SBTT write does not necessarily leave charge mode 4. 40/70
> switched the EC back to charge mode 1, but with 75/80, a pair UPower
> writes on this machine, the EC stayed in charge mode 4 and the battery
> kept charging at 88% while the driver reported 75/80. So once GNOME's
> "Preserve Battery Health" setting has been turned off, turning it back
> on can leave the battery charging past the limit.
>=20
> When the firmware provides \GBCM and \SBCM, write the thresholds
> through \SBCM in charge mode 1, keeping the parameter byte reported by
> the firmware, and write 0/100 as 0/0. Thresholds set through \SBCM are
> also reported by \GBTT, so keep reading them from there, but report
> 0/100 while the EC is in a charge mode other than 1 to 3, which may
> have been set by another OS or an older kernel. Report an end threshold
> of 0 as 100.
>=20
> The new interface is only used if both methods exist and \GBCM returns
> a zero status, so other firmware keeps using \GBTT/\SBTT unchanged.
>=20
> Link: https://github.com/aymanbagabas/Huawei-WMI/issues/55
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Eren =C3=96zen <erenozen@protonmail.com>
> ---
> Tested on a HUAWEI MateBook 16 (CREM-WXX9, AMD, BIOS 2.32) running
> Fedora's 7.2.15 kernel. This huawei-wmi.c was built out of tree (W=3D1
> and C=3D2 clean) and loaded in place of the in-tree module. The charger
> was connected, the battery was at 83-84%, and the EC state was read
> with raw HWMI calls:
>=20
>   mode 1 or 2 with \GBTT 40/70             -> reads 40/70
>   mode 0 or 4 with \GBTT 40/70             -> reads 0/100
>   in-tree driver state (mode 1, 40/70 in
>     \GBTT, 0/0 in \GBCM)                   -> reads 40/70
>   mode 4, then write 75/80                 -> mode 1, discharging
>   GNOME off (UPower)                       -> mode 1 0/0, charging
>   GNOME on (UPower)                        -> mode 1 75/80, discharging
>=20
> With the same write path in an earlier revision, I also tested writing
> only the start or end attribute, 0/80, 40/100 (charging at 84%),
> rejected invalid values, and a 4.5 minute s2idle with the limit kept.
> In charge mode 1, a 1 hour lid-closed s2idle did not charge either.
>=20
> The start threshold does not seem to be used by this EC: with 79/83, once
> charging had stopped at 83%, unplugging until 82% and reconnecting the
> charger made it charge back to 83% right away. This is not changed by
> this patch. While connected, the EC holds the battery at the end
> threshold ("Not charging", 0 A) or discharges it when it is above it.
>=20
> Not tested: other models, and firmware without \GBCM. For the latter,
> I only checked in this machine's AML that the HWMI dispatcher returns a
> non-zero status for unknown functions. The acpi_has_method() checks
> follow what the driver already does for \GFRS/\SFRS. The get-then-set
> in the sysfs store callbacks predates this patch and is left alone.
> Tested-by from other Huawei/Honor owners is welcome.
>=20
> I found this because the battery kept charging to 100% with "Preserve
> Battery Health" enabled. The ACPI/EC analysis, the test module used for
> raw HWMI calls and this patch were done with an AI coding assistant
> (Claude) under my direction, and tested on my machine. I reviewed the
> change and can explain it.
> ---
>  drivers/platform/x86/huawei-wmi.c | 94 +++++++++++++++++++++++++++++++++=
++++++
>  1 file changed, 94 insertions(+)
>=20
> diff --git a/drivers/platform/x86/huawei-wmi.c b/drivers/platform/x86/hua=
wei-wmi.c
> index 96ee9a97c..917fb2fa8 100644
> --- a/drivers/platform/x86/huawei-wmi.c
> +++ b/drivers/platform/x86/huawei-wmi.c
> @@ -36,6 +36,8 @@
>  enum {
>  =09BATTERY_THRESH_GET=09=09=3D 0x00001103, /* \GBTT */
>  =09BATTERY_THRESH_SET=09=09=3D 0x00001003, /* \SBTT */
> +=09BATTERY_CHARGE_MODE_GET=09=09=3D 0x00001603, /* \GBCM */
> +=09BATTERY_CHARGE_MODE_SET=09=09=3D 0x00001503, /* \SBCM */
>  =09FN_LOCK_GET=09=09=09=3D 0x00000604, /* \GFRS */
>  =09FN_LOCK_SET=09=09=09=3D 0x00000704, /* \SFRS */
>  =09MICMUTE_LED_SET=09=09=09=3D 0x00000b04, /* \SMLS */
> @@ -61,6 +63,7 @@ struct huawei_wmi_debug {
> =20
>  struct huawei_wmi {
>  =09bool battery_available;
> +=09bool charge_mode_available;
>  =09bool fn_lock_available;
> =20
>  =09struct huawei_wmi_debug debug;
> @@ -324,11 +327,87 @@ static void huawei_wmi_leds_setup(struct device *de=
v)
> =20
>  /* Battery protection */
> =20
> +/*
> + * Newer firmware also implements \GBCM and \SBCM ("battery charge mode"=
).
> + * \GBCM returns the charge mode in byte 1, a parameter of unknown meani=
ng
> + * in byte 2 and a pair of thresholds in bytes 3 and 4, and \SBCM takes =
the
> + * same four values in bytes 2 to 5 of its argument. Thresholds set thro=
ugh
> + * \SBCM are also returned by \GBTT, but \SBTT does not update the ones
> + * returned by \GBCM.
> + *
> + * In charge modes 1 to 3 the EC does not charge above the end threshold
> + * returned by \GBTT, and a 0/0 pair means that charging is not limited.
> + * In charge modes 0 and 4 it charges past the end threshold. \SBTT,
> + * which turns a 0/100 request into 0/0, switches the EC to charge mode =
4
> + * ("smart charge") in that case, and a later \SBTT write does not
> + * necessarily switch it back. So write the thresholds through \SBCM in
> + * charge mode 1 instead.
> + */
> +#define HWMI_CHARGE_MODE_THRESHOLDS=091
> +#define HWMI_CHARGE_MODE_PRESET_LAST=093
> +
> +static int huawei_wmi_charge_mode_get(u8 *mode, u8 *param)
> +{
> +=09u8 ret[0x100] =3D {};
> +=09int err;
> +
> +=09err =3D huawei_wmi_cmd(BATTERY_CHARGE_MODE_GET, ret, sizeof(ret));
> +=09if (err)
> +=09=09return err;
> +
> +=09if (mode)
> +=09=09*mode =3D ret[1];
> +=09if (param)
> +=09=09*param =3D ret[2];
> +
> +=09return 0;
> +}
> +
> +static int huawei_wmi_charge_mode_set(int start, int end)
> +{
> +=09union hwmi_arg arg;
> +=09u8 param;
> +=09int err;
> +
> +=09err =3D huawei_wmi_charge_mode_get(NULL, &param);
> +=09if (err)
> +=09=09return err;
> +
> +=09if (start =3D=3D 0 && end =3D=3D 100)
> +=09=09end =3D 0;
> +
> +=09arg.cmd =3D BATTERY_CHARGE_MODE_SET;
> +=09arg.args[2] =3D HWMI_CHARGE_MODE_THRESHOLDS;
> +=09arg.args[3] =3D param;
> +=09arg.args[4] =3D start;
> +=09arg.args[5] =3D end;

Could the destination be made a struct so this assigns to named fields=20
instead of literal indexes?

> +
> +=09return huawei_wmi_cmd(arg.cmd, NULL, 0);
> +}
> +
>  static int huawei_wmi_battery_get(int *start, int *end)
>  {
>  =09u8 ret[0x100];
>  =09int err, i;
> =20
> +=09if (huawei_wmi->charge_mode_available) {
> +=09=09u8 mode;
> +
> +=09=09err =3D huawei_wmi_charge_mode_get(&mode, NULL);
> +=09=09if (err)
> +=09=09=09return err;
> +
> +=09=09/* The thresholds are not used in the other charge modes. */
> +=09=09if (mode < HWMI_CHARGE_MODE_THRESHOLDS ||
> +=09=09    mode > HWMI_CHARGE_MODE_PRESET_LAST) {
> +=09=09=09if (start)
> +=09=09=09=09*start =3D 0;
> +=09=09=09if (end)
> +=09=09=09=09*end =3D 100;
> +=09=09=09return 0;
> +=09=09}
> +=09}
> +
>  =09err =3D huawei_wmi_cmd(BATTERY_THRESH_GET, ret, sizeof(ret));
>  =09if (err)
>  =09=09return err;
> @@ -342,6 +421,10 @@ static int huawei_wmi_battery_get(int *start, int *e=
nd)
>  =09=09=09*end =3D ret[i];
>  =09} while (i > 2 && !ret[i--]);
> =20
> +=09/* A 0/0 pair means that charging is not limited. */
> +=09if (huawei_wmi->charge_mode_available && end && !*end)
> +=09=09*end =3D 100;
> +
>  =09return 0;
>  }
> =20
> @@ -353,6 +436,9 @@ static int huawei_wmi_battery_set(int start, int end)
>  =09if (start < 0 || end < 0 || start > 100 || end > 100)
>  =09=09return -EINVAL;
> =20
> +=09if (huawei_wmi->charge_mode_available)
> +=09=09return huawei_wmi_charge_mode_set(start, end);
> +
>  =09arg.cmd =3D BATTERY_THRESH_SET;
>  =09arg.args[2] =3D start;
>  =09arg.args[3] =3D end;
> @@ -507,6 +593,14 @@ static void huawei_wmi_battery_setup(struct device *=
dev)
>  {
>  =09struct huawei_wmi *huawei =3D dev_get_drvdata(dev);
> =20
> +=09/*
> +=09 * Only trust the \GBCM status if the firmware actually implements th=
e
> +=09 * methods, in case the HWMI dispatcher of some model reports success
> +=09 * for unknown functions.
> +=09 */
> +=09huawei->charge_mode_available =3D acpi_has_method(NULL, "\\GBCM") &&
> +=09=09=09=09=09acpi_has_method(NULL, "\\SBCM") &&
> +=09=09=09=09=09!huawei_wmi_charge_mode_get(NULL, NULL);
>  =09huawei->battery_available =3D true;
>  =09if (huawei_wmi_battery_get(NULL, NULL)) {
>  =09=09huawei->battery_available =3D false;
>=20
> ---
> base-commit: a514d723595bd8e5ce926a7fea148ceb3c26915c
> change-id: 20261112-huawei-wmi-charge-mode-7f4fc964130d
>=20
> Best regards,
>=20

--=20
 i.

--8323328-1813500419-1797252024=:1197--
