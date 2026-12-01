Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796136631;
	b=HuVDpm8UJlbYCluvhZZLfwHjE9/RAxIUAkl2peui9WaOHX6OcVTg+D2EpRFQAS4xbjqg
	 r0ZH7oQZIKkMbBhxrglSnqVD+0TzxuShNTzXedDtz1sHY4kRadqvYn3duI+RfxHyHAlH7
	 wm3pbSn5cRibAkFym/YrAy5my/RQ4RdDHUzNYXWbrGvUgG9+eRONa76nayfHK8I3WM+Hx
	 cLUU3X1Ob5tnlBPrB27JInZRYaNUY2yzhkMH6+WAJK2Z+nYAfQeNZWZP5HeCxDMjFn19J
	 aIyF9DULVTHtn51TDVaq5hQpTXZD/w89brbtxGg08Sk+YNsI/OXY6BGJJfXQLKIOhcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796136631;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=kcgRw83mNoJKMMRJoHasBulsWmnGPtr8DmjX2t4xaU0=;
	b=v68QUjeGVvZyrqF+3mX1kRiHJjLX4g8YCpHVFYDCK6DZS+PiFKOBIbrlNvFm5QQkSuXm
	 JnTD/pdqMiPzxVSeQEFSNnQ+3IQWEKtuAgVaUzAdz14iq2O2zcKzQfwqxe3qyGwEan1AS
	 aGLg7piA1lGCW43Pqd6mZWAD4Trw5DqXYlUig8Rx6ziGPQ01f794A6n2CAejSA3i5ZrLL
	 PnM+GlkOf+Rc9iweF6hRtilOmTlU0tTFpwb5ny4mm3L1T+fLDPq6o22Oaf64skxDaIenw
	 MtLoZND65/DNhn6umvre5VN1ueRMicdyFeAsENUVFVHeqwDvN6PyeOATXWXfrviq3Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mOA7TVrP;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3545C606A32C;
	Tue,  1 Dec 2026 14:50:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3545C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mOA7TVrP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796136632; x=1827672632;
  h=from:to:cc:in-reply-to:references:subject:message-id:
   date:mime-version:content-transfer-encoding;
  bh=kcgRw83mNoJKMMRJoHasBulsWmnGPtr8DmjX2t4xaU0=;
  b=mOA7TVrPlducXKkC7fBLew4VeAq/0l6vsk9ht/62JeWBdfP8vM3IhbyY
   LjrF6i2Gmrs1HiPFUvgoqIb7/dUOTPY/9YiOUTY0FIvcN78nTMcF9toEt
   okVbu6s7BCa+7vJcDg9ASkRApD/Mm0bnDV5pvH0npCE/8Pox+Sr1KOFaG
   osHjojkXpe64WVa1O8l2zJbwW7BhO5maOHKd/iWMgLnVDwieGkCwMuxGR
   dxZ7vtMJbcZnbPlbNKII0LrXaEHm3y1AQCN/54cbEVvT509SHpYELfzkm
   L5/ZzUETB1T3GElu5g5nIvrXPHA4/q69Lz5+yom9XBHZmpAjQnpPXTsHO
   w==;
X-CSE-ConnectionGUID: tYvCAbWmRCeLrHu3KuKcYw==
X-CSE-MsgGUID: 7x/UIqbuQoSAL+vKpWUzWQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4922569"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4922569"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 06:50:31 -0800
X-CSE-ConnectionGUID: 2U7KICIZQPiL3QSKbG+hUQ==
X-CSE-MsgGUID: inwkBAq7RRGyAOBoc94gtg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="13491324"
Received: from pgcooper-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.21])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 06:50:28 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: matan@svgalib.org, Armin Wolf <W_Armin@gmx.de>
Cc: hansg@kernel.org, platform-driver-x86@vger.kernel.org, 
 linux-kernel@vger.kernel.org, helian.caumeil@clever.cloud
In-Reply-To: <20261103180750.228116-1-W_Armin@gmx.de>
References: <20261103180750.228116-1-W_Armin@gmx.de>
Subject: Re: [PATCH] platform/x86: lg-laptop: Fix input of super key
Message-Id: <179613662297.15932.14333263867872409175.b4-ty@b4>
Date: Tue, 01 Dec 2026 16:50:22 +0200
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

On Tue, 03 Nov 2026 19:07:14 +0100, Armin Wolf wrote:

> Some devices emit special event codes when the super key is pressed.
> Mapping those events onto KEY_UNKNOWN by the sparse keymap seems to
> confuse userspace, causing duplicated super key input events.
> 
> Prevent this by ignoring those event codes.
> 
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
[1/1] platform/x86: lg-laptop: Fix input of super key
      commit: 9e60bf3fb734f8de4eda159fe7d0bac465cb32d6

--
 i.

