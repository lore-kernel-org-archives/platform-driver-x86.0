Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796700013;
	b=bDytQZQ7VN4gAHMotzhT7mJ6BcgVCBo6BPo+axaGFwfYEyMdnQv4koXKjixtGbbBMtQ/
	 Ds6WwQ5sZwdMDYUUA1F2BK7fxq0Ffg5Ahl9XgOjjt2SYUGOh30LBcZdG1SEtuh4FFbtA/
	 wh7/YweIeFrNswT2/e7ACNr7z3JF6VOII7bimeIoZHY3LUav0Blg/xJ/Rvz7Cd9UdPh7K
	 MIWCpxgBGb9O1PZWl4X88PoPozrXFC1gglOzsozHtzsL7ORdyZYcmeYLRGTyy5cNbUG+R
	 Fpog6dJrujZzgmOlyYO7qGrChX0ubv1PozqLPPDK5cIs2zWVvBXVKaxo7XVsoJgMmtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796700013;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=Kt7mTEXLiYSS+qlY5UuYFyJsgfEuqJp/zAct8K1lKv4=;
	b=GUVqXlw8G0jmf9Au3n5LtNNC2uhdEf2bs1NRCr7cdGC8SHQP69MG6pRRofZAhf3KaFHx
	 WldDo1XkRK3QruZ4auc8X9cd5DVN0H0vBIr/0GEq0MhecM3ytyI+VB2a1+Iwyyd6jH/xd
	 oB07AWHIjZ/bBG5fQGMy7NdOrekY05PtbecWF6NAZ2D8AROGcmwVRVE0c7fMI8HzialGV
	 PWz7hmfPVNW2OaHIoKYwnSXgkBzfMx6jOojruzF3QIAc4txqee6YfDCNI4bz3jG7SjXyU
	 dQLgv41WLArDL1uGcsv4qAWR7w85WCmHQzjLmoZoFBDwjlzPz97+7ds/sT0PY55cjzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CEli10nh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 070A6606A31D;
	Tue,  8 Dec 2026 03:20:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CEli10nh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 16A901F0092B;
	Tue,  8 Dec 2026 03:20:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796700012;
	bh=Kt7mTEXLiYSS+qlY5UuYFyJsgfEuqJp/zAct8K1lKv4=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=CEli10nhfGur4tsdJWjVZELCx7By/xEfkvBdrxZxrhdVZ8SqVECRxlwFvDdg0A/Rg
	 gRwmdQXk6fbN/O7+Wzp3JzY3OGsByMtBAS2cfST5N/vZdM0wQVK+n2x7yJScPhukJY
	 TYX9Q3S3LRnhXdC0HeM2CfRuSsFXHE3RkJT53wLVsU+t8Lf5I0U2YsxW2IGxyd/YwY
	 u2YdboyYkcZS7XZYyIwfU7KWgPedEQV6spXiI/tvzUQ+RBQdPCrpGBm3ClKf2EObGI
	 /HzXgomZ3zMnerrgElVVq7pnnrqwritvtTmSbVKnFufOBX+bOupKZ2IsUbMmE9KgZT
	 bz34CnA2JyUAA==
Message-ID: <e460478a-5bec-4539-953c-5fce80c176cf@kernel.org>
Date: Mon, 7 Dec 2026 21:20:09 -0600
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 00/10] platform/x86: Fix 10 critical and high bugs across
 x86 platform drivers
Content-Language: en-US
To: Lee Jones <lee@kernel.org>
Cc: linux-kernel@vger.kernel.org, "Derek J. Clark"
 <derekjohn.clark@gmail.com>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?=
 <ilpo.jarvinen@linux.intel.com>, =?UTF-8?Q?Thomas_Wei=C3=9Fschuh?=
 <linux@weissschuh.net>, Andy Shevchenko <andriy.shevchenko@intel.com>,
 Basavaraj Natikar <Basavaraj.Natikar@amd.com>,
 Dmitry Torokhov <dmitry.torokhov@gmail.com>, Hans de Goede
 <hansg@kernel.org>, Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>,
 Jorge Lopez <jorge.lopez2@hp.com>, Kees Cook <kees+treewide@kernel.org>,
 Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>,
 Linus Walleij <linusw@kernel.org>, Mark Pearson <mpearson-lenovo@squebb.ca>,
 Muhammad Bilal <meatuni001@gmail.com>, platform-driver-x86@vger.kernel.org,
 Rong Zhang <i@rong.moe>, Shyam Sundar S K <Shyam-sundar.S-k@amd.com>
