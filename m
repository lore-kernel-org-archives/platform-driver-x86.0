Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797458807;
	b=ttQ/cmRBxrZrE/zNACeWoK7iuSMahNevrhpQjPA4l/oDKoRAtpUcn4nXdvSm3Yuretc0
	 IhqQ7d092bzomf27povbrJ8+afYd9+qF3P7PlbsvgqtyDi17QOto3x9DArRKtOlPx1BQq
	 vsgogRI2Tjo5bUX4e+1fSI/93VOzU9FJqYXC8+YbCIXEW0LR3z32mPTcB8qgP+39dwy+Z
	 qbtHHoVJEOt4/5qNtJfSo0Z0CBOi8+M1VTZcvqYWPf6305LFtyEwh3cjDHZxsjSnj5Rhd
	 rihpCMRzRMt0+yjWD13uus6w/29no2qXU0J5Vee/YTsmTaDp7LZbOizmuaVOQY5VwIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797458807;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uhHHJ1szB96qPp6b/xJtna2Sd7TEZ6I4t/0noWWH6Ho=;
	b=vvj43x2O4ptMeNroq6z3BGF4QgkUZXzLaQb3dTZVbimAdZw3fCv7fNdLqf/jVSEzGOeZ
	 Dx5tFBO5plkQgxVZoM3/qsPAFaEMqenf/3ZB0GC0sYhP6aVtchnn2oP9fEFysMT1Caw4y
	 1UC57EPvgxLOVFMPNCHWM4ffJCnUWwkPr6wvjtxGPku+9QFTrDUlLMu2GmWbn2SOwrLsU
	 Cl6m807d/lIHDxBGCV28nzkmZq7hx4WNXeIjhF5MuCyTSC8eoe53KWD2jH6oGchuz2mcx
	 wXA2YoF90c06YnO/ewCifv6xGdt0W2YKz614bH+kgwlgjzrmbLErhJsn+cATMMYbJWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=h58OmPpY;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3140606A6A4;
	Wed, 16 Dec 2026 22:06:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3140606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=h58OmPpY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797458807; x=1828994807;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=uhHHJ1szB96qPp6b/xJtna2Sd7TEZ6I4t/0noWWH6Ho=;
  b=h58OmPpYOP8NFV/UsWRD5USu3035GDk7jvnUJeIxi2daZRajrANK/E5V
   pVMrn3nm/FrNO7Upj+fDTI4lDAUJZLw3VrSfEeDjfwTqbOWlt5ZYcm1XB
   Ny1r2odlD++5g8xT2RmwnOrEhrXQHFPu5F7sFxA3PWKx+5K6JPjIZ/UlN
   4iQTS+1StDXGuvXw94W+HR3qOTSjBzsHr13U+IwglEiTgqUC3atvukk6w
   1QrEs+5EuRXm9J2C2mlBad+TG/pP37zULClcoBZbPWKQdvaDi3wrq5z/Y
   3lo69EBCalDb1CeQHqlhmpxScpvMsnIvG1wvNu73WxxC9zSP/A9Xtv0DW
   Q==;
X-CSE-ConnectionGUID: RaB5HrtrScu5FgvJk8V4kg==
X-CSE-MsgGUID: sweGQA2JSn+iezkWOXKvOA==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6576162"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6576162"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 14:06:47 -0800
X-CSE-ConnectionGUID: FRNtXC6jSbm2nD1LLFBsrg==
X-CSE-MsgGUID: dc7KEJxAR/i1pJN0d0I9tw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17427180"
Received: from debox1-desk4.jf.intel.com (HELO localhost) ([10.54.77.98])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 14:06:46 -0800
From: "David E. Box" <david.e.box@linux.intel.com>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	platform-driver-x86@vger.kernel.org
Cc: "David E. Box" <david.e.box@linux.intel.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 5/8] platform/x86/intel/vsec: Record the discovery BAR and export a check against it
Date: Wed, 16 Dec 2026 14:06:37 -0800
Message-ID: <38cf3e79b5ef4c68e02260146cf9300f353479ee.1797457966.git.david.e.box@linux.intel.com>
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

The PMT drivers map ranges built from discovery data: feature tables, and
telemetry and crashlog regions. Like the discovery tables themselves, these
ranges come from the device and must be checked against the BAR they claim
to be in. However, the PMT drivers only receive the resolved discovery
table resources and cannot tell which BAR those came from.

Record the discovery BAR index in struct intel_vsec_device, along with
whether the tables are BAR relative at all, and export
intel_vsec_check_bar_resource() to check a resource against a given BAR.

The flag is recorded by intel_vsec_add_dev() rather than derived from the
discovery source and base address, because devices created by other
drivers, such as TPMI, leave those fields zeroed and would look BAR
relative.

