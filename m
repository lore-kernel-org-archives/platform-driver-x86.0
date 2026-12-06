Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796579663;
	b=Y+YzZxLdYxA+HpAXXfjyvncyhdzOCMCl15cHJhhNYUmNVjz3AFqoSfsC5HS0+G6AQSeg
	 n42/JrsUXW2qHtlRpmLwlp7/ShjoYniyZw2zqF/XdwJerZ+pp+H58zpOKH9XJri1e5FMG
	 XQrtRQUIEFcllmjcCa6MUTrHWsclulw/CnQIdoqYzeBlM3TOJ9YBXbJdqzEU1+XUOCjN6
	 E1fhUwdVUosbHfBcitJtYpUvAsAPkpHlgMtjHCb+WZijbxIMq1cyEUFhhc/1JSymtaZT4
	 lrj5uWMC2b6pGF73Z+IObjzDb7WeAifLIYjH0Pcf4DVUjYTArJeRw57/Zgclj+ncMFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796579663;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:To:cc:
	 Subject:In-Reply-To:Message-ID:References:MIME-Version:Content-Type;
	bh=Ja9qxFMQ7Y/TJXDuLjy0IP8AF0oZLKFy42403myyySg=;
	b=GJUUNIUCQkso8sqIoM/uRT1sjO9oIf/HkUMgNhvhCfTW1i+4SG5wt2ADDdRKMTWh0oVK
	 GEX1TN7E0LLEsYBvsaPJe92U5mfn87iJ2Q5n0MOzZrwqr9snPvHCGRxq7QOPc4yzYzBMp
	 mYNCEnYKJ6Q+exaG1DXPSoYhh/RECrZ2t+kuL3K/F8znQ8fXrjshSf2N/G1QimpQj4aLO
	 ky8P3PwBY7yXUXkoEpfTanUlrpl3PlYL+k3yFtUfLC/2PVuRCaGZ1hqCZ0fof4CewAlYU
	 2dYVWiRs2olz1U0MjCJcQd44q9qoknxuD1kaPGgbaj7TB3+SabGKEVrnSNny/3pmxCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VvWfz75O;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3666606A31F;
	Sun,  6 Dec 2026 17:54:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3666606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VvWfz75O
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796579662; x=1828115662;
  h=from:date:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=Ja9qxFMQ7Y/TJXDuLjy0IP8AF0oZLKFy42403myyySg=;
  b=VvWfz75OduID96FBxa6ew2LS4alcHQH95HzHuf7FEdHQqMrxWT/5fIx1
   +DO6ttDvh1iG0EjGzH/naWBoNNnfItQGQRgwvhGbCu+3Ga7CZS0s39rRd
   E13JMZUaitRPARHSdyDRxtjvEL7Bhubl6FBobfphRXqH7Zu+eESqVpXwd
   yfEx0TSi3gAfI9a39SseBoB0UEdwWF5WsqIZ5du+F+SNAlB+Nhl2dbfiY
   JrCh02HCbZctJy3rfNLzppOBuU30uiCaoAdKLWre6YAMpn6bEB/yqbbX8
   rYqIyjDXynB+iuXNsLtLOQsbEDFBrEAbgiffdkd9h/mw2smSvUj/kT3SP
   w==;
X-CSE-ConnectionGUID: hL+/zamBQLW98vyR3IhfpA==
X-CSE-MsgGUID: cmTxLxdwTBmfezgW98pFgQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5400972"
X-IronPort-AV: E=Sophos;i="6.29,82,1794902400"; 
   d="scan'208";a="5400972"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 09:54:21 -0800
X-CSE-ConnectionGUID: /Klli0i5SqqwmPTZoPT8VA==
X-CSE-MsgGUID: p7r7AzWYRxG5WYJcSulXwA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,82,1794902400"; 
   d="scan'208";a="14328168"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.192])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 09:54:19 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Date: Sun, 6 Dec 2026 19:54:15 +0200 (EET)
To: Tzung-Bi Shih <tzungbi@kernel.org>, Xi Pardee <xi.pardee@linux.intel.com>
cc: Rajneesh Bhardwaj <irenic.rajneesh@gmail.com>, 
    Hans de Goede <hansg@kernel.org>, platform-driver-x86@vger.kernel.org, 
    LKML <linux-kernel@vger.kernel.org>, tfiga@chromium.org
Subject: Re: [PATCH v4 0/3] platform/x86/intel/pmc: Disable ACPI PM timer
 during suspend on PTL
In-Reply-To: <axWEzlWhKn8Ft9aP@tzungbi-laptop>
Message-ID: <710c96b8-bc3b-ae1b-61b9-16037a1b3456@linux.intel.com>
References: <20261119030117.3943303-1-tzungbi@kernel.org> <axWEzlWhKn8Ft9aP@tzungbi-laptop>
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

On Sun, 6 Dec 2026, Tzung-Bi Shih wrote:

> On Thu, Nov 19, 2026 at 03:01:14AM +0000, Tzung-Bi Shih wrote:
> > When the ACPI PM timer is enabled by firmware on Panther Lake to drive
> > the wdat_wdt hardware watchdog, leaving it running during s2idle blocks
> > S0i2.2 entry (keeping the SoC in S0i2.1).
> > 
> > This series adds lockless support in intel_pmc_core to disable the ACPI
> > PM timer during suspend and restore it on resume if it was previously
> > enabled:
> > 
> > - Patch 1 adds static inline stubs for the acpi_pm suspend/resume
> >   callback helpers when CONFIG_X86_PM_TIMER is disabled.
> > 
> > - Patch 2 adds generic opt-in support in intel_pmc_core via
> >   struct pmc_reg_map.
> > 
> > - Patch 3 opts Panther Lake in.
> > 
> > Note on testing: Runtime s2idle testing was performed with
> > CONFIG_X86_PM_TIMER=n (TSC clocksource).  The CONFIG_X86_PM_TIMER=y path
> > has only been compile-tested.
> > 
> > Regarding Wildcat Lake (WCL): I'm not sure whether WCL needs the same
> > fix and don't have WCL hardware to verify it, so this series keeps the
> > opt-in scoped to Panther Lake.  With Patch 2 in place, WCL can easily
> > opt in via wcl_pcdn_reg_map if needed.
> 
> Friendly ping.  Does the series look good or does it need any changes?

I've not forgetting this (I generally don't forget patches as patchwork 
tracks them for me).

I was hoping Xi has time to look at this again, the last time was very 
helpful.

-- 
 i.

