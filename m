Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798545354;
	b=LUPmjuazAQB046CJhlj/Jpvrm2ZhX5Xm1/qsLw0xU1R1gvWGoAXFmMGqFC8CB02RonHU
	 aaKNEUdTMBv1HKDCPPOCbrugV1JG4pRZT7//CWQKq8gTga8MFODISgGshsYK7NLPGBPug
	 QAS6X+2uZGo24QPVFNn/ZzEC1IKD/PgNAIlxKyNGDGf3d5g4C6gl66Bq48rMoZKEiJBpk
	 di7IVUOfmO0y8sZNhuu5GbShtRyPZf/9eqRdYkB1vadyhz07/gG12lT9dF6OwkzbH7W9d
	 lDL9e5iaG2n/usfWPqAZ+D+p3jSGOhfj8fqhqM3THrhJvyaVNSviL0/lOxl6SoU9tKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798545354;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:To:cc:
	 Subject:In-Reply-To:Message-ID:References:MIME-Version:Content-Type;
	bh=PEb7+gPw4ZT/sNPYg3vXxyDHosOsGdHqLG56vlT7QTM=;
	b=NudZtUqUVPaewBJXhjXk4sRWt/POEQ7wmDMfggCOk90qLqJTJ/wVEyVOqIFWDdLLlrcR
	 cXjAMpcrZme60dXLpwrHgrNNKAjdpUcm7bMaDGRR4xZk4a+fMyaNRqnLLCUe7yGVK4OvT
	 3iRAPd4hWXq3fyjEBN8LSIVzyz3Lq5gceTc3Tm6xlaMaP2X7a8nuFKKYE+Xuebj///Pxb
	 JeduNmy2gErzOfUVoB9Wuu/Anl+rt4Rrls5HiO5X6m7P6BoYeALcc8tBvHwL6D42YXlHR
	 ceGSeH3bYdZf9BzhZNeUp994mAr3ME8q4rNofHJa/2xPQpVS0TBN0/TS5iknyqdaPQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SFkM3LCk;
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD643606A31F;
	Tue, 29 Dec 2026 11:55:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD643606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SFkM3LCk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798545353; x=1830081353;
  h=from:date:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=PEb7+gPw4ZT/sNPYg3vXxyDHosOsGdHqLG56vlT7QTM=;
  b=SFkM3LCkC40sjZZSsYTNFc/NUglNyIwhZIMz0gBiSTdAw+JNHb6WZVvg
   WxytNIY68SIuejNNrm4tVIg2SBpJIOjz4zkScNQwYcRLDdhIVi6b3dvlD
   5eQrClQFoUUsBAWaRGHW74vsvCIsifWiWEGXsr2y0TI+OxievNzRbyClT
   L/PnSfiu2fqNs1P1DujnKDma/QMgKyj7zHc59QviznHP0yShTOHLiS6WD
   6wrRIRmMYs21zI+KqHf/K3EXPD/46q7+xfZWDCydJllFIJMW5eRBP3+XD
   1Is0iR5rRkCuYA786wkjdws/dI3JKwKNxHM+LjPyHrDLm2y+k9D7mpnEi
   Q==;
X-CSE-ConnectionGUID: OnW6ZLi4RI65l1jqrCxsVA==
X-CSE-MsgGUID: a9radXyPR52Ng6tDrEddFQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7537401"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7537401"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 03:55:52 -0800
X-CSE-ConnectionGUID: BIdot2dZQHW22njqG5QqdQ==
X-CSE-MsgGUID: w8V3sy99RmKucDo2Wxt9PQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="21143974"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.252])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 03:55:50 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Date: Tue, 29 Dec 2026 13:55:47 +0200 (EET)
To: Alireza Ahani <alirezaahani1386@gmail.com>
cc: Hans de Goede <hansg@kernel.org>, platform-driver-x86@vger.kernel.org, 
    LKML <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] platform/x86: hp-wmi: Add HP OmniBook X Flip 14-fm0xxx
 and use SBCO mode 0x04 for auto
