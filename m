Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261874;
	b=n5+SU61Gu9PUQ+b0MY7pILCoDA1x9K0w9SjrmYcPfOV37+LzGDO2iNe/zkgU0p6kDAEX
	 uQaYOQsIQSs13/E/adUUv/4dQUrV5TnlM7yQY2O7WEAx8q3gjynrCxPZhaA1DPg6J2MUO
	 +/p+6PTbSe22hJ3TPuE6oKLd9xTPiQgSoOvsz8gQLQBrl9kSF1LXozpTA2rHuCIHuRIsf
	 91FVG83CQdyIo7wdQB4cxTKCVdcfRz3ux7+dTiYSppvzgCP9wwvP0169G/dNs83zpIKbM
	 wSFso6p5bql84oNwTIwKr9EVLZfZlhX9ipYeP7POxpeH9jM3ohFYfqZcWvratlKP1MA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261874;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:To:cc:
	 Subject:In-Reply-To:Message-ID:References:MIME-Version:Content-Type;
	bh=PmQq+1v+lXJE0wC288q4hXahqplzdKMIoQ2+KC7rHBc=;
	b=IGZ/NwMQUYlwQ/GQsdQGo1otprawLaEDVcqhHc5lD7x4zdJ5AcfXxLPRP5r4OC2fKfKZ
	 kTftqzhTOhMqNyog+hhZS+x3yEZfHSq5n7QtWmul5+wgGrVDHos/jdv8LfjVqb3GKRyLv
	 c54abPB/spnRnpRBRp8RaZEavPkWVZiA1g7zreVVZ1uAqHEx3AilJPfRowrkQb8MxXKI8
	 g7tt74CRLjKFW+npn5bJDejqOJalbnH08Mm6i+Z1ClkaIUdatowM1DZtThdinYR5SuKCv
	 ASoLlt1u2s63G49Uu5CMF8DcINQrj9n14lvatE8yuhbPeZFCuM0I17QLJc6JYCGbp1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=R9qdRlrl;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19369606A31D
	for <platform-driver-x86@vger.kernel.org>; Mon, 14 Dec 2026 15:24:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19369606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=R9qdRlrl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797261874; x=1828797874;
  h=from:date:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=8qwhThWQOF0gkBCRhS3DKkndIPn8klJfPa9fvw0eU0c=;
  b=R9qdRlrl/RLISgxaKHS3fQKTevw9QUnUDLw6inwQpOYqwRBrN9Sa2UzW
   iwe5G+sbbr43txDp2s2nybwBHHOWG6eYy7TA1YqSyvxJQdbqyTMmw4ein
   EuJIvCHJwm0iQRtYKLU0y8tZKxfrRgrCKvwr5ABEDajHaXDb9BGWh7A0+
   KIt/7Liy/Mh6sCQzvjgqY8sZ6e5ulzphjKeYPBUUpSLdz6wYB5I89ABLR
   zKaLDENpGwo3+j7vJJc4VukQjpt6h5VBGYI4E3f8QjZpXJqGeCEyu4bfk
   5HxNVoEHTzJwpoOsvpkGXHCiCl+/ZbDHiosmmtuRVP+zr5Gx9r6P4C5Bu
   A==;
X-CSE-ConnectionGUID: RF4qNuvnRb+XwpY6GdjGHg==
X-CSE-MsgGUID: wumNVGkHSMOM1gpiIBAW5A==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="132502"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="132502"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 07:24:33 -0800
X-CSE-ConnectionGUID: kDTiY0wnRHu9WaUVxeFCxA==
X-CSE-MsgGUID: 8pu762acTgiV8Ms7lDTL0g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="16603293"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.177])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 07:24:31 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Date: Mon, 14 Dec 2026 17:24:28 +0200 (EET)
To: Do Yun Kim <dykim04162q@gmail.com>
cc: matan@svgalib.org, platform-driver-x86@vger.kernel.org, 
    Hans de Goede <hansg@kernel.org>
Subject: Re: [PATCH] platform/x86: lg-laptop: Advertise platform_profile
 interface
In-Reply-To: <20261128123235.77998-1-dykim04162Q@gmail.com>
Message-ID: <22e3eeb8-2aef-003b-83d8-83738faf6015@linux.intel.com>
References: <20261128123235.77998-1-dykim04162Q@gmail.com>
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

On Sat, 28 Nov 2026, Do Yun Kim wrote:

