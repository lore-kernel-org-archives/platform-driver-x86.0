Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796333307;
	b=iKfYHpXD4UJ0/CthdZPZxnIoFlaDN6It4CVNoVNvt1urrl5gUHTpmXY4k6BTIpfYpJP2
	 mjZpNV5cQ+CTpwByHG3J6iS2oeCuXwrsN4Img4zDYEj8o17fhduhIAkaYUHMWqQYbAtSS
	 8NJDT7vLXYibnweA44PiiqOdrkQhf0ncWrTbHSoTc3GA2fMvb6mwcktE+Ou6ZhtQ4GpQG
	 UOyxIvnT8GWlQIZwC28T5xDQAB0bT8KSC6bpYb8s59x9yH0GFr8P5T0mmxdUaseh+I+hO
	 sd/OfMH0c4/tS3WM4kYtUotbZVJ0jEja3ZfeXZ2LQrzkay42wmlN2ekWUgFm6InKybA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796333307;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=xNtczpWUUSYK275Ll83ZjdSHvrGk9ujkoVxX7Cx/qFc=;
	b=XO0wVmjqglqTfIWhKKk1Dpangoa+SEc2M8cOCNaotGyQPjf9pFpyZUEoUKtnX32TtKfz
	 l4AOUO/NbelAoqzKTeoc3ke1zXOIgT0gzd+davrpYfrKAbCqRCU6nG0yGHyl2OuBYN9ZH
	 0xVpIMhqwiK3ORQT9y4pGgTeKUYQQF0NIx3aJf0Pejcnn11C2cnZtNYEgv0hAxJRvaI0J
	 wrPAx7LX/t1rvzibnxwTTwvPyZ9wigbkfi6k0jJyDo7T/GkCWqVkjfez/jzIBGEfsMrRi
	 lS35MYS6d0/3sVxs7i+cBrcFucendxth5JXfAZ9dxwDzaGDAkgmcRpCv53lbuv+DFGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="kZ4GeAJ/";
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5DE0606A32C;
	Thu,  3 Dec 2026 21:28:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5DE0606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kZ4GeAJ/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796333307; x=1827869307;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=xNtczpWUUSYK275Ll83ZjdSHvrGk9ujkoVxX7Cx/qFc=;
  b=kZ4GeAJ//Ds4Qlc9us/UFReLXY6D6aj55kjtSU4bGuNaZ0x3aMIil4Kp
   os2NF1WLDNml5jEa5nORCe8NXD8ztQeaXeUmNvk0nn0rDOG6CR9FLjD0L
   3exP4IVxANFsyztSPjbuHd9HyysESfCDcDeK14quUpG8OBOoNGwm1DCFM
   b5Xu1cK/2ULaZAFfkgjV1Sel577Jr+CWtSk/oK5yalA7XvL8TY+J9L2bS
   fYuZGu23n2lTToBEikWuWHy0nbTqFF0pyo6kadVKXJxAfWRzC1i/J84Gm
   57xBF6xgmXftjj5MZ2t1PyCh/CX4CaY11SgiYh7rkVnHgzw/yp1/5nO8v
   w==;
X-CSE-ConnectionGUID: 0zud8SiLTXyduv4cQFQUMQ==
X-CSE-MsgGUID: VKBmtcxsT2CDjbykTPG1uA==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5225257"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5225257"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 13:28:26 -0800
X-CSE-ConnectionGUID: lJc6FF3BSGKFEgFT3J/ddQ==
X-CSE-MsgGUID: 5SF+fpiyTSOEVEFI6J/1Bg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14119864"
Received: from skuppusw-desk2.jf.intel.com ([10.165.154.101])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 13:28:27 -0800
From: Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>
To: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Hans de Goede <hansg@kernel.org>
Cc: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v1] platform/x86: ISST: Add Coral Rapids to support list
Date: Thu,  3 Dec 2026 13:28:23 -0800
Message-ID: <20261203212823.1038385-1-sathyanarayanan.kuppuswamy@linux.intel.com>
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

Add Coral Rapids (INTEL_CORALRAPIDS_X) to isst_cpu_ids[] to support
Intel Speed Select Technology (SST) in virtual machines.

On bare metal, a CPU model entry is not needed for Coral Rapids. The SST
common driver already loads on it through the family 19 server check in
isst_features_allowed(). That check is skipped when running as a guest,
so an explicit CPU model entry is required to enable SST in a VM.

Reviewed-by: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
Signed-off-by: Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>
---
 drivers/platform/x86/intel/speed_select_if/isst_if_common.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/platform/x86/intel/speed_select_if/isst_if_common.c b/drivers/platform/x86/intel/speed_select_if/isst_if_common.c
index 4c04f0bc9b47..2c128a17f882 100644
--- a/drivers/platform/x86/intel/speed_select_if/isst_if_common.c
+++ b/drivers/platform/x86/intel/speed_select_if/isst_if_common.c
@@ -836,6 +836,7 @@ static const struct x86_cpu_id isst_cpu_ids[] = {
 	X86_MATCH_VFM(INTEL_ICELAKE_D,		0),
 	X86_MATCH_VFM(INTEL_ICELAKE_X,		0),
 	X86_MATCH_VFM(INTEL_DIAMONDRAPIDS_X,	SST_HPM_SUPPORTED),
+	X86_MATCH_VFM(INTEL_CORALRAPIDS_X,	SST_HPM_SUPPORTED),
 	X86_MATCH_VFM(INTEL_SAPPHIRERAPIDS_X,	0),
 	X86_MATCH_VFM(INTEL_SKYLAKE_X,		SST_MBOX_SUPPORTED),
 	{}
-- 
2.43.0

