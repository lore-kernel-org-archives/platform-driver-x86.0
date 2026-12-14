Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797246614;
	b=j7/art2Hha0gP90O0fec/4RbUfK16rWU/PTG4gRU5n8ItPzovr+kbf5UQt+3049nLHs3
	 5FrbcC8Fc7kPjYnxHbkuy5PiLikdSTQBbsdLA/8bJD6zXgACicqOErHljPk5k1NCsMnPT
	 kZlIZbznMUMMVomNfIRtkGS06oBbcm3+Oetc2z7ftU5EcqX6Oj/ppvl/KJa8acXQnHIb/
	 9W7M3ts+OSZ9qUtE1pdJ3CRzestBnTXhohRYgTKMnSmYsjRo0xZgO2KUXJYhx40Cb9BVH
	 OHT+Kgaeb24Ty+by1xXgckHlc3UObjKNzTJWTkCLjtSjpRayc5x1GeJXphIM7NC0N4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246614;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=0ur2w0+pUQ9nRvbtCbyHmDsb83d6dXLbxOe5icweo6k=;
	b=GqNPzbWp4ZNHtpg7M9QzjUI4skJKP5pLvjvI8+RW1BQOCpuueKprZDryOn7AhPzdIZXr
	 LbqS94Jv3ROK5LzQJiteCKq7+iEhi610kRF+s84P5szNxl6QU3M8un42VT5cpoTnd4SJJ
	 3pgsiV28w9iIerWUy828khqxUaMT6Z3QBKpVgHIX1b+tvZ8dK9ErXzVNJpPaH4LZ8UnXX
	 Pz6n7/efMW7KeABk+UOsNMQAPHx0T7By5UynH0TUC4cLyYHNW0kOKKTtShrzmUEFUxmC0
	 SFbEJy3XfQnmAojLVQ9oLyzS8o4n9rehSZOuUJ/vHjxSGPLonlOlvuQKbimx2bxssQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="HM/QZfMb";
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5917606A68B;
	Mon, 14 Dec 2026 11:10:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5917606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HM/QZfMb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797246614; x=1828782614;
  h=from:to:cc:in-reply-to:references:subject:message-id:
   date:mime-version:content-transfer-encoding;
  bh=0ur2w0+pUQ9nRvbtCbyHmDsb83d6dXLbxOe5icweo6k=;
  b=HM/QZfMbQbXDHhC2UI51QhMCnChm+gr19/xhRNb2+jPawFDE4NuxZcz3
   6U6ny3BFulKdod/u5Tf+gh1qsquDR7H0dxx/Xfl19KvDm6jhV1T9QSfAY
   EoyNpRc+uuRMOYPOpwzJUJNpHH5wb14FTn5+hB31Ij72l7QKYqleX0HOC
   m/tWMnT1EGZ2nn2YTwD8NlmcVolXfBgpNnxkfIyxWsLLyUpbAC/SLFVdH
   jHxdMTN2f7zyBYnV6PRZGiNwnxVLQ9se+kHBCm+TF++sJBlypxaO1BqSA
   IYm2T65NkDMn5iGesq6NaORj6OxCYRA0OtoEo0K2A6JMH1gqzLlFxABdP
   g==;
X-CSE-ConnectionGUID: h1BkBMcES5mtLAb70VHaqw==
X-CSE-MsgGUID: qxNbWr7TTnW21/543v+j/w==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6166310"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6166310"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 03:10:13 -0800
X-CSE-ConnectionGUID: Z9JSvcCtTFeD9qMvDkWkSg==
X-CSE-MsgGUID: Q4+AbdfdQDyGTIBr+NnHsw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="17209311"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.177])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 03:10:11 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: Corentin Chary <corentin.chary@gmail.com>, 
 "Luke D . Jones" <luke@ljones.dev>, Denis Benato <denis.benato@linux.dev>, 
 Hans de Goede <hansg@kernel.org>, Fedor Rodichev <fedorrodicev@gmail.com>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261212182323.894024-1-fedorrodicev@gmail.com>
References: <20261212182323.894024-1-fedorrodicev@gmail.com>
Subject: Re: [PATCH] platform/asus: asus-armoury: add power limits quirk
 for FX707VV
Message-Id: <179724660225.9747.1389727032974544615.b4-ty@b4>
Date: Mon, 14 Dec 2026 13:10:02 +0200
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

On Sat, 12 Dec 2026 21:23:23 +0300, Fedor Rodichev wrote:

> Add a power limits quirk entry for the ASUS TUF Gaming F17 FX707VV
> (Intel Core i7-13620H, NVIDIA GeForce RTX 4060 Laptop GPU).
> 
> Without this entry the driver logs "No matching power limits found for
> this system" and reading the PPT and NVIDIA power attributes returns
> -ENODEV.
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
[1/1] platform/asus: asus-armoury: add power limits quirk for FX707VV
      commit: 630821e38034eabfae9fb666cacbf71de1778922

--
 i.