> Create a platform_profile device and wire it to the ACPI calls used by
> /sys/devices/platform/lg-laptop/fan_mode.
> 
> Also call platform_profile_notify() when fan_mode is written to.
> 
> Manage the device's lifetime manually instead of using devres. The
> device's parent needs to be the synthetic 'lg-laptop' device to match
> other drivers. Using devres here would remove the platform_profile device
> when the driver is unbound, and writing into fan_mode afterwards would
> trigger a use-after-free. (Or require extra tracking code)
> 
> Signed-off-by: Do Yun Kim <dykim04162Q@gmail.com>
> ---
>  .../admin-guide/laptops/lg-laptop.rst         |   8 ++
>  drivers/platform/x86/Kconfig                  |   1 +
>  drivers/platform/x86/lg-laptop.c              | 118 +++++++++++++++++-
>  3 files changed, 122 insertions(+), 5 deletions(-)
> 
> diff --git a/Documentation/admin-guide/laptops/lg-laptop.rst b/Documentation/admin-guide/laptops/lg-laptop.rst
> index c4dd534f91ed..554e2164209d 100644
> --- a/Documentation/admin-guide/laptops/lg-laptop.rst
> +++ b/Documentation/admin-guide/laptops/lg-laptop.rst
> @@ -51,6 +51,14 @@ Fan mode
>  Writing 0/1/2 to /sys/devices/platform/lg-laptop/fan_mode sets fan mode to
>  Optimal/Silent/Performance respectively.
>  
> +Fan mode is also exposed via the
> +Documentation/userspace-api/sysfs-platform_profile.rst interface at
> +/sys/devices/platform/lg-laptop/platform-profile:
> +
> +- "Optimal" maps to ``balanced``
> +- "Silent" maps to ``quiet``
> +- "Performance" maps to ``performance``
> +
>  
>  USB charge
>  ----------
> diff --git a/drivers/platform/x86/Kconfig b/drivers/platform/x86/Kconfig
> index 9ce384e0475e..a81bd0b3e25d 100644
> --- a/drivers/platform/x86/Kconfig
> +++ b/drivers/platform/x86/Kconfig
> @@ -806,6 +806,7 @@ config LG_LAPTOP
>  	select INPUT_SPARSEKMAP
>  	select NEW_LEDS
>  	select LEDS_CLASS
> +	select ACPI_PLATFORM_PROFILE
>  	help
>  	 This driver adds support for hotkeys as well as control of keyboard
>  	 backlight, battery maximum charge level and various other ACPI
> diff --git a/drivers/platform/x86/lg-laptop.c b/drivers/platform/x86/lg-laptop.c
> index 36ad1e269443..8b3a9a42ed1f 100644
> --- a/drivers/platform/x86/lg-laptop.c
> +++ b/drivers/platform/x86/lg-laptop.c
> @@ -23,6 +23,7 @@
>  #include <linux/limits.h>
>  #include <linux/module.h>
>  #include <linux/platform_device.h>
> +#include <linux/platform_profile.h>
>  #include <linux/string_choices.h>
>  #include <linux/types.h>
>  #include <linux/unaligned.h>
> @@ -75,6 +76,10 @@ MODULE_PARM_DESC(fw_debug, "Enable printing of firmware debug messages");
>  #define LG_OREP_INTERCEPT_WMI_EVENTS	4
>  #define LG_OREP_WAKE_ON_LAN		6
>  
> +#define LG_FAN_MODE_OPTIMAL     0
> +#define LG_FAN_MODE_SILENT      1
> +#define LG_FAN_MODE_PERFORMANCE 2
> +
>  #define SB_GGOV_METHOD  "\\_SB.GGOV"
>  #define GOV_TLED        0x2020008
>  #define WM_GET          1
> @@ -111,6 +116,7 @@ struct lg_wmab_buffer_result {
>  } __packed;
>  
>  static struct platform_device *pf_device;
> +static struct device *platform_profile_device;
>  
>  static int battery_limit_use_wmbb;
>  static bool kbd_backlight_available;
> @@ -341,6 +347,100 @@ static union acpi_object *lg_wmbb(struct device *dev, u32 method_id, u32 arg1, u
>  	return (union acpi_object *)buffer.pointer;
>  }
>  
> +static int fan_mode_set(struct device *dev, u32 mode)
> +{
> +	return lg_wmab_set(dev, WM_FAN_MODE, FIELD_PREP(FAN_MODE_LOWER, mode) |
> +			   FIELD_PREP(FAN_MODE_UPPER, mode));

This is misaligned (similarly wrong as it was in the original).

> +}
> +
> +static int fan_mode_get(struct device *dev, u32 *mode)
> +{
> +	u32 raw_mode;
> +	int ret;
> +
> +	ret = lg_wmab_get(dev, WM_FAN_MODE, &raw_mode);
> +
> +	if (ret < 0)

Please don't leave blank line between call and its error handling.

> +		return ret;
> +
> +	*mode = FIELD_GET(FAN_MODE_LOWER, raw_mode);
> +	return 0;
> +}
> +
> +static int lg_laptop_platform_profile_probe(void *drvdata, unsigned long *choices)
> +{
> +	set_bit(PLATFORM_PROFILE_BALANCED, choices);
> +	set_bit(PLATFORM_PROFILE_QUIET, choices);
> +	set_bit(PLATFORM_PROFILE_PERFORMANCE, choices);
> +
> +	return 0;
> +}
> +
> +static int lg_laptop_platform_profile_get(struct device *dev,
> +					  enum platform_profile_option *profile)
> +{
> +	u32 fan_mode;
> +	int ret;
> +
> +	ret = fan_mode_get(dev->parent, &fan_mode);
> +	if (ret < 0)
> +		return ret;
> +
> +	switch (fan_mode) {
> +	case LG_FAN_MODE_OPTIMAL:
> +		*profile = PLATFORM_PROFILE_BALANCED;
> +		break;
> +	case LG_FAN_MODE_SILENT:
> +		*profile = PLATFORM_PROFILE_QUIET;
> +		break;
> +	case LG_FAN_MODE_PERFORMANCE:
> +		*profile = PLATFORM_PROFILE_PERFORMANCE;
> +		break;
> +	default:
> +		dev_warn(dev, "unrecognized fan mode 0x%x\n", fan_mode);
> +		return -EOPNOTSUPP;
> +	}
> +
> +	return 0;
> +}
> +
> +static int lg_laptop_platform_profile_set(struct device *dev,
> +					  enum platform_profile_option profile)
> +{
> +	u32 fan_mode;
> +
> +	switch (profile) {
> +	case PLATFORM_PROFILE_BALANCED:
> +		fan_mode = LG_FAN_MODE_OPTIMAL;
> +		break;
> +	case PLATFORM_PROFILE_QUIET:
> +		fan_mode = LG_FAN_MODE_SILENT;
> +		break;
> +	case PLATFORM_PROFILE_PERFORMANCE:
> +		fan_mode = LG_FAN_MODE_PERFORMANCE;
> +		break;
> +	default:
> +		return -EOPNOTSUPP;
> +	}
> +
> +	return fan_mode_set(dev->parent, fan_mode);
> +}
> +
> +static const struct platform_profile_ops lg_laptop_platform_profile_ops = {
> +	.probe = lg_laptop_platform_profile_probe,
> +	.profile_get = lg_laptop_platform_profile_get,
> +	.profile_set = lg_laptop_platform_profile_set,
> +};
> +
> +static int lg_laptop_platform_profile_init(struct device *dev)
> +{
> +	platform_profile_device = platform_profile_register(dev,
> +			PLATFORM_NAME, NULL, &lg_laptop_platform_profile_ops);
> +
> +	return PTR_ERR_OR_ZERO(platform_profile_device);
> +}
> +
> +
>  static ssize_t fan_mode_store(struct device *dev,
>  			      struct device_attribute *attr,
>  			      const char *buffer, size_t count)
> @@ -354,11 +454,12 @@ static ssize_t fan_mode_store(struct device *dev,
>  	if (value >= 3)
>  		return -EINVAL;
>  
> -	ret = lg_wmab_set(dev, WM_FAN_MODE, FIELD_PREP(FAN_MODE_LOWER, value) |
> -			  FIELD_PREP(FAN_MODE_UPPER, value));
> +	ret = fan_mode_set(dev, value);
>  	if (ret < 0)
>  		return ret;
>  
> +	platform_profile_notify(platform_profile_device);
> +
>  	return count;
>  }
>  
> @@ -368,11 +469,11 @@ static ssize_t fan_mode_show(struct device *dev,
>  	u32 mode;
>  	int ret;
>  
> -	ret = lg_wmab_get(dev, WM_FAN_MODE, &mode);
> +	ret = fan_mode_get(dev, &mode);
>  	if (ret < 0)
>  		return ret;
>  
> -	return sysfs_emit(buffer, "%lu\n", FIELD_GET(FAN_MODE_LOWER, mode));
> +	return sysfs_emit(buffer, "%u\n", mode);
>  }
>  
>  static ssize_t usb_charge_store(struct device *dev,
> @@ -1049,14 +1150,20 @@ static int acpi_probe(struct platform_device *pdev)
>  	if (ret < 0)
>  		goto out_platform_device;
>  
> +	ret = lg_laptop_platform_profile_init(&pf_device->dev);
> +	if (ret < 0)
> +		goto out_platform_device;
> +
>  	ret = sysfs_create_group(&pf_device->dev.kobj, &dev_attribute_group);
>  	if (ret)
> -		goto out_platform_device;
> +		goto out_platform_profile_device;
>  
>  	battery_hook_register(&battery_hook);
>  
>  	return 0;
>  
> +out_platform_profile_device:
> +	platform_profile_remove(platform_profile_device);
>  out_platform_device:
>  	platform_device_unregister(pf_device);
>  out_platform_registered:
> @@ -1069,6 +1176,7 @@ static void acpi_remove(struct platform_device *pdev)
>  	sysfs_remove_group(&pf_device->dev.kobj, &dev_attribute_group);
>  
>  	battery_hook_unregister(&battery_hook);
> +	platform_profile_remove(platform_profile_device);
>  	platform_device_unregister(pf_device);
>  	pf_device = NULL;
>  	platform_driver_unregister(&pf_driver);
> 
> base-commit: c339f4010dea8b0d754f84ace70cd1b089878ef8
> 

-- 
 i.

