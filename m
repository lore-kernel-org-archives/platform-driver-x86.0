Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796399143;
	b=NjwyI06xf5AvZVMj23Di2HM3sf9xYZdWGNr4c10YwieHRcyLwxUxpyNsmg+ACWSTcXsv
	 vQIFYHl9rJrJbnlK2oO8VxRdaYARw/I16wk+pXfJCn51Dzipy08E09+iRvUFD+P0snXYA
	 Nv1ZG86a4tRpJ6YAIMmre7XOzpOBlHA8MB8BFRITiUuPI6tEKHvtXIDZeugKI7odhGSON
	 OHRwNpE6u+Z8bp3OiTqHA4Txx0FAr1dbfq471M++LiQvBmNW5/Yyi/tvTzNStHWzzqVht
	 Cit/G1Lw+xbbH4v6uFo/7egj1dThSntikX4SxhIg3V1bt0PV4Oghmf4GURVriljQ9kA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796399143;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:To:cc:
	 Subject:In-Reply-To:Message-ID:References:MIME-Version:Content-Type;
	bh=iFm080cuDgvFSvj2h5RIqsbYglnys+pKPXUjBaNdRE0=;
	b=TwnRjlb2vplN4s47TZJ+WSCZ6oLDqK5Kyr4NKMCIdBL4jAUOfL6594eO4SLejCteXOHK
	 tsXFhB8q3FDsiN/jiJWqyemAAnuhM2H8AYbZVio1u0XyNGHjpr794sMkJbUT2NUbWmYY1
	 J14+rJaLaMKFTadjqxILxljHwKfX8DR8bF3Fgac6ipUBjp4bpCQphyBH6mwsqExmKfmX/
	 +H2d9JAnyaerqiJkLRFI3zmLML0SjX9fSHaBsFJeveFh77wYp0QGg/8D22JJh+TlpTsN9
	 6SjNbZgjKc7FG8lt5oE5HnHIGWA0mwWx1wFKbD8PxZ7m+G8Ix7puh3QsUO6XeDgKFjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=X8VU123Y;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0459606A322;
	Fri,  4 Dec 2026 15:45:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0459606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=X8VU123Y
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796399143; x=1827935143;
  h=from:date:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=iFm080cuDgvFSvj2h5RIqsbYglnys+pKPXUjBaNdRE0=;
  b=X8VU123YBRGRMszBk+Nkd2JCrF4WMTXZuiGHS69s9/N/6p5RzqNvWr+G
   u4reRAugqaH4RZ/Ybg/4HMPT/KrJyDPS2rm/i0Qiiex1my3mwp/qm5Il+
   pHsrDCZW1sKMx1guRS9Bysqft7zjdz4N/Av0xFRu9sU9SR/hTNMyRC4+Z
   KNBXU8rUw9+xEQ08yPm01q0jO7Gd4WRD+kTDZLADVDN6EWszWGUVPWURv
   Rt1BBzGp64O0a7fpou+pAqlz7DJsHesJDInICr/FsMczaTvN70z3cIx53
   NykCoCg1bz1jTa3ZVsYJFI2RjuP1QjiJOCq6Yoflip4TxmgIE7/Ve5i6G
   Q==;
X-CSE-ConnectionGUID: 33ixEj84SfqL1DJcg/DLDw==
X-CSE-MsgGUID: ZY2supoJQwWllJGAPvNOuQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5270049"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5270049"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 07:45:30 -0800
X-CSE-ConnectionGUID: lc9wg3isRkCiEK/DhENn3Q==
X-CSE-MsgGUID: 726pl75QSeGHckioECzqyg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14359441"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.47])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 07:45:28 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Date: Fri, 4 Dec 2026 17:45:24 +0200 (EET)
To: Arav Verma <svav2021@gmail.com>
cc: Hans de Goede <hansg@kernel.org>, platform-driver-x86@vger.kernel.org, 
    LKML <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 2/2] MAINTAINERS: Add myself as maintainer of Intel WMI
 SBL driver
In-Reply-To: <20261125161016.781273-2-svav2021@gmail.com>
Message-ID: <f6d44427-a5f0-6193-d8a1-0f1da8f3fab1@linux.intel.com>
References: <20261125161016.781273-1-svav2021@gmail.com> <20261125161016.781273-2-svav2021@gmail.com>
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

On Wed, 25 Nov 2026, Arav Verma wrote:

> Add myself as maintainer of the Intel WMI SBL firmware update driver.
> I have contributed to it recently and, because it is currently
> orphaned, I would like to help maintain it.
> 
> Signed-off-by: Arav Verma <svav2021@gmail.com>
> ---
>  MAINTAINERS | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 18c0428913b2d..03ea1ee0a8360 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -13887,8 +13887,9 @@ T:	git git://linuxtv.org/media.git
>  F:	drivers/media/pci/intel/ivsc/
>  
>  INTEL WMI SLIM BOOTLOADER (SBL) FIRMWARE UPDATE DRIVER
> +M:	Arav Verma <svav2021@gmail.com>
>  L:	platform-driver-x86@vger.kernel.org
> -S:	Orphan
> +S:	Maintained
>  W:	https://slimbootloader.github.io/security/firmware-update.html
>  F:	Documentation/ABI/testing/sysfs-platform-intel-wmi-sbl-fw-update
>  F:	drivers/platform/x86/intel/wmi/sbl-fw-update.c

Hi,

I think it's a bit premature for this, but thanks for the offer.

-- 
 i.