Fixes: a3c8f906ed5f ("platform/x86/intel: Move intel_pmt from MFD to Auxili=
ary Bus")
Signed-off-by: David E. Box <david.e.box@linux.intel.com>
---
V2 changes:
  - New patch, split from v1 patch 4. Records the discovery BAR in
    struct intel_vsec_device and exports intel_vsec_check_bar_resource()
    for the PMT drivers.
  - Document that @bar_relative is only set by intel_vsec_add_dev(), and
    explain in the commit message why it is recorded rather than derived
    from the discovery source and base address.

 drivers/platform/x86/intel/vsec.c | 33 +++++++++++++++++++++++++++++++
 include/linux/intel_vsec.h        | 10 ++++++++++
 2 files changed, 43 insertions(+)

diff --git a/drivers/platform/x86/intel/vsec.c b/drivers/platform/x86/intel=
/vsec.c
index d05abe8a5a9b..3e6825456d30 100644
--- a/drivers/platform/x86/intel/vsec.c
+++ b/drivers/platform/x86/intel/vsec.c
@@ -117,6 +117,37 @@ static const struct resource *intel_vsec_mem_bar(struc=
t pci_dev *pdev,
 	return pci_resource_n(pdev, bar);
 }
=20
+/**
+ * intel_vsec_check_bar_resource() - Check a resource lies within a PCI BAR
+ * @intel_vsec_dev: vsec device the resource was derived from
+ * @bar:            index of the BAR the device places @res in
+ * @res:            resource to check
+ *
+ * Discovery table locations and the tables they reference are read from t=
he
+ * device, so ranges built from them must be checked against the BAR they
+ * claim to live in before being mapped. For a resource in the same BAR as
+ * the discovery tables, pass @intel_vsec_dev->tbir as @bar.
+ *
+ * Return: 0 if @res is within BAR @bar or the device's tables are not BAR
+ * relative, -EINVAL if @bar is not a valid memory BAR or @res is outside =
it.
+ */
+int intel_vsec_check_bar_resource(struct intel_vsec_device *intel_vsec_dev,
+				  unsigned int bar, const struct resource *res)
+{
+	const struct resource *bar_res;
+
+	/* Only set for tables intel_vsec_add_dev() validated against a BAR */
+	if (!intel_vsec_dev->bar_relative)
+		return 0;
+
+	bar_res =3D intel_vsec_mem_bar(to_pci_dev(intel_vsec_dev->dev), bar);
+	if (!bar_res || !resource_contains(bar_res, res))
+		return -EINVAL;
+
+	return 0;
+}
+EXPORT_SYMBOL_NS_GPL(intel_vsec_check_bar_resource, "INTEL_VSEC");
+
 /*
  * For DVSEC/VSEC discovery the table location is read from device config
  * space. If the tables are BAR relative, check that they name a valid mem=
ory
@@ -374,6 +405,8 @@ static int intel_vsec_add_dev(struct device *dev, struc=
t intel_vsec_header *head
 		return -ENOMEM;
=20
 	intel_vsec_dev->num_resources =3D header->num_entries;
+	intel_vsec_dev->tbir =3D header->tbir;
+	intel_vsec_dev->bar_relative =3D !!bar_res;
 	res =3D intel_vsec_dev->resource;
=20
 	/*
diff --git a/include/linux/intel_vsec.h b/include/linux/intel_vsec.h
index 8686e79c4f75..08e78a7fc260 100644
--- a/include/linux/intel_vsec.h
+++ b/include/linux/intel_vsec.h
@@ -160,6 +160,12 @@ struct intel_vsec_platform_info {
  * @quirks:        specified quirks
  * @base_addr:     base address of entries (if specified)
  * @cap_id:        the enumerated id of the vsec feature
+ * @tbir:          PCI BAR index of the discovery tables. Valid only when
+ *                 @bar_relative is set
+ * @bar_relative:  set by intel_vsec_add_dev() once the discovery tables a=
re
+ *                 found in valid memory BAR @tbir. Not set for ACPI
+ *                 discovery, a supplied base address, or devices created =
by
+ *                 other drivers (e.g. TPMI)
  * @resource:      PCI discovery resources (BAR windows), one per discovery
  *                 instance. Valid only when @src =3D=3D INTEL_VSEC_DISC_P=
CI
  */
@@ -176,6 +182,8 @@ struct intel_vsec_device {
 	unsigned long quirks;
 	u64 base_addr;
 	unsigned long cap_id;
+	u8 tbir;
+	bool bar_relative;
 	struct resource resource[] __counted_by(num_resources);
 };
=20
@@ -219,6 +227,8 @@ struct pmt_feature_group {
 int intel_vsec_add_aux(struct device *parent,
 		       struct intel_vsec_device *intel_vsec_dev,
 		       const char *name);
+int intel_vsec_check_bar_resource(struct intel_vsec_device *intel_vsec_dev,
+				  unsigned int bar, const struct resource *res);
=20
 static inline struct intel_vsec_device *dev_to_ivdev(struct device *dev)
 {
--=20
2.53.0

