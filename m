Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430613;
	b=ASQ/rfNMlmzWL6R9Wg3bHXVLhTjAkIjvgaIEkW8WmldPVBviYTY6P9iyJxmD+HVL4qpJ
	 URckcLL0TOdRuqOns6AqmV3l5fH+xXsjf085V2dgmxYakYHAQuWVuZedz0hid/bHJZTRL
	 RaExFYd4U8qly2ito3/7jIoIDGf3ETlcuh8d22RP7Bxgdssx8fenRTjwWHBZFjaKyXXv7
	 uDf/4gCrF75MEKYfU6hW6OVFgoUkktH4JeofputHj86Fx1wmC3uzsK3AFoW0pEACVfbE5
	 58/rGRafhFo1zf5zJYijtz/DBw2/CA88vrexSzUFECCGYGcQm9vJOSkceSEievncEyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430613;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=wo8Knre+nclqqzX621FkeDtCGhZFGy8edUOguq3qcz0=;
	b=tmhi4BKZAubSZvyazmKJyU8L3PEQcjyn2G3hufmjaB/a7YujWmWmIygQDGi6GzrNSu2r
	 J5ivUgVwRqPrMFZ0mYuFFF6BSIKr3V8DBrbFPIHEqpwK3wShyAOptchw7uxVvRqDowA3g
	 f/WQDoJcaOgZMvjTNi5VH0OocBgV4XAwm3ELqOdbOfjIBZV81Fo6gPsqi4pTkfU4+BvUG
	 OyuPAykBsOXsnNiGVPzRIryic8f71UqZFQJgdqWl2oFHiuQ/ZyFSdCeN/VHd+LpbE1avX
	 Cympv+3r7MhFwaZLzvH6Wcx8MpT8WcCo9/NMqq9fPcmz+AOksztGr8toEwyMrgVnYhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kbhL9qWB;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7579A606A322;
	Wed, 16 Dec 2026 14:16:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7579A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kbhL9qWB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797430614; x=1828966614;
  h=from:to:cc:in-reply-to:references:subject:message-id:
   date:mime-version:content-transfer-encoding;
  bh=8IY70UIpTfAwjzSS0+2r08aMkS3qlENxQUxS2k97dRY=;
  b=kbhL9qWB0V53+tglB5djN7wsAVAJaUN76vObstXCo5yAxWHJoXCwX6wE
   uXfwCJrpml+Sp2cR8tI7FSIDpO16XMZObGUBpBjzath8xBO9kYPQDzYtm
   NS9akwqxTlm5+h+dZsFYkl54PL5Pl3BfuyQ492jAOOicWhPqXadTNvnz/
   4/9IFtGxDs8mZtQsuCOOhPXvd5hWNjx205RCamLLmPpygSmAJ2KS2/koa
   mWxxeSYs6obc9xNSRmR8EfmqOU5bX+EEhocWK/Nu+1OGClzOBomfux9pV
   sN+I+vK3aPFpgbYgizVlUM1PwnldHdaabCkvA5+yfQa+SnQZVbv7FYrqC
   A==;
X-CSE-ConnectionGUID: CGS8N3T2QNS2M1WWqGIo/Q==
X-CSE-MsgGUID: iU08juyYTz+SDPXWPV69LA==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="722178"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="722178"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 06:16:53 -0800
X-CSE-ConnectionGUID: sAYqAypqTPugAE3a4Ur7nA==
X-CSE-MsgGUID: 8swzStcWS06dvYhzV0/iPQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17148202"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.9])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 06:16:50 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: Pengyu Luo <mitltlatltl@gmail.com>, Hans de Goede <hansg@kernel.org>, 
 Lee Youngjoon <getfeus@gmail.com>
Cc: Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
 platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <179726664516.526.4039515463281815110.gaokun-ec-v3@gmail.com>
References: <179726664516.526.4039515463281815110.gaokun-ec-v3@gmail.com>
Subject: Re: [PATCH v3] platform: arm64: huawei-gaokun-ec: Reject short I2C
 transfers
Message-Id: <179743060538.6729.17805949779305489961.b4-ty@b4>
Date: Wed, 16 Dec 2026 16:16:45 +0200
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

On Tue, 15 Dec 2026 01:44:06 +0900, Lee Youngjoon wrote:

> gaokun_ec_request() issues a write followed by a read. If
> i2c_transfer() completes zero messages, the helper logs a transfer
> error but returns zero to its caller. If it completes just the write,
> the helper returns one without having received a firmware status byte.
> 
> Return -EIO for a non-negative short count. Preserve the adapter's
> negative errno, the EC status on a complete transfer, and the delay
> before releasing the transaction lock.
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
[1/1] platform: arm64: huawei-gaokun-ec: Reject short I2C transfers
      commit: 3cb1dc4f0c3e71e200863661b0477ebb9411ea78

--
 i.

