Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796905402;
	b=2Ex7uisNEgGbzIE8XCRfkOnAjG4UZcz5e/FbdUxnvjw8Lcb1YBeaG3oR6tOeNllBDV7c
	 XaeXXeOHOa7BCcxAL4c6LRiutTh9QMXNyC1yxF8sHqtJmnS3kfxBwWaK/eH+emFsqAvfZ
	 690Vr3J6POxxvo2o3ktyYuHTwZG/MIEZw6eMB3kq8PHswXuTUWUCX756PkriZWo9rOlXa
	 Sw38SQugOv2bHmdLccvOA3qgIv5I5HDJEbHkuNWVIbU2eBd30jr20Wd5+dhsqpHs7sqhM
	 /VhyInwQwx1JzRhOkIYp6QM4cravTlgPABmiQoZO7iO2taGlb84KxlLrmM6ukGcYpIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905402;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=aSxoYI7C9b0d9z7R24i6FxEek4jRItrG7wU3ZmKWwdw=;
	b=MNd4fnOgv8KgBgOdF1acSKyDRLzJiLLWbG6d9dbCrTWcvr2oLlIxKbds8ZvZEFgevTsM
	 L8UlVApk0qAkO9L32rzXq+OQVL1mCW5dxNuNLWA47RFT79/l/ivRZ1Ry9+gYQqZW10OdZ
	 v7USk3mz649AI94K355Tzq/LiPawY8V/7Nj4KwqDWB5CGabri0BRdZ2ookBpEgSg6pmCC
	 obJev5KGvcsFsYgg+4fLuC5wV1II92u4p8sSEMSwLBwFdJ1SUOPiIndFocPLzIFSxil2o
	 zgDLDUwKwwrPVRqAERWWFR8DJvqiBkNgK4vB19V3rY6DSqzoNopxhrQ4q0+Strk0VvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dX3fFKfY;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDF4F606A31A
	for <platform-driver-x86@vger.kernel.org>; Thu, 10 Dec 2026 12:23:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDF4F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dX3fFKfY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796905402; x=1828441402;
  h=from:to:cc:in-reply-to:references:subject:message-id:
   date:mime-version:content-transfer-encoding;
  bh=aSxoYI7C9b0d9z7R24i6FxEek4jRItrG7wU3ZmKWwdw=;
  b=dX3fFKfYNZMd+M2/c49gVWBblyzuqhuRJyGI28W6vi/Nn4K4M/IqKS/1
   lDcwWv1a+j7fnMWC9FRv1iyJ+AYzXMXN5n06VQ7svyExnGZJKycV66gOp
   j5irYJ3Bq0h1K/HfPOBTfTGLptr4RGEI9eYQhvYpxvCLa0D7c/4RcCp/6
   /XT5xQFA3emkFtD5gFY8DBybNM9TFG4ABxYIHi25ASvgFfCJ77Zpn/ZOb
   l4UdDrP5O6nj4QnXd0r+bJ7IBbLuk0wqSBqnDPfykjj15bY8+PRE9v+lF
   0nR3dADd8EsUl+p/MR5qAW0+NgIMKZry3ikJMWPaWCymTGLYzSFrZAjWr
   g==;
X-CSE-ConnectionGUID: CSrp7HzpRLWHuXCKbj4OHg==
X-CSE-MsgGUID: H9QfkQ5pSTCiBgOOriEI/A==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5821784"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5821784"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 04:23:21 -0800
X-CSE-ConnectionGUID: f609u+SGTQGQne5YSKOI4g==
X-CSE-MsgGUID: LB140ZOkS6yR1VS8QAvNMw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15369480"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.17])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 04:23:17 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: hansg@kernel.org, 
 =?utf-8?q?Moritz_Fr=C3=B6hlich?= <moritz-froehlich@posteo.de>
Cc: mpearson-lenovo@squebb.ca, derekjohn.clark@gmail.com, i@rong.moe, 
 hmh@hmh.eng.br, vishnuocv@gmail.com, platform-driver-x86@vger.kernel.org, 
 ibm-acpi-devel@lists.sourceforge.net, inbox@maxbrandtner.com
In-Reply-To: <20261204141402.8884-1-moritz-froehlich@posteo.de>
References: <20261204141402.8884-1-moritz-froehlich@posteo.de>
Subject: Re: [PATCH v2] platform/x86: thinkpad_acpi: Fix missing input
 event for TrackPoint double-tap
Message-Id: <179690539168.7055.13091986894430851214.b4-ty@b4>
Date: Thu, 10 Dec 2026 14:23:11 +0200
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.15.2

On Fri, 04 Dec 2026 14:14:24 +0000, Moritz Fröhlich wrote:

> TrackPoint double-tap events should be reported as KEY_PROG4 when
> double-tap is enabled. However, commit 6227cc32fa01 ("platform/x86:
> thinkpad_acpi: Add sysfs control for TrackPoint double-tap") removed
> the call to tpacpi_input_send_key() from hotkey_notify_8xxx().
> Because send_acpi_ev then remains set, hotkey_notify() emits the
> event as an ACPI netlink notification, and no KEY_PROG4 input event
> is reported.
> 
> [...]

Thank you for your contribution, it has been applied to my local
review-ilpo-next branch. Note it will show up in the public
platform-drivers-x86/review-ilpo-next branch only once I've pushed my
local branch there, which might take a while.

FYI [if applicable to your patch], as per Linus' policy change, also
fixes are mostly routed through for-next unless the fix is for a
commit introduced in the most recent cycle or is clearly a regression
fix.

The list of commits applied:
[1/1] platform/x86: thinkpad_acpi: Fix missing input event for TrackPoint double-tap
      commit: 87952a5a86765d43af3823fc93aa808bdefb75d8

--
 i.

