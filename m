Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261540;
	b=Ha39xLCYJ7vpSMC5YHvOXsix6Gxqtvkq683+4Hd9W9hQJ6sdxtK05Tgika1raD2dvwB/
	 Fsvd2M7hfzOOVzZsXEu0pJaLiSh8EI5l0iQZpqRHigHo5p4mDDC2fItlI4q2zIq0nTwKr
	 OK8SSzWJuSb4+xF6kk3X01zlq6OflvOhi0+QNau+tsXd1Tc9vPUtURxKRn8C8AwXNiWDY
	 7Dn2aLM9HZbvYKHonibFRMDFwUTMy9h0sX8YCW4W3qT4/+TNHMNFHMP0I/aWVwGF0YwuC
	 W+z7h8QFQXhkbe6ATo/OoqaRV1HULpqYQ0+5sTIhnFNjTRaYz7YqtgGn5TKj+xWUqUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261540;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=QlO9CYq6QcOj1TTMlzE26avCIvV60r2rDrThTKrs5m8=;
	b=rY34P9O/wWcFMHiIK+Nz9RVgzw4QtvIjWR64Y/FVSz/6UaNg0CCYqU7f2CfM61nMNd9p
	 8bv+au5YLs5gtOmkkArl9FU7hOCipVlUUt7yPLAqb1S6muZafFaztcDlWtfTxNkOPgjyC
	 sSZ+H82+T/+zACL4gdLT0WS2ymOckr6BjLH+aXZLg1MHKMMgV2Lz4EwMjWs6ptL1EKisA
	 5V95gJ+wPNjoREBkP8vynmvCmFLISdL66OLUUAJMqh2dU7bQodMdDl0KSXew560DARC3t
	 q/Q0ygrkiXxD0cXC9TUR70P6/Y1kXNbDzir597QVkZWDNlso5b1dpszMkZ7oGSqHLrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Yj8K/7lL";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C3D4606A327;
	Mon, 14 Dec 2026 15:18:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yj8K/7lL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 358421F01564;
	Mon, 14 Dec 2026 15:18:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797261539;
	bh=QlO9CYq6QcOj1TTMlzE26avCIvV60r2rDrThTKrs5m8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Yj8K/7lLdS+AXqOz8uU+xML+6gsvu4XmIKmTr7g6SPTI9QCpe7PSWK7uV81GNJnHi
	 ALRacvzdtnqgtSLc+rQXxvuluO0i1q45nqQVIZL49d3ETjlCmYp7BOvkqvnVAZ1t0V
	 7ngqVOc2qP6MzIbhTiWZ3bFLOBuCK6+ronkIunCIRosJslVvBa02q/VNNEU3vz+8mI
	 ZsGJrthTQXFrg36MeiCg40fSWAyQompZDWnyIgHj0LycLt/J0UvFUdUXFdXVBubhwd
	 J6RFVrDLWOcBsiGpOjT5iYbjGt0fI0gvh82odOgTPUTgI1d6A6JUSn3uchPBhmv9jI
	 lQeZVeDisaK1w==
Date: Mon, 14 Dec 2026 15:18:53 +0000
From: Lee Jones <lee@kernel.org>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Ilpo =?iso-8859-1?Q?J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Rong Zhang <i@rong.moe>, LKML <linux-kernel@vger.kernel.org>,
	"Derek J. Clark" <derekjohn.clark@gmail.com>,
	Thomas =?iso-8859-1?Q?Wei=DFschuh?= <linux@weissschuh.net>,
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
Message-ID: <20261214151853.GJ4353@kernel.org>
References: <20261213161447.3225155-1-lee@kernel.org>
 <ad5d19e59c99d0f3d1a4abeb26535a11e9692b49.camel@rong.moe>
 <20261214104950.GE4353@kernel.org>
 <060de669-e9bd-e5be-c7f8-8841182cb511@linux.intel.com>
 <ax_Rap_4d4wAprke@ashevche-desk.local>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <ax_Rap_4d4wAprke@ashevche-desk.local>

On Mon, 14 Dec 2026, Andy Shevchenko wrote:

> On Mon, Dec 14, 2026 at 12:51:16PM +0200, Ilpo Järvinen wrote:
> > On Mon, 14 Dec 2026, Lee Jones wrote:
> > > On Mon, 14 Dec 2026, Rong Zhang wrote:
> > > > On Sun, 2026-12-13 at 16:13 +0000, Lee Jones wrote:
> 
> ...
> 
> > > > Hmm, you didn't keep tags from v1. FWIW, my tags are still applicable.
> > > 
> > > Yes, looks like a missed a few tags.
> > > 
> > > Apologies for this.  I'll go collect them up and resend.
> > 
> > Okay, if that's the case, it's better you send the entire series in v3 so 
> > I can replace them all.
> 
> Note, `b4` is capable of taking tags from previous rounds if nothing changes.

Interesting, I didn't know that.

Sounds risky though - I'll follow-up with v3, as requested.

-- 
Lee Jones
