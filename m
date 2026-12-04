Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796409850;
	b=mIaf3kfE6AOM99+tbPLhXVbeaR6L6i66YXE+KE0SOrr7dYMFMiPrPM0A1y5Jv8mZvZvc
	 URiFM9yFS8C6X3N5fjw0JbOawb0jts+q8S43IIjHKPfy40wzSLT2l4tYACjy96tdg/jzc
	 YHOStNmgjpLBsydG0qVKf0010GBl+DJ+pLrG7/g/vA76d7stD1+XGQuHOKb/wivjhYHAm
	 nGrICljD2DBO7pUel7AuV5hEdnUbPf+MynIyE0btVQF83sh91N8gNdeervpw06Mh1lRBW
	 bj9S5CxMuAb5ASCYWRBWwFOMt6X1GAKTIlChbjfYqk4kTvAt0m49oKZyhFvrc0TBnAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796409850;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=QtJPMY00y/wJW1nw7BG2qs9BrAp76TasfarZ5xKDdS8=;
	b=geOaZdtZCpzF1eCl4eR+fqQFw4GL+eT1kyHS6pCHSBuvlx4e+L2EBSdt8bBIlk8n4c3u
	 MObEmFliEpgxm5BR2gRHQESZE1DN3JTCWdqiNnKexyvpsvsBwzSKq/ZH/hsKDNRsZldZe
	 YN7vc7VdJf9yNWJM2JaaOGkErh+SeEROMPyN82AMVwZK3JHiV4IJ7zBgacKqKn6ET8/TT
	 ekzO+5OFUCHYdzJl6xydOD+o/5CNfb55aCPEdboj4912Y8TVW6n2h6hHDHfq/0cj7uP8X
	 0/Ap5XDtBW++qQZut4ur9LEhLpSfu34ed4xibXF/3H1NFCKBEa6b6la9P4sghuIJX1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dDkJX10G;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2382606A322
	for <platform-driver-x86@vger.kernel.org>; Fri,  4 Dec 2026 18:44:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2382606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dDkJX10G
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796409850; x=1827945850;
  h=from:to:cc:in-reply-to:references:subject:message-id:
   date:mime-version:content-transfer-encoding;
  bh=CXtp4XzKp7/gLt9fbr/YQlE/kdg27Qp7ufrcKgeYTLY=;
  b=dDkJX10GOMIAdtxY9PJMf+rXc2C4tVIGMsfwxN5GuFGst47fHgol7Hck
   eZy2P7abRsxlJmCUAG9QSdHHLxOn/ldZKZlvCrv2FLUH4Z5Q+v4Q8eff/
   uxXXiP5hC+ngOBgA5VWr4x1e94Mzk+UNF/quKXD4ouL0yt7FAQTAeNjAk
   r3GZ3Sxef6GkM8TRybfGJdB1xk/tc0InSP6SMUlIxgS0eXvN95P82rJX9
   7LOUhv2jj0oa9LccHR7baDaz90fRjv+ZGUwtu6PCdIT5mqGcrIIW6IUgs
   i0llHIWymMe7Pw1+zK3ielspXnVfZzhyk3IbuLRZ76JsyTYH9T+dbiiHo
   w==;
X-CSE-ConnectionGUID: kkZ+ihP0QPGGwt6QRBtraQ==
X-CSE-MsgGUID: IHP18WKxRkeSVcpfSZ4KLA==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="19857"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="19857"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 10:44:10 -0800
X-CSE-ConnectionGUID: tSd4x0Z2Tsi7GyvCaAvj/A==
X-CSE-MsgGUID: Huyu49eLSNqIQjMy/FnG6w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14011221"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.47])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 10:44:07 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: Mattia Dongili <malattia@linux.it>, Hans de Goede <hansg@kernel.org>, 
 Matthew Garrett <mjg@redhat.com>, Thorsten Blum <blum@kernel.org>
Cc: platform-driver-x86@vger.kernel.org
In-Reply-To: <20261120134525.823067-2-blum@kernel.org>
References: <20261120134525.823067-2-blum@kernel.org>
Subject: Re: [PATCH] platform/x86: sony-laptop: Preserve defaults for empty
 brightness tables
Message-Id: <179640984164.24655.17226986998535279096.b4-ty@b4>
Date: Fri, 04 Dec 2026 20:44:01 +0200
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

On Fri, 20 Nov 2026 14:45:26 +0100, Thorsten Blum wrote:

> If the brightness table returned by the SN06 ACPI method is empty or its
> first entry is zero, sony_nc_backlight_ng_read_limits() overwrites
> ->offset and ->maxlvl with min = 255 and max = 0, respectively, which
> results in an invalid max_brightness of -255.
> 
> Return before updating ->offset and ->maxlvl if min > max to preserve
> the default values (0 and 255) and to avoid a negative max_brightness.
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
[1/1] platform/x86: sony-laptop: Preserve defaults for empty brightness tables
      commit: fc8e66e380929daab104a722c6d5c89c8b1d3623

--
 i.