In-Reply-To: <20261225204646.762103-1-alirezaahani1386@gmail.com>
Message-ID: <e60cc9df-8cdd-435e-68f7-ede511a8b728@linux.intel.com>
References: <20261225204646.762103-1-alirezaahani1386@gmail.com>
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

On Sat, 26 Dec 2026, Alireza Ahani wrote:

> On the HP OmniBook X Flip 14-fm0xxx (board vendor "HP", board name
> "8D9F", BIOS F.20), the firmware implements HP WMI 0x2B (\GBCO / \SBCO)
> with:
> 
>   - mode 0x05 (inhibit-charge): writes EC OCMD 0x51 = 0x81,
>     OCMD 0x58 = 0x80, BCCO = 1
>   - mode 0x00 (current HPWMI_CHARGE_MODE_AUTO): writes EC OCMD 0x51 = 0x81,
>     OCMD 0x50 = 0x81, BCCO = 0 (does NOT reset OCMD 0x58)
>   - mode 0x04: writes EC OCMD 0x51 = 0x81, OCMD 0x50 = 0x81,
>     OCMD 0x58 = 0x81, BCCO = 0
> 
> Because mode 0x00 does not clear OCMD 0x58, writing "auto" after
> "inhibit-charge" (0x05) leaves the battery stuck in "Not charging"
> (power_now = 0 uW) on board 8D9F. Mode 0x04 is a strict superset of mode
> 0x00 that also clears OCMD 0x58 and cleanly resumes charging without
> reconnecting AC.
> 
> Switch HPWMI_CHARGE_MODE_AUTO to 0x04 and add board 8D9F to
> hp_wmi_charge_control_quirks.
> 
> Tested on HP OmniBook X Flip Laptop 14t-fm000 (board 8D9F, BIOS F.20):
>   - GBCO initial read returned 0x00
>   - inhibit-charge (0x05) -> BAT0/status = "Not charging", power_now = 0 uW
>   - auto (0x00) -> remained "Not charging", power_now = 0 uW
>   - auto (0x04) -> cleanly resumed "Charging" (~27 W) without replugging AC
>   - force-discharge (0x02) -> BAT0/status = "Discharging"
> 
> Signed-off-by: Alireza Ahani <alirezaahani1386@gmail.com>
> ---
>  drivers/platform/x86/hp/hp-wmi.c | 9 ++++++++-
>  1 file changed, 8 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/platform/x86/hp/hp-wmi.c b/drivers/platform/x86/hp/hp-wmi.c
> index 111111111111..222222222222 100644
> --- a/drivers/platform/x86/hp/hp-wmi.c
> +++ b/drivers/platform/x86/hp/hp-wmi.c
> @@ -593,7 +593,7 @@
>   * GBCO returns literal status values in bits 7:0.
>   */
>  #define HPWMI_CHARGE_MODE_MASK			GENMASK(15, 8)
> -#define HPWMI_CHARGE_MODE_AUTO			0x00
> +#define HPWMI_CHARGE_MODE_AUTO			0x04

Can we just change it like this?? Won't it break things for some other 
device?

--
 i.

>  #define HPWMI_CHARGE_MODE_FORCE_DISCHARGE	0x02
>  #define HPWMI_CHARGE_MODE_INHIBIT		0x05
>  
> @@ -715,6 +715,13 @@ static const struct dmi_system_id hp_wmi_charge_control_quirks[] __initconst = {
>  			DMI_MATCH(DMI_BOARD_NAME, "8E3B"),
>  		},
>  	},
> +	{
> +		/* HP OmniBook X Flip 14-fm0xxx */
> +		.matches = {
> +			DMI_MATCH(DMI_BOARD_VENDOR, "HP"),
> +			DMI_MATCH(DMI_BOARD_NAME, "8D9F"),
> +		},
> +	},
>  	{}
>  };
>  #endif
> 
