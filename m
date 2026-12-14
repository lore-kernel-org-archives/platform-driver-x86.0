Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797242630;
	b=3TtsO7l309YWsP7YIsP07YU8cdBz2YXswmLMY7TEquXdWJf08DC4BGpX6iGEtaYC72bf
	 9Qw6ArLvkUNfdeM53b3h6d4nlTodafNjULsCHWeh4quGTJXAo69IMslpEyJLy8r6SOwIi
	 26k+CoxbbGv6FAQuCRX6xqglsNWCwXE5LQ7kzdO1DEdxPZ7UarJfmKXX7I9g50oc1wUE3
	 veqFfnzwWacuJBioOLS+CHWSRKf/9t4wldIY3Z2Oq2bIB1zBc0ppNkwrSyKGsZFdZhVpq
	 IikLHrCUZpKuJ9Vp3NdN9L+NKWHexzJl18uetmQjnSlvS5U7Ih7PhWsZiHg8OPiFFGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242630;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:To:cc:
	 Subject:In-Reply-To:Message-ID:References:MIME-Version:Content-Type;
	bh=3vjd+eep56/PpDoqZS+FaTvxEI4bv5tudDGUP5GjoE0=;
	b=ovJ+vEUOz11HQyq7+C/2oKok06TMvH4Xy6GM7c3s7ayvMjC1Vl2nBIWmq5sr2aSqWXke
	 PG28zi3Vs/A5K24oNby+oZIi0GZWOxgjAUVsjy7jAkdoEgIlp+IppG6b3+ew8tG2UVNwG
	 Vd0XwDjke1FBgeO63atubbWqiYVZzx5g2qtGuosXxMOOwwgrVjuwr1r3V1NCr/SMx3MaB
	 OYycisK1rptFTaPW1u5J8V++f7LdVoDgikxmi9E0VAdro9EAZ+QD1w2lsiH6/TPVFCodH
	 fNDfdbCauUOELwkefVAW9W3GGQaTW95YQFmLMGWm14NAYMPBI3olgP3spR+Ubq8D5bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SviW4XCQ;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D36BA606A31D;
	Mon, 14 Dec 2026 10:03:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D36BA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SviW4XCQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797242630; x=1828778630;
  h=from:date:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=3vjd+eep56/PpDoqZS+FaTvxEI4bv5tudDGUP5GjoE0=;
  b=SviW4XCQgw3q1qHDCSt0Kzn8x7BWDexQA5KA/0jBHefKySyaFsHBlMIR
   gBwhaFEGsOGQ8bHYn/FbFlbCgHWSXxaUsxkJGKS/2BBt9dbDkhhG3KmD/
   MCj2fkqdkYILLy+moUCK59/N3ClGUQpZQMd+0vkqBC7NoaIgp/iiAKn9a
   HQ+OkGMrkrQJLp86CXsw22CdAxZiLyawB/NOE1NFO2jwFVKE2tAH9u6OR
   E8Mas1Iw4oBJheacHfWtDqi9VHMyhEsVjmtM92BS2XV8AwgJdYChP2p+S
   11p4LpnhPPqSdcMtU5dhVuzd/N9mYEYrgUs+vvqIo3A46IStPRNZS/t2d
   g==;
X-CSE-ConnectionGUID: CB9lxfmLRxGwGw0NjnVsSg==
X-CSE-MsgGUID: pfAzdmKIRO2FfaRJeqvYuQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6148246"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6148246"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 02:03:49 -0800
X-CSE-ConnectionGUID: /VdXJTGpT6qTI+haA+Wy6A==
X-CSE-MsgGUID: kGZV6PIkT4e4suDhiVGoBA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="16348061"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.177])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 02:03:42 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Date: Mon, 14 Dec 2026 12:03:38 +0200 (EET)
To: Lee Jones <lee@kernel.org>
cc: LKML <linux-kernel@vger.kernel.org>, 
    "Derek J. Clark" <derekjohn.clark@gmail.com>, 
    =?ISO-8859-15?Q?Thomas_Wei=DFschuh?= <linux@weissschuh.net>, 
    Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
    Basavaraj Natikar <Basavaraj.Natikar@amd.com>, 
    Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
    Hans de Goede <hansg@kernel.org>, 
    Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>, 
    Jorge Lopez <jorge.lopez2@hp.com>, Kees Cook <kees+treewide@kernel.org>, 
    Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>, 
    Linus Walleij <linusw@kernel.org>, 
    Mario Limonciello <mario.limonciello@amd.com>, 
    Mark Pearson <mpearson-lenovo@squebb.ca>, 
    Muhammad Bilal <meatuni001@gmail.com>, platform-driver-x86@vger.kernel.org, 
    Rong Zhang <i@rong.moe>, Shyam Sundar S K <Shyam-sundar.S-k@amd.com>
Subject: Re: [PATCH v2 00/10] platform/x86: Fix lifetime, bounds, overflow,
 and IRQ ordering bugs
In-Reply-To: <20261213161447.3225155-1-lee@kernel.org>
Message-ID: <5a15376d-4119-f833-97f5-700ddafad8ce@linux.intel.com>
References: <20261213161447.3225155-1-lee@kernel.org>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="8323328-67688019-1797242618=:1197"

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--8323328-67688019-1797242618=:1197
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: QUOTED-PRINTABLE

On Sun, 13 Dec 2026, Lee Jones wrote:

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

Hi,

Since these are largely independent, I did now take non-hp-bioscfg=20
changes from this series. Muhammad has a few comments on the hp-bioscfg=20
ones.

--
 i.
--8323328-67688019-1797242618=:1197--
