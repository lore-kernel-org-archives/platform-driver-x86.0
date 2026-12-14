Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261042;
	b=bjkWrhuS97BGBR+ZpOKM/Luv82Mo5ywvkhEvfp3C1WhdKAqKvhcW/u2kB6efktz/SkMe
	 q/qjw0+kirroqmRLPt6tqOcFm3WBd1x6wrAbWViAB3xajcOWrAlCbj1nLYfkilHH7NvZm
	 xknNdUdDntnQPOdbU7uv7VLCQ1Fi4p1FQCt90kXb5Qm4xgVpHklK0H8IVQgc7t7ZxW6Z/
	 tP5iMic06B/nWD9VoWbM6yAHBTByg/82Dc4jdNkTXiiskTKYdPfXsZZUkA2oq6k2aVbeF
	 LXVW70Q+8JnfqCCcd6swo7rKn0/UHZIc69LlpmcIW/e+agP9+fs+QMNPU3ti3tDKvRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261042;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:To:cc:
	 Subject:In-Reply-To:Message-ID:References:MIME-Version:Content-Type;
	bh=B1NdHQGShdU4Ijqc5NQI8pdKAuclPoTjqhnEUMWTyWk=;
	b=ioaJ1KY4W4lF7KPmdCUfcCdGImhsAxNhoXaAR6q2+RcndRseg1x+KcgLKcZQaZy0rA2s
	 dT6oiNkr8D7ZMDaCQABq1COjvXjYErGssonzp4DjoMKPne5LPZ2HMp+S9FlTSRVpfd6CP
	 XbE/LFr9STOoHybSqF7AWPo5XoRQmO3RmA3IrSuWWBlPSTgXUuu6VhpQbIBHf83NirKND
	 y3XAC9y5buGkfs3SKcK9DXV6FSncTKmFNq6Wa7F0MZ8g1VFIu2euOAycXhXt0Nj0SPWHr
	 7WYrNwoZsa/qkMoXXAtmwREKTtOjWVvsVDKmboYUnyUPWrIzEmLmFSEKoXt5oX6x15w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="AT+GL/Lp";
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A45C606A327;
	Mon, 14 Dec 2026 15:10:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A45C606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AT+GL/Lp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797261043; x=1828797043;
  h=from:date:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=B1NdHQGShdU4Ijqc5NQI8pdKAuclPoTjqhnEUMWTyWk=;
  b=AT+GL/LpGRhyNeovxdpIHG4qMtpCGkfMGp+yGL8FDBuKo89YObG6pMzM
   w2cZ4Fc+ZHYdMBw4NkDhXZT3fWLNe1OZ5OSbXArEF9LGsaZh3/Vwt2FxD
   IVn/VCvRkSDqygmpLPMdVphztMOi+zmKrODmuGDrPnIXldbnKywbQE3D5
   yjWDeyCiUrkytKm/CDoZBE+naPe6eBNNc5MhWq0Yzhbs0WetHOdNxvKPc
   /pbwhN8YYAjlKQZUCpUA3duPnu5r5/+LfWOOoEI/sAYTrX+v3omawJrOT
   ACo4OXgcomFG0ah1oL0G+yGZrGGVpRWFU9CM+RvR64HVcFkTMN9OXd10d
   w==;
X-CSE-ConnectionGUID: PEM9go6kQTiq4br2SkGQyg==
X-CSE-MsgGUID: 3dbX8gkoTwi/TLkKx0Zw7Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6309579"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6309579"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 07:10:42 -0800
X-CSE-ConnectionGUID: udXWPdFyQnqxp7/MLNoU7w==
X-CSE-MsgGUID: AO3GUCHHTW2PQeanwfKb/g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="16862673"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.177])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 07:10:38 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Date: Mon, 14 Dec 2026 17:10:34 +0200 (EET)
To: Tom Hu <huxiaoying@kylinos.cn>
cc: Rong Zhang <i@rong.moe>, Mark Pearson <mpearson-lenovo@squebb.ca>, 
    LKML <linux-kernel@vger.kernel.org>, platform-driver-x86@vger.kernel.org, 
    Henrique de Moraes Holschuh <hmh@hmh.eng.br>, 
    "Derek J . Clark" <derekjohn.clark@gmail.com>, 
    Hans de Goede <hansg@kernel.org>
Subject: Re: [PATCH v5 1/2] platform/x86: thinkpad_acpi: Update charge_stop
 only after it was applied
In-Reply-To: <20261130074801.796886-2-huxiaoying@kylinos.cn>
Message-ID: <ca5cfa46-bedd-6cca-4fae-a0f1e7c1d49f@linux.intel.com>
References: <20261127015018.81906-1-huxiaoying@kylinos.cn> <9b7206772ad9ff49bbde3c9695c7af4c9aa698f7.camel@rong.moe> <20261130074801.796886-1-huxiaoying@kylinos.cn> <20261130074801.796886-2-huxiaoying@kylinos.cn>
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

On Mon, 30 Nov 2026, Tom Hu wrote:

> From: huxiaoying <huxiaoying@kylinos.cn>
> 
> The charge_stop_threshold store writes the new value into the cached
> battery_info before the EC has accepted it.  If the ACPI call fails,
> the cache and the hardware disagree, and subsequent charge_start
> writes are validated against the stale-not-applied value.
> 
> Move the cache update after a successful EC write and report -ENODEV
> on failure, matching the charge_start path.
> 
> Fixes: 2801b9683f74 ("thinkpad_acpi: Add support for battery thresholds")
> Reviewed-by: Rong Zhang <i@rong.moe>
> Reviewed-by: Mark Pearson <mpearson-lenovo@squebb.ca>
> Signed-off-by: huxiaoying <huxiaoying@kylinos.cn>

Please use your name in Signed-off-by and From, you seem to send the 
email "Tom Hu" but the tags do not match that. For more information, see:

Documentation/process/submitting-patches.rst

> ---
> Changes in v5:
> - Add the missing Fixes: tag.
> - No code changes.

Please submit v6 to own thread, do not reuse the existing thread as 
things get very messy when I try to apply things giving me about zero 
level confidence that tools make the right thing/apply correct version of 
the patch.

--
 i.

>  drivers/platform/x86/lenovo/thinkpad_acpi.c | 9 ++++-----
>  1 file changed, 4 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/platform/x86/lenovo/thinkpad_acpi.c b/drivers/platform/x86/lenovo/thinkpad_acpi.c
> index 4f81855ad721..8fc5569131f6 100644
> --- a/drivers/platform/x86/lenovo/thinkpad_acpi.c
> +++ b/drivers/platform/x86/lenovo/thinkpad_acpi.c
> @@ -9847,16 +9847,15 @@ static ssize_t tpacpi_battery_store(int what,
>  			return -EINVAL;
>  		if (value < battery_info.batteries[battery].charge_start)
>  			return -EINVAL;
> -		battery_info.batteries[battery].charge_stop = value;
>  		/*
>  		 * When 100 is passed to stop, we need to flip
>  		 * it to 0 as that the EC understands that as
>  		 * "Default", which will charge to 100%
>  		 */
> -		if (value == 100)
> -			value = 0;
> -		if (tpacpi_battery_set(THRESHOLD_STOP, battery, value))
> -			return -EINVAL;
> +		if (tpacpi_battery_set(THRESHOLD_STOP, battery,
> +				       value == 100 ? 0 : value))
> +			return -ENODEV;
> +		battery_info.batteries[battery].charge_stop = value;
>  		return count;
>  	default:
>  		pr_crit("Wrong parameter: %d", what);
> 

-- 
 i.

