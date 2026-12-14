Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253648;
	b=SjTzQwOaYeeE+SqJ0m01FrP42UAUGQhE5hzx3pzKLGIlHSb3JCOflJD49THQ4MxCHrUa
	 VhoEdXICGzYRumBNKqkBbP4rtKE/a44O/W5IyR/KnfaEII6xNFVN/+M4c5g7V1/fdgUzY
	 TOTlFd8XGD7J5J5CTNollRJzdJYapsA099jtA7JLCBLgSxUqql96aLtUAEpwQK6WY7iwA
	 +oU2vwllThxpoKCvTnkJWKZDptxDD3OtFbg+JTJ/fnclHSg2J23hL2R4guIFx/e8UD1n9
	 8Ug1tI6yNl8puwS7FXr35CgSMI2QSHOep/NRcAWJzWQJUsGjiLBUQeLkjSHNWcu+F9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253648;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:To:cc:
	 Subject:In-Reply-To:Message-ID:References:MIME-Version:Content-Type;
	bh=iGEvPL3tFkuE+DiZIokEL6cNeuIA2zWzt9Mk2CW40dA=;
	b=Ejl6jAimMs9pbken1yX63e8yJFs4MZzIJJfp5eTZHUo4SZVdDF1EyDLY22Aw2lTRvymP
	 oBIJaEQFOFTM07mLneNEAHFv/QzqntBNj8UZufrKO0wPFZRuT4rxA0J74Vmp5+MjUoU5N
	 padHFD/C66PqWO99YJP7dRHBgYgyTX5F9dXiZuSROU+fI+03j/c1IdPweHzHAORtkhpnd
	 biZfGMoIWD2jBYQJEDL1ssnWv4leT6tY0Mda7VPnlILIYt8zVJE9ZPhhzoesPXwUcgLUk
	 xLhuCVclz3YTgSKxpqnSHpytNr9MW6VjGlGXLl/vwVR7qrxVD6BajowIAti4WVbr4tA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PGyjvI1d;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9F56606A31D;
	Mon, 14 Dec 2026 13:07:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9F56606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PGyjvI1d
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797253647; x=1828789647;
  h=from:date:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=iGEvPL3tFkuE+DiZIokEL6cNeuIA2zWzt9Mk2CW40dA=;
  b=PGyjvI1dJYRZdEhjXDSVdUYDhoqcLacXmPPFWH//vOOaNmLhuHYr7WOj
   6zXnPl8CppsC3JdpCcJ8KVlnmiF4D2LMSw7mINDibfz/rcfIIS0HdAQkv
   AgOmOForOu83tk/+6yFjkGYXOMzpgmJl6YTaC6hl9tfiJWpqQcgmkUQOp
   d03D2ffCwvg0BncoqWvBfjRJ4qq31lLGCAXhSrNWJhB0xqkKnLDsdlzXu
   mnglgTeE9HMo+MGCQCs0oPsKDtm7X8zHp74PBlwKVS4hnNaA4X8Sbh4bu
   9HRNwpgi8NZ8CJWXP+/CchYLZ/tbSs/PCHdrDymhKdjTAt3aXT4GDMIL2
   A==;
X-CSE-ConnectionGUID: awwqHCjjRViDA4dbLmL3Dg==
X-CSE-MsgGUID: 6NL/8IsvQmChwspDOfX+2w==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6247678"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6247678"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 05:07:27 -0800
X-CSE-ConnectionGUID: UG5ipQW6TUSg5nXbnF8dHQ==
X-CSE-MsgGUID: mrokjJkpS76CcWqHhR9drg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="17240585"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.177])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 05:07:24 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Date: Mon, 14 Dec 2026 15:07:20 +0200 (EET)
To: Rsplwe <i@rsplwe.com>
cc: Hans de Goede <hansg@kernel.org>, W_Armin@gmx.de, qby140326@gmail.com, 
    platform-driver-x86@vger.kernel.org, LKML <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 2/2] platform/x86: bitland-mifs-wmi: Add quirk support
 for MECHREVO MRID6
