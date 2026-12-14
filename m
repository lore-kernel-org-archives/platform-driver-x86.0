Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797247353;
	b=bt8q0t6YnaI4ddPtapoe9ioYoedJZaADMfwqcJStrut8xxZay7zNRyoctlix0aI8dgne
	 msPnTSMudwnC4BBk82x4KKega0JRg+8h96xA96oKmXFHRu2UYYiIBPdvSg0a+4JI0VUIP
	 JmmpvuIc0NMpaaofTjJDR+S5LWhJVWO+RIKRHDLcAstD3OcogbotlV61JlGpitpEp6nmM
	 1AZFKSTeO88UNyT4TAIM7mcRzFOuxVBLjvwQ8udXQe849c7fa2aAT5SrXHGALqDKu1w5Z
	 /sfGi9cshenesGEYIU0TB6nmiHZNPAU2G9KleKGvg4Nj73/RcK0S/6DKl1OnD1p4W7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247353;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:To:cc:
	 Subject:In-Reply-To:Message-ID:References:MIME-Version:Content-Type;
	bh=26nXYpBo5j0NfLN+ZdUqq3bZUvjIRfYnvz/XJFpccYY=;
	b=NSDeUcI46nv2/AE28iX9UWyTOO81JGONUYkvDeacbwNPhecVEmX5RCK/UvtWd1VsYiB+
	 Yv97ntINbiWWp4DfYTqdGie0pAB0HuuVNIFC7NXcygako4BmJnK3X3rghe2bFqLh91o3+
	 Mw4cdp1oOVhetAQ4jLERz7pUfyCxDb/7AMYqOJ7RhwAR5kOZDOvlE/SCvCDB+CBaeBHNa
	 uaopY6EUTTHr+HGkO43pZ2dOGSni+WvsC3b69pLz+moqvao1U3wvOMSpo+HZtRkWdUUkn
	 IdEJC4OqajzypNj8XFrgZCBM1eNPo355Qg/cuHyzdeTEq9RIxGK+0qegwkM5xjvPemQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Sm2n+czv;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AEFE606A68D
	for <platform-driver-x86@vger.kernel.org>; Mon, 14 Dec 2026 11:22:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AEFE606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Sm2n+czv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797247353; x=1828783353;
  h=from:date:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=26nXYpBo5j0NfLN+ZdUqq3bZUvjIRfYnvz/XJFpccYY=;
  b=Sm2n+czviXtuT/tGWROVUjcvMALxZk3H4ztND8SWSUYurapviCBAvxKc
   z96vstZlClAfBTLVIFMgAdRWPmC8MSC+5dsqYmKVfQWBJLVH/0SyonavO
   NnUTRYkPpm9Nwbqsk2U9JDRG6JWkVqWp9drDwuHZ74rA/mm3Ilr0jKdFP
   k+SnAciquC0LJgRLYJbY/znhPXhSx6iCuQn6seJCGFTnOUrr+2SicqcXa
   RLfRKgnfLm1FR58NsZz5rYK3caKIalgGH7oHZ7XeYKnvjiGTgA/jPbLj4
   wG39FPyJPNJkllSsz1hbS0bthh1F8NaldJ0KICI6RD45DhnQKWgcXMqny
   A==;
X-CSE-ConnectionGUID: eMX8Fw2wQhOH3+7L2AKMCg==
X-CSE-MsgGUID: Awjj4kk+QcSEt1hvxqHJNw==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6121826"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6121826"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 03:22:33 -0800
X-CSE-ConnectionGUID: Cja8lTq3QZSxtBE+RVzgYQ==
X-CSE-MsgGUID: FAXalhWgTNO/7rochnJumQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="16421799"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.177])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 03:22:30 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Date: Mon, 14 Dec 2026 13:22:26 +0200 (EET)
To: Armin Wolf <W_Armin@gmx.de>
cc: Hans de Goede <hansg@kernel.org>, Dell.Client.Kernel@dell.com, 
    platform-driver-x86@vger.kernel.org
Subject: Re: [PATCH] platform/x86: dell-privacy: Fix Kconfig dependencies
In-Reply-To: <20261211212241.294067-1-W_Armin@gmx.de>
Message-ID: <aac2f2c7-edd0-0ac7-e0d8-32ae362515d2@linux.intel.com>
References: <20261211212241.294067-1-W_Armin@gmx.de>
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

On Fri, 11 Dec 2026, Armin Wolf wrote:

> The dell-wmi-privacy driver registers a LED class device, so
> CONFIG_LEDS_CLASS needs to be reachable. Also select
> CONFIG_LEDS_TRIGGERS to ensure that the trigger interface for
> the audio-micmute trigger exists.
> 
> Fixes: 2cee4d0c82c0 ("platform/x86: remove obsolete calls to ledtrig_audio_get")
> Reported-by: kernel test robot <lkp@intel.com>
> Closes: https://lore.kernel.org/oe-kbuild-all/20261209140907.TmmboDVr-lkp@intel.com/
> Signed-off-by: Armin Wolf <W_Armin@gmx.de>
> ---
>  drivers/platform/x86/dell/Kconfig | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/drivers/platform/x86/dell/Kconfig b/drivers/platform/x86/dell/Kconfig
> index 9f0016056d7e..d135ad2830e2 100644
> --- a/drivers/platform/x86/dell/Kconfig
> +++ b/drivers/platform/x86/dell/Kconfig
> @@ -218,6 +218,8 @@ config DELL_WMI_PRIVACY
>  	bool "Dell WMI Hardware Privacy Support"
>  	depends on DELL_WMI
>  	depends on ACPI_EC
> +	depends on LEDS_CLASS
> +	select LEDS_TRIGGERS
>  	help
>  	  This option adds integration with the "Dell Hardware Privacy"
>  	  feature of Dell laptops to the dell-wmi driver.

sashiko says this is still broken.

-- 
 i.

