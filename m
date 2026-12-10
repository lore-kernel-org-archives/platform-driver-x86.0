Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796875802;
	b=bMFy0bs6emZ4ZcM2LWOZQEgAnTo6OyllJbqLDUM+VhhcR934HyrHQ3RFJ3qvsl2Qi/HX
	 8b87kJCjastlX2iM7TMH4Hx+fLSUjhRBqsgqt3iXBqjk788wooGybFaTD6FZ6oGs8silr
	 6njmtLu0I50oiiPjBjjG5Qor+/tMoaIRhyew5MVabWNT8k52YXqSDshCl6glC+srAUwY4
	 h2jZyAJbAvYVuiCYNxc06VR5Jth2e3wwRn7y4rjYWK28WKV2Bbm4PbsYbcYIwa5XYn135
	 X2XeNiT5kUpHGmxz/9Gpj9bN3V7UyZPmzKAqCIipFSbj5s7iICjAkV1vwB/4i6t8b1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796875802;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bNnys/IDKYQriVtlm4tbVFY90c79DdByWSTmqoOwjB4=;
	b=pSg42uylB7y1DQl88purIPfZc3NaE4+w/WgSq2bXrTkBFmi6bkK12Dakb2S6yhfBkH92
	 Vzv4sVipJ7yZ7oY7Ty1nMh3v6wNlDxK1inzgb2E5a/EHvBH8FBqvRH0YzZTrAwpSHI15K
	 wNYUgGMPVvnaEWXGC95/2Fys9zxoY89uaqRIN1jUUEp9tuaxsdUUSc20YoPxNKBM5ArAc
	 AI4XVgkrfizqUtiqP5f14Gq4YNjwHobUotjV4CLoj6apQCaIkAqpUeHd4zCqA2WcTaPz6
	 F0o0lYoXN0nil12wu2HjsfNkeDWSEk1sFSNsy/71esBuA3Ra2YfIp/1LRi+davhaqOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="SU6T+/1x";
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99563606A327;
	Thu, 10 Dec 2026 04:10:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99563606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SU6T+/1x
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796875801; x=1828411801;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=bNnys/IDKYQriVtlm4tbVFY90c79DdByWSTmqoOwjB4=;
  b=SU6T+/1xUYJ7LyRIvlyhpIcoOeBjyPvwLpiJghCMdMo2Fz4bjNUnzzp1
   A2K92qOwmOOyw5f7TAl3XAnRE1NCTJGA2vAmCBJ9eayGbBcCrZ1bgaIMm
   c2H1pVsfb8JPebd3jpS7hXwSpAxNAWvxTQs2u7ldob3a0HilhtZUreMEt
   BE13Q1wutXq6TnF/WDe6DaTzBoTEii3gYobvkT2cuPeoG/bJv03HoYQaf
   YC259beN9+s/RJ9XG7yC/giYZFVqfIt5FWESpzT6dCuxNGjeguVdmleUG
   trLas95K8pHdXVCYmOyl0oOVALjw9+1TXv7AtTxeIrkLMAkS5HqRHPDb5
   A==;
X-CSE-ConnectionGUID: F9B2hgfeS6WGVIMBRci0bQ==
X-CSE-MsgGUID: 4bWmhcbsQr6qupxxuLDW1w==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5769606"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5769606"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 20:09:58 -0800
X-CSE-ConnectionGUID: 5xg4x4OvS0WLogaiYZ3yKw==
X-CSE-MsgGUID: sfwgs9dSRT6MycSbzZ7vIQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15657467"
Received: from ygaur-x299-aorus-gaming-3-pro.iind.intel.com ([10.223.75.72])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 20:09:57 -0800
From: Yogesh Gaur <yogesh.gaur@intel.com>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	platform-driver-x86@vger.kernel.org
Cc: Xi Pardee <xi.pardee@linux.intel.com>,
	Rajneesh Bhardwaj <irenic.rajneesh@gmail.com>,
	"David E . Box" <david.e.box@linux.intel.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 5/5] platform/x86/intel/pmc/wcl: Put the NPU in D3 during suspend
Date: Thu, 10 Dec 2026 09:39:29 +0530
Message-ID: <20261210040929.1016763-6-yogesh.gaur@intel.com>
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

Fixes: 1866c3b93989 ("platform/x86/intel/pmc: Add Wildcat Lake support to intel_pmc_core")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yogesh Gaur <yogesh.gaur@intel.com>
---
v2: drop Cc: stable; Assisted-by in the documented format.

 drivers/platform/x86/intel/pmc/wcl.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/drivers/platform/x86/intel/pmc/wcl.c b/drivers/platform/x86/intel/pmc/wcl.c
index d34ac916907d..9954d058d359 100644
--- a/drivers/platform/x86/intel/pmc/wcl.c
+++ b/drivers/platform/x86/intel/pmc/wcl.c
@@ -482,6 +482,16 @@ static void wcl_d3_fixup(void)
 	pmc_core_set_device_d3(WCL_NPU_PCI_DEV);
 }
 
+static void wcl_suspend(struct pmc_dev *pmcdev)
+{
+	/*
+	 * A runtime resume of a driverless device leaves it in D0, so put
+	 * the devices back in D3 before entering s2idle.
+	 */
+	wcl_d3_fixup();
+	cnl_suspend(pmcdev);
+}
+
 static int wcl_resume(struct pmc_dev *pmcdev)
 {
 	wcl_d3_fixup();
@@ -500,7 +510,7 @@ struct pmc_dev_info wcl_pmc_dev = {
 	.pmc_list = wcl_pmc_list,
 	.map = &wcl_pcdn_reg_map,
 	.sub_req_show = &pmc_core_substate_blk_req_fops,
-	.suspend = cnl_suspend,
+	.suspend = wcl_suspend,
 	.resume = wcl_resume,
 	.init = wcl_core_init,
 	.sub_req = pmc_core_pmt_get_blk_sub_req,
-- 
2.53.0

