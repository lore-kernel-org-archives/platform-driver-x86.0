Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796136583;
	b=ZGMRX36WdwoLjIjpI16uZJLlB+VkI0Jr64FA9RmKW7HbHkGrF4momhyT6Jbu+M1FA0Y5
	 iGYjR5ZfCsR09VVcn4MZB6+r4SmCHs9tl3OrWLOFUEgvFPa9MS2fPVtUykbORebOdGma+
	 SAYtA9LXgyRJo7UVyk4XPAOR8SKafvOQ/f3s2Ac9iipMy5DNzsdg7U4RpX+dwWept8bk1
	 SNWCiR/8MfuMopXiVlRSxV3736cyuqE/IhgdwjqqlJK99Jhre/0muFFfrdMdhvRGrvxr4
	 RcpdU2l3fyiB+kpx6m4jlOteztRB0czdiTQJPoFzZCsy1BzlQP2k2GCvjr9v5eCyXWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796136583;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=FnhIvGIJMM5a6NiNas0+KuEeHCOQCEGZFWYukrscR4Q=;
	b=v1Dbeqs4/1up5+JGWTdxPy5DaqsmsGZfikIajmDZ/n2SxYEpCZNCqS+osanlplOZgNOD
	 QcThXkvWiY5gXzExmgPX8Zsi/JhkQE79hxkxb7itWdMAGPhFimXKOuuSm7c4EkyHzvhlx
	 wfpurXOqLAfy2Xs/JjyN2LWnxWkU4WILvjUdzsEbj+gds2+duhUx0iSDqY8SbL5u1q8gz
	 q4gPUrO9yBzHPyfV41ZsTDC/w/ZUbEs9FvmqUaFGhKCPdapX1NgdCHdOGKFWB1i7aZCuz
	 3s007/GVdqGci1AiPUWxhtrx0I6wUjX9o1GlJncycrHPrZaHEeQYsZbyWrssd2Jt9iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=k8gc97Vw;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A5CD606A32F;
	Tue,  1 Dec 2026 14:49:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A5CD606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=k8gc97Vw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796136584; x=1827672584;
  h=from:to:cc:in-reply-to:references:subject:message-id:
   date:mime-version:content-transfer-encoding;
  bh=FnhIvGIJMM5a6NiNas0+KuEeHCOQCEGZFWYukrscR4Q=;
  b=k8gc97Vwihduj+ulFcv7vLaTY0iQVc7g3Xr1DQlB0ZnYjF8BpOnrp+XJ
   MrtS56/vKltPmZsoUSdrAG4JozI89tMIIY8YULOKThU7YR2Jf5omi0nzv
   GMr8CtygUZeVtsjK43q7BbdIli75BMo0Qkgj3hZUzu/cgI3CuBxJVPGUa
   MYZ2sxxbaHB4i/CLjdAGlOT/aGcIqVZ4YVSz0qYfYmRPuJKgy02klLQGX
   OC0cxT1kgmkuaYVyrAIwMEV/WjD5wWtLNkvB1mxF1inhjwAtJ6VfUCJDo
   WMLiVw/IsN+jVtnlfg80XHsz1Cfz3POyAbutFSkReL8P6vYvBhADatE2P
   g==;
X-CSE-ConnectionGUID: RT1uEwNZQnCzJV1hbXhZTQ==
X-CSE-MsgGUID: 2E46O1Y4QqOO956nTfpHZA==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5022455"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="5022455"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 06:49:43 -0800
X-CSE-ConnectionGUID: hCQfx/JqT7qXhkx1Tfqi4w==
X-CSE-MsgGUID: nF16gy1vQwq4jdQlCRwVOg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4710178"
Received: from pgcooper-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.21])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 06:49:40 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: hansg@kernel.org, 
 Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
 kapoorarnav43@gmail.com
In-Reply-To: <20261129194445.2805447-1-srinivas.pandruvada@linux.intel.com>
References: <20261129194445.2805447-1-srinivas.pandruvada@linux.intel.com>
Subject: Re: [PATCH v2 0/2] platform/x86/intel-uncore-freq: Fix error
 handling
Message-Id: <179613657443.15932.9685369279798547777.b4-ty@b4>
Date: Tue, 01 Dec 2026 16:49:34 +0200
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

On Sun, 29 Nov 2026 11:44:43 -0800, Srinivas Pandruvada wrote:

> While reviewing the driver code with AI models, identified a few corner
> cases during the device probe and removal paths where error handling and
> resource cleanup were insufficient or improperly ordered.
> 
> v2:
>  In patch 2/2: Use scoped guard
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
[1/2] platform/x86/intel-uncore-freq: Don't remove entries which are not added
      commit: c956f3d0163740b72f829136a377f0922d5908ae
[2/2] platform/x86/intel-uncore-freq: Fix deadlock when removing attributes
      commit: b2d3d971f9e6b8c109dc62cb956dcc05fbb408ba

--
 i.

