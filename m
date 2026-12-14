Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797265940;
	b=RkR3RoLuFOXDRA383o1vbRAReSonn9omax4B/JKM48uL1JQuhgHrAjhTRGgn2Y9DFWgl
	 HnXM0OlCgirk7av9IDrO87cSVrvc5tlIkC3N5bVCbd+upKoZNKqXLFWU2g+krpPofdB0i
	 KmSIs4ipFxy00OmC7N8/wC413dbeYK+KRG2xNpVxwgUwfcE6GbqxFBwxnYFMYOb+u6EPW
	 xp7b9mtfoBxHV/jy2s6KDYegSfcrQqix5XXz0SdbTj6lQgPW2PIMyj/6pCMqKN0hpjCyg
	 s6uD2OZYrRl4WerGrz9lu0eZHaVr9dBJNaiJ20mZcri8pZw8I09VSyEyq5eMSdmDmMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797265940;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:To:cc:
	 Subject:In-Reply-To:Message-ID:References:MIME-Version:Content-Type;
	bh=xhWYfB0mdI+a8LX7VlI23nOpW2gUTW6UwwO5doTlBMQ=;
	b=yeITit9HFGkWAccmyHCta119i2ieupiannDjb9wUIHlZZYre14jMaZ2bqAz0ALZ9ZED6
	 spcGY0tERKeqqE9EIHA5+NgiTi9dh5b/ScnN0sVhkaRO7Qih45nJS8rxTEV4oy6NQfjpY
	 mNl+aqxblCE8tegK+WWOBggjwqzey2UqF1UPAsvpZ40i445FtOTRRG/m6mJCESx6X9nh8
	 8QaU52aVWkoDd0x+fxUrHB2O+jBhtgOTkFfbZBLw8wTR1K+5P2CJnyIgdGNt88K2PzB7Z
	 XUSYPYmBnJkfcwQ7GQPVzVoyP8ATCyE8JqCrMT99xZCBPYgzhvVfceMyB+advDVKMKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="k5/r4sbb";
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1790F606A32C;
	Mon, 14 Dec 2026 16:32:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1790F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=k5/r4sbb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797265941; x=1828801941;
  h=from:date:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=xhWYfB0mdI+a8LX7VlI23nOpW2gUTW6UwwO5doTlBMQ=;
  b=k5/r4sbbb/jQh+wiVZ8RttuqqUp/TGUdD5ErB52iYd48h9G3N+WFeILq
   y9iFnMmNYsj4oUOoBhgVPJCfurgrLYIwzsXUlc6JLzUleWM1uwN4wqhFO
   ivD6wy0ePDRQ/I3694PR0exI6jH5Ai5vXOaUYD1SgtYtxxjJS5x1zmXP2
   rp/jHd5/LQaKNMjBCiK/Ay50PIMqHoUQWIwHXvMnUJAOYXuo/CxHmPFGu
   3+OUAS17WI+AlPAY9tcF8EHCv1rRUWJJcL33/2qKg5KBmFND8A8ly7q8/
   xJvBpx/CNRk1Fy36QCZG/+SAUhtDFbBZItlf3XHoV/aKJGS37eL0KK8o9
   g==;
X-CSE-ConnectionGUID: 59ptZhAWRweDcwZwmyNwrg==
X-CSE-MsgGUID: gQAZ7Yy7Tt6NNOmUfEjCoQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6371193"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6371193"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 08:32:20 -0800
X-CSE-ConnectionGUID: i62YYHd4SpCUj5a2yPtMOg==
X-CSE-MsgGUID: 6ptTwkMJSI6+XQzoWLQLaQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="8208324"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.177])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 08:32:15 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Date: Mon, 14 Dec 2026 18:32:12 +0200 (EET)
To: Shuwen Bao <baoshuwen2013@outlook.com>
cc: emreleno@gmail.com, Hans de Goede <hansg@kernel.org>, 
    hello@kursatabayli.dev, krishna.chomal108@gmail.com, 
    LKML <linux-kernel@vger.kernel.org>, platform-driver-x86@vger.kernel.org, 
    radheykalra901@gmail.com, technosfan14@gmail.com
Subject: Re: [PATCH] platform/x86: hp-wmi: keep platform profile alive on
 OMEN 16-am2xxx
