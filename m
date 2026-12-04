Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796409866;
	b=J7gZ8qDRxuxq7lRi2iXvCS1/5ZxnhZRP/k5oRMbPFQESOwH8qlZjSsgYpUQG0cMhYFOJ
	 KPpjt5Nr8PEWRZxVroc6B6go5Cernaqp0IaaPRE2v9pKeS2qXHDba3jHYEhnusogHDF6e
	 xhyxmuULkbCAPQqZtW5Mn0B4qvFgGiqSnpKCqtqkG5IuzOnbOHsD/WC5B7/GZvm2y3ggh
	 xPqcEbPskMjslNCtD5Xte95Gj8AaqJildo/hBgRt+nHg1yG1w0rVREaoM9YgCYEbQMWVW
	 FB6d14nCIrFZeKJk7BxK7VHhfx+aRfYwi0fQMkzEV8YCGfXDwut8bbTJpuXS6iq/cvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796409866;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=Jjk4plu0/Z8Xm6+uY7FP+yoUXUpVT3+YplvJgt+0AaA=;
	b=Mm2kOxfasiuoDOAu2Hi/NAZbAxRt3vClmR4rTSbVY4CV9lITmedwrqJg5FBxrCjVZhu4
	 2x1dgu0zcIbkpfqqzxESzU+MJe+sk5AlyE5GFRbr5g67QaLHzxvoPBDcWv6MMUw3MMZuZ
	 qz0hHyAl9mE+miR/X3FBESeW1MPAClmJN0sTr8uYdlcCpMAMYEuHG57g5w3BTBG1f+j54
	 vZkp+MpLG+1QL/TSjOAWDCPako1EFW2xm+lrUKcFOBGjDJhbvW5uIiO0sh+yIfTaMrNFH
	 zBMQC4sE08QFcWpYUMS58GCNxRlM552W39OZ/7soh/RSYHrvn5xDOlWRawc9XVuZstA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BEsDGbJo;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E47B606A336;
	Fri,  4 Dec 2026 18:44:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E47B606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BEsDGbJo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796409867; x=1827945867;
  h=from:to:cc:in-reply-to:references:subject:message-id:
   date:mime-version:content-transfer-encoding;
  bh=SoxaeLv8HzcnQjsLLtCqvYj0wFktkFhf2kERq1W0wYs=;
  b=BEsDGbJoT8l0F6xqo4AROK8s9Of14Waefc3INajsiE2s7/k5cZ6C42Gz
   DNMm9OzfiJQZ/Bq3KCR2+Q+btjGpIPfC7NBr1FcGvUprjy/vB6UFplP/q
   RGBKfg7HxU34SRHlvgzlBFBXxU+ajRkeNE+DtIzZFCX+uD5oo1+Y6CLtn
   6Bm1SZlCHpjHl9nKT7CXf6FnwB1yEDcDPQcAyrbIP5pBUzYuiwwg2V7ks
   7OTvTMQUq9EaPeEDP8pKH934JfwXLzb+jd46sdCcyEVUd68pk48YeLQGl
   v9Yv8s1DwMAEvj7yPNhjaaop+lbT8+f17j4LgsBiw19zdgzWOv1e88oTU
   Q==;
X-CSE-ConnectionGUID: zSpeKyc8TXG4Cth7aODJxQ==
X-CSE-MsgGUID: W9S5OQBqQKqll7zwAMffmQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="19867"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="19867"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 10:44:26 -0800
X-CSE-ConnectionGUID: l0aXt3eTRZOZzCNRd3gYGA==
X-CSE-MsgGUID: 0SI2ZwOXReq2CHBHxdzhjQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14011260"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.47])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 10:44:23 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: Rajneesh Bhardwaj <irenic.rajneesh@gmail.com>, 
 Xi Pardee <xi.pardee@linux.intel.com>, Hans de Goede <hansg@kernel.org>, 
 Ian Rogers <irogers@google.com>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
 llvm@lists.linux.dev, Elkin Cruz <elkin@google.com>
In-Reply-To: <20261119171033.1535923-1-irogers@google.com>
References: <20261119171033.1535923-1-irogers@google.com>
Subject: Re: [PATCH] platform/x86/intel/pmc: Fix mode check in
 pmc_core_lpm_latch_mode_write()
Message-Id: <179640985753.24655.13985389687649388632.b4-ty@b4>
Date: Fri, 04 Dec 2026 20:44:17 +0200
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

On Thu, 19 Nov 2026 09:10:33 -0800, Ian Rogers wrote:

> In pmc_core_lpm_latch_mode_write(), when pmc->num_lpm_modes is 0 (all
> S0ix substates disabled), pmc_for_each_mode(m, pmc) terminates without
> assigning m. The subsequent 'if (mode != m || mode < 0)' check then
> reads uninitialized stack memory for m; under zero stack
> initialization (m == 0), writing "S0i2.0" (mode == 0) evaluates
> '0 != 0' as false and latches a disabled substate.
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
[1/1] platform/x86/intel/pmc: Fix mode check in pmc_core_lpm_latch_mode_write()
      commit: 6af355b5a0125871f0ede905c303b80bfae34d7e

--
 i.

