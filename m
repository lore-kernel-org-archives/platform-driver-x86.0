Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796409858;
	b=zu+BevjdMJnq9HXgxjUMkcSzk+u35miL2OkJzRBu/HhyLDX6RfYsnfkw5dzzpMsNDFK9
	 G/ZUuT8NMzc2WOeCfVf/TST32x/AmIL5UWhPp5e06qnBJtTG71NinWmJyECLfrZznoMR1
	 xQnv1HuJsFszWzArLLZFdwfryA+MsrqCn0EkqTc86S952HOuWd7c4PTAD1Cn1C60S224w
	 w5GAjjS+vnPAnpeykB03VG9wdsYL2DHP11Vh2iR3ABj6eDon4MMFwtUwXgWimdCBCy4nQ
	 xsfgSLWGBZyTfTIhkfiy3wRcMSD5yk5TfwV/wmbC34KQaU8eNCdRhjd5H2IUWcLLRrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796409858;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=VnMlXEllB0CZQHzFIzHZEb9tyEhQ8zvvyv9i6PQHpbQ=;
	b=tf5PJgpHIeG5WnBedGuTQB2x6yMnhU70rxAIzH52moD87OIVJyZ4ckx1PP05WOcCtskq
	 2YSAewyYDD5djx2cEV/2gxfUr/CFJ/Q0KOFwkMjhWDSNywBOUm78CojV06MveB/NoMnZG
	 g++odpupckPgxQ5Kzsp6Ywpz1PsN6joA5FFwMokyhkBVDYEGs9GWhRbm+1DGIQhF7q/O3
	 lz84HQoFtBhTbNhGJGb3CwddGmccG+JAHbit0dIKigR3M9pfufMTnXqstJ9TS7MeUyJ/0
	 R++vMIUBo4k/1CEAnAM/12qsfD353cPkOmoecZKCFLNfXNhNpHUF5bgqWCZTgqF1pyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=g+gC8c+z;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5ECA606A32C;
	Fri,  4 Dec 2026 18:44:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5ECA606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=g+gC8c+z
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796409858; x=1827945858;
  h=from:to:cc:in-reply-to:references:subject:message-id:
   date:mime-version:content-transfer-encoding;
  bh=233HXMj34wCibduiLgKdp8Jr4733KQQESNSJ8PmCiEs=;
  b=g+gC8c+zSRs4AaJirrSLftS5UqbBBZwkcRfEC9nuylBI1rlmEVegmpbI
   SSdLEYex/iueSvXVtCmOHWm7YecCqgjy6i8OkutcxSbHcS7tPg3iGdTsG
   KJFVI/e162Wwhxp3YrfpSyiZhdQ4PPWCoPTk8IIGu1R6mlXIawQmxi1Ut
   VUbVSiwJRIyzKOg90ZX67fsPgFCv5TIciZP/F5Bz5BcHJI9YrmpIyrMBt
   MUY4oejtEqrsmK7TQteX8ts57cA4D2Zzsax/zRzR4H/BPGXpNeXGMwpHM
   +AnlhW9GcppnD3Ipl/KVJlajRu7uDLNz1bf2d7T7hC0hRIpSpv6HildP4
   A==;
X-CSE-ConnectionGUID: 1vUKe/C0RgetWsHv7vblEg==
X-CSE-MsgGUID: Y2RTwXRlRa6lO5r+Yc31JQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="19862"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="19862"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 10:44:17 -0800
X-CSE-ConnectionGUID: jWYibNfUSceUDz9QC25Ajw==
X-CSE-MsgGUID: x16jwbcWQAOls6sOb79cNA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14011247"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.47])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 10:44:16 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: platform-driver-x86@vger.kernel.org, 
 Vyacheslav Vankevich <crazycoder@yandex.ru>
Cc: linux-kernel@vger.kernel.org
In-Reply-To: <20261119191224.15755-1-crazycoder@yandex.ru>
References: <20261119191224.15755-1-crazycoder@yandex.ru>
Subject: Re: [PATCH] platform/x86: asus-armoury: add power limits quirk for
 FX707ZC4
Message-Id: <179640984973.24655.15266935886563443046.b4-ty@b4>
Date: Fri, 04 Dec 2026 20:44:09 +0200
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

On Thu, 19 Nov 2026 22:12:24 +0300, Vyacheslav Vankevich wrote:

> Add PPT power limits for the ASUS TUF Gaming F17 FX707ZC4
> (Intel Core i5-12500H, NVIDIA GeForce RTX 3050 Laptop).
> 
> The EC starts with a 5 W package limit, which clamps the CPU to 400 MHz
> until userspace writes working limits. The firmware ignores PPT writes
> unless a custom fan curve is active, so mark the quirk with
> requires_fan_curve.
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
[1/1] platform/x86: asus-armoury: add power limits quirk for FX707ZC4
      commit: 485a2f58eb69cf8f2f99ac42bdaad1374b1559b7

--
 i.

