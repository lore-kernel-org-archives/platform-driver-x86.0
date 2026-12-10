Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796905619;
	b=apnlBzLF+p9oqoxFOzfvOpb6tKP4Tk71/SmrlXOtLhtfNH4st9kAXxhlNDhqrT+mbQ9L
	 WothmDrDnZuSzLYGTEqElg218DGuJ4Kxs7DyYjZSRmHBBqN/qx0C1O1hqyE8k3Egve1ZY
	 3JVD3IqbPNIJfLIUnL6XV+/GTkVKY/3Q6STGKypjWIT+Lpd7+YY4zmTRad1nI9j1F71d9
	 mxW5ZMQ0zQuDoyVQ/L8Nwm1HtWorSWdR/0mzpKc1Y5bxTuMRKue/6uxGq8j+He5n/v5bT
	 /hW0umLycQJjQBUiQhaKUnEe4LK5UgGxF7FyzEHODGRxF2pdHSnHB+oEDCvvOq+Y7pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905619;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=LHY6tPUqsShWZhcRxUcNI7cUFMyzMaGHW02CyKi+Z0o=;
	b=vwbx88qnQb1+jHLk13QRBHBxxeU/5Q5yJS3nscr+Z4l9YKe6f3xPUvOEYyvVT1SyQ0X+
	 +z+JzmiS1h13Ksi8O4vPt4u0yh3oHsDIIdYimTqUU3JnfxJoV4nUPTRl1sw8zqV62m/Br
	 0XYhmgKq/oGt3bZAKbs6h9g0neQZKL7eHa13YgBTPOrUF9Mg+8EcMNHbLawrDU1RGFJqx
	 mHgPlffkJO/Fdaix52wqhpd4zag14ICsZlQl0gHcpdSzAqeo7ghcvDzZXqcgNNrsZvpXq
	 0TUGAQenMSltkQaj74hdBkCplNrJuGORWRLJzrQQK/8Szc3tRPD8pZ6b8MUw5tXmHYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gzdaBk5C;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC814606A32D;
	Thu, 10 Dec 2026 12:26:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC814606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gzdaBk5C
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796905619; x=1828441619;
  h=from:to:cc:in-reply-to:references:subject:message-id:
   date:mime-version:content-transfer-encoding;
  bh=LHY6tPUqsShWZhcRxUcNI7cUFMyzMaGHW02CyKi+Z0o=;
  b=gzdaBk5CHcqbFhbWRVbSHOhhZsJ//+ZyzI5tc/RROKYlD9AJn29w4Ge+
   /QVAB7XCvC8QQMKCiZCs13397pq7ZT76hP6/yTKAs4rwxsdnfNcxEzsJr
   oLl0gaEhqgizzDrweX1TvdkorIV2t4taGk09LLVymPRcT06Vv0ATnv/8W
   /B3Kctr+I3tA2QkYRafd1K+at0XPx8lzzt3mh2LjjqupqxECNls2+AKRo
   akltdAnFOCRMbBm0F2wFG3OhX7y1rl3pfq0xRKQzjDkxiTdbsPYzTYKtG
   k/LchsALtanx/cgjlHH4Ntf9ELY/EySjuRqLZHuQ196p0Qt+4wR8Ql80t
   A==;
X-CSE-ConnectionGUID: SHFSAkULT0aMVFdRABCxvg==
X-CSE-MsgGUID: H/oUnmZCSIWUSHPsNuJWGg==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5943801"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5943801"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 04:26:59 -0800
X-CSE-ConnectionGUID: Mhagly6ATSOiTU8zg4Z4Ww==
X-CSE-MsgGUID: 7usk8ge6SL2NJjIoq0eViQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15447109"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.17])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 04:23:52 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: Rajneesh Bhardwaj <irenic.rajneesh@gmail.com>, 
 Xi Pardee <xi.pardee@linux.intel.com>, Daniel Betz <dnlbtz@gmail.com>
Cc: Hans de Goede <hansg@kernel.org>, platform-driver-x86@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Angel Lindo <angellindo@gmail.com>
In-Reply-To: <20261208213810.562280-1-dnlbtz@gmail.com>
References: <20261208213810.562280-1-dnlbtz@gmail.com>
Subject: Re: [PATCH v2] platform/x86/intel/pmc: Add Sunrise Point-H support
Message-Id: <179690542650.7055.14485848981627314756.b4-ty@b4>
Date: Thu, 10 Dec 2026 14:23:46 +0200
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

On Tue, 08 Dec 2026 22:38:10 +0100, Daniel Betz wrote:

> spt_core_init() decides between the Sunrise Point and Cannon Point
> register maps by looking for the Sunrise Point PMC PCI device, but only
> the SPT-LP ID (0x9d21) is listed. On Skylake-H/Kaby Lake-H systems with
> a Sunrise Point-H PCH (PMC 8086:a121), pci_dev_present() fails and the
> driver takes the Coffee Lake path, using cnp_pmc_dev. That map does not
> describe this PCH, so the debugfs output is wrong.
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
[1/1] platform/x86/intel/pmc: Add Sunrise Point-H support
      commit: e1468e753a785f93c72f2e87715e22c651dc76a7

--
 i.

