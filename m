Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796691434;
	b=fidjnH1WPe6S3K28Ryjk8hpnH4PTj8ZQ0yfq8TTr+47JH6qejk8C5W4vtM+IcDfeNhM9
	 g9lh5euH5z86L+dnpu1UCcl65nZw9JeJIoQ5xUjg9Gyot1HsUl6fDlQZ32ie+NtnnrSbd
	 1xMIWHDiS4fexpWmp4swgy2wzI2fawKOQuKHW5m1kqSkM97hRqZHndEF83Yd6EomTrrq4
	 GdFoLy44W1DqacUvjUWaNbqfrBqdmrI+GcLgLBAbeXk1zNRTCcPv/YZCK7lExABQCrCxP
	 dh+5T35F7ZbD23wximXKJp+JtuIpq3TAgKzAMHQJff0ZWmUyZDd5x8MoPVDZLv7yFUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796691434;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=kalRxizKcBRGL32JQHkrsIbTg+HLNVTvkhQnuDxtoAc=;
	b=jEJWKw04YeMqWG9aIGbAtxmNgpgAtvUK5g//9TmwPrUWZ78XOSq+oFi8BjCT7YQTe7j9
	 9DtKaoYIfttzz92Ws+/q4SCdNsf+PujH8As5NhJX+6EoLmd3t0oW8ht1uuso+j315vs1U
	 TC6RJ52ZomO8v5O7QBzkJ4KWytRyEd0XAnt3/ckSynJ1ktx7rzmd4FEDHOHMci52dQ68Y
	 zoxQIx+l5+GpZIM1m9yGWLHc3nRdUkVPGOgBLpPjBccY/jN1FR+0c2X/EhLPxrxJ0PHIU
	 Buj1P0hDHLj8VxDaiaZH4TTz0ACoSr7o03EMtn0G9Sa8JRxlkEmrGW5PmHkuoOJSJxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lipYVlJG;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1352606A31D;
	Tue,  8 Dec 2026 00:57:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1352606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lipYVlJG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796691434; x=1828227434;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=kalRxizKcBRGL32JQHkrsIbTg+HLNVTvkhQnuDxtoAc=;
  b=lipYVlJGwoe2x3iqnj54ewxnk3ElApBHYs2/PTuWQkqygytmL8B2oCtb
   btBipp0HqrZ6zlmLIs5cePChy39OUqs8NmObbA4vTs6/bAcuF7IisEnhL
   Qw8S6n5dbTP6mNghxuJbp7JzkbsPSTN0yGBGxnPBr7h0JwWwQ69cp1cUc
   ODfNfnn4ji5Sv/uv45xqa0nLa7icOSfDQXJaIbo635kIAm2XBkmPI9kdQ
   N/2eqruB0yLOhE8Yj9lGYF3PULCCe0DWxFZPGkuK/ZIMW5h/u7HLbpB//
   gCcWILXviPICa6yrgqa+a7pwEjZYDf3K8S/BM/E5UJENnZr9pH2XeHFUn
   w==;
X-CSE-ConnectionGUID: gGWNyvSHRUSmfQtPIGDC5g==
X-CSE-MsgGUID: qxTYoD4aShO9D+P0aVrO/w==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5532506"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5532506"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 16:57:14 -0800
X-CSE-ConnectionGUID: ZyK7hy5FQ36qsOhhRym/ZA==
X-CSE-MsgGUID: 2i5ppdq2RGuj1Sqy0eGJCA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="14874243"
Received: from xpardee-mobl.amr.corp.intel.com (HELO [10.246.157.15]) ([10.246.157.15])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 16:57:13 -0800
Message-ID: <eb6167ad-796f-4867-8ce9-c5a7494e4eaa@linux.intel.com>
Date: Mon, 7 Dec 2026 16:57:12 -0800
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 0/3] platform/x86/intel/pmc: Disable ACPI PM timer
 during suspend on PTL
To: Tzung-Bi Shih <tzungbi@kernel.org>,
 Rajneesh Bhardwaj <irenic.rajneesh@gmail.com>,
 Hans de Goede <hansg@kernel.org>,
 =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 "Wysocki, Rafael J" <rafael.j.wysocki@intel.com>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org,
 tfiga@chromium.org
References: <20261119030117.3943303-1-tzungbi@kernel.org>
Content-Language: en-US
From: Xi Pardee <xi.pardee@linux.intel.com>
In-Reply-To: <20261119030117.3943303-1-tzungbi@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


Hi Tzung-Bi,

Since the series adds a hook to the ACPI PM timer clocksource 
suspend/resume path and touches include/linux/acpi_pmtmr.h, please Cc 
Rafael (added here), who may have other suggestions, and the clocksource 
maintainers on the next version. scripts/get_maintainer.pl on each patch 
will give you the full list.

I have also sent separate comments on patches 2 and 3.

Thanks,
Xi

On 11/18/2026 7:01 PM, Tzung-Bi Shih wrote:
> When the ACPI PM timer is enabled by firmware on Panther Lake to drive
> the wdat_wdt hardware watchdog, leaving it running during s2idle blocks
> S0i2.2 entry (keeping the SoC in S0i2.1).
>
> This series adds lockless support in intel_pmc_core to disable the ACPI
> PM timer during suspend and restore it on resume if it was previously
> enabled:
>
> - Patch 1 adds static inline stubs for the acpi_pm suspend/resume
>    callback helpers when CONFIG_X86_PM_TIMER is disabled.
>
> - Patch 2 adds generic opt-in support in intel_pmc_core via
>    struct pmc_reg_map.
>
> - Patch 3 opts Panther Lake in.
>
> Note on testing: Runtime s2idle testing was performed with
> CONFIG_X86_PM_TIMER=n (TSC clocksource).  The CONFIG_X86_PM_TIMER=y path
> has only been compile-tested.
>
> Regarding Wildcat Lake (WCL): I'm not sure whether WCL needs the same
> fix and don't have WCL hardware to verify it, so this series keeps the
> opt-in scoped to Panther Lake.  With Patch 2 in place, WCL can easily
> opt in via wcl_pcdn_reg_map if needed.
>
> ---
> v4:
> - Split into a 3-patch series.
> - Hook acpi_pmtmr_register_suspend_resume_callback() when
>    CONFIG_X86_PM_TIMER=y to preserve ordering vs. the acpi_pm clocksource.
> - Include S0i2.1/S0i2.2 residency evidence in Patch 3.
>
> v3: https://lore.kernel.org/all/20261112032040.930597-1-tzungbi@kernel.org
> - Rebase to next-20261111.
>
> v2: https://lore.kernel.org/all/20261016075416.3139759-1-tzungbi@kernel.org
> - Include <linux/bits.h> for BIT().
> - Rename ptl_set_acpi_pm_timer_on_suspend() -> ptl_set_acpi_pm_timer().
> - Update register values on separate lines.
>
> v1: https://lore.kernel.org/all/20261015035712.3604634-1-tzungbi@kernel.org
>
> Tzung-Bi Shih (3):
>    clocksource: acpi_pm: Add stubs for suspend/resume callback helpers
>    platform/x86/intel/pmc: Support disabling ACPI PM timer during suspend
>    platform/x86/intel/pmc: Disable ACPI PM timer during suspend on
>      Panther Lake
>
>   drivers/platform/x86/intel/pmc/core.c | 49 +++++++++++++++++++++++++++
>   drivers/platform/x86/intel/pmc/core.h | 11 ++++++
>   drivers/platform/x86/intel/pmc/ptl.c  |  2 ++
>   include/linux/acpi_pmtmr.h            |  5 +++
>   4 files changed, 67 insertions(+)
>
