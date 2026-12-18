Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797637148;
	b=lXX4UUiRt0adsEUMGBaA7ILGr+ImFXMnhQvHsUUwU+J1IMNkUR3th5FqSksbUcMx+J8r
	 cPD5O5eramE6/gn+1FEMVWIMo0kErrjqVBJEtjJDhUAzHdh5mGMzT9XuJO04p7w2n0PhL
	 XKnYDRZiVIGdBe+rz5eTJZxZsWXmIwK2uohvgzdsVI+x06RnTqYwPUEj/abbTtWsWWOV/
	 HsM/t7FamoDeM4qFpvYbJMcuq8L6S1iDPJUUQ/Lrr46pKqKvA34d6y7lZTwbinLCjAn++
	 4kheAxb5nEsZ8MODAoyGq6WoMaFQn6ew14n4foS7bIcvGJOEMidO9DCfPPINJ1XAHag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797637148;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:To:cc:
	 Subject:In-Reply-To:Message-ID:References:MIME-Version:Content-Type;
	bh=aYrsIXE62RAEKBhTmWd48huvRpX62pBRCFwgnSYA2TY=;
	b=YOzN7+yOsOlVhzX1BSUpXqPxV+bH00yEx4Vk9h3FKtVeS+C3FDdFWuVHdRe4akuD9+g9
	 KwWp0v6Qm7rKiz0FXA5PQIEP45DBKQ2THnXP7ciB992hEgH/UCy0pO0POyAMeG1RWkX8G
	 WFbPjt4pMNCWdjdz0Nq5mLG66wXmzEqXTRJhqNb0T540ZzB/Yn+hxl91q9KOI5xNYMP0u
	 Xqw2hF+gO/uXx8E8MAQJU32pstRVxhS/X94qO9DARzIIIFXBudqP8J67XPnrjTrqxaW0D
	 vx0hGyYQuTDC30sdfMvtO1Ql/fpU8iFYsP7zwQmqQjazhYMlmQaFpLdKog9xvv+jJUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TVR88xpe;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCF9A606A32D;
	Fri, 18 Dec 2026 23:39:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCF9A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TVR88xpe
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797637148; x=1829173148;
  h=from:date:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=aYrsIXE62RAEKBhTmWd48huvRpX62pBRCFwgnSYA2TY=;
  b=TVR88xpeHly2FS67LszIVBB+jp4chtCie0doDpr7PGiHuMiXtMYQ2er4
   fVc0Vx0tjzRfoYZNhkcoYbKtLfvwdkeC/UZDn4K8Sh8bjPJm4yHLNxX5P
   sjBcIRI9ZGHhGMK6EZiffz8ESq7wkaUJdIN97qiwNDEn+jsJDHefiB+Z/
   Ed0k4LDC5vAjefslMmJ4iW4SGkgfFkKXpxtWHR5lzTNHQYCd+viRFI/U0
   /w73SD557CBa+zIGyvA3We2MG/b5AjPP6QA5G2lrl4KQALxNzuxlBRBwQ
   gSb3fM5iiptNzh/OnmSRLtwLArz65aRYcs8ZDIrREDyGVjmlxFoojNuzk
   Q==;
X-CSE-ConnectionGUID: hgzn0xgqQaWYcWO6JgaCKg==
X-CSE-MsgGUID: 9K3BlK18RbizXNyTGTbqcw==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6785713"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6785713"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 15:39:07 -0800
X-CSE-ConnectionGUID: xPn7EX72RvSVsJT+ZSoiaA==
X-CSE-MsgGUID: PiQMRiX5QvGP4EzQeYQUtw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="18154171"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.243])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 15:39:04 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Date: Sat, 19 Dec 2026 01:39:00 +0200 (EET)
To: Gustaf Bergqvist <gurra.bergqvist@gmail.com>, 
    Denis Benato <denis.benato@linux.dev>
cc: Hans de Goede <hansg@kernel.org>, 
    Corentin Chary <corentin.chary@gmail.com>, 
    "Luke D. Jones" <luke@ljones.dev>, 
    Armandas Kvietkus <armundunelis@gmail.com>, 
    platform-driver-x86@vger.kernel.org, LKML <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 2/2] platform/asus: asus-armoury: Don't warn about power
 limits without tunables
In-Reply-To: <20261205210655.231747-2-gurra.bergqvist@gmail.com>
Message-ID: <2eaee4f2-1ffe-bc84-9997-af664edaf421@linux.intel.com>
References: <20261205210655.231747-1-gurra.bergqvist@gmail.com> <20261205210655.231747-2-gurra.bergqvist@gmail.com>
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

On Sat, 5 Dec 2026, Gustaf Bergqvist wrote:

