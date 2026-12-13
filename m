Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797180787;
	b=hAnrmBOODZuykVL9fj95a8Hb+HYcRSeOgOxsr/60gpMIu8MKhB9wgPuRYImnszNiIlLH
	 EIK6jN/3oyH1Ku3zcXD/LBDxahoVHViHSZcCncn0Oinj463flUBdT6gROysfqqdfoatyC
	 t+HMdlOSASYc1yzc3hXpz9TWyQFPf4Kfh9dBxv5Ql5rU2Srwkb/eaiu1sneDkv8RwNq7b
	 gtDuEfPJsY28o8yIA/RW00Ee+/WUpELh0AnTYIXZH6w16qXch/nqY3peHcsIBr7QQF7Gp
	 m+Q00fXtkHfU8i5goAqtz8jBKT01rYBJHG7f0d9vqBACkUTqahGVN5OfacFqqdkmrxQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797180787;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date:
	 MIME-Version:User-Agent:X-ZohoMailClient;
	bh=tEYOjgWeWbZmeiETZZkZF8MicTiStgR3xMdAbzbnYWI=;
	b=3P3uHolbQVtvqpbExfrbEo8MquYsN52dGmJbu8plYAu5WbgLU7QbmP16nmcdRrFjUjQS
	 1Ghqmi5XqgeH6KiDXl5sq7Ka6btj9UVNPwjU2sYioDkhMoFMTmN+5ZTv5VdBO08pt06A8
	 IXs4R4E9RlndnlI9gNXR6KWQp2QXpopoHThJ8ys6bfSieFzXN49GEfqgv0+TLqH7QFTt3
	 RaBSZAJwUx/KI5dnje2dQ34M/Nj5J8uSMJR/59EqaYI9HrFVisoMHL79/FJ/la/cxoThP
	 MQ+YxWId6ghmE/ZkSSjdljRc+v8U4L5rJfzkBe9eJhQ+MtMKSQIk3FoBdlUZo4dB/6Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=pDozPpK4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.14
