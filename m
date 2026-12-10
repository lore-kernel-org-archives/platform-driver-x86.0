Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796905360;
	b=NY7yKncQaq4iHP8T2OcOAyjkIKpPLr2cXo3XfovlVUdIdvVBnYhCb9QXh0MM3KmS5cV7
	 8PS8L3A8Uds+f6+tjAxOsjvMw6XvVUJPTtdXaPeGyG1VKQ6taL4HRh7ZZ8nFInYlDZJQm
	 bsj3Rok+1z4ISyC3LVtbAIqUyiPGHqcOZWtvhILf701DSrKFA1Iw5wpR7Jviwwoa+PilW
	 Cv04fO1lLe/zjDNvbBdLrx+BNcvpXkmkFcErbYzXPX2Y9MJyxEYWb0J0Ejg4ZIAFsa0Ck
	 C80DnwHybBQ83Q+PFB9xo75fRZWP3tXXsPWBdtIiEwn5v6DGCbzDmIxuWRq3vxBpIpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905360;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=rpTbGOm8Y6pejkviumJQDAhii0eJHUIufnx5Kg/Nxog=;
	b=o0B5t7Nm5M3pvLftcxCfP+RYJfqZQhXbWgPfDToP6OkbuMoLezq68HNlGrUQ+1PXNZIP
	 YCA8fyz/sXmwz0Kj5rQc3dh1ZApiIlNknBeJnUxgd7ddt08Q+zqlpQWyiZlYkJEiCp/8P
	 h/XDeeUN0l8djK3XeJd/59AbJZqLLmcO6mifEaUufKaWwVUg4RyzGkQ+Gp+Zm5WVuhbRK
	 cJGapDtjBUwFJRXWB2LCNjMxznnNaEU2iixt9G1GNdFqLtSXt6PLlMAeG2CCWa56/inUv
	 6mrKIiD29ua6fPhboXb+nImGe1K7dfBei4GZTtAUHYm9K9jg32iXoTTXkzU8lCltVjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nCte7KCA;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9006B606A31A;
	Thu, 10 Dec 2026 12:22:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9006B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nCte7KCA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796905360; x=1828441360;
  h=from:to:cc:in-reply-to:references:subject:message-id:
   date:mime-version:content-transfer-encoding;
  bh=rpTbGOm8Y6pejkviumJQDAhii0eJHUIufnx5Kg/Nxog=;
  b=nCte7KCAWXiovi63MUzWyDNpu+B1yP9vz5/2ybvq84ep9f8BlPnGw4Ow
   2fWtd7ciohIk8MmDnSZ//mKdMhcyt29j3/+B9gA5a1hJnBCH1fkkh3IWB
   ik+POWew22Q5/x628yhZEpunWC1DN7xMyutxHTIYr3F9yi0DZkxSmQ3i6
   ONfFer3RLKCsOEPch0amhf1+c+hFHUqVsArq/u7HgMepdcYyw96XbisL1
   HAPzR+cSrGzk1snLyRWWqX+VwYTXZol+McwUfhzRhbYN6thDChziqgDx7
   UoNPZk+2DQQKnA/u4BnI+81E1KimkbQAOzek/Qx4xWIPCj6lNui2Z6Spn
   g==;
X-CSE-ConnectionGUID: PJ87Ha97TnyO+P7jb7ejYg==
X-CSE-MsgGUID: 5uOD44qWRoaVys5PVW9fdg==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5809905"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5809905"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 04:22:39 -0800
X-CSE-ConnectionGUID: HjVHPj62T2qpNaz3SYlI3w==
X-CSE-MsgGUID: q8JUCFZLSR+yDQqry5zopA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15766513"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.17])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 04:22:36 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: Mark Pearson <mpearson-lenovo@squebb.ca>, 
 "Derek J. Clark" <derekjohn.clark@gmail.com>, 
 Hans de Goede <hansg@kernel.org>, Armin Wolf <W_Armin@gmx.de>, 
 Rong Zhang <i@rong.moe>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261125-lwmi-no-singleton-v2-0-37611a7b2fc4@rong.moe>
References: <20261125-lwmi-no-singleton-v2-0-37611a7b2fc4@rong.moe>
Subject: Re: [PATCH v2 0/5] platform/x86: lenovo-wmi-other: Refine
 firmware_attributes interface
Message-Id: <179690535031.7055.5115492694240314334.b4-ty@b4>
Date: Thu, 10 Dec 2026 14:22:30 +0200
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

On Wed, 25 Nov 2026 02:02:38 +0800, Rong Zhang wrote:

> The driver declares `.no_singleton = true' but stores device-specific
> data to statically allocated tunable_attr_01 variables. This violates
> the requirements of a no_singleton driver (even though no device in wild
> ever has more than one such WMI device).
> 
> The series moves tunable_attr_01.device to the firmware_attributes
> device's drvdata and introduces a tunable_attr_01_ctx array to struct
> to store c[dv]_mode_id. In this manner, all statically allocated
> variables relevant to our firmware_attributes interface are constified.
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
[1/5] platform/x86: lenovo-wmi-other: Retrieve private data from firmware_attributes device
      commit: 48dab4642133daf998fa9ec6db5c5c71c9a1a966
[2/5] platform/x86: lenovo-wmi-other: Eliminate attribute-specific callbacks
      commit: e0548aaf5380a8834697a39f7013f43b1d522e9f
[3/5] platform/x86: lenovo-wmi-other: Factor out tunable_attr_01 definition into a macro
      commit: c0f520bfa79ede5536fefad9e5bad009071a4fe6
[4/5] platform/x86: lenovo-wmi-other: Constify tunable_attr_01 variables
      commit: aca67a5d5bf3b86aad02c5c3bb35fd9bd5ceaea4
[5/5] platform/x86: lenovo-wmi-other: Hide unsupported attributes using is_visible() callback
      commit: 744ec3e964de055391236bfc3421d4da68ed833c

--
 i.

