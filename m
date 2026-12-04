Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796409795;
	b=OiT8XETRcDGriXtecFdWuTsxQlcuStZVOEw31Cdt7P8LNB5QEHnjQDpMy5dtP1cvR7ot
	 /oRTTLzkh+7oUGYVGQQwI60UWContaSXiQMd/nRbjmaflXaYcVs6jjYrPz92Wqp18BnYF
	 15TIhiXPB/ykGkghN/s3KcIVfEbwdWW5u/n1Thm0W5dRIzJLuqBsr2CvmeXqy935Yvcrl
	 SGCOjfhlZ4oWkniJz1yd4ICJL0m+bGI0isQfjCyFPQ+J382DUcxiWW9/W0b4gsD3Jt45+
	 nPaPIuiAQTPPMOM80pFLlcWYXy+X6Ed+lCoVTD3GTVgTnBB9nWeYqE0joiOGnGT4k1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796409795;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=i2F4WVlAyFSHOAo9PdR58V3D5DxJSM9+jPeAmzl5Rb8=;
	b=krUGI9d4No6FYmYPlqa2Lnr/S/xE4wsOxaETkvfPifJ2QMc5D25gqXLEf1SfOeL0bUGz
	 FdMjwJrRFy7QDq4X8y9wNMzg7rktOy5Y7Nvw2BtsDGRCmO/GTwTwrtBZi7rBjiC46KWaa
	 f/xyFw8Lp58RFEenEqtTqkp9X18JfM7PhH1N5gtKDE89AT9AlhtUyd/hprdyjeDQ4sSVg
	 TLQzPSIA466B/Xw8POjdSBaK8NfCP9TRyJTDTPYhMd+rwe09DgblfQWgPDGFE1gE4l1JY
	 bvgoLKabMeH4ybsXV12bSpHIcMPCVMA7GKRf2WmLO2YshVThgahA67Y84d4Gi4rY36w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aQ7auL23;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE618606A334;
	Fri,  4 Dec 2026 18:43:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE618606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aQ7auL23
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796409796; x=1827945796;
  h=from:to:cc:in-reply-to:references:subject:message-id:
   date:mime-version:content-transfer-encoding;
  bh=i2F4WVlAyFSHOAo9PdR58V3D5DxJSM9+jPeAmzl5Rb8=;
  b=aQ7auL23BGLu+ogyQ+qTRW7EdIHRJwc+uzs1Pyg4GgUx2OQeBEOxaoE7
   Kbm4PQWek34hYL4i26BGcK0CqdjUF7pe929HjfzysMwrfNwTfYvnVqkXv
   8t6z2UtKOj2TvSGkuGUhIgNi+3WsRjXqPUzuktpWqBUI1qry+SzRhzPcn
   2aOZJ7fi0igkxbPh/VC1EO5D2ceQCSNPk0fdL5SAJNQvNlXwuH1FM8v+N
   ZL+fqqO3mRajbmB7nVsGiN0bFpGgi/IxkSikTduuK8TAOKn+OfMdiFUuY
   8iWHUBl65Gs8r1OBhxh3q19qfuMI/frLy7Y+zMroTnyRM/Fpr7O5j1X1k
   Q==;
X-CSE-ConnectionGUID: DJprnAqdSm2LJMvEXOysgQ==
X-CSE-MsgGUID: ipq1UbqqTESyBDCjpInqkA==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5407394"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5407394"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 10:43:15 -0800
X-CSE-ConnectionGUID: Sxc/TGYSS7qRLxmNTDrjCA==
X-CSE-MsgGUID: eaVyXFQgSty5FdD0xMzlHw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14437831"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.47])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 10:43:11 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: platform-driver-x86@vger.kernel.org, 
 Daniel Ortiz <letargopausado@gmail.com>
Cc: Shyam Sundar S K <Shyam-sundar.S-k@amd.com>, 
 Hans de Goede <hansg@kernel.org>, Daniel Gibson <daniel@gibson.sh>, 
 Mario Limonciello <mario.limonciello@amd.com>, linux-kernel@vger.kernel.org
In-Reply-To: <20261204032940.218310-1-letargopausado@gmail.com>
References: <20261204032940.218310-1-letargopausado@gmail.com>
Subject: Re: [PATCH v2] platform/x86/amd/pmc: Add Lenovo V15 G6 ARP to
 suspend delay quirk list
Message-Id: <179640978719.24655.2980008960084741259.b4-ty@b4>
Date: Fri, 04 Dec 2026 20:43:07 +0200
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

On Thu, 03 Dec 2026 22:29:40 -0500, Daniel Ortiz wrote:

> On the Lenovo V15 G6 ARP (product name 83UU, Ryzen 7 170, BIOS
> TYCN16WW), the internal i8042 keyboard stops working after every s2idle
> resume until reboot. The I2C touchpad and USB devices keep working, and
> hibernation is not affected. The kernel logs these on suspend and on
> resume respectively:
> 
>   atkbd serio0: Failed to deactivate keyboard on isa0060/serio0
>   atkbd serio0: Failed to enable keyboard on isa0060/serio0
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
[1/1] platform/x86/amd/pmc: Add Lenovo V15 G6 ARP to suspend delay quirk list
      commit: 24f7adc07ee29023773bf473d1bbfc4f21fc61c7

--
 i.

