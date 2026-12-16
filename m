Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430637;
	b=mfV4utfCUPb+L309peLAKYKSnBcjlfKe3/MXBonBIWM5dVas7zXOsmb2YvQF3DwU1f4/
	 k0z5E1fThcQuAwY2ZJY2zZry3C1xn4huRUrvuSwYkmh9A4aZOyoU6CygaTA17kJkHGWAP
	 gX4hPbdQzsiYefhGuZuouJZhMXbc0qSTX6XMEDu0icl0RmMcArgAZO2RQRpKYfGLJc70O
	 nEuibRAuf5WUjmksHtnVDCOV8Ueiizlftt4kaV3rlJqNoSbu+DIonaYotUutweXnta8mz
	 4C3ph41A9+IYTpQ8OA1ZXzT9vr5iQ9Cdz4TxrhYPKXp/bLN5DZquECIE7JwaEkJGghQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430637;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=iEP66eqp5Y3eg1Ur9w73TN65va5vjitl8KEio9Dpogw=;
	b=rwDzB4qXoFLQiVlf7VTVDl7Z7kfqYddJBmivlA3I5QGDwu5wa1GOifIxpr98WwFO/H7Z
	 pbSznW+/tg299/WJG4Cwey1KfHiG5etc0rub6W7nmhsMYeOv47jKQtkwtT4D49Ywuy+o0
	 4pEX76nQvgQdpT1I+0aUCXtVFRILFnfqTFYu2BU67gJrnejrZLDhiA9X/GNcyLSl+ZDBH
	 pFwNNYBExbpZ8qHZ3fPCLLRiLKvAUEqi4khOZ3QK2+mY9sbowGsOYYB39BtUrZMd05sxx
	 Ql/IiIjqfsHKtz0MjSSnNWgqESXYnCWsA3y9gRFtdfeB0Xlj2E2WnvKGFkU5fZW4g/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=h8YDVcXu;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B37E9606A321;
	Wed, 16 Dec 2026 14:17:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B37E9606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=h8YDVcXu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797430636; x=1828966636;
  h=from:to:cc:in-reply-to:references:subject:message-id:
   date:mime-version:content-transfer-encoding;
  bh=yqp5ILMO+2JfFrEkDuR3nGG1GwCy1hu6S6xVE22MXa8=;
  b=h8YDVcXuRDqeJplHtOUfYzt7TLADFp9e49GSfbIcI478C3KthBarqGlC
   3zXTKyQKYr0egR3o2WxTNB62h9Sx+vgJGbDkZcAU6rFA+9yTQwvUAIfRT
   FbL8dbtYyDj7Lsw8dWHoQG/iKPI43byVRiPFi3mVhBb2BzIxqnCbKU0ej
   4sz2m8PyIx84gyf3baAhq/zgvuTHEx6qcKREIHQO0vnKAnXvLEOFrc3pt
   LyMSJ2pWGmc8ZODeV9o7CCbh6VIzk98YnvrKrSCZczLVo+HTavR0kfUQg
   n4vf+SqREa2l08YyAslUueJyJjLYiKH068uucIzCho2DkMaF1kUMp3ZrM
   A==;
X-CSE-ConnectionGUID: 7UyLGpWMRce7oNurpp22VQ==
X-CSE-MsgGUID: h6Jt+jKxSAmZh8l8Ywx2NA==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="154325"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="154325"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 06:17:16 -0800
X-CSE-ConnectionGUID: o8+JgY7WQYmKJCa/pRBDKw==
X-CSE-MsgGUID: lx0fO39iQxiisSLFoRGc9w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17304247"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.9])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 06:17:12 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: Tom Hu <huxiaoying@kylinos.cn>
Cc: Rong Zhang <i@rong.moe>, Mark Pearson <mpearson-lenovo@squebb.ca>, 
 Henrique de Moraes Holschuh <hmh@hmh.eng.br>, 
 "Derek J . Clark" <derekjohn.clark@gmail.com>, 
 Hans de Goede <hansg@kernel.org>, platform-driver-x86@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261215011754.1036533-1-huxiaoying@kylinos.cn>
References: <20261215011754.1036533-1-huxiaoying@kylinos.cn>
Subject: Re: [PATCH v6 0/2] platform/x86: thinkpad_acpi: Fix charge
 threshold handling
Message-Id: <179743062753.6729.12907178177363092628.b4-ty@b4>
Date: Wed, 16 Dec 2026 16:17:07 +0200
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

On Tue, 15 Dec 2026 09:17:52 +0800, Tom Hu wrote:

> This series fixes two issues in the thinkpad_acpi battery charge
> threshold handling.
> 
> Patch 1 moves the cached charge_stop update after the EC has accepted
> the new value, so a failed ACPI call no longer leaves the cache and the
> hardware out of sync.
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
[1/2] platform/x86: thinkpad_acpi: Update charge_stop only after it was applied
      commit: 59619a46f2d7635a9f6f588fce5785bdd81dc8c4
[2/2] platform/x86: thinkpad_acpi: Default charge_stop to 100 when unsupported
      commit: 798ab5088621c82648e0d0dc5de29ca7e8653b88

--
 i.

