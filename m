Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797634669;
	b=GNwmP99394vX6D/F9HDby8bRhh9eyeOf+5sLSop4dYJgBZSYJm+gkGwJTuXDzMqDo/Xa
	 4SK92oEIJ9LU+4FkisQolMxfC+tqs5O0raSucgZWQuq1yZuF9rPkeiuK1hdQ3AOw8SVrb
	 179hhztGxHZqwYonHii+JDcfyi1qvHDdtC6hV+RPJunI6r/3XbIHPNVNc4+82XQV0JnSQ
	 OA21GRfKHBXFEPlEm6RbDYI95dwXgiRtVJqzIeGDRZRMyfmVsgiA7TxeqQlIW0oLBvHA+
	 HVTi1xSUcA4oEas0heRV34ppvu9XSw9QknFpWuavdXNojZX+aHSZo1W0Dpyj8gxQOLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797634669;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:To:cc:
	 Subject:In-Reply-To:Message-ID:References:MIME-Version:Content-Type;
	bh=Y6TtVO90DqNwW7TK5G9MM7EUqOT9sYERqyNEzjdNs7s=;
	b=3G8Uech5Qr29hE8JkGN4kOjG0MCwUGbnSw9/SHOySIHxUhwDaQSGRd2JPE3js7a9NHG0
	 rB110yK4KP07Sxwhewz1yuUYqAJwV0zB9/scv4bTD5jk74WBCnaRvBA2IEBxvGnsaLmkc
	 tCQQ7dxNBJKfXlGFEs+M4Yzq31RmDtrT2wmj+dwgDUUhrJGLNPMWcxuwrDp4pirsB2pmn
	 kMEVDXUMl53qlOL6IOjPxn6K0tD4wTQEYJE3iuLJL51CxfIieWA3UUs1Wxz4HZXjqZzWn
	 yDNHZYZRP5g5LRl1FrEyyPLFyQDfEq/eNEm1/fmO6MS5gzsz8Dqx/TbqN4JJahDyS4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LpfGmnhG;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7061606A685;
	Fri, 18 Dec 2026 22:57:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7061606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LpfGmnhG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797634669; x=1829170669;
  h=from:date:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=pJR0nACw3oPt+V0mzI1y2a1NC/2P6tJQ651yeZ84+H0=;
  b=LpfGmnhGAo+Ywv0Obeh94c/OqStZqVt1++BhpS7V0Ov2DCzLSbCuQYJ2
   +v1K0emIcsGUlQOt17JLB0uKnIRbNrfOOrp9ENvrYz5IAhvhy5dROK7IQ
   9ug6iDOrbSfGPihYF8Ww7SMWq0oRze+WTKehQJWY0TBSyGSAvXnZjCYHs
   Oh+VziPTYK2KjjEcbQmtW6icEVV/gW6Ca6seF2/nK6VQ2VSnYon/lo0iu
   dTvXbX1k/Ktd5Muto2+sbwWmYDnElMfiNT8k3YxW0cc9UvnvGCfZqTsfX
   ntEAfjTxRUWD6ppiCppY/S8Gde1434U7UU9hS5tze5FVJ1I24DK97R7ip
   A==;
X-CSE-ConnectionGUID: n/q+Pim0TFGamNWDiCBf9Q==
X-CSE-MsgGUID: h3+4qL7mTU6vTC0lhRYQIA==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="192844"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="192844"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 14:57:48 -0800
X-CSE-ConnectionGUID: Ke1EG5WSRIymcwD1xjCNNw==
X-CSE-MsgGUID: ggoFJqG6TDiqyqpjhlEtaA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="18037572"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.243])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 14:57:46 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Date: Sat, 19 Dec 2026 00:57:42 +0200 (EET)
To: Yogesh Gaur <yogesh.gaur@intel.com>
cc: Hans de Goede <hansg@kernel.org>, platform-driver-x86@vger.kernel.org, 
    Xi Pardee <xi.pardee@linux.intel.com>, 
    Rajneesh Bhardwaj <irenic.rajneesh@gmail.com>, 
    "David E . Box" <david.e.box@linux.intel.com>, 
    LKML <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v2 0/5] platform/x86/intel/pmc: Put devices in D3 during
 suspend
