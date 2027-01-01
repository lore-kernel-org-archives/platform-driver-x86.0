Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798842196;
	b=qDg5d86sJnWnooR6tzBHTyj7yRFLedOc2Apa8wZvkOs70dD79wP8oDLG+kBhR/T9o622
	 2iFPOXHKXlUwJRPz/EycyKJSKuv+Fb2D3RSdltKOP86RI0pEwOixrpYYhM2fM3h08IANY
	 Q3BrVhtPtwqhb4co2iHsIOt2+EyS70ZWQaof1x6vKvyY6fRHmYUvsrps2XGQu2n+f5px0
	 g/zHaoPA0n058UAUAX421oj4uKM5hkKWBOE6F6UP49V5+L474zU4f38Jm4VUl5Q2OhTug
	 WovpaH/UUdGvPY0ExJbV+tc74oT/gdMmQcfApS18wY39PLyPqJNlO2li112dMFmtM2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798842196;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=QsvTqsE/NLxGL3bzSfkM2qkgBZJOfCJGl2/n6DfsYwE=;
	b=D9J5dtWeyNO4VyCZsPYfRbsJaLY2flL+34zI53jijE30nL8b0+aTvfcbLVOczH0+8slH
	 ibg1PKnSLuhRI33s6E8XN5YSzbIXTxnJnXYk+Oy4Sd2oMmiV8xtTQl2LM1L2kb4RcFG3q
	 wkA+10IuTaKojB5jyniwgt+cqHhqXLqeRFEmvSwdhdab96kc4YKCv4/8b3+SgsEOMCSRl
	 YaKKmtbUehPHmIKI+A4O2urwFXeikU/B5kDNGmELxIliwMwaQ/HxXQ1luCfX8eVH4D40n
	 tp28KQKsGJAoJTw4m1/pZHDrGYPcosFgjF/PH0Oh+fFnvpMPJ0HbQnjtYnwmEByAjeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JjEZOZnE;
	arc=none smtp.remote-ip=209.85.128.171
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F95B606A31F
	for <platform-driver-x86@vger.kernel.org>; Fri,  1 Jan 2027 22:23:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F95B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JjEZOZnE
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b7d25a7276so69046517b3.3
        for <platform-driver-x86@vger.kernel.org>; Fri, 01 Jan 2027 14:23:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798842194; x=1799446994; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QsvTqsE/NLxGL3bzSfkM2qkgBZJOfCJGl2/n6DfsYwE=;
        b=JjEZOZnEYKoC/WY/aSIQTu9zpWY01RisMMgJD+nwlkUDERXD9jydcgims+GGo514tw
         /j2Qq63DEDuuR17VjsK0WPtdFWkLiJZ0u+hYunAQZZdWMWJjR8XmTSNhbiHQ0p546Fk2
         iOF+9BwJPsQTcedW2P0WAlCaik02rVqfUCx14NzaTtRwmMbfRw6EBiVvxXutnWwm2eEN
         Y6iciK4osFlwDS791aFiiJWewBl3r2wZ4RwFBli5fJtumcI83/0RgiRQ3Uf95FHk/ayg
         qaCqD+vJU89wmu2F1rMSrILGkJ77wuUQY8YpOaVOBY1+6NUqnZBgOfvpa2pcuWmRNJcq
         blag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798842194; x=1799446994;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QsvTqsE/NLxGL3bzSfkM2qkgBZJOfCJGl2/n6DfsYwE=;
        b=viL9K3yvbSBLN7tn8hbHZeu1YOYGn3Iy1k5XuyeHb7GpEefBLAfGpOFkvSN11ZGdDm
         rAB5p4wJ9PuYUiCz2ohUNGcdewFmqpMuR0WvOC3EDxXA00ecgnruxqcpQm0PLbzGM/XK
         FbBNBgPZQmrVoQM1d65DZqTq5OY9EIC2NZW5GF0ZwtPZZ7HfVaS4TV3QOdkCISGcx5T+
         eja7moZaTxmlR3FpV0b5bAk8WRUL3Nk09EPvlLlT1dKQFdaww+HPO/XCKSDajzy3jtcB
         VdJBSwg4hIitYC3b4MMj4P3fUbFLwxxfJ3SwuMgziR9WhRIOkNcVPgqxY1F9+gNHjH78
         zn8Q==
