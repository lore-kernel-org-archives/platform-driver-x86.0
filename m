Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381826;
	b=GQVauKIOqjydPAf64yRJMPKW65pYPCcoMjZQY7Y+amRXuVGRq8knuCwXD5yi1E7jCNkj
	 i6YcAseOpBHMR0l1cL5Rnl5k3IscaCyIYhlAnDvn6LzmK1fymK3DpuWklUUWn86pOvARG
	 GjYxW+Acvari8ubjHuq0fIuWCLWWfEkDEiXpcD1uQTX4ERP9m7B8+bREplFKO0yVXg7RI
	 ZJ3w7lZBJpM1bNEnSi8ogdFi5bx9KtnEFZqauZ1/UBbh8FM305MowQWfnNotx2ytdEtJk
	 yiE19iI6fTZ9QCxlKsuEUuyBoxn2oiafMX9JDGGjIDptJjig3SiCJCGie9j6mWDb+pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381826;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 Organization;
	bh=V7PK3uZGbQrrSffUDYMqlJf5KCWCy7LcsAkjZrccx/w=;
	b=D+WXVXouOC9sbrrO6AZ4jEkUo8Km+/IDtCOLOB+pL/8bzkikc5WrnMrnPtGD/2nGvVqC
	 9xb+PQ9ren2K/eFw7l+Qy0CyiYFEYZDSXJw6aZuNKyelLywlZPvRCCICsqK2U0BaqnMIf
	 PwbsEvSiXizNGWaNYZvsh166bhGSUq5C+vReBVfBnOphZMxACugesNEoDDRGuM2jjN8Qt
	 HBvvcQPuVxfOQNqWoiJjyun2BCzpxpuAvHi/auLsgF/u621bDg/AcixWyB6zRvun3xMaQ
	 3FB5SdnuSive5TiwiQ+aW1vO4cDq6tGHLXbbUSqgfk8IW8yMzQNJ1GJDAoDBOMH7GPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hlIP8t40;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59CBB606A31D;
	Wed, 16 Dec 2026 00:43:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59CBB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hlIP8t40
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797381826; x=1828917826;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=V7PK3uZGbQrrSffUDYMqlJf5KCWCy7LcsAkjZrccx/w=;
  b=hlIP8t403VgWlaJsxWrfcwU7WumP54BThJOCMEAFu8/pwECp9H3YAFRH
   v7hjC/+k11JP2E53gY4qUHhYV+zvmWk2ZlQBpVnabI7s+N+aaJVbVr96C
   3StzIEKc0T4FL3Ywve9SCGkArEOt3ESA/mXfLP+E7kKqYbkdqu27iyOe4
   qwLewlTZZI4Cqv2I1qDwRQtJ70Ix0nDstgXUxWzNVW5b2Aao+MZqOR+xU
   Y4bV8FPILfFt2jXpWsw/0qDoPeREXuMC2Td41Yny/7eKsCrwmgTI47Scn
   JM8WRh41xfkBkKtxFDnQqyGZ3XrYjfIcVCySuoDA1kHKI288g/u/QVxlN
   g==;
X-CSE-ConnectionGUID: X2GIlqNETfeLUA7aDELd9g==
X-CSE-MsgGUID: 0Zh14A6xRIyntg7IOhVBMw==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6494240"
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="6494240"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 16:43:46 -0800
X-CSE-ConnectionGUID: c7Pmtyw5Q32Un1QE9cp9MQ==
X-CSE-MsgGUID: vWgs+hwDQdewdn3Oju8kVA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="17124403"
Received: from ettammin-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.244.129])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 16:43:44 -0800
Date: Wed, 16 Dec 2026 02:43:41 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Christoph =?iso-8859-1?Q?M=FCllner?= <christophm30@gmail.com>
Cc: Hans de Goede <hansg@kernel.org>,
	Ilpo =?iso-8859-1?Q?J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Ayman Bagabas <ayman.bagabas@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>,
	platform-driver-x86@vger.kernel.org, linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 4/5] platform/x86: huawei-wmi: Add platform profile
 support for MateBook 16s
Message-ID: <ayHevR9c-QwXJVWr@ashevche-desk.local>
References: <20261215232341.2420890-1-christophm30@gmail.com>
 <20261215232341.2420890-5-christophm30@gmail.com>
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
In-Reply-To: <20261215232341.2420890-5-christophm30@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Wed, Dec 16, 2026 at 12:23:40AM +0100, Christoph Müllner wrote:
> The Huawei MateBook 16s (CREF-XX) has a turbo mode, which is toggled by
> the EC when Fn+P is pressed. It can also be controlled with the WMI
> commands 0x0e04 (get) and 0x0f04 (set).
> 
> In turbo mode the EC cools more aggressively. Under full load on the
> tested machine the fans ran at about 4200 instead of 3000 rpm, and the
> CPU stayed at 77 instead of 83 degrees Celsius. The sustained CPU power
> was 45 W in both modes.
> 
> Register a platform profile with the choices balanced and performance.
> The EC sends the WMI events 0x2a0 and 0x2a1 when the mode has changed, so
> use them to notify user space.
> 
> The turbo mode is not available on battery. There the EC refuses any
> change of the mode and sends the event 0x2a6. So return -EBUSY in this
> case, and ignore the event.
> 
> The EC also turns the turbo mode off when the system is suspended, and
> reports this with the event 0x2a0. The driver doesn't restore the mode on
> resume, so the profile is balanced then, until user space sets it again.

...

>  	help
>  	  This driver provides support for Huawei WMI hotkeys, battery charge
> -	  control, fn-lock, mic-mute LED, keyboard backlight, fan speeds, and
> -	  other extra features.
> +	  control, fn-lock, mic-mute LED, keyboard backlight, fan speeds,
> +	  platform profile, and other extra features.

Same comment as per previous patch.

>  	  To compile this driver as a module, choose M here: the module
>  	  will be called huawei-wmi.

...

> struct quirk_entry {

>  	bool battery_off_stale;
>  	bool kbd_backlight;
>  	bool fans;
> +	bool platform_profile;

Same comment as per previous patch.

>  };

...

> +enum {
> +	TURBO_OFF	= 0,
> +	TURBO_ON	= 1,
> +};

Do we really need this?

...

> +static int huawei_wmi_platform_profile_get(struct device *dev,
> +					   enum platform_profile_option *profile)
> +{
> +	u8 ret[0x100] = { 0 };

Same comment as per previous patch.

> +	int err;
> +
> +	err = huawei_wmi_cmd(TURBO_GET, ret, sizeof(ret));
> +	if (err)
> +		return err;
> +
> +	switch (ret[1]) {
> +	case TURBO_OFF:
> +		*profile = PLATFORM_PROFILE_BALANCED;
> +		return 0;
> +	case TURBO_ON:
> +		*profile = PLATFORM_PROFILE_PERFORMANCE;
> +		return 0;
> +	default:
> +		return -EINVAL;
> +	}
> +}

...

> +	if (code == TURBO_EVENT_OFF || code == TURBO_EVENT_ON) {

> +		struct device *ppdev = READ_ONCE(huawei_wmi->ppdev);
> +
> +		if (ppdev) {

This is prone to mistakes in the future and in general harder to maintain.
When you assign something that is going to be validated, don't do it inside
definition block.

		struct device *ppdev;

		ppdev = READ_ONCE(huawei_wmi->ppdev);
		if (ppdev) {

> +			platform_profile_notify(ppdev);
> +			return;
> +		}
> +	}

-- 
With Best Regards,
Andy Shevchenko


