Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796920119;
	b=ACNp01YfXqoUo4+rYX3iK54QhiE3v0z4EGmSpnd1LSBXKvZOzOg6lpND/8acUNWrOaAy
	 ose70rqTi4J9v5x9F9zcayJyG2sig4LB7Q3NHh5Ed9OMoB19DhWYaa3CnB47erqgxdS14
	 XuoX8FyD7P9L2jCLk875nvtnsNS0hG2fkscNZoJ777vjIfVpa8sw5JsVdb/n0z322JvO1
	 Gz0Gp21/AFMhVyGzHhqVWAUslcnC094Q1GxgQMvkvtUlwl8qdKZbof5g5LqavP8V1zwZl
	 wJSkddBzLwOmPOLQTG6rnEBn68GtVLaNe8/OIDjXr0mdZ/7v2GJDgMN9fV/dNX4zU+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920119;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=ca1fwYQOQfgdW3q0zkTDU5UVo50zQcjqrVmvvUjAxOI=;
	b=bCQUtE4wemJMBJcQIMT36fkvB+W3KPs2bVRlrohMchn9aboG1tB9CoZHhsPr9OOpQSLF
	 Rc8rBfYXn+D+urG7OjBpIF4sppQtKeWry0Ow3y2Ufah8FY/p/e1hvBsESU0yFqg61s7yR
	 Yev+dB5T0EENcxBqUMyW/NppXO3HeqBoGO2KtAwB6ICiyDL8ewnX/uobbBTGpa8rLPbbp
	 Jn/rGnQ8LO1Q9g7tc7YTv0Sqf4G67+/fPoyaDsnPw0/f+uRzI4QEce/sVeM+JXw4XSLUW
	 UeFcmu65MA8wkrK6OjRGsGlj3rAww6beqsyJGAbYVZj4CkdLBNbOK3gDkbhgx1H8Abg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=d1e8PH12;
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98FCD606A327;
	Thu, 10 Dec 2026 16:28:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98FCD606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=d1e8PH12
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796920119; x=1828456119;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=ICCEEgnx0+I9EIamBmjgBW+cintvAG3lWZylSbX1X5M=;
  b=d1e8PH122ROfXYscOLRGM2CEsq9aKqpEA7+g4uNwtdaVK5wLtj41eq7y
   nTWu83m3JI09xDBaD5prJ8vhdGXIvHGr4qZOq1KaVuojklPrRb8fPoKxY
   GEp0YxlOmDNPILR/fTjq5WZl3Dki9uWDpMshb5yFWZCjjJPdb11xKCMC+
   pPrRiZczmiYRa/MaMXOoVIepGbvOUlqbWVnnDqOV0mLFNqx/9MQ0ym8pC
   m4VB8u02eZjf/wR3mLnNKdOznzl1jLNh55xPQkWW1AhDzajwTyu4+XUBG
   DWzIlk/tJVWvfECFPzXR2fob1A76bIF+XjF0NayXSyghUVvAt8wQWgR+n
   Q==;
X-CSE-ConnectionGUID: T8t0a6B9R1eGwCBf37clng==
X-CSE-MsgGUID: HuWd93oPTMSdxCzohG73Mg==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="680444"
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="680444"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 08:28:27 -0800
X-CSE-ConnectionGUID: cgpz9AquTY2DdIw43gUFZQ==
X-CSE-MsgGUID: j4pORsAbQGarUjKkmdlWvA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="7110895"
Received: from skuppusw-desk1.jf.intel.com (HELO [10.24.80.125]) ([10.24.80.125])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 08:28:26 -0800
Message-ID: <664381bd-8ceb-4335-a182-84fcccbd7339@linux.intel.com>
Date: Thu, 10 Dec 2026 08:28:26 -0800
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
Subject: Re: [PATCH v1] platform/x86: ISST: Add Coral Rapids to support list
To: =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Hans de Goede <hansg@kernel.org>,
 Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>,
 platform-driver-x86@vger.kernel.org, LKML <linux-kernel@vger.kernel.org>
References: <20261203212823.1038385-1-sathyanarayanan.kuppuswamy@linux.intel.com>
 <9c3a0fab-9dfe-a69f-b802-7ab778441898@linux.intel.com>
Content-Language: en-US
From: Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>
In-Reply-To: <9c3a0fab-9dfe-a69f-b802-7ab778441898@linux.intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Ilpo,

On 12/10/26 01:48, Ilpo Järvinen wrote:
> On Thu, 3 Dec 2026, Kuppuswamy Sathyanarayanan wrote:
> 
>> Add Coral Rapids (INTEL_CORALRAPIDS_X) to isst_cpu_ids[] to support
>> Intel Speed Select Technology (SST) in virtual machines.
>>
>> On bare metal, a CPU model entry is not needed for Coral Rapids. The SST
>> common driver already loads on it through the family 19 server check in
>> isst_features_allowed(). That check is skipped when running as a guest,
>> so an explicit CPU model entry is required to enable SST in a VM.
>>
>> Reviewed-by: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
>> Signed-off-by: Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>
>> ---
>>  drivers/platform/x86/intel/speed_select_if/isst_if_common.c | 1 +
>>  1 file changed, 1 insertion(+)
>>
>> diff --git a/drivers/platform/x86/intel/speed_select_if/isst_if_common.c b/drivers/platform/x86/intel/speed_select_if/isst_if_common.c
>> index 4c04f0bc9b47..2c128a17f882 100644
>> --- a/drivers/platform/x86/intel/speed_select_if/isst_if_common.c
>> +++ b/drivers/platform/x86/intel/speed_select_if/isst_if_common.c
>> @@ -836,6 +836,7 @@ static const struct x86_cpu_id isst_cpu_ids[] = {
>>  	X86_MATCH_VFM(INTEL_ICELAKE_D,		0),
>>  	X86_MATCH_VFM(INTEL_ICELAKE_X,		0),
>>  	X86_MATCH_VFM(INTEL_DIAMONDRAPIDS_X,	SST_HPM_SUPPORTED),
>> +	X86_MATCH_VFM(INTEL_CORALRAPIDS_X,	SST_HPM_SUPPORTED),
>>  	X86_MATCH_VFM(INTEL_SAPPHIRERAPIDS_X,	0),
>>  	X86_MATCH_VFM(INTEL_SKYLAKE_X,		SST_MBOX_SUPPORTED),
>>  	{}
> 
> I don't remember if I sent the automatic thankyou email after applying, 
> but it seemed that these coral patches caused build fail so I dropped 
> them.

Thanks for checking, and sorry about that.

INTEL_CORALRAPIDS_X was added by commit e83cac046ded ("x86/cpu: Add
Intel Coral Rapids and Razor Lake CPU models"), which went in through
x86/urgent in v7.4-rc4. The pdx86 for-next branch is based on v7.4-rc2,
so it does not have the define yet. This applies to both the ISST patch
and the power-domains patch.

May I know how to proceed here?

> 

-- 
Sathyanarayanan Kuppuswamy
Linux Kernel Developer

