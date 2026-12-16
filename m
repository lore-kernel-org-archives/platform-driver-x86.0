Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432318;
	b=qbA+FSEIXXFKCqoi5iX9TDiQpTn58C7IksTyhB2Qqdx7kSTPFj1sJd9FEW3N06NJ0xHT
	 onsaz+q39GFGw07pdLJFCTacQsWH6kzOVEEb/dq2vAgPcHZNpYwbBRCEx0ggZdjyV49Y2
	 G4Oi08wAxOgJJ+Kgqq9mP2mb2Qg+vPFu16a6b+neO4XGTAM5EvzKlN9NS2QoXundggyj3
	 3VkrDCcKrYJcoot5ehxgiFtG0IebWjGWhLOpavrXScrN9BOw2SYuEM/gSOc7bkO+VeDSs
	 GT/eNpOdjyjFnSb63VsoVDDJb/WMbW8qZi71h2/B6XNvi/yqgr2yd6G22jz7N8lyiUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432318;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=aMWErXIp+Dby2tqhxgU+DTcF6+oAQsGMI9vP+C4YDmg=;
	b=xgLmNVvI+kw2mGJhClQFlLjueRmCcSYlCyf7+nEdc3tfZLj4L6Tki1UVZx39oF7eCqE5
	 gBjjlmmecZ5IN54PplXPxCwMLDe5vxvhng4cL4wfYE16IYl8BYPEuOgq4cxezHniucGeF
	 WSvrWR+41fCn0bfWZlRW/OYqi9Mof9JT5UWvYUhhU/THff98pszxDY5iS0Q05FoQOnl6+
	 L/tnIjGqZ+pIxQQLVNxH2uSq3zTbZTQRFmr2b8uNndlX9eG1+1OyqdzXPwmX6f8SEEj+G
	 r8OZSTn3uHH+NqCNGR+/DXv2Nix9r6QYmefjhUMecdvzZrU0jSiSuyv8/fXv1BUCSbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jqbamdCN;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8002D606A32E;
	Wed, 16 Dec 2026 14:45:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8002D606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jqbamdCN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797432319; x=1828968319;
  h=from:to:cc:in-reply-to:references:subject:message-id:
   date:mime-version:content-transfer-encoding;
  bh=aMWErXIp+Dby2tqhxgU+DTcF6+oAQsGMI9vP+C4YDmg=;
  b=jqbamdCNzZaJGSrhC4xpFMlOrikpn3escc4s7UKJWOsIgV6TCrLyFujy
   14wlcohWS4p0SeIHg0ayaV7XyhP10b7obm6pWBZ1Zwao7rPH/DUuUOJaI
   1hmfyrGpIO+HwQdQk1CqtrMbruMMqdkZ7/iyDTvlO+wxDmLxqJg3e6Mf1
   +k55hlML3aILmZDrlqr8yyY6sfB1veeChAFSHFqGwAyooI5aAMRWCEIiP
   HyJNrjHj0PV8ZcPyNNqfVMlcFUODZlHQzm7bEyzuQ1bRN84vjBYvQpknS
   GgxlhUSJ3ZgTc0jyk0fIBoye9P+4yS3WtOaTIZur83IO4F2wHO4frQaXE
   A==;
X-CSE-ConnectionGUID: mXyQADCNTa6PyNPkmLO2Fw==
X-CSE-MsgGUID: 3fBIEyKEQc6CWoyBPG7Jpw==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6465462"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6465462"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 06:45:17 -0800
X-CSE-ConnectionGUID: JVcKbj2cTuSKIwXxqoFRDQ==
X-CSE-MsgGUID: Unhv+T1xTnCBXQyUgOK6wQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17424226"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.9])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 06:45:14 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: Corentin Chary <corentin.chary@gmail.com>, 
 "Luke D. Jones" <luke@ljones.dev>, Denis Benato <denis.benato@linux.dev>, 
 Slava Birin <slavabirin1@yandex.ru>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Armandas Kvietkus <armandas.kvietkus@proton.me>, fxzxaxon@outlook.com
In-Reply-To: <20261213-asus-wmi-fan-curve-debug-v1-1-d41adb5db4e0@yandex.ru>
References: <20261213-asus-wmi-fan-curve-debug-v1-1-d41adb5db4e0@yandex.ru>
Subject: Re: [PATCH] platform/asus: asus-wmi: Downgrade fan curve default
 warning to debug
Message-Id: <179743230973.9051.6474032855892364314.b4-ty@b4>
Date: Wed, 16 Dec 2026 16:45:09 +0200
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

On Sun, 13 Dec 2026 00:13:29 +0100, Slava Birin wrote:

> When the firmware does not support custom fan curves,
> fan_curve_check_present() probes ASUS_WMI_DEVID_CPU_FAN_CURVE,
> ASUS_WMI_DEVID_GPU_FAN_CURVE, and ASUS_WMI_DEVID_MID_FAN_CURVE via
> fan_curve_get_factory_default(). On unsupported laptops (such as the
> ASUS Vivobook 15 M1502YA), asus_wmi_evaluate_method_buf() returns
> -ENODEV, which fan_curve_check_present() treats as non-fatal, yet
> fan_curve_get_factory_default() logs three pr_warn() messages on every
> boot.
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
[1/1] platform/asus: asus-wmi: Downgrade fan curve default warning to debug
      commit: 08ec6af03319a8bfa0adf571f143c8fe7e2711ce

--
 i.

