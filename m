Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797458809;
	b=IwwUf1rLc1jAb/qsQm8gdn/VETtz/4c+y6KciPdMjT9A3nUFFDZkMMnKQ0ym+FSYQ602
	 qeqmDrO0pNSsLf1nF4gMSWb3q9HEvZTT4cMGzdCneAjQH6DGMRnXVCMtJ6ZL4Kx7MU+7s
	 7XBPnZMmoZ0RzgIlWb0tSjiyG7FRda3g4F+rKuebzB6d0kXwW56meaAO5s332A4mETbE6
	 wBty6O2JQOKXr1ECXA1gLQix63XRkeFCo7b6fhJdBv0R258aS2T2ym3EttMN+MvUVobDA
	 RdB84lWiRPUJ2bDGuZo6GVNtAG2mIjEr2G20iIF/ocHvZkozc44/C64M+nHQ2yYouyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797458809;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rBPN8mz/dPvYVeFPp6pvizes7nXE+JWJZfA+66u97c4=;
	b=McdlD0GfVh2jD+rsKOXVGH9ye990vRlWO+RzzTMQ1AFOUpsvQsgq78NSPjqe6zNGVZ4l
	 3OQx8/6cjHrQZDwt6k19RQ9IWAsRsLCdC7DqLk5/nLDOt1lB6XqEYNuMGsE5lNW0TjYXP
	 slTdMX2i3sHdIRoidXHYmPesLRMVkevjeVKEp0xJLRmXV3uj461lXG1p38MwFS+fBulp/
	 pW4BjKxXYoEHJzyFNO8B+zvuJmjAX9WEPBH5yCb/3UE5hjutHa+9BfUijyuSf/57+fBWR
	 sFdq8LSG4KN0ffNKpXrNYVPdUQ0Q1SbcDNhnlWyUJ3tjQGofHprYYJ4Zvx5ve6aLw6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MwJgdJ8f;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A52E660A262C;
	Wed, 16 Dec 2026 22:06:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A52E660A262C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MwJgdJ8f
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797458809; x=1828994809;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=rBPN8mz/dPvYVeFPp6pvizes7nXE+JWJZfA+66u97c4=;
  b=MwJgdJ8f81jY9kALxjXg6a+DY5VTBaXRMhS03jHbXRKtsbR4JehcP9xd
   PJRzAL0VdsPU93GRW4lmu87/L4mrOy3dKFhCT00tNf7pSvwFX+gowvfZC
   6InVq6/gW7BipQBb2EvI1ZKGq//WXpm/HhHHR4nt2eNR6a5YuLH4OXJ5Q
   197vayEZhK/jxhSGEJhDDyTBrd9jjNx2/0SQOOVABxuuypoWRHhFqUHZk
   AZWKMbN92EoOx9EzMRnAuBw4dLLBgquK3Lic9wMCsKFCPXdXKioFdhEx6
   oioirpMZQNkcy1Zt3S6+jaqvVg4mvnXYPiOTXQRsIlycoD8BiGBMRPyZ3
   g==;
X-CSE-ConnectionGUID: /n5cUFl5QuKMtr9AIc9iFw==
X-CSE-MsgGUID: vp2gHUHFQTGak/DO8Bl+yw==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6576168"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6576168"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 14:06:49 -0800
X-CSE-ConnectionGUID: koNNIeH+QJOK9mfBpJGoYw==
X-CSE-MsgGUID: +NdLmRt9Qpmr66i0mrNWfA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17427191"
Received: from debox1-desk4.jf.intel.com (HELO localhost) ([10.54.77.98])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 14:06:48 -0800
From: "David E. Box" <david.e.box@linux.intel.com>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	platform-driver-x86@vger.kernel.org
Cc: "David E. Box" <david.e.box@linux.intel.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 8/8] platform/x86/intel/pmt/discovery: Bound the discovery entry copy by its size
Date: Wed, 16 Dec 2026 14:06:40 -0800
Message-ID: <36f69a6df397fbd2e0779b9185944216634aa46a.1797457966.git.david.e.box@linux.intel.com>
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

pmt_feature_get_disc_table() copies a 16-byte discovery table from each
entry, but the entry is sized by the device-reported DVSEC entry_size. A
smaller entry_size makes the copy read past the entry and, for the last
entry, past the end of the BAR mapping.

Copy no more than the entry holds and zero the rest, which is a reserved
dword. Fail the probe if the entry cannot hold the id and table offset.
entry_size applies to every entry, so skipping would leave no features
anyway.

Fixes: d9a078809356 ("platform/x86/intel/pmt: Add PMT Discovery driver")
Signed-off-by: David E. Box <david.e.box@linux.intel.com>
---
V2 changes:
  - New patch, found by the QEMU fault-injection tests.

 drivers/platform/x86/intel/pmt/discovery.c | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/drivers/platform/x86/intel/pmt/discovery.c b/drivers/platform/=
x86/intel/pmt/discovery.c
index 2ebfc39acfd8..f90d2b988946 100644
--- a/drivers/platform/x86/intel/pmt/discovery.c
+++ b/drivers/platform/x86/intel/pmt/discovery.c
@@ -19,6 +19,7 @@
 #include <linux/kdev_t.h>
 #include <linux/kobject.h>
 #include <linux/list.h>
+#include <linux/minmax.h>
 #include <linux/module.h>
 #include <linux/mutex.h>
 #include <linux/overflow.h>
@@ -338,13 +339,25 @@ pmt_feature_get_disc_table(struct pmt_features_priv *=
priv,
 			   struct resource *disc_res,
 			   struct feature_discovery_table *disc_tbl)
 {
+	resource_size_t size =3D resource_size(disc_res);
 	void __iomem *disc_base;
=20
+	/*
+	 * The entry size comes from the DVSEC and can be smaller than the
+	 * table. The fields up to the offset are required; the last dword
+	 * is reserved and stays zero when the entry does not include it.
+	 */
+	if (size < offsetofend(struct feature_discovery_table, offset)) {
+		return dev_err_probe(priv->dev, -EINVAL,
+				     "Discovery entry %pR too small\n", disc_res);
+	}
+
 	disc_base =3D devm_ioremap_resource(priv->dev, disc_res);
 	if (IS_ERR(disc_base))
 		return PTR_ERR(disc_base);
=20
-	memcpy_fromio(disc_tbl, disc_base, sizeof(*disc_tbl));
+	memset(disc_tbl, 0, sizeof(*disc_tbl));
+	memcpy_fromio(disc_tbl, disc_base, min(size, sizeof(*disc_tbl)));
=20
 	devm_iounmap(priv->dev, disc_base);
=20
--=20
2.53.0

