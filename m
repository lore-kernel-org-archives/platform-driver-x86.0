Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797264175;
	b=GIS49z5+bJiweBlmwxaQtV5DjDQjZLktW7/sTCTaxK6uYOO6UoAte15jZAYkqP4Zn+Dh
	 oEJfi04uvhPVHO2NSdb99L+/h3vmkT01Qk0kSw+H9SaBi0cbQLOyrNbJg/MDcY8xz8XRz
	 L8YDBBpEAuE17auBMWNXqwcflxobeJH5rW56lhFLpI39AiygNvVkZ5SA3Cumyj2DGIwOS
	 JdDc41tyQTaTuiLoopL0uVh4DSJkDbkgd1Iv3jfqqYqRjqjCkA4VnOFrAB6rdB9kfbQA5
	 Z74Q+XlyZnd9CgWwLRCF6JgHcUoTLTYVqHorgh1x6nK8rZaylHallcaiYTGYk6K+fdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797264175;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:To:cc:
	 Subject:In-Reply-To:Message-ID:References:MIME-Version:Content-Type;
	bh=pdvxmEtXUcU+4v08GG4VVr0dRB26RNhF7Chj1YN+Zj0=;
	b=yv0IgRJ/4xQNlUSV29r9LMa+/uIjf4cCPxHHAcN0e2N7KU21r8XklDXf/8Jqtytcb2Sd
	 FDinrnXAFJDd0F3OKd2mwYwACCeQhUUBA51Kq7sEjGXsxQNODB+xwfUYbmNa9YG1KaQ+f
	 uC4uf+D/nE/xXy3DNv8zdij4UopFCRSU5BgLUkniDGh2yleyAUbLlodsT2IyqDjqwG4c8
	 DDzR8QvUdZmWgQ6HErLMtdvy9q+oSzAhKIyWXIHqoa9C3x49Vw5MZEb5MQyF4aR4wfjWU
	 GG+V8uzCDe10ywOooAhwG+1ytpMOEej7ho4S1ODKA2Z07MME9e3rVU83MUirvH+i4dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dDmrnuV+;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E579D606A330;
	Mon, 14 Dec 2026 16:02:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E579D606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dDmrnuV+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797264175; x=1828800175;
  h=from:date:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=pdvxmEtXUcU+4v08GG4VVr0dRB26RNhF7Chj1YN+Zj0=;
  b=dDmrnuV++40RZMytoIZdgtCzxlu2vIKMWvOejirKCksB2jB1fGlammdd
   zR3U6R/kGJYOTSyyE3g0synEEeMvDFFmo6W+azjDPO2ho+F2TbNNG74lf
   37MI5Q5DR6i2i25aFgnnrTG+imBi7RzGbKNu7wn46WQs8lPciR7OXj5q4
   RFUM8VTKbOXxqvYwP3GfFtVGHmsrzMpkMZ5bdCvP7NXxSPn/ANDjRZjOe
   +83QeGysAsqiwrOpiuIwhNfoNqE7O5o6XDX7rP0GYSXkQm67yNdqdwnJs
   0uP2Sk6TI0w4DlAoy9O9cCksf8mHMf6a+wuPU8srXCTwp23MtVFUgEgGg
   w==;
X-CSE-ConnectionGUID: IKfF7mKAQoaZcOSnkr1shw==
X-CSE-MsgGUID: /vzuEE+EQOS9td6QciSyoA==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6312923"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6312923"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 08:02:54 -0800
X-CSE-ConnectionGUID: G0dpg9ybT2GjaUs/bSYHUg==
X-CSE-MsgGUID: fWzNYuI1T+yZw2zOCS277A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="16493597"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.177])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 08:02:50 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Date: Mon, 14 Dec 2026 18:02:46 +0200 (EET)
To: Miqi Zhang <tsubakui39@gmail.com>
cc: Mingyou Chen <qby140326@gmail.com>, 
    Ilya Gladyshev <ilya.gladyshev@linux.dev>, 
    Hans de Goede <hansg@kernel.org>, Guenter Roeck <linux@roeck-us.net>, 
    Armin Wolf <W_Armin@gmx.de>, Jonathan Corbet <corbet@lwn.net>, 
    Shuah Khan <skhan@linuxfoundation.org>, 
    Randy Dunlap <rdunlap@infradead.org>, platform-driver-x86@vger.kernel.org, 
    LKML <linux-kernel@vger.kernel.org>, linux-hwmon@vger.kernel.org, 
    linux-doc@vger.kernel.org
Subject: Re: [PATCH v2 1/4] platform/x86: bitland-mifs-wmi: Skip platform
 profile on echoed GET
