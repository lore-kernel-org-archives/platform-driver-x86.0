Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797634273;
	b=FKaQwG58hCTdplSEeazJ8vXJEVONFLXKjGsgWHmvExGxr/dsKxFfad7TJ/6N8mAnpC7w
	 0hKI+3SsF2czrRUuA5jM1SqAZQyKp2wf2RfSDf3JzPF/wg9EGoBzOTpTDJNBAApC9zkKx
	 IsGDj9W7DeidWtE+ddlJcCKAmcVHBKPH+PDvJrQ5z44o8uqO25kN7N8yChoW1iIizioQS
	 GQM+OuPWi/93dsLxJ1I/4ue0ZV7XTX+G67nF/ybCIDBFKWJtKkJEQciaOId0KM9Lw92dy
	 vn9WBKHuXEpDDGidPdv35oPXjjHAxZns8FXxOvtvy8rHv6uiqyerdZoDIgIQkSed77w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797634273;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 Organization;
	bh=SG7UOxMdtrSmHZgoj9+oTyBDZy7FkOq19gTn9E02CJA=;
	b=tReMlutywfGN1UPmm5NUAH8BB6QhD/IOvs1/iTIRpWT70ZHhWEBEpEq2KoXVe8oo7GiZ
	 CfcHr2i64iaNO/ZFCPGYxPjiKoGytU+MZ1oQnpnsruak11bOGy9VEeHqfm1d7WEFm5S6B
	 E7NVsYaON1Ka/DYNYehjRZP/N4vBRIFoQ5vmZieYXPKNATUBa5JXG+O0pRoRhjnNb420X
	 4y5vUmMBS0dDim0eo7TrXTyKIoqnTHjRQncYmo6Ao5ZisamN6UmL8yKE88OEM1rDuDcF5
	 /3Gld4Or3O84AhOWt+fhO6Q5pNecNlb45ppjr0I1fFH0LaMcvYP2ub90BxqwJQYXqlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JL3URWpU;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 975DD606A32D;
	Fri, 18 Dec 2026 22:51:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 975DD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JL3URWpU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797634273; x=1829170273;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=SG7UOxMdtrSmHZgoj9+oTyBDZy7FkOq19gTn9E02CJA=;
  b=JL3URWpUw3zrFhyHRSqHD3hIuh9ZSBaq1H4M+ZSHOX6a1NlupHWMqwt3
   HTED8De0JJhixaFK8Cu7+hWxICS2WuyzDFW7wPG6stjvtmFd1Bcn2Dvc+
   5x9L7fcsssADo4U73M2GNMEchwLoVHAeXGJS7bAAIhXD4jjfHWgCutl7Z
   YlkDqerBaBMfbBCbMy+xdZasYdXKYrP7w25rS8efUNoN0NMTRyOIg+qbd
   PankkYdvCFYhjwJHYsBK585nxxzuG1cBRzN7ccDl7cp7V99j3vC8i9TMZ
   vytLOQ4amCO8To/p/YGRDApHMNJAT95P6LdHPMvMxDVb1AvEQgHikBT4+
   g==;
X-CSE-ConnectionGUID: C5ZEpcF9SbOyyK1T+6UOiw==
X-CSE-MsgGUID: JofjtSUmSAC0W9RMCGKGTw==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6689664"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6689664"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 14:51:08 -0800
X-CSE-ConnectionGUID: dMukZYAZTjiqMIZZoSSIqQ==
X-CSE-MsgGUID: iFrJqa34S7K2po9YeH6IvQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="18043985"
Received: from amilburn-desk.amilburn-desk (HELO localhost) ([10.245.244.193])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 14:51:06 -0800
Date: Sat, 19 Dec 2026 00:51:02 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Christoph =?iso-8859-1?Q?M=FCllner?= <christophm30@gmail.com>
Cc: Hans de Goede <hansg@kernel.org>,
	Ilpo =?iso-8859-1?Q?J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Ayman Bagabas <ayman.bagabas@gmail.com>,
	Eren =?iso-8859-1?Q?=D6zen?= <erenozen@protonmail.com>,
	Cian Ruane <cian.ruane1@gmail.com>,
	Denis Yakovlev <denis@mfthesun.ru>,
	Fuwei Xie <12313607@mail.sustech.edu.cn>,
	platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/6] platform/x86: huawei-wmi: List the features one
 per line in Kconfig
Message-ID: <ayW41g3juRSm84mU@ashevche-desk.local>
References: <20261217194236.15777-1-christophm30@gmail.com>
 <20261217194236.15777-2-christophm30@gmail.com>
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
In-Reply-To: <20261217194236.15777-2-christophm30@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Thu, Dec 17, 2026 at 08:42:31PM +0100, Christoph Müllner wrote:
> The help text of HUAWEI_WMI lists the supported features in a sentence,
> which has to be reflowed for every new feature. Turn it into a list with
> one feature per line.
> 
> While at it, add the keyboard backlight, which is supported since commit
> 9568b9489f9d ("platform/x86: huawei-wmi: Add keyboard backlight support").

Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>

-- 
With Best Regards,
Andy Shevchenko