In-Reply-To: <SI2PR04MB58957F8A19D5E552E9BFB03CA2462@SI2PR04MB5895.apcprd04.prod.outlook.com>
Message-ID: <29e4ea2f-8f93-b187-ad70-bece06d6a667@linux.intel.com>
References: <f7612110-b309-2c81-690f-0f43e0520ab8@linux.intel.com> <SI2PR04MB58957F8A19D5E552E9BFB03CA2462@SI2PR04MB5895.apcprd04.prod.outlook.com>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="8323328-1009524609-1797265932=:44090"

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--8323328-1009524609-1797265932=:44090
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: QUOTED-PRINTABLE

On Sun, 22 Nov 2026, Shuwen Bao wrote:

> The HP OMEN 16-am2xxx (board 8F1C) embedded controller resets the
> thermal profile to balanced when its profile timer expires, about
> 90-120 seconds after the profile was last written.  When the
> performance profile is active this silently drops the CPU and GPU back
> to their default power limits.
>=20
> The existing omen_timed_thermal_profile_boards[] workaround cannot be
> used here because it is only consulted on the is_omen_thermal_profile()
> path, while this board is handled through hp_wmi_feature_boards[].
>=20
> Add a profile_keepalive quirk to the board data in the central DMI
> matching table and a generic keepalive that periodically re-applies the
> active platform profile, well before the EC timer expires.  The
> keepalive is stopped when balanced is selected and is restarted after
> the initial profile setup.
>=20
> Set the quirk for board 8F1C.
>=20
> Fixes: 2cd10a35f3f0 ("platform/x86: hp-wmi: add support for OMEN 16-am2xx=
x boards")
> Suggested-by: Ilpo J=C3=A4rvinen <ilpo.jarvinen@linux.intel.com>
> Link: https://lore.kernel.org/platform-driver-x86/f7612110-b309-2c81-690f=
-0f43e0520ab8@linux.intel.com/
> Signed-off-by: Shuwen Bao <baoshuwen2013@outlook.com>
> ---
>=20
> Hi Ilpo, Hans,
>=20
> This is a follow-up to the 8F1C support added by 2cd10a35f3f0.=20

Please send to own thread, otherwise tools will be confused.

> As you
> suggested, instead of extending omen_timed_thermal_profile_boards[], the
> keepalive is now driven by a per-board quirk in the central
> hp_wmi_feature_boards[] data and re-applies the active platform profile
> every 60 seconds.
>=20
> Only 8F1C sets the quirk.  The work is dispatched through the per-backend
> set_ec function, so it is not tied to the omen/victus/victus_s submodel
> paths.  The existing omen_timed_thermal_profile_boards[] handling is
> untouched.
>=20
> Tested on a HyperX OMEN 16-am2xxx (8F1C) with 7.4.0-rc3: with the
> performance profile selected and a 150-second stress-ng run on all 20
> CPUs, the maximum CPU frequency stayed at or above 4.3 GHz after the
> 90-120 second mark (mostly 4.3-4.7 GHz), with no fallback to the
> ~2.9 GHz balanced cap and no "Failed to refresh platform profile"
> messages.
>=20
> One question: would you prefer that the legacy timed boards
> (8A15/8A17/8A42/8BAD) be migrated to this keepalive in the same series,
> or is it fine to keep this patch scoped to the central feature-board
> table for now?  I left them on the existing EC timer workaround to avoid
> changing behavior without hardware to test it.
>=20
> Thanks,
> Shuwen
>=20
>  drivers/platform/x86/hp/hp-wmi.c | 80 ++++++++++++++++++++++++++++++--
>  1 file changed, 77 insertions(+), 3 deletions(-)
>=20
> diff --git a/drivers/platform/x86/hp/hp-wmi.c b/drivers/platform/x86/hp/h=
p-wmi.c
> index 0069af868..b22108dbd 100644
> --- a/drivers/platform/x86/hp/hp-wmi.c
> +++ b/drivers/platform/x86/hp/hp-wmi.c
> @@ -154,6 +154,8 @@ struct hp_wmi_fan_profile_params {
>  struct hp_wmi_board_params {
>  =09const struct thermal_profile_params *thermal_profile;
>  =09const struct hp_wmi_fan_profile_params *fan_profile;
> +=09/* The EC resets the thermal profile to balanced after a timeout. */
> +=09bool profile_keepalive;
>  };
> =20
>  static int hp_wmi_get_fan_speed_victus_s(int fan);
> @@ -178,6 +180,12 @@ static const struct hp_wmi_board_params omen_v1_lega=
cy_board_params =3D {
>  =09.fan_profile=09=09=3D &victus_s_fan_profile_params,
>  };
> =20
> +static const struct hp_wmi_board_params omen_v1_legacy_keepalive_board_p=
arams =3D {
> +=09.thermal_profile=09=3D &omen_v1_legacy_thermal_params,
> +=09.fan_profile=09=09=3D &victus_s_fan_profile_params,
> +=09.profile_keepalive=09=3D true,
> +};
> +
>  static const struct hp_wmi_board_params omen_v1_no_ec_board_params =3D {
>  =09.thermal_profile=09=3D &omen_v1_no_ec_thermal_params,
>  =09.fan_profile=09=09=3D &victus_s_fan_profile_params,
> @@ -193,6 +201,11 @@ static const struct thermal_profile_params *hp_wmi_t=
hermal_profile(void)
>  =09return active_board_params->thermal_profile;
>  }
> =20
> +static bool hp_wmi_profile_keepalive_supported(void)
> +{
> +=09return active_board_params && active_board_params->profile_keepalive;
> +}
> +
>  /* DMI board names of devices that should use the omen specific path for
>   * thermal profiles.
>   * This was obtained by taking a look in the windows omen command center
> @@ -375,7 +388,7 @@ static const struct dmi_system_id hp_wmi_feature_boar=
ds[] __initconst =3D {
>  =09},
>  =09{
>  =09=09.matches =3D { DMI_MATCH(DMI_BOARD_NAME, "8F1C") },
> -=09=09.driver_data =3D (void *)&omen_v1_legacy_board_params,
> +=09=09.driver_data =3D (void *)&omen_v1_legacy_keepalive_board_params,
>  =09},
>  =09{},
>  };
> @@ -581,8 +594,8 @@ static const struct key_entry hp_wmi_keymap[] =3D {
>  };
> =20
>  /*
> - * Mutex for the active_platform_profile variable,
> - * see omen_powersource_event.
> + * Mutex protecting the active_platform_profile variable and serializing
> + * platform profile updates, see omen_powersource_event.
>   */
>  static DEFINE_MUTEX(active_platform_profile_lock);
> =20
> @@ -594,6 +607,53 @@ static struct notifier_block platform_power_source_n=
b;
>  static enum platform_profile_option active_platform_profile;
>  static bool zero_insize_support;
> =20
> +/*
> + * Some boards reset the user-selected thermal profile back to balanced =
when
> + * the EC profile timer expires.  Re-apply the active profile periodical=
ly to
> + * keep it alive.  The timer on the known affected boards expires after =
90 to
> + * 120 seconds.
> + */
> +#define PROFILE_KEEP_ALIVE_DELAY_SECS=0960
> +
> +static struct delayed_work profile_keep_alive_dwork;
> +static int (*hp_wmi_profile_set_ec)(enum platform_profile_option profile=
);

These should come from somewhere else than from the global level.

If this driver would be properly architected, which it isn't today (not=20
related to your patch and how things are is not your fault), the set (and=
=20
get) handler would be in one of the existing structs (likely in=20
thermal_profile_params or in an ops struct inside it). If there's 1:1=20
mapping between structs and the code, it would be easy to add get/set=20
into structs.

The you could get it from active_board_params.

I don't really like active_board_params begin global either and we should=
=20
be moving towards placing all things on a priv struct (it might be still=20
acceptable to have a global pointer to that priv struct but best would be=
=20
if it would be just drvdata everywhere; I've not check the viability of=20
using drvdata).

So optimally, we'd have a priv struct held in drvdata, that holds=20
active_board_params and the work struct. But if it looks too complicated,=
=20
we can try to settle into something less ambituous.

> +static void hp_wmi_profile_keepalive_update(void)
> +{
> +=09if (!hp_wmi_profile_keepalive_supported())
> +=09=09return;
> +
> +=09/*
> +=09 * The EC only reverts to balanced, so there is nothing to keep
> +=09 * alive once balanced is the active profile.
> +=09 */
> +=09if (active_platform_profile =3D=3D PLATFORM_PROFILE_BALANCED) {
> +=09=09cancel_delayed_work(&profile_keep_alive_dwork);
> +=09=09return;
> +=09}
> +
> +=09mod_delayed_work(system_dfl_wq, &profile_keep_alive_dwork,
> +=09=09=09 secs_to_jiffies(PROFILE_KEEP_ALIVE_DELAY_SECS));
> +}
> +
> +static void hp_wmi_profile_keep_alive_handler(struct work_struct *work)
> +{
> +=09int err;
> +
> +=09guard(mutex)(&active_platform_profile_lock);
> +
> +=09if (!hp_wmi_profile_set_ec ||
> +=09    active_platform_profile =3D=3D PLATFORM_PROFILE_BALANCED)
> +=09=09return;
> +
> +=09err =3D hp_wmi_profile_set_ec(active_platform_profile);
> +=09if (err < 0)
> +=09=09pr_warn_ratelimited("Failed to refresh platform profile: %d\n",
> +=09=09=09=09    err);
> +
> +=09hp_wmi_profile_keepalive_update();
> +}
> +
>  static struct rfkill *wifi_rfkill;
>  static struct rfkill *bluetooth_rfkill;
>  static struct rfkill *wwan_rfkill;
> @@ -2111,6 +2171,7 @@ static int platform_profile_omen_set(struct device =
*dev,
>  =09=09return err;
> =20
>  =09active_platform_profile =3D profile;
> +=09hp_wmi_profile_keepalive_update();
> =20
>  =09return 0;
>  }
> @@ -2492,6 +2553,7 @@ static int platform_profile_victus_s_set(struct dev=
ice *dev,
>  =09=09return err;
> =20
>  =09active_platform_profile =3D profile;
> +=09hp_wmi_profile_keepalive_update();
> =20
>  =09return 0;
>  }
> @@ -2508,6 +2570,7 @@ static int platform_profile_victus_set(struct devic=
e *dev,
>  =09=09return err;
> =20
>  =09active_platform_profile =3D profile;
> +=09hp_wmi_profile_keepalive_update();
> =20
>  =09return 0;
>  }
> @@ -2703,6 +2766,12 @@ static int thermal_profile_setup(struct platform_d=
evice *device)
>  =09const struct thermal_profile_params *params;
>  =09int err, tp;
> =20
> +=09err =3D devm_delayed_work_autocancel(&device->dev,
> +=09=09=09=09=09   &profile_keep_alive_dwork,
> +=09=09=09=09=09   hp_wmi_profile_keep_alive_handler);
> +=09if (err)
> +=09=09return err;
> +
>  =09if (is_omen_thermal_profile()) {
>  =09=09err =3D platform_profile_omen_get_ec(&active_platform_profile);
>  =09=09if (err < 0)
> @@ -2716,6 +2785,7 @@ static int thermal_profile_setup(struct platform_de=
vice *device)
>  =09=09if (err < 0)
>  =09=09=09return err;
> =20
> +=09=09hp_wmi_profile_set_ec =3D platform_profile_omen_set_ec;
>  =09=09ops =3D &platform_profile_omen_ops;
>  =09} else if (is_victus_thermal_profile()) {
>  =09=09err =3D platform_profile_victus_get_ec(&active_platform_profile);
> @@ -2730,6 +2800,7 @@ static int thermal_profile_setup(struct platform_de=
vice *device)
>  =09=09if (err < 0)
>  =09=09=09return err;
> =20
> +=09=09hp_wmi_profile_set_ec =3D platform_profile_victus_set_ec;
>  =09=09ops =3D &platform_profile_victus_ops;
>  =09} else if (is_victus_s_thermal_profile()) {
>  =09=09params =3D hp_wmi_thermal_profile();
> @@ -2758,6 +2829,7 @@ static int thermal_profile_setup(struct platform_de=
vice *device)
>  =09=09if (err < 0)
>  =09=09=09return err;
> =20
> +=09=09hp_wmi_profile_set_ec =3D platform_profile_victus_s_set_ec;
>  =09=09ops =3D &platform_profile_victus_s_ops;
>  =09} else {
>  =09=09tp =3D thermal_profile_get();
> @@ -2776,6 +2848,8 @@ static int thermal_profile_setup(struct platform_de=
vice *device)
>  =09=09ops =3D &hp_wmi_platform_profile_ops;
>  =09}
> =20
> +=09hp_wmi_profile_keepalive_update();
> +
>  =09platform_profile_device =3D devm_platform_profile_register(&device->d=
ev, "hp-wmi",
>  =09=09=09=09=09=09=09=09 NULL, ops);

sashiko suggests keepalive remains running even if this fails because=20
errors from thermal_profile_setup() are ignored so devm_*() won't cancel=20
it.

>  =09if (IS_ERR(platform_profile_device))
>=20

--=20
 i.

--8323328-1009524609-1797265932=:44090--
