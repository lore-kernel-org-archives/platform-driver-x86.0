Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796862464;
	b=hILvY2tIXbyv7uRtGsbmExRjmOnBbBwB/+wcZNW6PSgQXOcdqObIEyM+SXOQw89Okxw5
	 zG5JISB5DGckqntJcKqp9itH5CG+GVTW2VBuAE5kevh4NHRUUqVm8zd+MVQj/LTQF+cW6
	 xUZbOVH/0mxmON7CII3mSpz5ffQZxyd9RuxcknMiYi5Ez6iuGBlbzfhVkOmwgE5xSAZRY
	 DSPMp89OOhkNn9HV7Xes96l2Cq3BM8SEsF/vbrPWVG5obthdlsvWPcpxfK63ZAaM2FZRj
	 FU+uR1MnjIPk2jT9W0h6sMotNDO/UWEZanqTvYoySfyR/VCiBC3WChSwoCovya+rhHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796862464;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=zVcJGYRTVzxXfa+w+blcgd0zSwr/Sl3/JlYfhA6dOZk=;
	b=MQFaAf8feakedHwG5ldRaqaTI5HfGiSxsgCRHfLal6ROoWM8eJJDSBKoZybjZ6dpK7wL
	 nnkcVIBV0vfjZS74/Vl4m4SazVFH1OurYR4w2bMAzzWnP4t802QQmDjG2NufCglDSt3An
	 nFYL4MMunvROnD2PJAK7IN6BJUGbnld/3f4G5KM61zNr1JDugDF16zYQqYrNmqUxQJ5d2
	 8ZP0nDwtNDLmtBrld7lYQ0q17b/7qNOKXQovA2BUZQSvVPfZESNLVtNMgDH2C48rwHBAI
	 jR3+3qTge+9TYCfCY2/PpJWGslM18LtsDXnG/NMyUIr+ZzACuETuYa/iZkMof/E9TMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KTE4KvZ0;
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F0A4606A31A;
	Thu, 10 Dec 2026 00:27:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F0A4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KTE4KvZ0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796862464; x=1828398464;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=zVcJGYRTVzxXfa+w+blcgd0zSwr/Sl3/JlYfhA6dOZk=;
  b=KTE4KvZ0vDvRJyhI0Q6mX1+SHJeJCMRnf9+9C6vVX/kO+YxjNw/PaIj3
   ZM+4KRgvBoE4+BbUIzPoNkC2Yn2WsPAt4J/SxV8Hgkq0SFitgPTxvcEdo
   5tKcbHSJI73c1LRfMXkMeJdFIcOzCbc0dV/9MKDmut5TjtJV2RGXD01wL
   lWLQzwAkALCKss5KNwuu8ke2ciesDi6xZLhNeE9nAAUUR3xs5fMb35Y1f
   NGg5E89Sf0VscXuJdoWg6sevGoFeIh2f8W71z4HHv/hXMvRP40hiMgM4A
   NaYe9Yem6ZZlODpQzeNVYm9GPWnkF43NoZfqpCz9EZOE2KlSssukldTY6
   w==;
X-CSE-ConnectionGUID: wlSbDwgrQomXkg/EOFx2eQ==
X-CSE-MsgGUID: qBJI3xozRaKe/gjeZhft6g==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5926641"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5926641"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 16:27:43 -0800
X-CSE-ConnectionGUID: uQVQwFteR62WBnFTNiKVLg==
X-CSE-MsgGUID: 8o1Q9jMQRgmcpPsahQD/9A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15472422"
Received: from xpardee-mobl.amr.corp.intel.com (HELO [10.246.169.130]) ([10.246.169.130])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 16:27:42 -0800
Message-ID: <efceb8dc-befb-4097-ac46-cf6a0b655fcb@linux.intel.com>
Date: Wed, 9 Dec 2026 16:27:41 -0800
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
Subject: Re: [PATCH 2/2] platform/x86/intel/pmc: Fix Tiger Lake LTR ignore
 maximum to 22
