Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796333293;
	b=eRK4xi6uS09RVT16WhDzwbB3vnSXtmi+z2Ye3A9gfgkUrm1HBNERxyBP9ewbaQ3wIKjM
	 TE+lBmswRyRXW6biVrhJcx9PkdnFJSdNrWltwZTxWxuAhhVBj3XlejlOnMscX/Ag2ZwIJ
	 OCx7s/P9soHToQXXTHI7j+t8bcABzZCHxOivCZD11xyFj/+Trie8dmagWccYVLGeMw1Ik
	 vdlDvMDSbUHE7Qp+zEUCwvHG23x3RkAnQEJznG0TiOg20sYL5yVgtnyUJ4G/gGOwCaYEm
	 twknln4Wqy1eE96uFdUoEf7M3FtsJay+WAOCy6WM11/s0Hwb2OCnveYh1DyvQ7kpOTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796333293;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=jaXKoOgBR3TUYi5lUSTcoT3TynZtJ3hNwl8R265fse8=;
	b=4l7BJHim718ipGdPzcyVtoIRG6NEA6L7cbpp+PThO1wMc0V6aBR1/POZVMvBAe83bwfP
	 tfms8qa3V/LJ9G1+MewBwZYmX7gzuO1IZX27Uq0oM+k+I3uMEy0AyxQUVjAKCArYq2Hmn
	 ky3qd25L4ssTcApGK1H/ZUoFDX9MohWmLfBAcRCKGEZT+7RSdYuHrCVzlD2h+/2D4tb5j
	 B4OJTCFhyT629SB4A2KlDwTJxOQGKPFTP7h92/2XphX1ux+kBU+YZ5QWf/omY1YRljeOa
	 Nao/x819Sww0X5sBj2+ZVvuKfBgmPj1kJYwlz2uR9vHPht9Xnab+htkVmNBwqpHph9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="R0hMX5/p";
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AA4D606A322;
	Thu,  3 Dec 2026 21:28:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AA4D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=R0hMX5/p
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796333293; x=1827869293;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=jaXKoOgBR3TUYi5lUSTcoT3TynZtJ3hNwl8R265fse8=;
  b=R0hMX5/pJXHGkGvl2jk0pd8Z25NQYnEFFag9rocypcojkp/50i0lyXZ3
   78jKsilVV+knB9HAEgyiOar6fpbZ+E4dIUDtjtCq3LGMGp/QIy06apmWI
   6W/4mEWzPUWXNKhZHq8VTSYj2XfQjy6tUlD1kwOPW6UvIwiueAkI7rbl8
   759JkeRHIiBfdtQarSGR71pBIPiIt4NlXYoUK86ooAK+/N6yeoijh6+6I
   TQhAqUIR1zQwJOPmApNWtKfpHU2XiBwhBbMoFOcQSJqcv+XzIUWsG+jmq
   GK9yR/2RmPtQrEbz+X9ikT0tujjfdiJbnNxkYFU0htuykKnLX41F7ijhK
   Q==;
X-CSE-ConnectionGUID: BYvwLP47SDCAMUqHXFvK5A==
X-CSE-MsgGUID: hmwN1qWuQB6VfJtZ6uZx1Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5225244"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5225244"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 13:28:13 -0800
X-CSE-ConnectionGUID: 8sz37700QxysspGwzMDXcw==
X-CSE-MsgGUID: 0ukuphh2Sy+CGqjzLlr2Qg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14119809"
Received: from skuppusw-desk2.jf.intel.com ([10.165.154.101])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 13:28:13 -0800
From: Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>
To: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Hans de Goede <hansg@kernel.org>
Cc: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v1] platform/x86/intel: power-domains: Add Coral Rapids support
Date: Thu,  3 Dec 2026 13:28:11 -0800
Message-ID: <20261203212811.1038352-1-sathyanarayanan.kuppuswamy@linux.intel.com>
X-Mailer: git-send-email 2.43.0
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

Add Coral Rapids (INTEL_CORALRAPIDS_X) to tpmi_cpu_ids[] to support
domain ID mappings.

Reviewed-by: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
Signed-off-by: Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>
---
 drivers/platform/x86/intel/tpmi_power_domains.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/platform/x86/intel/tpmi_power_domains.c b/drivers/platform/x86/intel/tpmi_power_domains.c
index ebe052c3bbe4..4409007b3beb 100644
--- a/drivers/platform/x86/intel/tpmi_power_domains.c
+++ b/drivers/platform/x86/intel/tpmi_power_domains.c
@@ -86,6 +86,7 @@ static const struct x86_cpu_id tpmi_cpu_ids[] = {
 	X86_MATCH_VFM(INTEL_ATOM_DARKMONT_X,	NULL),
 	X86_MATCH_VFM(INTEL_GRANITERAPIDS_D,	NULL),
 	X86_MATCH_VFM(INTEL_DIAMONDRAPIDS_X,	NULL),
+	X86_MATCH_VFM(INTEL_CORALRAPIDS_X,	NULL),
 	{}
 };
 MODULE_DEVICE_TABLE(x86cpu, tpmi_cpu_ids);
-- 
2.43.0