In-Reply-To: <tencent_650DD3C49A1412F97AD296E496CF5484A90A@qq.com>
Message-ID: <a5e951ba-efb2-cbe5-2d2b-55590b4903a1@linux.intel.com>
References: <20260810044751.43045-1-i@rsplwe.com> <tencent_650DD3C49A1412F97AD296E496CF5484A90A@qq.com>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII

On Mon, 10 Aug 2026, Rsplwe wrote:

> Add DMI-based quirks for MECHREVO MRID6 laptops.
> 
> The MRID6 firmware does not implement the WMI_PP_FULL_SPEED profile
> and its WMI_FN_SYSTEM_AC_TYPE method always returns 0, making the AC
> adapter type check unreliable.
> 
> Use machine-specific quirks to:
> - map WMI_PP_PERFORMANCE as the highest performance profile
> - skip the AC type validation for performance modes
> - hide unsupported balanced-performance/full-speed distinctions
> 
> This allows platform profile switching to work correctly on affected
> systems.
> 
> Signed-off-by: Rsplwe <i@rsplwe.com>

We need your real name or we won't be able to apply a patches. For more 
information see:

  Documentation/process/submitting-patches.rst

> ---
>  drivers/platform/x86/bitland-mifs-wmi.c | 62 +++++++++++++++++++++++--
>  1 file changed, 57 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/platform/x86/bitland-mifs-wmi.c b/drivers/platform/x86/bitland-mifs-wmi.c
> index e2652d1a1bf7..5dff4f4d923b 100644
> --- a/drivers/platform/x86/bitland-mifs-wmi.c
> +++ b/drivers/platform/x86/bitland-mifs-wmi.c
> @@ -14,6 +14,7 @@
>  #include <linux/dev_printk.h>
>  #include <linux/device.h>
>  #include <linux/device/devres.h>
> +#include <linux/dmi.h>
>  #include <linux/err.h>
>  #include <linux/hwmon.h>
>  #include <linux/init.h>
> @@ -153,6 +154,11 @@ struct bitland_fan_notify_data {
>  	u16 speed;
>  };
>  
> +struct bitland_mifs_quirk {
> +	bool no_full_speed;
> +	bool skip_ac_type;	/* EC always returns 0 for AC type */
> +};
> +
>  struct bitland_mifs_wmi_data {
>  	struct wmi_device *wdev;
>  	struct mutex lock;		/* Protects WMI calls */
> @@ -162,6 +168,28 @@ struct bitland_mifs_wmi_data {
>  	struct device *hwmon_dev;
>  	struct device *pp_dev;
>  	enum platform_profile_option saved_profile;
> +	struct bitland_mifs_quirk *quirk;
> +};
> +
> +static struct bitland_mifs_quirk bitland_quirk_mrid6 = {
> +	.no_full_speed = true,
> +	.skip_ac_type = true,
> +};
> +
> +static const struct dmi_system_id bitland_quirks[] = {
> +	{
> +		/*
> +		 * MECHREVO MRID6: does not implement WMI_PP_FULL_SPEED,
> +		 * its top profile is WMI_PP_PERFORMANCE; WMI_FN_SYSTEM_AC_TYPE
> +		 * always returns 0, so the adapter type check is meaningless.
> +		 */
> +		.matches = {
> +			DMI_MATCH(DMI_BOARD_VENDOR, "MECHREVO"),
> +			DMI_MATCH(DMI_BOARD_NAME, "MRID6"),
> +		},
> +		.driver_data = (void *)&bitland_quirk_mrid6,
> +	},
> +	{}
>  };
>  
>  static int bitland_mifs_wmi_call(struct bitland_mifs_wmi_data *data,
> @@ -209,7 +237,10 @@ static int laptop_profile_get(struct device *dev,
>  		*profile = PLATFORM_PROFILE_BALANCED;
>  		break;
>  	case WMI_PP_PERFORMANCE:
> -		*profile = PLATFORM_PROFILE_BALANCED_PERFORMANCE;
> +		if (data->quirk && data->quirk->no_full_speed)
> +			*profile = PLATFORM_PROFILE_PERFORMANCE;
> +		else
> +			*profile = PLATFORM_PROFILE_BALANCED_PERFORMANCE;

I don't see this being provided by anyone else's work yet, so please 
rebase this on top of the new bitland platform profile definitions code 
so you can avoid those extra if ()s.

>  		break;
>  	case WMI_PP_QUIET:
>  		*profile = PLATFORM_PROFILE_LOW_POWER;
> @@ -236,6 +267,10 @@ static int bitland_check_performance_capability(struct bitland_mifs_wmi_data *da
>  	if (!power_supply_is_system_supplied())
>  		return -EOPNOTSUPP;
>  
> +	/* Some ECs never report a meaningful AC type (always 0), skip it */
> +	if (data->quirk && data->quirk->skip_ac_type)
> +		return 0;
> +
>  	ret = bitland_mifs_wmi_call(data, &input, &output);
>  	if (ret)
>  		return ret;
> @@ -267,6 +302,8 @@ static int laptop_profile_set(struct device *dev,
>  		val = WMI_PP_BALANCED;
>  		break;
>  	case PLATFORM_PROFILE_BALANCED_PERFORMANCE:
> +		if (data->quirk && data->quirk->no_full_speed)
> +			return -EOPNOTSUPP;
>  		ret = bitland_check_performance_capability(data);
>  		if (ret)
>  			return ret;
> @@ -276,7 +313,10 @@ static int laptop_profile_set(struct device *dev,
>  		ret = bitland_check_performance_capability(data);
>  		if (ret)
>  			return ret;
> -		val = WMI_PP_FULL_SPEED;
> +		if (data->quirk && data->quirk->no_full_speed)
> +			val = WMI_PP_PERFORMANCE;
> +		else
> +			val = WMI_PP_FULL_SPEED;
>  		break;
>  	default:
>  		return -EOPNOTSUPP;
> @@ -289,11 +329,17 @@ static int laptop_profile_set(struct device *dev,
>  
>  static int platform_profile_probe(void *drvdata, unsigned long *choices)
>  {
> +	struct bitland_mifs_wmi_data *data = drvdata;
> +
>  	set_bit(PLATFORM_PROFILE_LOW_POWER, choices);
>  	set_bit(PLATFORM_PROFILE_BALANCED, choices);
> -	set_bit(PLATFORM_PROFILE_BALANCED_PERFORMANCE, choices);
> -	set_bit(PLATFORM_PROFILE_PERFORMANCE, choices);
> -
> +	if (data->quirk && data->quirk->no_full_speed) {
> +		/* No separate balanced-performance tier; performance is the top mode */
> +		set_bit(PLATFORM_PROFILE_PERFORMANCE, choices);
> +	} else {
> +		set_bit(PLATFORM_PROFILE_BALANCED_PERFORMANCE, choices);
> +		set_bit(PLATFORM_PROFILE_PERFORMANCE, choices);
> +	}
>  	return 0;
>  }
>  
> @@ -815,6 +861,7 @@ static int bitland_mifs_wmi_probe(struct wmi_device *wdev, const void *context)
>  		.default_label = ":" LED_FUNCTION_KBD_BACKLIGHT,
>  		.devname_mandatory = true,
>  	};
> +	const struct dmi_system_id *match;
>  	int ret;
>  
>  	drv_data = devm_kzalloc(&wdev->dev, sizeof(*drv_data), GFP_KERNEL);
> @@ -829,6 +876,11 @@ static int bitland_mifs_wmi_probe(struct wmi_device *wdev, const void *context)
>  
>  	dev_set_drvdata(&wdev->dev, drv_data);
>  
> +	/* Apply machine-specific quirks */
> +	match = dmi_first_match(bitland_quirks);
> +	if (match && match->driver_data)
> +		drv_data->quirk = match->driver_data;
> +
>  	if (dev_type == BITLAND_WMI_EVENT) {
>  		/* Register input device for hotkeys */
>  		drv_data->input_dev = devm_input_allocate_device(&wdev->dev);
> 

-- 
 i.

