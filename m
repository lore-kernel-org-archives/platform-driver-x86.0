Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797638977;
	b=TXdhdkvaA5wkN8zSkFmnSs+kA3jBtYBrNju8vI6WEq0BWN859wNqJrseJ/Gj3hBiq4U4
	 IRMrA3tJgHxt7tVUD6TFB4I99YEIHsTBTvr4dqa8ZyslIur2YDB4lNMpN32SGhjpds0gx
	 Z7cnUtPO+RljJQdq35eFp/9Cg/kqQgs1LbEZcPxUN+LvIBou7S99aaZU4ajbPJ20czcdc
	 PEUI8lI3vZdV8Cquf/fetreAUeelTW47iR2UXTFktsbKjWT/SdOe7qjJsnGNiuecWpO/J
	 iX29Johr+pWoNViVH7DY3MqZ7fAtMKX+S7qWdICjHdMWjHD2hU7PAS2ZIu4yv1ZLeMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797638977;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=MQf+mdJoxSBxdSTMJFcGFlPkXuRkfnkEd3Pe90KC34w=;
	b=ZksddZGVQV4j13Rvfmt+UYXgRClaTxNsZP+dflOslCqkuXnLnn6YWs/j+yKFCGo80ozY
	 Ix4YgzO/PXVLyGDtLUTv+ay3IeYgNtQZJqzp0bWDNTceg9neT1w8JNhUIAiZFSaw85269
	 oTxC6k+JpUTiGSwcgugbU5PY99mIQALqCZXFFha4dXlpAH5xuY2bfLxTHbPwmhuSkgeoc
	 XMbUsqbnkj6b3L/uKZO+vU1Sn9jWk5dCQfdvcNLhWlihiwH4AXJQkKvlVRqjWThT/xucz
	 mHuKt+pC3GNpBdbDoLFpA1uUbj3llyPprvc+aUbMUjJI7LjdDGJsddC8tUi5n2oyaLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KUzgzaB8;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D320A606A32F;
	Sat, 19 Dec 2026 00:09:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D320A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KUzgzaB8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797638978; x=1829174978;
  h=from:to:cc:in-reply-to:references:subject:message-id:
   date:mime-version:content-transfer-encoding;
  bh=MQf+mdJoxSBxdSTMJFcGFlPkXuRkfnkEd3Pe90KC34w=;
  b=KUzgzaB8gafJ2Kj3cfl0uZPqeN83DeMK227pHodRiL/4pXoGNXDIjkYQ
   MXw4MawEE+r5XIWXLfA1mn/ruH38ImqcsMNFpyE5O4LksGs53o2wE/3/S
   w9rB20RsmDCVxNjA8wdGWaHppzQEi5ZNLPgRNiQ2/vPoHafZv2vE26Uvp
   EDjL3BkTLtEuMQBuKKuPt6MpGNdax8KdkUGpUwEXg/oy09uHeDdpORry7
   69B/huy8xGqLJWmPv2TCDctL0jc6amAsBAcUR7TWUpoJFhMymUvp5l2Es
   xuCN1pXtPlhVdxIY4rn7Khg0kHd4m5zQCxn0sMdf96aolWlTsV8PMX0Qg
   w==;
X-CSE-ConnectionGUID: SudqqVVASny1ZcFaULdwdA==
X-CSE-MsgGUID: oUb+ItI4SD2/t2rrNIFfew==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6731179"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6731179"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 16:09:37 -0800
X-CSE-ConnectionGUID: Yu3qlrZcTm29QvSTwlAInQ==
X-CSE-MsgGUID: tgsYWkEbTz6LN0v1rpAVNQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="18437676"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.243])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 16:09:34 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: hansg@kernel.org, Arav Verma <svav2021@gmail.com>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261125161016.781273-1-svav2021@gmail.com>
References: <20261125161016.781273-1-svav2021@gmail.com>
Subject: Re: [PATCH 1/2] MAINTAINERS: Add list and ABI file to Intel WMI
 SBL entry
Message-Id: <179763896932.7007.12087336305538381419.b4-ty@b4>
Date: Sat, 19 Dec 2026 02:09:29 +0200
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

On Wed, 25 Nov 2026 10:10:15 -0600, Arav Verma wrote:

> The entry for the Intel WMI SBL firmware update driver has no mailing
> list, so get_maintainer.pl does not route patches to
> platform-driver-x86. It also does not cover the sysfs ABI documentation
> for the driver.

Thank you for your contribution, it has been applied to my local
review-ilpo-next branch. Note it will show up in the public
platform-drivers-x86/review-ilpo-next branch only once I've pushed my
local branch there, which might take a while.

FYI [if applicable to your patch], as per Linus' policy change, also
fixes are mostly routed through for-next unless the fix is for a
commit introduced in the most recent cycle or is clearly a regression
fix.

The list of commits applied:
[1/2] MAINTAINERS: Add list and ABI file to Intel WMI SBL entry
      commit: 38578ec9b3d00c802b5a89c79795b616772a67cd
[2/2] MAINTAINERS: Add myself as maintainer of Intel WMI SBL driver
      (no commit info)

--
 i.

