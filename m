Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797263788;
	b=PwbsGUMFanjX0XwtLAii7aG585sBQDkN1nFvNt6WXxZ938CQCQf5cceL0hYVnCs5D0Y0
	 kVDpxK+5Kiiid0gqOLz/bH9Cl6ckMAk7Ve/LIoIyk7HL3Z9+XKIcIYZYxqLvg8tvNJg0m
	 8LGGKiJ3zOhjFoZUcez/KjRZda1SHyeZWzvWEZ67bfeDTPSKsMo2nvKZZjFrUvGU2P8AM
	 sg7SARZu1iJWEGCCgU9VPBkviyDfmonHmwVxG8yxko/YU63aHB9Dx7MZpP3WDoPVmN0bn
	 BZ7h7/+96q7PAvqaPRhS+h1wGcpsNCoBVkvxr11vQEF0Spj35dk3zh6wEix+CBuWNnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797263788;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=QdKb/RaMvCtd2ZHJ7+f0ml9jcIknamxpwIQDnXmyTHI=;
	b=Gw2DtjOpCzA7PK6Tp38cDRhGAbnwy5V9JjLk9BJ8JN0t7aIzvkfMSJHKGGkug5FqyzpB
	 m9BU5f0oqayklRjSZM7HK2PYKY5U4YlZMu9q+uTONYQ3cuzjX6bnldGiWEqoS4zzjl3qe
	 UefBGdmVWZiWtl+z5tSy4h5Vfi2/3XTeXVR3h5oYhSTxAv4/CqDWNKyPIkFWBLZESMSxd
	 ZicGyrJmf0LiFisEU3oPn9nUodu2apDUko2SU8yZjTX/5JSZtydPuk9cfItZBIiZlk4xh
	 vjIdsC40tA4BWXoD50VmUQM2wrwnuhAr+uq5Dt95GkwG/F+o7hSeWDpcmgzFHXPMqCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EMxDKeDZ;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19F1F606A31D;
	Mon, 14 Dec 2026 15:56:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19F1F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EMxDKeDZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797263788; x=1828799788;
  h=from:to:cc:in-reply-to:references:subject:message-id:
   date:mime-version:content-transfer-encoding;
  bh=QdKb/RaMvCtd2ZHJ7+f0ml9jcIknamxpwIQDnXmyTHI=;
  b=EMxDKeDZAtVigUenmTWHOkJ4cesiOSz3lbzdnkj06TnYtoNmv14cKnaI
   JVsBxQOZoPtOJsxw2jogQY3OLtFMEbx8oBIAsBgZpEzMECypgH30AnJw8
   oLWPgnYDnkXyahTxw+Kc5jTmALFb2sQ8758c1yj/xvAm1KPB+pzQMyN14
   JzytsDHmHdsElinm+67txMlmX5WvH80rgfNvJ7H3rNsMy39SI6FGSSIKl
   DCA9ZuZVOVQL7MrDKsUgDg7zLJ2SoCgVDWhE4xjX/Ce7nVWoUfp3hiHFq
   3RFL+7k9SFwV7GXCjFjm/gN0D9r9nhLizoO4P5bj5qB5/wm3EWHeA1znS
   A==;
X-CSE-ConnectionGUID: ShOBz7uIS8yEergI7RoiXg==
X-CSE-MsgGUID: Po62CoNoQBC406vM260+2g==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6191153"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6191153"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 07:56:21 -0800
X-CSE-ConnectionGUID: aZt35JFOT66unnIbM/jPiQ==
X-CSE-MsgGUID: l2gWD61tRvClxeRpyWXMuw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="16879823"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.177])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 07:56:19 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: Hans de Goede <hansg@kernel.org>, Cian Ruane <cian.ruane1@gmail.com>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261026131720.9885-1-cian.ruane1@gmail.com>
References: <20261026131720.9885-1-cian.ruane1@gmail.com>
Subject: Re: [PATCH v2] platform/x86: huawei-wmi: Add keyboard backlight
 support
Message-Id: <179726377375.18303.12014128949621629028.b4-ty@b4>
Date: Mon, 14 Dec 2026 17:56:13 +0200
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

On Mon, 26 Oct 2026 14:17:20 +0100, Cian Ruane wrote:

> The HWMI interface of the HUAWEI MateBook X Pro 2020 (MACHC-WAX9)
> exposes the keyboard backlight through the \GLIV and \SLIV methods of
> the WMAA dispatcher (MFID 2, SFID 6/7), with the level in byte 2 of the
> buffer. The EC stores the level doubled, so the three levels off/low/
> high are represented as 0, 2 and 4.
> 
> Register a "platform::kbd_backlight" LED class device with a maximum
> brightness of 2 so that userspace, e.g. UPower, can control it.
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
[1/1] platform/x86: huawei-wmi: Add keyboard backlight support
      commit: 9568b9489f9d7caeda2836f002da1928d65c59c9

--
 i.

