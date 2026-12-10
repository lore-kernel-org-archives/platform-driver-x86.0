Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796905392;
	b=GsvmGowEpWxHxYjMUZ5kWVpwK2JOPOpBGNxkToQPJ2PjItwRDlGDZypUrCBwrH/R5CC1
	 18Au2Cc/tOm0pePdRFXGJfdR+WwMv6xqrQao5DX+i0MpkYo0DnDw+IqjhkX0pCRAD5x5U
	 vFRH52QnrDmJsQsFP2cQxzng/7jxXsZhigdeMIl/kCPDX51xGARKhCzTEi7J0B4PCkJAe
	 CJ+wM76jrm3wuVdtjveZO41DX2Mt0A9KAUtDeT8cvHv/7aUAs/vn0ovEFnDgfB8Aqter+
	 92ltt0lvRmUYZFdlkvwbkOoQv6F9DZ06lbZrCtYzj9Ti97WBTyDPEoXVNDIWVOlVJiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905392;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=s9CvJnmlT0Z60Mai3FsfHKuzQc7FxZ6vSiR+9llhTOU=;
	b=1aTf3U7j21f8eBUIVKzPGpcLU0P4bBpkiF2ViSAC7bqy7JDEYMrbmLweWf4y/yTPWr9+
	 wheK8E/e4qfkoZU9VuClRbPrfZ2/2GieEDxopTjjOqCl3MfWptILESRCLtzn8axg8Bt0W
	 d2dLTouFXgkrTPHbQSw2zxhWdQoc6XtLmx9eQVk7jdDEUsCz3h8OS37BS7wPZ9lHZS7vO
	 JfWaNCdnlcHO74FUz3FfbWbEMpTSIc75rwJH3FYNi/SrSPiDM42kM2lP8mhF+oUUMPlrP
	 5JsFTSfH9VoSerx9k3UbESxVZOCbJIlPHjm6N6Bh+iM0XJ2IZEh4Or7aBlSu8wgg3BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iuzd+2M4;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57301606A336;
	Thu, 10 Dec 2026 12:23:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57301606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iuzd+2M4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796905392; x=1828441392;
  h=from:to:cc:in-reply-to:references:subject:message-id:
   date:mime-version:content-transfer-encoding;
  bh=s9CvJnmlT0Z60Mai3FsfHKuzQc7FxZ6vSiR+9llhTOU=;
  b=iuzd+2M4v9pHoFAvjnnADkz7pZYhsQSbou5YeSVQuFhLZkHU1ybM2R5Y
   q7t7hti+nmqF1pkyPxeyq3EPB7jZjwNyZOJaOyjvi+/hpn7yR7TKFO7Gc
   paIbgYGzTDc/TYQGrGOiPO6g9xgcqSdeBN7/DbmJ7AOF2WH/eir3sMc0c
   gGH8t442KnDR5jbt9f5jkv4bg7domP6ejpMtlhGNCT0LmNL/R/ADVL4qF
   S4g80nesbxSAfR6AcedrNNr2Xt9bwoi0rj/8DPyGvV+QJ7vXUDPQ8Q7MD
   0ePsHZDD8do6lvsNfmRV1TSsYWcmAwjFS/ISlYkqaBAdPHr6Z/FBcdoay
   Q==;
X-CSE-ConnectionGUID: D04V2GkDSW+bBrxcQiDusw==
X-CSE-MsgGUID: CT476/VeTCuvzZTGAidd2A==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5821778"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5821778"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 04:23:12 -0800
X-CSE-ConnectionGUID: 2MoJyI4aTJ66E/6+Gxo1tw==
X-CSE-MsgGUID: F8v8wXulQAqaceVtA0pwqA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15369431"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.17])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 04:23:08 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: Ike Panhc <ikepanhc@gmail.com>, 
 Mark Pearson <mpearson-lenovo@squebb.ca>, 
 "Derek J. Clark" <derekjohn.clark@gmail.com>, 
 Hans de Goede <hansg@kernel.org>, Rong Zhang <i@rong.moe>
Cc: Punnay Sharma <punnaysharma805@gmail.com>, Artem <temmi556@mail.ru>, 
 Arnav Kapoor <kapoorarnav43@gmail.com>, platform-driver-x86@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261205-ideapad-refine-kblc-v1-1-21a42513cae2@rong.moe>
References: <20261205-ideapad-refine-kblc-v1-1-21a42513cae2@rong.moe>
Subject: Re: [PATCH] platform/x86: ideapad-laptop: Unify keyboard backlight
 handling
Message-Id: <179690538186.7055.11790115102342136564.b4-ty@b4>
Date: Thu, 10 Dec 2026 14:23:01 +0200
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

On Sat, 05 Dec 2026 03:41:46 +0800, Rong Zhang wrote:

> There are multiple ACPI methods controlling the keyboard backlight:
> HALS/SALS and KBLC. The former pair are legacy ones, while the latter is
> present on modern models. Their divergences lead to inconvenience and
> scattered code snippets.
> 
> Collect most KBLC code snippets together into a new helper method called
> ideapad_kbd_bl_kblc(). HALS/SALS ones are collected into
> ideapad_kbd_bl_legacy(), which is called by the former to simulate KBLC.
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
[1/1] platform/x86: ideapad-laptop: Unify keyboard backlight handling
      commit: 0a122f7d299f38388ffaeb784617aeee2c242149

--
 i.

