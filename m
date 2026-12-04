Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796406518;
	b=rsL+VY9RvQ2qmbGpTLy3Rna1u9YAEPuKAOZD3VTkS+VsPLbwSt1GObFcmhlLHW6ux4m2
	 A//kE6EHfLqqOSNpib9f7nhaQkV4AJ3WiNVflhrPe8cwLk051pP9wi2DMx7bx3JrkOPRV
	 M1EVNH2R0zPeeoRGZ/EIeQUr5qmKm05SwDAGftXBT41vg+Vtfx7BOMXIIYrAuBqGRz9FS
	 63MO3T8jjgguX/nzdq7T6pAbkHAGUCEFRb9FnNl+Qy5dxQZTHBU0zxuP4NrF2hBV4iwuD
	 pKUvqWbj4rlH1nVKyZ2PItzprXClEBDp4PlEcvtwN2Z8876lLubNnKQIzZOk03liPVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796406518;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:To:cc:
	 Subject:In-Reply-To:Message-ID:References:MIME-Version:Content-Type;
	bh=YtHGuCMVfclWC1yfFvW0WBM/LL4ac2SDDB1BI/rabus=;
	b=rcv8rI8Niod4PPd7Mb8w3I3SwGpDTOJHdZ6RS9YwLYt05YBz+DwQEOv1UBkfV3zx2I/n
	 ca4DWKInv4v6t6L2EoXCvbAL1reEo/t+Vi0RK142H6GDrtTHpluXhDitVxpIgr+lY+/N0
	 XrWbzwKLbgPhJ44cBJE0M9a9vyDdjn1JadDhBK2fwU8U2gDQHGWwZWpKrFSaU09d7Bt+0
	 Ty1VAGg7Q5jkx8NjWQbXm4yns5zroj9CuhaLD+df8m4QtN45DUqmb4ygulUP3yuQnGTmY
	 IrvVmZp1L9BENkUQ0Zu/JarNFvY1PUuzgaSbi6+gO30ThGSC0AXxWdl65ERddRFb2Uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ak0iYR98;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17B7A606A322;
	Fri,  4 Dec 2026 17:48:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17B7A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ak0iYR98
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796406518; x=1827942518;
  h=from:date:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=YtHGuCMVfclWC1yfFvW0WBM/LL4ac2SDDB1BI/rabus=;
  b=Ak0iYR98SvYkCpRmJyvEY5+pwShXWjynb7cTRklbYwuTcawNxfA0fhCX
   7aApPQqsoV+2YhuI+cwG+Oxmo1FfT74vbr17I8C2V0g0ldApwzYB8PQeX
   weoE+Dclc9LTN+4oZ3pjHCeFoRqKngH1CObRtR7eJtHK1ajBTdT8nzHBQ
   W0yTpXm9fRHOs0Rziinpxs/CTubZyn4rGK794cVnHplWu+I3ey5tbFR/4
   HqaxDieBDTMID9Ta37LFmT+ihr1SGeqwNSFJY9tNtqCL4TasTnDeCObPt
   ngdvYbSB8o68zySnuBLMzWETPA0Z0Ws+Tr0GiHFFg1MQo8KwLD5oaaiFc
   g==;
X-CSE-ConnectionGUID: 1lSoK6JeR6C0SblvoeKA2g==
X-CSE-MsgGUID: 0oLopfv9QqeC7DdwBnwXfQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5314756"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5314756"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 09:48:38 -0800
X-CSE-ConnectionGUID: tSIV7bb+T221jccwArClMw==
X-CSE-MsgGUID: OdaMGCfdRGmYxt5XdDWtZQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14295857"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.47])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 09:48:34 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Date: Fri, 4 Dec 2026 19:48:31 +0200 (EET)
To: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
cc: Maximilian Luz <luzmaximilian@gmail.com>, Hans de Goede <hansg@kernel.org>, 
    Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, 
    platform-driver-x86@vger.kernel.org, LKML <linux-kernel@vger.kernel.org>, 
    Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: Re: [PATCH] platform/surface: aggregator_registry: Fix Surface Laptop
 8th Edition compatible
In-Reply-To: <dcdc15d1-4e67-4e39-ba9c-9b20a547e795@oss.qualcomm.com>
Message-ID: <54ac68b9-d435-4fcb-d059-430a9a36c289@linux.intel.com>
References: <20261027-surface-laptop-8-sam-compatible-v1-1-022cc782b0f4@oss.qualcomm.com> <dcdc15d1-4e67-4e39-ba9c-9b20a547e795@oss.qualcomm.com>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII

On Mon, 30 Nov 2026, Gopikrishna Garmidi wrote:

> 
> Hi Maximilian, Hans, Ilpo,
> 
> A gentle ping on this patch. It only fixes the compatible string, so the SAM
> client devices (keyboard, fan, platform profile) are registered on the Surface
> Laptop 8th Edition (13.8"). The board does not work without it, as the DT
> compatible was renamed to microsoft,surface-laptop-8-13p8 during review.
> 
> Please let me know if anything is needed from my side.

I've not forgotten this, just haven't acted yet as nobody has acked this.

So this is now the right form?

I'm sorry about the mess with the initial version. I think I only 
quickly looked that the 4 patches that looked so trivial I didn't expect 
any problem with them and missed the replies (and Konrad's warning mail 
too went unnoticed). It might be useful to mark a patch RFC if you know 
when sending it might not be fine as is (but admittedly, I should have 
paid more attention to thread so this is not meant to assign blame on 
you).

-- 
 i.

