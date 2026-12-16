Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797458808;
	b=OsuhirwfKlE6KZDvttAibzeCvksNdH9qt2mh0fAcob53Tyf4JzbpWD64FvNZkYzK/Pda
	 D55rUzaKoe2NkY3MkeZA5HZLqp7MH0CnA8Q5kAldAUjgBppfVN66CrS+zo5gs9W+FCCTj
	 tQtOp9C5yvJ8YMYlkxreKi8QfyAiqtNdjGAn1hNyUhD9pDzJdvEaCwgKY1xgo23ROQgiB
	 j/5fa7l+DxR3ODdydZ0QHBB9k6tRmDgdvqUiGYphHcZYE9/mHVV4LuRY/h8Gro5wqjkkl
	 zxBzDnuIM0i7U8GpHR7WYMD9V7lkPkPaHb6XwImGdPF1RAXRx5xGjmNvuo0SkzqRBhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797458808;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xYF5Yux/hvqUqh740nLpJemR8I7zPFZrNPwNeU2+I5s=;
	b=cp+Vn9/h/d1hcyvx/trcv3FweeOKAyTnZ07AeAE7ex7Dyj1db7EBPhLodjSGw3nOGucl
	 jv9FK6ndTkW7+ySS+04R3VDY3CoKWuKF/t7P98hGmZQqwMz8dEHxXoyh53coay/EVZROX
	 fvq+AhI/CisvSMmZ0qyh+ofQfRqDTv6FK98atikKHr+msLu/BVGjpWKdyA3kYj2gkaIWI
	 mqP0XH8ydNUuMjQJ+ZCuvfJAgic0QMY9lwTL4c4grXTAsA0woyBiS0dYV3w7HbgxYzKRj
	 p6PHPnjpYCPT0+7240goA/fizGkl9YIln8Jo0FyCapJfDQBYnwO7wrZL+2eGlkPOlag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GKYM3DHQ;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A96D60A2602;
	Wed, 16 Dec 2026 22:06:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A96D60A2602
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GKYM3DHQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797458808; x=1828994808;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=xYF5Yux/hvqUqh740nLpJemR8I7zPFZrNPwNeU2+I5s=;
  b=GKYM3DHQ2ePUSbe+SLfQRVi5N/mdJsfbr18ezJ23P24HCSf+PC4J/dK+
   sTWGBO48Oxq3V7ePZPe/o7j8vihgY8Yqw0uTjvjwKKhINjmmD4otuwKK4
   /C/hlbzXG9gAvCjXq5BOrvrY/yLLkrtb5Cyj8Iv0zPiiqmayC3Szx9Zn6
   c9MdpD07TXDQbdgFna99RsAtPgC/pE7IJ5NSccT88VL/NfXDcmadP3SDR
   dUv7BQIwVR5cy+Ri0z/+6KYJTfF173sJ6AqW4Pxy1whMztdHs9WP6IhRW
   0XXq7lycA7ItgPh6HxMYlwv0Sse6pBNlz6ecI8Zld0JdMQ5PD7DrdCoDK
   Q==;
X-CSE-ConnectionGUID: vnCJVvvpRwu8ewPYC3NC2g==
X-CSE-MsgGUID: 9lDPduKtTs2DnLhh+uu8Zw==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6576164"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6576164"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 14:06:48 -0800
X-CSE-ConnectionGUID: E791XJgaSMOkURQW5j1VeA==
X-CSE-MsgGUID: QN/d9QzXQgKOc2W64KrP6Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17427183"
Received: from debox1-desk4.jf.intel.com (HELO localhost) ([10.54.77.98])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 14:06:47 -0800
From: "David E. Box" <david.e.box@linux.intel.com>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	platform-driver-x86@vger.kernel.org
Cc: "David E. Box" <david.e.box@linux.intel.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 6/8] platform/x86/intel/pmt/discovery: Validate feature table against the BAR
Date: Wed, 16 Dec 2026 14:06:38 -0800
Message-ID: <e5014b05ffc56f11dc111883287960334ce5cac5.1797457966.git.david.e.box@linux.intel.com>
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

For ACCESS_LOCAL features the feature table resource is built from the
discovery table's offset and size fields, both read from the device. The
offset is a 32-bit value applied past the end of the discovery region and
the size is a 16-bit dword count, yet the resulting range is never checked
against the BAR the discovery table lives in. A malicious or broken device
can therefore direct the driver to map and read MMIO outside of its BAR.

Use intel_vsec_check_bar_resource() to reject feature tables that do not
fit within the discovery BAR recorded by the vsec driver before mapping
them.

Fixes: d9a078809356 ("platform/x86/intel/pmt: Add PMT Discovery driver")
Signed-off-by: David E. Box <david.e.box@linux.intel.com>
---
V2 changes:
  - Add braces around the multi-line if body (Ilpo).

 drivers/platform/x86/intel/pmt/discovery.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/platform/x86/intel/pmt/discovery.c b/drivers/platform/=
x86/intel/pmt/discovery.c
index b5eed4a73813..2ebfc39acfd8 100644
--- a/drivers/platform/x86/intel/pmt/discovery.c
+++ b/drivers/platform/x86/intel/pmt/discovery.c
@@ -376,6 +376,7 @@ static int
 pmt_feature_get_feature_table(struct pmt_features_priv *priv,
 			      struct feature *feature,
 			      struct feature_discovery_table *disc_tbl,
+			      struct intel_vsec_device *ivdev,
 			      struct resource *disc_res)
 {
 	struct feature_table *feat_tbl =3D &feature->table;
@@ -404,6 +405,11 @@ pmt_feature_get_feature_table(struct pmt_features_priv=
 *priv,
 		 */
 		res =3D DEFINE_RES_MEM(disc_res->end + disc_tbl->offset + 1,
 				     disc_tbl->size * sizeof(u32));
+
+		if (intel_vsec_check_bar_resource(ivdev, ivdev->tbir, &res)) {
+			return dev_err_probe(priv->dev, -EINVAL,
+					     "Feature table %pR outside of BAR\n", &res);
+		}
 		break;
=20
 	default:
@@ -493,7 +499,7 @@ static int pmt_features_discovery(struct pmt_features_p=
riv *priv,
 	if (ret)
 		return ret;
=20
-	ret =3D pmt_feature_get_feature_table(priv, feature, &disc_tbl, disc_res);
+	ret =3D pmt_feature_get_feature_table(priv, feature, &disc_tbl, ivdev, di=
sc_res);
 	if (ret)
 		return ret;
=20
@@ -652,3 +658,4 @@ MODULE_AUTHOR("David E. Box <david.e.box@linux.intel.co=
m>");
 MODULE_DESCRIPTION("Intel PMT Discovery driver");
 MODULE_LICENSE("GPL");
 MODULE_IMPORT_NS("INTEL_PMT");
+MODULE_IMPORT_NS("INTEL_VSEC");
--=20
2.53.0

