Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430588;
	b=gr5v/o/QBUUNL1M4Z9T6A1WYPynaQGQiGCG8UwZNzLyNO5tz9uFRzlpISIWqVAYBkAvT
	 oIIAyR52+kOlkoTPbBAI7uSPGnhfIoWUYiYlWYb5SQY/XaFy7TGWGFw38t3CpjZPNPazF
	 4TCpqvgkc1sL7jepINXM5h2uOz8Q6yFEPwxgU4W+SfIAtYmMt+ORlx1bA93CrItavXIoF
	 AT7+PpN9SAiVNoyZxtKVJ9XyHVRGt6xjfTNGAd0Ca8HvJ4aBcv2th7chc6/QDPUHYr1Ci
	 jDE+P2Bj4MXqzGC1ne/2JT0hAGVYAuk7aaoccsJqWru2mjlTnqQx+QZ1wtQi8NAZqIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430588;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=WSfb+64ISfG2x25ZHH1KahHM6FaXB6mfQQ7oqWjhSXo=;
	b=DuehR5GiZNuvdgx9btF8XPEAccPgXyxHLpOG3pgl6c7m/DJWpp7UmzwE7IIMf/RyO/a0
	 kmyy07/dFxIw2wE+UA31Ki9sc3jLU/5cLU9hlX9nZj45R4g+9d7xxF62nP0Ba0Gb+2cM2
	 GH0NlX7YK0jTwpr/CoZsob/rU2QrcpLsPF5k91yMXO+/qIcykM35mZntPV0GehqheZ0ZT
	 J6p4pHSS4i/qkpRc4/KZySSD8OKGEvEfqnPrACJRBzJgz1UikpXsX31sRgG+xJ0SfBgp/
	 RrVv2R3gDfVxJVjoJNP+0PTSoh4G6HqPzIEkPk79CAbhq+oMCwkvz1c8CMG0T8T86tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YA0kYPx+;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88CE0606A33A;
	Wed, 16 Dec 2026 14:16:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88CE0606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YA0kYPx+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797430588; x=1828966588;
  h=from:to:cc:in-reply-to:references:subject:message-id:
   date:mime-version:content-transfer-encoding;
  bh=WSfb+64ISfG2x25ZHH1KahHM6FaXB6mfQQ7oqWjhSXo=;
  b=YA0kYPx+j5HNXMP8o4WRgaYDI2D59qwmGoF0bqO8eo7a3FJdBGzfcMom
   pOYYOXW/JPSVGzH9jKoder5yUrVOmpBFcZvN+z1ZLonFplbFzHUTaTm+Y
   46mlNGub3uJSTB+7qz17/9Gts4N46AJJoghbo2wMK8Ksqxk0cyMOzb+q8
   QnEjlVz0d1EOoB7C5ORoqbWgTgx1RIuaEGeNziJx4YnrrRfF3AuJ2nWev
   teuyreEdLP76Ks/xgn34DeT296FVf5gVbMWCTymxMRtBu1wJ8pDLOEh9g
   1HIv8YuxhS/fFp92Ub9bs+M9tZB2CPc0MbiAKtH+FnVFqmC7d5V+Rm3DF
   Q==;
X-CSE-ConnectionGUID: AZavF3C7RSyfh27u6xCh8A==
X-CSE-MsgGUID: DCJkEySBQJOEyMQaoePpEQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6422835"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6422835"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 06:16:28 -0800
X-CSE-ConnectionGUID: eiKsZPVnRXmEtYCSXhymdw==
X-CSE-MsgGUID: G5IXcLMPRIC0/Rq2nBq3Uw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17214954"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.9])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 06:16:25 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: Hans de Goede <hansg@kernel.org>, 
 Vikas Kumawat <vikas@durbhasigurukulam.com>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <179724771150.55090.3699610024239423995@durbhasigurukulam.com>
References: <179724771150.55090.3699610024239423995@durbhasigurukulam.com>
Subject: Re: [PATCH] platform/x86: hp-wmi: Add HP Victus 15-fb1xxx (board
 8C30) support
Message-Id: <179743058071.6729.12979296595668665294.b4-ty@b4>
Date: Wed, 16 Dec 2026 16:16:20 +0200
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

On Mon, 14 Dec 2026 16:58:31 +0530, Vikas Kumawat wrote:

> The HP Victus 15 Gaming Laptop (15-fb1xxx, DMI board name 8C30) uses
> the same WMI thermal profile and dual-fan configuration as other Victus-S
> boards, but its DMI board name is missing from hp_wmi_feature_boards[].
> 
> Add DMI board name "8C30" mapped to victus_s_board_params so ACPI
> platform_profile switching and Victus-S fan table / PWM controls are
> enabled on this hardware.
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
[1/1] platform/x86: hp-wmi: Add HP Victus 15-fb1xxx (board 8C30) support
      commit: 8e3d7751a8d5cb67cbfa3188c80ad313ce8ae8a1

--
 i.

