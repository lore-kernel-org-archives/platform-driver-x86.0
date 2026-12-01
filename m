Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796136606;
	b=3WOVmxV/bdbc2KyLH65Q4nawquOqQsjnZ3CcKZLs5qoJlP1BsIEUjelwd35loAzAuP5X
	 uya5w6K5Lo3XOwcajySXr0V+V1O79j7lcITqfPZsOM3EDprb5imc/fTkc2GElWOnMC1ok
	 8znar2sKB2TwX3SchKTr1ROPLfTSIZ9d4J0NUPWKeuhzxc3ocYlTQzuYBBqQ+KIIuKCvz
	 n7Go5A04XK4FGkAYw5KqMMVkADdhvZwHUrF1kmSZkoFIQwetLpw/NzE4+G0bR3AyXVsGr
	 f7AEukZy/eJb/8Dtx2yAMnKbAWGiTrO3AiF7w/h/A+hkdtCRh5RfhfdyWn63yDrQE3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796136606;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=Dj0L94iVnCgocjCdD4U4oVJXTqe/m5vgJe7/O6Z+VzE=;
	b=Z8UbcEYQbaPJQIObD3iSzdEFstz0teI0VNyiXmS68P5ED5FzKrblFkoEAQI1EmHbL3X1
	 IZ73sENAcT7Tv0Tf94sADulvlIKoWbDM03N1z4N7B4iYcq/JQvZYNaqxzRNd9nLeQrfmj
	 I0xJEnLuJwA9m5GVRcTXCI/roiGZqH/59wOkDcx0Tdj/xXFIg7WtOlk6mSsaSl+MMqbZX
	 lzVkS/fuxHgq7c/PpIfUQ0I0h/4FCRXUp504Bi3EvMH7pOnLscb0pEF0DJ2nNQL8pk+P4
	 x6TfXsU4FH0XS2ZKq/yMVT5zT/xQeteRn2w/7FRtqRfLtByeZ5BTPUxQnYkt8z0IYjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Vp+smIVe;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 678F0606A33A;
	Tue,  1 Dec 2026 14:50:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 678F0606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Vp+smIVe
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796136606; x=1827672606;
  h=from:to:cc:in-reply-to:references:subject:message-id:
   date:mime-version:content-transfer-encoding;
  bh=Dj0L94iVnCgocjCdD4U4oVJXTqe/m5vgJe7/O6Z+VzE=;
  b=Vp+smIVeGcEInF/elRrVz1b/xrf9J1ZNAfc3zE0Zq/b69EnBlHys2Q2/
   1NmAHpFwfE77RfDNtom8ps/OZRqvV8K6dvqLNmEkBfo0xKqOhnCPgL9xw
   EeIl3Cnp/uSG6CkAQjszE39T0fQClRI6c3Z6JyMAP22Oe1ECdMgylR9BU
   wCUb+vpWinHIJCdlLL4aEravCvpfljsKDFF6hlV6Grmcl5rh6dkkHWN+y
   NiipTp/b43IrdIup1b2mtrCmX47xo60uCDRhY3lxxCWVb7N6i4W0uaZQS
   6/rn/ZsLVfV3vatILKZY4NlTUKRw6KF0habBTMjH+8cSG5IfJH63ri2cT
   Q==;
X-CSE-ConnectionGUID: 9/gyRfjEQiePvPmdXCiH3A==
X-CSE-MsgGUID: w7iQDb14S6GoOwQSdZKNGA==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5058831"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="5058831"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 06:50:06 -0800
X-CSE-ConnectionGUID: EBUgBSFLTOGKkrTZU063ew==
X-CSE-MsgGUID: qd/2KlGaQimaAI6VoAb5WQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="13201642"
Received: from pgcooper-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.21])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 06:50:04 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: hansg@kernel.org, Artem Novak <artem122novak@gmail.com>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261127043245.132189-1-artem122novak@gmail.com>
References: <20261127043245.132189-1-artem122novak@gmail.com>
Subject: Re: [PATCH 1/2] platform/x86: intel_ips: remove trailing
 whitespace
Message-Id: <179613659891.15932.125122553270821584.b4-ty@b4>
Date: Tue, 01 Dec 2026 16:49:58 +0200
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

On Thu, 26 Nov 2026 22:32:44 -0600, Artem Novak wrote:

> Remove the trailing whitespace from the comment in
> update_turbo_limits().

Thank you for your contribution, it has been applied to my local
review-ilpo-next branch. Note it will show up in the public
platform-drivers-x86/review-ilpo-next branch only once I've pushed my
local branch there, which might take a while.

FYI [if applicable to your patch], as per Linus' policy change, also
fixes are mostly routed through for-next unless the fix is for a
commit introduced in the most recent cycle or is clearly a regression
fix.

The list of commits applied:
[1/2] platform/x86: intel_ips: remove trailing whitespace
      commit: b72c359abd1e8fc14bc85ee1f12628006cd60ba0
[2/2] platform/x86: mxm-wmi: remove trailing whitespace
      (no commit info)

--
 i.

