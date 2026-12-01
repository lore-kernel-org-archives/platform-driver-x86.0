Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796126369;
	b=gLQ8/S0V4j+0yLXaFQnxmvg29ccJRQ7a2K+g7JgfSW0VPRngQmKQeBJr/f7UIbq+TEVt
	 gg45zj4C4g1kl3hMnRHAtK1HFLQrt/PNNbXvCVKmVRLgWi6rOxoXdZt90FJJTM59iH5Bz
	 rT9DT6Y90+cJhls6irpoK7IJK1YCevTDPlxXUOhJ4C6a0AmOcB7zP+LcO9snVwQ5RXdky
	 B2Gs5wPWXzravUdpOBp7K7uhXktkOabMVL69VJXZ1oYHcMKl0JTnqGy6xsGlGjA0Sfa8u
	 0L/12fJCCRGKukZVjulabB6sNJOMZveBeiZnxnoIpBReo9CS5gRXUzIr5bJ63uvk0VQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796126369;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:To:cc:
	 Subject:In-Reply-To:Message-ID:References:MIME-Version:Content-Type;
	bh=AoAYlI8eqKAZOcq1M4V4HTLHZMMvlCXsbj8I9on47KQ=;
	b=DtssDO2ktQwYzqBkxgqIGC2SHPDnr2DmnGJfpQdnOVHNGvCf0M6fjxTqt7IAeS7Gttgw
	 EoXuC1pV3qVJSuSheFRsuDuDd4zOcXZcUseHHgHJIuV/Wb3QvYxFBL9IefkEn94zNhJdo
	 2l4uZGtsKl4pxy9JiMwcfpWgVQGJR4j2Jr2fPLcXq1NASAoSnRWSPGJ9/JtSy1PPntL5w
	 kYq83ZJlaKS4Jl+6PrRR4SQkSpWb4obgVQ5fKnevxUN7VyKVJT4rPLqqy5kWvkP2EZ0ZF
	 qeRkJjywmpw5UC/KGtDAcyO6VCoCD2KvzStcRzwngTXnKRyiYUzD9ku56gFBoCrcNuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZySd0Hpi;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33645606A31A;
	Tue,  1 Dec 2026 11:59:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33645606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZySd0Hpi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796126369; x=1827662369;
  h=from:date:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=AoAYlI8eqKAZOcq1M4V4HTLHZMMvlCXsbj8I9on47KQ=;
  b=ZySd0HpisMXsilAaUbNxIVjIdnY4lshj0WObEICwbWzIv8UC/GdKhs7T
   qSDEGv4ymodHkEyPPV6N66QCTxihhs5W/51y8E7Ibd9CZ7zmh/z1Apo3b
   W52MEJDtadqGIWf1SB40M3zLXPHEycUpkPkeMcKg87p3eVPrFeb82nM6K
   Vu3usd0cnUTuA5q2y4ydb3OnuTd3ZazazXo6whpPwD03PeQWK6Kpfq0qK
   r5pp5N5iiWdDdAYXZjP9d1aubXkPmj7p8sudWOUTDCs6lT9VWWxbcJZ//
   Ew57MUnHf1K9A+wdecrdINMik6/B8gi3KrriSkXCfcC3Nmif099MUEpz/
   Q==;
X-CSE-ConnectionGUID: yr+bc7StRb6yFezo4mU7dw==
X-CSE-MsgGUID: VNpPU5CXR9iPfMP/nuqGNA==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5016874"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="5016874"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 03:59:29 -0800
X-CSE-ConnectionGUID: uW0kt7Z9R6mw8tQ59bQqmg==
X-CSE-MsgGUID: nIVcOTkqRMKzHTPcixdksg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="13200672"
Received: from pgcooper-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.21])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 03:59:25 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Date: Tue, 1 Dec 2026 13:59:22 +0200 (EET)
To: =?ISO-8859-2?Q?Filip_Go=B3a=B6?= <filip.golas@3mdeb.com>
cc: =?ISO-8859-2?Q?Micha=B3_Kope=E6?= <michal.kopec@3mdeb.com>, 
    Hans de Goede <hansg@kernel.org>, platform-driver-x86@vger.kernel.org, 
    linux-hwmon@vger.kernel.org, LKML <linux-kernel@vger.kernel.org>, 
    Guenter Roeck <linux@roeck-us.net>
Subject: Re: [PATCH v4 2/3] platform/x86: dasharo-acpi: Add fan mode and PWM
 write support
