Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797255432;
	b=Ag2BF7X4t79IxDF99T7dlrD3upn/21dbWU2OE84F+xeJDdEPWrb0sxWL1S7HwJEIzL46
	 JQbAp+1/O7ADLa9Tz++x3CGZ1NvIWO6j/WO/GhbAWg4F8zsTFYdxhtjHi5ZbLvdeMRt0b
	 KKUP6/VP1JONDkLx6ovLzFy2apM2SJF9A8G0Ev1PmCaVhyEIu/r7w4lk60659q/+iYsFM
	 xOASXymChzzTvX3Ip6kOa8UDXEjS/V+WXcBYZMUl1Do83AG1QW4431W0++5nrXmPGQmet
	 B7LlgRYQVPGqkZ22wo1qVYaTqzpNFjog6Ij5ih6h6qHFOSMXJg1Ulamk5yI93lQadWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797255432;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=YszPIrDcV6y1AKYna91r4/l8lrbse3xTHdm62OaDfNc=;
	b=Wdp7MdQm1o97ehk0/yOrNcqfAGxNOsdJFhNNf08msD+GXh8WosJvireAZKYTAiXEmVeq
	 llIpGYaOEuJJWaI9EehTQwdwqyjiDRZNqtSQfflHcY+P+DpeiBmjX5obS5uD11teL+G/L
	 9Z2hg9wbBg+t1hCanNKffiwZfF2KUUEaRJlrSlIe1nqyiRuVn07hUdtGTZCqpDCGmob58
	 OKdG+fODOlAMTSbMzJlPOh29aC9GmvWcvVbT4qPUERhJfnwxMlR1Jra4XdOj61jpdJHTv
	 zRUTUKJFnOYkqRLQR/boFQYZwBTOsRVDEhnoIt46/fnZPvm+qaruh2c8Mmu+kco9JQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WkMIg3pd;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C273B606A330;
	Mon, 14 Dec 2026 13:37:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C273B606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WkMIg3pd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797255432; x=1828791432;
  h=from:to:cc:in-reply-to:references:subject:message-id:
   date:mime-version:content-transfer-encoding;
  bh=r0MVXkenlpEeZ8v9uQICG3RsqawrmMINo827NByfjvA=;
  b=WkMIg3pdq+hZNBbUhExYUZlYSd3ycY11WeyT5v4AHazt5GE02rvpFBuh
   Dj4eeO48CDVqYa5o/1AqJKUOBNmZL9JvwfdBIUJuZhZYMmXs+fE3RYEca
   zviDWd0G2snRHhey7uptLKLppM9yklzc77/2v27oku4nAzfhOdt47gtQP
   0ufOeml9zBYmGF+gRAMb5c7zpETNLz4R4+Cr80E7JuPYoVC1Sg5vrEwC7
   LMQatsz7VcGIGXMufE3an21cjbq8A3zfuLdvHske1a1CTxZO7mU5b+Qj0
   fofjhxM3SXEMHdnGIUUes7D5mLpBc8fuo1QJZKHvXXpyd1loMLenJLooZ
   Q==;
X-CSE-ConnectionGUID: h7u47d/OTMq/b10r4R7s4Q==
X-CSE-MsgGUID: +w/uffzpTbujP0IGz9Lhew==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="130325"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="130325"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 05:37:09 -0800
X-CSE-ConnectionGUID: UrIbXpdaR0Wn/06/rdfPBA==
X-CSE-MsgGUID: RAs5kuwATAGYeEdVmBvomg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="16578489"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.177])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 05:37:06 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: platform-driver-x86@vger.kernel.org, 
 Joshua Grisham <josh@joshuagrisham.com>, Leonard Lausen <leonard@lausen.nl>
Cc: Hans de Goede <hansg@kernel.org>, linux-kernel@vger.kernel.org
In-Reply-To: <20261019145123.46430-2-leonard@lausen.nl>
References: <20261019145123.46430-2-leonard@lausen.nl>
Subject: Re: [PATCH] platform/x86: samsung-galaxybook: Ignore ACPI
 notification 0x71
Message-Id: <179725542154.15050.1886851114651801156.b4-ty@b4>
Date: Mon, 14 Dec 2026 15:37:01 +0200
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

On Mon, 19 Oct 2026 16:51:20 +0200, Leonard Lausen wrote:

> The embedded controller on the Samsung Galaxy Book 930XDB emits ACPI
> notification 0x71 repeatedly while resuming from s2idle. The driver
> does not recognize it and logs a warning for every occurrence.
> 
> Inspection of Samsung System Support Service 1.5.6800.0, which targets
> SAM0428 devices, found that notification 0x71 is left unmapped.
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
[1/1] platform/x86: samsung-galaxybook: Ignore ACPI notification 0x71
      commit: 8b2254db87a8c4d79203178e9ca3ce8acf24a27a

--
 i.