In-Reply-To: <20261214-huaqin-hqwi-tm2127-v2-1-54b6dd89a830@gmail.com>
Message-ID: <83341eac-b5a4-231b-58b6-b206aba981f7@linux.intel.com>
References: <20261214-huaqin-hqwi-tm2127-v2-0-54b6dd89a830@gmail.com> <20261214-huaqin-hqwi-tm2127-v2-1-54b6dd89a830@gmail.com>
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

On Mon, 14 Dec 2026, Miqi Zhang via B4 Relay wrote:

> From: Miqi Zhang <tsubakui39@gmail.com>
> 
> On some laptops exposing the Bitland MIFS control GUID, such as the
> TIMI A29R (TM2127), GET for WMI_FN_SYSTEM_PER_MODE (0x0800) is not
> implemented and WMAA returns the 32-byte request buffer untouched.
> Because bitland-mifs-wmi registers a platform_profile handler anyway,
> reading the profile returns -EIO and conflicts with another
> platform_profile provider on the same machine.
> 
> Factor out bitland_mifs_wmi_invoke() and check at probe time whether
> GET 0x0800 is echoed back verbatim. If so, skip registering the
> platform_profile device and AC notifier, and guard the profile
> notifier callbacks when pp_dev is NULL. Also return NOTIFY_DONE from
> bitland_notifier_callback() for events it does not handle.
> 
> Reviewed-by: Mingyou Chen <qby140326@gmail.com>
> Signed-off-by: Miqi Zhang <tsubakui39@gmail.com>
> ---
>  drivers/platform/x86/bitland-mifs-wmi.c | 102 ++++++++++++++++++++++----------
>  1 file changed, 72 insertions(+), 30 deletions(-)
> 
> diff --git a/drivers/platform/x86/bitland-mifs-wmi.c b/drivers/platform/x86/bitland-mifs-wmi.c
> index e0f7911faad..a7d79925741 100644
> --- a/drivers/platform/x86/bitland-mifs-wmi.c
> +++ b/drivers/platform/x86/bitland-mifs-wmi.c
> @@ -10,6 +10,7 @@
>  #include <linux/acpi.h>
>  #include <linux/array_size.h>
>  #include <linux/bits.h>
> +#include <linux/cleanup.h>
>  #include <linux/container_of.h>
>  #include <linux/dev_printk.h>
>  #include <linux/dmi.h>
> @@ -24,10 +25,12 @@
>  #include <linux/kernel.h>
>  #include <linux/leds.h>
>  #include <linux/module.h>
> +#include <linux/mutex.h>
>  #include <linux/notifier.h>
>  #include <linux/platform_profile.h>
>  #include <linux/pm.h>
>  #include <linux/power_supply.h>
> +#include <linux/slab.h>
>  #include <linux/stddef.h>
>  #include <linux/string.h>
>  #include <linux/sysfs.h>
> @@ -305,21 +308,28 @@ struct bitland_mifs_wmi_data {
>  	bool profile_saved;
>  };
>  
> +static int bitland_mifs_wmi_invoke(struct bitland_mifs_wmi_data *data,
> +				   const struct bitland_mifs_input *input,
> +				   struct wmi_buffer *out)
> +{
> +	struct wmi_buffer in_buf = { .length = sizeof(*input), .data = (void *)input };
> +
> +	guard(mutex)(&data->lock);
> +	return wmidev_invoke_method(data->wdev, 0, 1, &in_buf, out,
> +				    sizeof(union bitland_mifs_output_buf));
> +}
> +
>  static int bitland_mifs_wmi_call(struct bitland_mifs_wmi_data *data,
>  				 const struct bitland_mifs_input *input,
>  				 struct bitland_mifs_output_head_rc *output)
>  {
> -	struct wmi_buffer in_buf = { .length = sizeof(*input), .data = (void *)input };
> -	struct wmi_buffer out_buf = { 0 };
> +	struct wmi_buffer out_buf;
>  	const u8 *payload_data;
>  	__le16 return_code;
>  	__le16 function;
>  	int ret;
>  
> -	guard(mutex)(&data->lock);
> -
> -	ret = wmidev_invoke_method(data->wdev, 0, 1, &in_buf, &out_buf,
> -				   sizeof(union bitland_mifs_output_buf));
> +	ret = bitland_mifs_wmi_invoke(data, input, &out_buf);
>  	if (ret)
>  		return ret;
>  
> @@ -361,6 +371,24 @@ static int bitland_mifs_wmi_call(struct bitland_mifs_wmi_data *data,
>  	return 0;
>  }
>  
> +/* Some firmware leaves the request buffer unchanged for unsupported queries. */
> +static bool bitland_mifs_query_echoed(struct bitland_mifs_wmi_data *data,
> +				      enum bitland_mifs_function function)
> +{
> +	struct bitland_mifs_input input = {
> +		.operation = cpu_to_le16(WMI_METHOD_GET),
> +		.function = cpu_to_le16(function),
> +	};
> +	struct wmi_buffer out;
> +
> +	if (bitland_mifs_wmi_invoke(data, &input, &out))
> +		return false;
> +
> +	void *reply __free(kfree) = out.data;
> +
> +	return out.length == sizeof(input) && !memcmp(reply, &input, sizeof(input));

Please just split this to do the check first + return. As is, it looks 
unnecessarily complex.

> +}
> +
>  static int laptop_profile_get(struct device *dev,
>  			      enum platform_profile_option *profile)
>  {
> @@ -923,23 +951,51 @@ static int bitland_notifier_callback(struct notifier_block *nb,
>  		brightness = data;
>  		led_classdev_notify_brightness_hw_changed(&data_ctx->kbd_led,
>  							  *brightness);
> -		break;
> +		return NOTIFY_OK;
>  	case BITLAND_NOTIFY_PLATFORM_PROFILE:
> +		if (!data_ctx->pp_dev)
> +			return NOTIFY_DONE;
> +
>  		platform_profile_notify(data_ctx->pp_dev);
> -		break;
> +		return NOTIFY_OK;
>  	case BITLAND_NOTIFY_PLATFORM_PROFILE_CYCLE:
> -		if (data_ctx->pp_dev)
> -			platform_profile_cycle();
> -		break;
> +		if (!data_ctx->pp_dev)
> +			return NOTIFY_DONE;
> +
> +		platform_profile_cycle();
> +		return NOTIFY_OK;
>  	case BITLAND_NOTIFY_HWMON:
>  		fan_info = data;
>  
>  		hwmon_notify_event(data_ctx->hwmon_dev, hwmon_fan,
>  				   hwmon_fan_input, fan_info->channel);
> -		break;
> +		return NOTIFY_OK;
> +	default:
> +		return NOTIFY_DONE;
>  	}
> +}
> +
> +static int bitland_mifs_register_profile(struct bitland_mifs_wmi_data *data)
> +{
> +	struct device *dev = &data->wdev->dev;
> +	int ret;
> +
> +	if (bitland_mifs_query_echoed(data, WMI_FN_SYSTEM_PER_MODE))
> +		return 0;
> +
> +	data->pp_dev = devm_platform_profile_register(dev, DRV_NAME, data, &laptop_profile_ops);
> +	if (IS_ERR(data->pp_dev))
> +		return PTR_ERR(data->pp_dev);
> +
> +	if (!bitland_has_battery_entries(data->quirks))
> +		return 0;
>  
> -	return NOTIFY_OK;
> +	data->ac_notifier.notifier_call = bitland_ac_notify;
> +	ret = register_acpi_notifier(&data->ac_notifier);
> +	if (ret)
> +		return ret;
> +
> +	return devm_add_action_or_reset(dev, bitland_ac_notifier_unregister, &data->ac_notifier);
>  }
>  
>  static int bitland_mifs_wmi_probe(struct wmi_device *wdev, const void *context)
> @@ -996,23 +1052,9 @@ static int bitland_mifs_wmi_probe(struct wmi_device *wdev, const void *context)
>  	}
>  
>  	/* Register platform profile */
> -	drv_data->pp_dev = devm_platform_profile_register(&wdev->dev, DRV_NAME, drv_data,
> -							  &laptop_profile_ops);
> -	if (IS_ERR(drv_data->pp_dev))
> -		return PTR_ERR(drv_data->pp_dev);
> -
> -	if (bitland_has_battery_entries(drv_data->quirks)) {
> -		drv_data->ac_notifier.notifier_call = bitland_ac_notify;
> -		ret = register_acpi_notifier(&drv_data->ac_notifier);
> -		if (ret)
> -			return ret;
> -
> -		ret = devm_add_action_or_reset(&wdev->dev,
> -					       bitland_ac_notifier_unregister,
> -					       &drv_data->ac_notifier);
> -		if (ret)
> -			return ret;
> -	}
> +	ret = bitland_mifs_register_profile(drv_data);
> +	if (ret)
> +		return ret;
>  
>  	/* Register hwmon */
>  	drv_data->hwmon_dev = devm_hwmon_device_register_with_info(&wdev->dev,
> 
> 

-- 
 i.

