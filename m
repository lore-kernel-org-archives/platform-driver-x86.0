Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796136647;
	b=uv3dQAbtEUTf9TIGw6PdZ2fylqquLUB56qdGkxD7SL8mapNZuRd9FS1td2e7H5lS3+Jb
	 rqQKyyQj6hLrUtUCI8JHbUujqoli94NM7sCbN9ezjFEb8sA5VQ+VgGP9iRI70dJ7C7rZq
	 VdcJKPt0OPWk/Xw/WREtHKS7rvVYeM6Ohj+UWy/7p+cIirhJN5d9nN3FgVCk1WGqftq2r
	 C3HzuCAw9a60MEa/RoOs7p/tdcnKuTUAeDyIQxykDbI+gN1tZMGVwsY4xk7BTIjM2m3CE
	 sFjrUYpix87Si8ZeReyWpCLJiDiEzGDacBJwztPsIjREzezgCHPoZSc2mlMz2apPnRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796136647;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=EFfwFibhVcGVk5K7Y4YAqTwasjz7xMf+7kKkXscwW5E=;
	b=ZkTd8PNRRZn4rCWKbSua06tne3huFtU1h2ZXiCvWxmgNCQhJm5MCpbE7rxgx+C7Yr0CA
	 gQb93HYRg9PB54GcgKcoGxMmlJw/w8xN8EwvESTSENfu5omij+UGMm4lZxxjMnrfg+FXR
	 yo3vPsrlZ8oVLwt342/4b3fhtJ37RAvA5BO7USIeW7z86UZ+LWkHWf5RXcfFrw6AhHsWL
	 tXmLW6xxZ/lbRbIg4TdDr/aob43EdEKYaX4vqgyfxrgUboaoduM9nzLPOnoOTer98Wh9e
	 Qn2ohbHF3e8hCeuo7KSHmGPzbTyn4RbveLbNyQvg/KpEeExX2a/5fQV5T9xRlw7qn3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JmxtInyv;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47B2F606A32F;
	Tue,  1 Dec 2026 14:50:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47B2F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JmxtInyv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796136648; x=1827672648;
  h=from:to:cc:in-reply-to:references:subject:message-id:
   date:mime-version:content-transfer-encoding;
  bh=EFfwFibhVcGVk5K7Y4YAqTwasjz7xMf+7kKkXscwW5E=;
  b=JmxtInyvC6z1QO7cVGvhzoPZHChUR6or6VoUl7rDPXrMa2Y/JH6WRiYs
   V1qhlhG51zhenrxlvh+G7W3bwys22KPk3QVhPGDs8ZMRO78bSKnQ0tHCY
   bayjkT2PAQyG9429drXZnna7hXyS2Vf5Qi4bTeCMvbgqc6JqAYr/Gtt37
   Vx9oLrdnTTH7rbk9xzzz+xAA6Xd/MMWAa0ed9e6u7jA/qetRYLs2/1kYt
   67sq9pbKor/YtA0KGzMXCWReoPauD2jNb1WhK2AB3K79adLbyTMrcV74j
   wlhRObNMkH5WPzi6UTSYzQj0J5S2Bx2bMDFKyr1pdqrWO4+E1HNaGeu4R
   g==;
X-CSE-ConnectionGUID: youZA58NRUuQoFU1s90TtA==
X-CSE-MsgGUID: 38qEcWB3QIese1U35+EKXQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4922684"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4922684"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 06:50:47 -0800
X-CSE-ConnectionGUID: oHFUUBuaS+Wmx1R+zET2cQ==
X-CSE-MsgGUID: BUExqwdVSVGbf2KBWmz0kQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="13491391"
Received: from pgcooper-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.21])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 06:50:44 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: matan@svgalib.org, Armin Wolf <W_Armin@gmx.de>
Cc: hansg@kernel.org, platform-driver-x86@vger.kernel.org, 
 linux-kernel@vger.kernel.org, daxter1992@gmail.com
In-Reply-To: <20261126151735.442375-1-W_Armin@gmx.de>
References: <20261126151735.442375-1-W_Armin@gmx.de>
Subject: Re: [PATCH v3 1/2] platform/x86: lg-laptop: Fix possible LED
 deadlock
Message-Id: <179613663864.15932.16598916582355354661.b4-ty@b4>
Date: Tue, 01 Dec 2026 16:50:38 +0200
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

On Thu, 26 Nov 2026 16:15:56 +0100, Armin Wolf wrote:

> Calling ACPI control methods inside the .brightness_set callback
> of a LED class device can cause deadlocks because this callback
> must not sleep. Use .brightness_set_blocking instead.

Thank you for your contribution, it has been applied to my local
review-ilpo-next branch. Note it will show up in the public
platform-drivers-x86/review-ilpo-next branch only once I've pushed my
local branch there, which might take a while.

FYI [if applicable to your patch], as per Linus' policy change, also
fixes are mostly routed through for-next unless the fix is for a
commit introduced in the most recent cycle or is clearly a regression
fix.

The list of commits applied:
[1/2] platform/x86: lg-laptop: Fix possible LED deadlock
      commit: 37d8b26727ba0ae78c44814ba5a1f423e5ba3764
[2/2] platform/x86: lg-laptop: Improve keyboard backlight detection
      commit: b354a3c972b6cef862da3ac525b16b04c461017c

--
 i.

