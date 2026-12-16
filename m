Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797380934;
	b=Q8i0aiy8L42CdPvykxyP0fLhI366kC6hhVs5Fld/2hB66EZ6L3U6++dOcM8QQWyT/dmW
	 hinEBQx/5k3L1NO60NOAGSwUAmrz/buJUczsSbfcaD5oyjEJmoQB6E5FC4Ui4ZQ7/PK4p
	 Y+tdmBvFyRLwQSisOaRvoAYC04UVi5JWUSiq1GOXz2xwgcNL8VEAF66dzikG8sActSOxW
	 Dv00THN6cg5TizAYMX0yiKuulIxe46EzPNzLMLbAaEU4U0Hf9hGensgPEmFgpJPdVyCBz
	 vJ8l0oXd3tkSTVqa7q3YjSxRaMlmrCzyKeZBQzydF7kUWJJkMvg8a0ZmvMCBgRLYjyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797380934;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 Organization;
	bh=24g4xlq1k/l4Dngo89tQ+ZrwQx4spIIcUvsL4F/g3ck=;
	b=DiNBBr5s75qk5p2J5whkvmA0sEGrY83gCHlIZDtgHHe5obo/fqg9nGqRsKcWQqDVkPBn
	 rc3EGDwiNxjf2SlM6GW9hqn6uRE2hLXdX1IzFTn7cSxGkAJdilPAKxXBVE8Z8oBCiXotA
	 +1hD+yOx566X6Y7GVJj+j9le0ge7H/DTJM5tvsNj+cjEeiBzrso6y4dvnD2ILQTLnTNlU
	 kLugiyEkMvnUmbcHluzXE3OJ9QUpv2ZFiQoV+y4hWBWaV0ht7rUN9eW58vvjzyxDmQK61
	 2J5grxTX/dtIvskA1FbZ0upM+Q/i8/HxeT9eFZ8Wm9ITZlBXPBhvMu1rypUIm5jBiTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gWYIKPoN;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A269606A31D;
	Wed, 16 Dec 2026 00:28:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A269606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gWYIKPoN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797380933; x=1828916933;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=24g4xlq1k/l4Dngo89tQ+ZrwQx4spIIcUvsL4F/g3ck=;
  b=gWYIKPoNJzt377dYD7uweyN1xEezxzexcvOoLcd09pGTrPy5M4Tu5uk/
   CnZHUtQgZcs0FVHpOuURtxMa0sbSLLl3IVMh+1YJClfWmn9+MnIguJSWR
   2pfAQU8xbIWL2aIZArfG9gO7Bf/YMasSmALHLAvpM8Vk0TvaILXfvRx1T
   SnJL4JeD/4hG9SzARWVEber7BtInZrtbiLgVJudsM30f7VRt18KZnYzf9
   wYxaVPTHEk0P7yk9igVTHEpZQQ/C4+Qw6PELrJxElU8W4zP+tS2wyU/lJ
   vPH+xMH3EvS+R0+rWZKKsCMhAWNtnAaoQnEu1sHHZXjseEjwJfjrYwnmA
   A==;
X-CSE-ConnectionGUID: 3jdeIDLvSTSe0Z2spXAWjA==
X-CSE-MsgGUID: Hg2dwdGCRACt+TcznBsiCA==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6468236"
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="6468236"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 16:28:53 -0800
X-CSE-ConnectionGUID: G1eScKUIRZObHE5o04TtGg==
X-CSE-MsgGUID: ZECFBGiyQUGOBU4/Hj5naQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="18902032"
Received: from ettammin-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.244.129])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 16:28:51 -0800
Date: Wed, 16 Dec 2026 02:28:48 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Christoph =?iso-8859-1?Q?M=FCllner?= <christophm30@gmail.com>
Cc: Hans de Goede <hansg@kernel.org>,
	Ilpo =?iso-8859-1?Q?J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Ayman Bagabas <ayman.bagabas@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>,
	platform-driver-x86@vger.kernel.org, linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/5] platform/x86: huawei-wmi: Fix stale charge
 thresholds on MateBook 16s
Message-ID: <ayHbQPB2i-pf8jdt@ashevche-desk.local>
References: <20261215232341.2420890-1-christophm30@gmail.com>
 <20261215232341.2420890-2-christophm30@gmail.com>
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
In-Reply-To: <20261215232341.2420890-2-christophm30@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Wed, Dec 16, 2026 at 12:23:37AM +0100, Christoph Müllner wrote:
> On the Huawei MateBook 16s (CREF-XX), setting the charge thresholds to
> 0-100 turns off the battery protection, but the firmware keeps returning
> the previous values. So user space sees charge thresholds that are not in
> effect. E.g. UPower picks up the stale end threshold on startup and uses
> it the next time the battery protection is enabled.
> 
> This is what the battery_reset quirk is for, but that one doesn't help
> here, as the firmware silently ignores setting the thresholds to 0-0.
> 
> The values 0-99 are stored, so set these before turning off the battery
> protection, and report 0-99 as 0-100. This means that 0-99 can't be used
> as a limit any more, so treat it as "off", too. Also report 0-0 as 0-100,
> as this is returned when the thresholds have never been set.
> 
> Thresholds that became stale before this change can't be detected. They
> are reported until the battery protection is turned off again.

...

>  		.driver_data = &quirk_matebook_x
>  	},
> +	{
> +		.callback = dmi_matched,
> +		.ident = "Huawei MateBook 16s",
> +		.matches = {
> +			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "HUAWEI"),
> +			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "CREF-XX"),
> +		},
> +		.driver_data = &quirk_matebook_16s

Yes, I see that previous entries missed trailing comma here, but can you add in
your case?

> +	},

...

>  static int huawei_wmi_battery_get(int *start, int *end)
>  {
>  	u8 ret[0x100];
> -	int err, i;
> +	int err, i, s, e;

It's better not to mix semantically different variables. Since you touching
this, I would rather see

	u8 ret[0x100];
	int i, s, e;
	int err;

-- 
With Best Regards,
Andy Shevchenko