X-Forwarded-Encrypted: i=1; AL+hErGc7WznKVSzAZIMfS80RmHpLOm4X8r1PYcuxo6JkWTtdjVvSHK51tyRDeL+ZdaWWCv4I1Lx2DeX2hwbe0+TxqZokR94@vger.kernel.org
X-Gm-Message-State: AB4q+uFqYZ6RfJ3RLGNiL1iHQmfqb6Nw4o+9GrLjQiSIIaqDfLxR9skB
	39Yi6VGx+AJFgvwUr7FzcFswHazwtfCqG7SmhNDySBlMR22OiaytgpT4
X-Gm-Gg: AZFdTZfkEoyKI6abOC1jY3PYuxX3BimfIOxISsjDnVrEJMpo8KyLs+/8aU2ZyUsdKjm
	9aULn4U9vn5BvuJy+RVfoIMj0fTveMn5Q9sYH3Ti+UbGIDIa5xJvc09Y5k3xeawQJGKodRNfEvP
	JKG9MU5xdfnmkiUhhWQ23TWdOjgXkS2rIenOhGvWLmTlzcQw6OEAd0HC7TD73yzar2crdtr7Ap6
	mfzDlpQQHfD11f4zu/hc3kuLMilygQ71JuDKxKMxFswvucBKC3Ls56gm7aeAOTLhPDjNRkqTU4j
	vCsn5rw+AxhdjbLMx1k+IJNVucYvhpgcG9SUQBQ+ay/jAG2EsDNtNIybcuCQ2+A3Jbw9GxO+1ja
	JJnLHnMShgBSMKvt6upTYfG67Sq+kzrNWk8j+1B4oqL3TJ2/X4AXMz4UPtd0bp6HoPzAXkOr9mH
	Sg9OLBHXIbfTVhHh0zNJPe6MHD4/Sb/O2clzxb/ihXCUh51Y0kXR06JznTX1GsCpny5u6mEZn47
	OLyk0fntS1aQL7xXoZhDGR4hvPa4T+vjEHoWOI68hQawISqUzesYXJbTMz6hSjWEB8eWfJIJYnH
	GwvyEg4jfVNF058P
X-Received: by 2002:a05:690c:3588:b0:8b9:3d8e:18fb with SMTP id 00721157ae682-8b93d8e1aedmr68035107b3.47.1798842194525;
        Fri, 01 Jan 2027 14:23:14 -0800 (PST)
Received: from localhost ([2602:f656:7::72])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2d3fdcesm177419867b3.4.2027.01.01.14.23.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 14:23:14 -0800 (PST)
Date: Sat, 2 Jan 2027 06:23:11 +0800
From: Mingyou Chen <qby140326@gmail.com>
To: qq2524715857@gmail.com
Cc: Ilya Gladyshev <ilya.gladyshev@linux.dev>, 
	Hans de Goede <hansg@kernel.org>, Ilpo =?utf-8?B?SsOkcnZpbmVu?= <ilpo.jarvinen@linux.intel.com>, 
	Matias Civadda <matias.civadda2342001@gmail.com>, platform-driver-x86@vger.kernel.org
Subject: Re: [PATCH v2 1/3] platform/x86: bitland-mifs-wmi: probe optional
 WMI features before exposing them
Message-ID: <azgj-Yjsc3sm149i@qby-laptop>
References: <20270101-b4-tm2107-v2-v2-0-61f924defe97@gmail.com>
 <20270101-b4-tm2107-v2-v2-1-61f924defe97@gmail.com>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20270101-b4-tm2107-v2-v2-1-61f924defe97@gmail.com>

