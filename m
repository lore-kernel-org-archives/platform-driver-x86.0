Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796905382;
	b=LBP/wb/Scq8iVhPFQFiN/Jt8MSRhoMwi7zeSl7C8JZhE4hWI0Wsx0shCTAPEhV5CTaTp
	 QDfRbPjQmQ6CJ18fRwMddFUohkrhkZHBk1xwkVivpfVAj/uOYFQWiIh/1je0fgH/EVWYk
	 xOOgW+iMX/tPnh+SdX991n//Dh2Z7fwM/epMyDAcMZAm8QkbDC4HIW01DBLNmWVfIbtFH
	 Ls72GNSmDcSn/LBiXTSxJNUs5aWMJjJEqHWUzXwuyOYwMzHcAHVZ/v+8+1SV5I7qXdCct
	 r9zdWtcfwv0jTF9S+05rLNohJ6rCZvYnmpXxQWVWQjdtIZ1Y+E5HGwYLtMc4YiTTQiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905382;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=Y9PYBXRAYfjqSHG6CajS85ytmN3D+EAwdf799L22veI=;
	b=iGqKuyec1BdnwQTvu+pXcUz6l//zPk8qgscT/ffxHl3PUy6db5dqpXnPkv7LekS8T4iD
	 j/iTwFDoPwhay4niqJc+rOk84eJv2cN4/JLGv704NBq0SfyT7CVhE57dvtOBoI01xNhZf
	 t5hrwDhE+FTO4QYP1CjzOw6QGojXPg21d+LDYyBj9X8IFPCIuZ1pBzFNm1dm8OoLQ4i5x
	 VHtGEIb0IwEGhN0pK3smt6Z1YyvXBfmJB81edobssUOqakX0TT7iwQ623m5IIMlEyBTq0
	 0S7m/1tBUZ9burWimLO7fpfp/345tx5qblrq2ovIOycQzV/NoSCYZks2cibKk/wyRGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eYM6hFEg;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C8BF606A31D;
	Thu, 10 Dec 2026 12:23:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C8BF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eYM6hFEg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796905382; x=1828441382;
  h=from:to:cc:in-reply-to:references:subject:message-id:
   date:mime-version:content-transfer-encoding;
  bh=Y9PYBXRAYfjqSHG6CajS85ytmN3D+EAwdf799L22veI=;
  b=eYM6hFEgLH501cJ7afi2341mk3mDIJwefISUES6O1+Br/LxpKJI8sZux
   BpHAhGMZxHcRRQXQyblNjknjOkVISrap+RbpPw5yI/G5uv0YnKD6iNL8k
   AyNfXpZZvwiCO00hx2MKUKkIY/fPP/xW2TpBMtcEGV1kAiDpekJS8cEqU
   8i4xfAkmKHX9GrV6KU4PrcPHlJaSPPr2dML/pxPUeaxMq2ugXHp0C6nxP
   TBuZczH2q4kkHMWSHSdiKhNWQOZNI9uPOalkL7C0YDp1Y+RlL+lEFdmla
   vbjDdd9l2IJFYcdKveH7UM+Ww4qXLcRVUIBWIkoAYeu4jMbdxu1af8hgJ
   w==;
X-CSE-ConnectionGUID: jJFlbYMDQSS/8y6aK5JEdw==
X-CSE-MsgGUID: 3yMIQNWmSCSSYnT4bshvHA==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5884618"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5884618"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 04:23:02 -0800
X-CSE-ConnectionGUID: ENHnyfJYQfO0EPK4WW+gFA==
X-CSE-MsgGUID: W5sk9OzBTI6LP6olo8hhUQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15467088"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.17])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 04:23:00 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: Hans de Goede <hansg@kernel.org>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Ondrej Zary <linux@zary.sk>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261204201748.3203542-1-linux@zary.sk>
References: <20261204201748.3203542-1-linux@zary.sk>
Subject: Re: [PATCH v5] Introduce Synology x86 NAS LEDs driver
Message-Id: <179690537488.7055.13356194653120133480.b4-ty@b4>
Date: Thu, 10 Dec 2026 14:22:54 +0200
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

On Fri, 04 Dec 2026 21:16:15 +0100, Ondrej Zary wrote:

> Add platform driver for Synology x86-based NAS devices to support HDD LEDs
> controlled by ICH9 GPIO pins.
> 
> Only DS411+II is supported for now (DS411+ should be the same except CPU).
> 
> Buttons and other LEDs are not supported by this driver because they're
> controlled by a PIC MCU (connected through serial port).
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
[1/1] Introduce Synology x86 NAS LEDs driver
      commit: e95e1cf171533e5578bbcbdab9b2e1f6eb631345

--
 i.

