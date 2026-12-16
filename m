Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381329;
	b=RDE2olShTDuym0i4YfyzYO5KAe0vVhU6whSvn1UeNmTXvQIkqnGgkUrswUOaz17C40W8
	 a/8KMfJML/XeqaPnsv+4NN2WS6XeugzzdtQSylS3OCQf3O7dcJO8WcscORpPo1eq2/wBT
	 8Tb0x6ciPRCeeGVkKxBWb+9Uzpq5NitTxRHPwGeFwDMb8bZo2TuhICkJVkkEWHQHVbPh9
	 GxOb68MLQuiHLCSg6LaH81HrVvPCWKyupXG/e3URkMkScYUvQeMFemswyGWNPUEusLwOP
	 16PVv3O4GmbqQXnDbDT5lxKJ+Y3uDonOPy2fS+LCz2Bz3fOV5p4Tn+yEuxEyVt59Ezg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381329;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 Organization;
	bh=WHecXn9QM1WggUwlCiKpXF2z90QlwDIBC64WpC2xd7o=;
	b=BNJCvIjt6Nsx+WsURdvSq7724jlgzeeWgdZGDSWFVJbfCh7zKfjoHs/Z9tVSAD/p+aji
	 PubWDz9ZuNuQVZr3zTJQOyKtZNbuFuIVfuZAkjEuA2Rsbm3CQfIdwbt0AM7T8qsMFTSuf
	 zk6eVcjjftlsFAC5T1Ox+w2HzGhr3GYPEPgMmHspSrtyqMSipsd5DdJGxUXMDLBol7l47
	 0LnQ+sx/9LcloN1G6I7k2uT3ylyrClWLgVMeGwu5M2DMviFNh2L2ZFv//+FeMynVeHNPP
	 y0IL7M3GKCUxejoWFDLhqzXja+xUabT8j+4JnIfYchx+ip5NPkCRFiKzLOrY1329rxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PpX8RboJ;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6831606A31D;
	Wed, 16 Dec 2026 00:35:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6831606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PpX8RboJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797381329; x=1828917329;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=WHecXn9QM1WggUwlCiKpXF2z90QlwDIBC64WpC2xd7o=;
  b=PpX8RboJXFQ2g2ydYcOcDyAm94qWh9ASQC/P/zClIYp5CCopT6SF8iAk
   ai9CkfOqgUuxX/DL1XglTPCs9nRVYxF+nW1WSBnMsRELBgSHgEp8qH4km
   OW1MBYjM5x4D2X5gmrhjaWO+Qm0e2yplTHfNq1gFltPnyoguVwKrmIqJx
   EfZNcGU+Z0yqAUFDLvwG020DinS8wkxlrgX804ZeaHDfcyHK96zD6Bx+W
   xUnW+vI2Zjhmiw0prDDQtL/eY+M0opNtbqtJ7TATdYzOTKETPmy18yyUX
   l0XRdTZvHV18Ro2MSja+70o6B/i5v1RUTyEHgLHW6ID7tq8oOkU7/NfEP
   w==;
X-CSE-ConnectionGUID: vYTZcSuXRjmG0NdoAtOw2A==
X-CSE-MsgGUID: ZODNIPRhSn6+Y6ncu2uZJQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6372781"
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="6372781"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 16:35:29 -0800
X-CSE-ConnectionGUID: 3Lhh7woQTb6BYoAkFxwnww==
X-CSE-MsgGUID: SZIfNDiqRzCgvmxqs+nmrg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="17125867"
Received: from ettammin-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.244.129])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 16:35:26 -0800
Date: Wed, 16 Dec 2026 02:35:24 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Christoph =?iso-8859-1?Q?M=FCllner?= <christophm30@gmail.com>
Cc: Hans de Goede <hansg@kernel.org>,
	Ilpo =?iso-8859-1?Q?J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Ayman Bagabas <ayman.bagabas@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>,
	platform-driver-x86@vger.kernel.org, linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/5] platform/x86: huawei-wmi: Add keyboard backlight
 support for MateBook 16s
Message-ID: <ayHczPljwCTkABL4@ashevche-desk.local>
References: <20261215232341.2420890-1-christophm30@gmail.com>
 <20261215232341.2420890-3-christophm30@gmail.com>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261215232341.2420890-3-christophm30@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Wed, Dec 16, 2026 at 12:23:38AM +0100, Christoph Müllner wrote:
> The keyboard backlight of the Huawei MateBook 16s (CREF-XX) has three
> levels, which the EC cycles through when Fn+F3 is pressed. There is no
> LED device for it so far, and the key ends up as an unknown scancode in
> atkbd.
> 
> Add an LED class device on top of the WMI commands 0x0602 (get level) and
> 0x0702 (set level). The EC uses the values 0, 2 and 4 for setting the
> level, but the level is returned in percent.
> 
> The EC doesn't send a WMI event when the level changes, so use an i8042
> filter for the scancodes of Fn+F3 and report the new level with
> led_classdev_notify_brightness_hw_changed(). This also gets rid of the
> atkbd warnings about the unknown key.
> 
> Limit this to the tested model.

...

> +	depends on SERIO_I8042 || SERIO_I8042=n

	depends on SERIO_I8042 if SERIO_I8042

...

>  	help
>  	  This driver provides support for Huawei WMI hotkeys, battery charge
> -	  control, fn-lock, mic-mute LED, and other extra features.
> +	  control, fn-lock, mic-mute LED, keyboard backlight, and other extra
> +	  features.

To make it scalable you can move to one item per line as a list

	  This driver provides support for the following and other extra
	  features:
	  - Huawei WMI hotkeys
	  - battery charge control
	  - fn-lock
	  - keyboard backlight
	  - mic-mute LED

>  	  To compile this driver as a module, choose M here: the module
>  	  will be called huawei-wmi.

...

> +#include <linux/workqueue.h>

+ blank line, while at it.

>  #include <acpi/battery.h>

...

> +static enum led_brightness huawei_wmi_kbd_backlight_get(struct led_classdev *led_cdev)
> +{
> +	u8 ret[0x100] = { 0 };

'0' is not needed.

> +	int err;
> +
> +	err = huawei_wmi_cmd(KBD_BACKLIGHT_GET, ret, sizeof(ret));
> +	if (err)
> +		return err;
> +
> +	/* The level is returned in percent: 0, 50 or 100 */
> +	return min(ret[2] / 50, KBD_BACKLIGHT_MAX);
> +}

...

> +static bool huawei_wmi_i8042_filter(unsigned char data, unsigned char str,
> +				    struct serio *port, void *context)
> +{
> +	struct huawei_wmi *huawei = context;

> +	static bool extended;

I was almost about to comment the below conditional, but now I see it's static.
For better maintenance move it outside of the function and name in the global
namespace like huawei_wmi_i8042_extended.

> +
> +	if (str & I8042_STR_AUXDATA)
> +		return false;
> +
> +	if (data == 0xe0) {
> +		extended = true;
> +		return true;
> +	}

> +	if (!extended)
> +		return false;
> +
> +	extended = false;
> +
> +	switch (data) {
> +	case KBD_BACKLIGHT_KEYDOWN:
> +		return true;
> +	case KBD_BACKLIGHT_KEYUP:
> +		schedule_work(&huawei->kbd_hotkey_work);
> +		return true;
> +	default:
> +		/* Pass on the filtered 0xe0 before the current byte */
> +		serio_interrupt(port, 0xe0, 0);
> +		return false;
> +	}
> +}

-- 
With Best Regards,
Andy Shevchenko


