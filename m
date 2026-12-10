Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796900787;
	b=0txpo+fGZz1uX+4l7onPJvubkvp8XXN35NtElN9yqw9HKULRAABVD3WTGGUKBJ7vHnlV
	 trZxRFD6mcyeXAi2vbxV2h70Rc/i7Iq9WR/mUu1lsTuDSdC956g2EILMk7K+TrhumC3Gz
	 ZAa/lI+WL3UYydT5hgmBKzG5UsLYq4jGbmxvEPZWE3TL5wKSZ8Tfp4kIZDEGsb/tmWjHK
	 XI2fyru0InV6Q1tp5XSPu+Owf+DyUXpkZ6cJjbwNq0Jugy2gTS5Pa81coOCM7eUSLwdgk
	 KjCB4b4CNJtFlcOQ91RTldaFjwbYAjHSCEGu4bsKQVNRU601UbRYMnMy42cAhsLZ1JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796900787;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:To:cc:
	 Subject:In-Reply-To:Message-ID:References:MIME-Version:Content-Type;
	bh=rm0cjSIGsVugHoEFXokTADdsLuTMyDjMccnPqme3tfs=;
	b=LCVyP1IuLlWLpP8QiPl6JayuR4mzSwlf4CwQFvdyux0/+kL5JHbDTVhZtwouMP488NYy
	 rdVxxWtkWj+Qy+o2EZqsuJvMwioS3ateoT7wEwt4z+jBm0NFWEjZ7Ie4T7tNOK/Tx0HW+
	 OKVYxfMBnKnP23xuzvnSMxzjyojNdneir/JhYT9dDdU9L+S92icVGeWyuSJj9yo4X+AcG
	 +E1PscVeiUrLarzbaT74FAuAr6MP6fo9/KWBlEfAvRDUrXO3XiDQ+UWlXtQ6BbzijOL5f
	 f5Hi8+UOsYTT/1XslmSC4zyETt5l3GkXq7NI2iIzGjRDawzns+QyDp7uGBtvDYDMwFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=U9fnySEX;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7EAA606A31A;
	Thu, 10 Dec 2026 11:06:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7EAA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=U9fnySEX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796900787; x=1828436787;
  h=from:date:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=rm0cjSIGsVugHoEFXokTADdsLuTMyDjMccnPqme3tfs=;
  b=U9fnySEX6fkm77Gi1X8GpoeQzqjx3RSzpSNkHIc9y2k3NNz5fb2OuXMy
   RnyXXxxH2WN5AwkuuEI91m0FKWL4TafkWZBmggO3HLCayyjBCI4ja0Rq+
   0UXVShukQoAW3f6XTVh04iC1hfCwd8nPwesl6w1aYI0IGFSoSv1osFKcs
   yo68HBLHQsYe2zf94jlEKJZ/BVo+79wczdvHprAgjRc5Ep9gSobt0Y+C1
   Rk4wOFX+JqHSgYN51Ze6XW1QYO1oGwtH3LdBkKl5rZT0YMxIV+/+EmxpW
   aurFKz1yIPPpOpteN4sRj04feJNlFsXOoJ5eB5d0XUrAdDVFYTBhFs0ZD
   w==;
X-CSE-ConnectionGUID: X22+tSK1R4yvmupw025HVg==
X-CSE-MsgGUID: LcG+5ECrTUeX/l3Hm0xvIA==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5894481"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5894481"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 03:06:24 -0800
X-CSE-ConnectionGUID: iI7hQbVCQHy6BV8bNS8bPQ==
X-CSE-MsgGUID: /fCeehGTSeqZBz5iCJQ3gQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15575819"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.17])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 03:06:22 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Date: Thu, 10 Dec 2026 13:06:18 +0200 (EET)
To: Bozhen Peng <bozhenpeng93@gmail.com>
cc: Mingyou Chen <qby140326@gmail.com>, 
    Ilya Gladyshev <ilya.gladyshev@linux.dev>, 
    Hans de Goede <hansg@kernel.org>, Armin Wolf <W_Armin@gmx.de>, 
    platform-driver-x86@vger.kernel.org, LKML <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v6 0/4] platform/x86: bitland-mifs-wmi: Support WUJIE15
 PRO HPT
In-Reply-To: <179667650883.19611.10414382341627136950.wujie-hpt-v6-0@gmail.com>
Message-ID: <e1234b55-4ea2-1620-a4de-655c9411e514@linux.intel.com>
References: <179667650883.19611.10414382341627136950.wujie-hpt-v6-0@gmail.com>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII

On Mon, 7 Dec 2026, Bozhen Peng wrote:

> Hi Mingyou and Ilpo,
> 
> Thanks for the review. I fixed the *const spacing and defined the
> three feature bits as macros.
> 
> Bozhen Peng (4):
>   platform/x86: bitland-mifs-wmi: Allow per-model hwmon configuration
>   platform/x86: bitland-mifs-wmi: Describe optional controls with
>     feature flags
>   platform/x86: bitland-mifs-wmi: Allow skipping profile restoration on
>     resume
>   platform/x86: bitland-mifs-wmi: Support WUJIE15 PRO HPT

Sashiko has some comments on this series, please check.
 
>  drivers/platform/x86/bitland-mifs-wmi.c | 134 +++++++++++++++++++++---
>  1 file changed, 122 insertions(+), 12 deletions(-)
> 
> 
> base-commit: 651456dcd86b1c066076ab895490e8557e2dcf9e
> 

-- 
 i.

