Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796409818;
	b=YwpTnyxuy4Zvo0YHHneDa64Z9EUT7PgSYDNONrWC1H5tsf3eLzh346ZPYu0nf5FtlFJq
	 0Om1VLp6zq0KWsvF6EXxNkqbtV0RP8/Lk5XvnkGA/wPqip3GKmjPaynftz8HlGMDgxJn6
	 pPU3ZbZO/dINZPiNNsIurAkMa7BJKK7gZgTFTh+oPdp775zQEwUofHdvP9rzWkbP4219S
	 f3H1Rf0IIYRxR4qaBorDRfUfH9Y5HCVakPMKn9vlsAnhZYmgTmcPy6hfiYxRXOo29OD1O
	 HXUUPnQQng0DGroxOYCz3L7oV3y03AWyckp6UhZXHgnFb91iLoK92KGbjBDXCStuDPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796409818;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=Si5Rxu8jpb0TOT/XkPqzWLeJVixP46XSMqZ7MvHCMTg=;
	b=YkuWiGgJzo18Z9bFCLVWvgPQI/4YnbDNXg+0FLKiq7piBTkGdjOUvAV64XEKZ/ntichq
	 w9//gYKrR7t+oEAeir/03U/8fnYbD6C4ojaaCrqgbeRrdkOPgptkNAgbDs+SVXRPJnxPp
	 LivKdvl7tADe58fJSKacN40KV4qqK2UJ2/4XdAx/RujfzaggpOsDhZ5fcKWTCMxBFwX3q
	 NhkRgewU8FdJivUpEVA//XPPOZPbchUTmV18d6u/8NnvVhreBIQAVgsMwDCJx+3pdGAvF
	 V7JMsqNvOApIN3AzuRsj8Kt7l3s37QCotwBqRct+9MgT/zLtQ4FCmB5jKmo2duTgBxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XoIKh418;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74DC0606A322
	for <platform-driver-x86@vger.kernel.org>; Fri,  4 Dec 2026 18:43:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74DC0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XoIKh418
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796409819; x=1827945819;
  h=from:to:cc:in-reply-to:references:subject:message-id:
   date:mime-version:content-transfer-encoding;
  bh=Si5Rxu8jpb0TOT/XkPqzWLeJVixP46XSMqZ7MvHCMTg=;
  b=XoIKh418dhpaq0WGM7ZSzPGZg9276XMwku9TfehqXGK2DMqKvW15yCkc
   nJcsjxfqTcoiDaWt/T/qI4OXlaAf/W8JFGEWVl++b9UXg4rJ0If6dkV/S
   EQVT2w1BQE6NZXb1wybe35rJMlOcXd6WL8gHKp5Gximl3r+UUDrZcc+XV
   mbNOLZUbb3rjLim7j/puP3EKrcPYkeKdkjU2RR72wtoZCVwSAiQvgqw8o
   5THp/4UFqWPK/LrgUEm7h7UJj4Qc+J5TpY37QY2WSnTue86G7VCRcnS+s
   2ZfRMf8MrXJpj1M7lTak+I3/kLtAT6oTIfqBqe1itsyofrQteumDVgK42
   g==;
X-CSE-ConnectionGUID: d3u6do3lTrSbtlz4Pax/2g==
X-CSE-MsgGUID: fu0K2GPiQYKc3QSP769TtQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5313164"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5313164"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 10:43:38 -0800
X-CSE-ConnectionGUID: 4fBUPiXTRYydzOOoMy54Zw==
X-CSE-MsgGUID: dfBtXbgNTdO8Q8JKAAYOmg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14045863"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.47])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 10:43:36 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: Hans de Goede <hansg@kernel.org>, 
 Artur Bakirov <darkonline.android@gmail.com>
Cc: platform-driver-x86@vger.kernel.org
In-Reply-To: <20261125100819.337-1-darkonline.android@gmail.com>
References: <20261125100819.337-1-darkonline.android@gmail.com>
Subject: Re: [PATCH] platform/x86: touchscreen_dmi: Add info for the Digma
 CITI 1804 tablet
Message-Id: <179640981164.24655.11613225958537363784.b4-ty@b4>
Date: Fri, 04 Dec 2026 20:43:31 +0200
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2

On Wed, 25 Nov 2026 14:08:19 +0400, Artur Bakirov wrote:

> Add touchscreen info for the Digma CITI 1804 (CS1069EW) tablet,
> an Intel Atom x5-Z8350 (Cherry Trail) tablet with a Silead MSSL1680
> touchscreen.
> 
> The firmware, extracted from the Windows driver of the tablet, is
> submitted to the gsl-firmware repository as gsl1680-digma-citi-1804.fw.
> The same settings were tested with the i2c_touchscreen_props kernel
> parameter on a 6.18 kernel: touch works across the whole panel and the
> Windows logo works as home button.
> 
> [...]

Thank you for your contribution, it has been applied to my local
review-ilpo-next branch. Note it will show up in the public
platform-drivers-x86/review-ilpo-next branch only once I've pushed my
local branch there, which might take a while.

FYI [if applicable to your patch], as per Linus' policy change, also
fixes are mostly routed through for-next unless the fix is for a
commit introduced in the most recent cycle or is clearly a regression
fix.

The list of commits applied:
[1/1] platform/x86: touchscreen_dmi: Add info for the Digma CITI 1804 tablet
      commit: b035ea85151f28d0445a24c54eb792d6d97eabd2

--
 i.

