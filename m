Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797246508;
	b=Vmm8KvE6z4ezhsQJwu6SnAWlpnNABRj0kWJGIVOo9EsYJOAcQd8lwoF4GEpzpDk8T1RA
	 B45rjVeZ637RHGhzucLWwIZAnRjkQ6OwhLj/gvTw3veQI8mtI+IJlWkCL8+VxFXSpyfB0
	 EVayHudfNru0jvozbRDOCzo+vK6rNaWl438+oQxVLONkyUDLsLbWfeW+mByvv+aTa/QXJ
	 /ezv5eHLBUX7Wpwmc86QU0mAdJoVsMPxurCm2rdG9cVDGnd4K8WZmUG0ZHt5C8a//qCn/
	 g5zmroQK1KP1avyUG/qNye/YI8t5c3vzca6bDN2YzJkhHMqxNw92ncvTRVrpmGdh+uA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246508;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:To:cc:
	 Subject:In-Reply-To:Message-ID:References:MIME-Version:Content-Type;
	bh=utS49Kzb3lI4oJYrslcaVitetfMkyuHpAgsTTdjZKT4=;
	b=fM9s2lhg7kS+tJKV4UD2YELxzhYnF7DGo68UT64uKZ6zp76U4SPB4zOK7ORuOwKVDF5a
	 B3UcIPZA477WL68G7vgdVDpxyF/hNuI4gRNSFmqDa3B7z6BXJNhB72NG4ovy5OVeaEntQ
	 FHfnMpYYTCGrIwbW8jtL0h/Sv4Kj0U9nQfZSTmzIKPhlWicDkkHD1je9FjzglEsKO59sq
	 DzrZgp5ft1R0vUX0/ctjsQBZAwF6VA+4GUF9go0erUDQCNKMdGK2/hi0IVh92WkfdlLif
	 gV+he5veeFI8cxHPWkMZ9/FdYgj3XdFfBWrFpTiWIZEQG5KVgizp3k5SB9++ZdRewwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jz9vqV2o;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B20BB60A6F41;
	Mon, 14 Dec 2026 11:08:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B20BB60A6F41
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jz9vqV2o
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797246508; x=1828782508;
  h=from:date:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=utS49Kzb3lI4oJYrslcaVitetfMkyuHpAgsTTdjZKT4=;
  b=jz9vqV2okDtla+Kmz/qKPux0Dd0afFy4NmlsQdwtyXc/vD6ciq2Y62F9
   r94z+daKTFwNmx7Ye+hk4A14KXB2pZ+564pN3TuMn8F4AsXCVjIogn4ju
   X3ompKpUilisvtfC7qf+uFT2VhBDYcWVEUImRY2246UT6PIkTVtmwouwb
   JLDwhKZKapU+GbDp+hbuAKbNPK8Mp0v3F39D4rbV7Ax6La1dw61cH8AO6
   sOB8cRn1gyiwhWkrAegUctT6mCnmoO60cJ5djRC0P14f5xElEJR5G4zkz
   UsUrnyy6kpalUtF8Cr3sPSe2q/aU45r8TwIUGM+Oper3xWOGsFDG6PYhB
   g==;
X-CSE-ConnectionGUID: sDxliHGrQgikiT1nxqsWzg==
X-CSE-MsgGUID: /mL2DXBhTBGByJ4YfneZmA==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6197772"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6197772"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 03:08:01 -0800
X-CSE-ConnectionGUID: iy9IMnXfS6GrSN24438Viw==
X-CSE-MsgGUID: BfNCUx3XTl6TsTw9PGWkaQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="16510601"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.177])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 03:07:49 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Date: Mon, 14 Dec 2026 13:07:46 +0200 (EET)
To: Sourav Nayak <nonameblank007@gmail.com>
cc: LKML <linux-kernel@vger.kernel.org>, platform-driver-x86@vger.kernel.org
Subject: Re: [PATCH v5 1/4] platform/x86: hp-wmi: fix platform profile values
 for Victus 15-fb0xxx (8A3D)
In-Reply-To: <20261212174803.19785-2-nonameblank007@gmail.com>
Message-ID: <eb885cfc-26b0-338a-90bd-9188983d0944@linux.intel.com>
References: <20261123152917.14260-3-nonameblank007@gmail.com> <20261212174803.19785-1-nonameblank007@gmail.com> <20261212174803.19785-2-nonameblank007@gmail.com>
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

On Sat, 12 Dec 2026, Sourav Nayak wrote:

