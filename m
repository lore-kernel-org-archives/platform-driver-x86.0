Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430667;
	b=Hv15CLN5P+DIPGjSLKCvnG3GXis4ma8ZSU11idlR9qZn9BazF839buYdWQXej/kByRc/
	 FI4AbQjxMd9FvqLICevHkGmp4tKrMl2fWECOl74D+iqv/QPHMd1soE1fGFw69W8So+0W/
	 OlXs2KNwamuaMOdx6vrJv8ch+UfUiiEe0xVbmSCkXh1RXfLFvyqA4A7pE59f92ADR/nJ5
	 wEzaRBg5IblRzQ0BQR5qO0zidv80CsTtt5ZqIYoYSOfieq+kweL/jBdHGgDBbAjqcu/Bn
	 s2Q7Ptq2HdHR2304tlbZEX8wizl9nj1h1GHMWwxFtgjskrS1h+wGGTRcn3xhWgLb79w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430667;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=cgBtN1Fx6wIbCFd72owocMGTQjJok1AuJ0J84Ahae3U=;
	b=ql64IxfoY4VXWloe1+Py3uQql9PIvUbE/PNGoH8nHksZT8xb5cRkikUc53m3f9VzUJnz
	 arw2NktcJG7fT5bN+jM3OyNGDt790CvHEmiyHifrnsFU7n8TT7cWxvS9A5Blbs4rXrgO9
	 kSrMFtna3hHbLs91P9zYGxxnMmKrr1LGvngODWwEhuYSqDvB02B/BvrI0OxZEF2nD/elo
	 c/UXfeWogkxcXmeWy8JljQhgzt+xVhpXMfmjd9O/xw5P0HHvHoHSMG8dhHJJe1l1DSmhH
	 38yC1Mp7cwAVdzLkEDcGx3ydT+XF3Jrp6ffGSFABmI1FfyxMIiLycw6H7iGHD3X2z0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="OVDP/5vO";
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D020606A320
	for <platform-driver-x86@vger.kernel.org>; Wed, 16 Dec 2026 14:17:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D020606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OVDP/5vO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797430668; x=1828966668;
  h=from:to:cc:in-reply-to:references:subject:message-id:
   date:mime-version:content-transfer-encoding;
  bh=cgBtN1Fx6wIbCFd72owocMGTQjJok1AuJ0J84Ahae3U=;
  b=OVDP/5vORQTGL1PKUE+DgURmvIYeu2n/0pM4EEG52dxfpAbASSbfOoUv
   n+zGLmsfGXNCyL23yrFD0EK5yL1mz/SWSIfuDUUNcmx4h+vJNTdJvgb3c
   c06JxQWRegCrCLbUvzuPNglb1sknWSsee41q3dMPkoOET+5W9PgzH1EDh
   Bo4+yiNdJSGud6I0hzC+eMz8JKHLkrEqzkh1sxnaH5S1lX9Mr/Iof3YCy
   ryNSFswxTF35qcRGuF28aq2epyVO42LPkfSXv9pHbOtCQ5mbxScBcHQwU
   xIWOMXKxcnEu2DFa45kHUcnHb2XEuLM80y/DLAIQhlHg4lD0fAP5LQccp
   A==;
X-CSE-ConnectionGUID: f9WDa3NYSmu2ce0o5AV/dw==
X-CSE-MsgGUID: 2JHZrVsKRyyXoOYiZILKzw==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6559611"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6559611"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 06:17:47 -0800
X-CSE-ConnectionGUID: Iiy6aAKzTFy76gakRvr+lg==
X-CSE-MsgGUID: HeYhniYbQ6q98hwCG0azHA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17603106"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.9])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 06:17:44 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: Alex Hung <alexhung@gmail.com>, Hans de Goede <hansg@kernel.org>, 
 Mateus Seiboth <mateusseiboth@gmail.com>
Cc: platform-driver-x86@vger.kernel.org
In-Reply-To: <20261215170502.1546579-1-mateusseiboth@gmail.com>
References: <20261215170502.1546579-1-mateusseiboth@gmail.com>
Subject: Re: [PATCH] platform/x86: intel-hid: Enable 5-button array on
 Huawei MateBook HZ-W19
Message-Id: <179743065248.6729.2411018821537488747.b4-ty@b4>
Date: Wed, 16 Dec 2026 16:17:32 +0200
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

On Tue, 15 Dec 2026 13:05:02 -0400, Mateus Seiboth wrote:

> The volume rocker of the Huawei MateBook (2016, HZ-W19, Core m5-6Y54)
> is wired to the Intel HID 5-button array, but intel-hid does not create
> that input device by default, so pressing the rocker produces no events
> on any input device.
> 
> Loading intel-hid with enable_5_button_array=Y creates the "Intel HID 5
> button array" device and the rocker reports KEY_VOLUMEUP and
> KEY_VOLUMEDOWN, with the keyboard, the touchpad and the other hotkeys
> unaffected.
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
[1/1] platform/x86: intel-hid: Enable 5-button array on Huawei MateBook HZ-W19
      commit: fdd40df813cead043f6a0f243537c0ccd8eadc6a

--
 i.

