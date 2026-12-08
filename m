Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796691110;
	b=WoD+xl9FONSD5gLPA5VUmqRep2PUXFHJOcKlgMPCI1JmgnoDgsODwuepHX9wwdijziAn
	 9SKJH7LY7CGZ35UoyWyd6DNMgOUuZfZwP16NfHQrgVhiVcdrEOEml+dGO/HaPwaUeRB+U
	 lTKlae3u9oblRTrPAc7sykgwYD6vfyr8Si1baHyPPvbLI+nCC+TagcuxfepRqursjBqgi
	 ygGrtgvlzNtgkPh5JCIQsZhfqpwfIP1ZSajufaEJ6FhxQYh74qE2eLFqOQgiqq8hZr1Iw
	 upGjij6Rpp/ByoA6QeOud9c3HjYtNGtdnYqKwvUy7ZaY+FiK10vNpjHb3S/64u6EzDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796691110;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=i9FpnsdQiJkbwT0lUqXjSqYJAPcqXgPRQf8qAGBsxSU=;
	b=qaa6RTERlr0FKni0gl3s9odJX56+lczC1FMdRQtORbR9DFnYQnjKToOoQNDkYRUloYdc
	 X1PJeqrEDxpA++6faxqHYYNR9oO2GUIdcA7d2+Jifriv6vrsiS7r8BnWV7is6rNaQdHKN
	 JHgC8It4wE3FVjKW/appCs4uaKuci7I3n+AEI2ES/AyBGs2eroJFMxNy3FJTn8ICRkOdL
	 cPOClItz4I6CO0npkQGZLGYJydD0pk4zseJV1Ordi8FeGbFUWh2X1Uxwv+ij/m74BTTqE
	 LO4vCQ6Z2qmvZv7GWrO2ntMRLEYQexxSiPFNztW3wtJ/DureRPsul3MiAP1Zu4bXbyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jntgEA56;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 343BA606A31D;
	Tue,  8 Dec 2026 00:51:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 343BA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jntgEA56
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796691111; x=1828227111;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=i9FpnsdQiJkbwT0lUqXjSqYJAPcqXgPRQf8qAGBsxSU=;
  b=jntgEA56cV1GyIrl2wGFW6/un0Bt+60mhVv6HCY8lsAUPW4tV4Mv69FO
   5EnUQ7UFkTibHOdasuybf/98lSGMeKdd37h4UDCDi/Mo0/5vphPO639NJ
   BZwldCNrnei8d2v7Z6V64/xmZPbrhnVzeB5Iks8mB6zAvJM30XSDGQNj6
   GBKHBcPsCUxDPVHlw2cgYMWajihDzqnSqxUp5kvj7wQSjWnfz8ggXqI2i
   JYvbILbDn1HXfz5U21zAqdWPkU+3qaaup9QA7TlWKs7mulCC9EWXU0AXx
   //K08x32oVAoqcwHKjlcivlS34JzpOTTmslAC0wEz/66tEMbaSMsaTtx/
   Q==;
X-CSE-ConnectionGUID: 2RFXtlxXTiCD9fgWsStLgA==
X-CSE-MsgGUID: QGcJj/XJS7O2L6iH7fMyLQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5532124"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5532124"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 16:51:50 -0800
X-CSE-ConnectionGUID: LezwBQv3T821owuhMGpW7A==
X-CSE-MsgGUID: 8T8+VmccRvi0PPmK7wAT/g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="14873277"
Received: from xpardee-mobl.amr.corp.intel.com (HELO [10.246.157.15]) ([10.246.157.15])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 16:51:50 -0800
Message-ID: <9f01ed76-9836-4312-a415-b277ad8890c7@linux.intel.com>
Date: Mon, 7 Dec 2026 16:51:48 -0800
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
Subject: Re: [PATCH v4 2/3] platform/x86/intel/pmc: Support disabling ACPI PM
 timer during suspend
To: Tzung-Bi Shih <tzungbi@kernel.org>,
 Rajneesh Bhardwaj <irenic.rajneesh@gmail.com>,
 Hans de Goede <hansg@kernel.org>,
 =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org,
 tfiga@chromium.org
References: <20261119030117.3943303-1-tzungbi@kernel.org>
 <20261119030117.3943303-3-tzungbi@kernel.org>
Content-Language: en-US
From: Xi Pardee <xi.pardee@linux.intel.com>
In-Reply-To: <20261119030117.3943303-3-tzungbi@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Tzung-Bi,

