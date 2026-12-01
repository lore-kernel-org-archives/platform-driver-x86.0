Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796159034;
	b=RlwnPPsMRtTmN0ruz3ahx5PmAaYmVF/ZFTLsoyOoJrQEZiwTJuji0bP8HvOGE9nvJsAC
	 RrNYnTKybNjwacoS25APUnSRTDz6ccPQT3aCjyvtB9KpYL3Ur7uNWPfnnjyawbQ7UkV8f
	 nUWJMjFiVD/yQ1KlrAjr9n2FdJ0bzGdrA6SbLwbu3aI1K9RPaZlHjFkLWa/mt+zbU+gIO
	 5PP9/WnjdC8DG74ixNzIEm515LSaKob9YKRRCi1lodun9YXgjY1yP/jvXJtDylyFQXOwd
	 zm6rNyopAcWVV6WVxzNFDbMauUThusdR2BRy9O2moA3EJ1gSyZmnzS9sFXIZmLatOMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796159034;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:
	 Organization:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=+TbB6+2wFh1DP4EKHrFopYeANmGRktOpa5FU2hva2Qo=;
	b=AlHPPRyLeAZvWP0q0f9Zzo2ktAijk2K5Jwe3DQfafDQgT64IunN1pyghAKjuQ+iAvgCY
	 xZskQnffwiOeRu2AVXPFMKzgzxlBeP7hY/grWJKBZlJPa6geJadNNdH6/F2gYWPITJWIg
	 dPAPHyfvE0rslpVMj+edIjxU4r14dV7cFPtP3OMLTTYuhB+BkJZKrrbeWdJivzpKNRz0K
	 fCajqi+YOqSblhtOW4tU8jIRrJf0xqdBTcp5yJAwhIyH/OHeJwwJ0lz8OC+JsHq7CW+iR
	 WEB1pPnAVYwIiI6BNHEOchZ8DtvCxTKiEptXGXkXVgQlbVIeKSEK2VjHHS1rVxABjkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MZcWOJ3t;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81E04606A31A;
	Tue,  1 Dec 2026 21:03:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81E04606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MZcWOJ3t
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796159034; x=1827695034;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=+TbB6+2wFh1DP4EKHrFopYeANmGRktOpa5FU2hva2Qo=;
  b=MZcWOJ3tMSC1n6x/oizMVqaB9vvVlvDtwIrC4hu7ZwFI6/Uf2QDo/KHK
   pXlN1tMeUWnbUPfDeUnFvBLzdz6GEeXfAn4c8c3qPWk9MaFJkuEs8oeWV
   HjxTfocqMZssX3KEfR64gpyoj36exnPQW2yfnebqZMzt91GrwAs3iKGFK
   9W/Vzi7hyNi0Au7kyyKgaSE1UibSBdTnI4bWI0u+WsnU1Jbvwtj5DaIyR
   5J9ipnfhP1KKPuwDhhx8g5rmZNwEx4yaYZlZSMtPWL5Nz+FcTi4gFsHjg
   own/fgPanfEVXZnKM6pt28PLrQ5a8IhvrczXV499UIlXB2J2JzcKCLSvQ
   w==;
X-CSE-ConnectionGUID: kGfKp6ulRGKWn3hI7hX75g==
X-CSE-MsgGUID: YChbktBTQGCGcftgOB6ySA==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5025036"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="5025036"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 13:03:53 -0800
X-CSE-ConnectionGUID: Sqv4U3VuRQazOvgQlW5J6Q==
X-CSE-MsgGUID: 4E4aAjoBRfWk1h8HMV2Inw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="13342978"
Received: from carterle-desk.ger.corp.intel.com (HELO kekkonen.fi.intel.com) ([10.245.245.97])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 13:03:48 -0800
Received: from kekkonen.localdomain (localhost [IPv6:::1])
	by kekkonen.fi.intel.com (Postfix) with SMTP id 91701122C79;
	Tue, 01 Dec 2026 23:03:45 +0200 (EET)
Date: Tue, 1 Dec 2026 23:03:45 +0200
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6 krs, Bertel Jungin Aukio 5, 02600 Espoo
From: Sakari Ailus <sakari.ailus@linux.intel.com>
To: "Nirujogi, Pratap" <pnirujog@amd.com>
Cc: Seifelden Abdelmonem <saif.elden.hatim@gmail.com>,
	Mario Limonciello <superm1@kernel.org>,
	Alex Deucher <alexander.deucher@amd.com>,
	Hans de Goede <hansg@kernel.org>,
	Ilpo =?iso-8859-1?Q?J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Bin Du <bin.du@amd.com>, Nirujogi Pratap <pratap.nirujogi@amd.com>,
	Benjamin Chan <benjamin.chan@amd.com>, King Li <King.Li@amd.com>,
	Caspar Adriani <caspar.adriani@proton.me>,
	Christian =?iso-8859-1?Q?K=F6nig?= <christian.koenig@amd.com>,
	Arec Kao <arec.kao@intel.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
	amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
	platform-driver-x86@vger.kernel.org, linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH 2/3] platform/x86: amd_isp4: add the OV13B10
 (OMNI13B1) board configuration
Message-ID: <aw82MeD7PGx1vsbi@kekkonen.localdomain>
References: <20261103155313.114347-1-saif.elden.hatim@gmail.com>
 <20261103155313.114347-3-saif.elden.hatim@gmail.com>
 <avMH5glolytc9L86@kekkonen.localdomain>
 <886d2fe0-ac06-407f-b1db-f8d7857282c5@amd.com>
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
In-Reply-To: <886d2fe0-ac06-407f-b1db-f8d7857282c5@amd.com>

Hi Pratap,

On Fri, Nov 20, 2026 at 03:54:26PM -0500, Nirujogi, Pratap wrote:
> Hi Sakari,
> 
> On 11/10/2026 7:02 AM, Sakari Ailus wrote:
> > Caution: This message originated from an External Source. Use proper caution when opening attachments, clicking links, or responding.
> > 
> > 
> > Hi Seifelden,
> > 
> > Thanks for the set.
> > 
> > On Tue, Nov 03, 2026 at 06:53:12PM +0300, Seifelden Abdelmonem wrote:
> > > +#define AMDISP_OV13B10_HID           "OMNI13B1"
> > 
> > Any idea who allocates these HIDs? Omnivision ACPI ID prefix is "OVTI" and
> > "OMNI" is indeed unallocated. I presume these HIDs have been "allocated" by
> > AMD? This is not the first time something like this happens but it would be
> > good to avoid it from happening in the future.
> > 
> Apologies for the delayed response.
> 
> Thank you for bringing this up. You are correct that "OMNI" is not
> registered with the UEFI Forum. The OMNI5C10 and OMNI13B1 IDs were created
> by AMD. Since these IDs are already present on shipped platforms, they need
> to continue to be recognized by the kernel to maintain compatibility with
> those platforms.

Agreed, hopefully "OMNI" will remain unallocated.

> 
> Going forward, we will use IDs registered with the UEFI Forum
> (https://uefi.org/ACPI_ID_List?acpi_search) i.e. "OVTI" for OmniVision.

Do bear in mind "OVTI" namespace is managed by Omnivision. Only Omnivision
can allocate ACPI IDs in it. If you need to allocate one, then use "AMDI".

-- 
Regards,

Sakari Ailus