Received: from sender6-op-o14.zoho.com (sender6-op-o14.zoho.com [165.173.180.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9B21606A31D;
	Sun, 13 Dec 2026 16:53:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9B21606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=pDozPpK4
ARC-Seal: i=1; a=rsa-sha256; t=1797180768; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=EslcnMLb/BiXG525+zmaifQtSZ0X3AE6cscYR9TaSLzZlSTy06iAFnJl7ivxKsq/1zEbFM/TMjzD5V4LZ7r9613nogYVrObnhAmlxVXLlAdDWuFO/2MiobFhP9zEhE9XI+BDH7+DruBunCKyuchQ6vNRG/vpk8/rwHGYDJiR2aI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797180768; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=tEYOjgWeWbZmeiETZZkZF8MicTiStgR3xMdAbzbnYWI=; 
	b=lHlRO8v4BGAle/5QvG+BEMSgp0jLYjED1m5qvSDkspWa+snLRPRWGecgZ8ptIfCr/a5QHCbl0ElG7lfUlNAt1qmEuZjtnm8yz3x+j1Z5IDlcFStVghjmW/hQh3QfMqsEBklyK51xIKBGpTnNDq1G8U2+3Pe04tJSpT61mF49VXw=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=pDozPpK4FSfb3xE26AtY1mfADEb1NhT9ymirrFgpuVZThxWPdIYiJPPCKAxa1azLgM6evnqJRtCQnKWqEiMy8vGothD5R6ZjCtI3EYeMj5ZJjMLpT4EHFr2vx1dQzW9wds1NuMD9qGkTNlFIXVJNdTv2Uz0JO21iRj8eyTX+MJfnfTtclDSf0uZA6oQJCvUqqX416/RxBJ9k42ddCBFsjRapgWuBkp+HoPZ0GXhtUAqPaGOnKFk5qhvbGMdZ50F9Zq7+FFb1ZhjBBWKJa4WTAqgP1NvXb53msRXf/EpjUgdObiXvAZoVksV2Eq6/0dtyxVBFtclLh0izMDCwxvKaKQ==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=tEYOjgWeWbZmeiETZZkZF8MicTiStgR3xMdAbzbnYWI=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797180766820945.8073805936206;
	Sun, 13 Dec 2026 08:52:46 -0800 (PST)
Message-ID: <ad5d19e59c99d0f3d1a4abeb26535a11e9692b49.camel@rong.moe>
Subject: Re: [PATCH v2 00/10] platform/x86: Fix lifetime, bounds, overflow,
 and IRQ ordering bugs
From: Rong Zhang <i@rong.moe>
To: Lee Jones <lee@kernel.org>
Cc: linux-kernel@vger.kernel.org, "Derek J. Clark"
 <derekjohn.clark@gmail.com>,  Ilpo =?ISO-8859-1?Q?J=E4rvinen?=	
 <ilpo.jarvinen@linux.intel.com>, Thomas =?ISO-8859-1?Q?Wei=DFschuh?=	
 <linux@weissschuh.net>, Andy Shevchenko
 <andriy.shevchenko@linux.intel.com>,  Basavaraj Natikar
 <Basavaraj.Natikar@amd.com>, Dmitry Torokhov <dmitry.torokhov@gmail.com>,
 Hans de Goede	 <hansg@kernel.org>, Harshit Mogalapalli
 <harshit.m.mogalapalli@oracle.com>,  Jorge Lopez <jorge.lopez2@hp.com>,
 Kees Cook <kees+treewide@kernel.org>, Kuppuswamy Sathyanarayanan	
 <sathyanarayanan.kuppuswamy@linux.intel.com>, Linus Walleij
 <linusw@kernel.org>,  Mario Limonciello <mario.limonciello@amd.com>, Mark
 Pearson <mpearson-lenovo@squebb.ca>, Muhammad Bilal	
 <meatuni001@gmail.com>, platform-driver-x86@vger.kernel.org, Shyam Sundar S
 K	 <Shyam-sundar.S-k@amd.com>
In-Reply-To: <20261213161447.3225155-1-lee@kernel.org>
References: <20261213161447.3225155-1-lee@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Date: Mon, 14 Dec 2026 00:47:36 +0800
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Evolution 3.62.2-1 
X-ZohoMailClient: External

Hi Lee,

On Sun, 2026-12-13 at 16:13 +0000, Lee Jones wrote:
> These issues were reported by Sashiko.
>=20
> This series addresses ten Critical and High severity reports across
> platform/x86 drivers, rebased onto linux-next.  The fixes cover devres
> and SMU error handling in amd/pmc, attribute store error propagation,
> integer overflow, sysfs kobj lifetime, and alignment padding in
> hp-bioscfg, probe/remove IRQ ordering in lenovo-yogabook, and error
> teardown in x86-android-tablets.
>=20
> v1 =3D> v2:
>  - Rebase onto latest linux-next
>  - hp-bioscfg (patch 3): refactor ATTRIBUTE_PROPERTY_STORE() and
>    store_password_instance() to use __free(kfree) and early error exits
>    per Ilpo Jarvinen
>  - lenovo-yogabook (patch 8): move yogabook_remove() into an
>    error_remove: unwind label per Ilpo Jarvinen

Hmm, you didn't keep tags from v1. FWIW, my tags are still applicable.

Thanks,
Rong

>=20
> Cc: "Derek J. Clark" <derekjohn.clark@gmail.com>
> Cc: "Ilpo J=C3=A4rvinen" <ilpo.jarvinen@linux.intel.com>
> Cc: "Thomas Wei=C3=9Fschuh" <linux@weissschuh.net>
> Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
> Cc: Basavaraj Natikar <Basavaraj.Natikar@amd.com>
> Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>
> Cc: Hans de Goede <hansg@kernel.org>
> Cc: Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
> Cc: Jorge Lopez <jorge.lopez2@hp.com>
> Cc: Kees Cook <kees+treewide@kernel.org>
> Cc: Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.co=
m>
> Cc: Linus Walleij <linusw@kernel.org>
> Cc: Mario Limonciello <mario.limonciello@amd.com>
> Cc: Mark Pearson <mpearson-lenovo@squebb.ca>
> Cc: Muhammad Bilal <meatuni001@gmail.com>
> Cc: platform-driver-x86@vger.kernel.org
> Cc: Rong Zhang <i@rong.moe>
> Cc: Shyam Sundar S K <Shyam-sundar.S-k@amd.com>
>=20
> Lee Jones (10):
>   platform/x86/amd: pmc: Release devres group before pci_dev_put()
>   platform/x86/amd: pmc: Check SMU command errors when fetching DRAM
>     address
>   platform/x86: hp-bioscfg: Propagate negative instance ID on attribute
>     store
>   platform/x86: hp-bioscfg: Avoid integer overflow in
>     audit_log_entries_show()
>   platform/x86: hp-bioscfg: Store sysfs kobj only after
>     sysfs_create_group()
>   platform/x86: hp-bioscfg: Account for alignment padding in
>     hp_get_integer_from_buffer()
>   platform/x86: lenovo-yogabook: Free IRQ before yogabook_remove()
>   platform/x86: lenovo-yogabook: Request IRQ after yogabook_probe()
>   platform/x86: x86-android-tablets: Avoid use-after-free of adap->dev
>     on error
>   platform/x86: x86-android-tablets: Put local pinctrl on error in
>     Lenovo codec init
>=20
>  drivers/platform/x86/amd/pmc/mp2_stb.c        |  4 +-
>  drivers/platform/x86/amd/pmc/pmc.c            | 11 ++++-
>  drivers/platform/x86/hp/hp-bioscfg/bioscfg.c  |  8 ++--
>  drivers/platform/x86/hp/hp-bioscfg/bioscfg.h  | 41 +++++++++++--------
>  .../x86/hp/hp-bioscfg/passwdobj-attributes.c  | 32 +++++++--------
>  .../x86/hp/hp-bioscfg/spmobj-attributes.c     | 11 +++--
>  .../x86/hp/hp-bioscfg/surestart-attributes.c  | 17 ++++++--
>  drivers/platform/x86/lenovo/yogabook.c        | 22 +++++-----
>  .../platform/x86/x86-android-tablets/core.c   | 12 ++++--
>  .../platform/x86/x86-android-tablets/lenovo.c |  2 +-
>  10 files changed, 96 insertions(+), 64 deletions(-)
