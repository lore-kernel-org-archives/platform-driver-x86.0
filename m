Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797638918;
	b=NLfiEL6dgtcGHNYyNdIPEnli5rg6o1FqCblBemxD8d4sJX/Jq3Kx5HiMPxW+nSF6633p
	 nMnCLvtjV8pdxORRSJy452w1Qm1HCIfWE9ccxZDRAXdOBwwco+znS26p4B+VxiBJWv2kE
	 ajIvCc6gaelCGKDz946NQIL8sMF3LaqVWJoI0V9Mq1XOD/m3i1K0HxwCKFT86yIzdsQlW
	 VFvXHwWX09ENiesL5BdzZh0f8H9G8zzV+x69jGtU5i+ElsMvZ4rM7CGlRxSVjh5q3LmmH
	 HpIrkSsO+ZcrHyXW8QhLz9B0ct5/VPhx4lNgOzBM9fO6C0dNegMK+Py8uzQd94X3nfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797638918;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=JfqJBbQhOayp3H0o4+XcpzTjmzjD8S9WPVTQxDiI+Pc=;
	b=dULs7H2NWEZtpcnjIUqnYFBqZ+ZA4o+pHMK+iR6PX30Zu/5pgsVcPOqS4z9+wdjmzcYF
	 aEw1cRc8RIi2lWmcVn52FI4gWpDY+eQjQU5elATPAyBvblR5ynvkW4vLzFdBeNJXuw/34
	 cvMUiB9dfzmJLdPzyXgBlUzkBIjGT9S7r8had1EtRolPougFRIvFX8gM8dubJMIG3C+T7
	 PMVnqG8/O4f8O7PPMwAOaJKuibNXALSfT+5PdFlbza+UiFMpVKVOzcVUciNDOXmux4jeV
	 vx42CrD5Jzhn1h/E5v55fUrHQrRCtngChfd4+sLfQZoITtXhiW7dYJLnWJE8B5nahaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ATYBz+SP;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E81D5606A32D;
	Sat, 19 Dec 2026 00:08:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E81D5606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ATYBz+SP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797638918; x=1829174918;
  h=from:to:cc:in-reply-to:references:subject:message-id:
   date:mime-version:content-transfer-encoding;
  bh=JfqJBbQhOayp3H0o4+XcpzTjmzjD8S9WPVTQxDiI+Pc=;
  b=ATYBz+SPJ5WpaxShTMq15fNLqHOlXHB3PFAYeKz/rU9l/7EF04wsVWf1
   vhl0/X5zBAYya806R3fl1Raxt3m+GIoRqiFtHAUwFFHKaIICBYtmo3zEL
   JOfBT5vDg8M1fB98EnlPfo275WKLZdSkp4D0E6GL6QMXPkEG6HVnG+bVx
   /J6hAYXrl5By9XhccCwbW00xdr0pdGnnM8fwViE3aCOa6FkzvgxSmYiIQ
   4x5eMQ4vJ4MbbPqGELFgEiqi4qETi0WW+oyLKMNJTES1Xodkw83wzhInv
   sDkE+TLWNZ3x/CF+yevrGSr3RcFbSr1sE6991A2lp+JkQbcJa90gmE9gM
   A==;
X-CSE-ConnectionGUID: moKi3NevTO+Ojrrla12B/Q==
X-CSE-MsgGUID: yYj65+2KS8W1mrAgRkypQg==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6750469"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6750469"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 16:08:37 -0800
X-CSE-ConnectionGUID: i2ZWX3XxSbS9kTGkat9YiA==
X-CSE-MsgGUID: luyGBhyyRVexIbdzacDxEQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="18289054"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.243])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 16:08:30 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: Lee Jones <lee@kernel.org>
Cc: linux-kernel@vger.kernel.org, 
 "Derek J. Clark" <derekjohn.clark@gmail.com>, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Basavaraj Natikar <Basavaraj.Natikar@amd.com>, 
 Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
 Hans de Goede <hansg@kernel.org>, 
 Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>, 
 Jorge Lopez <jorge.lopez2@hp.com>, Kees Cook <kees+treewide@kernel.org>, 
 Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>, 
 Linus Walleij <linusw@kernel.org>, 
 Mario Limonciello <mario.limonciello@amd.com>, 
 Mark Pearson <mpearson-lenovo@squebb.ca>, 
 Muhammad Bilal <meatuni001@gmail.com>, platform-driver-x86@vger.kernel.org, 
 Rong Zhang <i@rong.moe>, Shyam Sundar S K <Shyam-sundar.S-k@amd.com>
