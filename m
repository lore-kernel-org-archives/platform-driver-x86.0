Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797632861;
	b=VKgEJ5OaXbVNTzqtW8Ah+CzO7TTsmPlcwaeKE6ifMLylZjIqRPqRdCZhw/P+VxWq3sGt
	 Pc6wYF0YNXp1OwN7GPECjnSN6PBiiEMIrnpvFofBRLl+9qCdvDZFWZ7205JTg2PZD+OnJ
	 V+JeOnKDmzBay7Jm9KEz8e7fqEBhv936QIXWSwtAm3drNytqozOkPfNkOTbVK9x5jVGJ6
	 danPug/Sj0UhkH2Vr0zGfaB1NszEeWua2OSBh1h4uic4K/7N9PQQ2tKWVdt319cX10vTW
	 NZ/IK9t5zoUFBqoTJGApmBfcE1kc9XCjWcwL+OVXg3jn5P8FRspRCJy3hn12+mOyc6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797632861;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:To:cc:
	 Subject:In-Reply-To:Message-ID:References:MIME-Version:Content-Type;
	bh=fqNfYEw7YrkhzRYaJkbUkfpXGtSFmQM1fy/fkKOIRK4=;
	b=E2EQvWGYtjQnDrKcIRtKsmXX/7KVOKM6Zs/Mfzu1rx77cmg0vBQp4MEel7G8MWRpM/Xp
	 4/vBaBZnW1YnisBHTI5efJ+gtk56Wsq5C8NLeumB8qnNcU3BVCPZhyt8wmUKX2TLdqChP
	 vf2ERb1YH/IgfiJH0fGlzIFDmu3UXC0NkRZnloeqfASS6NR6ifydNth/IWKzcmUoF7tBX
	 q6wY39u2zcDQ8Oj27q6JccmbHJEy3trZ65ORy48BCtOrAJ9EhKJHPLWTkTpk3KpYtwzVW
	 kIkN/w7X5EifsThy9jLEEqVmP5PJJvHxuenhPFFL/UjwjqpU34FvbVKbUl+YejQel4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=arC1H2Yt;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5D9B606A32D;
	Fri, 18 Dec 2026 22:27:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5D9B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=arC1H2Yt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797632861; x=1829168861;
  h=from:date:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=fqNfYEw7YrkhzRYaJkbUkfpXGtSFmQM1fy/fkKOIRK4=;
  b=arC1H2YtS9NteAg9QVx+LkGd57YIAr3nUh6SV+KIZ+YmVbLxwqWuimv+
   hhYTEt5E8LBOGFAlVGWHOV+LlTj63LvGuEkWgy7etxy1nSwub7eaTXbPj
   G4NLVeBi9PjGtsWIWv27/iNfjaMhXn2il6zzXw6QtqTcBDH60aq+pTcxW
   8p2Wypci/xJZ05vteIb+q7rfqW5VW2xgNybWilowq3dYpPi+KzCzFolLX
   R5ny1lraptAqjvVfu1ZumCZSUouASzzk8xIvo3/HN73SMl5kSf5HvUInm
   fhFPDXzD4nFnlcWkrkE1yYPya++FAEZzWYZiVYCRYt36dloDeb8pKRxP1
   w==;
X-CSE-ConnectionGUID: R2umZrlRQQmE4ZiUuN6LPw==
X-CSE-MsgGUID: YsM+Y+44SnupjRoBD5OQ2A==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6725394"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6725394"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 14:27:40 -0800
X-CSE-ConnectionGUID: q1xQEQMITIm89fRVyyznqw==
X-CSE-MsgGUID: mFj4SgwJQ5CWeup+w/UlvQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="18039466"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.243])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 14:27:38 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Date: Sat, 19 Dec 2026 00:27:35 +0200 (EET)
To: Sourav Nayak <nonameblank007@gmail.com>
cc: LKML <linux-kernel@vger.kernel.org>, platform-driver-x86@vger.kernel.org
Subject: Re: [PATCH v2 2/2] platform/x86: hp-wmi: fix power limit failure
 for Victus 15-fb0xxx (8A3D)
In-Reply-To: <20261217211602.24441-3-nonameblank007@gmail.com>
Message-ID: <396e2d57-62a9-a1d6-d0eb-78ee62ffbadf@linux.intel.com>
References: <20261025073406.10085-1-nonameblank007@gmail.com> <20261217211602.24441-1-nonameblank007@gmail.com> <20261217211602.24441-3-nonameblank007@gmail.com>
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

On Fri, 18 Dec 2026, Sourav Nayak wrote:

> Victus 15-fb0xxx (8A3D) does not support 0x29 query,
> Casuing severe CPU power limit after disconnect/connect of charger.

Typo.

Grammar error: comma and then capital letter.

Please reflow paragraph to 72 chars.

> On further investigation the firmware is managing power accordingly to
> platform profile state. So, fix this by adding 'no_power_limit_reset' to
> victus_s_ec_board_quirks.
> 
> Error output:
> [ +14.861905] hp_wmi: query 0x29 returned error 0x29
> [  +0.000036] hp_wmi: Failed to actualize power limits: 41

Can you put this after the first paragraph and intro it with a single 
explaining sentence that an error is logged (not with just "Error 
output:")

> Signed-off-by: Sourav Nayak <nonameblank007@gmail.com>
> ---
>  drivers/platform/x86/hp/hp-wmi.c | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/drivers/platform/x86/hp/hp-wmi.c b/drivers/platform/x86/hp/hp-wmi.c
> index 5fc6820c3cab..982cfae7f255 100644
> --- a/drivers/platform/x86/hp/hp-wmi.c
> +++ b/drivers/platform/x86/hp/hp-wmi.c
> @@ -189,6 +189,7 @@ static const struct hp_wmi_fan_profile_params victus_s_fan_profile_params = {
>  
>  static const struct hp_wmi_board_quirk_params victus_s_ec_board_quirks = {
>  	.fan_speed_auto_reapply	= true,
> +	.no_power_limit_reset	= true,
>  	.restore_on_resume	= true,
>  };
>  
> 

-- 
 i.

