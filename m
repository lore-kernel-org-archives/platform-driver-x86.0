Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796875785;
	b=lbH5VxCnQbuDLmA743fyF8y4NaPIN/CW0QmhdI3HpVrVWY8zz2QUlTct+BkL7U760YSr
	 NmQc8P2vo29c7/MGd3VPzwcHlPlbOYuv3iayaGsG+4ig5WsR01QlyU3cg+yt36u1hNUnP
	 Bs0B2EzEhFporrbFdaW5crVGzgwwQrDgs//2f+K4EkEilP4XwtsLIbqoaSVEQshn8lEg5
	 juQd1xP3LLrhIBpIGOp/ucqJ32Xsgjmr9Rb46y9pdBcAhsPEumF8AxRGU8kJdgKLgGc14
	 EkgSA2XuZBxHb0znCTREV3oOxzWuE0SvVOejuymWikDCRlvzgMoZg5E4TtfG1K4H72Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796875785;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KmcSJzf30V4Q8ZpcbDJBwSR+SIcAP0ykwF1L37rxFUU=;
	b=oPZ2BZMj0HIh0HfdpzPMTRxyUhKr5jNSHscpZwfA0kKfZlINQTG21hmoMq4iwOtzZrTd
	 E9oJCLUmXdA3fb0bhvbjc3GhuJEAwX5Nv+p/de2xx7M0s2a7GLUPuocCA6PazK0d9bmC2
	 y4i2VkNguB4xb7hb38N9gAA/wOZ0SvzZNizu8bI2nTnKAYVGec9zbGWzV/tR3XwGXmU9Z
	 xQYNOGEv5XVjCMeyNPchusruTXTkZqWLEmfwBkuT0YL4ZS1Cq5opOV6OD7IZOj0mu6AIk
	 o5rEvVO6MDNRG+qIQ/U4bApyOEeA+a/KmRJYZEgniEDDtpeCz02ya9rpQDKjNNWchPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="VES/w88l";
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9365A606A31D;
	Thu, 10 Dec 2026 04:09:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9365A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VES/w88l
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796875783; x=1828411783;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=KmcSJzf30V4Q8ZpcbDJBwSR+SIcAP0ykwF1L37rxFUU=;
  b=VES/w88l9IIKgCbQwDQEZVagcdLmmXP7IrGSXv6Opeh4f+pxTDWq7d/w
   1eydBjV10o9E56uyAKxkl1D5iLkuSypM9++7y6F0S6Z7ILDoEOyyB3bm6
   CAc4tbhU0W2yyqRbMqFlDkKfGoisSl4bz8heTysmUhVglH9wT2gt9Hhzo
   yA8O4kraPk+Pe0INPsPX61T9nFY4CQyNnWNE/A3fIiikhffl5J7Z2sGmW
   SMmqGNOHrL6NLskbrNl0+lupRuEkSXcqh6cOoqJEIbIedAQrpFweaH6Hn
   Wi32Wfx7uIJ94vO8/Jd6JJj2ZFCTX9o52oO2o5KICGXpBrXc3tOKRhxWq
   w==;
X-CSE-ConnectionGUID: n1qTLjUYQ0qPNwxGcj+usQ==
X-CSE-MsgGUID: spZKMDdSSzONnI/OMvdJ9A==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5769557"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5769557"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 20:09:43 -0800
X-CSE-ConnectionGUID: 7C7W3nKeSEKT82ulgl21FA==
X-CSE-MsgGUID: 6zXmpvcgR2OJlUFk0KqxTQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15657385"
Received: from ygaur-x299-aorus-gaming-3-pro.iind.intel.com ([10.223.75.72])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 20:09:41 -0800
From: Yogesh Gaur <yogesh.gaur@intel.com>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	platform-driver-x86@vger.kernel.org
Cc: Xi Pardee <xi.pardee@linux.intel.com>,
	Rajneesh Bhardwaj <irenic.rajneesh@gmail.com>,
	"David E . Box" <david.e.box@linux.intel.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/5] platform/x86/intel/pmc: Put devices in D3 during suspend
Date: Thu, 10 Dec 2026 09:39:24 +0530
Message-ID: <20261210040929.1016763-1-yogesh.gaur@intel.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209053109.981058-1-yogesh.gaur@intel.com>
References: <20261209053109.981058-1-yogesh.gaur@intel.com>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The MTL, ARL, LNL, NVL and WCL PMC drivers put driverless devices
(GNA, IPU, NPU/VPU) in D3hot only at init and on resume. A runtime
resume, for example writing "on" to power/control as TLP does on AC
power, brings them back to D0, and the PCI core does not lower the power
state of unbound devices on suspend. The next s2idle cycle then misses
PC10 and S0ix (Ubuntu LP 2173730 on MTL).

Each patch calls the platform's D3 fixup from the suspend callback too.

Reproduction on MTL (GNA 8086:7e4c at 00:08.0, from LP 2173730; no TLP
needed):

  # after boot or a resume, 00:08.0 is in D3hot
  echo on   > /sys/bus/pci/devices/0000:00:08.0/power/control
  echo auto > /sys/bus/pci/devices/0000:00:08.0/power/control
  cat /sys/bus/pci/devices/0000:00:08.0/power_state      # D0
  echo Y > /sys/module/intel_pmc_core/parameters/warn_on_s0ix_failures
  systemctl suspend                                      # wake after ~2 min
  cat /sys/power/suspend_stats/last_hw_sleep             # 0

With patch 1 applied, the device should be back in D3hot on suspend and
last_hw_sleep non-zero.

Testing: the series is built with W=1 and applies on v7.4-rc5 and
next-20261207. Runtime-tested on MTL.
Reporter's. ARL, LNL, NVL and WCL follow the same code pattern.

Changes in v2:
- Cover letter: add the reproduction steps.
- Patches 3-5: drop Cc: stable. NVL support is new in v7.2, and on LNL,
  NVL and WCL the NPU/IPU is normally bound to its driver.
- Use the documented Assisted-by format.
- v1: https://lore.kernel.org/all/20261209053109.981058-1-yogesh.gaur@intel.com/

Yogesh Gaur (5):
  platform/x86/intel/pmc/mtl: Put devices in D3 during suspend
  platform/x86/intel/pmc/arl: Put devices in D3 during suspend
  platform/x86/intel/pmc/lnl: Put devices in D3 during suspend
  platform/x86/intel/pmc/nvl: Put the NPU in D3 during suspend
  platform/x86/intel/pmc/wcl: Put the NPU in D3 during suspend

 drivers/platform/x86/intel/pmc/arl.c | 24 ++++++++++++++++++++++--
 drivers/platform/x86/intel/pmc/lnl.c | 12 +++++++++++-
 drivers/platform/x86/intel/pmc/mtl.c | 12 +++++++++++-
 drivers/platform/x86/intel/pmc/nvl.c | 14 ++++++++++++--
 drivers/platform/x86/intel/pmc/wcl.c | 12 +++++++++++-
 5 files changed, 67 insertions(+), 7 deletions(-)


base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.53.0

