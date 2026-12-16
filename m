Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797458806;
	b=ScN9ddTPs0s+OoGtXxkwmdfBB84clFBP4u61VIH0DKoi9acmBxLlycyhDyBLI+/Z2mqj
	 QC1UyGi8SGLdlUtNVj/Aq9upjxDYptVXPQedsLkfNykN4Jr9bJ919lLO4r8hyc7RxolXu
	 ammT56aTb0PLUj6rhQWJN+1K421EZ9mkzv7TmYfdBTpTB29yeDYFplYt2TfiaOrnDIPGf
	 q1XLXuzlJyQEvkV3GHtxFTCMtNMi5fKNlD8Zhc3FQa00b2YUwjQwj21JHhIwk/UqMZJcx
	 r6S10+18dB7b3BoSQPPyjq7kojqCgY4ypxM8PhM+IkG7KrZ8fkLZGD6jqL1QnQTmBaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797458806;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MJSQrBvMUYz0XGwfQy+qh44+mlbGfNRUW2pL0gvMI6w=;
	b=JFTf3uU8trxTtiBctMZDQrQK94KzM7UZAKNSWhZey9+bt4O18OwJAW2K4GrVaAQ70JeD
	 ZPY/D50Kbtr/z7KAYVGeAvEGMYQ1kTdoy8dI8QBq0Q6U4p3egWtcogGIVtiTFcy9aiccP
	 TwzEpfmBo4DriiVFgi2V0bkViNzjJNxDeHetTXHXc+BSyekW11s3blV0Kf3Ci1e2pEXyV
	 HB3Nl5sciA56pCcKbkgkxgRgKxKKZiVwC8yZibZ3VSpBEcTnpShIBpfNwA/yk38D18AAs
	 xooaC1Y56muNQGVrJ1hvtnpCwaSk6JLF0/vdfj0egBptPqw0o8GTb2/gy4KDnISe8AQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ngSvB63w;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1F21606A33F;
	Wed, 16 Dec 2026 22:06:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1F21606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ngSvB63w
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797458806; x=1828994806;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=MJSQrBvMUYz0XGwfQy+qh44+mlbGfNRUW2pL0gvMI6w=;
  b=ngSvB63wGRvzflIKX48eNVCprtMC3uxstNPZdZ6O/X07aGyw4BWU+sfa
   CuE2o/xsCjgfDPd2Q6gBniZKNRmRQmsTcBJyRJYc/+rurYIbS48pC8cmE
   0hRfsfKGB4H4iaRrk/icdeC/memxc9PHdqwD0oDgBR/xAr3zyYL+QzIwE
   dOakWRIdF7cKvqkvuJEmoS0kFRqQMpzjm2Nrr+Z9qdt09yVfJIVtebpS6
   b+zKenIF7wFrLX7o+A8J+X5Zh56s3PcaKVbhC6IrSkOn9ogF8sSARKh5+
   UkX+RLZrvEPP0qS8epZ8xuIquolIHU2PcvczUeFvFF/GxGkvi2S4eh/CU
   A==;
X-CSE-ConnectionGUID: ZaLbLA51RG6raVrvtuflDA==
X-CSE-MsgGUID: Aq1MtLEuSMuX2+V4o27kgw==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6576155"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6576155"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 14:06:46 -0800
X-CSE-ConnectionGUID: 2YruPWhtSFq5JYiINe2sLA==
X-CSE-MsgGUID: Bz/mwngrShiLG7A+XyqloA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17427167"
Received: from debox1-desk4.jf.intel.com (HELO localhost) ([10.54.77.98])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 14:06:45 -0800
From: "David E. Box" <david.e.box@linux.intel.com>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	platform-driver-x86@vger.kernel.org
Cc: "David E. Box" <david.e.box@linux.intel.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 2/8] platform/x86/intel/pmt/discovery: Avoid WARN for malformed tables
Date: Wed, 16 Dec 2026 14:06:34 -0800
Message-ID: <2c1eeaa5de9a7d2fcb3899e9b3555641717f8b60.1797457966.git.david.e.box@linux.intel.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797457966.git.david.e.box@linux.intel.com>
References: <cover.1797457966.git.david.e.box@linux.intel.com>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable

The feature table contents are supplied by the device, so an invalid table
size is an expected probe error. WARN() is not appropriate for malformed
device data because systems with panic_on_warn set will panic.

Use dev_err_probe() instead. This preserves the diagnostic and -EINVAL
return while being a better fit for the probe failure path.

Fixes: d9a078809356 ("platform/x86/intel/pmt: Add PMT Discovery driver")
Signed-off-by: David E. Box <david.e.box@linux.intel.com>
---
V2 changes:
  - Add braces around the multi-line if body (Ilpo).

 drivers/platform/x86/intel/pmt/discovery.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/platform/x86/intel/pmt/discovery.c b/drivers/platform/=
x86/intel/pmt/discovery.c
index a04a4c8919e8..8fb0ab5da689 100644
--- a/drivers/platform/x86/intel/pmt/discovery.c
+++ b/drivers/platform/x86/intel/pmt/discovery.c
@@ -438,8 +438,10 @@ pmt_feature_get_feature_table(struct pmt_features_priv=
 *priv,
 	size =3D sizeof(*header) + FEAT_ATTR_SIZE(header->attr_size) +
 	       PMT_GUID_SIZE(header->num_guids);
 	res_size =3D resource_size(&res);
-	if (WARN(size > res_size, "Bad table size %zu > %pa", size, &res_size))
-		return -EINVAL;
+	if (size > res_size) {
+		return dev_err_probe(priv->dev, -EINVAL,
+				     "Bad table size %zu > %pa\n", size, &res_size);
+	}
=20
 	/* Get the feature attributes, including capability fields */
 	tbl_offset +=3D sizeof(*header);
--=20
2.53.0