References: <20261207175250.1097664-1-lee@kernel.org>
From: Mario Limonciello <superm1@kernel.org>
In-Reply-To: <20261207175250.1097664-1-lee@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 12/7/26 11:42, Lee Jones wrote:
> These issues were reported by Sashiko.
> 
> This series addresses ten critical and high issues across amd-pmc,
> hp-bioscfg, lenovo-yogabook, and x86-android-tablets, grouped by
> driver.  The fixes cover devres teardown ordering, SMU command error
> checks, BIOS attribute error propagation, integer overflow, sysfs
> kobject lifecycle, ACPI buffer alignment, IRQ request and release
> ordering, and tablet error-path reference leaks.
> 
> Cc: "Derek J. Clark" <derekjohn.clark@gmail.com>
> Cc: "Ilpo Järvinen" <ilpo.jarvinen@linux.intel.com>
> Cc: "Thomas Weißschuh" <linux@weissschuh.net>
> Cc: Andy Shevchenko <andriy.shevchenko@intel.com>
> Cc: Basavaraj Natikar <Basavaraj.Natikar@amd.com>
> Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>
> Cc: Hans de Goede <hansg@kernel.org>
> Cc: Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
> Cc: Jorge Lopez <jorge.lopez2@hp.com>
> Cc: Kees Cook <kees+treewide@kernel.org>
> Cc: Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>
> Cc: Linus Walleij <linusw@kernel.org>
> Cc: Mario Limonciello <mario.limonciello@amd.com>
> Cc: Mark Pearson <mpearson-lenovo@squebb.ca>
> Cc: Muhammad Bilal <meatuni001@gmail.com>
> Cc: platform-driver-x86@vger.kernel.org
> Cc: Rong Zhang <i@rong.moe>
> Cc: Shyam Sundar S K <Shyam-sundar.S-k@amd.com>
> 
> Lee Jones (10):
>    platform/x86/amd: pmc: Release devres group before pci_dev_put()
>    platform/x86/amd: pmc: Check SMU command errors when fetching DRAM
>      address
>    platform/x86: hp-bioscfg: Propagate negative instance ID on attribute
>      store
>    platform/x86: hp-bioscfg: Avoid integer overflow in
>      audit_log_entries_show()
>    platform/x86: hp-bioscfg: Store sysfs kobj only after
>      sysfs_create_group()
>    platform/x86: hp-bioscfg: Account for alignment padding in
>      hp_get_integer_from_buffer()
>    platform/x86: lenovo-yogabook: Free IRQ before yogabook_remove()
>    platform/x86: lenovo-yogabook: Request IRQ after yogabook_probe()
>    platform/x86: x86-android-tablets: Avoid use-after-free of adap->dev
>      on error
>    platform/x86: x86-android-tablets: Put local pinctrl on error in
>      Lenovo codec init
> 
>   drivers/platform/x86/amd/pmc/mp2_stb.c        |  4 ++--
>   drivers/platform/x86/amd/pmc/pmc.c            | 11 +++++++++--
>   drivers/platform/x86/hp/hp-bioscfg/bioscfg.c  |  8 +++++---
>   drivers/platform/x86/hp/hp-bioscfg/bioscfg.h  |  2 ++
>   .../x86/hp/hp-bioscfg/passwdobj-attributes.c  |  2 ++
>   .../x86/hp/hp-bioscfg/spmobj-attributes.c     | 11 ++++++++---
>   .../x86/hp/hp-bioscfg/surestart-attributes.c  | 17 +++++++++++++----
>   drivers/platform/x86/lenovo/yogabook.c        | 19 ++++++++-----------
>   .../platform/x86/x86-android-tablets/core.c   | 12 ++++++++----
>   .../platform/x86/x86-android-tablets/lenovo.c |  2 +-
>   10 files changed, 58 insertions(+), 30 deletions(-)
> 

Reviewed-by: Mario Limonciello (AMD) <superm1@kernel.org>
