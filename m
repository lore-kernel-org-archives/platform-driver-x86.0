Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796136662;
	b=GoUqOhpjLeyS60AeGgDqXbnvGVObpw4y6ZD1z6vFrP7zM2jCe8fvNTGkzXiS70A0IHhL
	 yh9Gnvwxjwt6hk1ov9TK71yBRI6Esi75mqjnjOc9POrwvr6GnFGWvKIH9RoF4Aa1VMqIr
	 uSEltMcvV9RninbjKQePvDvvZ2PpIcZQDujxrXZPbFuCeSRjJ862u9zQwJejaPYk1xLVz
	 jYrpn66cmr5wZQwO/F7pTxPafLvUL9fhJMHsEZohPoF2KjDyM9FbiJvBkcpETc7mvq40R
	 axhEy4evjK9ohu+Gi1gs+jOVWGHzklbGCAhTdK/6lvX8CVWsGcK1w2CtU394gRpaN8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796136662;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=hXrwDF0LsobffJVmmBBST9vIVmsDrns6kxd8bRD1YX4=;
	b=ap1oGt/Co+hEfZt75qABeIsmgbdXznda2XqaNx7Ab1U0AdOI1JGEW6Vl/GumTJxX7SlK
	 QeuU+rZbkiY4XGwlGLlEc52hnocax3Ca2iFmfopb3oyVIbJEOYLmPQbCfKconu+S1xlnJ
	 i4PjZ9/mQEjniqNgcCl7zxQGDZ/iTWKXw4R3hplo7g2bo/YSec+OCADC4EUgYZ49tYW5r
	 e45I09i4nnFxCAgCSoS4kmPIN2ruBOAbPR5d3nckaq5mncq56ngiCW5gU/mJpPO+4ybXb
	 INa2dLpV4tIRivocTtS5PVJN5LrZDg/w3oV62xHFNc8Zn/24X8QPYo4SGmeCU27zGTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cLptXJRc;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EA8F606A33C
	for <platform-driver-x86@vger.kernel.org>; Tue,  1 Dec 2026 14:51:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EA8F606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cLptXJRc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796136663; x=1827672663;
  h=from:to:cc:in-reply-to:references:subject:message-id:
   date:mime-version:content-transfer-encoding;
  bh=hXrwDF0LsobffJVmmBBST9vIVmsDrns6kxd8bRD1YX4=;
  b=cLptXJRcrvJNdhLzKSOvGPvkaWjhX0F54PmzLYAzynbcvpAOzAE4g8DI
   SzTIoNTABFZtCGnAcJhNksyULZ9oJTChxIxph3U0taq/NmuN4ilolgpM4
   7BOeLWyYI1qqXjelRZj3zCyj6ltklr0lLEWFYI0cHptp+Chv7sphLs7S/
   x6RbP3kQuxqq1B3P8Oas45gGGdHa61xMB+8qAX5OCUmXNGRg01GWzbxD9
   TFbucqW6MBMxBNQKD13+zSCTPlizDm4ujyQKxRJQmwNV16VNwp7R2WIsN
   7idvlrmyva98MQWjI+zbpILyUPOdiwyHKkJdYhW1f6yszhWfK6KoSZ6iK
   Q==;
X-CSE-ConnectionGUID: XTwlOyJPSlysEq0WnDkxtA==
X-CSE-MsgGUID: hmnBZ9wNSuGUIT83TjHkCg==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4931994"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4931994"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 06:51:02 -0800
X-CSE-ConnectionGUID: 0Z/9aiAHTMOk8S2g0iJung==
X-CSE-MsgGUID: zShdg4xoReiDoj98ARK+nQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="13651992"
Received: from pgcooper-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.21])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 06:51:00 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: platform-driver-x86@vger.kernel.org, 
 Martiya Aryan Mehr <martiya.ar@gmail.com>
Cc: qby140326@gmail.com, ilya.gladyshev@linux.dev, hansg@kernel.org
In-Reply-To: <20261125223322.3720-1-martiya.ar@gmail.com>
References: <20261125223322.3720-1-martiya.ar@gmail.com>
Subject: Re: [PATCH v2 1/1] platform/x86: bitland-mifs-wmi: add profile
 support for Xiaomi TM2309
Message-Id: <179613665421.15932.12496701861394858320.b4-ty@b4>
Date: Tue, 01 Dec 2026 16:50:54 +0200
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

On Thu, 26 Nov 2026 02:03:22 +0330, Martiya Aryan Mehr wrote:

> Add platform profile support for Xiaomi Redmi Book Pro 16 2024
> (TM2309), using firmware QFAN values 2, 1, 3 and 4 for low-power,
> balanced, performance and max-power, respectively.
> 
> The firmware can report QFAN 0 as a stale balanced state after
> resume. Map it to balanced for readback, but mark it non-settable
> so selecting balanced writes QFAN 1.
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
[1/1] platform/x86: bitland-mifs-wmi: add profile support for Xiaomi TM2309
      commit: 82fcec964621184cb84f5bd5eb91793fd47ad1c4

--
 i.

