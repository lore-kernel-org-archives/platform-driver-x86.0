Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796409887;
	b=ftzG1UoFTn8V5YUx7wsEH+rgcYLMRKaB/REMPLUpnrITpc6m62xM6QrW0A8MuO5S3x/L
	 KoUwMlnuJ7/sUWJcicFx29jHy8t0MA//9ak6YL1/V6fn980mmNaKOreWQ7w7WNTPfPta0
	 u/KCuDwllRe/9EH3cXeskiAHqWGIeIi4w2LqlGEnkToJnZoFXkL3MDJ8RIc/x0FZiLCk9
	 CQ2QurdKG1eHQWWmrHRVwXeIdWPJaPMbXCd4QjMQ22HjEaHXvmmmsmUSdmpt7QDRYa17N
	 sGKngHBabMju6vZzEg6xE/D5i2a3qb7VOtEbP+8qkR5/iYnTOSbsomYBkifahti0ylA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796409887;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=+6TTNfz0NERVJYl1dUk4rVS0r2ilIMJI+RGSDTL4+/w=;
	b=jye7oPbhr38GcY/4vl437RRXskWruIKwLopl0yzNYDlUYMzzKNJWMrQPm6PlmGaZaGEQ
	 HSv152UY/ucxwLjEw3+s2TOkLmHX6Gc6UibKMkUks+muezyIWfixlfjLuOvHhXsD5aqiE
	 qTxdATLOnw5HDCLBlgBK/DKkWBG6VJrwGbZkXaBVRTPfKV/uhofEL6+Yr74HQ8aZ/wzef
	 udJ2DCnBhW0Tqr9BDdfoXqs+ETsFZDvrHOsdqzzEY5msQRzple4A6+2gNNQVoNGmedMii
	 jqfDXOOLTlXECK/P/WWEdEP1mbXp3tzBdWM6kpmCIDs6ryS/zttOVKHTVZl64EqiIoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="n/Y7THgJ";
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87F2B606A33B;
	Fri,  4 Dec 2026 18:44:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87F2B606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=n/Y7THgJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796409888; x=1827945888;
  h=from:to:cc:in-reply-to:references:subject:message-id:
   date:mime-version:content-transfer-encoding;
  bh=+6TTNfz0NERVJYl1dUk4rVS0r2ilIMJI+RGSDTL4+/w=;
  b=n/Y7THgJcXsmSpuBffOZ0DMbOWw/wLLAyVw7nbl767PKx0/bQ8blPhji
   MLj2M6X+Iq7QRPbxeEqazUN939LRfhNXxIITVniReTCXKkwuib8zg/wnv
   zHQ40FW6Q1Vz/GKwRfnEpv47c/jsn83/bZY1g4iPlBjtdgGw8ZmA8bn4N
   Stb4qcAecO9s2o2Es7aBEsEmZ09/Lg9V/bsrkdMX4e3kT68E1bdFGzc4J
   3RjpH8EORBxEi8NPh7JkeResvJ6In1RadGtayWepk0h1Nj3/QKwKdnBBl
   P38H82urw6hsaeIcpmE+tvCjjNxJRgiJGmC3ZbdUETG+bdr+alnquc+/3
   Q==;
X-CSE-ConnectionGUID: K2euOf0NTGGmZFZSL4GJwg==
X-CSE-MsgGUID: QpDXrXJ+QL26NZAcU6OSuw==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5313277"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5313277"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 10:44:42 -0800
X-CSE-ConnectionGUID: rze00fGYQZyYI2cq5iS4ig==
X-CSE-MsgGUID: 905IgepnS7mzh5djf4yqnQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14199917"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.47])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 10:44:40 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: luzmaximilian@gmail.com, platform-driver-x86@vger.kernel.org, 
 Jan Baisch <jan.baisch@protonmail.com>
Cc: hansg@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <tFBQSOg6K9g5HOowRo8KoZG-Y15izMI0sXN0GP6gf05nIxHc2KB2j_Btfm4gaZNgHwVAIx72Kcyf3r8h-DDjtWroVqCvsXO0P2pAtrc4huE=@protonmail.com>
References: <tFBQSOg6K9g5HOowRo8KoZG-Y15izMI0sXN0GP6gf05nIxHc2KB2j_Btfm4gaZNgHwVAIx72Kcyf3r8h-DDjtWroVqCvsXO0P2pAtrc4huE=@protonmail.com>
Subject: Re: [PATCH] platform/surface: aggregator_registry: Add Surface Pro
 12 (Intel)
Message-Id: <179640987522.24655.8083662553900797859.b4-ty@b4>
Date: Fri, 04 Dec 2026 20:44:35 +0200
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

On Sat, 14 Nov 2026 09:18:46 +0000, Jan Baisch wrote:

> The Surface Pro for Business 13-inch 12th Edition (Intel) uses the
> MSHW0743 ACPI ID for its Surface Aggregator platform hub. Map it to
> ssam_node_group_sp9, which the Surface Pro 9, 10 and 11 Intel already
> use.
> 
> Tested the registry entry on CachyOS 7.1.6. It enabled battery and AC
> reporting, the Flex Keyboard and touchpad, and the fan, thermal and
> platform profile devices.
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
[1/1] platform/surface: aggregator_registry: Add Surface Pro 12 (Intel)
      commit: 31a5db1af45e35d66e473b9e11e3b1ad8c652ab4

--
 i.

