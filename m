Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796136615;
	b=h44zE7QbKKSxcz1629wgJ6SXu1U4o0lgqh41S4LAa0LhQeyEl7CWqOWNWlOn0hqMtslJ
	 OMXMSVxXSDar5AX0HRz2ZgCyRClxq9g5ThWg1KRyXgmZpXalcmoibX6g0ZjDOh2kRDNKQ
	 g8T7YoMTqsNdth/vyUVgXn+9IslswTy/TMebe2pqBQagodIfmWcdd6fBlyKfQ3WN5jd5V
	 DyNSaUavZyouYJ3e9uJpClMzNI1aEyZFavU+PKrc6S25poFcWF7F5oaYCa/x1HLiH5mkp
	 sYXM2rfXHqrlEv2dYAB0URyASJTDP0f1n5LJzKGdV+O6Qz82urPeeYrH7+0w1br6tYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796136615;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=6LhXIBSNNU0yBgrLZYcHFqA0sEiUEKDuyapvZ6p9Wc8=;
	b=n6G89h+2CCkPJIoRbsSYfi4UvtEc6LrndwKqgdPLVXipdhuzXLwvTZHuuekRkBLse4oL
	 yvS2UzdSs29jouFALvo11UxK/2XUyJmkMp6sff+hUa8CYuQsIVh2o1XhhQ6vyEf5NJnIa
	 YBueJh3RAWII1sEHhco/ZTxb58q5H7Ji9WjND/0wNUe0fHnCs3DZEXDMrKbfvL2xDqIBe
	 AoXWI/DD76HCRNZNZJ5UgnxIJq5Okz1OrhmXqeZJP2yLh0/hDAbA8/MUiIgON3F2dEEMV
	 EUhLR3XmR4DQoo5VDbAACR7pXjGjaiOksngms0W40qbgnsQCto1ypG8PL1rfjVAgSbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=C2Wzl5BK;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0E06606A320;
	Tue,  1 Dec 2026 14:50:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0E06606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=C2Wzl5BK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796136615; x=1827672615;
  h=from:to:cc:in-reply-to:references:subject:message-id:
   date:mime-version:content-transfer-encoding;
  bh=6LhXIBSNNU0yBgrLZYcHFqA0sEiUEKDuyapvZ6p9Wc8=;
  b=C2Wzl5BK6JpE8NeGNR0kYfBARRhosCj7ibFlwLJKKAkwCvpYY4KOdJam
   tb95L/KalREPb5dI64MwY4B22DB6i9CGebXP8uwBEdBadqTWGVAEAg4ft
   H8ATWz0JSsJdHbeyKSGS/0/RSqMDN9x85a2AJKrwcOGSLTkg3pEhGuFw8
   nj7cc1wHV0HH3uFOZ7a/KlM8sabX/WdI1aKpKsJsSXa4jD1cJMxGVAd/N
   726EgbibvVxcskwA+7FAxIjGUpJWzdAm9f+VLAZ6UOZNei+AxYm7Edy6C
   tx9k6mqZZFOvwl4wrejYicXqY4RLsv9gb1pJ6XvW/sAHhtGsiScKEw9tb
   w==;
X-CSE-ConnectionGUID: 1+zDO0veTBSFQiaXDm3OyQ==
X-CSE-MsgGUID: tOrPWjDUT7mYD0X9rkmCnQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4922499"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4922499"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 06:50:15 -0800
X-CSE-ConnectionGUID: u1kpSWXeTSSgNIlpawSOrg==
X-CSE-MsgGUID: ua68JeZRT5StpyeebkGPmg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="13201681"
Received: from pgcooper-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.21])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 06:50:11 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: Matthew Garrett <mjg59@srcf.ucam.org>, 
 =?utf-8?q?Pali_Roh=C3=A1r?= <pali@kernel.org>, 
 Hans de Goede <hansg@kernel.org>, Darren Hart <dvhart@linux.intel.com>, 
 Gabriele Mazzotta <gabriele.mzt@gmail.com>, Rosen Penev <rosenp@gmail.com>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <cover.1795747885.git.rosenp@gmail.com>
References: <cover.1795747885.git.rosenp@gmail.com>
Subject: Re: [PATCH v4 0/3] platform/x86: dell-laptop: Fix keyboard
 backlight and charge threshold handling
Message-Id: <179613660537.15932.2378308775762490720.b4-ty@b4>
Date: Tue, 01 Dec 2026 16:50:05 +0200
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

On Thu, 26 Nov 2026 18:53:35 -0800, Rosen Penev wrote:

> Three fixes for dell-laptop: keyboard backlight timeouts that overflow
> during unit conversion were silently accepted, an unread keyboard state
> was used at init when the SMBIOS call failed, and the charge end
> threshold was parsed with kstrtouint() into an int.
> 
> These patches were developed with the help of an AI coding assistant
> (Claude Opus 5.5): it reviewed the drivers, found the issues and drafted
> the fixes and changelogs. I reviewed every change and I am responsible
> for them.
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
[1/3] platform/x86: dell-laptop: Fix keyboard backlight timeout overflow
      commit: 61d5a22f76c28a2fd26df9dee2ec726ed79e9946
[2/3] platform/x86: dell-laptop: Don't use an unread keyboard state at init
      commit: aa730072d1bedd6766136a9b1f2600e2d0441ca5
[3/3] platform/x86: dell-laptop: Make the charge end threshold unsigned
      commit: 268f771ee350a4e758b2eaaa558e51282b7c07ee

--
 i.

