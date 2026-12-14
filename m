Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797255431;
	b=Be9NRcUCy0C7Z8s/XFo3Fi8vwgnam3Kpih2ylNdmTAi+YilXDrNQmNBwEDwSgk+fqGR4
	 ekBwTUBJsZYXkMpaGdKar65tjudbn3rnPhUBzq31O9/+sYLvY0TDlOn1MywsCCH3zB/z8
	 cOjgRSO+hznmoFPS9iBbhw5BjFEhmNXmV8I44nigFl+q/q4KlkCFOP8IUA8J8eGojUKu7
	 YCniWrwgOXFQOBTJIM5RoXuIYx5u0bnrMYXYFMIROK7+eJUiFUBfZxRKspJzxleYF0zKV
	 rTWcRYh9VYEZ5fnHorgoHIWJ0+Scq/oivbosr1iUmzGSZNKMYk+5R0yArVlLSv9qUBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797255431;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=HufbMep1kCjRcFOl5qUy8WGNjRJRhDqWar+IrKBfpag=;
	b=wuXc6NsA6dOWG3dK6gOcozCKgJLIw2UlPvdWHXajnL7DEWzn6/ZEwEf/tne19vbf/Lez
	 Yc5HiKHFc3V7Gh6pogip234B26bfaudFHBHcwJ9Sk0tEcxGKwlvl7OOwY42cRBIVvRVKx
	 mhLer5qUoBSRbEOhmcOGb/sAVCYdlD/nODudpPDn8qaRLVws4PxAKMGOWx8ZafymqLsu5
	 RcliM9nC7C6Ga5hlNMKKDJ6cSrIkHemkl97iHJP9U64U8BJPcVp1SCb2k77+SGh9zCC25
	 yVENCtAfkZ8F3ZPwhRtPq2l1ImuYGdQonYu7bH2FDCusHUNdWObSNrvpOu69L8BYO3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Qo+inRnb;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2518F606A339;
	Mon, 14 Dec 2026 13:37:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2518F606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Qo+inRnb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797255431; x=1828791431;
  h=from:to:cc:in-reply-to:references:subject:message-id:
   date:mime-version:content-transfer-encoding;
  bh=74C0+znJTyyqo09uH4eB953hwA/ZZvzVHW1gyxpY700=;
  b=Qo+inRnbB4jZt9Cp7RvguDmEch+dPNJR0igg7ij0geUQZsACOce1ft74
   B9Ghgx+GPxpX9//tMzqn/KZ7gtNurA+l43DZ/1p4/WJGYNiB4jSK3xBJs
   JljXJRCb7FYfVGichcf/FgUSdGf5HA7SqVycawDqdgTZFwvGR+wYGFf/F
   w80+OlnMC08Ic8o+C6OZpd87ZtBupGcfwwUc6HIxe5jMMkkyZdTb03oJ0
   eLXwJMikxIsVrkqSQd50pD/MfI69gVMQ/emKNhJ++7aI8Tw0AnUeE98Si
   yG6lIq6aCTsSRbQeKzL4RwCDkb1AxdqK14YizRc9p17jV23owjLzZwP7c
   g==;
X-CSE-ConnectionGUID: KQiuEh1YSz2QPE/Pbkh12Q==
X-CSE-MsgGUID: ckq15dOxQVeyhGTvxL8/Jw==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="130310"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="130310"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 05:37:02 -0800
X-CSE-ConnectionGUID: 7iPFx1etTfG3dzUsYoNDCg==
X-CSE-MsgGUID: yVWE1jEYQficfgTQafxzjQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="16578484"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.177])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 05:36:59 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: Hans de Goede <hansg@kernel.org>, 
 Seyed Mohammad Mahdi Hosseini <i@smmh.dev>
Cc: Corentin Chary <corentin.chary@gmail.com>, 
 "Luke D. Jones" <luke@ljones.dev>, Denis Benato <denis.benato@linux.dev>, 
 platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <cover.1791672579.git.i@smmh.dev>
References: <cover.1791672579.git.i@smmh.dev>
Subject: Re: [PATCH 0/2] platform/x86: asus-nb-wmi: Ignore events 0xE5 and
 0x4F
Message-Id: <179725541389.15050.476544911346843577.b4-ty@b4>
Date: Mon, 14 Dec 2026 15:36:53 +0200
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

On Fri, 16 Oct 2026 00:10:53 +0200, Seyed Mohammad Mahdi Hosseini wrote:

> On the ASUS TUF Gaming A15 FA507RF (BIOS FA507RF.306), two WMI events
> reach asus-nb-wmi without a keymap entry, so asus-wmi logs
> "Unknown key code" for each and reports KEY_UNKNOWN on the "Asus WMI
> hotkeys" input device:
> 
> - 0xE5 arrives about every 10 seconds, for many hours at a time, while
>   the laptop is on AC power, with nobody touching the keyboard. Desktops
>   take each KEY_UNKNOWN as user activity, so the lock screen keeps
>   waking up. Patch 1 ignores it.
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
[1/2] platform/x86: asus-nb-wmi: Ignore unknown event 0xE5
      commit: 9c93ef470d296eaa108af47800919083e7313e7f
[2/2] platform/x86: asus-nb-wmi: Ignore Windows key lock event 0x4F
      commit: add870b1dad46c60f48bb3e6cd39594fad966ed0

--
 i.

