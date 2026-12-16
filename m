Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430666;
	b=wbjDx97TpLXuQAqiy+HCwm2TUNTVplNidUuRWtLDySZbNIZZaCp1RJAbHnaId/MbXZBz
	 2xcKb2xL8zBJWj2gwuVRPqk9sreP+KEllu/nWiYj9jTrp6Y/JEe2fFi7XUjJwf+9+TXi+
	 v7cZoHuFiH32AiwLUNJZjla+6641eFbkVNurgrikbETpwn+PC2HDfRN1GKglHdP6l1v4e
	 J7oJZQf3LZ7RezcXJXIcQidenHhZF/Flq+Baa9F5crlT0/mXtyaIxTQn4uJNcNa1SdKD3
	 sHDYU/Z/GgesnxKTKOB29CPAXCD6OREMmPoiGLz8DCXutrOQLjnQTlI2Z7olJFenJVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430666;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=Ndbs2Ksc8gc9R7kSkxIm14FYur4cYu8hl57BGgyz9e8=;
	b=N76TDqee6cp6svLrlD32cgtYaH+lOgoVFH2CmsAFgZDRSfuJQBJOoe3iHzSLGiVrVNTr
	 lc2cUc4WTJTtkvA/fb9n6sCctKRk4Hn6DS+4DIH+Z7VIVHlPPuvH83FW/8bkyoIMfAHhE
	 4bSl6u8YAv+7C6903pBu4vksKBaG0lwgyMO9HoslFjh5MwxF6/ZlYRSM2awUdbCg/0aDh
	 RwmIKsbsyeMhX6ULPeDO7OGvDWhs1h8QHR4Fp0AVuFh2Zyax1FI96gtGaN7tvSJ+JdW98
	 cYZVp2hRyox1oLbbFaykS/EPBQ1r3T9B0kcAp/sgXzhxSq9F5N3hteCcvtHhocd0BYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VXFSKbJW;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23509606A326
	for <platform-driver-x86@vger.kernel.org>; Wed, 16 Dec 2026 14:17:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23509606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VXFSKbJW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797430666; x=1828966666;
  h=from:to:cc:in-reply-to:references:subject:message-id:
   date:mime-version:content-transfer-encoding;
  bh=Ndbs2Ksc8gc9R7kSkxIm14FYur4cYu8hl57BGgyz9e8=;
  b=VXFSKbJW1mVDJh69xCIYi1wOUC2veI8Z72bpMYOcejX4+CfjwgLbi0JF
   QzDesZ+mCZhXzoME5+gpdpYxsIJ1WX5suJMLqEzfIaToTkHAiBkuHa075
   Akr0X/xK9eOJkjcDTAXkFGS1e7WytR4B46fqJcU7WMpwGeTbW++F38rcY
   9ZQDRRr8h59W4AE7dYTC/qt64EdoAoa702q9IXoNOBmeHGzRKydaEmQL1
   dhfk4ad6iCRGxQpOLQfdpJVAvRy3Q+0aC0EtwqwAz4pOTaIeOlqdyxW6d
   kB1tWL3Dbc7BcMsiTY5wPDSPavbqrHlYF9Da4E7BP2tiq38kkioxdG6Bk
   g==;
X-CSE-ConnectionGUID: U7663+87S0aa7dFLTwzPDQ==
X-CSE-MsgGUID: IxuB9ug1Q4GaYd0mEKkX3w==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6559597"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6559597"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 06:17:33 -0800
X-CSE-ConnectionGUID: PA3M2J7gQO2Wlf4CIVCPGg==
X-CSE-MsgGUID: cWkn8Br8QIC5oRBbaWIZUQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17603052"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.9])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 06:17:31 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: luzmaximilian@gmail.com, hansg@kernel.org, 
 Torra Sowmya <sowmyatorra@gmail.com>
Cc: rostedt@goodmis.org, platform-driver-x86@vger.kernel.org
In-Reply-To: <20261215083304.4438-1-sowmyatorra@gmail.com>
References: <20261215083304.4438-1-sowmyatorra@gmail.com>
Subject: Re: [PATCH] platform/surface: aggregator: Guard error-injection
 trace events
Message-Id: <179743063580.6729.2372032596214742713.b4-ty@b4>
Date: Wed, 16 Dec 2026 16:17:15 +0200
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

On Tue, 15 Dec 2026 14:03:04 +0530, Torra Sowmya wrote:

> Commit 02be44f6b5a9 ("platform/surface: aggregator: Add error injection
> capabilities") added seven packet-layer error-injection trace events
> without configuration guards, while their callers depend on
> CONFIG_SURFACE_AGGREGATOR_ERROR_INJECTION.
> 
> Move the dedicated data event class and its helper macro alongside
> these events and guard the group with the same configuration option
> to avoid generating unused code and data when error injection is
> disabled.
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
[1/1] platform/surface: aggregator: Guard error-injection trace events
      commit: 238e5520e8cc6718037e3e1cb4228877d90e65cc

--
 i.

