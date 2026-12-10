Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796905444;
	b=WBua85J+2yY/xXFknrKywCSXej2aig48mH/u3+DgxZK0+EB0Q0MH6UaxF65qQ37bj2d6
	 yaEeoLfCclBzrwg+tmO3iJhEAdaauc2ubEKU/BD/O6A3dAqjb7lXnmt2gKKJ6GzbrKWoQ
	 mqhccTidbObb5j8GChgX2v86CsUY1zxdg4rvVyk1PzG+LOvrWr1mDk8TJwyDnv+1lL6FE
	 YBj7lGsmqQGIMyyYRN2CUKq6qDn1hro80D0yaRnVht0zFuvsoukPEOisyU12lYMB8id7F
	 /J1nxJPNgV6lnT+fQgkT+i0f+ChegFYZitv7JMEr2DRQh36F9LTngL7bFI5nY+ONGWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905444;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=YqhzJfuhuN1lhhehOvFJbBo6slUtNK6N067pz+BkWQg=;
	b=DX0WoZMrKeir93CaQ2103NpNSr3MylHiSKH+J78977Z+LJ5IL2nYIVJMYfgpzSc+Yu78
	 TjaF1KNe53ls2cIMa64RgVPfvtzsTOvXC7qdhIqDwQTb5mppspgzXcJGYhisScxUjLz6p
	 3UfCC9A4UzwuXRrxSgNzrwxGNCdLdKync8Eo6Z1KDsE/CLwwv8FIKWCRe/rl1NyuOjeYi
	 vp5IDLN7hwHbYQXL0be6gTrVmvGvpYfttGWOcMIoegpSfqN0+H/5S4INlJmzq+ktZG/kf
	 LBP6zQof/gOAIkD1wVelQ6FHUcuRx2LtBZ5IUSRw42WeB0nfPu8zDnJTPnmaJ+1OCwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nStqShLu;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18069606A31A;
	Thu, 10 Dec 2026 12:24:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18069606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nStqShLu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796905444; x=1828441444;
  h=from:to:cc:in-reply-to:references:subject:message-id:
   date:mime-version:content-transfer-encoding;
  bh=YqhzJfuhuN1lhhehOvFJbBo6slUtNK6N067pz+BkWQg=;
  b=nStqShLuvacW+wqxumnmucWwrD2BrYCt54qCy/blRPzc6xu3jHU+ya/5
   v/0jlLG7II6qRX+n2OLakHH6yLFolrkoI02wAb4tG2IGwfz8THM62N8tU
   dOHT13lnMMfzijGpQvE4Ty9tUoSoc6zyH/+n/zdZaiQNwBaMUuFUFbTou
   9Nfn7IWOW0ppIHHler4nNl/UPSrmMc0UPC/ygBIQe+RY1REOD2J6czpVJ
   JJ4dQEwPoQMBdtvPiODhFr+7IXvIGKQgZQ+6nNPil92ggKB7nzpfbQArC
   lu8It2h6uEd/tFDeNPulwQ3uZXKx/KRtFn9IjnJfIhaG/vliRCeOdKSpu
   A==;
X-CSE-ConnectionGUID: ZhLe4yHdRTKuUTV6by3AuQ==
X-CSE-MsgGUID: HAGs0TZpQsKzj0V9iBH8Yg==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5884752"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5884752"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 04:24:03 -0800
X-CSE-ConnectionGUID: xltXwKRxSV+SncYIh7iMDA==
X-CSE-MsgGUID: 9ThMmh5KQ0Slrpze2g80vw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15594995"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.17])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 04:24:00 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: Corentin Chary <corentin.chary@gmail.com>, 
 "Luke D. Jones" <luke@ljones.dev>, Denis Benato <denis.benato@linux.dev>, 
 Slava Birin <slavabirin1@yandex.ru>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Hans de Goede <hansg@kernel.org>
In-Reply-To: <20261208-for-next-v1-1-f1e8df2df195@yandex.ru>
References: <20261208-for-next-v1-1-f1e8df2df195@yandex.ru>
Subject: Re: [PATCH] platform/asus: asus-wmi: Restore mic-mute LED state
 after resume
Message-Id: <179690543477.7055.18390377316417094504.b4-ty@b4>
Date: Thu, 10 Dec 2026 14:23:54 +0200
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

On Tue, 08 Dec 2026 11:14:40 +0300, Slava Birin wrote:

> On the ASUS Vivobook 15 M1502YA the firmware turns the mic-mute LED off
> across hibernation. After resume the microphone is still muted and the
> LED class device still reports brightness 1, but the physical LED stays
> off until the mute state is toggled again, so it no longer reflects the
> actual mute state.
> 
> Set LED_CORE_SUSPENDRESUME on the mic-mute LED so the LED core turns it
> off on suspend and re-applies the cached brightness through
> micmute_led_set() on resume. The Lenovo WMI hotkey utilities driver
> does the same for its audio-micmute LED.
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
[1/1] platform/asus: asus-wmi: Restore mic-mute LED state after resume
      commit: 562fc7c147fa236ae34b529d5abede62a0f0690c

--
 i.