> Currently Victus 15-fb0xxx (8A3D) takes victus_s_thermal_params,
> which causes it to register as incorrect EC layout while cold boot.
> 
> - On other hand windows Omen Gaming Hub registers EC offset as 0x95,
> - which is set in driver as HP_OMEN_EC_THERMAL_PROFILE_OFFSET.
> - So, address it by adding victus_s_ec_thermal_params.
> 
> - Also perfcontrol modes as performance (0x01), default (0x00), quiet
> (0x03) registers.
> 
> For boards like 8A3D not sharing balanced and low-power as 0x00 in GPU
> CTGP/PPAB states they can -ENVAL for boot and module loads at incorrect
> state, So check for params low_power != balanced to not regress boards
> with same readbacks in cold boot or module loads. e.g., 8C78 (0x00/0x01)
> 
> Fixes: dcabd63cd12c11 ("platform/x86: hp-wmi: Add Victus 15-fb0xxx support")
> Signed-off-by: Sourav Nayak <nonameblank007@gmail.com>
> ---
>  drivers/platform/x86/hp/hp-wmi.c | 32 +++++++++++++++++++++++++++++++-
>  1 file changed, 31 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/platform/x86/hp/hp-wmi.c b/drivers/platform/x86/hp/hp-wmi.c
> index 0069af86800e..4586129a898a 100644
> --- a/drivers/platform/x86/hp/hp-wmi.c
> +++ b/drivers/platform/x86/hp/hp-wmi.c
> @@ -125,6 +125,13 @@ static const struct thermal_profile_params victus_s_thermal_params = {
>  	.ec_tp_offset	= HP_EC_OFFSET_UNKNOWN,
>  };
>  
> +static const struct thermal_profile_params victus_s_ec_thermal_params = {
> +	.performance	= HP_VICTUS_THERMAL_PROFILE_PERFORMANCE,
> +	.balanced	= HP_VICTUS_THERMAL_PROFILE_DEFAULT,
> +	.low_power	= HP_VICTUS_THERMAL_PROFILE_QUIET,
> +	.ec_tp_offset	= HP_OMEN_EC_THERMAL_PROFILE_OFFSET,
> +};
> +
>  static const struct thermal_profile_params omen_v1_thermal_params = {
>  	.performance	= HP_OMEN_V1_THERMAL_PROFILE_PERFORMANCE,
>  	.balanced	= HP_OMEN_V1_THERMAL_PROFILE_DEFAULT,
> @@ -168,6 +175,11 @@ static const struct hp_wmi_board_params victus_s_board_params = {
>  	.fan_profile		= &victus_s_fan_profile_params,
>  };
>  
> +static const struct hp_wmi_board_params victus_s_ec_board_params = {
> +	.thermal_profile	= &victus_s_ec_thermal_params,
> +	.fan_profile		= &victus_s_fan_profile_params,
> +};
> +
>  static const struct hp_wmi_board_params omen_v1_board_params = {
>  	.thermal_profile	= &omen_v1_thermal_params,
>  	.fan_profile		= &victus_s_fan_profile_params,
> @@ -251,7 +263,7 @@ static const struct dmi_system_id hp_wmi_feature_boards[] __initconst = {
>  	},
>  	{
>  		.matches = { DMI_MATCH(DMI_BOARD_NAME, "8A3D") },
> -		.driver_data = (void *)&victus_s_board_params,
> +		.driver_data = (void *)&victus_s_ec_board_params,
>  	},
>  	{
>  		.matches = { DMI_MATCH(DMI_BOARD_NAME, "8A44") },
> @@ -2390,6 +2402,24 @@ static int platform_profile_victus_s_get_ec(enum platform_profile_option *profil
>  	if (ret)
>  		return ret;
>  
> +	/*
> +	 * Boards like 8A3D, Uses distinct EC thermal profile values

Misplaced comma and capital letter.

> +	 * (0x00, 0x01, 0x03) without sharing balanced/low-power
> +	 * via GPU CTGP/PPAB states don't need comparison on them.
> +	 */

Can you check the grammar, I cannot seem to parse this sentence.

> +	if (params->low_power != params->balanced) {
> +		if (tp == params->performance)
> +			*profile = PLATFORM_PROFILE_PERFORMANCE;
> +		else if (tp == params->balanced)
> +			*profile = PLATFORM_PROFILE_BALANCED;
> +		else if (tp == params->low_power)
> +			*profile = PLATFORM_PROFILE_LOW_POWER;
> +		else
> +			return -EINVAL;
> +
> +		return 0;
> +	}
> +
>  	/*
>  	 * Boards like 8C78 have tp == 0x0 || tp == 0x1 after cold boot,
>  	 * but logically it should have tp == 0x30 || tp == 0x31, as

-- 
 i.

