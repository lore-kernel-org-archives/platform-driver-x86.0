Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796905420;
	b=iOgX8X4saS5v1Qf2Siysd92pkw9uAEC4jCwjWtZ4uthfPaOyWCcpyQPvzvIlMPhIF7AJ
	 Vs13lhyV+5ipnAtaMQR5qxttNcJzyu1j+43fzwCGTWxud9FrwgFUHoA7hPpEEtbGIwusZ
	 8HncACmekqWU7q8myjjRFxWNpsqcH04vrTS53Kfm0ZEW76CPjRCDsqN/SzVIVou8cl8yD
	 keikIp+NGgmCvjwLdwrwS5GGlDsDi6/JmnSue+2EumBlThPCQq1MI+10zEQVVWuVNEaLD
	 AmBhL8vRePTC+7It3DI9KLFkAce6+PoQMfaJfGGJleTGBO+U7p0t7TFFrx2WsCc192A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905420;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=gXJMkg1g6WGWuXe1BbkK3RnzrfOcXecnLhlh3+l75Bk=;
	b=qgNh23/cqTWgNS0RNiQbpLLpkmpOLKhdNIQT5QTobJU3TjtxUGCVVCZzPLhs8VPcMJ26
	 OQ5pfz/RCRZHZoYX2oWCoNI6kOr+lX8gbPTeU93+R7YncHHo59S+hDHqLl/eH821W7DvY
	 sWhef7bKujMgxAcqkynQ7qHim5QwsffpGJRxE4dtnYOVYnVfHMJohEtLZcIEBVRhBeCZW
	 iBTgAXN+N6QcjAJFtN5TaXGALDCd8TNDbX0Uu9BPFw+3I2a85Nt7mgPUmKxfSwDGcuQ3O
	 /FKpkK+yQYr4mlAsVfIvHus+oTrExEH9FLD8wb3myW+6YjGH43A3ZRQl4F/O7NAdOIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VtEjXo5l;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13BB8606A31A;
	Thu, 10 Dec 2026 12:23:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13BB8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VtEjXo5l
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796905420; x=1828441420;
  h=from:to:cc:in-reply-to:references:subject:message-id:
   date:mime-version:content-transfer-encoding;
  bh=gXJMkg1g6WGWuXe1BbkK3RnzrfOcXecnLhlh3+l75Bk=;
  b=VtEjXo5l4xlIjzeIlj2Hxc72Q4UjuIBtI9u/LB42j4f0mnnQo4PpS8N4
   y0IhBbEfHf4aE+8TPtI/6QXStx9fI9z9dJJwXDsmdvwj9ehNqpqGJIq/Q
   d1Rn10JAcAg6P48aSplDeJPRa/yngJhP3dWC+Ohy3QU68EKWxStFv8edb
   JbZi4N/FkprYGGUJOM/xRyx2WToPL6kl4YSIyUo7CJbcMjEKTAbW8TZNy
   5NqOv1/Px5oqfDm6PpfxwOJLxPuUZf9iL1a0xLgYgtliy5QGGD0x5S9A8
   vE9mMP7QyXw+FwH70GNFoJzITwAXaU7pRYhVh9P0Ph9CNcWdnVWv7nCvQ
   Q==;
X-CSE-ConnectionGUID: EezlETAUSk6HcV4lupoOmA==
X-CSE-MsgGUID: 4uYC8H1/RBmZUpMXo8fr4w==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5884690"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5884690"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 04:23:39 -0800
X-CSE-ConnectionGUID: MobH2C2GQxWDPT6WPg25Ag==
X-CSE-MsgGUID: GnxyIOYXRSi2sQWkwJuPtA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15594919"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.17])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 04:23:36 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: Maximilian Luz <luzmaximilian@gmail.com>, 
 Hans de Goede <hansg@kernel.org>, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, 
 Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261027-surface-laptop-8-sam-compatible-v1-1-022cc782b0f4@oss.qualcomm.com>
References: <20261027-surface-laptop-8-sam-compatible-v1-1-022cc782b0f4@oss.qualcomm.com>
Subject: Re: [PATCH] platform/surface: aggregator_registry: Fix Surface
 Laptop 8th Edition compatible
Message-Id: <179690541071.7055.14597935217044912720.b4-ty@b4>
Date: Thu, 10 Dec 2026 14:23:30 +0200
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
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2

On Tue, 27 Oct 2026 04:29:30 -0700, Gopikrishna Garmidi wrote:

> The Surface Laptop 13.8" 8th Edition was renamed from
> microsoft,surface-laptop-8-13in to microsoft,surface-laptop-8-13p8
> during review of the DT bindings, after the registry entry had already
> been applied with the old name. "13in" would also clash with the 13"
> model, which is a different board.
> 
> Match the new compatible so the SAM client devices (keyboard, fan,
> platform profile) are registered on this board.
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
[1/1] platform/surface: aggregator_registry: Fix Surface Laptop 8th Edition compatible
      commit: d0282a166482df5314d61b35158b5fbaafedb264

--
 i.

