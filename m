Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797638924;
	b=3qDpqRwoc1iQ0Y7V0nWcCcg03Qq+sISEHgDHmzdKofmE0XENueAICJsJN99FummGd0aA
	 FKn9pR8nli4YNJ7bX4YXED3yDQSHrh59XHHed0ysjx+vVG/FNYknvrOo3xmqJpVYRCPQS
	 /NKEgSbuLwa27HssKeV4BQhNU3LVIweuyZWFaMNNaoH4encBJgck9IMgJ4ocq7nhgw8Sn
	 tZZw7X3aFEpo3Myt/QpKmieAQzB2S7qmmCrOKNALbq2T0RNE7UGXarNlD69fpoDP70Wff
	 kbMPVKV+1m4SCwDlA208o5fetLN2ID2L6XrN2F5r8/wDRV84PlXpDgLV28dvwQQD8/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797638924;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=biMQzgAs8lRg4yrO5nKqO7DzUIDOQKsvUtyzA9EcMc0=;
	b=MaE1kvZ8fxCimTcGRXs0n1QWw9Cqi1R7khukjXO+KSles/WymzBe5fDK1ZqMjU8/bMAm
	 gEZH/XuS+hW7KOQKGcvD0cq45bP0CZ6MQLQPDkxpCqeSXOWCv6alKXL10XkGPSgcbx8fJ
	 dodMyGPkE+t1KGhLOqI+f0cU8ZlujDqhKgtHPhQB7TmNAIgiZxt0Hs4ZrcmGKE9H4Jr8G
	 lG8UzaeJBJTy4wzhUpkIgwAn/WCM+SLyE5BA+hWHEfPwAXWOBA9xjOIf0MnrMBmnehS6F
	 S+9/EFcRHpkl9bCv4/poFH9yCcDLHpJBB+zYSNkyBOBHnCnlQXi4xmtVOk8NijqiHNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Tmz2QRpy;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5204606A32E;
	Sat, 19 Dec 2026 00:08:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5204606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Tmz2QRpy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797638924; x=1829174924;
  h=from:to:cc:in-reply-to:references:subject:message-id:
   date:mime-version:content-transfer-encoding;
  bh=biMQzgAs8lRg4yrO5nKqO7DzUIDOQKsvUtyzA9EcMc0=;
  b=Tmz2QRpyscpK1zhej04w2DP9qnwl4+5y2W58iEU4Wg797lVPcvPtwiTC
   DVcJ5vfDrp+v5xvOUdGWTWonQLx1sYZzgDC8f8UITNJsFfrO73vIlYXRS
   5M1c6yKBu0DGwv0/PbSQzZxObu4jOGgYldsYuOOC6XhuREX+ISj/B3hJq
   nyGCEYhuKvuhpI79P5SEFV/WLZIv/memO++lkgtIEDtDtX9IgsldHXcxa
   a9wEZSVWW8AFEEYLdnA30eFiDgQO+zGQcvJWAteYdAwN99O/pC8ioZ2F6
   Af618UAZoX/2ni3bG1ntthxgEfogi3thN1dS+LcJOE1NxFEZyTyU+Rwc5
   w==;
X-CSE-ConnectionGUID: pmOCWubtRiiIVdQU+3VLbQ==
X-CSE-MsgGUID: ApPxDtX/SIOQZUTJLXpnLw==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6817858"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6817858"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 16:08:44 -0800
X-CSE-ConnectionGUID: HUd3N9oeQ4ux2tugoWSi3w==
X-CSE-MsgGUID: E4FZWZWvT8uFQJidquIXSw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="18159344"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.243])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 16:08:41 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: "Lee, Chun-Yi" <jlee@suse.com>, Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Kutluk_Ka=C4=9Fan_T=C3=BCrkay?= <qaghan@proton.me>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261216-phn16-73-quirks-v1-1-e48580262616@proton.me>
References: <20261216-phn16-73-quirks-v1-1-e48580262616@proton.me>
Subject: Re: [PATCH] platform/x86: acer-wmi: Add quirk for Predator
 PHN16-73
Message-Id: <179763891637.7007.2325533180660976023.b4-ty@b4>
Date: Sat, 19 Dec 2026 02:08:36 +0200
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
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.15.2

On Wed, 16 Dec 2026 19:09:12 +0300, Kutluk Kağan Türkay wrote:

> Add a DMI entry for the Acer Predator PHN16-73 to enable platform profiles,
> hwmon sensors, and PWM fan control. Reuse quirk_acer_nitro_an515_58
> since the model does not use the WMI turbo button/LED interface.
> 
> Tested on a PHN16-73 (BIOS V1.28) with platform profiles, fan/temp
> readings, and manual/auto/turbo PWM control.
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
[1/1] platform/x86: acer-wmi: Add quirk for Predator PHN16-73
      commit: 8eab37709d2ba099efab2f9bf858756d55a45dd6

--
 i.

