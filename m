Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797851839;
	b=0gd+hu+QO8TBkw+jHBbPNOQlPG4hY/hxBw7te24gV3XD+jxXDLcNgTNlw2jagy6aFdJK
	 IpR6RvRWKsZvGDJHVTP+s29qxXfpqA4DlDKTtVWA5Sdl2OuKVlCwIfOoUyW8uD/6i708n
	 VUGDg8/Sp14NO/TwKNwVPnKJAsphKcYzen+km4I1NDN97sfxiTfpubL0SvtjrXsmZnpRz
	 EhCJPqR2QFqfV+FlK07qRQ/I6Dn0srlVUPgoXqwN9ITQOvs0u4w6BBfSOsBIj6zdK1yby
	 QJN7jA1l+f6+60Z3zUDIknV87XRsL1/OanQM3n2urHtE/hBs5y+nOMYOltIcM4HsvRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797851839;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=kSvvU1GjFqCl26qq/XvbQvDmulB94C0Hm0JbM+E4Ap0=;
	b=0ClzDh/JGR9ril4np6aTpnWcCNCYlbgHbsdGt4uw1DYGYRx1xcldKpwPT7L6HUpFDOiT
	 QAspzP67xbv6/j84pcKUbRAZhV/aQ0m8VEMK+ihY1A8vZARf+5fxhdZFi5CBg0s8LgVqf
	 ZqNHMwflwGbACf34t2y5Im3NC5McQX/jMo9tXNOweYOmg0Gq2Bhfrm4No0j+Mpa7nMf6g
	 Dk5/H+HKvCJU9j2BrgOkDOrIka/4MuAi1ZAHF3W4plIh26FQ9aGa4x53jmZQ+H8cCPcIZ
	 rEs1N/RG+e1g79qfGAfea2EeqfKnHaTiSloKzga5qklWJphTy+aRBl4MdsVM1SD3vYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iMDYsy4d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B425606A31A;
	Mon, 21 Dec 2026 11:17:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iMDYsy4d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E501F1F000D9;
	Mon, 21 Dec 2026 11:17:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797851838;
	bh=kSvvU1GjFqCl26qq/XvbQvDmulB94C0Hm0JbM+E4Ap0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=iMDYsy4d3k984JKAWvq6/o6crPDgYHxhTVdbeG0p3DWofp6fbas0pcqAxuFMbA7SI
	 fQaF3ymJpGvoPbboqw6zZDdFpGuDBmgcJZd3XuVo+di+sAHOPka3Zst1UsFW/0ZmX+
	 C2hTl0nr5hJn4qZb/DVNsW+io+rnHqps603+z8rG5PZCrnK2RoI+JuqSph30OOFTO1
	 1SQLWiY/bAIM2eCnJD5G0KCxll6qBemWHv1LdcvXttJzpbZetuIWXFBOlNnCq+ogTb
	 TQlR5epz9g0hNkR1k+7vkr1TrsAWtLdf7YPS70PED7rPZQsDJd4muv56qxmzsR+cST
	 ynKlhPd0V2fZw==
Date: Mon, 21 Dec 2026 11:17:13 +0000
From: Lee Jones <lee@kernel.org>
To: Ilpo =?iso-8859-1?Q?J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: linux-kernel@vger.kernel.org,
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
Subject: Re: [PATCH v3 00/10] platform/x86: Fix lifetime, bounds, overflow,
 and IRQ ordering bugs
Message-ID: <20261221111713.GD13269@kernel.org>
References: <20261216145656.2305738-1-lee@kernel.org>
 <179763890500.7007.328414563207302229.b4-ty@b4>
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
In-Reply-To: <179763890500.7007.328414563207302229.b4-ty@b4>

On Sat, 19 Dec 2026, Ilpo Järvinen wrote:

> On Wed, 16 Dec 2026 14:55:42 +0000, Lee Jones wrote:
> 
> > These issues were reported by Sashiko.
> > 
> > This v3 resends the full ten-patch series as requested by Ilpo Jarvinen
> > so the entire set can be replaced cleanly with all collected review tags
> > and the latest hp-bioscfg review feedback folded in.
> > 
> > v2 => v3:
> >  - Rebase onto latest linux-next
> >  - Collect all v1 and v2 Reviewed-by tags on unchanged patches (Mario
> >    Limonciello, Rong Zhang, Muhammad Bilal, Hans de Goede, Mark Pearson)
> >  - hp-bioscfg (patch 4): also bound firmware count by LOG_MAX_ENTRIES
> >    (254) per Muhammad Bilal and fix Fixes tag to point to
> >    surestart-attributes; drop prior Reviewed-by tags following rework
> >  - hp-bioscfg (patch 6): express alignment and read width using
> >    sizeof(*integer) and a u32 pointer per Muhammad Bilal; drop prior
> >    Reviewed-by tags following rework
> > 
> > [...]
> 
> Thank you for your contribution, it has been applied to my local
> review-ilpo-next branch. Note it will show up in the public
> platform-drivers-x86/review-ilpo-next branch only once I've pushed my
> local branch there, which might take a while.
> 
> FYI [if applicable to your patch], as per Linus' policy change, also
> fixes are mostly routed through for-next unless the fix is for a
> commit introduced in the most recent cycle or is clearly a regression
> fix.
> 
> The list of commits applied:
> [01/10] platform/x86/amd: pmc: Release devres group before pci_dev_put()
>         commit: d26190e4cf056ce2256516338253a443f27613c3
> [02/10] platform/x86/amd: pmc: Check SMU command errors when fetching DRAM address
>         commit: 29991c4417d29b7c3ececcdc98803951389890fa
> [03/10] platform/x86: hp-bioscfg: Propagate negative instance ID on attribute store
>         commit: 330dc5bf003412dadff81cc2a4e613c9c8b12486
> [04/10] platform/x86: hp-bioscfg: Avoid integer overflow in audit_log_entries_show()
>         commit: 00aa89c91a39495040baeb623cb73a09c883246c
> [05/10] platform/x86: hp-bioscfg: Store sysfs kobj only after sysfs_create_group()
>         commit: cde14f9b4a507a5011290ae605d668f0be59a72d
> [06/10] platform/x86: hp-bioscfg: Account for alignment padding in hp_get_integer_from_buffer()
>         commit: 6e3b7498bbb079a2955cac9b86365bc070ad8c28
> [07/10] platform/x86: lenovo-yogabook: Free IRQ before yogabook_remove()
>         commit: 58c3ecce9f2ef815caf4651fe2a7c20baa4c007d
> [08/10] platform/x86: lenovo-yogabook: Request IRQ after yogabook_probe()
>         commit: d5097945ff7e7a6046ea718df2ecf10845d7df66
> [09/10] platform/x86: x86-android-tablets: Avoid use-after-free of adap->dev on error
>         commit: 967d1e5f2d6143ff936e339d760ed677a8d1d01d
> [10/10] platform/x86: x86-android-tablets: Put local pinctrl on error in Lenovo codec init
>         commit: 4962d79f7da3f4f68fe82d4223544bd28cb3e1fe

Superstar!  Thank you, Ilpo.

-- 
Lee Jones
