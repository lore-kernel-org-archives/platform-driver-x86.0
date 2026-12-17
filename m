Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797527708;
	b=09ycGTV3X5VRga4keuvQtuCw1Mq/cQZGGY0aR2KYromaujLY0QdSSTQpcjyCtQmyNNWU
	 3eEE9qpObANQPTdTbv1UGwoQNV6WCOkQGCvSZtljV7oIwMgUkfqkLmcAS9SHIgdOBGU6k
	 Qihxs5HPASt7CS18/hA8y8Q2R/wFYz+5IzZ77PgUv10ZoZ4pt1deSfFBWUVcY7lsClw0/
	 7QWNjbMT65ViJt/Qf58JDpnibIxUF05k1fEil395D1AoqICeyGweaFwuWXcGwFojqsSXu
	 emFSxXh/CKoZ5WKDy4ghXreHTjEkM3WGuPlPXLGOWU5NVrCDzB9v/x7pQtEky5T02qA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527708;
	h=DMARC-Filter:DKIM-Signature:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-ZohoMailClient;
	bh=utLFDjRJ9z68Pl+8rVBPencttCJxdr/Y+B5046qJDvo=;
	b=fjaGjz0smR3CFgiEPFatzZK0XxJJxQQywQF+JoN6qZSTt4XA0n3htmpBXHjA7lpaF6Ac
	 3ibcHfQND0OyRBt2p5/jchH0/JG3NYVEfexKCHE/ABsMx/2R7BILCY8kjTMVKOtAhzgsg
	 +y1Dz0IZvXsQPbdS1oyxG3PHPbfIpJik0ZyzTcy9tYj+1gKHPhAMmZowMhAR6Ze/x9yat
	 IqkdjDsQK307VtvVmTixM5S1fMKLzFu2mBiRGhf3mEMJHgfgtAB2OUAiXHHUkNeKI/AO+
	 BEV+pnbPvPv6wxyFzWm/0GK5C8/5oruGCAz094JxJBEbvYrLWup68SN4kJjUXjqqZ+w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=rKDrgDJh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.14
