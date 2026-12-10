Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796861287;
	b=NHuTNsGx17m1Uszp5YO5fqE1ogSW3NzZqZfLd7SA696aQqDlgxkBPsr1CZDHqNBmIn3R
	 cRCYwzxK5M/jAzmWkWtSeHrqI1uATPP3WzwJUU8y3bEzFaJoa5TjeThoE2qVpxFmHKHJu
	 bPmZe0AqJndGdfuGi3ypeRym6RcBMCiXX5AbQHDlEZcL4J3SBzhs2tQDau3LbSYaHzRSe
	 8/0Si+g23EnvmWWoFjmFBlhS8Z7xojRmYv3b4PDGVj85ajxVLLDAR1F4bH0seS1M+rNgC
	 /MBuwTayNtDhNCsO6l+H7OQ5m48Yigxye7ENOtjBTGkc4GpIjhK9++TISEBK+MDR0SQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796861287;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=8IrmIpZ5kQg+sZdFzH+H752ztNOXG6y/mBS+vt1vu0w=;
	b=XAqe/rjZsl5DJgR2wM9QlPnWJf98EDty1eR+Fxo11k623taXfbj6q1mspxMBQGMCXN+e
	 3sdByhcAk+kXa6V7GI94TVdY9ZDg3SVpv0aEzVwPXBMrtLlLT4tS0TcBSM0Jjyp6DydO9
	 oAcgEvoWR2mlBSMPB0sA+5aW4d8f7a/js/ufL11plu5CouXwHpAHojhHtc7Igkob67Y8g
	 phr6v1Ct5+DPH+c8X2ByBB7CX1rERNr74rKpO24jjgmIP+5TGJjeKmDM4b72Ybw3vogyq
	 snBj/OTiVaj3xpiPnM8GYTdsxnPnPiPDXaZY1bhJ91AIOrJ/8x9uN6jk4IkRK2aiUZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BQjMQfv+;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B866606A31A;
	Thu, 10 Dec 2026 00:08:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B866606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BQjMQfv+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796861287; x=1828397287;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=8IrmIpZ5kQg+sZdFzH+H752ztNOXG6y/mBS+vt1vu0w=;
  b=BQjMQfv+C7QY+GpHW09QSVYwKqV23lPNdzfZvpj9fVSLClOnWgwdk5ky
   nkZdDCRI3zM66+hPAeIrCMpBawto6NLYqatahYBDR4PhDNfruZP8Oymj8
   lURv+GhnT1TwznyMDUz7oYYc/DXSKyYAB4Cfsv+go3Z7OaBCvM+hbotgz
   XXXtTnUCrVQAowYuRoTlFRhGwgaiV5VTVj0acCZWghk6lDo50UeEBf8rh
   qRn8Ut2UTv3gokzxmxnZGyI51zEW6NIBgxQmQB72jKbLPYMPKAjwfmiFR
   3tWuf5F4cyref1Sxx/ZOU8zdlrMASCYOwuVRVwCJbP0M2tWHDkK2t+hVJ
   Q==;
X-CSE-ConnectionGUID: ZpgqUr1YTlSUeKhRXjXlyw==
X-CSE-MsgGUID: mARyhE+uR/Sho/ODGcKAIg==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5770742"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5770742"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 16:08:06 -0800
X-CSE-ConnectionGUID: Ea1HjMK+SJqyL8ba6DhgPg==
X-CSE-MsgGUID: OEhF5dwCRiO1+VGnxcJllw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15441068"
Received: from xpardee-mobl.amr.corp.intel.com (HELO [10.246.169.130]) ([10.246.169.130])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 16:08:06 -0800
Message-ID: <879eed47-e96f-4423-b6c8-5ec0ed3415fa@linux.intel.com>
Date: Wed, 9 Dec 2026 16:08:04 -0800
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
Subject: Re: [PATCH 1/2] platform/x86/intel/pmc: Do not decode the summary
 rows in ltr_show
To: Paul Menzel <pmenzel@molgen.mpg.de>,
 Rajneesh Bhardwaj <irenic.rajneesh@gmail.com>,
 Hans de Goede <hansg@kernel.org>,
 =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Rajneesh Bhardwaj <rajneesh.bhardwaj@linux.intel.com>,
 platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261121090614.677144-1-pmenzel@molgen.mpg.de>
Content-Language: en-US
From: Xi Pardee <xi.pardee@linux.intel.com>
In-Reply-To: <20261121090614.677144-1-pmenzel@molgen.mpg.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Paul,

Thanks for the patch.
I confirmed in the TGL and MTL specs that CUR_PLT/CUR_ASLT 
(0x1B50/0x1B54) use the PM_* DMI message format (three 9-bit fields), 
not the LTR format, so decoding them as LTR is wrong.
ADL, and ARL (same PMC as MTL), have the same issue.
Please skip those rows by offset (CNP_PMC_LTR_CUR_PLT / 
CNP_PMC_LTR_CUR_ASLT) instead of counting rows, which also avoids the 
index + 2 lookup Andy flagged.
PTL/NVL/WCL use separate offsets and the LTR format, so they are 
unaffected.
LNL is a separate problem: those registers aren't defined at 
0x1B50/0x1B54, and the IOSF-SB ones are at 0x1C2C/0x1C28, so the LNL map 
needs its own fix (I can look at that).

