Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796896127;
	b=J/Sek21fDBsE3H+sSmFGaoBdqipf7sOEyMFIliwHgsg86/WCUIPahEppB20b/aAQZshK
	 V+Fh+3XzO0hQADCuQE0dZUeBeONMum9dthiLASBhAVeWJwWnPagX7DS+CfSlQcxWn2Fli
	 VOzSCTJBw7tr5n4sgxsAmjPhIlN76mNOb9HMsC2aWKyFpv5Kn/WDHm5mRuaRlNZYKHz6i
	 gGhhOmJtXU0EgpCdIJAb3nfYrnPwnykczjrK54EAlfzKJBchxtgcaQ9hbhUQX+OX/Y0fS
	 jBWIjbPGeW/kTHA4zTXoDkBFyTp3UXjlmExQ75kbGkfE57kxji9kT5dj7jzm7i5adow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796896127;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:To:cc:
	 Subject:In-Reply-To:Message-ID:References:MIME-Version:Content-Type;
	bh=6frnkCa1VawqAUegFPkx/gx9GojE52Np3YhtFs4sA24=;
	b=x4x6px9HnXn8q3+C0s0KZf6wzmx8nRo2brQ5onfxTPadgrig4R5VWcFFH1zSgcgUgIM7
	 0wB2SZKSlJqeUDtwSgXEYDzll/R+qQRXIzdvYJCI9vlV+kVXQ+YAr3F06jUsTcuIihsRt
	 ICt9ICqcJqSWLNCwm6C4fB5Yc+SQ87fv+Hf0dZW7rjN0Og7wOPUoimc6zZqnPJQ1x7DT5
	 neGxKOI41/jF9oc59nqbYSNVH4tl6IKLjk9VsyWuIy1m6+9N7GZZ1HTURKSqMQ0jQetl4
	 I60TBhjaspmQovHYsWuujqksmw3RKalp/VNijvhAqIbn+RBcPLzjHW9XiTsldKmdJwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=A2+jM1wo;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75BCC606A323;
	Thu, 10 Dec 2026 09:48:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75BCC606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=A2+jM1wo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796896127; x=1828432127;
  h=from:date:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=6frnkCa1VawqAUegFPkx/gx9GojE52Np3YhtFs4sA24=;
  b=A2+jM1wo56uOiEtP6BIXDN3MBNgA/AhSJiw/UazE8x5nbWARAuQYuRBc
   du0iwhFS4tsfq7IgslvxVvq2TVnJRtbkn5MuRRr0mVy05JhpvBX0HupAt
   2Xu4T7zKJ7nWSMI4p3BkeWheIFfZk+JL+KPBnN6HNYIiPGBXxIgSODVZj
   HSWZ+XG/i30c0mt/MwzRBvmXgnw5SoFgC/AA4399K3A49uozYKRDGOp06
   OarF/wsitPxat0ud9gCOlPvOOiujrYSFHx4JEF97xQpxaGYCnD+xpgMrI
   ifGlK3nz0LUNCvzxn3Kn26kUCuH3kKz7MSsXrH70Bvc+YosSPX8A/GQYe
   w==;
X-CSE-ConnectionGUID: v3pV+8oTQ1i+3bNafoUQPQ==
X-CSE-MsgGUID: frIWWRUZTumwVCgWi7qzvQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5797394"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5797394"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 01:48:47 -0800
X-CSE-ConnectionGUID: 4pP+hHZXSly283JnCoABBA==
X-CSE-MsgGUID: 9+ZemfIBQwGgyXfGbdtxuQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="7030803"
Received: from pgcooper-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.244.17])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 01:48:44 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Date: Thu, 10 Dec 2026 11:48:40 +0200 (EET)
To: Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>
cc: Hans de Goede <hansg@kernel.org>, 
    Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>, 
    platform-driver-x86@vger.kernel.org, LKML <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v1] platform/x86: ISST: Add Coral Rapids to support
 list
In-Reply-To: <20261203212823.1038385-1-sathyanarayanan.kuppuswamy@linux.intel.com>
Message-ID: <9c3a0fab-9dfe-a69f-b802-7ab778441898@linux.intel.com>
References: <20261203212823.1038385-1-sathyanarayanan.kuppuswamy@linux.intel.com>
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

On Thu, 3 Dec 2026, Kuppuswamy Sathyanarayanan wrote:

> Add Coral Rapids (INTEL_CORALRAPIDS_X) to isst_cpu_ids[] to support
> Intel Speed Select Technology (SST) in virtual machines.
> 
> On bare metal, a CPU model entry is not needed for Coral Rapids. The SST
> common driver already loads on it through the family 19 server check in
> isst_features_allowed(). That check is skipped when running as a guest,
> so an explicit CPU model entry is required to enable SST in a VM.
> 
> Reviewed-by: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
> Signed-off-by: Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>
> ---
>  drivers/platform/x86/intel/speed_select_if/isst_if_common.c | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/drivers/platform/x86/intel/speed_select_if/isst_if_common.c b/drivers/platform/x86/intel/speed_select_if/isst_if_common.c
> index 4c04f0bc9b47..2c128a17f882 100644
> --- a/drivers/platform/x86/intel/speed_select_if/isst_if_common.c
> +++ b/drivers/platform/x86/intel/speed_select_if/isst_if_common.c
> @@ -836,6 +836,7 @@ static const struct x86_cpu_id isst_cpu_ids[] = {
>  	X86_MATCH_VFM(INTEL_ICELAKE_D,		0),
>  	X86_MATCH_VFM(INTEL_ICELAKE_X,		0),
>  	X86_MATCH_VFM(INTEL_DIAMONDRAPIDS_X,	SST_HPM_SUPPORTED),
> +	X86_MATCH_VFM(INTEL_CORALRAPIDS_X,	SST_HPM_SUPPORTED),
>  	X86_MATCH_VFM(INTEL_SAPPHIRERAPIDS_X,	0),
>  	X86_MATCH_VFM(INTEL_SKYLAKE_X,		SST_MBOX_SUPPORTED),
>  	{}

I don't remember if I sent the automatic thankyou email after applying, 
but it seemed that these coral patches caused build fail so I dropped 
them.

-- 
 i.

