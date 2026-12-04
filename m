Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796409875;
	b=kaC5rzfSQGP2rlF67ySiF5uo8Ci0kAaQLe5+82GQGi/NDKTW2BL4OSC+/dAHgP9F7kHq
	 XHqp/IGXYWTaf167qVqHzVtitF/JaSDR0oXEZH9wBXHqpPubRsGK5uNfym2Zu7EQYKHji
	 4sHF/EKBE0S+uxrb2NyTx9QBHjZStJf/283Jov5XafRWuY2nPrPY8dCN1h0zHhPdkUeYP
	 Elt6IC6hfKb7OGJKw3+bETH27+Ija7aYaUyM9ndUdFHKusE2qKKKQgxGhOKEz5RdExIyH
	 241zl4iVnlEoZUDRhAn3kovt+qXwjuJxjF3LVcoNfxwl0FfsxbiD4wvI1p6gCavKyUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796409875;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=LOq75JnRcahA/41HKMLUIMAS67aTJ+opT0Ue5KGZrRE=;
	b=oSV6QMn+WMSS8gNI9HrnOLkDtlZiHhyW8V0K9Jo+uJlXwUUFhoZt06KKChXjWMkKQ5lH
	 Lo2hz3Yv2hQaVaz1VZN+Xv9WrVy8lV8MFllv5KcbuaN2tAKNYwaqmC5ye0CjzIjngdDsm
	 oam2bCAmmmwS3yP5OgKSlxhlqYcKTU//iFq/bT9z0bvlCeMiTFk+OY6LOzXxhE23gTOBG
	 8Ux3ws3pYCgK2YkkQndmO/F7Z/chHCZ71nKgeBUY8S5qj4MVVvqDMxtKw1jCFXmMf62YK
	 iNHcAkxxB2UWjWDKf2NP6NHHry4BjhjttnAW3GHR3izKxBr+j5QFWYwcQJPsGeDwCDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=k30DN78p;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F99F606A338;
	Fri,  4 Dec 2026 18:44:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F99F606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=k30DN78p
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796409876; x=1827945876;
  h=from:to:cc:in-reply-to:references:subject:message-id:
   date:mime-version:content-transfer-encoding;
  bh=vdiO55OttCrtOZ1dSpb3yidv3FHeMQ1FS+LkTmmkjMs=;
  b=k30DN78pEIvS6vxfGX/on0f3hIp0RJZ0+cT2svLe+SRFRymHInSDbhzj
   4FJrDdUUD0AHf74z+FZABtIkODWnJr7Ht4SzFOF6opdyzM9F768+zu1lt
   jnTPxakiNE/KnpJpGkyXh77D+avs1qyQ1+E5MwiKg/8tWMUoxJhIkWgt5
   I4byVEKUlZk1By2ADE1RFXYZCclVq0xLqjzqf3WWlZuW2MsnbYvXvOtHB
   6IchsC2/00TDr9SIQllOwMwiBeRtA1g+DVzD1q/+WwiXCj5m189flYs9I
   dcjEUIBB1pQSDYmPjs4d68YcRUrsZOp3mRH6QA6e6sFhDKTOPsL8UYIlq
   g==;
X-CSE-ConnectionGUID: 6TEje/ZBRGG3Ol06Vw1k7A==
X-CSE-MsgGUID: H0NwxL8TQ9mxZd1N5NLYwA==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="19874"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="19874"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 10:44:35 -0800
X-CSE-ConnectionGUID: MvKqQ2O4SP2atBgC6G+vcg==
X-CSE-MsgGUID: RwyaD2vTQiG/x7sC9tQBRQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14554831"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.47])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 10:44:31 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: HyeongJun An <sammiee5311@gmail.com>
Cc: Hans de Goede <hansg@kernel.org>, 
 Rajneesh Bhardwaj <irenic.rajneesh@gmail.com>, 
 "David E . Box" <david.e.box@linux.intel.com>, 
 Xi Pardee <xi.pardee@linux.intel.com>, 
 Mario Limonciello <mario.limonciello@amd.com>, 
 platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261117012906.1637402-1-sammiee5311@gmail.com>
References: <20261117012906.1637402-1-sammiee5311@gmail.com>
Subject: Re: [PATCH] platform/x86/intel/pmc: Don't truncate HW sleep time
 to 32 bits
Message-Id: <179640986632.24655.13937746123411908451.b4-ty@b4>
Date: Fri, 04 Dec 2026 20:44:26 +0200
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

On Tue, 17 Nov 2026 10:29:06 +0900, HyeongJun An wrote:

> The pmc_core_is_s0ix_failed() casts the S0ix residency delta to u32
> before it calls pm_report_hw_sleep_time(). The delta is already in
> microseconds, so any suspend longer than 71.6 minutes is reported
> modulo 2^32 us. But the limit set by pm_report_max_hw_sleep() is 2^32
> counter ticks, which is 145.6 hours with the 122 us step.
> 
> On a Tiger Lake laptop, one suspend raised the LPIT S0ix residency by
> 22559 s, but last_hw_sleep reads 1085 s. The LPIT value modulo 2^32 us
> is 1084 s.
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
[1/1] platform/x86/intel/pmc: Don't truncate HW sleep time to 32 bits
      commit: a3418c3fe52e16f25953e63524bf63df3f98809e

--
 i.

