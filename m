Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430629;
	b=mguwyJt53wIZbmQT8Z/wsbzLxjGz9r+0CXLIE2NtIqdekGU0i1KapbKvqJy9JJg5RFx6
	 9g83baEeRHYi83Qwdf6XKa1elE6ivqNkw+2Jsf9+O9hp1ddS19T9edtY2Odj7Gtm7DoQO
	 O6aGE7dTnWN6/tNJuoBcnTOQHWMzkeBbAUyg0ack4gOWuJVEGOueBQCXHrLkdvNHgPBTh
	 oQTzQIyoLLt62eeO06Y1A7Q2wtGlFSk/vP/QpCNYm4VQLGopvAa/eOWmIEUWbafgiy/V6
	 XSgjHujvyd7aQ/5pOyvtbmOZv0oESMDbGooc38gyXabObV9BCylbTGnovGcJ6/63ocQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430629;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=YoMwleDQWuy8zdSMYuZXGvR8xxeBxqYxT/jszGM4J38=;
	b=mq8vTiSQSnEBI0hjUSiqab5YXeC8Jy8Ei0ZhP6lsOX/S5CcHzGIXZ5xHecHV6DEdWWnO
	 TvhegntN0aEpkw9vq0YFozXBw93hvl/KTIlrS6xpLtAFEeSJA6Ep8+ePkD5cOZ926n1E9
	 wHJQfQiK3WL5wcmKyIg4i6bDD01f/nnYGoCOc1NKz6CgxyxKQxZz9aL9O62HFH5mhUGcs
	 fQg8jEu5KiGkQ1Vv1mXzyJ8QzDyTzbiKmuuiGOCHrFN7byqodvYO74ctSJTYJ1VZufhlH
	 FacXYwjtZ2cAtuk9ygPcwYLmdxfVuYbibU/PtIVggeDn4eafZvwqHX8U1Qu374OX1NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Mm+QtVDq;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89B98606A31D
	for <platform-driver-x86@vger.kernel.org>; Wed, 16 Dec 2026 14:17:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89B98606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Mm+QtVDq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797430629; x=1828966629;
  h=from:to:cc:in-reply-to:references:subject:message-id:
   date:mime-version:content-transfer-encoding;
  bh=wIsRZSLZa+Izx0RK7M0U/zLmkYnteWWdWz6pJgGHKZI=;
  b=Mm+QtVDqnnDViL0I0w0KSNPBFLj5/oBO+NCVul2cFa1T1XLCAb3kPEZa
   8PaiUsG5iKbIqjcS/R7JfnFinM+iZyJdcDJSuvgtFamrYKHLo5Om3xjAu
   iX+2IyegTnnxfOCFsBLuVVr72/WBa4uxUTyIrGuPTgKwX4vzEf+MKFQ2k
   Kv9e0UHY9wAf1OkN3LQAVgfuy+ZKUw0WE1AAa5MOkDbFNT97wk3QaGVLU
   97i+R1KrZ91iBSZVGf7pnWJ6GYN+CaYG4ADuthDJfYEUj6dLKD0O2J/dA
   vOzkD67Ej8H58gPTh80FtWnCevHrUT3D+e6wZJW+/rsr8e8cDq5l+UCBK
   g==;
X-CSE-ConnectionGUID: jp6WMSQBTyGY4R4I4FIi/A==
X-CSE-MsgGUID: y5PfBFSaRTWdteafbl2g4Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="722192"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="722192"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 06:17:08 -0800
X-CSE-ConnectionGUID: muc3644PRDuOvtD0DMA3qQ==
X-CSE-MsgGUID: CtN5GEhvQfCw0Fv8kEuwZQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17148268"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.9])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 06:17:06 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: hansg@kernel.org, Armin Wolf <W_Armin@gmx.de>
Cc: Dell.Client.Kernel@dell.com, platform-driver-x86@vger.kernel.org
In-Reply-To: <20261214235218.4842-1-W_Armin@gmx.de>
References: <20261214235218.4842-1-W_Armin@gmx.de>
Subject: Re: [PATCH v3] platform/x86: dell-privacy: Fix Kconfig
 dependencies
Message-Id: <179743061953.6729.5735322321443756537.b4-ty@b4>
Date: Wed, 16 Dec 2026 16:16:59 +0200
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

On Tue, 15 Dec 2026 00:51:35 +0100, Armin Wolf wrote:

> The dell-wmi-privacy driver registers a LED class device, so
> CONFIG_LEDS_CLASS needs to be reachable. Also select
> CONFIG_LEDS_TRIGGERS to ensure that the trigger interface for
> the audio-micmute trigger exists.

Thank you for your contribution, it has been applied to my local
review-ilpo-next branch. Note it will show up in the public
platform-drivers-x86/review-ilpo-next branch only once I've pushed my
local branch there, which might take a while.

FYI [if applicable to your patch], as per Linus' policy change, also
fixes are mostly routed through for-next unless the fix is for a
commit introduced in the most recent cycle or is clearly a regression
fix.

The list of commits applied:
[1/1] platform/x86: dell-privacy: Fix Kconfig dependencies
      commit: accc1a7138f20720c957673e00b625dec57c20aa

--
 i.

