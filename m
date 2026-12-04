Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796405826;
	b=gKhyUdudFhScUygzvNlSFKdXO0ra/3rkNuzv02K/rP0td2nUWK8VHFFueIB5FiTjf7Lz
	 LusQQwC9v2bpwOvMp7QETt92GwIkmbnLMqDxHG2FGpW75f6npzPYiWT7+qQLgsqMw4BE4
	 mCLu1AEQtwoMSbYpS/HZsrLIrds4bsX/wjCACOG6/rsQZzmjKjolEOi/VzT5HexPNaCks
	 3s3ivZvPdbD9PyqDs8jpGB7gmp/SQc67MwaLAFRx6Ro638Jnadba+AhUgDXyrzKC/GrX5
	 xGbU16rMOp+RtQD6g9CT9RylrDuvvxKx9zwvFR9gKV1bg/Ix3tw4SvGZnXi/bACsWbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796405826;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:To:cc:
	 Subject:In-Reply-To:Message-ID:References:MIME-Version:Content-Type;
	bh=coPw2SAx+Pnn+6oLow4U2b+yg9/83nCoYs6q/SyFYH4=;
	b=DQs9MWeHCy+evZG+8z4jTjo7/EggFJQWL+5qqMIWv8WI5MfZa2PAGGYPBVkSLAm3+pkw
	 CLGtpIpQjoQJkq+L6nElUByAq7XjyyDbnTh0GHJrwU92hhk+w+wx+YEvu3Y/zMS+QQdB8
	 7f6xxSMRC/JOdSkISPmLsJG2TKLCIiiApzXjGdb1xWGwHkaMMfqxlE1OrNoQbdAO8NgfI
	 fGCxroUIRdkVa4SqmwBcVSxe+rlpwbUgC90t39wKZdTC9yqNwPaMKDn8ibqyrxLS7GRXm
	 XBPQz3IDZ3/0BVxou1fRvA2avCTYwctJRvJwcZRJDOX2qcuBiWUgfmpz5jxKygCXyEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SbGc5iXR;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E9B4606A322
	for <platform-driver-x86@vger.kernel.org>; Fri,  4 Dec 2026 17:37:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E9B4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SbGc5iXR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796405827; x=1827941827;
  h=from:date:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=coPw2SAx+Pnn+6oLow4U2b+yg9/83nCoYs6q/SyFYH4=;
  b=SbGc5iXRiP8bTs2x9vd8JfxhdRVsG7hhwuZgcXsnnAHsKS2FYK5nb5jJ
   aCog/qg51R81Q1i6wYsW32BwL6tPCrKrwbNzB7D1yZIdDc5f1HUHXiENe
   VdAKi+HMYhDqTOXaM0yUq3W3tR5xRB21zx2LpEmdeRIkw6e7N91Rll1M4
   YA/IwQasOVp6/PIESbaqotRAKz/XyfB1x8B0Zm2kbiYu/GpMY4EsgAWbf
   o4V5RwzHs/exF3rsaOXBtNtEpOiIMAB5GQJvJwDOXoV27A4SdjMd1Dzsh
   QyPjowgLvmOGGV9oXhO7uoUbL4TqBs7etKRRnMdnhrai7RmFzkWa1N/Cu
   w==;
X-CSE-ConnectionGUID: fHrEvuCxTu+Dj782o7jDag==
X-CSE-MsgGUID: fS5RLWcmSN+8q8LpnktlAw==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5332867"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5332867"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 09:37:06 -0800
X-CSE-ConnectionGUID: tClZmgaqQGCrdVvW/gjfNw==
X-CSE-MsgGUID: xse+IJc2RB+dzDAIpYDYsA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14452398"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.47])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 09:37:04 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Date: Fri, 4 Dec 2026 19:37:00 +0200 (EET)
To: zhangchujun <zhangchujun@cmss.chinamobile.com>
cc: platform-driver-x86@vger.kernel.org, Dell.Client.Kernel@dell.com
Subject: Re: [PATCH] tools: wmi: fix free of uninitialized buffer
In-Reply-To: <20261104080403.2100-1-zhangchujun@cmss.chinamobile.com>
Message-ID: <ab7f82f1-5af2-27e7-f9cb-a2d30caa6428@linux.intel.com>
References: <20261104080403.2100-1-zhangchujun@cmss.chinamobile.com>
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

On Wed, 4 Nov 2026, zhangchujun wrote:

> main() declares the buffer pointer without initializing it. When
> query_buffer_size() fails (e.g. the ioctl device node does not
> exist) or reports a size of zero, the code jumps to the out
> label and calls free() on the uninitialized pointer, which is
> undefined behaviour.
> 
> Initialize buffer to NULL so that the error path is a harmless
> free(NULL).
> 
> Signed-off-by: zhangchujun <zhangchujun@cmss.chinamobile.com>

And is this the form you'd normally use for your name? Think of it as 
signing a contract or a document.

For more information, see: 
  Documentation/process/submitting-patches.rst

-- 
 i.

> diff --git a/tools/wmi/dell-smbios-example.c b/tools/wmi/dell-smbios-example.c
> index 1f3e7ab14b68..57a873d94fa9 100644
> --- a/tools/wmi/dell-smbios-example.c
> +++ b/tools/wmi/dell-smbios-example.c
> @@ -154,7 +154,7 @@ static int query_buffer_size(__u64 *buffer_size)
>  
>  int main(void)
>  {
> -	struct dell_wmi_smbios_buffer *buffer;
> +	struct dell_wmi_smbios_buffer *buffer = NULL;
>  	int ret;
>  	__u64 value = 0;
>  
> 

