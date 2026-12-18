Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797630744;
	b=ZC6MwpYmogU0bulPY6Vdt1MozKM13se6vRH23P+VQONgR/9rns+ur0DzG/meEj1rEoDk
	 3TuXoLGv8BhRGN+L9CNBCOqLk5oylToQK/NGBByXz8xi094XOThZBGdyg/cPGCyjNaf9U
	 s3bsyU4rgp52yXiukwkUxrondsw7vsvE7jxSSql0StnTsFDyaM6UNFtIdwfh+2Tu+bQ0D
	 cBh3wiFIgzOiT1HobO0ynvF6AFvJBfn/c1FBRanVCU8xkadjh8755p2ARyR8wnEFomCtN
	 4YNbE3URc8aHq2WjWSwasEr41x2vIsr5lYicHIP9koc7mpoCIU7+KcrmtWpoJPoZLVA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797630744;
	h=DMARC-Filter:DKIM-Signature:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-ZohoMailClient;
	bh=G7ZWzg62h9p23tRdLpW71qlRcu2Ft/M4RUgJtyKL+NQ=;
	b=PWKPZaBS1B9KgCAhSZJAPUxvwJA9b3ZdcyzMqZh6cx6puLiih3NeIkeyzP46MfJj48Yu
	 ndBqlvkEoQMGQQk/MxTJxUGmN7MlsXvWuJnRXuVi60iNb1rRnZrpaF8YKyF9I7Nz7D6Bm
	 NOX5uDag3S2r2bmNLDnIQGarB65K0Ux3LW8akrupjwZ4yluLlc+MhqAK/gxS6DimAr07U
	 F+MdlOPbE44Fn1P2aTwBZHG49LS73THdrag+j4QMJoTbY3w8rYbI+fqxmz6ErH7E4sifo
	 9ovejao2horyZj1lsaTj83i8wlog4+/3PQ80+Btt1Nr/Lrawx/6yDOgC3kK1qELeyIg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=MGBhNdDQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.14
