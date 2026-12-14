Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253784;
	b=B90hawqCbMTL46TIw9bcjqWJvgg3JXCzORt/IRsCv9ONWtOk8QYjl4aqX4psNw3SEu8R
	 jzmuT7vjR7VogXuS9uqetrjnq63lxhPsi4FRVz2zf2G/sKywjj4Wd9+2dmqrU6Oi3QYLm
	 AlKIRBhrZoQAwmVJEMu5vJcwDVS3HuELgPOngVYhSzJIBmQUftxv40X4beq/yBgMEnVTl
	 NKV8Ul4ArAtfuWbdRUhaeQMF4zuARsKRulNjxIS7MBTGBcCkI8XGs/Rq4xLw6FcV65b67
	 TxpjpzCCjFx/rDkRacZD6WxSnKgk1g5L4IgnKAgXDgvHTMupMfwusAYDO4hA507eLog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253784;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=b2sCUOEDW8HAAzwJE5tgE3xGyssLN/L7XW04YsHnLzc=;
	b=PERFLNDw1L7Lfnn3TOumdFtJkFmGHxTEPPzCbQUNaoMNLmuM7g8Jg0Dyxiw8bL44KzX0
	 LB4/F2h74lekbVdnx3ykVkGD4qdUHlqPXwc+Wh51p9UsuVwyqwMitZgtUCHYWc1k10y+u
	 4zfcbqZaMQ7QxxwsSP1sDch9iSkmg5cYR/YET0b+w+ZBI/O55MD2tn0JPJ1QqnG54IU90
	 1sD757Hgwt/LNwBibW+36ME8wx+PF21DbwFsNAmyDCd+k7ipgvR0Own3xZOJWzgEt8nfm
	 RLW+f0ig8t07mT32JZ/8MkheKlUfzo5j/gqqC1CN1aBL6TIaGxMSCZVUBZrkwlAV5vQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HhwNvA9U;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F060C606A31D
	for <platform-driver-x86@vger.kernel.org>; Mon, 14 Dec 2026 13:09:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F060C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HhwNvA9U
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797253784; x=1828789784;
  h=from:to:in-reply-to:references:subject:message-id:date:
   mime-version:content-transfer-encoding;
  bh=b2sCUOEDW8HAAzwJE5tgE3xGyssLN/L7XW04YsHnLzc=;
  b=HhwNvA9UeyI0zz4Zy9glqVF9929lEOEI8GIknHqUbhusAi0vgQPsItL+
   7rIUTXOWix3SR8Nk1Wv4AE3KwRd9RbCGfeX8BAtPaKNX83LhavfxeOYfp
   qAjFT0i7ZhHvhqiCgCAD/JTHBq4M8aUUuKns8rbD4OqKf26/m7w6I+i97
   wBprLTR9ajKlt4vvE7jpZo3qgyH2JRombueFbrMqvHmxNB8bSERBLqcLc
   pGF8SiEcMBJ8N4CFB5ZWmQCNfhfFP11KBGrPZXVKZWSF6Jd8PC10i8wfd
   hH2aXTmyD/L+KRIZCUAEfB866mdEJI7YZC4xltzJRpoVw75EiRfR8ObEx
   w==;
X-CSE-ConnectionGUID: Ey0k2ivrQc6YANbPW2iTLA==
X-CSE-MsgGUID: MP0raIzdQ+WUo+bD2j4Fkg==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6392865"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6392865"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 05:09:44 -0800
X-CSE-ConnectionGUID: +39JKzvWQ8eu0FYm7ZSJiw==
X-CSE-MsgGUID: IoNLkZQuSZaA1p126mxNKw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="16836961"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.177])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 05:09:41 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: Corentin Chary <corentin.chary@gmail.com>, 
 "Luke D. Jones" <luke@ljones.dev>, Denis Benato <denis.benato@linux.dev>, 
 Hans de Goede <hansg@kernel.org>, platform-driver-x86@vger.kernel.org, 
 Guanxin Li <202635561@mail.sdu.edu.cn>
In-Reply-To: <20261212133105.1299970-1-202635561@mail.sdu.edu.cn>
References: <20261212133105.1299970-1-202635561@mail.sdu.edu.cn>
Subject: Re: [PATCH] platform/x86: eeepc-laptop: Clean up rfkill on hotplug
 setup failure
Message-Id: <179725377500.11961.10709772349935548403.b4-ty@b4>
Date: Mon, 14 Dec 2026 15:09:35 +0200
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

On Sat, 12 Dec 2026 21:31:05 +0800, Guanxin Li wrote:

> When eeepc_setup_pci_hotplug() returns -ENODEV, eeepc_rfkill_init()
> still tries to register the ACPI notify handlers. It then returns
> -ENODEV without undoing those registrations or unregistering the
> rfkill devices. Probe frees the driver data, leaving any installed
> notify handler with a stale context pointer.
> 
> Run eeepc_rfkill_exit() for every error returned by eeepc_rfkill_init().
> The per-radio checks already handle -ENODEV for unsupported radios.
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
[1/1] platform/x86: eeepc-laptop: Clean up rfkill on hotplug setup failure
      commit: 53e513a98c470e91c78324b8cc632abea0990a4f

--
 i.