> init_rog_tunables() prints "No matching power limits found for this
> system" whenever the machine has no entry in the power_limits DMI table.
> The warning exists to point owners of ROG/TUF models at the missing table
> entry, which is why the ppt_* and nv_* attributes lack min/max limits.
> 
> The driver also loads on ASUS laptops whose firmware supports none of
> these tunables, such as the Vivobook S 14 M5406WA. On those machines a
> table entry would change nothing, because every attribute gated by
> __ASUS_POWER_TUNABLE_GROUP_VISIBLE() also requires the firmware to report
> the WMI device ID as present. The warning is still printed on every boot.
> Users take it as a fault and file reports asking for their model to be
> added.
> 
> Before warning, query the firmware for the device IDs behind those
> attributes. Keep the warning if any of them is present, since that is the
> case where a table entry helps. Otherwise log only at debug level.
> 
> Systems with a table entry, and systems whose firmware exposes at least
> one tunable, behave exactly as before. The extra cost is at most nine
> DSTS WMI calls at probe time, and only on systems without a table entry.
> 
> An earlier attempt to lower the warning to pr_debug()/pr_info() for all
> systems was objected to because the warning helps users with missing
> sliders [1]. This change keeps it for exactly those users.
> 
> [1] https://lore.kernel.org/platform-driver-x86/20260503175734.27795-1-armundunelis@gmail.com/T/
> 
> Tested on an ASUS Vivobook S 14 M5406WA (BIOS M5406WA.316) by booting
> this tree. The firmware returns ASUS_WMI_UNSUPPORTED_METHOD for all nine
> device IDs. The warning is no longer printed, the debug message appears
> with asus_armoury.dyndbg=+p, and the exposed attributes are unchanged
> (charge_mode, pending_reboot).
> 
> This change was developed with the help of an AI coding assistant
> (Claude Code). I wrote and reviewed the code myself.
> 
> Signed-off-by: Gustaf Bergqvist <gurra.bergqvist@gmail.com>
> ---
>  drivers/platform/asus/asus-armoury.c | 34 +++++++++++++++++++++++++++-
>  1 file changed, 33 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/platform/asus/asus-armoury.c b/drivers/platform/asus/asus-armoury.c
> index 721121982cc5..1c38a798fd6d 100644
> --- a/drivers/platform/asus/asus-armoury.c
> +++ b/drivers/platform/asus/asus-armoury.c
> @@ -973,6 +973,35 @@ static int asus_fw_attr_add(void)
>  	return err;
>  }
>  
> +/*
> + * WMI device IDs of all attributes gated by __ASUS_POWER_TUNABLE_GROUP_VISIBLE(),
> + * i.e. those that need a power_limits table entry. Keep in sync with the
> + * attribute declarations above.
> + */
> +static const u32 rog_tunable_dev_ids[] = {
> +	ASUS_WMI_DEVID_PPT_PL1_SPL,
> +	ASUS_WMI_DEVID_PPT_PL2_SPPT,
> +	ASUS_WMI_DEVID_PPT_PL3_FPPT,
> +	ASUS_WMI_DEVID_PPT_APU_SPPT,
> +	ASUS_WMI_DEVID_PPT_PLAT_SPPT,
> +	ASUS_WMI_DEVID_NV_DYN_BOOST,
> +	ASUS_WMI_DEVID_NV_THERM_TARGET,
> +	ASUS_WMI_DEVID_DGPU_BASE_TGP,

Is this one right?

> +	ASUS_WMI_DEVID_DGPU_SET_TGP,
> +};
> +
> +static bool armoury_has_rog_tunables(void)
> +{
> +	unsigned int i;
> +
> +	for (i = 0; i < ARRAY_SIZE(rog_tunable_dev_ids); i++) {
> +		if (armoury_has_devstate(rog_tunable_dev_ids[i]))
> +			return true;
> +	}
> +
> +	return false;
> +}
> +
>  /* Init / exit ****************************************************************/
>  
>  /* Set up the min/max and defaults for ROG tunables */
> @@ -987,7 +1016,10 @@ static int init_rog_tunables(void)
>  	/* Match the system against the power_limits table */
>  	dmi_id = dmi_first_match(power_limits);
>  	if (!dmi_id) {
> -		pr_warn("No matching power limits found for this system\n");
> +		if (armoury_has_rog_tunables())
> +			pr_warn("No matching power limits found for this system\n");
> +		else
> +			pr_debug("Firmware exposes no ROG power tunables\n");
>  		return 0;
>  	}


To me this approach looks reasonable and better than the earlier attempts 
but somebody else than me should double check that tunables list.

What others think?

-- 
 i.

