Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796868230;
	b=YasRmVxjMXFN9s0EB3IVr38gTHQQXcmURpSej2ezYqSBV6nrkv9+eMi91wMJ2eT8vKwE
	 bIAU4KWnzD5jNx1Uyex3xIqjQWOdIzt6Vn2t4+VIrLkLQ8UnGvc5+3X7lAR/I045Js5Ig
	 4BzvLCRt34w/mnknttlpUeLwOQ+VNTlxso9Y8IQ9MLf5aFZ6E851X4uOU3cNCbFt0iZX6
	 P7FWyT9weuTw6yw5ug5o9nkMVAfp1Co03FtBqmiaP+Pr7ocQ3sJyI05L/LYrR9o1Bo2sy
	 8PQKvwYz8x4CLqO+bNoaJcHhB49qVEXyVc+cekwuMz9MNaXlNMvLX9/uwcDFxSModZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796868230;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=BZ2Fkv+qTVgVrUH3M80IEiS3gzQIqzGsbakEsmqzCZ8=;
	b=5KqLMBLe4MM9punaTP5nPq9euh0eGzczz9I4x6iAAlCJR1q7Vea5hot0Yi9iGig5WU8k
	 0akU0eTU1ywo3DI7k1cGIydQfDbP3IxwYTdYUUoPfzmL5EHujt4jgrybcV5Z0avY9ydmT
	 k3rd0QPg6p3J6pBU9F0Vmax73Xegq7nqz9PMk68IBLkk20ev4ifh56bBb+dmZOCPqliPj
	 Ca7RWA0qXMyOfWZj121bIi+B1dCeXt2H3XJ8A9/Kdm7bmFD1akDHJc3rNd6gte4+JlkKB
	 L5v42LzMBch9PK4rCoPaJvhY3COlDBzv0L7CjNSMgTJ6S7C4qAI/7sPeJv+Cpo2rO+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nRgsXzYQ;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 924B0606A31A;
	Thu, 10 Dec 2026 02:03:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 924B0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nRgsXzYQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796868230; x=1828404230;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=BZ2Fkv+qTVgVrUH3M80IEiS3gzQIqzGsbakEsmqzCZ8=;
  b=nRgsXzYQOK8E6022bT7BhEwx/2bD5z9dtcY9ZcMIaGvLaad/QEHi//7e
   f+zzarynA/8MlhS1UbMBzsDy8294/lwKqdwjqjn5WYlcqPTEeLa+/pPLx
   lXz6XRGk9E0ZBWnDoAJ6bg5PADuOJ8tThayZfyL4n7FpcA4deNZhyQPUD
   wos81beIBHzfSznNKB40B9bOGnSjxvgKvENuFb2MfMTyf/pDSyRm2ASYL
   T8+pQd5OTTPGICUGy2P5ZCnnpVfsk5A+a709SP/zgoqq8tm8bxfax4PPK
   e5cT38ugNyJhh7Yi6VxlZmzBtOwGL8ZQHu7Ca5VTtiJn+Bw6vhubob7QM
   w==;
X-CSE-ConnectionGUID: sbWsI96vSGyLNxmEG1JBOw==
X-CSE-MsgGUID: UwyQ03tQSLKv1YFyyqzrOg==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5759045"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5759045"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 18:03:49 -0800
X-CSE-ConnectionGUID: fPM6STNhTYyDksY+QQLtZw==
X-CSE-MsgGUID: 5FZmpklvTUyOs/DOa0JMJw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15412954"
Received: from xpardee-mobl.amr.corp.intel.com (HELO [10.246.157.15]) ([10.246.157.15])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 18:03:48 -0800
Message-ID: <02eaf71c-129e-413c-ba1d-058af1454233@linux.intel.com>
Date: Wed, 9 Dec 2026 18:03:47 -0800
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
Subject: Re: [PATCH v2] platform/x86/intel/pmc: Add Sunrise Point-H support
To: Daniel Betz <dnlbtz@gmail.com>,
 Rajneesh Bhardwaj <irenic.rajneesh@gmail.com>
Cc: Hans de Goede <hansg@kernel.org>,
 =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org,
 Angel Lindo <angellindo@gmail.com>
References: <20261208213810.562280-1-dnlbtz@gmail.com>
Content-Language: en-US
From: Xi Pardee <xi.pardee@linux.intel.com>
In-Reply-To: <20261208213810.562280-1-dnlbtz@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Thanks Daniel and Angel for sorting this out, and for the thorough 
testing. This addresses my earlier comments.

Reviewed-by: Xi Pardee xi.pardee@linux.intel.com