In-Reply-To: <20261127084910.3355833-3-filip.golas@3mdeb.com>
Message-ID: <b6ad8bb3-17da-c41c-3a57-f10ce2b9d4a1@linux.intel.com>
References: <20261127084910.3355833-1-filip.golas@3mdeb.com> <20261127084910.3355833-3-filip.golas@3mdeb.com>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="8323328-891785402-1796126362=:1168"

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--8323328-891785402-1796126362=:1168
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: QUOTED-PRINTABLE

On Fri, 27 Nov 2026, Filip Go=C5=82a=C5=9B wrote:

> Allow switching fans between automatic control by the EC and manual
> control via pwmN_enable (1=3Dmanual, 2=3Dautomatic), and setting the duty
> cycle via pwmN. The EC refuses duty cycle writes in automatic mode.
>=20
> Fan mode control is only exposed for fans on which the firmware reports
> support for it.
>=20
> Signed-off-by: Filip Go=C5=82a=C5=9B <filip.golas@3mdeb.com>
> ---
> Changes in v2:
> - The capabilities of each feature are packed independently, so channel N
>   of DASHARO_FEATURE_FAN_MODE will not necessarily be the fan of PWM chan=
nel N
>   if the two fans have different capabilities.
>   Use dasharo_fan_channel for looking up the fan mode capabilities by
>   comparing the group and index.
> ---
>  drivers/platform/x86/dasharo-acpi.c | 146 +++++++++++++++++++++++-----
>  1 file changed, 119 insertions(+), 27 deletions(-)
>=20
> diff --git a/drivers/platform/x86/dasharo-acpi.c b/drivers/platform/x86/d=
asharo-acpi.c
> index 13d97eb43511..85f88b11fcf9 100644
> --- a/drivers/platform/x86/dasharo-acpi.c
> +++ b/drivers/platform/x86/dasharo-acpi.c
> @@ -15,6 +15,8 @@ enum dasharo_feature {
>  =09DASHARO_FEATURE_TEMPERATURE =3D 0,
>  =09DASHARO_FEATURE_FAN_PWM,
>  =09DASHARO_FEATURE_FAN_TACH,
> +=09DASHARO_FEATURE_FAN_POINTS,
> +=09DASHARO_FEATURE_FAN_MODE,
>  =09DASHARO_FEATURE_MAX
>  };
> =20
> @@ -54,6 +56,16 @@ static const char * const dasharo_group_names[DASHARO_=
FEATURE_MAX][MAX_GROUPS_PE
>  =09=09[DASHARO_FAN_GPU] =3D "GPU",
>  =09=09[DASHARO_FAN_CHASSIS] =3D "Chassis",
>  =09},
> +=09[DASHARO_FEATURE_FAN_MODE] =3D {
> +=09=09[DASHARO_FAN_CPU] =3D "CPU",
> +=09=09[DASHARO_FAN_GPU] =3D "GPU",
> +=09=09[DASHARO_FAN_CHASSIS] =3D "Chassis",
> +=09},
> +=09[DASHARO_FEATURE_FAN_POINTS] =3D {
> +=09=09[DASHARO_FAN_CPU] =3D "CPU",
> +=09=09[DASHARO_FAN_GPU] =3D "GPU",
> +=09=09[DASHARO_FAN_CHASSIS] =3D "Chassis",
> +=09},
>  };
> =20
>  struct dasharo_capability {
> @@ -143,10 +155,45 @@ static int dasharo_read_channel(struct dasharo_data=
 *data, const char *method,
>  =09return ret;
>  }
> =20
> +static int dasharo_write_channel(struct dasharo_data *data, const char *=
method,
> +=09=09=09=09 enum dasharo_feature feat, int channel, long value)
> +{
> +=09u64 arg =3D value;
> +=09u64 ret;
> +=09int err;
> +
> +=09err =3D dasharo_call(data, method, feat, channel, &arg, 1, &ret);
> +=09if (err)
> +=09=09return err;
> +
> +=09/* Non-zero status from the method means the EC refused the write */
> +=09return ret ? -EPERM : 0;
> +}
> +
> +static int dasharo_fan_channel(const struct dasharo_data *data, enum das=
haro_feature feat,
> +=09=09=09       int pwm_channel)
> +{
> +=09const struct dasharo_capability *fan;
> +=09int i;
> +
> +=09if (pwm_channel >=3D data->caps_found[DASHARO_FEATURE_FAN_PWM])
> +=09=09return -EINVAL;
> +
> +=09fan =3D &data->capabilities[DASHARO_FEATURE_FAN_PWM][pwm_channel];
> +=09for (i =3D 0; i < data->caps_found[feat]; i++) {
> +=09=09if (data->capabilities[feat][i].group =3D=3D fan->group &&
> +=09=09    data->capabilities[feat][i].index =3D=3D fan->index)
> +=09=09=09return i;
> +=09}
> +
> +=09return -ENODEV;
> +}
> +
>  static int dasharo_hwmon_read(struct device *dev, enum hwmon_sensor_type=
s type,
>  =09=09=09      u32 attr, int channel, long *val)
>  {
>  =09struct dasharo_data *data =3D dev_get_drvdata(dev);
> +=09int mode_ch;
>  =09long value;
>  =09int ret;
> =20
> @@ -162,6 +209,17 @@ static int dasharo_hwmon_read(struct device *dev, en=
um hwmon_sensor_types type,
>  =09=09=09*val =3D value;
>  =09=09break;
>  =09case hwmon_pwm:
> +=09=09if (attr =3D=3D hwmon_pwm_enable) {
> +=09=09=09/* hwmon: 1 =3D manual, 2 =3D automatic */

Remove.

> +=09=09=09mode_ch =3D dasharo_fan_channel(data, DASHARO_FEATURE_FAN_MODE,=
 channel);
> +=09=09=09if (mode_ch < 0)
> +=09=09=09=09return mode_ch;
> +=09=09=09ret =3D dasharo_read_channel(data, "GFMD", DASHARO_FEATURE_FAN_=
MODE,
> +=09=09=09=09=09=09   mode_ch, &value);
> +=09=09=09if (!ret)
> +=09=09=09=09*val =3D value ? 1 : 2;
> +=09=09=09break;
> +=09=09}
>  =09=09ret =3D dasharo_read_channel(data, "GFDC", DASHARO_FEATURE_FAN_PWM=
, channel, &value);
>  =09=09if (!ret)
>  =09=09=09*val =3D value;
> @@ -174,6 +232,35 @@ static int dasharo_hwmon_read(struct device *dev, en=
um hwmon_sensor_types type,
>  =09return ret;
>  }
> =20
> +static int dasharo_hwmon_write(struct device *dev, enum hwmon_sensor_typ=
es type,
> +=09=09=09       u32 attr, int channel, long val)
> +{
> +=09struct dasharo_data *data =3D dev_get_drvdata(dev);
> +=09int mode_ch;
> +
> +=09if (type !=3D hwmon_pwm)
> +=09=09return -EINVAL;
> +
> +=09switch (attr) {
> +=09case hwmon_pwm_enable:
> +=09=09if (val !=3D 1 && val !=3D 2)
> +=09=09=09return -EINVAL;
> +=09=09mode_ch =3D dasharo_fan_channel(data, DASHARO_FEATURE_FAN_MODE, ch=
annel);
> +=09=09if (mode_ch < 0)
> +=09=09=09return mode_ch;
> +=09=09return dasharo_write_channel(data, "SFMD", DASHARO_FEATURE_FAN_MOD=
E,
> +=09=09=09=09=09     mode_ch, val =3D=3D 1);
> +=09case hwmon_pwm_input:
> +=09=09if (val < 0 || val > 255)
> +=09=09=09return -EINVAL;
> +=09=09/* Refused by the EC unless in manual mode */
> +=09=09return dasharo_write_channel(data, "SFDC", DASHARO_FEATURE_FAN_PWM=
,
> +=09=09=09=09=09     channel, val);
> +=09default:
> +=09=09return -EOPNOTSUPP;
> +=09}
> +}
> +
>  static int dasharo_hwmon_read_string(struct device *dev, enum hwmon_sens=
or_types type,
>  =09=09=09=09     u32 attr, int channel, const char **str)
>  {
> @@ -203,6 +290,7 @@ static umode_t dasharo_hwmon_is_visible(const void *d=
rvdata, enum hwmon_sensor_t
>  =09=09=09=09=09u32 attr, int channel)
>  {
>  =09const struct dasharo_data *data =3D drvdata;
> +=09bool has_mode;
> =20
>  =09switch (type) {
>  =09case hwmon_temp:
> @@ -210,9 +298,12 @@ static umode_t dasharo_hwmon_is_visible(const void *=
drvdata, enum hwmon_sensor_t
>  =09=09=09return 0444;
>  =09=09break;
>  =09case hwmon_pwm:
> -=09=09if (channel < data->caps_found[DASHARO_FEATURE_FAN_PWM])
> -=09=09=09return 0444;
> -=09=09break;
> +=09=09if (channel >=3D data->caps_found[DASHARO_FEATURE_FAN_PWM])
> +=09=09=09break;
> +=09=09has_mode =3D dasharo_fan_channel(data, DASHARO_FEATURE_FAN_MODE, c=
hannel) >=3D 0;
> +=09=09if (attr =3D=3D hwmon_pwm_enable)
> +=09=09=09return has_mode ? 0644 : 0;
> +=09=09return has_mode ? 0644 : 0444;
>  =09case hwmon_fan:
>  =09=09if (channel < data->caps_found[DASHARO_FEATURE_FAN_TACH])
>  =09=09=09return 0444;
> @@ -228,6 +319,7 @@ static const struct hwmon_ops dasharo_hwmon_ops =3D {
>  =09.is_visible =3D dasharo_hwmon_is_visible,
>  =09.read_string =3D dasharo_hwmon_read_string,
>  =09.read =3D dasharo_hwmon_read,
> +=09.write =3D dasharo_hwmon_write,
>  };
> =20
>  // Max 24 capabilities per feature
> @@ -283,30 +375,30 @@ static const struct hwmon_channel_info * const dash=
aro_hwmon_info[] =3D {
>  =09=09HWMON_T_INPUT | HWMON_T_LABEL,
>  =09=09HWMON_T_INPUT | HWMON_T_LABEL),
>  =09HWMON_CHANNEL_INFO(pwm,
> -=09=09HWMON_PWM_INPUT,
> -=09=09HWMON_PWM_INPUT,
> -=09=09HWMON_PWM_INPUT,
> -=09=09HWMON_PWM_INPUT,
> -=09=09HWMON_PWM_INPUT,
> -=09=09HWMON_PWM_INPUT,
> -=09=09HWMON_PWM_INPUT,
> -=09=09HWMON_PWM_INPUT,
> -=09=09HWMON_PWM_INPUT,
> -=09=09HWMON_PWM_INPUT,
> -=09=09HWMON_PWM_INPUT,
> -=09=09HWMON_PWM_INPUT,
> -=09=09HWMON_PWM_INPUT,
> -=09=09HWMON_PWM_INPUT,
> -=09=09HWMON_PWM_INPUT,
> -=09=09HWMON_PWM_INPUT,
> -=09=09HWMON_PWM_INPUT,
> -=09=09HWMON_PWM_INPUT,
> -=09=09HWMON_PWM_INPUT,
> -=09=09HWMON_PWM_INPUT,
> -=09=09HWMON_PWM_INPUT,
> -=09=09HWMON_PWM_INPUT,
> -=09=09HWMON_PWM_INPUT,
> -=09=09HWMON_PWM_INPUT),
> +=09=09HWMON_PWM_INPUT | HWMON_PWM_ENABLE,
> +=09=09HWMON_PWM_INPUT | HWMON_PWM_ENABLE,
> +=09=09HWMON_PWM_INPUT | HWMON_PWM_ENABLE,
> +=09=09HWMON_PWM_INPUT | HWMON_PWM_ENABLE,
> +=09=09HWMON_PWM_INPUT | HWMON_PWM_ENABLE,
> +=09=09HWMON_PWM_INPUT | HWMON_PWM_ENABLE,
> +=09=09HWMON_PWM_INPUT | HWMON_PWM_ENABLE,
> +=09=09HWMON_PWM_INPUT | HWMON_PWM_ENABLE,
> +=09=09HWMON_PWM_INPUT | HWMON_PWM_ENABLE,
> +=09=09HWMON_PWM_INPUT | HWMON_PWM_ENABLE,
> +=09=09HWMON_PWM_INPUT | HWMON_PWM_ENABLE,
> +=09=09HWMON_PWM_INPUT | HWMON_PWM_ENABLE,
> +=09=09HWMON_PWM_INPUT | HWMON_PWM_ENABLE,
> +=09=09HWMON_PWM_INPUT | HWMON_PWM_ENABLE,
> +=09=09HWMON_PWM_INPUT | HWMON_PWM_ENABLE,
> +=09=09HWMON_PWM_INPUT | HWMON_PWM_ENABLE,
> +=09=09HWMON_PWM_INPUT | HWMON_PWM_ENABLE,
> +=09=09HWMON_PWM_INPUT | HWMON_PWM_ENABLE,
> +=09=09HWMON_PWM_INPUT | HWMON_PWM_ENABLE,
> +=09=09HWMON_PWM_INPUT | HWMON_PWM_ENABLE,
> +=09=09HWMON_PWM_INPUT | HWMON_PWM_ENABLE,
> +=09=09HWMON_PWM_INPUT | HWMON_PWM_ENABLE,
> +=09=09HWMON_PWM_INPUT | HWMON_PWM_ENABLE,
> +=09=09HWMON_PWM_INPUT | HWMON_PWM_ENABLE),
>  =09NULL
>  };
> =20
>=20

--=20
 i.

--8323328-891785402-1796126362=:1168--
