Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797458806;
	b=kUiwuWeaau+E5ct8t14hTxpbnAht1D/f0VXGUhFFxEQUcZpfTBMPh/AVycpCEaDDR0EM
	 LjMzbhwIY9ktdgg8Z9+Xr9DSijk8i/Q6YuLU3LxzNc+sNd7vFsls5Sf2VsWkET4ZTmBJG
	 BWKSk7V4qJZ4V04l9HoO+fM/mcRsDffAOREt9sJzsM+melCxJEHkIodohkLkheBXudORa
	 0R+zk4iT0bbHjUlrFdaMn0X0tZ1ulGNim9SmzAHmBiuDbRSQaS8YDf57+O8XXwATVBnM8
	 d+CNjptLkLfsHjrdUyAmZCR/MYWJdFjtb7a4vrX/hnULEA7wd3TvbL2eoKWSfkLhzgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797458806;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=c0q5NByh2ZkeOtzO5MehIjhEX1ymxOZppqNi8U4F/Lc=;
	b=Sm9TXsHB/G+8FQM1AGoD/PmIUOJHc9eTc6TFkhY33rRedlbNbYyiMoLB0+NY1DaiaYnE
	 eDgDp8ARqGUFNTLCSVcU5keOnffQ6jNOpFKkrAW2uEw6zcOFGc9EhPrRkDdQ51OdieOSZ
	 1m1UL44mSov4EYWE5zevcPelX9Uh+BB4cc/neQ5iSztkkZNHVu0BY/WjaQHQPgMmeC93d
	 G2KzEnMDvEl4QB9NpYQNrtlSQDsOzH/Q45g0bZfW68ax4pVRYDsIkrt1+4bATA2BDhWKP
	 iX3E6FF+OXpYNSjPbvRqkINSf5vtCxVAJc9nnsf8OZ6MA6/1GbHthgHDePDkIWoz71Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="AgMR4E0/";
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0333F606A682;
	Wed, 16 Dec 2026 22:06:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0333F606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AgMR4E0/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797458806; x=1828994806;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=c0q5NByh2ZkeOtzO5MehIjhEX1ymxOZppqNi8U4F/Lc=;
  b=AgMR4E0/LF7u5yxPXQ1/NnnAk34aiW2PQXGnesegScNvU9lZ4GcwJzpa
   SpB/nERGO1UeCZgNU2wqkkIqx0Ocyb089T8hGWGVMmTBA295WKJlZJ4Fb
   GcFlYns7Ui60zEbDida6EEC/lIRsPEVaXGfVXVtWHxez74p9AXtaBnUc8
   rRktUJEBdsazPpoPE1Us9zAI+7+FJzgeFmTpPIXjlvIWHR9YX17lA5V9y
   oWe1MxrYOeJustCXYIahWxB/DymGgVlclfN5+UYDOsoKBdxKpQPZlE8CY
   COGZT5VO0DSePm2VmFsL4sQtJSo7a/cnvWQ9dmE+oBZeNHpLpcYn/pDr5
   Q==;
X-CSE-ConnectionGUID: 7+CgwW18T0yCPnT82SJe+g==
X-CSE-MsgGUID: pBgJyORbQACVqSGYvatjUA==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6576158"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6576158"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 14:06:46 -0800
X-CSE-ConnectionGUID: t5wQo+y3Q+KEQIa3WYQKqw==
X-CSE-MsgGUID: 44T5cK+RS6ieQ6SwJC7M2A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17427169"
Received: from debox1-desk4.jf.intel.com (HELO localhost) ([10.54.77.98])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 14:06:45 -0800
From: "David E. Box" <david.e.box@linux.intel.com>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	platform-driver-x86@vger.kernel.org
Cc: "David E. Box" <david.e.box@linux.intel.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 3/8] platform/x86/intel/pmt/discovery: Validate feature id before use
Date: Wed, 16 Dec 2026 14:06:35 -0800
Message-ID: <062aa4f48e7aa58b1ff58ecb583b0ca7ce1d8b8e.1797457966.git.david.e.box@linux.intel.com>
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

pmt_feature_get_disc_table() reads the feature id from device MMIO and
uses it in the duplicate check, as BIT(disc_tbl->id) and as an index
into pmt_feature_names[], before pmt_feature_id_is_valid() is called.

The id is a 32-bit field, so a malformed table can supply a shift count
of BITS_PER_LONG or more, which is undefined. Validate the id before it is
used.

Fixes: d9a078809356 ("platform/x86/intel/pmt: Add PMT Discovery driver")
Signed-off-by: David E. Box <david.e.box@linux.intel.com>
---
V2 - No changes

 drivers/platform/x86/intel/pmt/discovery.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/platform/x86/intel/pmt/discovery.c b/drivers/platform/=
x86/intel/pmt/discovery.c
index 8fb0ab5da689..b5eed4a73813 100644
--- a/drivers/platform/x86/intel/pmt/discovery.c
+++ b/drivers/platform/x86/intel/pmt/discovery.c
@@ -348,6 +348,10 @@ pmt_feature_get_disc_table(struct pmt_features_priv *p=
riv,
=20
 	devm_iounmap(priv->dev, disc_base);
=20
+	/* The id is used as a bit position and array index below */
+	if (!pmt_feature_id_is_valid(disc_tbl->id))
+		return SKIP_FEATURE;
+
 	if (priv->mask & BIT(disc_tbl->id))
 		return dev_err_probe(priv->dev, -EINVAL, "Duplicate feature: %s\n",
 				     pmt_feature_names[disc_tbl->id]);
@@ -363,9 +367,6 @@ pmt_feature_get_disc_table(struct pmt_features_priv *pr=
iv,
 	if (disc_tbl->version > MAX_FEATURE_VERSION)
 		return SKIP_FEATURE;
=20
-	if (!pmt_feature_id_is_valid(disc_tbl->id))
-		return SKIP_FEATURE;
-
 	priv->mask |=3D BIT(disc_tbl->id);
=20
 	return 0;
--=20
2.53.0

