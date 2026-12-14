Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245337;
	b=kk3Tz5mGiCmNx+H6PVt4upYtePe4vGaDGmvUZ/skcS8eDIZ2KhV3juZF+wimQDrOMA1g
	 98h7lpIn367JEUWO6g3mCaJ/3RUksFXM4eesOUhD54dFTkQhWoKeIborI/LJggMyEBLPO
	 zMGSnIlTRt4H63x8fwd5pztzCDC5frt6xr0ozsuAe6w0oSQUMgYIO5anENwWcQvZPwGsK
	 jDfynvaxxaZLzLfhIZpBAbTUgwg59xaPpufN+eTgZ7xVT1F3bEPs2MPzwAYPDR6Aooh1s
	 j4mNh0CMQRkQH0AOf7twF8DNDlr6d8zGQkh4cc8Bky7y58aOwUOKCs2K40g5PY5z1fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245337;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=Gow1GWowcA/XG/JgZIyr46hxEL7tpCYHZcikqLO+0wo=;
	b=Zo5Cpw59gNXj1T01D8j78WsDQeEb7HcsV4jcs+PbmMRH9u45XObA34Ps8OavxWscdLu7
	 1Efuh9NPiWSUbyobJ4hXs3mSanAAslVz/mCMB0oPnfxacxvTV2TWQqUhBeDzR+VFKxcrZ
	 /GHjYf6/lNxuUQ7JSB/imxjz3ivBN1Q/pwEZSjR+n63WSw8Z6MmzFpODDRm0hg9S+uGJo
	 PD3pMrKsfPZVM2JwmjfpAAOB60+1CFap4D9LJ+iyHIrC3XBkl6VwLwiOa8UpeyatdMF85
	 L2J834QOak3VgLSgDgo23bADMogY2I4YZ58qwQWXgzJy2U2n9T+8nPRXCVJQNzYLrFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c3nczhkE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05E7F606A6BC;
	Mon, 14 Dec 2026 10:48:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c3nczhkE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3AF621F00936;
	Mon, 14 Dec 2026 10:48:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797245336;
	bh=Gow1GWowcA/XG/JgZIyr46hxEL7tpCYHZcikqLO+0wo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=c3nczhkEcSxZvLpjOkvCa1+BTjydvMFl/FNubvEqGrf5h429IAnVnPDX0fdQpWoZk
	 ov36rPwPo8B94GSXVMxOrgSbS/bWwcLxG0fDvEy6SrGagGE7yxRNfrNwRLzOjZvo8o
	 9YKETkjViLVPPLPn8iHwcf4id4GhPFRxK6QLJ78r4xOimVvnQKYmA6XYkCrq+Tqfzp
	 BKGF9wrhlD6PMe5qxfpeIcTeIJwziXKPqc9QdyURGMIuJHpiZ6YiyVMCQSSdTkMnW0
	 FlBvXTciGYGYAgQY1xJP1Gqjy0Ait8A3hO/fT5jcFBmdqvTT7c4PzAUKVn/ZV8erGe
	 oEKenCr8K8WMQ==
Date: Mon, 14 Dec 2026 10:48:50 +0000
From: Lee Jones <lee@kernel.org>
To: Ilpo =?iso-8859-1?Q?J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: LKML <linux-kernel@vger.kernel.org>,
	"Derek J. Clark" <derekjohn.clark@gmail.com>,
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
	platform-driver-x86@vger.kernel.org, Rong Zhang <i@rong.moe>,
	Shyam Sundar S K <Shyam-sundar.S-k@amd.com>
Subject: Re: [PATCH v2 00/10] platform/x86: Fix lifetime, bounds, overflow,
 and IRQ ordering bugs
Message-ID: <20261214104850.GD4353@kernel.org>
References: <20261213161447.3225155-1-lee@kernel.org>
 <5a15376d-4119-f833-97f5-700ddafad8ce@linux.intel.com>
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
In-Reply-To: <5a15376d-4119-f833-97f5-700ddafad8ce@linux.intel.com>

On Mon, 14 Dec 2026, Ilpo J‰rvinen wrote:

> On Sun, 13 Dec 2026, Lee Jones wrote:
> 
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
> > 
> > Cc: "Derek J. Clark" <derekjohn.clark@gmail.com>
> > Cc: "Ilpo J‰rvinen" <ilpo.jarvinen@linux.intel.com>
> > Cc: "Thomas Weiﬂschuh" <linux@weissschuh.net>
> > Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
> > Cc: Basavaraj Natikar <Basavaraj.Natikar@amd.com>
> > Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>
> > Cc: Hans de Goede <hansg@kernel.org>
> > Cc: Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
> > Cc: Jorge Lopez <jorge.lopez2@hp.com>
> > Cc: Kees Cook <kees+treewide@kernel.org>
> > Cc: Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>
> > Cc: Linus Walleij <linusw@kernel.org>
> > Cc: Mario Limonciello <mario.limonciello@amd.com>
> > Cc: Mark Pearson <mpearson-lenovo@squebb.ca>
> > Cc: Muhammad Bilal <meatuni001@gmail.com>
> > Cc: platform-driver-x86@vger.kernel.org
> > Cc: Rong Zhang <i@rong.moe>
> > Cc: Shyam Sundar S K <Shyam-sundar.S-k@amd.com>
> > 
> > Lee Jones (10):
> >   platform/x86/amd: pmc: Release devres group before pci_dev_put()
> >   platform/x86/amd: pmc: Check SMU command errors when fetching DRAM
> >     address
> >   platform/x86: hp-bioscfg: Propagate negative instance ID on attribute
> >     store
> >   platform/x86: hp-bioscfg: Avoid integer overflow in
> >     audit_log_entries_show()
> >   platform/x86: hp-bioscfg: Store sysfs kobj only after
> >     sysfs_create_group()
> >   platform/x86: hp-bioscfg: Account for alignment padding in
> >     hp_get_integer_from_buffer()
> >   platform/x86: lenovo-yogabook: Free IRQ before yogabook_remove()
> >   platform/x86: lenovo-yogabook: Request IRQ after yogabook_probe()
> >   platform/x86: x86-android-tablets: Avoid use-after-free of adap->dev
> >     on error
> >   platform/x86: x86-android-tablets: Put local pinctrl on error in
> >     Lenovo codec init
> 
> Hi,
> 
> Since these are largely independent, I did now take non-hp-bioscfg 
> changes from this series. Muhammad has a few comments on the hp-bioscfg 
> ones.

Thank you.  I'll go look at Muhammad's feedback now.

-- 
Lee Jones
