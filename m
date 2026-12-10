Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796875798;
	b=y9JVsH14wSX93QPtA/nvu972E3wBdcDdgsA/NS4SusXYrED01CjSlb65i0YauwRSZns/
	 +eKa56/QyFl2X/zK0x+rrpI39kS3SLqnaTyGSMGmZis7in/Bf+B3/aVeF13aglFovqTd7
	 fNi5bdTlZau5cL3SKW3Ae3E4IzpYk77/uAfmzkpJLLA6pBn42xs6TxJ86OdQP0W5J9EWZ
	 O6f8G7f11Js4bJ8AAaDVvWGSdUEXDfcud9pujcudJwWSAobJ1W19ZejxFlEXjngmqbBaT
	 Iyf9ywd4hPzADqRwjW25uQk6vChRK8JgEES/9Rbi7QNjSUl9Y3QbecgZW/JUjAnAX5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796875798;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=a+aTtHblAdzm5PUxBDrWmEbCfe4MwMkRduBt+qsEKts=;
	b=iNxOQwQ9f4Cj6qaPz/PjZrjOPnT670kAz3qL6OqAnhQYM5KcT08X1wN1DYxpN8tqQtXI
	 751JFNQBLOqy+0R6jo78bPMrkWkQFYK6yIVAnegAxVguVmggOksChXygEKZeLbdVhRRvX
	 0cU/1Lg+GbAzIe4z3x4zpi/LwnXMGaRGMJQViYa4TFazJH3JawunTSX7S8Z2roQpkvxXu
	 ex2oLQekrDov/VS0HiIX7YWUdPxnXDbwrSOailKsg7Pk5+xCYM7MHaDrC0lBFbJOGbDNN
	 EGgPD1NShGFeeopGEZLmdz7lftOe7/QNVIKzsSXvhMcZgR/WjMD3r+lDrKGc6NAMs1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=e1lvaIrn;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41A26606A695;
	Thu, 10 Dec 2026 04:09:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41A26606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=e1lvaIrn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796875798; x=1828411798;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=a+aTtHblAdzm5PUxBDrWmEbCfe4MwMkRduBt+qsEKts=;
  b=e1lvaIrnjq9olJ2lb4OTSUstTXnxsyiycTNhUhjgv1CG23a0ohvjilyW
   1ezFBjM+i16I7nt8ZnGV6d1YOQtR9Hp2P80Qvcq79cRf4zBsXwf4BaUj9
   +y08QPgnjoP1UWGOmDx2X3hTiDqJfX4lhaOpZON7RVVnetBp9FPbjLGoj
   6h9TrDhFy9KlbukqG3hifI9BCBRyElGRII3jvl43FY1j9Gj0MFE3NWwfz
   /Uq70JIU952FR7GImtBAg+2UKTCP4u/HWyB71/rY8v476RGiqSg9ApmLD
   csLaA3cl1ihTyM5e/dFzjD8sidQHC27zOgwU4rMt2MIP02qNCRz5Vf6xK
   w==;
X-CSE-ConnectionGUID: AR+zCAW2QmqFQU1MalvpfA==
X-CSE-MsgGUID: 8gtkzI2HRkuN4r4jvDzAcA==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5769595"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5769595"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 20:09:56 -0800
X-CSE-ConnectionGUID: GP41F1DET7GbcUJCU8jJcQ==
X-CSE-MsgGUID: X8pj3dwnQ/WzS0uvlb3RaA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15657455"
Received: from ygaur-x299-aorus-gaming-3-pro.iind.intel.com ([10.223.75.72])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 20:09:54 -0800
From: Yogesh Gaur <yogesh.gaur@intel.com>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	platform-driver-x86@vger.kernel.org
Cc: Xi Pardee <xi.pardee@linux.intel.com>,
	Rajneesh Bhardwaj <irenic.rajneesh@gmail.com>,
	"David E . Box" <david.e.box@linux.intel.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 4/5] platform/x86/intel/pmc/nvl: Put the NPU in D3 during suspend
Date: Thu, 10 Dec 2026 09:39:28 +0530
Message-ID: <20261210040929.1016763-5-yogesh.gaur@intel.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210040929.1016763-1-yogesh.gaur@intel.com>
References: <20261209053109.981058-1-yogesh.gaur@intel.com>
 <20261210040929.1016763-1-yogesh.gaur@intel.com>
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

The driverless NPU device is put in D3hot only at init and on
resume. A runtime resume brings it back to D0, and the PCI core does
not lower the power state of unbound devices on suspend, so the next
s2idle cycle misses PC10 and S0ix.

Put it in D3hot from the suspend callback as well.

Fixes: 41354f4c8a79 ("platform/x86/intel/pmc: Add Nova Lake support to intel_pmc_core driver")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yogesh Gaur <yogesh.gaur@intel.com>
---
v2: drop Cc: stable; Assisted-by in the documented format.

 drivers/platform/x86/intel/pmc/nvl.c | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/drivers/platform/x86/intel/pmc/nvl.c b/drivers/platform/x86/intel/pmc/nvl.c
index 1ed02332dbfc..1a6c3f7b563c 100644
--- a/drivers/platform/x86/intel/pmc/nvl.c
+++ b/drivers/platform/x86/intel/pmc/nvl.c
@@ -1485,6 +1485,16 @@ static void nvl_d3_fixup(void)
 	pmc_core_set_device_d3(NVL_NPU_PCI_DEV);
 }
 
+static void nvl_suspend(struct pmc_dev *pmcdev)
+{
+	/*
+	 * A runtime resume of a driverless device leaves it in D0, so put
+	 * the devices back in D3 before entering s2idle.
+	 */
+	nvl_d3_fixup();
+	cnl_suspend(pmcdev);
+}
+
 static int nvl_resume(struct pmc_dev *pmcdev)
 {
 	nvl_d3_fixup();
@@ -1504,7 +1514,7 @@ struct pmc_dev_info nvl_s_pmc_dev = {
 	.regmap_list = nvl_pmc_info_list,
 	.map = &nvl_pcds_reg_map,
 	.sub_req_show = &pmc_core_substate_blk_req_fops,
-	.suspend = cnl_suspend,
+	.suspend = nvl_suspend,
 	.resume = nvl_resume,
 	.init = nvl_core_init,
 	.sub_req = pmc_core_pmt_get_blk_sub_req,
@@ -1524,7 +1534,7 @@ struct pmc_dev_info nvl_h_pmc_dev = {
 	.regmap_list = nvl_pmc_info_list,
 	.map = &nvl_pcdh_reg_map,
 	.sub_req_show = &pmc_core_substate_blk_req_fops,
-	.suspend = cnl_suspend,
+	.suspend = nvl_suspend,
 	.resume = nvl_resume,
 	.init = nvl_core_init,
 	.sub_req = pmc_core_pmt_get_blk_sub_req,
-- 
2.53.0

