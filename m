Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796763130;
	b=lB654gJGmQQh6Bl+nvuVbe0S3d5mcZV4fL7Bhc/pe6CckXLOQqZv0y3qMAnMrHkCfdzR
	 8V+z0X41nxOzkM5cku6oXAK9zw5YSxylXN6m7wkHqkTQmKACgj/5qjaCOEEgFQYvM7EVK
	 5ihGeO97CyrvX2avdTuWol0IMTO8qX+R2XVIF+wujMaioB93o8NO0wKaEjick7ocRCg0n
	 zNEmdF/IdZP/ZzTn6MbRGD7TrYbBV4kpg0DJ9AYem3N7tk++LU7FG0BeyxNuPQ3KGkKsQ
	 g+vkr7k9EeqxJpQ0UI7OoOvyuTEgaWyQ/B9yMSfGflMXn1gVbkLIGLwE9bD2T1IRtoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796763130;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=/DqkOnhTjraIjTg5FC3s93NwSN1nEotNl7LjzRo38qA=;
	b=RWA1W0nWJ9Qv+nVAbzOlGoGEKTLnuAKJpbf+jpPLYNfipANPmuv47Jh3rFImKqHgtIhr
	 /bkHv1IjTdajgZd5dgZ/XXOCpbwMTfSUfhKa6/ShbayA5r7HCjbDyvg6K6KezW0E/8AUK
	 GUNd2OcBEqefl8GM98QrXRFQqMiCVeaHZ+wU3F8vefQurbbss4kd7Q1k7TjTUQK58jGhN
	 UQy05yty+COmuQ3miThVkyND6wNko/Um/Kbylcvqfa5oZtTiGOez2z+iAg2B9RJTa9t2g
	 SEu4Kpgbc5YFurYz3TfbUZlQ3blNo5zOr9AG/6qXOaXHNRVNSv1/oIWcS1bkRHEG4fQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=euV7Sd4O;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28B7C606A31D;
	Tue,  8 Dec 2026 20:52:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28B7C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=euV7Sd4O
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796763129; x=1828299129;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=/DqkOnhTjraIjTg5FC3s93NwSN1nEotNl7LjzRo38qA=;
  b=euV7Sd4OOD4oJHh6f3tGl3gQbj/WC26GhCasX5dMziuyUHyqwDqUg24n
   JZI2D3qBIouvTxNCkivJ5+VySFzwRTW0wfQNgvsC2AKcLpz3NHbGYdc0K
   1zhotM5riDFUOaBdwyfpoJTROk9BK3fGS5kVZU9Z946bJuyo5eCeYs0w1
   hypiQ6mPnN8/NMciNKaXMwkfFU308bSlQw1NhfChSTYRtVT7+M97D135X
   jOdMUl2docspzl1MlVKhce7KEqp3q1IHYpcl5Trft7xieV65D1Xm5y3kN
   h2sQOVk0HNPj/HDXSJoiWZ8LGxf5B+lgJcWTWLCwCxCdvafFsAN2OZ5bk
   g==;
X-CSE-ConnectionGUID: v5+P5Cf+SoiS2dcjIpQaNg==
X-CSE-MsgGUID: mGkxWN2OToWqJ1R5T99z3g==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5730495"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5730495"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 12:52:08 -0800
X-CSE-ConnectionGUID: fmzcWjuFRRa2upZnqZVvbg==
X-CSE-MsgGUID: L47d3uy6T0qNE71RBH4r6w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14889373"
Received: from xpardee-mobl.amr.corp.intel.com (HELO [10.246.169.130]) ([10.246.169.130])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 12:52:08 -0800
Message-ID: <2c16d9ba-1d01-4704-a0a0-b9f061f1f80a@linux.intel.com>
Date: Tue, 8 Dec 2026 12:52:07 -0800
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] platform/x86/intel/pmc: Fix the register map on 100 and
 200 series PCHs
To: Daniel Betz <dnlbtz@gmail.com>,
 Rajneesh Bhardwaj <irenic.rajneesh@gmail.com>
Cc: Hans de Goede <hansg@kernel.org>,
 =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
References: <CAH5ZuK96PB4dwHxHLKGA8xxL9tT_0Jr3=LuVfjWpVXK+Y_gV2Q@mail.gmail.com>
Content-Language: en-US
From: Xi Pardee <xi.pardee@linux.intel.com>
In-Reply-To: <CAH5ZuK96PB4dwHxHLKGA8xxL9tT_0Jr3=LuVfjWpVXK+Y_gV2Q@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Daniel,

Thanks for the patch. The diagnosis looks right.

Angel Lindo sent a patch for the SPT-H part of this on 5 Oct, which I 
reviewed on 16 Nov:
https://lore.kernel.org/all/20261005-intel-pmc-spt-h-v1-1-78c98e4f4620@gmail.com/

Please coordinate with him so we don't end up with two competing 
patches, and credit him if you reuse his work. The same comments apply here:

1. Drop the Fixes tag. This adds device IDs rather than fixing a 
regression, and the tag would pull it into stable.
2. State in the commit message that spt_pfear_map is the SPT-LP layout, 
so pch_ip_power_gating_status is incomplete for the extra SPT-H 
controllers (SPD/SPE).
3. Union Point (0xa2a1) is untested. Please split it out, or get a 
Tested-by from a 200-series system.
4. The diff headers and the Fixes tag are line-wrapped, so the patch 
won't apply with git am. Please resend with git send-email.

