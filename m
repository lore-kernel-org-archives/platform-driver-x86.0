Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381571;
	b=WzOO7nc9VNxv39Jw+Itsflaz8eTdE7WV7694sL6S7Nan+KFEn71xTrfbD2don995A09f
	 00SwYeFiSaxPXmcw9Y0q3kexHlJVFuBuDMeI1PDV146RNK0+35PGj0Rc8R42fFwylxukA
	 F0VTAlkCMMrRqHVp28kPwk43WIm0QJ64MQbePxwPiIa/giBpiCpHjiK5VSONy/EKVVq4n
	 1FeNi2Ts1EsXm91WkOPecp3RXPnuQKCvK5WHotujJnQNgaslZV/C40pOF3qdFumBj5Pw4
	 mXW2JVh7PmAq7eHWE7evOAWlqKHm9uF/ctlK5KIzLybhwRWZtxQWDWDTo6WCsOqmFAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381571;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 Organization;
	bh=a5ujlQxzh/IzmD2IQu4KYvY90XGU88oGHwNQZHyw3iY=;
	b=1N7WjO+iORY8rnWX9+mHI3GbRFg5Yh9Ge6tzhUZl75rlxqm+JuCQC+0wSLpDIKVE2aw6
	 CW7Yqc0Wj0pbamwUu41bab6f82cnJXy1aggkPHGZJXwO9AVC0Ln+ha7Pk0Lsa6v8UdESZ
	 oBPfZkBwsNLhSM5wwus9M/L95ZA8riKL9JUIXdLgA/Fq2hcZbvNiNkrRU1U5g/WKEC6+E
	 LS6A1PN7F3Nbnu5x0ptdbekJ5kdbwI7bPr942IANbNUrLRWVm2FPL+aV9P6v9ekLuQlWx
	 GXg+QXgb6xgSxW+wnA22408thfDLlTLTmhtkhYhk++3Bo86Ucjot93NGpDspgNDE2NA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XDQl4FhS;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDCEE606A31F;
	Wed, 16 Dec 2026 00:39:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDCEE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XDQl4FhS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797381572; x=1828917572;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=a5ujlQxzh/IzmD2IQu4KYvY90XGU88oGHwNQZHyw3iY=;
  b=XDQl4FhSDaZAlCli8NqwVqtQ/8uhx5BfHLZJHTPaVlzEOd+xYFSd9F8J
   Guf9j7qshqm4Dy4WA5ZvIDCU3Rgr/bd27IPX7UmL6sJbVIWbTDL84pV/R
   +GibvYu+QKs5gqYDSSBS9Z9Ahzmx0hNCJdYgyLy7kUc+uy48KuvMxJ9BK
   f9NacnOM9qrE4ti9BUs0e0MeW3vrahq6wvR92HdBao3xP5IyeyVlPKr2z
   Cg+AJ5KITshNvNjH1+9V/nUU33TzhZssFAuQFMwDp6lUkuQtn84Wd9GYE
   yTLXycZ+oQyTGQoJzVFG4BaC4m+BDbhGfD/eerfpK3ZL7Y2Pdm+oINzr5
   w==;
X-CSE-ConnectionGUID: zklw5aALTEes7ovMxzO4Fg==
X-CSE-MsgGUID: xsKkzWeLSyKf0ffmQ9hpyw==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6351601"
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="6351601"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 16:39:31 -0800
X-CSE-ConnectionGUID: 0cqCTZGlSheVCMyLQ0QpSA==
X-CSE-MsgGUID: ED9KVHAtT/K8QkWI6tT3FA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="17338784"
Received: from ettammin-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.244.129])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 16:39:29 -0800
Date: Wed, 16 Dec 2026 02:39:25 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Christoph =?iso-8859-1?Q?M=FCllner?= <christophm30@gmail.com>
Cc: Hans de Goede <hansg@kernel.org>,
	Ilpo =?iso-8859-1?Q?J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Ayman Bagabas <ayman.bagabas@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>,
	platform-driver-x86@vger.kernel.org, linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 3/5] platform/x86: huawei-wmi: Add fan speed support for
 MateBook 16s
Message-ID: <ayHdvWe3uxxmsCiP@ashevche-desk.local>
References: <20261215232341.2420890-1-christophm30@gmail.com>
 <20261215232341.2420890-4-christophm30@gmail.com>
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
In-Reply-To: <20261215232341.2420890-4-christophm30@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Wed, Dec 16, 2026 at 12:23:39AM +0100, Christoph Müllner wrote:
> The Huawei MateBook 16s (CREF-XX) has two fans, but the ACPI fan device
> reports the speed of the first one only. The speeds of both can be read
> with the WMI command 0x0802, so add a hwmon device for them.

...

> +	depends on HWMON || HWMON=n

	depends on HWMON if HWMON

...

>  	  This driver provides support for Huawei WMI hotkeys, battery charge
> -	  control, fn-lock, mic-mute LED, keyboard backlight, and other extra
> -	  features.
> +	  control, fn-lock, mic-mute LED, keyboard backlight, fan speeds, and
> +	  other extra features.

You see, it's better to make it scalable beforehand. Even you can do that in
a separate patch, so the previous one and this one get much cleaner in this
hunk.

>  	  To compile this driver as a module, choose M here: the module
>  	  will be called huawei-wmi.

...

> struct quirk_entry {

>  	bool report_brightness;
>  	bool battery_off_stale;
>  	bool kbd_backlight;
> +	bool fans;

If this is kept under the same lock or never modified, you can switch to
bitfield with saving a few bytes,

	bool report_brightness:1;
	bool battery_off_stale:1;
	bool kbd_backlight:1;
	bool fans:1;

But I understand that you haven't touched some of these...

>  };

...

> +static int huawei_wmi_hwmon_read(struct device *dev, enum hwmon_sensor_types type,
> +				 u32 attr, int channel, long *val)
> +{
> +	union hwmi_arg arg;
> +	u8 ret[0x100] = { 0 };

'0' is redundant.

> +	u16 speed;
> +	int err;
> +
> +	arg.cmd = FAN_SPEED_GET;
> +	arg.args[2] = channel;
> +
> +	err = huawei_wmi_cmd(arg.cmd, ret, sizeof(ret));
> +	if (err)
> +		return err;
> +
> +	speed = get_unaligned_le16(&ret[1]);
> +	if (speed == FAN_SPEED_INVALID)
> +		return -ENODATA;
> +
> +	*val = speed;
> +
> +	return 0;
> +}

-- 
With Best Regards,
Andy Shevchenko


