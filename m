Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797458806;
	b=OzvIC8ERen7MSzD4TM5qWZefI2fcv+SYIbS2MdfkUXNv7DL6B7eN4Or1IEXmljxhhx1y
	 Qr53WuErEAsOrPsAq5tYwe/M3qKlH9IZvmLQWtcXRtF7LNvTT2P9MTpXcpEFkmrfKfD5Z
	 Ct+5tY9BkicFZJVvv3keN0csw8Oag9gOPeZuELkCuKu/WaIbFzupfszjKycntpwekYWUf
	 yeM6AU7SQ55QzsSsnz9ixYHnwh3eoDolVfgQ+8fJFfB+Md7ZZUf9sCF3Tzk+x6cOqDw96
	 4PSyleQDVX0LSApPWBvNbUqFSLIV2zjCFtlnXwivazENMkSfYbOpqKTDzp3ZWV26kOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797458806;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YDvZJXzMdPpVov7nDQia3fXokIt6Ui0zFGB8dHzgR4w=;
	b=tzmcbFWZW9mcD4tCaOJEjURywA/335mBGaeTqdkY5Tg23iXEzL66F87sXd/n0zG/rLcr
	 DFEm0+5D3XO2J/V7Y/5D0Rnye2XbeU9ajmfziY+mOPGaj/+Nxj5xn3rF3SDP/nopj8l+I
	 /tZeGe0PAM3prlLwSe43Ywetyu/irSHcRthQOqE65+oW1qEYumCPJbGT/E2NX8fSs3bYF
	 MyreDQEg0u51An0uzo7vvH4XGCA/uhahrbDliYOkFT3qGmaaapXvNaw87BebDGnB1STpk
	 woOfy73q6fqSW1ESjnbrm7bIIsnJq3k2aOA0aE4gX4wo+ECnIwVgtnmiZzU4zoffUFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="WR/FLIOB";
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72E4F606A68F;
	Wed, 16 Dec 2026 22:06:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72E4F606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WR/FLIOB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797458807; x=1828994807;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=YDvZJXzMdPpVov7nDQia3fXokIt6Ui0zFGB8dHzgR4w=;
  b=WR/FLIOBGV+Q9W9W5kQQRK/mmKYBfXz3uv9PaqsB7gGYf6fFvqmEZ4FQ
   oXGlROHe3wlj6oECPzLN4Eqs+6dTCbCj55LvWHg0Y8V5Xof9+hg0gdOpv
   HvOyM7EfJ4gthJW/z9p8DiQXSuf+/Jb0M/vc1UfgY/H9vI3/sLvdnS7iL
   /qjBab/H+Qd6LvwTmZcK8Cb/HmXj0t+gXXMtYjvPXBe0Jb6ym4ZECK6tK
   MSzOxziJyPgtz7/6hP+yRgigTDEFb10p3n5W1ApV+OESLyKsd9UOEMMND
   jVPTMb7Jd510grLWYAob/m2M//S+0utcSt27Z+VzetCwA11j3GVlcVDpU
   w==;
X-CSE-ConnectionGUID: W0dkFvUZQPedCZjxsUzOnw==
X-CSE-MsgGUID: Oy6f2qJ0Q/WbvBgAfyHTaw==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6576160"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6576160"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 14:06:47 -0800
X-CSE-ConnectionGUID: QclTlkhzQ0+7hGxZlwU9nA==
X-CSE-MsgGUID: hresJ1QkQzycooupJesgtw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17427174"
Received: from debox1-desk4.jf.intel.com (HELO localhost) ([10.54.77.98])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 14:06:46 -0800
From: "David E. Box" <david.e.box@linux.intel.com>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	platform-driver-x86@vger.kernel.org
Cc: "David E. Box" <david.e.box@linux.intel.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 4/8] platform/x86/intel/vsec: Validate discovery table bounds against the BAR
Date: Wed, 16 Dec 2026 14:06:36 -0800
Message-ID: <95885f8ac26caa41b3a9c2ae670dbcd1d6b6cf92.1797457966.git.david.e.box@linux.intel.com>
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

The DVSEC/VSEC table offset, entry size, and entry count are read from
device configuration space, but the resulting resource ranges were never
checked against the BAR they claim to reside in. A device reporting a
large offset could produce resources outside its BAR, pointing at unmapped
physical address gaps or MMIO belonging to other devices.

Additionally, INTEL_DVSEC_TABLE_BAR() masks the table register to three
bits, so tbir may be 6 or 7 even though only BARs 0-5 are valid. Those
values silently selected the ROM BAR or a bridge resource.

Reject headers whose tbir (bar index) is out of range or whose BAR is not a
populated memory BAR, and any discovery table resource that does not fit
within that BAR. These rejections cause the capability to not be
registered, so log them as warnings.

Apply the table offset shift quirk before the header is validated so the
checks see the final header.

