Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797634295;
	b=n6xXbIWpES3qDUgMxBrG8+A839KjbM3Bu5OLhcOzuMp3qRHX/XyAUcQ1HcWRQryrpFEI
	 oUuYanV22KVeq8+pwhKUU/5mVaRKiscx4QZ5SoCYpXhQLmPNSXgnuobu/ZoGS5ps1KLdK
	 zWi/YmBchXRBuVuvD5iFtCWBIFRCMdQRMKXFKBnx9i2hIm5FLgbpdBhrQhMbTW0kcEv7Q
	 w1ujJ6gsQ7tsyjZJ/wWdQDBukSq/tAqsmopV3yTnBYHyKRNm1pXSUnbX76ca0OtqPN4ma
	 3tf/7v1tKUV6GCW77mDrKdmVYFrLsvHQC+/od0JTJmd18WfmKVXOLQwP9pdwnuL00qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797634295;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 Organization;
	bh=MnaaxLu/OM7Z+Re06iFqsHgSdfsWn8/jprwsUfSWU3c=;
	b=101BpJ84/Bitr6ie+34/MFX10jJL8kAbrERdN4j0NiW//DmQNFAGd7jNt4iUMHiEAS2P
	 0oLKmeY32xJUOGbebtiuyUTfOXXehhnssaHoKq66FBXGif5FyWVMeD7kAk2gTOBlkkuiC
	 FrB7wgWovg+lfrq5RguRT/UL2GuBad/6fY0xOHj1H67SvDQmKEuYHy+g8EmXFDqyvkZpD
	 2K5sZn6sb61LNtNviTSqrdmIFdvto1hzz4tcFCyLq2JayDo48AMuEY/7AlvuV54aEZc/s
	 yTNiI/0475UTosTplZ6qPfiaLt/Jux6Kvsy/LOBMd17yobHKTA1wpofvPRn7oSm41Kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NIoUxzWu;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B122606A32D;
	Fri, 18 Dec 2026 22:51:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B122606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NIoUxzWu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797634295; x=1829170295;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=MnaaxLu/OM7Z+Re06iFqsHgSdfsWn8/jprwsUfSWU3c=;
  b=NIoUxzWu3/iZazW2LO2b+0Kq/FRI/0M9onH2957aEmgmi67ERsMi0LVx
   udKTKwKkeJg6ij+zpNvAmS59rZDlaYvSn5OHl43xmaVl6SAdTD1zVct8j
   HCIONy/nbOV8YMKGt3bh3Mj+55Kt8+LLDC871f4/3wmS5YsHSBr+c2lCz
   SBDr+2NBgh7IVzMTsD+SQHHdIvgYlL6G75ZZyO3zuh4sEYY4gXmOuy+1P
   jYh+8IX93otIxMc0W2IDtVus3gECvnUhHKKgAoLe93Rx+zJ2rj+5L3jpK
   7iN9EwFDl91x1dGHZa/dK9xA9zHEuX8p7cLSJpc/5wx8IAhxAQLm1fDf/
   g==;
X-CSE-ConnectionGUID: ZrFtoTg3T46HDWKMgUB8/Q==
X-CSE-MsgGUID: /wo5p2PjQAqUYNbBjEVKzw==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6935793"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6935793"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 14:51:35 -0800
X-CSE-ConnectionGUID: ls4DT1uUTNe5fKpIqxkhFw==
X-CSE-MsgGUID: QwHzVK+7TnW4gDDhqwCOSg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="18176361"
Received: from amilburn-desk.amilburn-desk (HELO localhost) ([10.245.244.193])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 14:51:33 -0800
Date: Sat, 19 Dec 2026 00:51:30 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Christoph =?iso-8859-1?Q?M=FCllner?= <christophm30@gmail.com>
Cc: Hans de Goede <hansg@kernel.org>,
	Ilpo =?iso-8859-1?Q?J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Ayman Bagabas <ayman.bagabas@gmail.com>,
	Eren =?iso-8859-1?Q?=D6zen?= <erenozen@protonmail.com>,
	Cian Ruane <cian.ruane1@gmail.com>,
	Denis Yakovlev <denis@mfthesun.ru>,
	Fuwei Xie <12313607@mail.sustech.edu.cn>,
	platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/6] platform/x86: huawei-wmi: Use bitfields for the
 quirk flags
Message-ID: <ayW48gwJw3i8W_vE@ashevche-desk.local>
References: <20261217194236.15777-1-christophm30@gmail.com>
 <20261217194236.15777-3-christophm30@gmail.com>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261217194236.15777-3-christophm30@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Thu, Dec 17, 2026 at 08:42:32PM +0100, Christoph Müllner wrote:
> The quirk flags are set when the module is loaded and only read after
> that, so they don't need a byte each. Turn them into bitfields before
> more of them are added.

Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>

-- 
With Best Regards,
Andy Shevchenko


