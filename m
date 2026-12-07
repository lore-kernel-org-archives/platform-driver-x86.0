Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796642234;
	b=ulRvaThiLpchBWVAv7kvFj3LFHC6Y/zZG5aoM8R1Rh3g2dkNjuapD1iBbC8lKaKmHF5+
	 XM2hC1JIZQBDi/ysZ/PYS4MHxAEYOjsVLOv0YWnLsvpl37jTBWxhYIw0TBlnyqcHrXM4r
	 wz5nqTJCrfq1k+OJt2DrOLFjkfv+BjMzHLly7Ho9HKu5bxXQm3fAnkWMsohzcDXER0nld
	 JjVHj1gZ3X5CQ6r0LncGNm5gPMFmxvGhReGcXhzg+ErJ6xyB5B1fQtmpSWr6i4zPLbezD
	 Ghd8tdbZWHT/6Xol36Nc/rDVMD8CGgQHc1aB+2nKpZ0AC4zH1u9PANXjoN4xPuiq9Bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796642234;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=tJWVYsRMLMwEGNYcGdna5bUzJuXik6dfO5THz9/WpEM=;
	b=pVcWjoUoLXLawWqab7AWmBCIz3jkuGCS0VvUb1+qcFqD32UWd1mnLNHstTmd0WmttDF1
	 bcZST0nbpdu3gNBLsE3CgGv1YjyFl2LT8E0lV0XXnXx1QynlDcklVgOr/DizrZv2MdzAv
	 3BXeAxIqJRTFSZ+9aAbPC66Oeo70nRfyAvqPvP3CtWcRytQQYdTe0XvefO52qdE6lnN5H
	 h2PA1KfansaLjxvCAf0L6Nx8ekR3pNlxgxrCRVIzqja1SgABMxIWsdX0Hia3pjsvnQFJy
	 mXJIKDGk6dMRZbNTDOjhBApwc6LlEcs946Bp0yyVJvUzsrcQH7oktyImO9hhXV+Sz8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ibq9rPvA;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E468F606A31D;
	Mon,  7 Dec 2026 11:17:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E468F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ibq9rPvA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796642234; x=1828178234;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=tJWVYsRMLMwEGNYcGdna5bUzJuXik6dfO5THz9/WpEM=;
  b=ibq9rPvAdD4UArBVL3aHJxMxJ7KRjk+G60M6788ewLfi4g7Kz2FPiyag
   xaVYdb7W6Q9lgXMr5cpa10CJC1b7nSOc5+0izyrRQa6hTF7gfcwKE+9y2
   z9x8NOM61Ee7NTY9lPza1h6F+m0YFEyMuWKS/apU5LyQl45aOfI6P2ct8
   iuvq3Entpsw2qC8ai/Qj2CyG/B+eQPTceZw6kIMnHZS4UVllt+mAQ5kug
   r2iINo9P+QNyP1Sw1CZWdfR7O8IGc0ssU6yAkBvdOFk2JALpU/o6/uu7u
   u/ehu8RGvI2nwnIJGWOmGE2YDJBIQQsYBc0ryHkcOQgekTDLvU7NOLpvB
   w==;
X-CSE-ConnectionGUID: q/q1wH58TcOEFoYa4TTu6g==
X-CSE-MsgGUID: I9nFBYR2R22MNU0RIsSEIA==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5437483"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5437483"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 03:17:14 -0800
X-CSE-ConnectionGUID: 1gM8mi/mSkO0eFLam/TeLQ==
X-CSE-MsgGUID: MjlWacHlQ8a5bW7V4R+m9A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14822886"
Received: from carterle-desk.ger.corp.intel.com (HELO localhost) ([10.245.245.251])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 03:17:11 -0800
Date: Mon, 7 Dec 2026 13:17:09 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Ian Rogers <irogers@google.com>
Cc: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>,
	Hans de Goede <hansg@kernel.org>,
	Ilpo =?iso-8859-1?Q?J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Mika Westerberg <mika.westerberg@linux.intel.com>,
	Andy Shevchenko <andy@kernel.org>,
	platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] platform/x86: Set missing .owner = THIS_MODULE in
 char device fops
Message-ID: <axaVtU_B8tay3fMC@ashevche-desk.local>
References: <20261206172031.3905475-1-irogers@google.com>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261206172031.3905475-1-irogers@google.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Sun, Dec 06, 2026 at 09:20:29AM -0800, Ian Rogers wrote:
> Two modular platform/x86 drivers register character devices without
> setting .owner = THIS_MODULE on their struct file_operations:
> 
>   1. isst_if_common (CONFIG_INTEL_SPEED_SELECT_INTERFACE=m) registers
>      /dev/isst_interface via misc_register(). misc_open() relies on
>      fops_get(iter->fops) to pin isst_if_common.ko; while isst_if_open()
>      pins registered sub-driver callbacks, nothing pins isst_if_common.ko
>      itself when no sub-drivers are registered (e.g. ISST_IF_MSR_COMMAND).
>   2. intel_scu_ipcutil (CONFIG_INTEL_SCU_IPC_UTIL=m) registers its char
>      device via register_chrdev(), which copies fops->owner into
>      cdev->owner. While scu_ipc_open() pins the SCU IPC provider, nothing
>      pins intel_scu_ipcutil.ko itself while the char device is open.
> 
> Background: Following the Linux Plumbers Conference discussion [1], the
> __must_init macro (wrapping Clang's require_explicit_initialization
> attribute) has been queued in driver-core-next for v7.5-rc1 (commit
> b8a53320a885 ("Compiler Attributes: Add __must_init macro"), alongside
> its initial user on struct kobj_type::release). These standalone fixes
> were found while auditing .owner fields across kernel registration
> structures and miscdevice/chrdev file_operations ahead of follow-up
> __must_init work after v7.5-rc1.
> 
> [1] https://lpc.events/event/20/contributions/2392/
> 
> Tooling note: An AI coding assistant helped scan call sites, verify
> Kconfig tristate eligibility and Fixes commits, and draft the
> changelogs. Both drivers were build-tested as modules with LLVM=1
> (x86_64 allmodconfig) and checked with scripts/checkpatch.pl --strict;
> not runtime-tested on hardware.
> 
> Ian Rogers (2):
>   platform/x86: ISST: Set .owner = THIS_MODULE in
>     isst_if_char_driver_ops
>   platform/x86: intel_scu_ipcutil: Set .owner = THIS_MODULE in
>     scu_ipc_fops
> 
>  drivers/platform/x86/intel/speed_select_if/isst_if_common.c | 1 +
>  drivers/platform/x86/intel_scu_ipcutil.c                    | 1 +
>  2 files changed, 2 insertions(+)
> 
> base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
> prerequisite-patch-id: 966f215f53d656dcba12a732318ffa81f727cb40
> prerequisite-patch-id: 4ee682f4a68b627e44d1974ad553f2575020cb9d

If there are dependencies, this series may not be applied without the other
party to provide an immutable tag/branch (and this all has to be mentioned in
the cover letter), otherwise, make your baseline clean first.

-- 
With Best Regards,
Andy Shevchenko


