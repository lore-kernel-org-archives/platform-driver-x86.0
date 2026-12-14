Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245493;
	b=mo6DeE/HsKJKNoUWuJOAGpPfT/nRzEUEMJ2g+/F9vjM/OUcNAmn3CVH23GzTGsF3J2my
	 oPlzEfmLwYlHIXng6L3y8NAAml+hqtEpCheT7+n91OdEcznlhvLdUcKE+ID8hvbMKB3fY
	 lJfss64nHe9qGj9p+2Vf4kW6CMsS1BgUrycpetHQDMtaCMQWlmBKUWAeS2xsOZvPgJKc1
	 WnKWqEZrmn7CcrkyB2HmdK2Yp56343CB0CoaY0CZlpeDaRJIA9HU8VCtxEknquavjVbob
	 jJFP/e8p0ataDlcWHKG4qWNhAxxvtel2omiK0wLItjE7cS7OjtaomLMJ78kGK/HQ/1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245493;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:To:cc:
	 Subject:In-Reply-To:Message-ID:References:MIME-Version:Content-Type;
	bh=4bEHZ/sB7VHnk3ocdCHMmWOrHC/IITZRmFWe4vmn5M0=;
	b=mkbK+VcAxocur316ZPVnvV09bjIpSKtSKPX/rmtHCLz98rdVS+orgYeV0ISdcIEvPf7d
	 MgSJJWAp6PbKjAdWFM5Xk+tPZeysHJQsah9bnOgCBl4fc4s2F8gVMLXSVOZF+3i1uDEQr
	 AyzoxPbTGJjFoapMrppgVEtloYwHmqbsGzjiQkDK1Wf3dUNUcUtWsFFlP3Q+fnQJ6F5GV
	 msTNezyvQeQ6VoJBEYRAUluf3qOy5w/3CoVwq8kxJ5Rk8oHbN9TogFfhTCFkMMedpCoH0
	 1mTBaPemyCpAOp35bUVJ98mt1wFo5JrOsOpC8p/oLdIvjBuwQhs0F8NoTmQjcBWnZAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VoSHWnWI;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39F06606A329;
	Mon, 14 Dec 2026 10:51:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39F06606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VoSHWnWI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797245492; x=1828781492;
  h=from:date:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=4bEHZ/sB7VHnk3ocdCHMmWOrHC/IITZRmFWe4vmn5M0=;
  b=VoSHWnWIOTyM5ZRGwZZzHcTzT+BpjfdWq/hPILe6iHyjYMUVJdA/3Zr/
   AE5S3IgQABSrQiwgEYcikQZAFNYhDtHEpumXgL52RGxY0F9P3JW0x9QlQ
   Nm0SxmC7TV8GKASxmjLfLQ5xxHzW7BY3i420F8rQ5GM0qrefuA40gaWYE
   KaiJ72Cwt2eVgDTZpti9J2pCJs8L04hholR7HbpRQoVqYsXidzgV5jNFZ
   oaBu36Rj2RdTHg/VMO3D0NC/EeO/X4kC8emmu5zJDWoczVBTlIxXUkTHb
   cWV7NjgY0pjO/yIZqlrhhqL++XXLJELSRSFqPDgrcD/uZcImEhWE9VL4f
   Q==;
X-CSE-ConnectionGUID: d3qGhJ20RPm2Mw2l33kXkA==
X-CSE-MsgGUID: VOXIG5eqT8qL1XAXx2p6AA==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6273581"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6273581"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 02:51:30 -0800
X-CSE-ConnectionGUID: H56+THXDQm+mLuqoY3oSaQ==
X-CSE-MsgGUID: ajQG5rMDSFqZYfH4eF493g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="16522364"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.177])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 02:51:20 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Date: Mon, 14 Dec 2026 12:51:16 +0200 (EET)
To: Lee Jones <lee@kernel.org>
cc: Rong Zhang <i@rong.moe>, LKML <linux-kernel@vger.kernel.org>, 
    "Derek J. Clark" <derekjohn.clark@gmail.com>, 
    =?ISO-8859-15?Q?Thomas_Wei=DFschuh?= <linux@weissschuh.net>, 
    Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
    Basavaraj Natikar <Basavaraj.Natikar@amd.com>, 
    Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
    Hans de Goede <hansg@kernel.org>, 
    Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>, 
    Jorge Lopez <jorge.lopez2@hp.com>, Kees Cook <kees+treewide@kernel.org>, 
    Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>, 
    Linus Walleij <linusw@kernel.org>, 
    Mario Limonciello <mario.limonciello@amd.com>, 
    Mark Pearson <mpearson-lenovo@squebb.ca>, 
    Muhammad Bilal <meatuni001@gmail.com>, platform-driver-x86@vger.kernel.org, 
    Shyam Sundar S K <Shyam-sundar.S-k@amd.com>
Subject: Re: [PATCH v2 00/10] platform/x86: Fix lifetime, bounds, overflow,
 and IRQ ordering bugs
In-Reply-To: <20261214104950.GE4353@kernel.org>
Message-ID: <060de669-e9bd-e5be-c7f8-8841182cb511@linux.intel.com>
References: <20261213161447.3225155-1-lee@kernel.org> <ad5d19e59c99d0f3d1a4abeb26535a11e9692b49.camel@rong.moe> <20261214104950.GE4353@kernel.org>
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

On Mon, 14 Dec 2026, Lee Jones wrote:

> On Mon, 14 Dec 2026, Rong Zhang wrote:
> 
> > Hi Lee,
> > 
> > On Sun, 2026-12-13 at 16:13 +0000, Lee Jones wrote:
> > > These issues were reported by Sashiko.
> > > 
> > > This series addresses ten Critical and High severity reports across
> > > platform/x86 drivers, rebased onto linux-next.  The fixes cover devres
> > > and SMU error handling in amd/pmc, attribute store error propagation,
> > > integer overflow, sysfs kobj lifetime, and alignment padding in
> > > hp-bioscfg, probe/remove IRQ ordering in lenovo-yogabook, and error
> > > teardown in x86-android-tablets.
> > > 
> > > v1 => v2:
> > >  - Rebase onto latest linux-next
> > >  - hp-bioscfg (patch 3): refactor ATTRIBUTE_PROPERTY_STORE() and
> > >    store_password_instance() to use __free(kfree) and early error exits
> > >    per Ilpo Jarvinen
> > >  - lenovo-yogabook (patch 8): move yogabook_remove() into an
> > >    error_remove: unwind label per Ilpo Jarvinen
> > 
> > Hmm, you didn't keep tags from v1. FWIW, my tags are still applicable.
> 
> Yes, looks like a missed a few tags.
> 
> Apologies for this.  I'll go collect them up and resend.

Okay, if that's the case, it's better you send the entire series in v3 so 
I can replace them all.

-- 
 i.

