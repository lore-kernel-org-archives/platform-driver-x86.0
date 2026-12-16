Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797458805;
	b=3jzPBAIfjSSizML+F4xsL8ivJU6+SYZqw4UX4UtUnw4AC1lwSCeLAN3RD5TYlgbFtQ3I
	 xrW0oSBHfQzAjcrWbcl+ogPRY/hkGbl6E7B1bnatQHAdW9OJQi9HkH37emzIXbVOu6vII
	 qom0N+kZW1zi7JdxxiOjwdA4zhBcBHK/KzLQZOOpHl+EFxzgSIcB9Fqlo+jWMhSfiMheT
	 ocxbwoxfkWNlJ5x1+Nb901Zn9dqIskIjIORiONwLljnCB+zkpD+gRj3zqqdv6kQQhbxA7
	 miIzqOlUdeR179w5eO1rN4w8lF9zjc1ufvQYQ83zgHafMeRTPW2rBNr1c8crYfQJu8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797458805;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MLiQ8IhxQDf4jq8IJoDpiwi9T/ehfafpDga2n8O+Fno=;
	b=2Qs8NW/9/5pN7i271hflEHSTTfdENe6mHV1Epa9Im0uG5/j5e/skE+TeYqgK5crzJ76Q
	 ZlHLH3XJyMTsZc4+HHwEy90B9vqXPWoYL88bBGJM2ihF6skruge3t0htFap2B7tLZKfVe
	 iqUvI62TmMO8pYw8410fWtmtInYjLDZm7bWY706esH50OKO1xc8HzD55rgyvZNAIE0r2z
	 4iCV6d17QQqQ7mZm7s9nhDaJjLT8zFnuaqA8aAOJ6USzI54KYucTCzY+RRGtU6Tw/dW+n
	 wLuDZPQdNXbdLz3M/2Z/VBxDfWlkTt/aaFPuQw2DFtHs19247OvorDtP0BmrZQyQE2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fxu+HbjF;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E6AA606A337;
	Wed, 16 Dec 2026 22:06:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E6AA606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fxu+HbjF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797458806; x=1828994806;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=MLiQ8IhxQDf4jq8IJoDpiwi9T/ehfafpDga2n8O+Fno=;
  b=fxu+HbjF3//RJAsgyaSugXgNN6WmAy+0l0Y26hJRcLPRn7PVBuFGEhyV
   CP3k0jDN+FzIqM08ZVPiQAieWCPWOCO34+8oGi5E9mATVqBqfbmffrVXO
   3f6JEHkhce3jSTdrOHz0xUk1iuV57We0A+hK1eeMs8uGAmEbcCz0DuonN
   ATBnO6b2bnZRu60v+LZvep7w+p08FtlrY4F15km9EXr3/Zx4DriUcxHPo
   9CCLKyYkBn6OkuBG6EU7V6VRJyb7OJdvUQSTD0kO6XxwmW1QEaqIalx84
   fxcQ5QU6AKChyVlWofKohWzbAXcBr7ckM9egmpGp/63t5O0cbZInOrGRD
   Q==;
X-CSE-ConnectionGUID: 0tYLNTSjQsuxjYi85lYEyg==
X-CSE-MsgGUID: 5Bs44VzqS0qwbOYF5zl7HQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6576151"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6576151"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 14:06:45 -0800
X-CSE-ConnectionGUID: KcE4Wl3ZQ5CTUf0PiYjE0Q==
X-CSE-MsgGUID: HD04blAeTymL2XX5wCaC2A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17427155"
Received: from debox1-desk4.jf.intel.com (HELO localhost) ([10.54.77.98])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 14:06:44 -0800
From: "David E. Box" <david.e.box@linux.intel.com>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	platform-driver-x86@vger.kernel.org
Cc: "David E. Box" <david.e.box@linux.intel.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/8] platform/x86/intel/pmt/discovery: Bound attr_size against feature_table capacity
Date: Wed, 16 Dec 2026 14:06:33 -0800
Message-ID: <8622549f2e0b94f520c794d47bd2b74d90e0185b.1797457966.git.david.e.box@linux.intel.com>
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

The feature header's attr_size field is fully device-controlled (8 bits,
up to 255) and is used to compute the length passed to memcpy_fromio()
when copying attribute fields into struct feature_table. The only
existing bounds check validates this length against the mapped MMIO
source resource (res_size), which is itself sized from another
device-controlled field (disc_tbl->size) and has no relationship to
the fixed destination struct's actual capacity.

A malicious or compromised PMT endpoint can report a large enough
disc_tbl->size (to satisfy the source-side check) together with
attr_size =3D 0xff, causing memcpy_fromio() to write up to 1020 bytes
into struct feature_table's 16-byte caps/union region, corrupting
adjacent fields (guids, kobj, priv, list, attr_group, id) and
neighboring heap allocations.

Check the attribute payload size against the space from the end of the
header to the end of the union before the copy occurs, and fail probe
as is done for the other malformed feature table checks.

Fixes: d9a078809356 ("platform/x86/intel/pmt: Add PMT Discovery driver")
Signed-off-by: David E. Box <david.e.box@linux.intel.com>
---
V2 changes:
  - Fail probe on a bad attr_size instead of skipping the feature,
    matching the other malformed feature table checks. This also drops
    the devm_iounmap() that was only needed on the skip path.
  - Add braces around the multi-line if body, as Ilpo asked for the
    same construct in v1 patches 2 and 5.

 drivers/platform/x86/intel/pmt/discovery.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/drivers/platform/x86/intel/pmt/discovery.c b/drivers/platform/=
x86/intel/pmt/discovery.c
index f4203d240f54..a04a4c8919e8 100644
--- a/drivers/platform/x86/intel/pmt/discovery.c
+++ b/drivers/platform/x86/intel/pmt/discovery.c
@@ -24,6 +24,7 @@
 #include <linux/overflow.h>
 #include <linux/pci.h>
 #include <linux/slab.h>
+#include <linux/stddef.h>
 #include <linux/string_choices.h>
 #include <linux/sysfs.h>
 #include <linux/types.h>
@@ -38,6 +39,9 @@
 #define DT_TBIR			GENMASK(2, 0)
 #define FEAT_ATTR_SIZE(x)	((x) * sizeof(u32))
 #define PMT_GUID_SIZE(x)	((x) * sizeof(u32))
+/* Space for attribute fields between the header and the guids pointer */
+#define FEAT_ATTR_CAPACITY	(offsetofend(struct feature_table, rmid) - \
+				 sizeof(struct feature_header))
 #define PMT_ACCESS_TYPE_RSVD	0xF
 #define SKIP_FEATURE		1
=20
@@ -420,6 +424,16 @@ pmt_feature_get_feature_table(struct pmt_features_priv=
 *priv,
 	header =3D &feat_tbl->header;
 	memcpy_fromio(header, feat_offset, sizeof(*header));
=20
+	/*
+	 * The attribute fields are copied into the fixed caps and union
+	 * fields following the header.
+	 */
+	if (FEAT_ATTR_SIZE(header->attr_size) > FEAT_ATTR_CAPACITY) {
+		return dev_err_probe(priv->dev, -EINVAL,
+				     "Bad attr_size %u for feature %s\n",
+				     header->attr_size, pmt_feature_names[feature->id]);
+	}
+
 	/* Validate fields fit within mapped resource */
 	size =3D sizeof(*header) + FEAT_ATTR_SIZE(header->attr_size) +
 	       PMT_GUID_SIZE(header->num_guids);
--=20
2.53.0

