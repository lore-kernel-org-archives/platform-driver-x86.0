Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797638960;
	b=iM/b7HArVSjbY+Es9f8dIvRctif89KOjB3WlSbG0DO0TU3X7t6Zzh8U/5kosa2qtMOQK
	 V4g4EoexRV8AEnoOex3UJ8MGiMHjN8CrwkRR0Y0x/GiDMe4sqcCzzgGF03Fp6egK9xffW
	 p47Z4bMfVb0dA7zlZgRoVnArZU371AiLQr109SgycAJagp4kWA9hasYR33IDdRLsQgtXm
	 mkR8v0BOoIsRyHBIfXsmAUr8bb9s9E5nMMavA+KiG6y1Aqd3kmvlRHY2Oqwf9gprs6wqc
	 MmU+RMpeckfhEnncrIm5nIQCcrOcQhPKg/jfmUTsDwOwiCGow88w7K52FXwsXWXO2PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797638960;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=pY1MBK0YtAsHK7Fdw7g61YPgThu/1Gjm/13tmEVY6jc=;
	b=T4wiOczcK7Oqv+HB6NtajIhuAo4HUHmq54KaIkFYU0FNKab794+govXd6oayPCv6hlQE
	 3ZpCtf5VDD2EHr7QlsJUFkVbkMYh5G125oDRClsAFyNfPt9AI96gFaHUQIp57I6hOVwad
	 e4w9S1WHuBZkqRS/AuiS8c5jlNQYshKBZuHoeXIS1+aouS8elGE16fAw4mVPj11oaIhzQ
	 gjFkv0G+vntKBFaU/ocipCMxApo8oWPpNjjxw2yrRsDbn8jY2E933MvyglQbuparak3f1
	 GiTcEry73bI7JPJv1N9cni+d2cAG0sTrvDp+lXjQKKC8ce/aeR6L5nN4Ve32aqwmUTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bsg7sYxq;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE7E7606A32E;
	Sat, 19 Dec 2026 00:09:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE7E7606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bsg7sYxq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797638960; x=1829174960;
  h=from:to:cc:in-reply-to:references:subject:message-id:
   date:mime-version:content-transfer-encoding;
  bh=pY1MBK0YtAsHK7Fdw7g61YPgThu/1Gjm/13tmEVY6jc=;
  b=bsg7sYxqXz7QH+WFYIoA6EjGXY2JDkkzjec7TATQI6T+jPiidWQf5Prb
   UpVeIZEjAn1kXywRy0oJZRqINvrHWtToTFUAA5drDD/lOQOHdvzRyd6rl
   CLjW98xqwDUqnQrKQcNG+uPecPAu4cxR0C6x1lZGQIG9/u3FPFQTBYskq
   Q00zrNFIItZR7JNPVJV/nX62184LPOIHcxV3A2VAj9haLo01az38wo+25
   B+qTpDRXxGt7e/6dICDr0mPHPHttHM7rlGU9D+YMivqvVidE420HtFidL
   ZkJeUfZJ96ONRxQsTBQjvUijhQHQO7KRhoUdpnKWw38xHN217cSD3NRTc
   Q==;
X-CSE-ConnectionGUID: vHlEY4p/QaysRuylPpzNdg==
X-CSE-MsgGUID: 66c55wHZQGOcfKZIQWa/CQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6817751"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6817751"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 16:09:20 -0800
X-CSE-ConnectionGUID: WWTsLFl5SlGcTl6zWIs06A==
X-CSE-MsgGUID: liqp+mcYQbC/mYIvyhBMqw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="18194292"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.243])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 16:09:17 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: platform-driver-x86@vger.kernel.org, 
 Javier <javier.devega.ruiz@gmail.com>
Cc: Nikita Kravets <teackot@gmail.com>, Hans de Goede <hansg@kernel.org>, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261203110658.1673720-1-javier.devega.ruiz@gmail.com>
References: <20261203110658.1673720-1-javier.devega.ruiz@gmail.com>
Subject: Re: [PATCH] platform/x86: msi-ec: Add MSI Pulse GL76 11UEK EC
 firmware
Message-Id: <179763895253.7007.796278871156230859.b4-ty@b4>
Date: Sat, 19 Dec 2026 02:09:12 +0200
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

On Thu, 03 Dec 2026 12:06:58 +0100, Javier wrote:

> Add the firmware string '17L1EMS1.103' to the ALLOWED_FW_13 array.
> 
> The MSI Pulse GL76 11UEK uses the same MS-17L1 board as the Katana
> GF76 11UEK, whose 17L1EMS1.107 firmware is already handled by CONF13.
> An EC dump of 17L1EMS1.103 matches the CONF13 layout: charge control
> at 0xd7 (0x80 while unset), shift mode at 0xd2 (0xc1, comfort), fan
> mode at 0xd4 (0x0d, auto), keyboard backlight state at 0xd3 (0x83) and
> CPU temperature at 0x68. The out-of-tree msi-ec driver already handles
> this firmware with the same layout.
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
[1/1] platform/x86: msi-ec: Add MSI Pulse GL76 11UEK EC firmware
      commit: da0063ae5db277d77efc2aa3a43061b287d2c8f7

--
 i.

