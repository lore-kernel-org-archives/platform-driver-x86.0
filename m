Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432298;
	b=Q+Kkh3ZY2RXKSlx8cLw3iEs6GDbcUTAvFG4uIuxb24tH+Kx7zUYAD+XT/Ss2Xo84Z4iW
	 ulQIraE7L9Nbrlipy43xWYNhury7XubSsHFZ3WUrKAUvCVdWowBDk0lxUqS+wwQHFkp3S
	 lkkcHIAlDBR87b7N16C9HoFJPxm+WefKf/AWiO7h0OaPrqkeLoPIGZDxbyWDgZvGm2fci
	 CBb/52mzlbktIuna/kORtl31G7SPpY4FtdONA9ckehUIl3vDREBGabI0dq7Ro+vVt4LVz
	 UDsM9IKCjDbscbVqsAsXnGmHKUrI9hSDDVNDbvoIL9RWVQtljWQRS2oZCIIjyie5nSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432298;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=Xl3N2KYCppDt+Nny29aYR1D2ovZ75iliHyx/eOSHhPE=;
	b=fjXgZBaC4HEc8CZ+CJjcUeaIj/svd510e8AhUv7cbcS9CHbir42BIZLPQsoM/Durn+W5
	 naefo5nkSJvhJIWDb6gJh+tA10pZGsCwyum0NjvAFMNYCejG7h3gU/c2d7Oah8u1M42Dr
	 LtWMMenXzGs4HQ9XbzST6RKH9BCYRse0DYcqundqG5xNVsa7UKafIrQiUL2bOdPt+s9oX
	 O97D2ZVKQzlhAoVN6yh4tt6jjkvHEpjNkwPbejGi7omhDoI/g/+8yl5yqupGUuay6BHsa
	 vng5sp5Mj9bk8KbMg2a/B4tHBZtL2dHlrw3MmfR7WzXcgLT4Tk0qGEB/zpX9yL2MkKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=coyzhXbI;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9096F606A31D;
	Wed, 16 Dec 2026 14:44:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9096F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=coyzhXbI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797432297; x=1828968297;
  h=from:to:cc:in-reply-to:references:subject:message-id:
   date:mime-version:content-transfer-encoding;
  bh=Xl3N2KYCppDt+Nny29aYR1D2ovZ75iliHyx/eOSHhPE=;
  b=coyzhXbI+2reVKjfYIfNELpT+stTmQfoi0f1Uupk85yQaXpJfqoBqmnS
   VbOBfOc0mKICnK9pitfFUNDC2qo5sFqIE9htbL7APcLcdpFGZ0CamQZc1
   AsOeVUOMg76o2BHQpsPfYcMM4eXzDJ3Y1qB8VmEqe8ktHHugIRTkEzHh5
   68tB0Ru7B5lz8jZYA9onfAhLb7Jt4ugNlnJ5FrCzJRitvUI/VtzJfU8ie
   0erf+FeCQ5lioBo8YjLmMAcg1F+4jnufuLdSgrOsu2Q5GsXYCbmw5kCL+
   ODRoojLRwGma+iCBkibAbSPB/amchhW/Gd8UxGjJB2DxbnT4FKFG9DoYR
   A==;
X-CSE-ConnectionGUID: yFrVLLCOToqp6RvWCdm82Q==
X-CSE-MsgGUID: 1ZDDqFFxSxWW4tChGXnBdQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6524083"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6524083"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 06:44:56 -0800
X-CSE-ConnectionGUID: qKr/XjHzRwGRYBLjY/9B7g==
X-CSE-MsgGUID: iKvhOQcVQ66PPJyVjabeDA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17277678"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.9])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 06:44:53 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: Sourav Nayak <nonameblank007@gmail.com>
Cc: linux-kernel@vger.kernel.org, platform-driver-x86@vger.kernel.org, 
 Alessandro Sangiuliano <alex22_7@hotmail.com>, 
 Radhey Kalra <radheykalra901@gmail.com>
In-Reply-To: <20261214152050.31388-1-nonameblank007@gmail.com>
References: <20261214152050.31388-1-nonameblank007@gmail.com>
Subject: Re: [PATCH v6 0/4] hp-wmi: fix platform profile values, fan
 freeze, boot initialization profile and s2idle Victus 15-fb0xxx (8A3D)
Message-Id: <179743228917.9051.14636036370178489281.b4-ty@b4>
Date: Wed, 16 Dec 2026 16:44:49 +0200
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

On Mon, 14 Dec 2026 20:50:46 +0530, Sourav Nayak wrote:

> changes for v3:
> made patches seprate for clean merge (thought it would be better?)
> 
> - v3 changes are mainly for fan freeze pointed out by ilpo,
> - added a bool in fan profile params struct 'hp_wmi_fan_speed_auto_reapply'
> created a new victus_s_ec_fan_profile_prams with new bool.
> - also made that bool a wraper and re-made the 'if' statement with it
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
[1/4] platform/x86: hp-wmi: fix platform profile values for Victus 15-fb0xxx (8A3D)
      commit: 6fb958a669877f785a32b17c37bb6179f0c91df6
[2/4] platform/x86: hp-wmi: fix fan freeze during load for Victus 15-fb0xxx (8A3D)
      commit: f8c194f821504a10c069e8687e0de1594919a5a2
[3/4] platform/x86: hp-wmi: fix boot initialization order for Victus 15-fb0xxx (8A3D)
      commit: 280817a8d0ef153e7c3c51ba74ea88c1af8fa718
[4/4] platform/x86: hp-wmi: handle active platform profile in s2idle on Victus 15-fb0xxx (8A3D)
      commit: fb298121edf45ae66c22b041a6eb16448def8597

--
 i.

