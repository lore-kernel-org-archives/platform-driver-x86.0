Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796416170;
	b=rSRJ24dgNlkqCPsbkp5mBDhbkqF88HRVklKm9f0lUb9O42kmChdIu6YN/U1cqx/G7oib
	 WZC6vWmg+RWZGiAnbv2F1MqNP3DtS7sLs3cjCwO+djMMzTvjBGmF7TVhyd45PX564WmrB
	 jkFKanaPXZjM8n2NvUXJokT5q43Rj/GBaF8xe8tZi/ynha77IcrKW2DUzWm/mFHBZQkdM
	 L8Scb2xhMCpa0sVOyHMd4FciT0/32mw2KKdWyQU3H6wct1czQy6rouiyyg7TfyzROxEGi
	 mL20OGwfMqU2TNC96FriC6r0eGE9fHSo/OUf07yUliu3HoLgAttLhBtzRDoNZFyB5fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796416170;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Date:
	 Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=uXzWT6Rk8XADbY2Ioge1GaAPcVzPFnlC1z2DNaslnbc=;
	b=uQI64+FS8AylGEM9HcDEzJ0mjKHr5O+JcKi89cZXyLd0HiN5cM4pw853PzmsDr8QQudv
	 6rOk9fVEXbhajVnMo+kzmBCDle2fLgfMVJZsr37+8LOhQ85wbrV7OPrwmWMdGf0MViJ+O
	 20nvBmRnYW9leyc2joh3uHbM4TQJnX77xVEbwsk0Ja4sg6Qx9T0nItvGHJyUDvK9f2bI+
	 TaKG7WCX+3rHyUW2wh2pGcMywYcN2wPaJGTlmKZYMaBgWNiwcvmta5NBN7bxmIZpqbsv6
	 DqKnoup67HZvxrmJ3torSo+xaxrkXYYSqpmh90mgTbMH6u97+YQmnoi++teFva71k5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RpvODRlB;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93C05606A322;
	Fri,  4 Dec 2026 20:29:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93C05606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RpvODRlB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796416169; x=1827952169;
  h=from:to:cc:date:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=uXzWT6Rk8XADbY2Ioge1GaAPcVzPFnlC1z2DNaslnbc=;
  b=RpvODRlBumQlpbSLHZpXvkntKcycR4FKLhHY+vVihoNlQdZY8ugd3QRz
   qsYN0nTzum+FK9EmNk9IEN/AtgbYQvFIk0/uUIuyrFoOK6L164ZS0hFyQ
   XDs9kkac5ccOHvml2z9tqg6uXBoeieKRE667TO2JXwD5coiUEaJhEjq0R
   hXxXzZ+0+KCnivBdP3+0tH3dKirlWZ9J9JpYrGSwYalPlatjd4OESkNYE
   Mau3wgtmbgjBmd2jjzK//4PwZnGBK2Zx0Wzwc3+JmU7T5fpxpOz1CG56K
   uoGI7WU8hCoqBhx34dxcNfHdZI6CPdxvsXCWR1WIJY4b+KUhhHypsfrbw
   g==;
X-CSE-ConnectionGUID: o+MAqUW5Tuqz5OIpxuHm5w==
X-CSE-MsgGUID: 4O4pwUByTtOF5/IyToVtiA==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5510040"
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="5510040"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 12:29:29 -0800
X-CSE-ConnectionGUID: /n3OUTOzR4CMss1OeGMDBA==
X-CSE-MsgGUID: xU5UthX1Q5aRoe4+BCSOPQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="14462649"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.47])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 12:29:26 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: LKML <linux-kernel@vger.kernel.org>, PDx86 <platform-driver-x86@vger.kernel.org>, Hans de Goede <hansg@kernel.org>, Andy Shevchenko <andy@kernel.org>
Date: Fri, 04 Dec 2026 22:28:05 +0200
Subject: [GIT PULL] platform-drivers-x86 for v7.4-3
Message-ID: <pdx86-pr-20261204222805-774129574@linux.intel.com>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Linus,

Here is a platform-drivers-x86 fixes PR for v7.4.

Regards, i.


The following changes since commit 7475ea8b58616b33c04afb976cf0fbaad9dd63fb:

  Linux 7.4-rc2 (2026-11-08 16:22:20 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/pdx86/platform-drivers-x86.git tags/platform-drivers-x86-v7.4-3

for you to fetch changes up to 561661eadfca683c1d32746dbca951c60708cf75:

  MAINTAINERS: Add Ahmed Yaseen as co-maintainer for ASUS notebooks (2026-12-04 14:02:28 +0200)

----------------------------------------------------------------
The following is an automated shortlog grouped by driver:

MAINTAINERS:
 -  Add Ahmed Yaseen as co-maintainer for ASUS notebooks
 -  Update Intel SCU driver maintainer

wmi:
 -  Allow wmi module to load when acpi_disabled is set

----------------------------------------------------------------

 MAINTAINERS                 | 3 ++-
 drivers/platform/wmi/core.c | 9 +++++----
 2 files changed, 7 insertions(+), 5 deletions(-)