Received: from sender5-op-o14.zoho.com (sender5-op-o14.zoho.com [165.173.182.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88F00606A32D;
	Fri, 18 Dec 2026 21:52:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88F00606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=MGBhNdDQ
ARC-Seal: i=1; a=rsa-sha256; t=1797630675; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=jjXKoStZxY0ifm38kDR2D7rfTWXVIc/2DDja2OzdlVkEustPzCblhx4M7DyoKFZZxbnqgwYJXJRmzwKh164ZQp3hvcJ1pm+3iL74Ly+inkVj5TsdVW5zvNjqpEz1Z855WY5gRUW+8hTOPl1b6cj+Z040DYcou2Kbs9HDXkHefLc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797630675; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=G7ZWzg62h9p23tRdLpW71qlRcu2Ft/M4RUgJtyKL+NQ=; 
	b=i0WXajftOQA4hm5SVYhc2Fzrmpu2Pg56raTNag3ijpDhzk3usNfQGVh7GUVRikpMgODD/ahDtiQfFwrMsLwgCqOPpiKm1ePBL0QuXJoHrXYaoUOMw8Ew/TChPoBozOzyKD+u5gXbDmHmA2W4QzJF4gz3zrrheWl7qLy4bK2928I=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=MGBhNdDQe1TNdoco/a6FAoQ3mt7OqUNRAQ3RPikgZxDSlUYha4RD/6ETtMwoRtXtzo5N9YZp/BvyJTyeaKOvzOwwVHukXXsrr2qmSZ2Ij8pW84uRogICCL8v1/ohglZySpAnZSipm/UkX8bVebiLQOiAuqIWKdtXTgL27Dh7YJ7bR40yp0mnOzYD7NNjHJ5B3UOMfmNNKJ9U8/LwFVZTTJ5xo95/ss+umzWGhiKtWF/glD8VWicbidelzLY/mb7ZCxBR4FhJCRbGAx4jpBJJHR3x8tI2dcCHfW9w0K7xvFZlI8MZEgCM1WUpA0j9nyI3sQS+Oum1Cg/I7vo7NFt6iw==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=G7ZWzg62h9p23tRdLpW71qlRcu2Ft/M4RUgJtyKL+NQ=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797630673656154.1118022657829;
	Fri, 18 Dec 2026 13:51:13 -0800 (PST)
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2] platform/x86: lenovo-wmi-other: Expose fan full
 speed via pwm1_enable
From: Rong Zhang <i@rong.moe>
To: Vladyslav Karpenko <karpenkovladyslav227@gmail.com>
Cc: Punnay Sharma <punnaysharma805@gmail.com>, 
 Mark Pearson <mpearson-lenovo@squebb.ca>, 
 "Derek J. Clark" <derekjohn.clark@gmail.com>, Rong Zhang <i@rong.moe>, 
 Armin Wolf <W_Armin@gmx.de>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Antheas Kapenekakis <lkml@antheas.dev>, 
 Aditya Dash <mradityadash@gmail.com>, Guenter Roeck <linux@roeck-us.net>, 
 platform-driver-x86@vger.kernel.org, linux-hwmon@vger.kernel.org, 
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261218-feat-lenovo-wmi-other-fullspeed-v2-1-63d0446ed3f1@gmail.com>
References: <20261218-feat-lenovo-wmi-other-fullspeed-v2-1-63d0446ed3f1@gmail.com>
Date: Sat, 19 Dec 2026 05:51:06 +0800
Message-Id: <179763066661.39230.960274121778964892.b4-review@b4>
X-Mailer: b4 0.17-dev-106ec
X-ZohoMailClient: External

Hi Vladyslav,

Thanks for working on this.

> The Lenovo LOQ 16IRH8 (82XW, BIOS LZCN45WW) has no LENOVO_FAN_TEST_DATA
> and its per-fan RPM setters are no-ops, so its fans are exposed
> read-only. Its LENOVO_CAPABILITY_DATA_00 still advertises the global Fan
> Full Speed switch, which toggles all fans between automatic control and
> full speed.
> 
> When no fan channel is tunable and the switch is advertised with GET and
> SET support and an initial read succeeds, expose pwm1_enable without
> pwm1. Accept 0 (full speed) and 2 (auto) and return -EINVAL otherwise.
> Per-channel control already owns pwmX_enable with 0 simulated through
> the RPM setter, so prefer per-channel control whenever it is exposed.
> 
> SetFeatureValue() gives no reliable confirmation that a write took
> effect (the no-op RPM setters on this laptop return 0), so read the
> switch back after each write and return -EIO on a mismatch.
> 
> On the tested laptop, the EC retains the switch across platform profile
> changes but acts on it only on AC power in the custom profile, where
> both fans ramp to 5200 RPM. In other profiles or on battery, pwm1_enable
> still reads 0 while the switch is set, even though the fans follow the
> automatic curve. Do not gate writes on the GameZone thermal mode: the
> HWMON interface does not depend on lenovo-wmi-gamezone, and GameZone
> still reports custom on battery.
> 
> Signed-off-by: Vladyslav Karpenko <karpenkovladyslav227@gmail.com>
> ---
> Rebased on v2 of Rong Zhang's "Improve fan reporting and add simulated
> PWM control" series [1] for Punnay Sharma to carry in the Fan Method
> series.
> 
> AI coding assistants (Gemini, Claude, and Codex) helped with code
> drafting, review, and changelog editing; all changes were verified and
> hardware-tested on the target laptop by the author.
> 
> [1] https://lore.kernel.org/platform-driver-x86/20261218-lwmi-fan-pwm-v2-0-f2546bdfa010@rong.moe/
> 
> Changes in v2:
> - Rebase on v2 of Rong Zhang's fan reporting / simulated PWM series and
>   drop the documentation hunk picked up there.
> - Merge fullspeed_supported and fullspeed_exposed into a single
>   expose_fullspeed flag.
> - Move Full Speed handling into the hwmon_pwm switch blocks and call
>   lwmi_om_fan_fullspeed_set() directly in lwmi_om_hwmon_write().
> - Document the valid == 0 guard with an inline comment.
> - Replace the specific laptop model in lenovo-wmi-other.rst with
>   "on some devices".
> - Link to v1: https://patch.msgid.link/20261216-feat-lenovo-wmi-other-fullspeed-v1-1-2eaf4edbcd16@gmail.com
> ---
>  Documentation/wmi/devices/lenovo-wmi-other.rst |   8 ++
>  drivers/platform/x86/lenovo/wmi-other.c        | 127 +++++++++++++++++++++++++
>  2 files changed, 135 insertions(+)
>
> diff --git a/Documentation/wmi/devices/lenovo-wmi-other.rst b/Documentation/wmi/devices/lenovo-wmi-other.rst
> index 78475ce49234..a2616dbcaad9 100644
> --- a/Documentation/wmi/devices/lenovo-wmi-other.rst
> +++ b/Documentation/wmi/devices/lenovo-wmi-other.rst
> @@ -70,6 +70,14 @@ Writing 0 (no fan speed control) to pwmX_enable sets the fan to the maximum
>  mapped RPM, but reading back in this case will return 1 (manual) because the
>  full speed behavior is simulated using manual control.
>  
> +If no fan channel is tunable and the firmware advertises a readable and
> +writable global Fan Full Speed switch that can be read at registration,
> +pwm1_enable is exposed without pwm1 and controls all fans at once. Writing 0
> +requests full speed and writing 2 restores automatic control; other values
> +return -EINVAL. Reading returns the switch state (0 or 2), which may differ
> +from actual fan behavior: on some devices the EC retains the switch across
> +platform profile changes and honors it only on AC power in the custom profile.
> +
>  LENOVO_CAPABILITY_DATA_01
>  -------------------------
>  
> diff --git a/drivers/platform/x86/lenovo/wmi-other.c b/drivers/platform/x86/lenovo/wmi-other.c
> index c25cd969a82a..4b55e8580448 100644
> --- a/drivers/platform/x86/lenovo/wmi-other.c
> +++ b/drivers/platform/x86/lenovo/wmi-other.c
> @@ -86,6 +86,7 @@ enum lwmi_feature_id_psu {
>  	LWMI_FEATURE_ID_PSU_CHARGE_BEHAVIOUR =	0x02,
>  };
>  
> +#define LWMI_FEATURE_ID_FAN_FULLSPEED 0x02
>  #define LWMI_FEATURE_ID_FAN_RPM 0x03
>  
>  #define LWMI_TYPE_ID_CROSSLOAD	0x01
> @@ -114,6 +115,10 @@ enum lwmi_feature_id_psu {
>  #define LWMI_CHARGE_TYPE_STANDARD	0x00
>  #define LWMI_CHARGE_TYPE_LONGLIFE	0x01
>  
> +#define LWMI_ATTR_ID_FAN_FULLSPEED                                      \
> +	lwmi_attr_id(LWMI_DEVICE_ID_FAN, LWMI_FEATURE_ID_FAN_FULLSPEED, \
> +		     LWMI_GZ_THERMAL_MODE_NONE, LWMI_TYPE_ID_NONE)
> +
>  #define LWMI_ATTR_ID_FAN_RPM(x)                                   \
>  	lwmi_attr_id(LWMI_DEVICE_ID_FAN, LWMI_FEATURE_ID_FAN_RPM, \
>  		     LWMI_GZ_THERMAL_MODE_NONE, LWMI_FAN_ID(x))
> @@ -215,6 +220,7 @@ struct lwmi_om_priv {
>  		bool capdata00_collected : 1;
>  		bool capdata_fan_collected : 1;
>  		bool has_fan_test_data : 1;
> +		bool expose_fullspeed : 1;
>  	} fan_flags;
>  
>  	enum power_supply_charge_behaviour charge_behaviour;
> @@ -245,6 +251,10 @@ struct lwmi_om_priv {
>   * 4. expose_all_fans skips the probe and keeps channels without a usable constraint;
>   *    relax_fan_constraint makes fanX_target tunable, but only for channels kept by
>   *    expose_all_fans.
> + * 5. When no fan channel is tunable and capdata00 advertises LWMI_ATTR_ID_FAN_FULLSPEED,
> + *    a single pwm1_enable (0=full speed, 2=auto) is exposed as a device-wide fallback.
> + *    Per-channel tuning (including via expose_all_fans + relax_fan_constraint) takes
> + *    precedence.
>   */
>  static bool expose_all_fans;
>  module_param(expose_all_fans, bool, 0444);
> @@ -314,6 +324,64 @@ static int lwmi_om_fan_get_set(struct lwmi_om_priv *priv, int channel, u32 *val,
>  	return (retval == 0 || retval == 1) ? 0 : -EIO;
>  }
>  
> +/**
> + * lwmi_om_fan_fullspeed_get() - Get global fan Full Speed switch state
> + * @priv: Driver private data structure
> + * @enable: Output pointer for the current switch state
> + *
> + * Return: 0 on success, or an error code.
> + */
> +static int lwmi_om_fan_fullspeed_get(struct lwmi_om_priv *priv, bool *enable)
> +{
> +	struct wmi_method_args_32 args = {
> +		.arg0 = LWMI_ATTR_ID_FAN_FULLSPEED,
> +	};
> +	u32 retval;
> +	int err;
> +
> +	err = lwmi_dev_evaluate_int(priv->wdev, 0x0, LWMI_FEATURE_VALUE_GET,
> +				    (unsigned char *)&args, sizeof(args), &retval);
> +	if (err)
> +		return err;
> +
> +	if (retval > 1)
> +		return -EIO;
> +
> +	*enable = retval;
> +	return 0;
> +}
> +
> +/**
> + * lwmi_om_fan_fullspeed_set() - Set global fan Full Speed switch state
> + * @priv: Driver private data structure
> + * @enable: True to enable Full Speed, false to restore automatic control
> + *
> + * Updates the firmware's global fan Full Speed switch and reads it back to
> + * verify that the firmware latched the switch.
> + *
> + * Return: 0 on success, or an error code.
> + */
> +static int lwmi_om_fan_fullspeed_set(struct lwmi_om_priv *priv, bool enable)
> +{
> +	struct wmi_method_args_32 args = {
> +		.arg0 = LWMI_ATTR_ID_FAN_FULLSPEED,
> +		.arg1 = enable,
> +	};
> +	bool readback;
> +	int err;
> +
> +	err = lwmi_dev_evaluate_int(priv->wdev, 0x0, LWMI_FEATURE_VALUE_SET,
> +				    (unsigned char *)&args, sizeof(args), NULL);
> +	if (err)
> +		return err;
> +
> +	err = lwmi_om_fan_fullspeed_get(priv, &readback);
> +	if (err)
> +		return err;
> +
> +	return readback == enable ? 0 : -EIO;
> +}
> +
>  /**
>   * lwmi_om_hwmon_is_visible() - Determine visibility of HWMON attributes
>   * @drvdata: Driver private data
> @@ -335,7 +403,14 @@ static umode_t lwmi_om_hwmon_is_visible(const void *drvdata, enum hwmon_sensor_t
>  	if (type == hwmon_pwm) {
>  		switch (attr) {
>  		case hwmon_pwm_input:
> +			if (priv->fan_flags.expose_fullspeed)
> +				return 0;
> +
> +			fallthrough;
>  		case hwmon_pwm_enable:
> +			if (priv->fan_flags.expose_fullspeed)
> +				return channel == 0 ? 0644 : 0;
> +
>  			type = hwmon_fan;
>  			attr = hwmon_fan_target;
>  			break;
> @@ -467,6 +542,18 @@ static int lwmi_om_hwmon_read(struct device *dev, enum hwmon_sensor_types type,
>  						       clamp_val(retval, min_rpm, max_rpm));
>  			return 0;
>  		case hwmon_pwm_enable:
> +			if (priv->fan_flags.expose_fullspeed) {
> +				bool fullspeed;
> +
> +				err = lwmi_om_fan_fullspeed_get(priv, &fullspeed);
> +				if (err)
> +					return err;
> +
> +				*val = fullspeed ? LWMI_FAN_PWM_ENABLE_FULL
> +						 : LWMI_FAN_PWM_ENABLE_AUTO;
> +				return 0;
> +			}
> +
>  			*val = priv->fan_info[channel].last_target == LWMI_FAN_RPM_AUTO
>  				? LWMI_FAN_PWM_ENABLE_AUTO : LWMI_FAN_PWM_ENABLE_MANUAL;
>  			return 0;
> @@ -508,6 +595,17 @@ static int lwmi_om_hwmon_write(struct device *dev, enum hwmon_sensor_types type,
>  						      val);
>  			break;
>  		case hwmon_pwm_enable:
> +			if (priv->fan_flags.expose_fullspeed) {
> +				switch (val) {
> +				case LWMI_FAN_PWM_ENABLE_FULL:
> +					return lwmi_om_fan_fullspeed_set(priv, true);
> +				case LWMI_FAN_PWM_ENABLE_AUTO:
> +					return lwmi_om_fan_fullspeed_set(priv, false);
> +				default:
> +					return -EINVAL;
> +				}
> +			}
> +
>  			switch (val) {
>  			case LWMI_FAN_PWM_ENABLE_FULL:
>  				val = max_rpm;
> @@ -632,6 +730,7 @@ static bool lwmi_om_fan_probe_ro(struct lwmi_om_priv *priv, int channel)
>   */
>  static void lwmi_om_hwmon_add(struct lwmi_om_priv *priv)
>  {
> +	bool has_tunable = false;
>  	int i, valid;
>  
>  	if (WARN_ON(priv->hwmon_dev))
> @@ -658,11 +757,15 @@ static void lwmi_om_hwmon_add(struct lwmi_om_priv *priv)
>  			continue;
>  
>  		if (priv->fan_info[i].min_rpm >= 0 && priv->fan_info[i].max_rpm >= 0) {
> +			if (priv->fan_info[i].supported & LWMI_SUPP_SET)
> +				has_tunable = true;
>  			valid++;
>  			continue;
>  		}
>  
>  		if (expose_all_fans) {
> +			if (relax_fan_constraint && (priv->fan_info[i].supported & LWMI_SUPP_SET))
> +				has_tunable = true;
>  			warn_disabled = (!relax_fan_constraint &&
>  					 (priv->fan_info[i].supported & LWMI_SUPP_SET));
>  		} else if (!priv->fan_flags.has_fan_test_data && lwmi_om_fan_probe_ro(priv, i)) {
> @@ -684,12 +787,29 @@ static void lwmi_om_hwmon_add(struct lwmi_om_priv *priv)
>  		}
>  	}
>  
> +	/* Do not expose global Full Speed when fan reporting is unavailable. */
>  	if (valid == 0) {
>  		dev_warn(&priv->wdev->dev,
>  			 "fan reporting/tuning is unsupported on this device\n");
>  		return;
>  	}
>  
> +	if (priv->fan_flags.expose_fullspeed) {
> +		if (has_tunable) {
> +			priv->fan_flags.expose_fullspeed = false;
> +		} else {
> +			bool fullspeed;
> +			int err;

Let's declare `err' in the function scope in case we need it in the
future.

> +
> +			err = lwmi_om_fan_fullspeed_get(priv, &fullspeed);
> +			if (err) {
> +				dev_dbg(&priv->wdev->dev,
> +					"failed to probe fan full speed: %d\n", err);
> +				priv->fan_flags.expose_fullspeed = false;
> +			}
> +		}
> +	}


	if (has_tunable) {
		priv->fan_flags.expose_fullspeed = false;
	} else if (priv->fan_flags.expose_fullspeed) {
		...
	}

-- 
Thanks,
Rong

