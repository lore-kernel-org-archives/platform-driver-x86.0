Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797246596;
	b=gu5a2QZrk7MQRYsyaL/d3N6CzFk7MTDgL7vNTHRwgKtDdjeaqqujW2aRRuRGJ4K/uznK
	 XQr4r3tHWOKu7j6W21uGsl+8nmnooG+HVWm4hmGKc0U3S/hYecNoMs3tgQXQl47hddxaz
	 AHiyEvW8Om7i/0twU4EjWO2lUqt9TxIlTSV6IjmFqrH6vcx0K6NsnG8eUkYP7Zxm1jNEA
	 C32c2nkrZd16+TPtDvD6yVVtuf8uqVzsOFB9HhmuJ/U9IecOB+of6sS48sEfcSFBcYP36
	 3lI7K13N4MSaEWBuq+BoJ0qmwF9tXWISnqwCSv/K2lwD02LnZGfAcCFV1+wCaMGKL3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246596;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=1R/DcKlCuHZAMkvafLNafH0uPBhSZV34YhpkYkBjYDA=;
	b=WnUX1M1lLc9C10wDqKDMXcU5zICdmgZC4fDmFw8cy6brHtrRs/EETe80LtWN1vgR5Fsn
	 4hkV7rHlBxQywWAxfquI0FhEZggWIPiWWvgqtjyJmmoFVn3aJeh1EAgUkeqXChYRogN4C
	 nNR9ZVE2OJVhrlwf9Svseb2bANFNsAOTiII4zhMM9RvQWg2RZfYxxWPnLIpHU1BHgTjB6
	 v6TFRZ24QXFEjGXtHtEWheer8b9pf6QJ4gSxQPcX8AQFEgb8z/pDC6wdm9xsb/2Vi3cAZ
	 UVlpENTPhQqwHry08yoz6V4vdtmc9eTZTlbRlySkIQyNL4xzBAalwZIlDRcrcJkrYjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OdHJGFXu;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46211606B0C4
	for <platform-driver-x86@vger.kernel.org>; Mon, 14 Dec 2026 11:09:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46211606B0C4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OdHJGFXu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797246597; x=1828782597;
  h=from:to:cc:in-reply-to:references:subject:message-id:
   date:mime-version:content-transfer-encoding;
  bh=1R/DcKlCuHZAMkvafLNafH0uPBhSZV34YhpkYkBjYDA=;
  b=OdHJGFXufL+F665XVWzHObhbKfdzd/Wnsq9snBU8X5nWdYYuAkLPkzuM
   59boX7SD0GGRxNE8SsZXFL2+Tx0VZvSHlcIpbQAaqD/XOhz4FHfmb5/BS
   BoZI0CfdurvdPJyKCY5ZbbUK8CGBwOnVZ5COIXSM5FWtwLyP84dWjZmUC
   H/WcyMI5cUuTuqag9SXLcwS3sC0WBqGr2NlpQ7Q2O0w0JDUGfE9wVaKQz
   hq2a1lOqH1Xc/2vqqP5iOz5xymu4fJzEKz3UGjLZBV7Htz67kqfAREIiK
   oAcW/OU9lFlrzTAJCebHnLikzHyjKkQSIA/KQ0lITMH0HWTt/8na62z2z
   w==;
X-CSE-ConnectionGUID: NVcWpBAmRnuP6qFDUE78Pw==
X-CSE-MsgGUID: AXT/VSuMSLOksnqQBd51Vg==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6166296"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6166296"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 03:09:56 -0800
X-CSE-ConnectionGUID: uXvVbl6pQ+iXyPOxo+6zMw==
X-CSE-MsgGUID: RIxDdP+zRxqky0Uvxr+zpQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="17209187"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.177])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 03:09:54 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: Hans de Goede <hansg@kernel.org>, Jelle van der Waa <jelle@vdwaa.nl>
Cc: platform-driver-x86@vger.kernel.org
In-Reply-To: <20261212203507.1486482-1-jelle@vdwaa.nl>
References: <20261212203507.1486482-1-jelle@vdwaa.nl>
Subject: Re: [PATCH] platform/x86: acer-wmi-battery: Drop newline from
 force parameter description
Message-Id: <179724658891.9747.4478441618078831911.b4-ty@b4>
Date: Mon, 14 Dec 2026 13:09:48 +0200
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

On Sat, 12 Dec 2026 21:35:07 +0100, Jelle van der Waa wrote:

> modinfo appends the parameter type after the description, so the
> trailing newline moves "(bool)" onto a newline.

Thank you for your contribution, it has been applied to my local
review-ilpo-next branch. Note it will show up in the public
platform-drivers-x86/review-ilpo-next branch only once I've pushed my
local branch there, which might take a while.

FYI [if applicable to your patch], as per Linus' policy change, also
fixes are mostly routed through for-next unless the fix is for a
commit introduced in the most recent cycle or is clearly a regression
fix.

The list of commits applied:
[1/1] platform/x86: acer-wmi-battery: Drop newline from force parameter description
      commit: e7d29bd5dae0fd11330c59a09cecd17db5351625

--
 i.

