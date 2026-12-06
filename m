Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796572370;
	b=fcHhPRl5lzh6HwpUUbNMPdblxAfwOfdphrYRxHeEdZfCEtjqmaQ+WKoCMSkdm9LvT7KW
	 SWB85eSZwP6w5cmHVNtk08ioD7EG7HldNiyArmuvYrTVmMJsE+aR63blyg+wIY+06Sxav
	 3DMhB9jmZrJMuwhOERILf6dbC84E0aQh91mY4A+LAKA3kLfcnb9GlTELEaQ2go4RhvFRu
	 VHMItXu3xpsckRf98EMD031At94iE9lg9dtD74/B4AbpE9vm/vTcwLr4xq2gt234Y16P+
	 8/L20EFRswXyDIDaN+u+7xG55y7Owm60xyahCDkZhObjgDj8NLgT4FynQ9L1nEa1c5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796572370;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=NNG+drbhR+lZIXnYR00BCmLBEws2KqLADkhM2312tgI=;
	b=YKiX8fgMxXFSdzNYtSZYRIbyrp8V2vd06M/5EHK56lwrOqkC2o7Jm4ekxH0ijPG+3JNL
	 u4h1fR4vCqSgKkwD/r7VOOTDd5agNQkYTjTGk7S4a28eFor1H4N1moMGSBkzunx+mkYt/
	 rDzRTNbEg3+ct78d1KB7sGUbmBIC+r8AGvni8dQ6ro+QXkowvLmrIPqnMzxHOMV9406fx
	 qOpUAGrEX3ZYJfTlZxJwoRswGp0i/wtomd49SbdquHog9VQJnaQGH9WaU7/jX2loh1qAI
	 gpTz2wWX1SlhMPTmZv3XSPX6L5hAbuVXDD+cLJOoHQmz6AWhbJ65MPAK/fn/Y1qaAdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dgdWPSeF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 368C4606A31F;
	Sun,  6 Dec 2026 15:52:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dgdWPSeF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 72CE41F0093B;
	Sun,  6 Dec 2026 15:52:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796572369;
	bh=NNG+drbhR+lZIXnYR00BCmLBEws2KqLADkhM2312tgI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dgdWPSeF8DiUAvAtScQQtWbMwhliFNveZk0J/90b1DQ03Eh2zhemg3NNZ3TB+VbF2
	 Gq2iMgyaFC9PlIqD2e3ivCtz8UH5ltqZ9bKHyk/Jm8wyl8ZiEPdYx37vX98vJ+m+D6
	 AU6WbQWrkWWtO57byb7BGV+ykvYRS+r2S5bVWc4WvfpzreMWlruKaof9ybFEDdTrYZ
	 b53CA+CUXsVzp2oN1i991q4UtME3y/VA3a2kmDDArNBiEV+sdaz21uFEHwidaVnPix
	 KVEju1WWGMLw+x8VtqS3JO7XARS/ELjmkvn7Z2hTOfwPx8xPbKg7gaqj1+f1yamlJm
	 Ww8lMstN1oIWA==
Date: Sun, 6 Dec 2026 23:52:46 +0800
From: Tzung-Bi Shih <tzungbi@kernel.org>
To: Rajneesh Bhardwaj <irenic.rajneesh@gmail.com>,
	Xi Pardee <xi.pardee@linux.intel.com>,
	Hans de Goede <hansg@kernel.org>,
	Ilpo =?iso-8859-1?Q?J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org,
	tfiga@chromium.org
Subject: Re: [PATCH v4 0/3] platform/x86/intel/pmc: Disable ACPI PM timer
 during suspend on PTL
Message-ID: <axWEzlWhKn8Ft9aP@tzungbi-laptop>
References: <20261119030117.3943303-1-tzungbi@kernel.org>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261119030117.3943303-1-tzungbi@kernel.org>

On Thu, Nov 19, 2026 at 03:01:14AM +0000, Tzung-Bi Shih wrote:
> When the ACPI PM timer is enabled by firmware on Panther Lake to drive
> the wdat_wdt hardware watchdog, leaving it running during s2idle blocks
> S0i2.2 entry (keeping the SoC in S0i2.1).
> 
> This series adds lockless support in intel_pmc_core to disable the ACPI
> PM timer during suspend and restore it on resume if it was previously
> enabled:
> 
> - Patch 1 adds static inline stubs for the acpi_pm suspend/resume
>   callback helpers when CONFIG_X86_PM_TIMER is disabled.
> 
> - Patch 2 adds generic opt-in support in intel_pmc_core via
>   struct pmc_reg_map.
> 
> - Patch 3 opts Panther Lake in.
> 
> Note on testing: Runtime s2idle testing was performed with
> CONFIG_X86_PM_TIMER=n (TSC clocksource).  The CONFIG_X86_PM_TIMER=y path
> has only been compile-tested.
> 
> Regarding Wildcat Lake (WCL): I'm not sure whether WCL needs the same
> fix and don't have WCL hardware to verify it, so this series keeps the
> opt-in scoped to Panther Lake.  With Patch 2 in place, WCL can easily
> opt in via wcl_pcdn_reg_map if needed.

Friendly ping.  Does the series look good or does it need any changes?