On 12/8/2026 1:38 PM, Daniel Betz wrote:
> From: Angel Lindo <angellindo@gmail.com>
>
> spt_core_init() decides between the Sunrise Point and Cannon Point
> register maps by looking for the Sunrise Point PMC PCI device, but only
> the SPT-LP ID (0x9d21) is listed. On Skylake-H/Kaby Lake-H systems with
> a Sunrise Point-H PCH (PMC 8086:a121), pci_dev_present() fails and the
> driver takes the Coffee Lake path, using cnp_pmc_dev. That map does not
> describe this PCH, so the debugfs output is wrong.
>
> Seen on a MacBookPro14,3 (i7-7820HQ, PCH-H, PMC 8086:a121). With the
> stock driver, ltr_show lists Cannon Point IP names (SOUTHPORT_A, CNV,
> EVA, ...) and every entry reads RAW 0xffffffff. I was debugging why
> the package never goes deeper than PC3 on this machine, and without a
> working PMC map there is no way to see which PCH IP blocks it.
>
> Add the SPT-H PMC ID to spt_pmc_pci_id[] so these systems use the
> Sunrise Point map.
>
> The PFEAR map is reused from SPT-LP as is. SPT-H has two more PCIe
> controllers (SPD and SPE) which spt_pfear_map does not cover, so
> pch_ip_power_gating_status is incomplete for them. Bits 13 and 21 are
> RSVD in the SPT map but SPD/SPE in the Cannon Point map; without
> documentation for PCH-H the map is left unchanged.
>
> Tested on MacBookPro14,3 (Apple firmware 529.140.2.0.0), kernel 7.2.5,
> with the module built with this ID:
> - ltr_show lists the Sunrise Point IP names, and the values match a
>    direct read of the PWRMBASE registers through /dev/mem bit for bit.
> - pch_ip_power_gating_status follows device state: LPSS reads On while
>    the Bluetooth UART (00:1e.0) is bound and turns Off once it is
>    unbound and the UART enters D3hot.
> - No warnings on load.
> - slp_s0_residency_usec reads 0 on this machine.
>
> Also tested on a second MacBookPro14,3, kernel 7.3.6: ltr_show,
> pch_ip_power_gating_status and slp_s0_residency_usec match the
> PWRMBASE registers read through /dev/mem; ltr_ignore and ltr_restore
> set and clear the IP's bit in LTR_IGNORE at 0x30c; after a hibernation
> the module is still loaded and LTR_IGNORE reads as before it.
>
> Assisted-by: claude-opus-5-5
> Signed-off-by: Angel Lindo <angellindo@gmail.com>
> [Daniel: dropped the Fixes tag, stated that the PFEAR map does not
>   cover SPD and SPE, added the tests on a second machine]
> Signed-off-by: Daniel Betz <dnlbtz@gmail.com>
> ---
> Changes in v2 (Daniel Betz):
> - Dropped the Fixes tag.
> - Stated that the PFEAR map does not cover SPD and SPE.
> - Added the tests on a second MacBookPro14,3.
>
> I sent a patch for the same bug on 2026-12-05 without having seen
> Angel's v1, and Xi asked us to coordinate. Since Angel's v1 got its
> review on 2026-11-16 and no v2 yet, this is his patch with Xi's
> comments applied, Angel kept as author. This replaces my patch. Its
> Union Point ID (0xa2a1) is left out until someone can test it on a
> 200 series system. Angel, if you would rather send v2 yourself, say
> so and I'll withdraw this one.
>
> v1 (Angel): https://lore.kernel.org/all/20261005-intel-pmc-spt-h-v1-1-78c98e4f4620@gmail.com/
> my patch: https://lore.kernel.org/all/CAH5ZuK96PB4dwHxHLKGA8xxL9tT_0Jr3=LuVfjWpVXK+Y_gV2Q@mail.gmail.com/
>
>   drivers/platform/x86/intel/pmc/core.h | 1 +
>   drivers/platform/x86/intel/pmc/spt.c  | 1 +
>   2 files changed, 2 insertions(+)
>
> diff --git a/drivers/platform/x86/intel/pmc/core.h b/drivers/platform/x86/intel/pmc/core.h
> index e55164e58..7d3c4318c 100644
> --- a/drivers/platform/x86/intel/pmc/core.h
> +++ b/drivers/platform/x86/intel/pmc/core.h
> @@ -36,6 +36,7 @@ DEFINE_FREE(pmc_acpi_free, void *, if (_T) ACPI_FREE(_T))
>   
>   /* Sunrise Point Power Management Controller PCI Device ID */
>   #define SPT_PMC_PCI_DEVICE_ID			0x9d21
> +#define SPT_H_PMC_PCI_DEVICE_ID			0xa121
>   #define SPT_PMC_BASE_ADDR_OFFSET		0x48
>   #define SPT_PMC_SLP_S0_RES_COUNTER_OFFSET	0x13c
>   #define SPT_PMC_PM_CFG_OFFSET			0x18
> diff --git a/drivers/platform/x86/intel/pmc/spt.c b/drivers/platform/x86/intel/pmc/spt.c
> index b50534aa2..5c4b8d536 100644
> --- a/drivers/platform/x86/intel/pmc/spt.c
> +++ b/drivers/platform/x86/intel/pmc/spt.c
> @@ -138,6 +138,7 @@ static const struct pmc_reg_map spt_reg_map = {
>   
>   static const struct pci_device_id spt_pmc_pci_id[] = {
>   	{ PCI_VDEVICE(INTEL, SPT_PMC_PCI_DEVICE_ID) },
> +	{ PCI_VDEVICE(INTEL, SPT_H_PMC_PCI_DEVICE_ID) },
>   	{ }
>   };
>   
