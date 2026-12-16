Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797458808;
	b=nMdew+TS0cub6d2iMhvK7+5bXXKJA1Weh4UKmZONTL8Qt0iyZfzx4a8wjDgsnAlvDq1I
	 pQVpBHJxZxb/TWN+xMPdamAIte6ghvpWe7lChufsZ+mFVvDsiT5ndHw4HDUF+ptbvh+BB
	 7ihgttPew7gDsQ+d/pJjBdpWuQeOY7JRo3sEXfUoWNRq6zlsKsNy2JJmjo1ORzgbTLR0g
	 gO3GWDD3fLJ66hNJ5av2IUG7WLvu2MYcUf3KmZEKkTdHWakUGFkHB+a6q4eYon2LPmAYU
	 L7lrn9LLgz08P3KaUbFwSWwLmG9o6Mu1mPwEU5ponxE52hVUfUJDgVPj4Jw/6EgPCtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797458808;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=veSF2HVFnfVQvqCdLC84/XC03a9nwbSQ6tmweh/bQc0=;
	b=XZq5TZY8CFH8atHqGkegJYp6QngK6/6CW7uY5P1n6bVE3QVJ0YTtReoC+8b83EAbNyRa
	 URYaQtupmxixAVlU2xTUOlLY+vlaLIHlIPposcjrHFVsKBjLLrYcsVdUUMsNW5RTuIGEp
	 UooNXts/+NX4Z/Kb0s630sq1+ubFP2HZQYF09vb8IRftYaeZmXQzQVwC5axXEWfFKyFqD
	 mUrocBnP0qSGNa9GYp+tk5zpHvvRTVDUJRTZGUhZnuc0Eljx8nwH40KHgbfcvJopDTJ+9
	 SMzEyc/JeKg8MAzYbHvcAKv6k37jP9IBZxPWA3hY3udW/obL3YvIJ+5PTVfo+hQF9Mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=T6oFdx5U;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27E7560A261A;
	Wed, 16 Dec 2026 22:06:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27E7560A261A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=T6oFdx5U
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797458808; x=1828994808;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=veSF2HVFnfVQvqCdLC84/XC03a9nwbSQ6tmweh/bQc0=;
  b=T6oFdx5UMKi6KAvXLOTBMjj0tlXSIDR+GI7WPCu/7x5GhEJmKrUWuZK3
   KsHl9yjlozZ3bcVj3muoT/CTBFTVmkBi8TmxeNxxk1hk6r3qEonYTEUa9
   wc0s3oBE/zs6ZI88eUnasJNSVCQoe+J9Atjtt9msm3o9195LQaOt63/Vf
   AAOoqO2S1BIeT6rPgpoEEemj7G2XoZVyaVwOormZ2ofR98vy1SbTp/kFS
   Czn2QL/fkyqY28qzps0YOYqCOvtX+8cl+BrEyo6OBmzaw1tCMZGbDnIJp
   VzZvLvso3OoWA40pHxmBIER54swWsy1BO23lgEKoYThXeEGvnOIDbS6vv
   A==;
X-CSE-ConnectionGUID: dFx4SoFOQ6uNnUSgzwPabw==
X-CSE-MsgGUID: 3CncSk/qQhW/gNwDgsJy7A==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6576166"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6576166"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 14:06:48 -0800
X-CSE-ConnectionGUID: 5+vYiZFZSDugCexRhTxtIA==
X-CSE-MsgGUID: 2SAE3VpVTXOA7iirL05UKQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17427186"
Received: from debox1-desk4.jf.intel.com (HELO localhost) ([10.54.77.98])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 14:06:47 -0800
From: "David E. Box" <david.e.box@linux.intel.com>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	platform-driver-x86@vger.kernel.org
Cc: "David E. Box" <david.e.box@linux.intel.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 7/8] platform/x86/intel/pmt: Validate telemetry regions against the BAR
Date: Wed, 16 Dec 2026 14:06:39 -0800
Message-ID: <d0dac5325e48177295220785476695a182aa941b.1797457966.git.david.e.box@linux.intel.com>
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

pmt_resolve_access_pci() computes the base address of a telemetry or
crashlog region from the base offset and BAR index in the device's
discovery header, and the region size also comes from the device. The
resulting range is ioremapped by intel_pmt_dev_register() and can be
mmapped by userspace through sysfs, but it is never checked against the
BAR it claims to be in. A malicious or broken device can therefore
direct the driver at MMIO outside its BAR. For ACCESS_BARID the BAR
index is three bits, so it may also select BAR 6 or 7, which are not
standard BARs.

Check the region against its BAR before it is mapped: the BAR holding the
discovery table for ACCESS_LOCAL, or the BAR named in the header for
ACCESS_BARID.

Fixes: e2729113ce66 ("platform/x86: Intel PMT class driver")
Signed-off-by: David E. Box <david.e.box@linux.intel.com>
---
V2 - No changes

 drivers/platform/x86/intel/pmt/class.c | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/drivers/platform/x86/intel/pmt/class.c b/drivers/platform/x86/=
intel/pmt/class.c
index 2b11c4012f6a..8f87f8db3966 100644
--- a/drivers/platform/x86/intel/pmt/class.c
+++ b/drivers/platform/x86/intel/pmt/class.c
@@ -214,6 +214,10 @@ static int pmt_resolve_access_pci(struct intel_pmt_ent=
ry *entry,
 	struct device *dev =3D &ivdev->auxdev.dev;
 	struct intel_pmt_header *header =3D &entry->header;
 	struct resource *disc_res;
+	struct resource res;
+	/* BAR the region lives in, the discovery BAR unless the device names one=
 */
+	unsigned int bar =3D ivdev->tbir;
+	int ret;
 	u8 bir;
=20
 	/*
@@ -258,6 +262,7 @@ static int pmt_resolve_access_pci(struct intel_pmt_entr=
y *entry,
 				   (disc_res->start <=3D pci_resource_end(pci_dev, i))) {
 					entry->base_addr =3D pci_resource_start(pci_dev, i) +
 							   header->base_offset;
+					bar =3D i;
 					break;
 				}
 			if (!entry->base_addr)
@@ -280,6 +285,7 @@ static int pmt_resolve_access_pci(struct intel_pmt_entr=
y *entry,
 		 */
 		entry->base_addr =3D pci_resource_start(pci_dev, bir) +
 				   GET_ADDRESS(header->base_offset);
+		bar =3D bir;
 		break;
 	default:
 		dev_err(dev, "Unsupported access type %d\n",
@@ -287,6 +293,20 @@ static int pmt_resolve_access_pci(struct intel_pmt_ent=
ry *entry,
 		return -EINVAL;
 	}
=20
+	/*
+	 * The base offset and size come from the device. Make sure the region
+	 * lies within the BAR it claims to be in before it is mapped.
+	 */
+	if (header->size) {
+		res =3D DEFINE_RES_MEM(entry->base_addr, header->size);
+
+		ret =3D intel_vsec_check_bar_resource(ivdev, bar, &res);
+		if (ret) {
+			dev_err(dev, "Region %pR is outside of its BAR\n", &res);
+			return ret;
+		}
+	}
+
 	return 0;
 }
=20
@@ -574,3 +594,4 @@ module_exit(pmt_class_exit);
 MODULE_AUTHOR("Alexander Duyck <alexander.h.duyck@linux.intel.com>");
 MODULE_DESCRIPTION("Intel PMT Class driver");
 MODULE_LICENSE("GPL v2");
+MODULE_IMPORT_NS("INTEL_VSEC");
--=20
2.53.0

