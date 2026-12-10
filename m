Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796905376;
	b=uVLo7ivMhxcgVf4AcpBm4Q3oxYqGto1Ju6cjRi4hwfY0Nz6KsbPVn+EjLfpoEMfpGlQ6
	 v08x3Sq29DGvd8g31o5tj9WFAb4r2XrcW/rOHT48a9//t2MvpvHNFQ1OyVKPV3lRj446M
	 akEouZakVuPp8gav8np/zSKgjecJVj93tGF7ljwoKLQoSIgFiq6AgLE09Tey38x5WpvvJ
	 iBxEfW7ishZMmY2Eb4T6RPIpFNbq7UN2mmYf01QIQWSkPiy55y0qLqqTQiOSn8Wqop/md
	 rFJnar3Y3h8lmmq767oIpxXOWCemlCRj18sgOK07HXNuWEH/dea8JMLgKcG231Uie6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905376;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=QsWW0n8Nu/duXxL9iMg1+pEIzD4VEZXwSVyAVe7qbfg=;
	b=fKARoZD5QwQjfeL+LR42O+zDEheUgSLJeNcajgBMzJR7uvARlLaIsC5NTlfiFx3CWg/x
	 hajT9n+PeQ7OI1LssY8+1dweGxEp2rAaGy7nKVffCT8n4x7BYYGK3yMGliue/iwHNFNV9
	 KuXdefiXRczroMfwoY7DfYwIqphzsVPcOBm0yMNFLSEjmG1BqOJMayIBjy9XS8RO/U8bx
	 zc1dL27yRUCjVSmHZ5ZaHU2ef52LglFzPlEFvdCWXs72CmSffxKmnYsc9ehLPSfGWIqCn
	 /BgmpCVubXf3Q6u1DTP01ObbWNw325q1wDXG5FwE3yfm4mDuEiTIo2Tsa6sOiZ2NR1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="F/eCnbw1";
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4AD0606A31A;
	Thu, 10 Dec 2026 12:22:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4AD0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=F/eCnbw1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796905376; x=1828441376;
  h=from:to:cc:in-reply-to:references:subject:message-id:
   date:mime-version:content-transfer-encoding;
  bh=QsWW0n8Nu/duXxL9iMg1+pEIzD4VEZXwSVyAVe7qbfg=;
  b=F/eCnbw1LTiRQ2F1kUxqzyDdaFbNrAwDPRGUYnDfVtrD7tW4xo74LLXw
   hHSgOh0ycf+tde6yDN2ENqQBx4EwbDlhGBAYWRNWhAjAwKbe2I9U/exti
   wP3cHWm1YEot97jBcq3Kpn0UO7WSwKhQYJe0TIJmO22DUNlrLMINLbP98
   MCsqmSg7s8vJFS0RjkujcqoSDK075Xyyg02lltnsxeF/Qde8uWfmz1IJp
   WmN50rmHLznT0Zc6nMxnpMc8sYdjQ1MpsuYLZd9o6HlYavBWfxkQi8SSR
   YDMjXFQkewv0+qHBSjvbtZmH31aAt1N7DWLV8/aVJ7AU9di/V+B65DC4b
   A==;
X-CSE-ConnectionGUID: d5w+GJWDRfiKK/+OKIHqqw==
X-CSE-MsgGUID: kxagGRD6T5Wrl/cADolcNA==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5884605"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5884605"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 04:22:55 -0800
X-CSE-ConnectionGUID: T7DmbZedQA+KBrsMoVE0Ow==
X-CSE-MsgGUID: eQC2igbkRr+WAIez7o2+nw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15467081"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.17])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 04:22:52 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: Armin Wolf <W_Armin@gmx.de>, Yifei Yao <donplat@barrensea.org>
Cc: Hans de Goede <hansg@kernel.org>, platform-driver-x86@vger.kernel.org, 
 LKML <linux-kernel@vger.kernel.org>
In-Reply-To: <87ik168h5e.fsf@barrensea.org>
References: <87ik168h5e.fsf@barrensea.org>
Subject: Re: [PATCH v6] platform/x86: uniwill-laptop: Add support for
 MECHREVO WUJIE Series 15 X Pro
Message-Id: <179690536657.7055.15029545836990028476.b4-ty@b4>
Date: Thu, 10 Dec 2026 14:22:46 +0200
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

On Mon, 07 Dec 2026 01:15:25 +0800, Yifei Yao wrote:

> This is v6, rebased on top of for-next.
> 
> Thanks to Armin for reviewing this patch.
> 
> >From 583a8058bf5826e68ec6dd03d600fb0d865704f7 Mon Sep 17 00:00:00 2001
> From: Yifei Yao <donplat@barrensea.org>
> Date: Sat, 5 Dec 2026 11:21:24 +0800
> Subject: [PATCH] platform/x86: uniwill-laptop: Add support for MECHREVO WUJIE
>  Series 15 X Pro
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
[1/1] platform/x86: uniwill-laptop: Add support for MECHREVO WUJIE Series 15 X Pro
      commit: d5870439bebbebf6c94fbd0e1c197cb879d424e5

--
 i.

