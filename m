Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795981496;
	b=dBhJwgfIrV3DDDyzTZHG8kbnqZfXEam6zm0Lur6D5pGiSRVWJSUPAIEO6PkzgVKkHCAw
	 mwlU4ZVAuwd4vA4ceLc1EitCOA0euaK2TDLJdLYRjp/wVKi55PPGmzT/EAmHFOOOrUVcQ
	 o4P2bph8jJn8XAoDurSLPdpGwic+Ty1wXSsaLDU65jH6N84fEFKqJwoPPLGhaSJL4ELSg
	 GKH5qV0P8Q8TqEQKRTqlsZCxeMK+19QcBo2LNs6H6TS2wti6U109qsF3jVIfyoaGfrQAx
	 nzJTWuGAkJLqsevirbm4Qhr4PEs0fqZ6giTObnpOfHRaa2nM4aM3YrAE0DRFJLG7A4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795981496;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=7vy7zpVWJ1ZV4ZEQkkA0XCfNnL9c4y7jz/s28U2q4Mc=;
	b=SgTwaLRXtyQxMdpE7vH/SOo9iLYWSULLGjYJOc2iBrLDS7l5JjoBWifjlxMXIiQrdoaC
	 0nSzpAj/EPPhRrfMKwEGuK7B0Ya77Mh0g8s58hPpqD2SVGNFH87/3MG1uoY//BVTXZy2S
	 cpUJbri2NRUDAY3SE0NszuK9UT8qMcadktQcol+QMTyEcbsz/mdeQVqxgKrb2c+fgpqtz
	 DWWDXIje1J8d7tgAG+7jFT9VwfOQneKiLD/YThXNP+MJqlgcn31V4gGyOU7J5oY5kbbAe
	 AQVifMDl1pdHqSGKhyiHoYDarSP775c+hJ4eMy7dchLkYFuR/hQb2F6HgTT1f6844fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=b5E3c3ab;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13E62606A32F;
	Sun, 29 Nov 2026 19:44:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13E62606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=b5E3c3ab
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1795981496; x=1827517496;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=sXMeCwQV823QXM2PhiBMoAurOGKeNMeJQEN+bAl0W+o=;
  b=b5E3c3ab0psZ1kpsENnZNirzv2W0h7sXL/cIFfjWtgmtk8cWtoGRQpoZ
   ev4AlkGwdgtpsGVgGNSspFry99unPGYgzhLDiOUJ/kTx6Vb9hTbL5LGV1
   tba+7n6tDJ5AeFMioroPtZ1JYCwWL+DWiZFJ9gsGgthA7CnUFAy95NIhC
   SiqgfKJhrhWmkF++o9MKn98u2WYjeJB2B9Lt1+dVKv7d6G/NgJvynWtuE
   DezCheXlaWLKolbjEI+iK3mYEQSEN0ZrdxjkSZTAu81TTkqgHggjKesgM
   KS43Bd1F5peDvp/CYnFbypldsuOcpFnFI4X2f8sXGihCQE550a3Whz0Q+
   Q==;
X-CSE-ConnectionGUID: KKLVZmmGQEqAfOt0LJNbNQ==
X-CSE-MsgGUID: Po2Uq0rYRYCGHSsGErFmAA==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4720127"
X-IronPort-AV: E=Sophos;i="6.27,241,1787036400"; 
   d="scan'208";a="4720127"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 11:44:56 -0800
X-CSE-ConnectionGUID: pJLIuNTmTTO/luh2QqV0gQ==
X-CSE-MsgGUID: RpqukCuxT+KknGguJ2mVSQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,241,1787036400"; 
   d="scan'208";a="12896566"
Received: from spandruv-desk.jf.intel.com ([10.54.55.20])
  by fmviesa005.fm.intel.com with ESMTP; 29 Nov 2026 11:44:55 -0800
From: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
To: hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com
Cc: platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	kapoorarnav43@gmail.com,
	Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
Subject: [PATCH v2 0/2] platform/x86/intel-uncore-freq: Fix error handling
Date: Sun, 29 Nov 2026 11:44:43 -0800
Message-ID: <20261129194445.2805447-1-srinivas.pandruvada@linux.intel.com>
X-Mailer: git-send-email 2.55.0
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

While reviewing the driver code with AI models, identified a few corner
cases during the device probe and removal paths where error handling and
resource cleanup were insufficient or improperly ordered.

v2:
 In patch 2/2: Use scoped guard

Didn't use Tested-by: Arnav Kapoor <kapoorarnav43@gmail.com>
as there is code change.

Srinivas Pandruvada (2):
  platform/x86/intel-uncore-freq: Don't remove entries which are not
    added
  platform/x86/intel-uncore-freq: Fix deadlock when removing attributes

 .../uncore-frequency-common.c                 | 21 ++++++++++++++-----
 .../uncore-frequency/uncore-frequency-tpmi.c  |  3 ++-
 2 files changed, 18 insertions(+), 6 deletions(-)

-- 
2.56.0

