Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796733302;
	b=ozXPKLFPfgCwihr6hSyhHzyUB1wFvMshW54XF7y/9D3/57ODthubQ6aT41huSUtVp7FI
	 Y4GPT1fEV+BkpjbRnYQ6t2IJqt7UGFpRGINas9swWYEXKn5sfH2f+K/df0gmXbdF4Zu8T
	 +kTbGMGS3dZxjF+ujGlVPkEvxVOM5CI8wjywpuTpBhzM9ZKRHME0hKQsboSHxOek27r2K
	 ffUP+wCv8TLpFEZWjVcA3GWoJTW8+lfvbTkS56tsXhzHaSp2lFDsbAs9YDgZBPxblQzpZ
	 KPph6lr2Ozkjnu38AS1Jtu3U8Ikw9bD+3y8B24lSW1bRf0QTbrP4ykdk0CRGsxyW6Dg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796733302;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date:
	 MIME-Version:User-Agent:X-ZohoMailClient;
	bh=MkG1T7MswaETXrfgr0Pho7FSA5bpwPmc7qt3lgmLU5E=;
	b=YQx66pmwE4RMid1OUh/myl9m6WOiWQjah1sDncQK+1r/A4LB82Qxc7AB6pJTO+/PF4Nk
	 dPaI006K2cEhKTz6RMSId1wyTJAxlALaFohYbkVyXvqYSQtfohM5v8dzVuVRncuaR1zHJ
	 XyYov2Fd+u766svQabfjo4u7cDNQRupgvo2Bctwm3kBo0oJPEuqTa7jsKhBbnSKNEb4TR
	 Om4Iz00a5IOCSy9r9nw1jc0CC97JbOOB8rf5GsZaC1Lc5lWrHVoVZ9c1w7z6LKTbZmLuL
	 ZceSNYcB5CJa6qfLsXXfwTCQGwW7B/Idix2gEWuJVYsWFf5NHwf9jRa7uM7BXgrWmxQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=h3lxz4LT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.11
