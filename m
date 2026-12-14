Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797262195;
	b=BXIBjq8oJSFYAosWQYSst/GvBZYKyJgOW0ALIN2Uqd0GLdLJfn8mLsiX7z3casxdHYvv
	 mzADP4wesKq2nRU6d3sN8otcCd9xJ4wi0JSeVzskL3NcTZ7Cw1J6PkNGSvUZvY+q6YPyq
	 9fV5Kqq7z35koO5VGW97f4TjUMFnyRqann5kDCvPzNwUIhy1CHxPq8p43U70wszLG6D5A
	 sIDPBjxGdlwEIH/Lmf8EWkPPgXiVR6/UdTZUPwj9QbPZfeMGt1MyIlQMWDTbeMa1UnGvr
	 /fCOGhrBA+H0cszhub4v38o15wZnHggxum9XB6NtofWrIO+5qqoMKPkXiaawzPGpCoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262195;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:To:cc:
	 Subject:In-Reply-To:Message-ID:References:MIME-Version:Content-Type;
	bh=l5REYBr3X0CbbcifBbTrxQCrdGxrlZDo0rX1H8qimeM=;
	b=szqq5l8MZCj4uEz+vHHA9IBekOtsIOf5ANXkv5CNNBZbhIR/h6189yCaaeKM1inLFHH0
	 VMGkiqqDMnIJi8rCLCLNxAc8aDU0C8B51qPoe1p+9T4dY3clanx8lrDOsQ38YzHRqVBTm
	 VB8PRbgGih3cpDICCwAJ6MsTumYUsUFWsye+nK9FhXVtmp5AJ491ErjVUn9SqH0t7wlJD
	 s3ouFl7FoQRkmO2kD+mpmBpQCKm24hzedHf141YfmzuAzsmOnUgEvWP6dElbje9/9RbK3
	 t+CNXygGy7wD5fQ/roJJUVVloMvgxwkiauzMtKYE21blmZfdcTsk7KYR1fiQSZ6Mmag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=P5qAdFKy;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B314F606A6AC;
	Mon, 14 Dec 2026 15:29:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B314F606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=P5qAdFKy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797262195; x=1828798195;
  h=from:date:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=l5REYBr3X0CbbcifBbTrxQCrdGxrlZDo0rX1H8qimeM=;
  b=P5qAdFKy9BWvqyM5GU3lkEaqTZdsxvqvN9GZmfJOtazJ8rMn4zfqZ8tM
   IoRwg7RNiE373OfHGKZsdiGuDpPU6RtTqJ5HYF72qVWalg804SORGlzYD
   euq2fDry8lW1kuYmG4GS1GzrZgVPtZgV/ZdfeP0drMIAXoAzgaXkAfgJe
   A8/YCMON8u6dHa0Vg1qlt0ngiIeZJvii90XZ76rPKTdtOxgX3CB8zhCJa
   zui4HNtXJsCfpGN+huSdmnqNiLP/ZawBhu6RD315pKiCwBzkqwd0Z5Ann
   45hOYJ29WMhvK3KdEd90ovtO/Mk5B2AiPzSJoWNjhbp1zVHyDmR6ba3JS
   A==;
X-CSE-ConnectionGUID: 6bSMpXjSR+OiKVXRMhsFQQ==
X-CSE-MsgGUID: 1aXp37rWSrOv4T7RR2SIHg==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6179247"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6179247"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 07:29:54 -0800
X-CSE-ConnectionGUID: GeFKjDkGSUuWoynh4v6VYg==
X-CSE-MsgGUID: QbOOp0YXQJGCu9hRa8oVFQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="16583838"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.177])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 07:29:51 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Date: Mon, 14 Dec 2026 17:29:47 +0200 (EET)
To: YoungJoon Lee <getfeus@gmail.com>
cc: mitltlatltl@gmail.com, Hans de Goede <hansg@kernel.org>, 
    bryan.odonoghue@linaro.org, platform-driver-x86@vger.kernel.org, 
    LKML <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v2 0/2] platform: arm64: huawei-gaokun-ec: Fix short
 transfers and PAN ACK masks
In-Reply-To: <CA+m4KrDv0-69kXyM-q3kK1O3dnbadWwDH=s+yH_7uEvVJsj2ow@mail.gmail.com>
Message-ID: <8c71e397-afee-2c84-28b5-0efe54a51813@linux.intel.com>
References: <CA+m4KrDv0-69kXyM-q3kK1O3dnbadWwDH=s+yH_7uEvVJsj2ow@mail.gmail.com>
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

On Sat, 28 Nov 2026, YoungJoon Lee wrote:

> These two fixes address short I2C transfers and PAN ACK mask
> construction in the Huawei MateBook E Go EC driver.
> 
> Changes in v2:
> - Patch 1 is unchanged.
> - Patch 2 validates against the two physical connectors, as suggested
>   by Pengyu Luo. The no-port-update sentinel still sends a zero mask.
> 
> An I2C stub and UBSan verified the empty ACK, both valid masks,
> rejection of invalid indices without an I2C transfer, and short
> transfer handling. The series builds as an arm64 Image and EC module.
> 
> OpenAI Codex assisted with source inspection, regression testing and
> drafting.
> 
> Lee Youngjoon (2):
>   platform: arm64: huawei-gaokun-ec: Reject short I2C transfers
>   platform: arm64: huawei-gaokun-ec: Validate the PAN ACK bit index
> 
>  drivers/platform/arm64/huawei-gaokun-ec.c | 12 +++++++++---
>  1 file changed, 9 insertions(+), 3 deletions(-)
> 
> 
> base-commit: d4000e7b99e06e92f21a3c92098a0476d316e9d6
> 

This series is corrupted.

-- 
 i.

