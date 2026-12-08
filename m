Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796690277;
	b=axc32Jc9/f9k+A801wfuTyaqqmX4+MLBIiMfnG+Bj4VZ4Gg3LD6p0ZYM/i1VgPncn2tj
	 9W03DocUN+JZ6NdEU5tJ1EFwNgyE1jUvBN8nCxNs+4XsNAvPjAxrYGLr2hHd5gkpz1NKd
	 NU9cBk5kNbHqVExnLDpmn4ppS9FlvUjoP2WzABOqwUp4VMZnd2cik99zfgx1fWWLnKDW5
	 EwwTLMX6n5iKr+SOKFoqzmQLIZFUdRC7Qpn9ZhETW/JLAaMcflaZyrxNh7P3VVM0/+Kdd
	 3qxn6qMR7RQj/5dGvBMONYCuf1OV7WAex9T2L6tIPj8ZCk+ISBjoSx2fJkaKVNSpcgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796690277;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=ReEoNLSwSjizzDLckCUADHdIgUm0PfqCJmzRmPcvTm8=;
	b=5BZLWdQ45U2xfI75CB5wHLGE8qIChk/lqh6h1IPcYo8BQ3bx+xRXA160Q1jK8LmjRbhW
	 PAWosgSzBV/J7IbZBtt5IYeDFEYG9jS8ssjUD3avOD/Knr89IQ8F2J9ItRJ32i5pLd7WQ
	 OPV1BtPIaTpHhYGhUhPkHr0fQa0uwwvzos44OXMvXLwJka+UECv76oxJJFQJVmwbFgB25
	 oxMfRFDs1/Y4jhsC6930ZaNR9Lqb4U30ONHJkOmGzBCIxrgl+DqzrTAvNlFmkc3fODdy+
	 Ees3ncQpf+uCHjiQMxhNXIpZtFu3UCALJPxShXIooNtHdOgjlyBdHef5lvVdvFf0YEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NtIXQdV7;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EA4E606A330;
	Tue,  8 Dec 2026 00:37:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EA4E606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NtIXQdV7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796690276; x=1828226276;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=ReEoNLSwSjizzDLckCUADHdIgUm0PfqCJmzRmPcvTm8=;
  b=NtIXQdV7Ncd6Y+43hJVTmDkEIFCqhZkbbmqmWYjDeJ4Tsn+fUfQHys5K
   l5QRShF9ZIX9LF4sY9oCUNPxffy9cg2bfldwYG+NDHmzL5zW1KuYdVrWw
   d8qgtOrgXbWTpfKSFyzs6+0YhJdN7XW7CiM+wN+t+zZnvr9dNxP13IvEf
   OpUJLsvLfJ/CBzumTjDY+mQo2uQMzmVTSDdFRfXDXyQnNTgQVMZEE/BPV
   /UuRwrgZEx6U5K9rE7nIqjn1OkccNHZHcKvVQH2Ygq4XnifJuw0D7nZuF
   AS0nxHXLuAObNjNfewQAGKxqlFXUm4ndI32z+CYiD6kYsUAhQ8CuCHZfr
   Q==;
X-CSE-ConnectionGUID: rGAI1JZSRpGe09lRN0p7WA==
X-CSE-MsgGUID: oqQ91oGVTuWUoZ0nRBd2yA==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5502820"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5502820"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 16:37:55 -0800
X-CSE-ConnectionGUID: ocuGciUuTLCwQwZlzpACfw==
X-CSE-MsgGUID: 0ShsSBFpSGGD4sN93N81hQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="15432238"
Received: from xpardee-mobl.amr.corp.intel.com (HELO [10.246.157.15]) ([10.246.157.15])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 16:37:55 -0800
Message-ID: <7a638e79-84b3-456a-9385-d25ca88cca5c@linux.intel.com>
Date: Mon, 7 Dec 2026 16:37:43 -0800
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
Subject: Re: [PATCH v4 3/3] platform/x86/intel/pmc: Disable ACPI PM timer
 during suspend on Panther Lake
To: Tzung-Bi Shih <tzungbi@kernel.org>,
 Rajneesh Bhardwaj <irenic.rajneesh@gmail.com>,
 Hans de Goede <hansg@kernel.org>,
 =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org,
 tfiga@chromium.org
References: <20261119030117.3943303-1-tzungbi@kernel.org>
 <20261119030117.3943303-4-tzungbi@kernel.org>
Content-Language: en-US
From: Xi Pardee <xi.pardee@linux.intel.com>
In-Reply-To: <20261119030117.3943303-4-tzungbi@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi Tzung-Bi,

On 11/18/2026 7:01 PM, Tzung-Bi Shih wrote:
> When the ACPI PM timer is enabled by firmware on Panther Lake to drive
> wdat_wdt, leaving it running during s2idle prevents S0i2.2 entry
> (staying in S0i2.1).
>
> Populate acpi_pm_tmr_ctl_offset (PWRMBASE + 0x18fc) and
> acpi_pm_tmr_disable_bit (BIT(1)) in ptl_pcdp_reg_map to disable the
> timer during suspend.
>
> Tested on a Panther Lake Android desktop device (coreboot with
> CONFIG_USE_PM_ACPI_TIMER=y, kernel 6.18 with CONFIG_X86_PM_TIMER=n,
> wdat_wdt not active):
>
> - Without patch:
>      S0i2.1: 100.00% (345,382 ms), S0i2.2: 0.00% (0 ms)
> - With patch:
>      S0i2.1: 0.00% (11 ms), S0i2.2: 99.99% (343,699 ms)

Thanks for version 4.

The S0i2.2 results look good, but they were collected with 
CONFIG_X86_PM_TIMER=n. With =y, the toggle runs from the acpi_pm 
clocksource callbacks, which is only compile-tested.

That is also the path where e86c8186d03a (merged in v6.12-rc1, then 
reverted) hit "BUG: Invalid wait context".

Could you test PTL with CONFIG_X86_PM_TIMER=y and 
CONFIG_PROVE_LOCKING=y, and add the results to the commit message?

• S0i2.x residency across suspend/resume.
• No lockdep, wait-context or clocksource warnings in dmesg after 
several cycles.

Thanks,
Xi

>
> Signed-off-by: Tzung-Bi Shih <tzungbi@kernel.org>
> ---
> v4:
> - Reduce to ptl_pcdp_reg_map opt-in using the common helper from patch 2.
> - Add S0i2.1/S0i2.2 residency results to the commit message.
> ---
>   drivers/platform/x86/intel/pmc/ptl.c | 2 ++
>   1 file changed, 2 insertions(+)
>
> diff --git a/drivers/platform/x86/intel/pmc/ptl.c b/drivers/platform/x86/intel/pmc/ptl.c
> index a7d5d4f77934..a38b099679b3 100644
> --- a/drivers/platform/x86/intel/pmc/ptl.c
> +++ b/drivers/platform/x86/intel/pmc/ptl.c
> @@ -529,6 +529,8 @@ static const struct pmc_reg_map ptl_pcdp_reg_map = {
>   	.num_s0ix_blocker = PTL_NUM_S0IX_BLOCKER,
>   	.blocker_req_offset = PTL_BLK_REQ_OFFSET,
>   	.lpm_req_guid = PCDP_LPM_REQ_GUID,
> +	.acpi_pm_tmr_ctl_offset = ACPI_TMR_CTL_OFFSET,
> +	.acpi_pm_tmr_disable_bit = ACPI_TIM_DIS,
>   };
>   
>   static struct pmc_info ptl_pmc_info_list[] = {