In-Reply-To: <20261216145656.2305738-1-lee@kernel.org>
References: <20261216145656.2305738-1-lee@kernel.org>
Subject: Re: [PATCH v3 00/10] platform/x86: Fix lifetime, bounds, overflow,
 and IRQ ordering bugs
Message-Id: <179763890500.7007.328414563207302229.b4-ty@b4>
Date: Sat, 19 Dec 2026 02:08:25 +0200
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

On Wed, 16 Dec 2026 14:55:42 +0000, Lee Jones wrote:

> These issues were reported by Sashiko.
> 
> This v3 resends the full ten-patch series as requested by Ilpo Jarvinen
> so the entire set can be replaced cleanly with all collected review tags
> and the latest hp-bioscfg review feedback folded in.
> 
> v2 => v3:
>  - Rebase onto latest linux-next
>  - Collect all v1 and v2 Reviewed-by tags on unchanged patches (Mario
>    Limonciello, Rong Zhang, Muhammad Bilal, Hans de Goede, Mark Pearson)
>  - hp-bioscfg (patch 4): also bound firmware count by LOG_MAX_ENTRIES
>    (254) per Muhammad Bilal and fix Fixes tag to point to
>    surestart-attributes; drop prior Reviewed-by tags following rework
>  - hp-bioscfg (patch 6): express alignment and read width using
>    sizeof(*integer) and a u32 pointer per Muhammad Bilal; drop prior
>    Reviewed-by tags following rework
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
[01/10] platform/x86/amd: pmc: Release devres group before pci_dev_put()
        commit: d26190e4cf056ce2256516338253a443f27613c3
[02/10] platform/x86/amd: pmc: Check SMU command errors when fetching DRAM address
        commit: 29991c4417d29b7c3ececcdc98803951389890fa
[03/10] platform/x86: hp-bioscfg: Propagate negative instance ID on attribute store
        commit: 330dc5bf003412dadff81cc2a4e613c9c8b12486
[04/10] platform/x86: hp-bioscfg: Avoid integer overflow in audit_log_entries_show()
        commit: 00aa89c91a39495040baeb623cb73a09c883246c
[05/10] platform/x86: hp-bioscfg: Store sysfs kobj only after sysfs_create_group()
        commit: cde14f9b4a507a5011290ae605d668f0be59a72d
[06/10] platform/x86: hp-bioscfg: Account for alignment padding in hp_get_integer_from_buffer()
        commit: 6e3b7498bbb079a2955cac9b86365bc070ad8c28
[07/10] platform/x86: lenovo-yogabook: Free IRQ before yogabook_remove()
        commit: 58c3ecce9f2ef815caf4651fe2a7c20baa4c007d
[08/10] platform/x86: lenovo-yogabook: Request IRQ after yogabook_probe()
        commit: d5097945ff7e7a6046ea718df2ecf10845d7df66
[09/10] platform/x86: x86-android-tablets: Avoid use-after-free of adap->dev on error
        commit: 967d1e5f2d6143ff936e339d760ed677a8d1d01d
[10/10] platform/x86: x86-android-tablets: Put local pinctrl on error in Lenovo codec init
        commit: 4962d79f7da3f4f68fe82d4223544bd28cb3e1fe

--
 i.