To: Paul Menzel <pmenzel@molgen.mpg.de>,
 Rajneesh Bhardwaj <irenic.rajneesh@gmail.com>,
 Hans de Goede <hansg@kernel.org>,
 =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 "David E. Box" <david.e.box@linux.intel.com>,
 Gayatri Kammela <gayatri.kammela@intel.com>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261121090614.677144-1-pmenzel@molgen.mpg.de>
 <20261121090614.677144-2-pmenzel@molgen.mpg.de>
Content-Language: en-US
From: Xi Pardee <xi.pardee@linux.intel.com>
In-Reply-To: <20261121090614.677144-2-pmenzel@molgen.mpg.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Thanks for the fix. I checked the indices in cnp_ltr_show_map[]: THC1 is 
at 22 and CURRENT_PLATFORM is at 23, so 22 is correct and matches how 
CNP, ICL, ADL and MTL define their maxima.

Reviewed-by: Xi Pardee xi.pardee@linux.intel.com

On 11/21/2026 1:06 AM, Paul Menzel wrote:
> ltr_ignore_max is the highest index in ltr_show_sts that has a bit in the
> LTR_IGNORE register: pmc_core_send_ltr_ignore() accepts indices up to and
> including it, pmc_core_ltr_ignore_all() sets GENMASK(ltr_ignore_max, 0),
> and pmc_core_ltr_show() reads the LTR_IGNORE column for those rows. Cannon
> Lake (19, EMMC), Ice Lake (20, WIGIG), Alder Lake and Meteor Lake set it to
> the index of their last IP.
>
> Tiger Lake shares cnp_ltr_show_map[], where THC1 is at index 22 and
> CURRENT_PLATFORM at index 23, but sets TGL_NUM_IP_IGN_ALLOWED to 23, the
> number of IPs. So debugfs accepts index 23, which is CURRENT_PLATFORM, a
> row that “cannot be used for LTR_IGNORE”, and the hardware drops the bit.
> On a Dell XPS 13 9310:
>
>      $ echo 23 | sudo tee /sys/kernel/debug/pmc_core/ltr_ignore
>      23
>      $ sudo grep CURRENT_PLATFORM /sys/kernel/debug/pmc_core/ltr_show
>      23	PMC0:CURRENT_PLATFORM	LTR: RAW: 0x40201	[…]	LTR_IGNORE: 0
>
> whereas index 22 (THC1) reads back LTR_IGNORE: 1.
>
> Set TGL_NUM_IP_IGN_ALLOWED to 22. Now the write of 23 fails with -EINVAL,
> like 24 before, and 22 still works.
>
> Fixes: 43ef6c226a60 ("platform/x86: intel_pmc_core: Add LTR registers for Tiger Lake")
> Signed-off-by: Paul Menzel <pmenzel@molgen.mpg.de>
> ---
>
> Notes:
>      Claude Code (claude-opus-5-5) helped find the off-by-one, write the
>      patch, and test it on the Dell XPS 13 9310.
>
>   drivers/platform/x86/intel/pmc/core.h | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/drivers/platform/x86/intel/pmc/core.h b/drivers/platform/x86/intel/pmc/core.h
> index e55164e5807fd..3edad5a1f72cd 100644
> --- a/drivers/platform/x86/intel/pmc/core.h
> +++ b/drivers/platform/x86/intel/pmc/core.h
> @@ -214,7 +214,7 @@ enum ppfear_regs {
>   #define TGL_PMC_SLP_S0_RES_COUNTER_STEP		0x7A
>   #define TGL_PMC_LTR_THC0			0x1C04
>   #define TGL_PMC_LTR_THC1			0x1C08
> -#define TGL_NUM_IP_IGN_ALLOWED			23
> +#define TGL_NUM_IP_IGN_ALLOWED			22
>   #define TGL_PMC_LPM_RES_COUNTER_STEP_X2		61	/* 30.5us * 2 */
>   
>   #define ADL_PMC_LTR_SPF				0x1C00
