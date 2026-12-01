Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796160656;
	b=yB15ptkLiQSoqsPYNB+nk/qxRJh7MALeQx/WV5El//v2cGl5Dh8pWKsVf6BgNhmeU+Um
	 puWytMpbq+zIUuYmw9OIlHSX9TGTJvdTJtt2mVNB7ABVCUpR1DYMHo5kfauM8kM7jOkTd
	 FAsK7EdNdfv67xqfbwH2w49RJVp0BUaHImjmUvHchNtazA1pIulYV7wdPPB8/r8p9g72E
	 de0yPLVgIdEGR7vuqDgJDHKVoKW8GolcQKg0e2f/FYEOXVoXDsMlXLISImQPjHW0i4paH
	 lo72hpyUEw21zdT5rJE8R+5AdtT+kKG4w/f6rT26pv7mitwQxTsM8xSZMuDCGUduiRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796160656;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:To:cc:
	 Subject:In-Reply-To:Message-ID:References:MIME-Version:Content-Type;
	bh=fDZNe1Rm22jdfgIdl5ZRPN0yzpsCmNx2dxhoi2mKCK8=;
	b=X+5QkpZbhJl/nIegefGf+b1J+xQSTiMDtVoSc6MRQBVo+KT1pMxjd0ozlmAoBfmEG7f3
	 4gJ/VHv7pdwrRCPgEe/URKO558hPg8z3qG8gVjWCjDTQpg4ycnlG299BT7MYvuZyK0J1Z
	 1w+woPQhp2mH7ZQ06fUqmsJQtbjNfYM40pNfWJ7vLT2rtA20dZR62BiGsIriI+eKJWr5l
	 Ag7t1F5IPY5p51EH+EoXELKweHLH21TgDQJ4f8lSlHwxBb1kehp/0IMaSqGuS7XmmDb01
	 /pZviAXKPuwaROjM0hvvq464WIGVGfYgWOiqZw9l8fKRWJcXC8LoFyToU4jWjQABsLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=e957iG0Y;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54D27606A31A;
	Tue,  1 Dec 2026 21:30:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54D27606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=e957iG0Y
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796160656; x=1827696656;
  h=from:date:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=fDZNe1Rm22jdfgIdl5ZRPN0yzpsCmNx2dxhoi2mKCK8=;
  b=e957iG0YK/dLn2r6zdibHZrFbd1yVPfgR2llfd9PCMUxtTgC80DkrDYs
   dR0GQHnoYU0SPoRi66zHLNw3Iso0kGpQLhyAJtTw8XN6MNtYG+iyXxTIf
   ToGoFmh2FWG8vNryZsMxm7cNWfq6A2trW9NZBouyhGXplfM3Kg7VRAvYM
   ENTsdTmmSNPXvRslpGMRT9QhllRf6wCC29Wb5zhYkkdSR61CluQ/Ekd2o
   LnB3ynKQC4wkVGeKOXxB6CZpt7kjhHz2FZepueglCYkIYJbcRODR9YkCR
   20alGHsVqURBXuGs/eGkzpBAUDa0O1LXYHyOVRPtbXa0xcAwgBSEM4fHY
   Q==;
X-CSE-ConnectionGUID: DjlHHD+tQcqjzPmxiZiofw==
X-CSE-MsgGUID: fBHOlEBhQd6MtkhbWxRy+w==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5061223"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="5061223"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 13:30:55 -0800
X-CSE-ConnectionGUID: xvdVcNJiQXmR1IW5Gti3xg==
X-CSE-MsgGUID: qrT8lzC6Tsqv8zEKeEnUIw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="13212912"
Received: from pgcooper-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.21])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 13:30:51 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Date: Tue, 1 Dec 2026 23:30:48 +0200 (EET)
To: Armin Wolf <W_Armin@gmx.de>
cc: matan@svgalib.org, Hans de Goede <hansg@kernel.org>, 
    platform-driver-x86@vger.kernel.org, LKML <linux-kernel@vger.kernel.org>, 
    helian.caumeil@clever.cloud
Subject: Re: [PATCH] platform/x86: lg-laptop: Fix input of super key
In-Reply-To: <9cd03c55-16f5-4b95-b95f-0d6a5690d302@gmx.de>
Message-ID: <c0bdcaae-e369-3595-ca91-33219c17bd8f@linux.intel.com>
References: <20261103180750.228116-1-W_Armin@gmx.de> <179613662297.15932.14333263867872409175.b4-ty@b4> <9cd03c55-16f5-4b95-b95f-0d6a5690d302@gmx.de>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="8323328-1249285780-1796160648=:1168"

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--8323328-1249285780-1796160648=:1168
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: QUOTED-PRINTABLE

On Tue, 1 Dec 2026, Armin Wolf wrote:

> Am 01.12.26 um 15:50 schrieb Ilpo J=C3=A4rvinen:
> > On Tue, 03 Nov 2026 19:07:14 +0100, Armin Wolf wrote:
> >=20
> > > Some devices emit special event codes when the super key is pressed.
> > > Mapping those events onto KEY_UNKNOWN by the sparse keymap seems to
> > > confuse userspace, causing duplicated super key input events.
> > >=20
> > > Prevent this by ignoring those event codes.
> > >=20
> > >=20
> > > [...]
> >=20
> > Thank you for your contribution, it has been applied to my local
> > review-ilpo-next branch. Note it will show up in the public
> > platform-drivers-x86/review-ilpo-next branch only once I've pushed my
> > local branch there, which might take a while.
> >=20
> > FYI [if applicable to your patch], as per Linus' policy change, also
> > fixes are mostly routed through for-next unless the fix is for a
> > commit introduced in the most recent cycle or is clearly a regression
> > fix.
>=20
> Thank you :)
>=20
> Could you please route this commit thru the fixes branch? I think this wo=
uld
> be justified in this case because the underlying error causes a
> regression in functionality (super key issues) on existing devices.

Hi,

We're now at -rc5, so that would win approx 2 weeks depending on how slow=
=20
LKP is, doesn't seem a big difference.

--=20
 i.

--8323328-1249285780-1796160648=:1168--