On 27/01/01 04:00AM, Jiatao Shen via B4 Relay wrote:
> From: Jiatao Shen <qq2524715857@gmail.com>
> 
> Currently bitland-mifs-wmi unconditionally registers platform_profile,
> hwmon (fan1-3 and CPU temperature), and kbd_backlight LED devices, and
> attaches the laptop sysfs attribute group (gpu_mode, kb_mode, fan_boost)
> to both the control WMI device and the event WMI device.
> 
> On systems whose firmware implements only a subset of MIFS functions
> (such as the TIMI Redmi Book Pro 14 2022 / TM2107 with BIOS RMARB4B0P1111,
> whose SMM dispatcher only implements 0x0800..0x0C00):
> - Querying hwmon or kb_mode fails with -EIO; querying gpu_mode fails
>   with -EOPNOTSUPP.
> - laptop_kbd_led_get() returns -EIO (-5) as enum led_brightness, which
>   is assigned directly to kbd_led.brightness as 4294967291 and causes
>   repeated dmesg errors ("Setting an LED's brightness failed (-5)").
> - Control sysfs attributes (gpu_mode, kb_mode, fan_boost) are also
>   erroneously exposed on the WMI event device (46C93E13-...).
> 
> Probe each optional WMI feature with a read-only GET call during control
> device probe before registering or exposing it:
> - Probe WMI_FN_SYSTEM_PER_MODE before registering platform_profile.
> - Probe WMI_FN_FAN_SPEEDS and WMI_FN_CPU_THERMOMETER independently and
>   use hwmon_ops.is_visible to expose only supported sensor channels (and
>   skip registering hwmon if neither is supported).
> - Probe WMI_FN_RGB_KB_BRIGHTNESS before registering kbd_backlight, and
>   have laptop_kbd_led_get() return LED_OFF instead of a negative errno
>   on WMI errors.
> - Probe WMI_FN_GPU_MODE, WMI_FN_RGB_KB_MODE, and WMI_FN_MAX_FAN_SWITCH
>   (falling back to fan speed support for write-only fan_boost), and use
>   attribute_group.is_visible_const to hide unsupported attributes and
>   all control attributes on the WMI event device.
> - Guard notifier callbacks when optional devices are not registered.
> 
> Tested on TIMI Redmi Book Pro 14 2022 (TM2107, BIOS RMARB4B0P1111):
> unsupported hwmon, kbd_backlight, gpu_mode, kb_mode, and fan_boost are
> cleanly omitted on both WMI devices with zero dmesg errors.
> 
> Note: Developed with Google Antigravity (Gemini) assistance (firmware
> analysis, patch drafting, and review); all changes were reviewed, built,
> and tested on hardware by the submitter.
> 
> Signed-off-by: Jiatao Shen <qq2524715857@gmail.com>
> ---
>  drivers/platform/x86/bitland-mifs-wmi.c | 172 +++++++++++++++++++++++---------
>  1 file changed, 127 insertions(+), 45 deletions(-)
> 
> diff --git a/drivers/platform/x86/bitland-mifs-wmi.c b/drivers/platform/x86/bitland-mifs-wmi.c
> index e0f7911..bdd14b2 100644
> --- a/drivers/platform/x86/bitland-mifs-wmi.c
> +++ b/drivers/platform/x86/bitland-mifs-wmi.c
> @@ -301,8 +301,14 @@ struct bitland_mifs_wmi_data {
>  	struct device *hwmon_dev;
>  	struct device *pp_dev;
>  	const struct bitland_mifs_quirks *quirks;
> +	enum bitland_wmi_device_type dev_type;
>  	enum platform_profile_option saved_profile;
>  	bool profile_saved;
> +	bool has_fan_speeds;
> +	bool has_cpu_temp;
> +	bool has_gpu_mode;
> +	bool has_kb_mode;
> +	bool has_fan_boost;
Good catch! I didn't even think of that.
If we can determine whether the probing method is supported across all machines
by checking its return value, we can remove some of the quirk items that are about to be introduced.

Here's a bitflag based solution btw:
https://lore.kernel.org/r/179719980520.5549.2292672714148569646.wujie-hpt-v7-2@gmail.com
>  };
>  
>  static int bitland_mifs_wmi_call(struct bitland_mifs_wmi_data *data,
> @@ -361,6 +367,17 @@ static int bitland_mifs_wmi_call(struct bitland_mifs_wmi_data *data,
>  	return 0;
>  }
>  
> +static bool bitland_mifs_fn_supported(struct bitland_mifs_wmi_data *data,
> +				      enum bitland_mifs_function fn)
> +{
> +	struct bitland_mifs_input input = {
> +		.operation = cpu_to_le16(WMI_METHOD_GET),
> +		.function = cpu_to_le16(fn),
> +	};
> +
> +	return bitland_mifs_wmi_call(data, &input, NULL) == 0;
> +}
> +
>  static int laptop_profile_get(struct device *dev,
>  			      enum platform_profile_option *profile)
>  {
> @@ -664,8 +681,24 @@ static const struct hwmon_channel_info *laptop_hwmon_info[] = {
>  	NULL
>  };
>  
> +static umode_t laptop_hwmon_is_visible(const void *drvdata,
> +				       enum hwmon_sensor_types type,
> +				       u32 attr, int channel)
> +{
> +	const struct bitland_mifs_wmi_data *data = drvdata;
> +
> +	switch (type) {
> +	case hwmon_temp:
> +		return data->has_cpu_temp ? 0444 : 0;
> +	case hwmon_fan:
> +		return data->has_fan_speeds ? 0444 : 0;
> +	default:
> +		return 0;
> +	}
> +}
> +
>  static const struct hwmon_ops laptop_hwmon_ops = {
> -	.visible = 0444,
> +	.is_visible = laptop_hwmon_is_visible,
>  	.read = laptop_hwmon_read,
>  	.read_string = laptop_hwmon_read_string,
>  };
> @@ -703,7 +736,7 @@ static enum led_brightness laptop_kbd_led_get(struct led_classdev *led_cdev)
>  
>  	ret = bitland_mifs_wmi_call(data, &input, &res);
>  	if (ret)
> -		return ret;
> +		return LED_OFF;
>  
>  	return res.data[0];
>  }
> @@ -853,7 +886,31 @@ static const struct attribute *const laptop_attrs[] = {
>  	&dev_attr_fan_boost.attr,
>  	NULL,
>  };
> -ATTRIBUTE_GROUPS(laptop);
> +
> +static umode_t laptop_attr_is_visible(struct kobject *kobj,
> +				      const struct attribute *attr, int idx)
> +{
> +	struct device *dev = kobj_to_dev(kobj);
> +	struct bitland_mifs_wmi_data *data = dev_get_drvdata(dev);
> +
> +	if (data->dev_type != BITLAND_WMI_CONTROL)
> +		return 0;
> +
> +	if (attr == &dev_attr_gpu_mode.attr)
> +		return data->has_gpu_mode ? attr->mode : 0;
> +	if (attr == &dev_attr_kb_mode.attr)
> +		return data->has_kb_mode ? attr->mode : 0;
> +	if (attr == &dev_attr_fan_boost.attr)
> +		return data->has_fan_boost ? attr->mode : 0;
> +
> +	return 0;
> +}
> +
> +static const struct attribute_group laptop_group = {
> +	.attrs_const = laptop_attrs,
> +	.is_visible_const = laptop_attr_is_visible,
> +};
> +__ATTRIBUTE_GROUPS(laptop);
>  
>  static const struct key_entry bitland_mifs_wmi_keymap[] = {
>  	{ KE_KEY, BI_HOTKEY_CODE(WMI_EVENT_OPEN_APP, 1, 0), { KEY_PROG1 } },
> @@ -920,22 +977,26 @@ static int bitland_notifier_callback(struct notifier_block *nb,
>  
>  	switch (action) {
>  	case BITLAND_NOTIFY_KBD_BRIGHTNESS:
> -		brightness = data;
> -		led_classdev_notify_brightness_hw_changed(&data_ctx->kbd_led,
> -							  *brightness);
> +		if (data_ctx->kbd_led.dev) {
> +			brightness = data;
> +			led_classdev_notify_brightness_hw_changed(&data_ctx->kbd_led,
> +								  *brightness);
> +		}
>  		break;
>  	case BITLAND_NOTIFY_PLATFORM_PROFILE:
> -		platform_profile_notify(data_ctx->pp_dev);
> +		if (data_ctx->pp_dev)
> +			platform_profile_notify(data_ctx->pp_dev);
>  		break;
>  	case BITLAND_NOTIFY_PLATFORM_PROFILE_CYCLE:
>  		if (data_ctx->pp_dev)
>  			platform_profile_cycle();
>  		break;
>  	case BITLAND_NOTIFY_HWMON:
> -		fan_info = data;
> -
> -		hwmon_notify_event(data_ctx->hwmon_dev, hwmon_fan,
> -				   hwmon_fan_input, fan_info->channel);
> +		if (data_ctx->hwmon_dev) {
> +			fan_info = data;
> +			hwmon_notify_event(data_ctx->hwmon_dev, hwmon_fan,
> +					   hwmon_fan_input, fan_info->channel);
> +		}
>  		break;
>  	}
>  
> @@ -960,6 +1021,7 @@ static int bitland_mifs_wmi_probe(struct wmi_device *wdev, const void *context)
>  		return -ENOMEM;
>  
>  	drv_data->wdev = wdev;
> +	drv_data->dev_type = dev_type;
>  
>  	ret = devm_mutex_init(&wdev->dev, &drv_data->lock);
>  	if (ret)
> @@ -995,46 +1057,66 @@ static int bitland_mifs_wmi_probe(struct wmi_device *wdev, const void *context)
>  		return input_register_device(drv_data->input_dev);
>  	}
>  
> -	/* Register platform profile */
> -	drv_data->pp_dev = devm_platform_profile_register(&wdev->dev, DRV_NAME, drv_data,
> -							  &laptop_profile_ops);
> -	if (IS_ERR(drv_data->pp_dev))
> -		return PTR_ERR(drv_data->pp_dev);
> +	/* Probe optional sysfs attribute capabilities */
> +	drv_data->has_fan_speeds = bitland_mifs_fn_supported(drv_data, WMI_FN_FAN_SPEEDS);
> +	drv_data->has_cpu_temp = bitland_mifs_fn_supported(drv_data, WMI_FN_CPU_THERMOMETER);
> +	drv_data->has_gpu_mode = bitland_mifs_fn_supported(drv_data, WMI_FN_GPU_MODE);
> +	drv_data->has_kb_mode = bitland_mifs_fn_supported(drv_data, WMI_FN_RGB_KB_MODE);
> +	/*
> +	 * WMI_FN_MAX_FAN_SWITCH may be write-only on some firmware, so keep
> +	 * fan_boost exposed whenever fan speed reporting is supported.
> +	 */
> +	drv_data->has_fan_boost = drv_data->has_fan_speeds ||
> +				  bitland_mifs_fn_supported(drv_data, WMI_FN_MAX_FAN_SWITCH);
> +
> +	/* Register platform profile only when supported by firmware */
> +	if (bitland_mifs_fn_supported(drv_data, WMI_FN_SYSTEM_PER_MODE)) {
> +		drv_data->pp_dev = devm_platform_profile_register(&wdev->dev, DRV_NAME,
> +								  drv_data,
> +								  &laptop_profile_ops);
> +		if (IS_ERR(drv_data->pp_dev))
> +			return PTR_ERR(drv_data->pp_dev);
> +
> +		if (bitland_has_battery_entries(drv_data->quirks)) {
> +			drv_data->ac_notifier.notifier_call = bitland_ac_notify;
> +			ret = register_acpi_notifier(&drv_data->ac_notifier);
> +			if (ret)
> +				return ret;
> +
> +			ret = devm_add_action_or_reset(&wdev->dev,
> +						       bitland_ac_notifier_unregister,
> +						       &drv_data->ac_notifier);
> +			if (ret)
> +				return ret;
> +		}
> +	}
>  
> -	if (bitland_has_battery_entries(drv_data->quirks)) {
> -		drv_data->ac_notifier.notifier_call = bitland_ac_notify;
> -		ret = register_acpi_notifier(&drv_data->ac_notifier);
> -		if (ret)
> -			return ret;
> +	/* Register hwmon only when fan speed or CPU temperature is supported */
> +	if (drv_data->has_fan_speeds || drv_data->has_cpu_temp) {
> +		drv_data->hwmon_dev = devm_hwmon_device_register_with_info(&wdev->dev,
> +									   "bitland_mifs",
> +									   drv_data,
> +									   &laptop_chip_info,
> +									   NULL);
> +		if (IS_ERR(drv_data->hwmon_dev))
> +			return PTR_ERR(drv_data->hwmon_dev);
> +	}
>  
> -		ret = devm_add_action_or_reset(&wdev->dev,
> -					       bitland_ac_notifier_unregister,
> -					       &drv_data->ac_notifier);
> +	/* Register keyboard LED only when supported by firmware */
> +	if (bitland_mifs_fn_supported(drv_data, WMI_FN_RGB_KB_BRIGHTNESS)) {
> +		drv_data->kbd_led.max_brightness = 3;
> +		drv_data->kbd_led.brightness_set_blocking = laptop_kbd_led_set;
> +		drv_data->kbd_led.brightness_get = laptop_kbd_led_get;
> +		drv_data->kbd_led.brightness = laptop_kbd_led_get(&drv_data->kbd_led);
> +		drv_data->kbd_led.flags = LED_CORE_SUSPENDRESUME |
> +					  LED_BRIGHT_HW_CHANGED |
> +					  LED_REJECT_NAME_CONFLICT;
> +		ret = devm_led_classdev_register_ext(&wdev->dev, &drv_data->kbd_led,
> +						     &init_data);
>  		if (ret)
>  			return ret;
>  	}
>  
> -	/* Register hwmon */
> -	drv_data->hwmon_dev = devm_hwmon_device_register_with_info(&wdev->dev,
> -								   "bitland_mifs",
> -								   drv_data,
> -								   &laptop_chip_info,
> -								   NULL);
> -	if (IS_ERR(drv_data->hwmon_dev))
> -		return PTR_ERR(drv_data->hwmon_dev);
> -
> -	/* Register keyboard LED */
> -	drv_data->kbd_led.max_brightness = 3;
> -	drv_data->kbd_led.brightness_set_blocking = laptop_kbd_led_set;
> -	drv_data->kbd_led.brightness_get = laptop_kbd_led_get;
> -	drv_data->kbd_led.brightness = laptop_kbd_led_get(&drv_data->kbd_led);
> -	drv_data->kbd_led.flags = LED_CORE_SUSPENDRESUME |
> -				  LED_BRIGHT_HW_CHANGED |
> -				  LED_REJECT_NAME_CONFLICT;
> -	ret = devm_led_classdev_register_ext(&wdev->dev, &drv_data->kbd_led, &init_data);
> -	if (ret)
> -		return ret;
> -
>  	drv_data->notifier.notifier_call = bitland_notifier_callback;
>  	return devm_blocking_notifier_chain_register(&wdev->dev,
>  						     &bitland_notifier_list,
> 
> -- 
> 2.98.0
> 
> 
