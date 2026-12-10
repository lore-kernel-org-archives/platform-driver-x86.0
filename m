Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796905411;
	b=jaABoCzBqkXyI+M1ueSyzLCQqPWgmOZFr99nACFAO5ZalcSPRfHLSwmiGs1KQqa+Lcle
	 gD0CII64gEsQ57gcmQBj8l9a6GzEMF0MEYIs/r4JH3eDs0pVbziAC81I4+/WOZMH1g/4e
	 3pkcGobZqUsHjanrHnE+G/eiJP6i6OdcmMRU+Htt7bfBIyvBjYUlLnBfeuwJHAwBNfG4q
	 G10rDgffVpMlx4Gs+ejdeW8IxFCmgdlEGd05lIM3BH52A2Gof5auy2+Ha1TC1zD562TjN
	 aIDu0yzf71Setj2WAW74sl2sAmlzc8D5gcGAKTNQQke/u3JOREIaHTMrBz78q+ZNB8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905411;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=Td6zmqE0utzUVec4Txg7w1ThlsR/lErasHcHKDschWs=;
	b=SC4+u9XR+B8HZ6rP13TJSg0AZmcC0Rib2vCuQE1mWtXgavO9JYBpm6Z1nnI+1Q/rd9FO
	 UEZAdpWwq5oxv6FQndo9wokF2D3KtfzQbAJY72t9qdFwIhyieAj06vB/3BrsyzJ6TfvTP
	 m2Xj1+yeOK9JiiNe1zRK93J28vPqCP67ksSGjC4G/R7rzrWVo7AEdamCBxcEKXToNPM9K
	 vno7RLDAs36MrtzWIZJCDpD7driV/rSQFnWJI1RBL7FFcRnYCTFbgfK4OyB6jPYpnEs0K
	 jx6NZaTf53cYa4Spqac500iWxbBh1m/SAGPN6s0uCI3LujPx8v4eBZgYg2Vpo6Xm85Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=T1ewzoTR;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77446606A31A;
	Thu, 10 Dec 2026 12:23:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77446606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=T1ewzoTR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796905411; x=1828441411;
  h=from:to:cc:in-reply-to:references:subject:message-id:
   date:mime-version:content-transfer-encoding;
  bh=Td6zmqE0utzUVec4Txg7w1ThlsR/lErasHcHKDschWs=;
  b=T1ewzoTR4cegYIohyPErGqpGldpdr2LscRWD2MydmIQZPhm/dtDF5MQM
   5Z21W2UoumRAgHdcEtq8Og3X1vcQy0Rp9+T6P+RwhW/kv65AJuMFKzrtL
   pr4OrVVYS6vfTuqDyoErUooO4iEilGb/isRLnjUWuFr5FlhFRh8ybFhoZ
   8jwOk0LPgvNZKS0M7yjexalTcSm2pMFM6dj/ik3siEp+2hTvS3B/91/y1
   4jRJsebessGT2ugTVMZnsApZw5l4vfScBpKg9IOnBjAjsvXbfkkaogCQ7
   uQzAC1bWvz6xJxFQuw9xLi1eTb58x7wkBOXvcx9yiNrSSZuWem3/LyGRC
   Q==;
X-CSE-ConnectionGUID: u6g3CtF8QyK1KBtbwXyvxQ==
X-CSE-MsgGUID: O7wF6R6HTiOi6zQYJ4mzQA==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5821802"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5821802"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 04:23:31 -0800
X-CSE-ConnectionGUID: //U3HDFURuGMM5SfGrOYBw==
X-CSE-MsgGUID: H8I1gJmmRnWB+7WBQs3ZeQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15369490"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.17])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 04:23:28 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: =?utf-8?q?Pali_Roh=C3=A1r?= <pali@kernel.org>, 
 Haoran Wang <haoranwangsec@gmail.com>
Cc: Mario Limonciello <mario.limonciello@amd.com>, 
 Dell.Client.Kernel@dell.com, platform-driver-x86@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <179628536137.12336.17075012915006817243@gmail.com>
References: <179628536137.12336.17075012915006817243@gmail.com>
Subject: Re: [PATCH v2] tools/wmi: dell-smbios-example: fix 1-byte stack
 buffer overflow in find_token()
Message-Id: <179690540130.7055.6975218196323058203.b4-ty@b4>
Date: Thu, 10 Dec 2026 14:23:21 +0200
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

On Thu, 03 Dec 2026 16:09:21 +0800, Haoran Wang wrote:

> find_token() builds sysfs paths for Dell SMBIOS token files with sprintf()
> into stack buffers sized to the formatted string length but without the
> NUL terminator, so sprintf() writes one byte past each buffer.  The paths
> are built from the compile-time-bounded token_sysfs literal (46 chars)
> and a __u16 token formatted via %04x (always four hex digits), so the
> formatted strings are 57 and 60 chars plus the NUL, a 1-byte stack OOB
> on every invocation, regardless of whether the sysfs file exists.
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
[1/1] tools/wmi: dell-smbios-example: fix 1-byte stack buffer overflow in find_token()
      commit: 291fdcf16a30008cb0956c3a6ecda2b61eb867f2

--
 i.

