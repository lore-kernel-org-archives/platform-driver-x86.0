Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430684;
	b=oHrXwO0m57Y9DiP6a6l+gQlBN9GaAGm0rMR6TtiP6+CeLnFbp7Thg6UyrJpq8O0ezPIv
	 XLCD9D53elcsgsEJyjPKSTNp6TYJHhkNVRzdd5SK0/Vnd14a86Lk2HCsKeFQgiYuaAr8K
	 hR/5jw2LRs3mHXE3D3OB4PIz8oCQdIknL/zp1sqfVby2n2PP8oWfCmaRGJpKUYn+Sn8H7
	 KS/tqqxTascLaktgmVZHPIZIDtRGKDzrzhuMD7Tf5xKsuBvM0hTuI0JeU+0uEQyZjVAz4
	 flrhJFLbAmHrGHoSas7RN1crTcFKvxCewmLjWzJZVQoA5Iiu0WtPDHgxvSrF/e5VmIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430684;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=gqOb24PPCvPSyHMUBsEjep2HajPB9CjoaiX/mLimYdY=;
	b=SxegwHG42rf5OYIL5mQiCaWKNhbKuQar98TlsyL0a36xdZ9Q/8iosn48nA1lSqtF3/5D
	 tIUel4r9J6NorZ75dJsvedwFac2baDz7QcuNqRZwm67TG/vulbYYmFBPIgKtagXTF7XyK
	 e0piRshshvfBPHOXa2vuuUBRL0LdMIDlPlnZBr8FLyZZFC2DU55OVMSyCc5LlkTWv2cgG
	 GvqwoBe7h9r9qfVf6bN4N1nkQ1F/wB9jxXQHIeQl+XeVJjFV9Y9t0bJtez10pkdbzPu6+
	 gw6wu80hBjCWRbVnR5cRx/49vyyQoIGMb1bK1JMbclZu8tLSUyiFaLxEToGYvIzh/eA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Yf6wDrFg;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17BB9606A322;
	Wed, 16 Dec 2026 14:18:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17BB9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Yf6wDrFg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797430684; x=1828966684;
  h=from:to:cc:in-reply-to:references:subject:message-id:
   date:mime-version:content-transfer-encoding;
  bh=gqOb24PPCvPSyHMUBsEjep2HajPB9CjoaiX/mLimYdY=;
  b=Yf6wDrFgnpg9c7l3Bli+DW5OmqD0vbgckgZpsgt6FOl9FREw2MWuqY60
   dFQ23o/i2q4mOP8y5xzy0skapydEi669G4BQhXDOkHYHXTZlPAt2LZ0l0
   E44oftLalWO57GDEp3PMg1r4NgnwZi/IhIovToujYDFraZ/Er3eRlwH1m
   u6VltxX9Bf3FEhYF/aUg9h27b9pM5YgeKJG0S3kGKwOaDYe2Uc+T00+iY
   js5nsePU55ZAcWIyADkj1SBIS0yn6G28Fj7r+xNUdDMt+XngI9691qy5u
   j8gg3TpO8odudIiA8GtnaE3eZe2B+E8Q9YFosR5buAY9wt8DBtzOXwlg8
   w==;
X-CSE-ConnectionGUID: pNe3OXClRBO6dcb7lyd8Ug==
X-CSE-MsgGUID: q7VXXh21SdSFaesnmaRg8w==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6559653"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6559653"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 06:18:04 -0800
X-CSE-ConnectionGUID: RUI7LErEREq15h1k0PjwfQ==
X-CSE-MsgGUID: Z1y1f8fiQsyRV0ESKKNSOw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17603150"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.9])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 06:18:00 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: Armin Wolf <W_Armin@gmx.de>, Hans de Goede <hansg@kernel.org>, 
 Guenter Roeck <linux@roeck-us.net>, Ziqiang Xia <xiazq123666@gmail.com>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-hwmon@vger.kernel.org
In-Reply-To: <20261216-emdoor-intel-wmi-rfc-v5-0-a1d558db9ee1@gmail.com>
References: <20261216-emdoor-intel-wmi-rfc-v5-0-a1d558db9ee1@gmail.com>
Subject: Re: [PATCH v5 0/2] platform/x86: Add Emdoor Intel EWMI platform
 driver
Message-Id: <179743067470.6729.1201495522425750586.b4-ty@b4>
Date: Wed, 16 Dec 2026 16:17:54 +0200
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

On Wed, 16 Dec 2026 05:27:53 -0800, Ziqiang Xia wrote:

> This series adds a pure-WMI Linux platform driver for the Intel EWMI
> (\_SB.EWMI) interface found on Emdoor-based Intel laptops, verified on
> the MECHREVO Wujie 14 2026 (WUJIE Series-Lark4-LNL, Intel Core Ultra 5
> 226V Lunar Lake, BIOS EM_LNL326_V1.0.19).
> 
> In response to review feedback on RFC v1 regarding direct EC register
> access, v2 removes every ec_read() call and every board/BIOS-specific EC
> offset so the driver operates strictly through standard ACPI WMI methods
> (WMCD and _WED(0xD0)) using wmi_driver / wmidev_invoke_method(), gated
> by WMI GUID and WMCD GVER protocol version 1.0.1.0:
> - Dual fan tachometers (fan1_input, fan2_input) via hwmon (WMCD GFNS)
> - Platform profile (balanced / performance) via WMCD GPFM / SPFM,
>   synced with Fn+X hardware profile-switch events
> - Read-only touchpad_enabled sysfs attribute via WMCD GTPS (0x03/0x07)
> - Sparse keymap input reporting for _WED(0xD0) hotkey events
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
[1/2] Documentation: ABI: testing: Add emdoor-intel-wmi sysfs ABI
      commit: 9287dfc104418784572ea93b0e06811ce6ccbad4
[2/2] platform/x86: Add Emdoor Intel EWMI platform driver
      commit: 93953d48659c892a40951b8c44e9e8029602f613

--
 i.