On 11/18/2026 7:01 PM, Tzung-Bi Shih wrote:
> The ACPI PM timer is used to drive the ACPI Watchdog Action Table
> (wdat_wdt) hardware watchdog.  Since the watchdog is stopped during
> suspend, the timer does not need to remain active while suspended, and
> leaving it running can block deep S0ix states.
>
> Add acpi_pm_tmr_ctl_offset and acpi_pm_tmr_disable_bit to
> struct pmc_reg_map so platforms can opt in to disabling the ACPI PM
> timer on suspend and re-enabling it on resume only if it was enabled
> prior to suspend.
>
> When CONFIG_X86_PM_TIMER is set, toggle the timer via
> acpi_pmtmr_register_suspend_resume_callback() so it runs inside
> clocksource_suspend()/clocksource_resume() and never stops an active
> acpi_pm clocksource while timekeeping reads it.
>
> When CONFIG_X86_PM_TIMER is not set, fall back to
> pmc_core_suspend()/pmc_core_resume().
>
> Unlike commit e86c8186d03a ("platform/x86:intel/pmc: Enable the ACPI PM
> Timer to be turned off when suspended"), which was later reverted in
> commit 5fa607880168 ("platform/x86:intel/pmc: Revert "Enable the ACPI
> PM Timer to be turned off when suspended""), access the register
> without pmcdev->lock so it is safe in tick_freeze() atomic context.
>
> Signed-off-by: Tzung-Bi Shih <tzungbi@kernel.org>
> ---
> v4:
> - New to the series.
> - Move code from ptl specific into common path (pmc_core).
> ---
>   drivers/platform/x86/intel/pmc/core.c | 49 +++++++++++++++++++++++++++
>   drivers/platform/x86/intel/pmc/core.h | 11 ++++++
>   2 files changed, 60 insertions(+)
>
> diff --git a/drivers/platform/x86/intel/pmc/core.c b/drivers/platform/x86/intel/pmc/core.c
> index 47759b2a8012..8d9b6962e3bc 100644
> --- a/drivers/platform/x86/intel/pmc/core.c
> +++ b/drivers/platform/x86/intel/pmc/core.c
> @@ -16,6 +16,7 @@ enum header_type {
>   	HEADER_VALUE,
>   };
>   
> +#include <linux/acpi_pmtmr.h>
>   #include <linux/bitfield.h>
>   #include <linux/debugfs.h>
>   #include <linux/delay.h>
> @@ -1923,6 +1924,38 @@ static void pmc_core_clean_structure(struct platform_device *pdev)
>   	platform_set_drvdata(pdev, NULL);
>   }
>   
> +static void pmc_core_set_acpi_pm_timer(void *data, bool suspend)
> +{
> +	struct pmc_dev *pmcdev = data;
> +	struct pmc *pmc = pmcdev->pmcs[PMC_IDX_MAIN];
> +	const struct pmc_reg_map *map;
> +	u8 val, old_val;
> +
> +	if (!pmc || !pmc->regbase || !pmc->map)
> +		return;
> +
> +	map = pmc->map;
> +	if (!map->acpi_pm_tmr_ctl_offset)
> +		return;
> +
> +	if (!suspend && !pmcdev->pm_timer_enabled)
> +		return;
> +
> +	val = readb(pmc->regbase + map->acpi_pm_tmr_ctl_offset);
> +	old_val = val;
> +
> +	if (suspend) {
> +		pmcdev->pm_timer_enabled = !(old_val & map->acpi_pm_tmr_disable_bit);
> +		if (pmcdev->pm_timer_enabled)
> +			val |= map->acpi_pm_tmr_disable_bit;
> +	} else {
> +		val &= ~map->acpi_pm_tmr_disable_bit;
> +	}
> +
> +	if (val != old_val)
> +		writeb(val, pmc->regbase + map->acpi_pm_tmr_ctl_offset);
> +}
> +
>   static int pmc_core_probe(struct platform_device *pdev)
>   {
>   	static bool device_initialized;
> @@ -1985,6 +2018,11 @@ static int pmc_core_probe(struct platform_device *pdev)
>   	pm_report_max_hw_sleep(FIELD_MAX(SLP_S0_RES_COUNTER_MASK) *
>   			       pmc_core_adjust_slp_s0_step(primary_pmc, 1));
>   
> +	if (IS_ENABLED(CONFIG_X86_PM_TIMER) &&
> +	    primary_pmc->map->acpi_pm_tmr_ctl_offset)
> +		acpi_pmtmr_register_suspend_resume_callback(pmc_core_set_acpi_pm_timer,
> +							    pmcdev);
> +
>   	device_initialized = true;
>   	dev_info(&pdev->dev, " initialized\n");
>   
> @@ -1994,6 +2032,11 @@ static int pmc_core_probe(struct platform_device *pdev)
>   static void pmc_core_remove(struct platform_device *pdev)
>   {
>   	struct pmc_dev *pmcdev = platform_get_drvdata(pdev);
> +
> +	if (IS_ENABLED(CONFIG_X86_PM_TIMER) &&
> +	    pmcdev->pmcs[PMC_IDX_MAIN]->map->acpi_pm_tmr_ctl_offset)
> +		acpi_pmtmr_unregister_suspend_resume_callback();
> +

Could you please add a check to the pointer before dereference 
pmcs[PMC_IDX_MAIN]? Thanks!

Xi

>   	pmc_core_dbgfs_unregister(pmcdev);
>   	pmc_core_clean_structure(pdev);
>   }
> @@ -2032,6 +2075,9 @@ static __maybe_unused int pmc_core_suspend(struct device *dev)
>   	if (pmc_core_dev_state_get(pmc, &pmcdev->s0ix_counter))
>   		return -EIO;
>   
> +	if (!IS_ENABLED(CONFIG_X86_PM_TIMER))
> +		pmc_core_set_acpi_pm_timer(pmcdev, true);
> +
>   	return 0;
>   }
>   
> @@ -2124,6 +2170,9 @@ static __maybe_unused int pmc_core_resume(struct device *dev)
>   {
>   	struct pmc_dev *pmcdev = dev_get_drvdata(dev);
>   
> +	if (!IS_ENABLED(CONFIG_X86_PM_TIMER))
> +		pmc_core_set_acpi_pm_timer(pmcdev, false);
> +
>   	if (ltr_ignore_all_suspend)
>   		pmc_core_ltr_restore_all(pmcdev);
>   
> diff --git a/drivers/platform/x86/intel/pmc/core.h b/drivers/platform/x86/intel/pmc/core.h
> index e55164e5807f..0ec874f2a992 100644
> --- a/drivers/platform/x86/intel/pmc/core.h
> +++ b/drivers/platform/x86/intel/pmc/core.h
> @@ -362,6 +362,10 @@ enum ppfear_regs {
>   #define PMC_DEVID_NVL_PCDS	0xd47e
>   #define PMC_DEVID_NVL_PCHS	0x6e27
>   
> +/* ACPI PM timer */
> +#define ACPI_TMR_CTL_OFFSET	0x18fc
> +#define ACPI_TIM_DIS		BIT(1)
> +
>   extern const char *pmc_lpm_modes[];
>   
>   struct pmc_bit_map {
> @@ -392,6 +396,8 @@ struct pmc_bit_map {
>    * @num_s0ix_blocker:	Number of S0ix blockers
>    * @blocker_req_offset:	Telemetry offset to S0ix blocker low power mode substate requirement table
>    * @lpm_req_guid:	Telemetry GUID to read low power mode substate requirement table
> + * @acpi_pm_tmr_ctl_offset: PWRMBASE offset to ACPI PM timer control register
> + * @acpi_pm_tmr_disable_bit: Bit mask to disable ACPI PM timer
>    *
>    * Each PCH has unique set of register offsets and bit indexes. This structure
>    * captures them to have a common implementation.
> @@ -435,6 +441,9 @@ struct pmc_reg_map {
>   	const u32 pson_residency_counter_step;
>   	/* GUID for telemetry regions */
>   	const u32 lpm_req_guid;
> +	/* ACPI PM timer registers */
> +	const u32 acpi_pm_tmr_ctl_offset;
> +	const u8 acpi_pm_tmr_disable_bit;
>   };
>   
>   /**
> @@ -487,6 +496,7 @@ struct pmc {
>    * @s0ix_counter:	S0ix residency (step adjusted)
>    * @suspend:		Function to perform platform specific suspend
>    * @resume:		Function to perform platform specific resume
> + * @pm_timer_enabled:	Whether the ACPI PM timer was enabled before suspend
>    *
>    * @pkgc_ltr_blocker_counters: Array of PKGC LTR blocker counters
>    * @pkgc_ltr_blocker_offset: Offset to PKGC LTR blockers in telemetry region
> @@ -506,6 +516,7 @@ struct pmc_dev {
>   	u64 s0ix_counter;
>   	void (*suspend)(struct pmc_dev *pmcdev);
>   	int (*resume)(struct pmc_dev *pmcdev);
> +	bool pm_timer_enabled;
>   
>   	u64 *pkgc_res_cnt;
>   	u8 num_of_pkgc;
