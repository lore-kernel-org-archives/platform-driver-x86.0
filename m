Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245396;
	b=dAwc+CAKGJtRPapS18w7OuHg91VLNddFc8MiIHcSBzkmvGj0ZEUm0iyCeh57POEkm1Fv
	 i5o/qM0dhYwoPofWWz4VPZEts/0TaWleuFkRO7YP61KvxFdS9AQWKgtQVGfMYq0MzEITk
	 cByjxIY7Iroi1P2+ciPsFT8gf2CSs0poEHBuLcMbSyiTKSDOkfWpXtgaZxxscamNsurd9
	 em0Ic0NoZxPS+64ynDKtRTYLzMKSRh0JtpDgf3fUKiMl6KgPT5GGC0iOCKqI9H5jTWwIV
	 10J1dMzxZrwdEgezKUnA9VGM8ZkyxDFYdasMBKoXo7iehjJvyMLRMXl+Y2JlDM0M6gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245396;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Vl0Ws89DNEqQsJ0ZyR4MipUrWEOvS6+7h9dgjW2DuVI=;
	b=QTSQJ2izrlltQJNgplaSXLlsQZorh6WNkyNt1yr6lRWYLNATZKszi5LV98H0hLRiDJRK
	 2kgAQExlXhGzT+iSqKF3bTNAztU+sJKF84inIVg39V/fBZ5MD42b8Er4Vsq282BGeZ6Xq
	 J+GmaCEmKPDGNb6M9NvEO8bkK6t67jLIc2dyyjV0Ae+pesJA+LsNQE9P351HnjvM1Qknd
	 0z6X5xsuj9cWJRXjP9SuKsxxnWP7jiyrplaXd+NJpz25j4CkG9y8L9TUpsFhx+pcSQYqw
	 RvuMMgD2xUg9pjgm+1T28fOXnv9X3u3DLNd4Vc1ERNKbY8Z1zyHaLPmKzkdZMoGMy0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fvFxK4iE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BABD6606A329;
	Mon, 14 Dec 2026 10:49:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fvFxK4iE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A8E571F01563;
	Mon, 14 Dec 2026 10:49:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797245396;
	bh=Vl0Ws89DNEqQsJ0ZyR4MipUrWEOvS6+7h9dgjW2DuVI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=fvFxK4iE2ispdUIiicgdxOkvQS6Q/t64psNxqVAXIK4ZQqPQk5OnmqaZwmmSWKPKq
	 fXJh1cuGdpJeOhFgx5LmshFn2vyXW677PtCPCBxq9H7NkI5bRbN3jIORIusNQ9tm4I
	 Qbd3soAqXcQ+jTE1Z677nyFuf/aAddqbIGbgCi8w9Eh315MyqTekwRNeuglHSYxrtl
	 ElaCcjgUkQXJU/DAhQo6RtpC9aSekXBLpM4vXpm6UA5b8HYQg3AhLjO6Nay8I9d4Gs
	 UQy6GWAQOoCD2GE0C+ZULzGewX1K9CbTI4vHjWRqyeoC1doh/77utpsTIn3SDx134d
	 RWRDPHFbbID/w==
Date: Mon, 14 Dec 2026 10:49:50 +0000
From: Lee Jones <lee@kernel.org>
To: Rong Zhang <i@rong.moe>
Cc: linux-kernel@vger.kernel.org,
	"Derek J. Clark" <derekjohn.clark@gmail.com>,
	Ilpo =?iso-8859-1?Q?J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Thomas =?iso-8859-1?Q?Wei=DFschuh?= <linux@weissschuh.net>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Basavaraj Natikar <Basavaraj.Natikar@amd.com>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Hans de Goede <hansg@kernel.org>,
	Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>,
	Jorge Lopez <jorge.lopez2@hp.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>,
	Linus Walleij <linusw@kernel.org>,
	Mario Limonciello <mario.limonciello@amd.com>,
	Mark Pearson <mpearson-lenovo@squebb.ca>,
	Muhammad Bilal <meatuni001@gmail.com>,
	platform-driver-x86@vger.kernel.org,
	Shyam Sundar S K <Shyam-sundar.S-k@amd.com>
Subject: Re: [PATCH v2 00/10] platform/x86: Fix lifetime, bounds, overflow,
 and IRQ ordering bugs
Message-ID: <20261214104950.GE4353@kernel.org>
References: <20261213161447.3225155-1-lee@kernel.org>
 <ad5d19e59c99d0f3d1a4abeb26535a11e9692b49.camel@rong.moe>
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
In-Reply-To: <ad5d19e59c99d0f3d1a4abeb26535a11e9692b49.camel@rong.moe>

On Mon, 14 Dec 2026, Rong Zhang wrote:

> Hi Lee,
> 
> On Sun, 2026-12-13 at 16:13 +0000, Lee Jones wrote:
> > These issues were reported by Sashiko.
> > 
> > This series addresses ten Critical and High severity reports across
> > platform/x86 drivers, rebased onto linux-next.  The fixes cover devres
> > and SMU error handling in amd/pmc, attribute store error propagation,
> > integer overflow, sysfs kobj lifetime, and alignment padding in
> > hp-bioscfg, probe/remove IRQ ordering in lenovo-yogabook, and error
> > teardown in x86-android-tablets.
> > 
> > v1 => v2:
> >  - Rebase onto latest linux-next
> >  - hp-bioscfg (patch 3): refactor ATTRIBUTE_PROPERTY_STORE() and
> >    store_password_instance() to use __free(kfree) and early error exits
> >    per Ilpo Jarvinen
> >  - lenovo-yogabook (patch 8): move yogabook_remove() into an
> >    error_remove: unwind label per Ilpo Jarvinen
> 
> Hmm, you didn't keep tags from v1. FWIW, my tags are still applicable.

Yes, looks like a missed a few tags.

Apologies for this.  I'll go collect them up and resend.

-- 
Lee Jones