In-Reply-To: <20261210040929.1016763-1-yogesh.gaur@intel.com>
Message-ID: <68dc7848-4071-7415-0a69-15ed8b2ef8bc@linux.intel.com>
References: <20261209053109.981058-1-yogesh.gaur@intel.com> <20261210040929.1016763-1-yogesh.gaur@intel.com>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII

On Thu, 10 Dec 2026, Yogesh Gaur wrote:

> The MTL, ARL, LNL, NVL and WCL PMC drivers put driverless devices
> (GNA, IPU, NPU/VPU) in D3hot only at init and on resume. A runtime
> resume, for example writing "on" to power/control as TLP does on AC
> power, brings them back to D0, and the PCI core does not lower the power
> state of unbound devices on suspend. The next s2idle cycle then misses
> PC10 and S0ix (Ubuntu LP 2173730 on MTL).
> 
> Each patch calls the platform's D3 fixup from the suspend callback too.
> 
> Reproduction on MTL (GNA 8086:7e4c at 00:08.0, from LP 2173730; no TLP
> needed):
> 
>   # after boot or a resume, 00:08.0 is in D3hot
>   echo on   > /sys/bus/pci/devices/0000:00:08.0/power/control
>   echo auto > /sys/bus/pci/devices/0000:00:08.0/power/control
>   cat /sys/bus/pci/devices/0000:00:08.0/power_state      # D0
>   echo Y > /sys/module/intel_pmc_core/parameters/warn_on_s0ix_failures
>   systemctl suspend                                      # wake after ~2 min
>   cat /sys/power/suspend_stats/last_hw_sleep             # 0
> 
> With patch 1 applied, the device should be back in D3hot on suspend and
> last_hw_sleep non-zero.
> 
> Testing: the series is built with W=1 and applies on v7.4-rc5 and
> next-20261207. Runtime-tested on MTL.
> Reporter's. ARL, LNL, NVL and WCL follow the same code pattern.
> 
> Changes in v2:
> - Cover letter: add the reproduction steps.
> - Patches 3-5: drop Cc: stable. NVL support is new in v7.2, and on LNL,
>   NVL and WCL the NPU/IPU is normally bound to its driver.
> - Use the documented Assisted-by format.
> - v1: https://lore.kernel.org/all/20261209053109.981058-1-yogesh.gaur@intel.com/
> 
> Yogesh Gaur (5):
>   platform/x86/intel/pmc/mtl: Put devices in D3 during suspend
>   platform/x86/intel/pmc/arl: Put devices in D3 during suspend
>   platform/x86/intel/pmc/lnl: Put devices in D3 during suspend
>   platform/x86/intel/pmc/nvl: Put the NPU in D3 during suspend
>   platform/x86/intel/pmc/wcl: Put the NPU in D3 during suspend
> 
>  drivers/platform/x86/intel/pmc/arl.c | 24 ++++++++++++++++++++++--
>  drivers/platform/x86/intel/pmc/lnl.c | 12 +++++++++++-
>  drivers/platform/x86/intel/pmc/mtl.c | 12 +++++++++++-
>  drivers/platform/x86/intel/pmc/nvl.c | 14 ++++++++++++--
>  drivers/platform/x86/intel/pmc/wcl.c | 12 +++++++++++-

Hi,

Thanks. I've applied this series into the review-ilpo-next branch.

Sashiko seemed to suggest generalizing this so that the D3 device IDs 
would be stored in an array so we don't need to add function everytime but 
can reuse core function to do these fixups. And I agree as it looks we 
will otherwise keep adding these functions ad infinitum, so if you could 
look into refactoring these function into one core function and per arch 
arrays (on top of these changes or what's in pdx86 repo in general).

-- 
 i.

