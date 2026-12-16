Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430582;
	b=4bGtjpWTOR1rD+FUN432Va3nkwLvBfYsNAnAnZxdOI+1mFIIBZTNyokpYzPzuoCJ3S4x
	 iFj73+ch2gvp6WB1l8BF8IOf9zTh8tCY/og7VmzrLPxobCli2yA5BULW8mRc2KKxz9zYE
	 PjDcJv4tJ4/EtRDuvf7QD09mNOodR7vPW44auWJEtSOoqDwW3GE2cZ5WB6beNERhqwPwj
	 UsCgXOf3S0fIG2eLOU3BodJL0bOezdBUCXPzXHHV4Z9N5f2eZMTTO6RDrYCxEJOgA/4S2
	 PCezZhlBBBj6z2AIDtjq9alrIX7GnFRzQJVRy1JD+seJZFV6jSPbDo/nys4fYWsozJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430582;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=sAoHO1Yob7moDtQJvgFnO/FLvmc2APLWyCXJuXW2cgQ=;
	b=sv6iYQIEoonVepXk6EfHQUz9X0Fd1OppDzMngEj2Em9jeCNkvyBwOSBcIdb8fMoDcg1P
	 63Ec4MkfCXBy9T0DLdUopXOUnuWa9QAldBy8lwA3/l0tafr1Qk4y8Tk7kwBL06Y+O/UFs
	 CPHxCLZJ1O/D//WZpZbI2Lzr0u/jRihOfdPa4nf5WLzqwybapZldMjQsX7PkhdG9lIK2u
	 DvOyDkixhCFivqGHWvmW5Tve7e6OxDHrh6aGacI8vrkTuw/M0RHh41Kz/MOnJIpn1VjIL
	 ZAG7son8fkol5OcoYY8s3Lvuk4DURzOTJ9CdPn/lAwupecGKBzpKLOL2A6cmo1N1YTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="G/ArHPF9";
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C052A606A31D;
	Wed, 16 Dec 2026 14:16:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C052A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=G/ArHPF9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797430582; x=1828966582;
  h=from:to:cc:in-reply-to:references:subject:message-id:
   date:mime-version:content-transfer-encoding;
  bh=sAoHO1Yob7moDtQJvgFnO/FLvmc2APLWyCXJuXW2cgQ=;
  b=G/ArHPF94JCMStXoSW+TwpRjAM9RH9Xg1uARwNGSUnvMiMcoCnSdWlnt
   VBHjz++GGymQF/dU21pzg9v5cx8IUtVtWaIacqLE7HYed5D2i2eI+MeBV
   dJh4Alrxky+PLeWV1pwccK/sy5M+ggipvhBLMKY19ZIfS9mbcNRw1BBfQ
   qey2SdoiH43PuiVJaEhqG7I/j+jwtO5op9vQgu97YaxbvVV0FIBpk+xEh
   Qsr8HF16/krhuUwN5nVZXg1Pp8LG7wCTj9gPBlXDB2Yy3K+qWhWI6NJQk
   gTIYd/bCkI7mmbSskWo/QBPhoWuZY7qE1wBMxG7mZLaRM0f4WamGO8TY/
   A==;
X-CSE-ConnectionGUID: f+t1m6qUSgirdENGedPtGw==
X-CSE-MsgGUID: xQ/c4ulBS82zwvcTK4nU/g==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6422821"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6422821"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 06:16:22 -0800
X-CSE-ConnectionGUID: gGXsJIrYTHWKnCP8aa1pnA==
X-CSE-MsgGUID: jl9LgZZRSLewaA9t940PsA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17214904"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.9])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 06:16:18 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Eren_=C3=96zen?= <erenozen@protonmail.com>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Fuwei Xie <12313607@mail.sustech.edu.cn>
In-Reply-To: <20261214-huawei-wmi-charge-mode-v2-1-b8d474b25711@protonmail.com>
References: <20261214-huawei-wmi-charge-mode-v2-1-b8d474b25711@protonmail.com>
Subject: Re: [PATCH v2] platform/x86: huawei-wmi: Set battery charge
 thresholds through \SBCM
Message-Id: <179743057236.6729.8606990661838873680.b4-ty@b4>
Date: Wed, 16 Dec 2026 16:16:12 +0200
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

On Mon, 14 Dec 2026 16:31:47 +0300, Eren Özen wrote:

> Newer Huawei firmware has \GBCM/\SBCM ("battery charge mode", HWMI
> functions 0x1603 and 0x1503) next to \GBTT/\SBTT. Besides the two
> thresholds, they hold a charge mode and a parameter byte of unknown
> meaning.
> 
> On the HUAWEI MateBook 16 (CREM-WXX9, BIOS 2.32), the charge mode
> decides whether the EC uses the thresholds from \GBTT. With the charger
> connected and the battery above the end threshold, the battery
> discharged in charge modes 1, 2 and 3, but charged in modes 0 and 4.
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
[1/1] platform/x86: huawei-wmi: Set battery charge thresholds through \SBCM
      commit: bc1e05a16227e9e0dc5bcadc0a47136d9089ee7a

--
 i.

