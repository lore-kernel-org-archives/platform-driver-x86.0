Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796905417;
	b=yZQLPELx2xCU/e6bnBkxdn0zFrXyGM80U9oEHa8+QxfOOi7JLcbBNItwo0FacDcU5DSU
	 VseTOOA68FOWg7M6IOM8m4Rsm/QOzbN6A9I2srAih7zZfBLNL8+nzuMz4rHWR2YwxHVzV
	 YqxFXsNWLWssVdb536dNKpBFtSfe2C0C2bN4/nvXc38GzgHpsJ5QdxSrT1GIpMhnTAn7D
	 9RrG4JZN6h5x/Yt1gtRFYZyRVLHxXnSkKIOar1ooIO2DdhIUX6JKrchP5gOExGDjqZsMK
	 fkzzkmDGrDZfnxjp0S+tvvZgRkDljkJI672Id+3jPvODb03SpVvbpa+zu/2IJsPZ2bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905417;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=4mnjvyozJmCJqG8uoF3dxjA40wI40v+ninJotSUokLo=;
	b=rkCySJM6Vb+M7107liGKaQ03TBJ0DSv7TIklZ4cA9Stg8l61xztLa/x+rdoh3aBILlkx
	 lxZGu5eJA8qtnFUMb3oL7lo5v460I6RoowgLLBa80GXnBJV7aH8V14DGJr8TwAOGwTxEP
	 3lpIoFyTyipSOwn7G38Ece5SiEsJRSJ2hVn+V212Hy25yCh7C64cScswqSN0lwjGniBOG
	 nfGtj1mWEqe2eL95UE/bP5tXJuFXx9FKKFmHxT2kkGiDLuYDSVCEkV6VBfIpx8SvB1ipt
	 YdAY4UfnhePZ0OzoM/E0PhNIatBD3m313XlFa1em1pujGuWMQCOQqvXNmwKlIz/41eA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WWSx0vNl;
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44C7D606A31A
	for <platform-driver-x86@vger.kernel.org>; Thu, 10 Dec 2026 12:23:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44C7D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WWSx0vNl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796905418; x=1828441418;
  h=from:to:cc:in-reply-to:references:subject:message-id:
   date:mime-version:content-transfer-encoding;
  bh=4mnjvyozJmCJqG8uoF3dxjA40wI40v+ninJotSUokLo=;
  b=WWSx0vNlfeCwHbQejZKqMjstrZOmxoqE6tZGOpo4utBau8DrbF9Aalcx
   3IQOczBOCru6aUxF7U/DTWbFWzqqFDkmdyBC95UqsalKu1ynXYdmBG2IF
   KIFuR54/+9TScEMlc/7I3WgawW/UjrdSdotQmkJwwFzDo1HFfNJxaE3Mp
   K0ARr3FL6ctB/Zfq7MoTKDCrVMQ5QIvDbT+y5QW1aCQcVj46etTFNlRkn
   T2EuBpEX2tTVLVsJ4SkP2PG/4aXZbpqehkoXs1NzAocuxXYcnkab1bpSH
   xwW0gIwbVk4B8np+dPgZqGfujdrJQGOokon3sPKh9fgXzU2tyiI6YW0Js
   g==;
X-CSE-ConnectionGUID: 66MINlaLTyGafh4d+2dk2w==
X-CSE-MsgGUID: vdg6NKcZRoGfHmrxKqQghg==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5976873"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5976873"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 04:23:37 -0800
X-CSE-ConnectionGUID: 1iq5K1kyTnuVgCT4ijZ32g==
X-CSE-MsgGUID: P7PImY+jTMuGkBmxCde/Zw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="7058652"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.17])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 04:22:28 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: Corentin Chary <corentin.chary@gmail.com>, 
 "Luke D . Jones" <luke@ljones.dev>, Denis Benato <denis.benato@linux.dev>, 
 Martin Szathmari <martin.szathmari@gmail.com>
Cc: Hans de Goede <hansg@kernel.org>, platform-driver-x86@vger.kernel.org
In-Reply-To: <20261122171818.9948-1-martin.szathmari@gmail.com>
References: <20261122171818.9948-1-martin.szathmari@gmail.com>
Subject: Re: [PATCH v3] platform/asus: asus-wmi: Add quirk for on/off-only
 keyboard backlight
Message-Id: <179690533453.7055.18233887731335154384.b4-ty@b4>
Date: Thu, 10 Dec 2026 14:22:14 +0200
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

On Sun, 22 Nov 2026 18:18:18 +0100, Martin Szathmari wrote:

> asus-wmi always registers asus::kbd_backlight with max_brightness = 3
> (ASUS_EV_MAX_BRIGHTNESS). On the ASUS ExpertBook B7402FEA the keyboard
> backlight only supports two states: levels 1, 2 and 3 all produce the
> same, full brightness. Userspace therefore shows a 4-step control where
> the top three steps are identical, and the backlight hotkey cycles
> through steps that visibly do nothing.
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
[1/1] platform/asus: asus-wmi: Add quirk for on/off-only keyboard backlight
      commit: 46f97e59c811444d43fc3d9a232ef06e5c469bc5

--
 i.

