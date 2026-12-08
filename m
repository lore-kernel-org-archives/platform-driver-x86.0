Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796732854;
	b=R1GCopBFkxmYxfRwXtycyoGlPAmvwTnMO/1MnzXC/5lHvNIW7vP7EaOJkdURgKoGqbN1
	 E92bcPuwmA+BpsAO2CqFoVb5Rd2iCbLhBWusldjgAUO6TGehVYhlkcDN8J+QiWCWVSwV9
	 VzB+kByyjOWELqVH1d882Sqj7lwSyanh3REorje0WNH8RGTiFwOMvTJ/yNa9csDAetN2R
	 QxV6osXuiD4IrqsZbZ8JHz1Q5G8YqWrxkoKrIzeACk7ysZa22vafmKisp7wKEeLVtb4RE
	 s9Phx0Y8OrySUnH4Ce2YLDsk190j5rdBJ/Xj97tG9HRaNGf/1lnAOBSEQNmwqwnLz1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796732854;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=fOW1oxSzqg2E/Gk7PvS4rMQ1VgB2BdwsKBrTVlISaiA=;
	b=CBAQ28SeJ+7wXVyUjkTKqyFL2iPNzpQH8UxE3wewhXrpijuRNT2B6dIT5mxMEgG0Aovi
	 gxIeDzWGJcVP0dgD+VU+7gTWSjHuNseEWvLXsxqfFkenUvzdwjg6SDn3qSgQOmND8bX39
	 3NCQvXUY0/C9ADkJm4XbKR93ubWZ0xeeC+8t+s6WzC0Ao0jFFA1LrqqSEJp6mDtdBL1D/
	 naExfj2nblefE9D8nD0bMuckkomtb6wuycXMeKgkNHJidOPGSEIv8Ct+IjwEvQqhqVWeg
	 7ucFACWcI8Y2SCDdZxpCtvuZ++RS+lIIbQr8Ogru4uSm8altEiT7p5mDE2vWDglplKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yi+SA6pf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0226A606A31D;
	Tue,  8 Dec 2026 12:27:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yi+SA6pf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 738B71F0092B;
	Tue,  8 Dec 2026 12:27:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796732853;
	bh=fOW1oxSzqg2E/Gk7PvS4rMQ1VgB2BdwsKBrTVlISaiA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Yi+SA6pfFCkTdvWh9ppJBIvAKwjkucR9kEc61QCfsxzzxbv0jxBlKAgTM5XcuvEgl
	 g0/m9d2+Qg1KV9p0dAILqUUHdO4LoqeyVPgBFpy0iMQUhlXeM7cD429jnscqY2zMEE
	 w0mWQgziryvSNgQqcTqp17Fjiw+V3KGg7KZTlzJYn7YW2wNhJbKm0CHKtwcKWEEPNc
	 ACQnqLSgUvzGo4s+NbUSTIUY3rp/WzHTGcrUCVt9APUuArd+1gNyKgOXoHNQdFw2Ms
	 fW8n55lcUtuvw9eS3R8OUOIMWCWuS0jUbz0e91BEOVvnraKR4SHLLJtUuv5fxLEfaS
	 oosGmSgsde9OQ==
Date: Tue, 8 Dec 2026 12:27:30 +0000
From: Tzung-Bi Shih <tzungbi@kernel.org>
To: Xi Pardee <xi.pardee@linux.intel.com>
Cc: Rajneesh Bhardwaj <irenic.rajneesh@gmail.com>,
	Hans de Goede <hansg@kernel.org>,
	Ilpo =?iso-8859-1?Q?J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org,
	tfiga@chromium.org
Subject: Re: [PATCH v4 3/3] platform/x86/intel/pmc: Disable ACPI PM timer
 during suspend on Panther Lake
Message-ID: <axf3sofn8jE5A0og@google.com>
References: <20261119030117.3943303-1-tzungbi@kernel.org>
 <20261119030117.3943303-4-tzungbi@kernel.org>
 <7a638e79-84b3-456a-9385-d25ca88cca5c@linux.intel.com>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <7a638e79-84b3-456a-9385-d25ca88cca5c@linux.intel.com>

On Mon, Dec 07, 2026 at 04:37:43PM -0800, Xi Pardee wrote:
> On 11/18/2026 7:01 PM, Tzung-Bi Shih wrote:
> > When the ACPI PM timer is enabled by firmware on Panther Lake to drive
> > wdat_wdt, leaving it running during s2idle prevents S0i2.2 entry
> > (staying in S0i2.1).
> > 
> > Populate acpi_pm_tmr_ctl_offset (PWRMBASE + 0x18fc) and
> > acpi_pm_tmr_disable_bit (BIT(1)) in ptl_pcdp_reg_map to disable the
> > timer during suspend.
> > 
> > Tested on a Panther Lake Android desktop device (coreboot with
> > CONFIG_USE_PM_ACPI_TIMER=y, kernel 6.18 with CONFIG_X86_PM_TIMER=n,
> > wdat_wdt not active):
> > 
> > - Without patch:
> >      S0i2.1: 100.00% (345,382 ms), S0i2.2: 0.00% (0 ms)
> > - With patch:
> >      S0i2.1: 0.00% (11 ms), S0i2.2: 99.99% (343,699 ms)
> 
> Thanks for version 4.
> 
> The S0i2.2 results look good, but they were collected with
> CONFIG_X86_PM_TIMER=n. With =y, the toggle runs from the acpi_pm clocksource
> callbacks, which is only compile-tested.
> 
> That is also the path where e86c8186d03a (merged in v6.12-rc1, then
> reverted) hit "BUG: Invalid wait context".
> 
> Could you test PTL with CONFIG_X86_PM_TIMER=y and CONFIG_PROVE_LOCKING=y,
> and add the results to the commit message?
> 
> • S0i2.x residency across suspend/resume.
> • No lockdep, wait-context or clocksource warnings in dmesg after several
> cycles.

Added the test result in v5[1].

[1] https://lore.kernel.org/all/20261208122218.1180301-4-tzungbi@kernel.org
