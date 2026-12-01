Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796136568;
	b=I4C9uiPnu4ZzFswO7AztqMeBaEkvWUVJDw/5QwhUyJjgCqhi0A3whEUligLQPFrnVe6n
	 ySD1KgJ+0WzTqjBCdUEJauXA1pYYtVXUPQKkODO3x/lJan4bhAt/RVZ1Q5dSC91VjWSch
	 1wo5Sj+jzCeKv711nQkGtU3iCGwgzu+Z5Lk+0VBSPLm/rOR1tVLYcIp1dumYOjrD2t8IG
	 f0IRQUi2QKylFyyoV3vOqEUx0uZ3mSyzl8KxaE/S+5c7T5btEkBPP8kfPOkPNyvStsaXI
	 3pIYbJUff9kvDwlUkApEAgGn3BJezAvLZsIBJ78i0ikId5Kh1CIncYkUncqo9ns3krw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796136568;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=Mish7qs1HLZfogIxNFzUoMW/cY0l2iHw76aHIBQbGAo=;
	b=kSvxHFTTRbv39FuIZHSSa2LO6mFetJkR5EU3IjL4opnyTmSoXrsMHZQe2JzYxdpnSOqm
	 YJiuc11IIkKD/DombO3gcsrVoxHT6KHUm8Oba003w6gZL5Hc7RcmMaIb44TIeiKBX67s2
	 nKK3xaxTlyFaqim7/P3RI576j5LgdNvDWvS0fzvklmGBpl82vIMCGCLtjjTBkseuHfah5
	 ULVMQ7144aCBBGMTSy0vu4jN1oRG1kGDOmzaHr3NWnynZBdN7VN5lqYfG5LW3EA7VUsdY
	 Pi9au0kmp5t14YxwJ9mJ7yqk4etCIMs+BRRf9ZI7/2qxis+H/DGJhFMIoZAZsO3XToQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TZL0TTVn;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FFC7606A31A;
	Tue,  1 Dec 2026 14:49:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FFC7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TZL0TTVn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796136569; x=1827672569;
  h=from:to:cc:in-reply-to:references:subject:message-id:
   date:mime-version:content-transfer-encoding;
  bh=Mish7qs1HLZfogIxNFzUoMW/cY0l2iHw76aHIBQbGAo=;
  b=TZL0TTVnt5cnxH/rsr2IMg+8VGw5XIHv2gMAsCgB3ophqxRBOhWt+jnU
   V9YNDdT575t9R2JsIdH8D8AbQUtN/4P7sLdx5pIijdlN+q8EPoNTym5PQ
   H7zo/JnixLs47w3DGeaJnt5pU58sxaHB5GCb7zt0QK4xlV8ngG3CZQ3pg
   GqgTdCvkUzxojr6sQ9w1tRAo9oS+NLHkoZRWXF5H+/AT4aymr04QxSLub
   IhkaUZxo3WonvjIEmEdrcVeGWl3tr1tnsgF/k9L6G7yykVcpnUEaiR104
   CurDualDFKcBg5aYK+JvgMYUsR8DiKW60RxlQt8u3uZh2L06rAbIE2sAA
   A==;
X-CSE-ConnectionGUID: a27BgUzkR/WJTDHnpe2F4Q==
X-CSE-MsgGUID: TCSvgPvUQX+E9Klm19eWyQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5022413"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="5022413"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 06:49:28 -0800
X-CSE-ConnectionGUID: AOmRFR/CQoqJTMZgNjZu9A==
X-CSE-MsgGUID: yg8WkJfsTiSietCaQ/E56A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4710119"
Received: from pgcooper-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.21])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 06:49:25 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: Shyam-sundar.S-k@amd.com, Pengpeng Hou <hppiscas@163.com>
Cc: hansg@kernel.org, platform-driver-x86@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261130122800.70908-1-hppiscas@163.com>
References: <20261130122800.70908-1-hppiscas@163.com>
Subject: Re: [PATCH] platform/x86/amd/pmf: constrain ACPI button linkage
Message-Id: <179613656010.15932.14504218928527666563.b4-ty@b4>
Date: Tue, 01 Dec 2026 16:49:20 +0200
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

On Mon, 30 Nov 2026 20:28:00 +0800, Pengpeng Hou wrote:

> The PMF input collection calls acpi_lid_open(). With AMD_PMF=y and
> ACPI_BUTTON=m, button.h exposes the external declaration, but the
> button implementation is not linked into vmlinux.
> 
> Constrain the optional dependency to exclude that combination. Keep
> ACPI_BUTTON=n supported through the existing stub rather than
> forcing the button driver on.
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
[1/1] platform/x86/amd/pmf: constrain ACPI button linkage
      commit: 2f1f145f1d1197ce52c56f190a81d090771f5fd0

--
 i.

