Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796409890;
	b=KJnwEH4oD95hGr6o/J0trtDI56eIQ5AG2UrCdlOE/NARowAzz4wVSpfSEevh6zJHqLLD
	 VYTOAmFSyV4hk8/PjWfbGHpIOx8Ilyswn8/ZYjVX4D5Wj+xqYsK3K+DHUJtg2XFXb2k32
	 RIG22TvxPQZop6n3yOWWeR9BpvD/25FxAwxx5d4SSYd4FPvVZeHZv0THmDOT94SVDLxCJ
	 J/IYuq9hR2BYUGb3qHT1/b0aGxayGdARV5qXbZvP7HyUCZ3WRF78qbY7apz+1PVqge2OJ
	 lpHrePHcKBupmWTt4kPBa2Gkxa7s3+hNqxXQUREa4tVw8atZv7SbOJiTWddKyjfnhxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796409890;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=S5MORdLxhKuVstt5J5kj6u/1WR1w1dCdMrWWtDPaOsY=;
	b=mC73Ek+t4mtKa+nebz8lvuu9HCTKOZO4uM9gaB+01/sSuGEt7Bz433ugKreKqGJS/lmm
	 12oWLMFNYK0z6CkwHTNQkbw5uHpOXynzpShwznP4Fsx69lpfcVHxk4bijJlKeHh4wf8cA
	 SCUu1QfAGf4C5bizuappJEwmO6FEs3Ir7oY7AD9VqzJWqRJMuj/UClIL0QjhO9IddG9kd
	 lHmgwWuWZyDJoeCEPrVT8RNZNcJNA36cYz96EXVW4SIb5XYIZOOs+X06hg5uPGtQpQVQI
	 aALc9zobBoVW5PSlmEDbGe1965i2XHJzgJtpVsZ4Pp9aVNBE2CAKKM/9vIxL4FtoFQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=I49sQxsh;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE992606A32C;
	Fri,  4 Dec 2026 18:44:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE992606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=I49sQxsh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796409890; x=1827945890;
  h=from:to:cc:in-reply-to:references:subject:message-id:
   date:mime-version:content-transfer-encoding;
  bh=S5MORdLxhKuVstt5J5kj6u/1WR1w1dCdMrWWtDPaOsY=;
  b=I49sQxsh5sgqhfyd7NsQSOeC8AxyNLFHlbkbDvK3U3GKMWQ5PX353Zcx
   rnYxO++WlQidcSAjklXn8npYdMrejp+jyMqY0LQdEOph+ffZ7RVilt6gY
   kONWPwDIm/eQRHY+G7KGhWb2lGO3BbUsWLnZbxSHHl83CNJ/I1wnVsZIA
   +wofAxKOMWqoGh9c5AR7hIxLqTUu5cT/FWbHgtOvMxw5X3yf7LGv54ZDy
   QsIh7ylV7oqKF7DluQlm/rZM+vBqhyVjeOfcOSBbobAkfGAOnI+sg91al
   /+MYqqXyeTiGypC/4HZg6Lw1o9+r/NQTz58LMAwXEfnHHekA2ecSEsI1W
   w==;
X-CSE-ConnectionGUID: EpxdZ3OQRgey6viZxDVt5A==
X-CSE-MsgGUID: idSmVX6MT4iDTIX+VpIe1A==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5313289"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5313289"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 10:44:50 -0800
X-CSE-ConnectionGUID: FkpTS/O9RpO6wxL7fpNgug==
X-CSE-MsgGUID: 5b5Np9oHSN+TZ0V1hnbGTg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14199956"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.47])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 10:44:47 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: Shyam Sundar S K <Shyam-sundar.S-k@amd.com>, 
 Hans de Goede <hansg@kernel.org>, 
 Konstantin Pospelov <kupospelov@gmail.com>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261108204852.11194-1-kupospelov@gmail.com>
References: <20261108204852.11194-1-kupospelov@gmail.com>
Subject: Re: [PATCH] platform/x86/amd/pmc: Delay suspend for HP EliteBook
 845 G10
Message-Id: <179640988239.24655.499143666564632098.b4-ty@b4>
Date: Fri, 04 Dec 2026 20:44:42 +0200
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

On Sun, 08 Nov 2026 21:48:52 +0100, Konstantin Pospelov wrote:

> On the HP EliteBook 845 G10 (Ryzen 7 7840U), the CPU stays stuck at 544
> MHz after resume from s2idle. Delaying suspend avoids this.
> 
> Tested with and without the patch over 6 cycles:
> 1. Suspend.
> 2. Connect the charger.
> 3. Resume.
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
[1/1] platform/x86/amd/pmc: Delay suspend for HP EliteBook 845 G10
      commit: bc32c3f6eac508cab5eb4d153c80a6964f84a59a

--
 i.