Fixes: a3c8f906ed5f ("platform/x86/intel: Move intel_pmt from MFD to Auxili=
ary Bus")
Signed-off-by: David E. Box <david.e.box@linux.intel.com>
---
V2 changes:
  - Split from v1 patch 4. This patch keeps the vsec validation. Recording
    the discovery BAR and exporting the helper for the PMT drivers moved to
    the next patch.
  - Check the discovery tables against the BAR found while validating the
    header instead of through the exported helper, and no longer move the
    intel_vsec_dev->dev assignment.
  - Use pci_resource_is_mem() to check the BAR type. The resource type
    is a field, not a flag bit (Ilpo).
  - Rename intel_vsec_check_table_bar() to intel_vsec_get_table_bar() and
    document that it returns no BAR, and success, for tables that are not
    BAR relative.

 drivers/platform/x86/intel/vsec.c | 64 +++++++++++++++++++++++++++++--
 1 file changed, 60 insertions(+), 4 deletions(-)

diff --git a/drivers/platform/x86/intel/vsec.c b/drivers/platform/x86/intel=
/vsec.c
index 85c458aadcd4..d05abe8a5a9b 100644
--- a/drivers/platform/x86/intel/vsec.c
+++ b/drivers/platform/x86/intel/vsec.c
@@ -104,6 +104,50 @@ static bool intel_vsec_supported(u16 id, unsigned long=
 caps)
 	}
 }
=20
+/* Return the resource of a populated memory BAR, or NULL if there is none=
 */
+static const struct resource *intel_vsec_mem_bar(struct pci_dev *pdev,
+						 unsigned int bar)
+{
+	if (bar >=3D PCI_STD_NUM_BARS)
+		return NULL;
+
+	if (!pci_resource_is_mem(pdev, bar))
+		return NULL;
+
+	return pci_resource_n(pdev, bar);
+}
+
+/*
+ * For DVSEC/VSEC discovery the table location is read from device config
+ * space. If the tables are BAR relative, check that they name a valid mem=
ory
+ * BAR and return it in @bar_res. Tables that are not BAR relative (ACPI
+ * discovery, a supplied base address, or a non-PCI device) have no BAR to=
 be
+ * checked against; for them @bar_res is set to NULL and 0 is returned.
+ *
+ * Return: 0 on success, with @bar_res set as above. -EINVAL if the tables=
 are
+ * BAR relative but the BAR is not a valid memory BAR.
+ */
+static int intel_vsec_get_table_bar(struct device *dev,
+				    const struct intel_vsec_header *header,
+				    const struct intel_vsec_platform_info *info,
+				    const struct resource **bar_res)
+{
+	*bar_res =3D NULL;
+
+	/* Not BAR relative: ACPI tables come from _DSD, or a base was supplied */
+	if (info->src =3D=3D INTEL_VSEC_DISC_ACPI || info->base_addr || !dev_is_p=
ci(dev))
+		return 0;
+
+	*bar_res =3D intel_vsec_mem_bar(to_pci_dev(dev), header->tbir);
+	if (!*bar_res) {
+		dev_warn(dev, "BAR %u is not a valid memory BAR for header id %d\n",
+			 header->tbir, header->id);
+		return -EINVAL;
+	}
+
+	return 0;
+}
+
 static void intel_vsec_remove_aux(void *data)
 {
 	auxiliary_device_delete(data);
@@ -297,7 +341,8 @@ static int intel_vsec_add_dev(struct device *dev, struc=
t intel_vsec_header *head
 	struct resource *tmp;
 	struct device *parent;
 	unsigned long quirks =3D info->quirks;
-	int i;
+	const struct resource *bar_res;
+	int i, ret;
=20
 	if (info->parent)
 		parent =3D info->parent;
@@ -317,6 +362,13 @@ static int intel_vsec_add_dev(struct device *dev, stru=
ct intel_vsec_header *head
 		return -EINVAL;
 	}
=20
+	if (quirks & VSEC_QUIRK_TABLE_SHIFT)
+		header->offset >>=3D TABLE_OFFSET_SHIFT;
+
+	ret =3D intel_vsec_get_table_bar(dev, header, info, &bar_res);
+	if (ret)
+		return ret;
+
 	intel_vsec_dev =3D kzalloc_flex(*intel_vsec_dev, resource, header->num_en=
tries);
 	if (!intel_vsec_dev)
 		return -ENOMEM;
@@ -324,9 +376,6 @@ static int intel_vsec_add_dev(struct device *dev, struc=
t intel_vsec_header *head
 	intel_vsec_dev->num_resources =3D header->num_entries;
 	res =3D intel_vsec_dev->resource;
=20
-	if (quirks & VSEC_QUIRK_TABLE_SHIFT)
-		header->offset >>=3D TABLE_OFFSET_SHIFT;
-
 	/*
 	 * The DVSEC/VSEC contains the starting offset and count for a block of
 	 * discovery tables. Create a resource array of these tables to the
@@ -344,6 +393,13 @@ static int intel_vsec_add_dev(struct device *dev, stru=
ct intel_vsec_header *head
 		tmp->end =3D tmp->start + (header->entry_size * sizeof(u32)) - 1;
 		tmp->flags =3D IORESOURCE_MEM;
=20
+		/* bar_res is NULL when the tables are not BAR relative */
+		if (bar_res && !resource_contains(bar_res, tmp)) {
+			dev_warn(dev, "Discovery table %d for header id %d exceeds BAR %u\n",
+				 i, header->id, header->tbir);
+			return -EINVAL;
+		}
+
 		/* Check resource is not in use */
 		if (!request_mem_region(tmp->start, resource_size(tmp), ""))
 			return -EBUSY;
--=20
2.53.0

