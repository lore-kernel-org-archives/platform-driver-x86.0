Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797631842;
	b=TxRjWucXS8jvjN3No8abPHH4GYfsRujECZv2LmgKmrkRWbDI8qgiSVyKEMJrzx0zHqxE
	 d6waX6xYm2FIntZP5W4DPvPAge9hXy1oOtc0aDBvIZh9cI2JYNHf5AYuiUDG5JXUQEQnB
	 fxMvvMOjqTRyauQDm5gkoRTmvPUYxsvTLqTbwix4s7bezKuKBCDLHZ+w1LnDkW6og7c0W
	 R75NBS+HZaVbb7foYx1RWXBFEltmMrLSkGG58wI8IQqf4k3oIff2YXABmoq1VeZinT8g+
	 zcvsmJYh1j9XBou8bjarT9gA6Lx6J1TERyytdlpJb92DfP386scot9/wl4CDl6FOgeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797631842;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:To:cc:
	 Subject:In-Reply-To:Message-ID:References:MIME-Version:Content-Type:
	 Content-ID;
	bh=tvlCTmCpioZ7IlNcpsM+GUxnNzolyuZiy8BPczbZgmU=;
	b=hoJ4ROhpfPeWKefsRCL43tSkKqKd+NSw5dpX2FoQuvCD9YwlmMZIkEPNyiXOhdG2bQw4
	 OIhREY8pLfTL6q7RB6OS6eKJm5v/hrkLGKms9xvEJukozDQxyT0vQTi5yzAryW6RYwC2i
	 jxmlo6GHThIxvsmqeAnsVo9O/jbs0se71L3zYpNZXgi24k4i02aBsXoXeanXgmUL3CJWK
	 ahuS+mmZLJeR1TLpfqCNjnlk2y+SRIR6CPOB30ioce+J/upu1cvp4UO8ZNBADVrohM0Zw
	 tiqlSyYRD5hpKzPJqBmuv4aHt6gNUD3Fert6fPiGipFSmtDhRF9CkVL0wVN0okV9CIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fezQnSA4;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBAC4606A32E;
	Fri, 18 Dec 2026 22:10:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBAC4606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fezQnSA4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797631842; x=1829167842;
  h=from:date:to:cc:subject:in-reply-to:message-id:
   references:mime-version:content-id;
  bh=tvlCTmCpioZ7IlNcpsM+GUxnNzolyuZiy8BPczbZgmU=;
  b=fezQnSA4bjmdfQPs+1iP4vhf7/vxGiGfyhU9ZjZU2aXL2BvAQf6CgouE
   nPmzSk2V55Kb+oUGpoGxLUbWks+8cC8CtrGPIYyD/GxOogBBolWXscW0Z
   1JGz6/jI4HaBxfBNNn6mzCNzINGW4sGtbNm0UtZxxc7awJZ/o/430gWms
   jKf+9jg3CGXyyZrmVaVbW5L5tqj35/5OD95p8oRZfnM75OyqW3iS28eba
   iHR8aWLqeFR6E5mCXDCq/JYlx9QwRHdPbGCx2h9pSc9tHza7NeiPWPAAR
   +5cKWDDdxeQW60CN+G+piuhBhxJ+isTslkP6bxk62G9AK5wEYwDzJJsKU
   Q==;
X-CSE-ConnectionGUID: ZAs8PdtZQR+LwTCzZsVNdA==
X-CSE-MsgGUID: qQIYlGojQCq2Xzrls8TD9Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6724318"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6724318"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 14:10:39 -0800
X-CSE-ConnectionGUID: aaf4NbgCQEW1V38eBGaWtQ==
X-CSE-MsgGUID: su2WzBJ7RgKt0FUTDQK64g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="18269939"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.243])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 14:10:36 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Date: Sat, 19 Dec 2026 00:10:32 +0200 (EET)
To: =?ISO-8859-15?Q?Eren_=D6zen?= <erenozen@protonmail.com>
cc: Hans de Goede <hansg@kernel.org>, platform-driver-x86@vger.kernel.org, 
    LKML <linux-kernel@vger.kernel.org>, 
    =?ISO-8859-15?Q?Christoph_M=FCllner?= <christophm30@gmail.com>, 
    Fuwei Xie <12313607@mail.sustech.edu.cn>
Subject: Re: [PATCH] platform/x86: huawei-wmi: Fix charge thresholds on the
 MateBook 16s
In-Reply-To: <20261217-charge-mode-fix-cref-v1-1-a9f322259551@protonmail.com>
Message-ID: <5e119452-098f-f854-08bc-1984b4774069@linux.intel.com>
References: <20261217-charge-mode-fix-cref-v1-1-a9f322259551@protonmail.com>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/mixed; BOUNDARY="8323328-820458472-1797631483=:1175"
Content-ID: <92947b8a-e883-4602-07fa-794764d2af4c@linux.intel.com>

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--8323328-820458472-1797631483=:1175
Content-Type: text/plain; CHARSET=ISO-8859-15
Content-Transfer-Encoding: QUOTED-PRINTABLE
Content-ID: <2db5b6d9-f8c4-ca31-f0ab-aa47ea35337c@linux.intel.com>

On Thu, 17 Dec 2026, Eren =D6zen via B4 Relay wrote:

> From: Eren =D6zen <erenozen@protonmail.com>
>=20
> Christoph tested commit bc1e05a16227 ("platform/x86: huawei-wmi: Set
> battery charge thresholds through \SBCM") on a MateBook 16s (CREF-XX),
> which also has \GBCM and \SBCM, and found two problems.
>=20
> The driver writes 0/100 as 0/0 through \SBCM. That turns the limit off
> on the MateBook 16 (CREM-WXX9), but not on the CREF-XX, where the
> battery kept discharging on AC after 60/80. With 0/100 in charge mode 1,
> both machines charge again, so write it as is and turn an end of 0 into
> 100.
>=20
> On the CREF-XX, \GBCM reports mode 4 while the EC enforces the
> thresholds set through \SBTT, so after the in-tree driver had set 60/80,
> the driver reported 0/100. Read the thresholds only from \GBTT again.
> This brings back stale values in one case: after an older kernel has
> turned the limit off through \SBTT, both machines report the old
> thresholds until the next write. The CREM-WXX9 is then in mode 4, which
> ignores them.
>=20
> Fixes: bc1e05a16227 ("platform/x86: huawei-wmi: Set battery charge thresh=
olds through \SBCM")
> Reported-by: Christoph M=FCllner <christophm30@gmail.com>
> Closes: https://lore.kernel.org/all/CAHB2gtQC9WCuFS621_8c4HW=3DKqFS9xP827=
kmDz0O-FGFVhnk-A@mail.gmail.com/
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Eren =D6zen <erenozen@protonmail.com>
> ---
> Ilpo, this fixes bc1e05a16227 in review-ilpo-next. Folding it into that
> commit is fine with me.

Hi,

I decided to just drop the commit from review-ilpo-next. With the merge=20
window pressing in doing last minute fixups is possibly gonna end into a=20
disaster. I don't want to spend the next week sorting it out.

We'll try again in the next cycle so we can get it right from the start.

--
 i.

--8323328-820458472-1797631483=:1175--