Received: from sender6-op-o11.zoho.com (sender6-op-o11.zoho.com [165.173.180.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFF79606A335;
	Tue,  8 Dec 2026 12:35:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFF79606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=h3lxz4LT
ARC-Seal: i=1; a=rsa-sha256; t=1796733284; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=Aa10fgdFdHXwcEWQjvB3TOVmruLvHlixW+Caqhdp4zACFFCzCQ4CNceNOyz8AlPOzJqWz+3EYqy8i1vk2H2y69lTW3hAUAEJZ2f02ld62yzq7sk2v03AdxgdYAM8SvZs7TocgmMLGI7b19bl+74DDSr6zydYjjd4HervhahJJTo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796733284; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=MkG1T7MswaETXrfgr0Pho7FSA5bpwPmc7qt3lgmLU5E=; 
	b=XOm5zMPfEUDEX4DF7ACa3T+Fu+ES0+yIWq+B/+3qk2ruCbZ2hGL9/OxAngrvVXCg1UhE9k5nEo+8x3BWfCLvPWf+UKqAmLeXYf10eRUJrXccaAWRYPTxH1oynx4GxMr4Mtxnrq7xnIsBWieWJjB5AAWZMN0iU34IqU3GfjchhCs=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=h3lxz4LTutVKoYL3zNWtDYXL9tx9RwyWoFwfivqeThRg8hBKgocbP3rznAr8t6n2WfsBGdEA+5j4CWeLpJsQJTvjAKVVFWoRDTw4ehMJkbKEB7T5DQlT5g1swUkJNRJX512lB3LomblOXmJksCXC8Wf+HrUVi7r/aGzppOqSW64RWKftGTHIc9MmLV4isgYJyuBevASlhlkjlTWlIONChHADnUJiMaJYs5o9rhuFyC612ArwX6YQiE6QmAaMu57U0jfkVtXSdo6s2s0TOdfaUfrktwoRqPM/WHGy6mRKFXXnVdaouvQ7fwJvOU2kRMe7Jur8E5jPLNCIxa/3t/JOMQ==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=MkG1T7MswaETXrfgr0Pho7FSA5bpwPmc7qt3lgmLU5E=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796733280622728.2940438672086;
	Tue, 8 Dec 2026 04:34:40 -0800 (PST)
Message-ID: <79991341787e85c7baeafedfb2dd0b1788b2f2ab.camel@rong.moe>
Subject: Re: [PATCH 00/10] platform/x86: Fix 10 critical and high bugs
 across x86 platform drivers
From: Rong Zhang <i@rong.moe>
To: Lee Jones <lee@kernel.org>
Cc: linux-kernel@vger.kernel.org, "Derek J. Clark"
 <derekjohn.clark@gmail.com>,  Ilpo =?ISO-8859-1?Q?J=E4rvinen?=	
 <ilpo.jarvinen@linux.intel.com>, Thomas =?ISO-8859-1?Q?Wei=DFschuh?=	
 <linux@weissschuh.net>, Andy Shevchenko <andriy.shevchenko@intel.com>, 
 Basavaraj Natikar <Basavaraj.Natikar@amd.com>, Dmitry Torokhov
 <dmitry.torokhov@gmail.com>, Hans de Goede	 <hansg@kernel.org>, Harshit
 Mogalapalli <harshit.m.mogalapalli@oracle.com>,  Jorge Lopez
 <jorge.lopez2@hp.com>, Kees Cook <kees+treewide@kernel.org>, Kuppuswamy
 Sathyanarayanan	 <sathyanarayanan.kuppuswamy@linux.intel.com>, Linus
 Walleij <linusw@kernel.org>,  Mario Limonciello
 <mario.limonciello@amd.com>, Mark Pearson <mpearson-lenovo@squebb.ca>,
 Muhammad Bilal	 <meatuni001@gmail.com>,
 platform-driver-x86@vger.kernel.org, Shyam Sundar S K	
 <Shyam-sundar.S-k@amd.com>
In-Reply-To: <20261207175250.1097664-1-lee@kernel.org>
References: <20261207175250.1097664-1-lee@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Date: Tue, 08 Dec 2026 20:29:00 +0800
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

Thanks for working on this.

On Mon, 2026-12-07 at 17:42 +0000, Lee Jones wrote:
> These issues were reported by Sashiko.
>=20
> This series addresses ten critical and high issues across amd-pmc,
> hp-bioscfg, lenovo-yogabook, and x86-android-tablets, grouped by
> driver.  The fixes cover devres teardown ordering, SMU command error
> checks, BIOS attribute error propagation, integer overflow, sysfs
> kobject lifecycle, ACPI buffer alignment, IRQ request and release
> ordering, and tablet error-path reference leaks.
>=20
> Cc: "Derek J. Clark" <derekjohn.clark@gmail.com>
> Cc: "Ilpo J=C3=A4rvinen" <ilpo.jarvinen@linux.intel.com>
> Cc: "Thomas Wei=C3=9Fschuh" <linux@weissschuh.net>
> Cc: Andy Shevchenko <andriy.shevchenko@intel.com>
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
>  drivers/platform/x86/amd/pmc/mp2_stb.c        |  4 ++--
>  drivers/platform/x86/amd/pmc/pmc.c            | 11 +++++++++--
>  drivers/platform/x86/hp/hp-bioscfg/bioscfg.c  |  8 +++++---
>  drivers/platform/x86/hp/hp-bioscfg/bioscfg.h  |  2 ++
>  .../x86/hp/hp-bioscfg/passwdobj-attributes.c  |  2 ++
>  .../x86/hp/hp-bioscfg/spmobj-attributes.c     | 11 ++++++++---
>  .../x86/hp/hp-bioscfg/surestart-attributes.c  | 17 +++++++++++++----
>  drivers/platform/x86/lenovo/yogabook.c        | 19 ++++++++-----------
>  .../platform/x86/x86-android-tablets/core.c   | 12 ++++++++----
>  .../platform/x86/x86-android-tablets/lenovo.c |  2 +-
>  10 files changed, 58 insertions(+), 30 deletions(-)

Reviewed-by: Rong Zhang <i@rong.moe>

Thanks,
Rong
