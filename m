Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796794283;
	b=Lc/T5Kz5OGnOm+PkAdFqJxW2L2mAGG0oFhShRIHvftuyWvu1i5wXb7wem8+Il2faPq3g
	 D1/hpxk2fKofq+fLD5lN3rZv76G21oBA4QY3vOOxk2P7F27xFwmnowcIMjIiXPS002L5v
	 vUpN1BEstQ+QLJQOqUxSMcg/oorevyAucqpamr3mdsx3QZtIGwCTOFNFCHIi3upwjsKyz
	 K9cRbzLPO1ifr7gsW38KvsqUqu9+xRFkS5hSmvIDTJ4jFFOR8t5SB2MfQH21lX7d34obA
	 bnue9eIO9guG5z9nBjA3rdytjkjnZZnoCYQ8muefuSq4UmQ5JZrBSLlZvrjYb9crISA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796794283;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=4/WAhalawHBzEH3eFLP7q97Hx9jhnehJLMIlbPOG4gA=;
	b=MLGXx3t/kQx9So+jMu+e2zOgFdYwx433jnBz8OzKVWWSMQwKgo5sE+qk4vtxLTOJadzQ
	 LcCZNQhd5c1Lrqx0I6z6ud9fzp1LDMCnw2CtASidDJwIYRGQHVmrIueqMbRbUy26qYH+V
	 6LWDbnRN1FPkAYYNTG4vSfCWW+hUmcCMIPB0KZDlDqkBY+26aRyn/MKZTzokP1qTRPjLk
	 L36p/4h4CaP15/hrs9DP1mTbOvOCtFi2zSsbD5OuoEga0CY04BzwWsbFf2QM4lQtevpIL
	 BV2L22vKD0quQPl2Ex1oQY932uAveVh4uVSpeNXKfkftrVt5St1cG65vH+pxhllguXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HBn6+KIx;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26D5C606A31D
	for <platform-driver-x86@vger.kernel.org>; Wed,  9 Dec 2026 05:31:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26D5C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HBn6+KIx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796794283; x=1828330283;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=4/WAhalawHBzEH3eFLP7q97Hx9jhnehJLMIlbPOG4gA=;
  b=HBn6+KIxMz9VVrm/N+zGJaH4GA1JNUPU5K24T5X4G4KHBuDoXMwNuayu
   QSOU7XQUsnbsSscvhcwJgNGHOHmzjmM/gVnhCYBEK1v8uYFpMcyyBMF8n
   KgjrJZGF3CzdGfa1NfMB0Hf6FwFgAGirxDMdNotAdZO9kWJLuACpg/fnO
   w5CntuDMvbZn97SCQ4ag4KqK8ahXk6zZ8UoxTt5mVV0CyLdhT/9m2hckp
   07iBDcfXualdT7GRS0bPXw4gvyuM1z402lLlDBpzZsHbiAUfkWQebG4sU
   l+BYutA0+8L0s9U1k1gNj5PZLsiOeiHvhgb2BegwFBAnRHt2cKjHsLdI+
   A==;
X-CSE-ConnectionGUID: DJW9nBcpSCy9RpZTSO7ObA==
X-CSE-MsgGUID: 7FPxVgBgT9K+31VqpE2Zjw==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5607898"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5607898"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 21:31:23 -0800
X-CSE-ConnectionGUID: 6UA++RmkRGiuuMkgyQJKLg==
X-CSE-MsgGUID: viY2YqjTRjS8rsHG9f2dFA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15277475"
Received: from ygaur-x299-aorus-gaming-3-pro.iind.intel.com ([10.223.75.72])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 21:31:21 -0800
From: Yogesh Gaur <yogesh.gaur@intel.com>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	platform-driver-x86@vger.kernel.org
Cc: Xi Pardee <xi.pardee@linux.intel.com>,
	Rajneesh Bhardwaj <irenic.rajneesh@gmail.com>,
	"David E . Box" <david.e.box@linux.intel.com>
Subject: [PATCH 0/5] platform/x86/intel/pmc: Put devices in D3 during suspend
Date: Wed,  9 Dec 2026 11:01:04 +0530
Message-ID: <20261209053109.981058-1-yogesh.gaur@intel.com>
X-Mailer: git-send-email 2.53.0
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

