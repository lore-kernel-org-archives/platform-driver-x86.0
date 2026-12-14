Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797246894;
	b=IPX0pNR7sHyEtkp8TTpT59uDMyG5b4cMVkgMFcble+rqkcGyPeQC3SEcDYZXJ4dPvSCQ
	 KeJ+g+sIuYVFNRg3P483UfaHOQk+Js9h6YXZ6j6RX3atTL40bDZzMbgUQ8K8nXZo/5iAO
	 nb6Z5AKI3gsN2v2x+0+6gZX7KQoSERWy24gBOU1UhrzcCK93k2aXHfTNUhITs3x7Kc9J8
	 4tCAhb7tzT85pf2cd7jvqcwUUl/yrUjlQTeh82p6s+OyO4wIUFz9G1jzWs92L6D2iAIX+
	 Wd4+nSb7iws6IDzPBx4616c9gj1j1OT0I8+0twwJE0mJeWopzRnNBQlZCkUVQQ7Wqtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246894;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=NVEbASC7xG58vO7wnvz07sRPRGUiMjQPWNP5LqHFyuM=;
	b=OFzl83C496M0nxE6K7TJhOnzwDvVhBCGD/1IvU55MaWK6gv4444oLZtVEgt7YLuq6Eu6
	 gZspm4e4mRH4q/c4aEYtX/MJHsE1OtgwVvOUFU0YX4oZHVKIq+tyARJ4Sc2hiZbEPRu/W
	 He7NHqc9m0FuRNqm7CiHpFASwzY7HaD+gwi2eYgWGEuNQDv4M24vV+QsLRRffVlPYmzkK
	 wPfA94H3W+7MsHQxPLtOWWmp7AK0i7Wvy8gb5leEELSiDalc8kn7Zi5tSTqaJFengo8e4
	 5K+I8QPKbpxU9+lF3IWZidHetXoKBPaC5rRApcN/z2rj+mqCU5oPL5R/2ycF0o6BTBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XqzzD546;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A28A6606A6A5;
	Mon, 14 Dec 2026 11:14:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A28A6606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XqzzD546
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797246894; x=1828782894;
  h=from:to:cc:in-reply-to:references:subject:message-id:
   date:mime-version:content-transfer-encoding;
  bh=NVEbASC7xG58vO7wnvz07sRPRGUiMjQPWNP5LqHFyuM=;
  b=XqzzD546U0Tbjwql7SxWTNn3k36re2B/1rLwvjO365b8SnmWjZJw5qTU
   M6ditNqaxz8xeWGkye0kjwWLxj945LOYKIPxruN2k+vL8il+gOmtav+79
   TZa3ywstDqqcrj5zaoFrCBdLjVKJxWBPzqwjS1jto49khlX5tRyMHq3eI
   F9xLGYaKPSFOwETvcZV7xpT8I0xYAheVtoEGYPtvpxjqgaNOWcgF3b/nq
   VKBaIh5OLho2huABjsuqxo44StQVuDdEOZ2waDD+mSn2bSWn72/CHe933
   LTKdwijsxvFU9CGU3Z6Uc+IlZGBsKR9j2s5LglXeyQCbnAdt9rfEcAsi8
   w==;
X-CSE-ConnectionGUID: sBkv6hU6Qe+69CMXz1lUbQ==
X-CSE-MsgGUID: 36kHhUd8T4mjMtVmCulM4Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6381406"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6381406"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 03:14:53 -0800
X-CSE-ConnectionGUID: nHSWronxRBy/eiNjcPyGKw==
X-CSE-MsgGUID: VQgNPoHGSo6ZNB86afbybg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="16629105"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.177])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 03:14:50 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: Hans de Goede <hansg@kernel.org>, David Melikidze <mezigore@gmail.com>
Cc: Jelle van der Waa <jelle@vdwaa.nl>, Armin Wolf <W_Armin@gmx.de>, 
 platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261212135513.55822-1-mezigore@gmail.com>
References: <20261212135513.55822-1-mezigore@gmail.com>
Subject: Re: [PATCH] platform/x86: acer-wmi-battery: Enable health mode on
 Predator PA08-I51
Message-Id: <179724688567.10153.14911846902095085217.b4-ty@b4>
Date: Mon, 14 Dec 2026 13:14:45 +0200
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

On Sat, 12 Dec 2026 13:55:13 +0000, David Melikidze wrote:

> The Acer Predator Atlas 8 handheld (PA08-I51) supports the battery
> health mode. Add it to the DMI table so the charge limit can be set
> without the force module parameter.
> 
> Tested on a PA08-I51 (BIOS V1.05) with the charger connected at 87%:
> selecting Long_Life in charge_types stops charging (status "Not
> charging", current 0 A); selecting Standard resumes charging at about
> 3.35 A.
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
[1/1] platform/x86: acer-wmi-battery: Enable health mode on Predator PA08-I51
      commit: 39575ba6de87f7781a31c797f68e36f3a0cea0b0

--
 i.

