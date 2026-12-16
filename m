Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432316;
	b=O/uYqHPDsUuROMQb/f9Zy5viPbG3yh0O7LtBWMTAFOoCFDPiwKfixE9QrGq1GyPfUt19
	 ZS1JDBUJI2ZrrC1XwUy9mwLMHWmcZI0LaOWpidX8oAiwa60q+MqXGsCjiqsK8WnrAqnM5
	 ZqrRxRyWNm6a1jBVnMmO5w2ZTQVOSnh/FlCrLpMrhB7qokCZfrG6IOM5fasNGIm+bYBAY
	 EdjZBCu9avCZovmIBrRugPEhNKOxnVgKI6eKUeWSD73wrldoDb4UkQNb4ajmewprQuO8R
	 RjEddBrQXpdQ1RYtZ3kxWrAFFQTYleNwQf+7sWoeoNHuAIiqIoUw4A+Cl4+LIx/d+8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432316;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=atSnyiDfF4O8bbkwqU/fMWJ64Og7/emH0dGqTmbyOyQ=;
	b=kc2ZF8OwBqeTiXRBq/pjiA0q5Dxb49MYV+UsnSJlY/RG5iwSGExRcycve8DfUSXsp688
	 OISMtLQ9PuwVLgWHH+/QQL1mHoRLnpmQnkRoVe66wDfk1vfMpJcbOIYdCO3v2CFDPl5OG
	 HfVf8OSemghr24/a4W49cyhS46aH/zZoTl8N7kOkqZME4IS7lOX+912BfAjGNjzSbxB4d
	 YTi+sFGQuSyoSNf/giWVtl0piNLOss0DRRli2ELBaQF+LzVnVXwhKTvoDANyhdN8FnDbU
	 kpIZNWdwByrjVX1/TvrmTB7R9QqXYge/gnSNCZ+5SkEGpM476p4wezrZCj6EM4QIcjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lNFIXCzC;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5841C606A324;
	Wed, 16 Dec 2026 14:45:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5841C606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lNFIXCzC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797432316; x=1828968316;
  h=from:to:cc:in-reply-to:references:subject:message-id:
   date:mime-version:content-transfer-encoding;
  bh=atSnyiDfF4O8bbkwqU/fMWJ64Og7/emH0dGqTmbyOyQ=;
  b=lNFIXCzCo3K1oeft//sA/GBRk6HPGGBQHdEA1ZV7FS3/p9+zm+x5Sump
   kZ5cHMdagsZKFuR6l50C0V8JAWmzzluDDEj5AgZD+uFJovWO3qr7C9ph2
   GUIu7T0yW4Ul0iJ2gjF41CHOk5ZnRdmyLnMKRRSXMMSIXSPxx1iQvGxzP
   0OSd8WzOKHuhKdBbhs+XYwgfMsYzRmSHPKsoBjzV7+Vfti31NvPkLTtyF
   bOWQE9pltlRlAiTQbpyqARY5Qsc7M/Ub/WKrl17dmHTKSGqOWLs1xYMxi
   cpdI7HoVkaBeOHcdGAJWT5DzltKXm6tSX/8QJ1+Lx3BQV+TEYGFwr+orK
   w==;
X-CSE-ConnectionGUID: C3K1GdoaQtOQ3AV1+0Cb1w==
X-CSE-MsgGUID: HCwP3Js7T/2/LCGEYZxksw==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6524155"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6524155"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 06:45:09 -0800
X-CSE-ConnectionGUID: rLP48+hVRGCllt8Flxb73A==
X-CSE-MsgGUID: rMPwAEkdRAmEQyF1JP8c4g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17277750"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.9])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 06:45:08 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: Hans de Goede <hansg@kernel.org>, 
 Kuntay Keskin <keskinkuntay@gmail.com>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261213101011.14344-1-keskinkuntay@gmail.com>
References: <20261213101011.14344-1-keskinkuntay@gmail.com>
Subject: Re: [PATCH] platform/x86: hp-wmi: Add support for OMEN Gaming
 Laptop 16-ap0xxx (8D24)
Message-Id: <179743230318.9051.8132041587582290146.b4-ty@b4>
Date: Wed, 16 Dec 2026 16:45:03 +0200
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

On Sun, 13 Dec 2026 13:10:11 +0300, Kuntay Keskin wrote:

> Add DMI board ID 8D24 for the HP OMEN Gaming Laptop 16-ap0xxx series
> (tested on OMEN 16-ap0002nt, BIOS F.11) using
> omen_v1_legacy_board_params, matching sibling board 8D26.
> 
> Verified that hp-wmi registers as a platform profile handler
> (low-power, balanced, performance) and exposes fan speeds and PWM
> readings via hwmon without errors. Without this entry, the EC remained
> in its default balanced profile and limited the dGPU to ~80-90W under
> load; switching to performance mode allows it to boost past 100W toward
> its 115W limit.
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
[1/1] platform/x86: hp-wmi: Add support for OMEN Gaming Laptop 16-ap0xxx (8D24)
      commit: 7078a2ed7e71a246cdc674256905f2b938818faa

--
 i.

