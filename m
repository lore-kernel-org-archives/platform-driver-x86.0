Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796409842;
	b=txquZKluS116yAWkY+VFwozxrhqpwrUL/dDMzAp30W8ba8+mFbFgs7HCubsEfQZUZ+6J
	 WQsn0jwBbpxEnVo3zK1WUtvUs/tswDfQGThGkry6ekQVIgh02+34Sv23YggUrZkSt8RM2
	 kjyQyGO+R1Z1nNHtIUbD3lYWJkl/PLx2PXHZA4vJFYF8mhqBvci1BC8cACMPxS01ywRRk
	 NDxsKWFjfOjuSCc9Cybnloa9SBsVNL+HyAfBnnOZe1oFaZS7VkqCN5M8h/DoPiXyQQrbx
	 PONcrj6JrbmHWmnb5ScpwTwcc5d/pPoFcoHSejRFw/AzU+FkzrhK4lTAFIrEdf/79FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796409842;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=te0B8eJuMiJlYEk5ES67kksxrqrGsHzRvVMArKufZIw=;
	b=1/toLey6Wq29c5NNlPSXx8wlSp229dAh2OBQgxAHSnCY5LalZKOS1QPa3p9PPAO/yz34
	 aWzxnrEeYKOM8BPFlqpbCq0gzoK2dwEwd3FAIm672NSqq0OMIj4+oOisG2YM8gqY1qWUA
	 f9Zlfw2gSq3TwqyYRYNor4CJcEJ1a5lyCSW4WAOS2mSry1Vylr7UlhlaJQ7d8/7VkNhNC
	 cuAXbgSxk2lBoEwvajFRIZ8SWayGCch5+0Dq6Bkwi9Hr5F29Wi5y0ijn4wqxOYlKjz9EH
	 IpMISVOhayyfI5Lf/XhVLMs9/est6O6AYWfhWdcr87yvG2UNgvWeAuiYRZvf888ZGgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JtISDYg2;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8E05606A32D;
	Fri,  4 Dec 2026 18:44:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8E05606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JtISDYg2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796409842; x=1827945842;
  h=from:to:cc:in-reply-to:references:subject:message-id:
   date:mime-version:content-transfer-encoding;
  bh=CGY/CCw5xPyhZJTWrUV1PRFgR7Gd0hXlBGOE1BfAt1w=;
  b=JtISDYg2S83pgY5SG4XGCrxH1LuQVYAL/0JLseL8gF5oOKardNAIJIqN
   zude88Ul8yp87ZZVhvr8q9F/6tMMU79pRvhjU7ZMmG8IgpOL0U6jKVlJI
   f/dOfXZwezVbM3tozvLhmGvYjTfC8Z35usUUBogaW1+WtcbrLyxCvAPNT
   XY4Cc0U5zh03JUGIX6RzzWa/LSG/aocvAUrtzF+uWqxsIxotQxQ12zd6J
   TLkt/L1qMtpUpKRt3HMBvtol0euNOFMHSrBiMFvCxGkvdk+aVQGmmkiN8
   d1hxHhVdiZbOTqFH21NeuMelXMo6gBth0zAL7swIg+QAjYhum9GF5vOSz
   g==;
X-CSE-ConnectionGUID: c1Sal4R/Q4CVvkCRwTlTyQ==
X-CSE-MsgGUID: GIPAky4nSp2oDzPKAVP2ew==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="19849"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="19849"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 10:44:02 -0800
X-CSE-ConnectionGUID: AKAbhBRiShao7yBb/jVYpQ==
X-CSE-MsgGUID: MBQuL4piRuuNMQzTIl4xgQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14011199"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.47])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 10:43:59 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: Maximilian Luz <luzmaximilian@gmail.com>, 
 Hans de Goede <hansg@kernel.org>, platform-driver-x86@vger.kernel.org, 
 Emfox Zhou <emfox@debian.org>
Cc: linux-kernel@vger.kernel.org
In-Reply-To: <20261120145116.870772-1-emfox@debian.org>
References: <20261120145116.870772-1-emfox@debian.org>
Subject: Re: [PATCH] platform/surface: aggregator_registry: Add thermal
 sensors and fan to Surface Pro 8
Message-Id: <179640983355.24655.12172859935184951539.b4-ty@b4>
Date: Fri, 04 Dec 2026 20:43:53 +0200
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

On Fri, 20 Nov 2026 22:51:16 +0800, Emfox Zhou wrote:

> The Surface Pro 8 device group lists the performance profile target but
> neither the sensor subfunction of that target nor the fan speed target,
> so surface_temp and surface_fan have nothing to bind to and the EC skin
> temperatures and the fan speed stay invisible to userspace.
> 
> Verified on a Surface Pro 8 (i7-1185G7): all 11 sensors read back
> between 34.9 and 50.6 degrees Celsius, including the three I_VTS
> channels used for skin temperature, and the fan reports 4592 RPM.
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
[1/1] platform/surface: aggregator_registry: Add thermal sensors and fan to Surface Pro 8
      commit: 3c2ca14d29af3ecfb7ba8df5ad5874211b2bc827

--
 i.

