Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797246603;
	b=lGQKNyt4Vh/Y/S6urgTExLpgBGfKV4hDE4ck+VvSIYu5IShihHQSvCqGg1lbEgzJb6Is
	 k7k2JC9aUtjYoysKe138IBM9ITi1ZctDOz9BvvGmuR+Uwr5yh3IEAwgRLzu9o3xR2ms1l
	 b5LEarVcLTgKxJyb3hQg30c9QRZNMIU24qj3NJmpgIPNvvVTYlvkpCMZyEN+2/7oJFKfY
	 h7soONNs1OKUhSH6yKnJejXkKNSD4cwtkbuq7am2+DcG00vX4okBMKyCQNVFK2WQnyXqC
	 Uh3w7OdnrHrd6L5Kf/vaFv75j5qSFOynyShkXMZe2trv+r032ywXzz67NEJ7y4hfBMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246603;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=+U2jHApcIr3GL8R9E1qhYep99//I4CquOiZmH8eiOhg=;
	b=YScZ/OXTfImnaU7NfQgMOUR+8xq4sAcaFDyTttMFhChf/bqM6Yu5XuTTPGu91G4aM8U0
	 Etqu+6sUJJ89dG2QuOdJW08C46z6ngzu/exdMx0VQ14H9R3BFtwbvbprrirBjYlp46udW
	 Nk5S/gU9Z2E6p/3WvDawPJr9cMQFxbo7gRKXGYNsxzc+JQF7CdkyCemS50KmaXtR56vXq
	 pbJFisgvNriYWuL0ybJ4mgImgGt5aX9UzgV5gqQznT3TBUiXa0Myo8jrr2s7qrx0SJ2LI
	 aMIamx1qoo6JkWxpckmBx9lN443SoXXMDKGwiaaXs4Ir4cL2GyfXX0KiOUY13FKcymg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="krrY/iUN";
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C97A606B0D8
	for <platform-driver-x86@vger.kernel.org>; Mon, 14 Dec 2026 11:10:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C97A606B0D8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=krrY/iUN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797246603; x=1828782603;
  h=from:to:cc:in-reply-to:references:subject:message-id:
   date:mime-version:content-transfer-encoding;
  bh=+U2jHApcIr3GL8R9E1qhYep99//I4CquOiZmH8eiOhg=;
  b=krrY/iUNuy565PHFn+PH1YBQsAtImwT3RCtkAPNt3bvVU0PuCGdsjwI+
   0uYwpknaM/e94IqzcdLGaoWlV8E8mThSwzNtvvKyXCpFniuLmWyt1A3zw
   H34xKfWbeaOm2opthMMi84JrNIkEN9jwaCvZz6lBr5wyC3vrN1Ps+UG4z
   Rc3xd+cLoV4GR7XTvod188f34PjUv/J3XMulXYpkwiLg0ewyhsopD+sLb
   /WunNn/Y4aa6xan75xtC5nQcdapb49KW/hw0zubG1/hXhmORfU7+xo+S9
   UraJwtqRIm/tbqF+UZXeh09nQvu4SMoWTPLPUarj/IeVdblhcxCk0i/2B
   g==;
X-CSE-ConnectionGUID: isY1VQMcSqGTU+zAYtPcgQ==
X-CSE-MsgGUID: xLDpI/gHTHGSwj9oDIMIxA==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6166304"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6166304"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 03:10:03 -0800
X-CSE-ConnectionGUID: lbVPGpEOS/e3HHcACrZQsA==
X-CSE-MsgGUID: iqj8qxOQTp6M01h+SpWY7g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="17209257"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.177])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 03:10:01 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: "Lee, Chun-Yi" <jlee@suse.com>, Hans de Goede <hansg@kernel.org>, 
 Jelle van der Waa <jelle@vdwaa.nl>
Cc: platform-driver-x86@vger.kernel.org
In-Reply-To: <20261212185828.528383-1-jelle@vdwaa.nl>
References: <20261212185828.528383-1-jelle@vdwaa.nl>
Subject: Re: [PATCH] platform/x86: acer-wmi: enable hwmon on Aspire
 A315-510P
Message-Id: <179724659577.9747.4987417188332766024.b4-ty@b4>
Date: Mon, 14 Dec 2026 13:09:55 +0200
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

On Sat, 12 Dec 2026 19:58:28 +0100, Jelle van der Waa wrote:

> The Acer Aspire A315-510p supports the Acer hwmon interface and reports
> CPU and external temperatures.

Thank you for your contribution, it has been applied to my local
review-ilpo-next branch. Note it will show up in the public
platform-drivers-x86/review-ilpo-next branch only once I've pushed my
local branch there, which might take a while.

FYI [if applicable to your patch], as per Linus' policy change, also
fixes are mostly routed through for-next unless the fix is for a
commit introduced in the most recent cycle or is clearly a regression
fix.

The list of commits applied:
[1/1] platform/x86: acer-wmi: enable hwmon on Aspire A315-510P
      commit: e3d391bf0ffdcfd8580f5b645ffd1b59bf50fda0

--
 i.