Received: from sender5-op-o14.zoho.com (sender5-op-o14.zoho.com [165.173.182.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBBE3606A687;
	Thu, 17 Dec 2026 17:15:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBBE3606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=rKDrgDJh
ARC-Seal: i=1; a=rsa-sha256; t=1797527637; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=n0h4ellxlPYYN1uuFsdgMRtw1Ukk1dMiKopu7mcMs7yrZB2Elk0uwM0/9/JZNh7Bnbx/DxzdF8uJ4PAssKnAIAW4e/ySyOFfNF583LgRvih+hfL0cwaNDHH9E+fOMaGrWbS/JQLF1RvZt3DXJC1BJsnxbivF6Xuf9SUOzs8++HQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797527637; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=utLFDjRJ9z68Pl+8rVBPencttCJxdr/Y+B5046qJDvo=; 
	b=OYts8yQP1dFKf9LvpARhFeK69DSx0KIIEdIX7W9TkaTi5Wh0o5NBp7LY/6j0trYRsEzvHWlZhxu1cPn7hWNF0uKVQgkO7dBnaylEODiLdG1b434F/S6GWo1iMFl5ZQqyVkg3M1Ab8H2o1r8YmAtMI4jPLgrmUMn27vO0HOrFCCU=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=rKDrgDJh1Yvyeqe7s6Z/0T5fDNMSyc8QlToX0ejTmTlLGp2dVLKL6OtR1KdZr9P2Bw79+AuuUkhJfCPaUZMt3+5LlSQ0mIDghCXAqJh+9lPbmESqL3OLutq9fAzlzwguC+m6WnDTN87mDc730Qu0t8e8jKIiyvzjSX/Sad/uIDtTlvostVBgneV8qyxCHjBJ/4pPko3yh7U+iOgH/Sdh7+Mo4FOvgehvn8fn0An8wPZbVtqEswlyI3Xphnlt5EuRsJLvd3JXPoiwfkQlcnAAHK1Tpz3qeW6r/8/Sm1hcQ8GfJkQjIkPG+KZ7MjY3odbtqgKKisymoyJE6pz3vwqBIw==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=utLFDjRJ9z68Pl+8rVBPencttCJxdr/Y+B5046qJDvo=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797527635269472.01220474566276;
	Thu, 17 Dec 2026 09:13:55 -0800 (PST)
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
Subject: Re: [PATCH] platform/x86: lenovo-wmi-other: Expose fan full speed
 via pwm1_enable
From: Rong Zhang <i@rong.moe>
To: Vladyslav Karpenko <karpenkovladyslav227@gmail.com>
Cc: Mark Pearson <mpearson-lenovo@squebb.ca>, 
 "Derek J. Clark" <derekjohn.clark@gmail.com>, Rong Zhang <i@rong.moe>, 
 Armin Wolf <W_Armin@gmx.de>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Antheas Kapenekakis <lkml@antheas.dev>, 
 Aditya Dash <mradityadash@gmail.com>, 
 Punnay Sharma <punnaysharma805@gmail.com>, 
 Guenter Roeck <linux@roeck-us.net>, platform-driver-x86@vger.kernel.org, 
 linux-hwmon@vger.kernel.org, linux-doc@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261216-feat-lenovo-wmi-other-fullspeed-v1-1-2eaf4edbcd16@gmail.com>
References: <20261216-feat-lenovo-wmi-other-fullspeed-v1-1-2eaf4edbcd16@gmail.com>
Date: Fri, 18 Dec 2026 01:13:43 +0800
Message-Id: <179752762327.969794.12324754289861664185.b4-review@b4>
X-Mailer: b4 0.17-dev-a1972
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
> HWMON code works without lenovo-wmi-gamezone, and GameZone still reports
> custom on battery.
> 
> Signed-off-by: Vladyslav Karpenko <karpenkovladyslav227@gmail.com>
> ---
> Based on Rong Zhang's "Improve fan reporting and add simulated PWM
> control" series [1]. 

The timing is not very good. We are close to the v7.4 final release. I
don't want to introduce more non-trivial changes this late.

Meanwhile, Punnay Sharma is also working on adding support for Fan
Method, i.e., custom fan curves. I'd suggest you coordinate with them
and add Fan Fullspeed + Fan Method support in the same series.

See https://msgid.link/20261214044540.215275-1-punnaysharma805@gmail.com

I will continue reviewing your changes though, see below.

> Unlike the earlier Legion Go RFC [2], this probes
> the switch through LENOVO_CAPABILITY_DATA_00 rather than a DMI table and
> only exposes it when no fan channel has per-channel control.
> 
> Additional checks on AC power: tested all five platform profiles
> (low-power, balanced, performance, max-power, custom); writing 2 clears
> the switch in all of them, the fans still ramp on the automatic curve
> under CPU load in balanced with the switch set, 

> and pwm1_enable works
> with lenovo-wmi-gamezone unloaded.

What if the device boots with balanced mode selected?

> 
> On this model the EC retains the switch in every profile but acts on it
> only in custom on AC, so pwm1_enable can read 0 while the fans follow
> the automatic curve. Is reporting the stored switch state acceptable, or
> should writes be refused outside custom?

I suppose the limitation only exists on some devices, i.e., not all. I
don't want to introduce more DMI quirk tables, so it's acceptable as
long as the behavior is documented.

> 
> AI coding assistants (Gemini, Claude, and Codex) helped with code
> drafting, review, and changelog editing; all changes were verified and
> hardware-tested on the target laptop by the author.
> 
> [1] https://lore.kernel.org/platform-driver-x86/20261214-lwmi-fan-pwm-v1-0-b4d6d62811bd@rong.moe/
> [2] https://lore.kernel.org/platform-driver-x86/20260821214728.87773-2-mradityadash@gmail.com/
> ---
>  Documentation/wmi/devices/lenovo-wmi-other.rst |  15 ++-
>  drivers/platform/x86/lenovo/wmi-other.c        | 126 +++++++++++++++++++++++++
>  2 files changed, 138 insertions(+), 3 deletions(-)
>
> diff --git a/Documentation/wmi/devices/lenovo-wmi-other.rst b/Documentation/wmi/devices/lenovo-wmi-other.rst
> index 3e3723b19b4b..cc58440cd2df 100644
> --- a/Documentation/wmi/devices/lenovo-wmi-other.rst
> +++ b/Documentation/wmi/devices/lenovo-wmi-other.rst
> @@ -48,9 +48,9 @@ The following HWMON attributes are implemented:
>   - pwmX: simulated PWM
>   - pwmX_enable: fan speed control method
>  
> -When LENOVO_FAN_TEST_DATA is unavailable, only read-only attributes (fanX_div
> -and fanX_input) are exposed by default; other attributes remain hidden unless
> -both expose_all_fans and relax_fan_constraint are set.
> +When LENOVO_FAN_TEST_DATA is unavailable, fanX_div and fanX_input are exposed
> +by default; per-channel tuning attributes remain hidden unless both
> +expose_all_fans and relax_fan_constraint are set.

I will pick this hunk into my v2.

>  
>  Due to the internal RPM divisor, the current/target RPMs are rounded down to
>  its nearest multiple. The divisor itself is not necessary to be a power of two.
> @@ -67,6 +67,15 @@ Writing 0 (no fan speed control) to pwmX_enable sets the fan to the maximum
>  mapped RPM, but reading back in this case will return 1 (manual) because the
>  full speed behavior is simulated using manual control.
>  
> +If no fan channel is tunable and the firmware advertises a readable and
> +writable global Fan Full Speed switch that can be read at registration,
> +pwm1_enable is exposed without pwm1 and controls all fans at once. Writing 0
> +requests full speed and writing 2 restores automatic control; other values
> +return -EINVAL. Reading returns the switch state (0 or 2), which may differ
> +from actual fan behavior: on Lenovo LOQ 16IRH8 the EC retains the switch
> +across platform profile changes and honors it only on AC power in the custom
> +profile.

You don't need to mention the specific model here, or else it could
become an endless list in the future.

> +
>  LENOVO_CAPABILITY_DATA_01
>  -------------------------
>  
> diff --git a/drivers/platform/x86/lenovo/wmi-other.c b/drivers/platform/x86/lenovo/wmi-other.c
> index c8e6a46fc267..d959113f8b0b 100644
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
> @@ -215,6 +220,8 @@ struct lwmi_om_priv {
>  		bool capdata00_collected : 1;
>  		bool capdata_fan_collected : 1;
>  		bool has_fan_test_data : 1;
> +		bool fullspeed_supported : 1;
> +		bool fullspeed_exposed : 1;

Why two flags? You can multiplex the same one at probe-time and at
run-time. Let's call the unified one "expose_fullspeed".

>  	} fan_flags;
>  
>  	enum power_supply_charge_behaviour charge_behaviour;
> @@ -245,6 +252,10 @@ struct lwmi_om_priv {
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
> @@ -314,6 +325,64 @@ static int lwmi_om_fan_get_set(struct lwmi_om_priv *priv, int channel, u32 *val,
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
> @@ -333,6 +402,9 @@ static umode_t lwmi_om_hwmon_is_visible(const void *drvdata, enum hwmon_sensor_t
>  	bool visible = false;
>  
>  	if (type == hwmon_pwm) {
> +		if (priv->fan_flags.fullspeed_exposed)
> +			return (attr == hwmon_pwm_enable && channel == 0) ? 0644 : 0;

Please utilize the switch statements below. For example:

> +
>  		switch (attr) {
>  		case hwmon_pwm_input:

		if (priv->fan_flags.expose_fullspeed)
			return 0;

		fallthrough;

>  		case hwmon_pwm_enable:

		if (priv->fan_flags.expose_fullspeed)
			return channel == 0 ? 0644 : 0;

> @@ -416,6 +488,18 @@ static int lwmi_om_hwmon_read(struct device *dev, enum hwmon_sensor_types type,
>  	u32 retval = 0;
>  	int err;
>  
> +	if (priv->fan_flags.fullspeed_exposed && type == hwmon_pwm &&
> +	    attr == hwmon_pwm_enable && channel == 0) {

Ditto.

> +		bool fullspeed;
> +
> +		err = lwmi_om_fan_fullspeed_get(priv, &fullspeed);
> +		if (err)
> +			return err;
> +
> +		*val = fullspeed ? LWMI_FAN_PWM_ENABLE_FULL : LWMI_FAN_PWM_ENABLE_AUTO;
> +		return 0;
> +	}
> +
>  	if (type == hwmon_fan) {
>  		switch (attr) {
>  		/*
> @@ -495,6 +579,24 @@ static int lwmi_om_hwmon_write(struct device *dev, enum hwmon_sensor_types type,
>  	u32 raw, min_rpm, max_rpm;
>  	int err;
>  
> +	if (priv->fan_flags.fullspeed_exposed && type == hwmon_pwm &&
> +	    attr == hwmon_pwm_enable && channel == 0) {

Ditto.

> +		bool fullspeed;
> +
> +		switch (val) {
> +		case LWMI_FAN_PWM_ENABLE_FULL:
> +			fullspeed = true;
> +			break;
> +		case LWMI_FAN_PWM_ENABLE_AUTO:
> +			fullspeed = false;
> +			break;
> +		default:
> +			return -EINVAL;
> +		}
> +
> +		return lwmi_om_fan_fullspeed_set(priv, fullspeed);

This should be inlined to eliminate the fullspeed variable.

> +	}
> +
>  	lwmi_om_fan_get_constraint(priv, channel, &min_rpm, &max_rpm);
>  
>  	if (type == hwmon_pwm) {
> @@ -632,6 +734,7 @@ static bool lwmi_om_fan_probe_ro(struct lwmi_om_priv *priv, int channel)
>   */
>  static void lwmi_om_hwmon_add(struct lwmi_om_priv *priv)
>  {
> +	bool has_tunable = false;
>  	int i, valid;
>  
>  	if (WARN_ON(priv->hwmon_dev))
> @@ -658,6 +761,8 @@ static void lwmi_om_hwmon_add(struct lwmi_om_priv *priv)
>  			continue;
>  
>  		if (priv->fan_info[i].min_rpm >= 0 && priv->fan_info[i].max_rpm >= 0) {
> +			if (priv->fan_info[i].supported & LWMI_SUPP_SET)
> +				has_tunable = true;
>  			valid++;
>  			continue;
>  		}
> @@ -674,6 +779,8 @@ static void lwmi_om_hwmon_add(struct lwmi_om_priv *priv)
>  			continue;
>  		}
>  
> +		if (tunable && (priv->fan_info[i].supported & LWMI_SUPP_SET))
> +			has_tunable = true;
>  		valid++;
>  
>  		if (!tunable) {
> @@ -689,6 +796,17 @@ static void lwmi_om_hwmon_add(struct lwmi_om_priv *priv)
>  		return;
>  	}
>  
> +	if (priv->fan_flags.fullspeed_supported && !has_tunable) {
> +		bool fullspeed;
> +		int err;
> +
> +		err = lwmi_om_fan_fullspeed_get(priv, &fullspeed);
> +		if (err)
> +			dev_dbg(&priv->wdev->dev, "failed to probe fan full speed: %d\n", err);
> +		else
> +			priv->fan_flags.fullspeed_exposed = true;
> +	}

	[Severity: Medium]
	Should the fullspeed_supported probe run before the early return on
	valid == 0?
	
	Right above this block, lwmi_om_hwmon_add() returns early when valid == 0.
	If firmware advertises LWMI_ATTR_ID_FAN_FULLSPEED with no valid per-fan RPM
	channels, this exits before lwmi_om_fan_fullspeed_get() and skips hwmon
	registration, leaving pwm1_enable unexposed.
	
	Probing fullspeed_supported first and returning early only when
	valid == 0 && !priv->fan_flags.fullspeed_exposed would expose pwm1_enable
	whenever no fan channel is tunable, matching the documentation.
	
I believe you can shut Sashiko up by adding a comment. It's meaningless
and fragile to expose pwm1_enable when fan reporting is unavailable.

-- 
Thanks,
Rong

