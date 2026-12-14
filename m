Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797246631;
	b=25c3Ykfo+xpQ8sLTpxDpNSVBazYa7r23PaDGOlk5ruhxUS+444dH/eW7whjNklcbqQ5s
	 ZJgwXhSDKojaX389CNwP/TDUfy4euxhVWoAm/FV2OfcuBsHzR3T3yK1i/fRyWtLxkZsgq
	 EniO7oVybVkepC+fGiXNUVsjjT0p65gi8F2pntzXDE8kdw0OMMgJMfl4egGV3vQhRKtfJ
	 mSLj1U3bU8TJ6qaMGsDpGVCsUMmzjdsoo/5pc9uvemNLeRqOIPQFcPMLAPLrWXJza53xH
	 NLfzU2T4QwHBTh8KGBB1ZLtTL/SpdnThJERknNnMZmfWt15cTi6Sdd7FYiIgh6NjhWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246631;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=vGOpYTEw/jMd/HWS3BUJy4MJNgygvW+K9bUWtuLcU4E=;
	b=si1blJ7m8mslJkWyPYwoP5hAkjlfEaziv2V0PtcKykOey6wcd53nNhRu4jCkZlekCacP
	 FSu3TiYHRr6SLGwxamGGEBqgYVOSSAED+lyZqrCwYdmyBIVvXIBcawP2cTujvUOigL2L3
	 JdvrNtvV40CIs/zriWdwBoWoAji9uMFEQppNzvOVCPZQ9K7ZR0bD2s8g5zjmraXv0sjpr
	 PPIBaDZClZk7VJ8WVXoMkQKPQ+r+pQxPwmYXP+519lfH2OcouAlt9I1dMwsmOvh9BSQjS
	 rPJGa6sYvHrvKbGEKE2fDS9dTdjE06VeLK1I/h4ya99qsvRpQGrCOf5UYyTPeKGtiiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RVs31mpy;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7649606A6B2
	for <platform-driver-x86@vger.kernel.org>; Mon, 14 Dec 2026 11:10:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7649606A6B2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RVs31mpy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797246630; x=1828782630;
  h=from:to:cc:in-reply-to:references:subject:message-id:
   date:mime-version:content-transfer-encoding;
  bh=vGOpYTEw/jMd/HWS3BUJy4MJNgygvW+K9bUWtuLcU4E=;
  b=RVs31mpy2GS9hs2o7pYT4jYDbnw8eB083FBm+oqoOYI/AWJQ5Nj9pRze
   /mpseE+Rj7oS4ZjoNGG8VYG6mgcjk/9+I6caaJfmv5Lr6bI7XQsZBOHVG
   vqyUP0WxvXJeN85THbXXfXF78E+VSY8vtgKHN/tL2CiIfuIOnLxK+n7MN
   UI/dtPmdGqQhXdv/FoThkjbyACOw+3kGzTDujJm+2VmmcNJlhdXQv2U8g
   1/ij6ZMqU03MugalXtQPGuQ2eG8ZCP2Wm63A1xoMMzVZDh24smlUSrpxG
   V3mi0l1nsWIxfOsjMmU0NPXmQY7xhLpfPEuY+JQ4kr4mnYyD6hz5VO/uy
   g==;
X-CSE-ConnectionGUID: CmFkYtLnQMugJakTI5EvxQ==
X-CSE-MsgGUID: V07swa9aRtuljV5sonhGHQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6163664"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6163664"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 03:10:30 -0800
X-CSE-ConnectionGUID: lfPq93UYR/un0fZAgcppig==
X-CSE-MsgGUID: meaNTMzxSp28Ego6/idTPw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="16495849"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.177])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 03:10:27 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: hansg@kernel.org, Hans de Goede <hansg@kernel.org>, 
 Vadim Pasternak <vadimp@nvidia.com>
Cc: fradensky@nvidia.com, platform-driver-x86@vger.kernel.org
In-Reply-To: <20261213131234.2422244-1-vadimp@nvidia.com>
References: <20261213131234.2422244-1-vadimp@nvidia.com>
Subject: Re: [PATCH 0/2] platform/mellanox: Prepare for new Nvidia BMC
 drivers
Message-Id: <179724662198.9747.8277343640794423052.b4-ty@b4>
Date: Mon, 14 Dec 2026 13:10:21 +0200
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

On Sun, 13 Dec 2026 15:12:32 +0200, Vadim Pasternak wrote:

> Patch #1 prepares infrastructure for new Nvidia BMC platform
> drivers.
> Patch #2 fixes the lock issue.
> 
> Comments received from Sashiko, reviewed and decided not to be handled:
> 
> - [Low, pre-existing] mlxreg_io_attr_init() passes the platform-data
>   label to devm_kasprintf() as the format string. No in-tree label
>   contains '%'.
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
[1/2] platform/mellanox: mlxreg-io: Size attribute tables from platform data
      commit: ed6326e35ca4ed5365bbdd3a981f71ccee67d39e
[2/2] platform/mellanox: mlxreg-io: Initialize the I/O lock before registration
      commit: caaffaec7b861e262ab7b6b3b4867e1574fb2833

--
 i.

