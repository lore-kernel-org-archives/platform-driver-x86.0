Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796136576;
	b=npwb1lfRhbzWE7dT38nFElM+J4F3YjgPzoRJJ0nUfeeQ/KFHkXcmlrmmomyBqG6+nA8a
	 iclmcT7f0GgADCMkZmm/83XAzehVpCfc0cYibEVr34GiQETnloR3spW5TquoSy1BL5Lra
	 9hRCGTswGpOxYaQVsOHqcknpZRQ7euSGdgI78WOGMSStcRZicOlrWGUSTM0xMiTO32jB9
	 UaZLzzvCGfVmbNxEYXTSuF9D8JieyX09dvPll/Df+O9khrAHn3970zrjAuymKhX1ZZce3
	 7ZgMhtpfsYr4iU+M/wh1wTejsHqiWYm5DxaTVK3T9+VDCwzaZLAwtriHcfvSc7q++lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796136576;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=TTsaF+SGlhjmT2mo7qYCIIj5InmSsAu2VqJ7J8QhIWE=;
	b=107JdNSSVGUbwdl8Fv1yGe73+EOU9e5DKgQKE0BmQ6+gpT7gcotVEWev9OLILcMBZeeF
	 Ign7WIm5R0yAx8gAfMNkgFrPzQrxsJtgsIE4ehcWbKOWslrNtVlN+P1uNPb5RR1Kf0WUh
	 +48IPWvfgNCTv7FcLhInt8xK/++GitDhr+qjXWMFPoJj+TbZQ0Eqwexk1mwVI98L58gV5
	 /bB0OvLSSFM7eEI50UGDlpuJqfZzUNv6hpjmCU+yDzvZebybd4qKBxz9cFqt5S9TdpQvF
	 MpRSkrv80gkUq9kkS7XYbHbSCEypZMm0FTdO5fXDgVv2a/1pSuTe8C9edITO/xk4Gdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="XNiiJ/V8";
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A89F6606A31A
	for <platform-driver-x86@vger.kernel.org>; Tue,  1 Dec 2026 14:49:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A89F6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XNiiJ/V8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796136575; x=1827672575;
  h=from:to:cc:in-reply-to:references:subject:message-id:
   date:mime-version:content-transfer-encoding;
  bh=TTsaF+SGlhjmT2mo7qYCIIj5InmSsAu2VqJ7J8QhIWE=;
  b=XNiiJ/V8MkevZ4ILKIED5Kbk2/lQ/gpuRwmERL1Tpee4e1jGEg3l44Vz
   voCkmAmrg4ujkAFhh9D8oQmGSbnMN7xnZ06TMLTTRBfGRTWiNiqKMtjsY
   WC4ShygI2/L54SWWaHR3sFeggzD3Z+evMZ2aJRhoD6MtVSFr/kheSF61x
   JpCJvTsHvCK9B1zo2LzaW4CKsOXdl5fyrtxp3vKtjhgEnBCtoJbl7JMEi
   61yhdrwa4E91LzTWYvZv8LY7dDdYXyvcZZQBvajRuoRmjQ/PQIugc2y2+
   d78kufVCJ7PCmiaRn6edvlMk+NA2JWx/7V6YJUHkdGN/R3QxfM02cMxry
   Q==;
X-CSE-ConnectionGUID: WE9PlfAKTGSwGoTF61DLrg==
X-CSE-MsgGUID: sUQLs2kXSvOTij90sTwn5g==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5019085"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="5019085"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 06:49:35 -0800
X-CSE-ConnectionGUID: k5k7ttEuQcmLsgUV09Z1gQ==
X-CSE-MsgGUID: xI8LqMa8QN6LEj4EJlrRbg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="14985040"
Received: from pgcooper-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.21])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 06:49:32 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: hansg@kernel.org, Shyam Sundar S K <Shyam-sundar.S-k@amd.com>
Cc: platform-driver-x86@vger.kernel.org, Patil.Reddy@amd.com, 
 mario.limonciello@amd.com
In-Reply-To: <20261130101958.3655850-1-Shyam-sundar.S-k@amd.com>
References: <20261130101958.3655850-1-Shyam-sundar.S-k@amd.com>
Subject: Re: [PATCH 0/2] platform/x86/amd/pmf: Fix use-after-free on unbind
Message-Id: <179613656716.15932.4241087828038335690.b4-ty@b4>
Date: Tue, 01 Dec 2026 16:49:27 +0200
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2

On Mon, 30 Nov 2026 15:49:56 +0530, Shyam Sundar S K wrote:

> This series fixes two use-after-free issues in the PMF driver that can be
> hit when the driver is unbound while a user is still active.
> 
> Patch 1 fixes amd_pmf_get_npu_data(), which is exported to the amdxdna
> driver and keeps using the PMF device after unbind.
> Patch 2 fixes the util layer ioctl, which uses the device pointer of an
> already open file after unbind.
> 
> [...]

Thank you for your contribution, it has been applied to my local
review-ilpo-next branch. Note it will show up in the public
platform-drivers-x86/review-ilpo-next branch only once I've pushed my
local branch there, which might take a while.

FYI [if applicable to your patch], as per Linus' policy change, also
fixes are mostly routed through for-next unless the fix is for a
commit introduced in the most recent cycle or is clearly a regression
fix.

The list of commits applied:
[1/2] platform/x86/amd/pmf: Fix use-after-free in amd_pmf_get_npu_data()
      commit: 5ae4773f18323b0eb6107c61a40611e3c5f2edc5
[2/2] platform/x86/amd/pmf: Fix use-after-free in amd_pmf_set_ioctl()
      commit: 852e2e5d6e94bfacd7f4522b51a84d0dae2e77d7

--
 i.

