Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796320284;
	b=eCYjAecN0RWjZvfldz5aVwgYJYV6qWLQMAt+ylnN5g5lTJz2s4Fr5Q0n3rp2j8mQ2WlI
	 OLtFA9pvxde4V7mavB8MP5+SN0TiSdd0za09wPafx4gRnS7YkBoo11Fov9B6dINiFY0p8
	 eEktLOITPmu5O2qUBvxlnFpq2BEQQOCLds1A4M62gV2kz/CffeKIR6GRF/TCbFf2vN9zw
	 NtoX/bU56FYrj/3/26dgr8vHqv4XlVaYi3QI6D2owGcKt4k+Y+A4nsAzsxdnVZVAbRdZd
	 e90RbHiqmo1Skzc6uLG7ZRQ8Cvld/COtDVyONt17tq5DHeJ3HcYWDEVxbXfU3cVMoSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796320284;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=WcxqXbRrH06wjrX2PdfcAH7fThj+euGdmZiWQ0Kes94=;
	b=z33aGNc8M0X623Pb5gM3y7XUR3gT2YRmmPtB3VRP5mG25Iz1wqcWjbbrPBDdjI37jexY
	 ZdkD4DkgqDrxrd/RIXasUrBoKhiV6TIRplHWtzyg1kagx9mxixxs0Z0LKe8MQUyeG/eaT
	 ad22/YAUTIrxcwuvmjyYCFx+2lyWw+s/SC3QBX+mTqdfAwXyKNAsur1CVFP8exS2Zx250
	 gBAGZEXv67fkZq2P+dF+Oaa3f442X1gZSpB7SJNYO9wIiibw7WvlpTGXsBksd9P6bcHd6
	 dfBBsuC/ix5bzGSkSeUlsYQgy9rGaGYN0jpkljYPm949/nYKWv0iMw3S77qHciqdESA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Gxh5wZKq;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A76F606A322;
	Thu,  3 Dec 2026 17:51:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A76F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Gxh5wZKq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796320284; x=1827856284;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=WcxqXbRrH06wjrX2PdfcAH7fThj+euGdmZiWQ0Kes94=;
  b=Gxh5wZKqhpBRaK/D3PcxQIquU75XO11PeotIskLoVBHYX/J5WX9amiyG
   fZ+P64R2y4+oZ+E3zGKc2KPU3eRU0shIOeiscjYwyg6lkvy+/m/dTnX+0
   wfgPCZAyzPmFg0629SZbpFjAqcICPkrgaiqROv06W6kVJ2MYNDzL3o5Da
   HHRpggwROBOUrUYb7j2qsokBlXneniU+pmZCmr+eVXoYjeWrZDxpPkaiT
   OD9mK04+a3FouHEuEOezICPVy0Z0GsEV2fXJFjsNItDjdYh/7fQ3jpYu1
   3TYp6Y1DEyNsURsE4LtgxPG/331uPzY0ILtUPBDYunG0d6sIjOLJg+b47
   Q==;
X-CSE-ConnectionGUID: pI2F2u/ITcm/PSFMQxplRg==
X-CSE-MsgGUID: /shFXJcQR4qf9nSh8VY94Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5308508"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5308508"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 09:51:23 -0800
X-CSE-ConnectionGUID: qugIH2TQT4SsBZo12o1WtQ==
X-CSE-MsgGUID: wLwC0IugQw6QiBcoy+IHHA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13941638"
Received: from inaky-mobl1.amr.corp.intel.com (HELO localhost) ([10.245.244.115])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 09:51:22 -0800
Date: Thu, 3 Dec 2026 19:51:19 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Ondrej Zary <linux@zary.sk>
Cc: Hans de Goede <hansg@kernel.org>,
	Ilpo =?iso-8859-1?Q?J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4] Introduce Synology x86 NAS LEDs driver
Message-ID: <axGsF6A2E2tyk8YJ@ashevche-desk.local>
References: <20261125144936.1967956-1-linux@zary.sk>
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
In-Reply-To: <20261125144936.1967956-1-linux@zary.sk>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Wed, Nov 25, 2026 at 03:47:34PM +0100, Ondrej Zary wrote:
> Add platform driver for Synology x86-based NAS devices to support HDD LEDs
> controlled by ICH9 GPIO pins.
> 
> Only DS411+II is supported for now (DS411+ should be the same except CPU).
> 
> Buttons and other LEDs are not supported by this driver because they're
> controlled by a PIC MCU (connected through serial port).

...

>  source "drivers/platform/x86/tuxedo/Kconfig"
>  
> +config SYNOLOGY_X86
> +	tristate "Synology x86 NAS LEDs driver"
> +	depends on DMI
> +	depends on GPIOLIB
> +	depends on LPC_ICH
> +	depends on GPIO_ICH
> +	depends on LEDS_CLASS
> +	depends on PCI
> +	select LEDS_GPIO
> +	help
> +	  This driver provides support for the HDD LEDs on Synology x86 NAS
> +	  devices.
> +
> +	  To compile this driver as a module, choose M here: the module
> +	  will be called synology-x86.

Here and in the Makefile find a better place. The idea was to keep the blocks
ordered by vendor, somebody started doing that wrong and now several records
are misplaced.

>  endif # X86_PLATFORM_DEVICES

Other than that LGTM now. Assuming above being addressed

Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>

-- 
With Best Regards,
Andy Shevchenko