Thanks,
Xi

On 12/5/2026 5:54 AM, Daniel Betz wrote:
> spt_core_init() tells Kaby Lake from Coffee Lake, which has the same
> CPU model but a Cannon Lake PCH, by looking for the Sunrise Point PMC.
> It looks only for the Sunrise Point-LP PMC (0x9d21), so systems with a
> Sunrise Point-H PCH (PMC 0xa121, the 100 series and C230 chipsets) or
> a Union Point PCH (PMC 0xa2a1, the 200 series chipsets, which the
> Z370, H310C and B365 boards also use with Coffee Lake CPUs) get the
> Cannon Lake register map. The Sunrise Point PMC reads all-ones at the
> Cannon Lake offsets: pch_ip_power_gating_status shows every IP as
> "Off", ltr_show shows 0xffffffff for every IP, and
> slp_s0_residency_usec shows all-ones times the counter step. On
> suspend the driver writes its LTR ignore mask to 0x1b0c, which this
> PMC does not decode, and not to LTR_IGNORE at 0x30c.
>
> Add both PMCs to the IDs that select the Sunrise Point map. The 200
> series datasheet (335193-006) lists the same PMC memory mapped
> registers as the 100 series one (332691-003EN), with the same offsets
> and defaults, and the same fields in PM_CFG, MTPMC, SLP_S0_RES,
> CIR31C, PPFEAR0 and PPFEAR1. Neither documents the LTR registers. The
> Cannon Lake PCHs of the other Coffee Lake systems carry other PMC IDs,
> so they keep the Cannon Lake map.
>
> Tested on a MacBookPro14,3 (Kaby Lake-H, 100 series PCH, PMC 0xa121):
> with the patch, pch_ip_power_gating_status, ltr_show and
> slp_s0_residency_usec show what the PWRMBASE registers hold when read
> through /dev/mem; ltr_ignore and ltr_restore set and clear the IP's
> bit in LTR_IGNORE at 0x30c; after a hibernation LTR_IGNORE reads as
> before it. Not tested on a Union Point system.
>
> Fixes: 661405bd817b ("platform/x86: intel_pmc_core: Special case for
> Coffeelake")
> Signed-off-by: Daniel Betz <dnlbtz@gmail.com>
> ---
>   drivers/platform/x86/intel/pmc/core.h | 4 +++-
>   drivers/platform/x86/intel/pmc/spt.c  | 5 ++++-
>   2 files changed, 7 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/platform/x86/intel/pmc/core.h
> b/drivers/platform/x86/intel/pmc/core.h
> index e55164e58..2981d1491 100644
> --- a/drivers/platform/x86/intel/pmc/core.h
> +++ b/drivers/platform/x86/intel/pmc/core.h
> @@ -34,8 +34,10 @@ DEFINE_FREE(pmc_acpi_free, void *, if (_T) ACPI_FREE(_T))
>   #define LPM_REG_COUNT		28
>   #define LPM_MODE_OFFSET		1
>
> -/* Sunrise Point Power Management Controller PCI Device ID */
> +/* Sunrise Point and Union Point Power Management Controller PCI Device IDs */
>   #define SPT_PMC_PCI_DEVICE_ID			0x9d21
> +#define SPT_H_PMC_PCI_DEVICE_ID			0xa121
> +#define UPT_PMC_PCI_DEVICE_ID			0xa2a1
>   #define SPT_PMC_BASE_ADDR_OFFSET		0x48
>   #define SPT_PMC_SLP_S0_RES_COUNTER_OFFSET	0x13c
>   #define SPT_PMC_PM_CFG_OFFSET			0x18
> diff --git a/drivers/platform/x86/intel/pmc/spt.c
> b/drivers/platform/x86/intel/pmc/spt.c
> index b50534aa2..feeaa99f7 100644
> --- a/drivers/platform/x86/intel/pmc/spt.c
> +++ b/drivers/platform/x86/intel/pmc/spt.c
> @@ -138,6 +138,8 @@ static const struct pmc_reg_map spt_reg_map = {
>
>   static const struct pci_device_id spt_pmc_pci_id[] = {
>   	{ PCI_VDEVICE(INTEL, SPT_PMC_PCI_DEVICE_ID) },
> +	{ PCI_VDEVICE(INTEL, SPT_H_PMC_PCI_DEVICE_ID) },
> +	{ PCI_VDEVICE(INTEL, UPT_PMC_PCI_DEVICE_ID) },
>   	{ }
>   };
>
> @@ -146,7 +148,8 @@ static int spt_core_init(struct pmc_dev *pmcdev,
> struct pmc_dev_info *pmc_dev_in
>   	/*
>   	 * Coffee Lake has CPU ID of Kaby Lake and Cannon Lake PCH. So here
>   	 * Sunrisepoint PCH regmap can't be used. Use Cannon Lake PCH regmap
> -	 * in this case.
> +	 * in this case. Union Point PCHs, also used with Coffee Lake, have
> +	 * the Sunrise Point regmap.
>   	 */
>   	if (!pci_dev_present(spt_pmc_pci_id))
>   		return generic_core_init(pmcdev, &cnp_pmc_dev);