Thanks!

Xi

On 11/21/2026 1:06 AM, Paul Menzel wrote:
> On an Intel Tiger Lake laptop Dell XPS 13 9310, the first read of
> `/sys/kernel/debug/pmc_core/ltr_show` after loading the driver logs:
>
>      intel_pmc_core: Invalid LTR scale factor 7 (only 0-5 are valid per PCIe spec)
>
> The value comes from the last row, AGGREGATED_SYSTEM (CNP_PMC_LTR_CUR_ASLT,
> 0x1b54). In 120 reads over 30 seconds, it read 0x7fffdff, 0x7fffc1f or
> 0x7fffc23 (117 times), and 0x40201ff or 0x402001f (3 times); another read
> gave 0x7ffffff. Decoded as an LTR message, the snoop half of the first
> group has the reserved bits 14:13 set and scale 7, and the second group is
> CURRENT_PLATFORM (0x40201) shifted left by eight with the low byte filled.
> So these two PMC registers do not seem to hold the PCIe LTR payload the
> per-IP rows carry, and decoding them only produces the warning (the decoded
> value is 0 anyway).
>
> All ltr_show maps end with CURRENT_PLATFORM and AGGREGATED_SYSTEM, which
> pmc_core_send_ltr_ignore() already relies on. Print only the raw value of
> these two rows, as for rows without a requirement bit set, and keep the
> warning for the per-IP rows.
>
> With the change, 200 reads with AGGREGATED_SYSTEM bit 15 set in 199 of them
> log nothing, and the CNV row is still decoded (0x89fe89fe, 522240 ns).
>
> Fixes: 8122e7cd806d ("platform/x86: intel_pmc_core: Decode Snoop / Non Snoop LTR")
> Signed-off-by: Paul Menzel <pmenzel@molgen.mpg.de>
> ---
>
> Notes:
>      Claude Code (claude-opus-5-5) helped analyse the register values, write
>      the patch, and test it on the Dell XPS 13 9310.
>
>   drivers/platform/x86/intel/pmc/core.c | 17 +++++++++++++++--
>   1 file changed, 15 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/platform/x86/intel/pmc/core.c b/drivers/platform/x86/intel/pmc/core.c
> index 71be313bdf0e1..e3f7d6bc8ce47 100644
> --- a/drivers/platform/x86/intel/pmc/core.c
> +++ b/drivers/platform/x86/intel/pmc/core.c
> @@ -631,6 +631,18 @@ static u32 convert_ltr_scale(u32 val)
>   	return 1U << (5 * val);
>   }
>   
> +/*
> + * Every ltr_show map ends with CURRENT_PLATFORM and AGGREGATED_SYSTEM. Unlike
> + * the per-IP rows, these PMC registers do not hold an LTR message payload as
> + * defined by PCIe; on Tiger Lake, for example, AGGREGATED_SYSTEM has the
> + * reserved bits 14:13 set and reads 0x7fffdff. Do not decode them.
> + */
> +static bool pmc_core_ltr_is_summary(const struct pmc_bit_map *map,
> +				    unsigned int index)
> +{
> +	return !map[index + 1].name || !map[index + 2].name;
> +}
> +
>   static int pmc_core_ltr_show(struct seq_file *s, void *unused)
>   {
>   	struct pmc_dev *pmcdev = s->private;
> @@ -654,6 +666,7 @@ static int pmc_core_ltr_show(struct seq_file *s, void *unused)
>   		map = pmc->map->ltr_show_sts;
>   		for (index = 0; map[index].name; index++) {
>   			bool ltr_ign_data;
> +			bool summary = pmc_core_ltr_is_summary(map, index);
>   
>   			if (index > pmc->map->ltr_ignore_max)
>   				ltr_ign_data = false;
> @@ -666,12 +679,12 @@ static int pmc_core_ltr_show(struct seq_file *s, void *unused)
>   			snoop_ltr = ltr_raw_data & ~MTPMC_MASK;
>   			nonsnoop_ltr = (ltr_raw_data >> 0x10) & ~MTPMC_MASK;
>   
> -			if (FIELD_GET(LTR_REQ_NONSNOOP, ltr_raw_data)) {
> +			if (!summary && FIELD_GET(LTR_REQ_NONSNOOP, ltr_raw_data)) {
>   				scale = FIELD_GET(LTR_DECODED_SCALE, nonsnoop_ltr);
>   				val = FIELD_GET(LTR_DECODED_VAL, nonsnoop_ltr);
>   				decoded_non_snoop_ltr = val * convert_ltr_scale(scale);
>   			}
> -			if (FIELD_GET(LTR_REQ_SNOOP, ltr_raw_data)) {
> +			if (!summary && FIELD_GET(LTR_REQ_SNOOP, ltr_raw_data)) {
>   				scale = FIELD_GET(LTR_DECODED_SCALE, snoop_ltr);
>   				val = FIELD_GET(LTR_DECODED_VAL, snoop_ltr);
>   				decoded_snoop_ltr = val * convert_ltr_scale(scale);
