Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797263854;
	b=uXD8feMiAqpIjwgcfFpDGC2fVXoC2exDv1idx2hv6tsFEtk29uW0R8cPKUyk2tGFIWnL
	 OHctubvKKWOEE8Jtr5oZjR6t6z676HCMgHAZgHRexHTMfoVj/6X4c9V0gc86YcTP2Om+5
	 xwP/MkUnMTUePEQ+N+xWu0CQGADE3WtnlCbUvJ2K3rnRNnYz/NGAgky9ZDqpNhqK2bXf3
	 R1FtrvSzTaMiF1jstVW0ZRYnwozVBupCO5BZ4aS3qabbQjv1ffZ0/LyBo75KBG5JZhvp2
	 36JwQAEuENz+jKK7fAX60Kpsl6LdK+jXQpCCdEC9vJb7qYTkhIaFmSL9SfWJUfOMRlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797263854;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=8pTxmoN0iUz5Lb8LZvCJhRJZ/b5QUkAu3VnOqg3KCyg=;
	b=Tvsd1R7fTXsFlRqKslPo5npYxSqV5prxwVDCl0PiI6L3omrWuNsyzEu9HngmIo3sevss
	 PCe8EaKa2x9hP4yFYUr2mFWOxbU9bugcad7UILhCM7n4GoBo5z9xtW7IqTJb3wbaQOOr2
	 PCpmsBEBZ9WoConCsi/qxwJEl1i8NBz/foemwB6A6uAVEir0izBBSPDnm9rF9V8B/xQc8
	 +I/ChbfZ9xtgTeGZqTqUgkmm3tvMKxvQMF0cRnCsJQaCxZEaf6eBcyfBCiJfyeaIy4HnS
	 YXMRW1MeSRYZumkKP+eUqzy+xZCuRPrV9f/gn23ArwLxon7l3hGc6+U+et1y4B9dg8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hCU73Qnf;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D0E9606A327;
	Mon, 14 Dec 2026 15:57:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D0E9606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hCU73Qnf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797263854; x=1828799854;
  h=from:to:cc:in-reply-to:references:subject:message-id:
   date:mime-version:content-transfer-encoding;
  bh=8pTxmoN0iUz5Lb8LZvCJhRJZ/b5QUkAu3VnOqg3KCyg=;
  b=hCU73Qnfd+xHdsygJTafS+LJpG9j84Qa7gMItBFlTQDWY0Y8XnqkrFmP
   fBZI3GgJvumzo8JUOKaFz19oo+Qpn0iIDrEGeSGWfKCwyTCfVJEu8EAIi
   NePCeJNFBEDfWgo6K6pipVsCYlhXZeh6T2iY+cn1Q/GJzsl3Z8TYhc0xh
   5DrlhWCxbAEDAb1XCwkmFMv42+c7jpFGVQ6BOXm7KtojSXXH4Xej3WMjl
   dOOilAI0JOZeKuLGQ6pANFb5VkOwp2cnWGjBQI9lkAThZVwH8eoxvfPoq
   IP3+RRvddjit74M0Cw8uQhJbwM0c1nCiw5X3dTUpPN9A80WLsjPhj1S9/
   Q==;
X-CSE-ConnectionGUID: n/rCMQ5gS32taJzgKxD+RQ==
X-CSE-MsgGUID: jjegqflOTPyXR/xwD2G2mg==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6264664"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6264664"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 07:56:29 -0800
X-CSE-ConnectionGUID: UU9nVH42SNOIpX2p2uaV6A==
X-CSE-MsgGUID: /Vl8Dot+TJyt3+mahPGR1A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="16589616"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.177])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 07:56:26 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: Hans de Goede <hansg@kernel.org>, Shan Rizvi <shan@rizvi.nu>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261129192405.1658129-1-shan@rizvi.nu>
References: <20261129192405.1658129-1-shan@rizvi.nu>
Subject: Re: [PATCH] platform/x86: hp-wmi: Ignore Dynamic SAR event (0x24)
Message-Id: <179726378094.18303.13735505770671127847.b4-ty@b4>
Date: Mon, 14 Dec 2026 17:56:20 +0200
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

On Sun, 29 Nov 2026 14:24:05 -0500, Shan Rizvi wrote:

> On the HP OmniBook X Flip Laptop 16-cc0xxx (board HP 8EA2, BIOS Insyde
> F.07), hp-wmi floods the kernel log during normal operation with over a
> thousand messages per boot such as:
> 
>   hp_wmi: Unknown event_id - 36 - 0x4
>   hp_wmi: Unknown event_id - 36 - 0x3
>   hp_wmi: Unknown event_id - 36 - 0x2
>   hp_wmi: Unknown event_id - 36 - 0x0
>   hp_wmi: Unknown event_id - 36 - 0x8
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
[1/1] platform/x86: hp-wmi: Ignore Dynamic SAR event (0x24)
      commit: e3a6a03b2eae1417a60aaf995e16191c47390ac5

--
 i.

