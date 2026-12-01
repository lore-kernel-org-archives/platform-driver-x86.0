Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796159618;
	b=uK8eSuOYVpbWji4CIYSAvcBNJijJl9qqyA+mZ3LvwNVEKIzYcs3e4iK8pi2+tcyP7u/e
	 ckhnuvKD+p7Axbp5MygD5RiED9PrHjs5iZ/gDyh3A8UGIuPPcflYhJeL5K1MEdPIoApn8
	 ++Z+MW+p/cV71TwllcPqprIo7HGubhti4X6NqcdHUDvQ12H7DVPsg6uX4p8wwGS09Wqkl
	 SmTbvWEl2e4y+XdYxzZFsTBueYoUyIhHrjVTvHhvVojt+NaIVxVsPJxwkNYKLdDg/OCah
	 g1NYJbQj1ei96kVSXLJrmsoCCEKMocPC3dIa1KcNDHJM9XB44hd08LF7M8sicGyYHOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796159618;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:
	 Organization:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=ETGJn8P+9oUekx2koSCYNbIBPlMuc4fKiC7Frrda65Y=;
	b=O+jcnWvw1Lxp8aiyDpOD3Vrv4Yiu78YABXlAiH6WisNYUvS2gDY85+KN8Nbu4UQ89VfN
	 5JebKwq8aY20o6rPa7fkz81s3jJfqVU/j1+SqQeLWpcordDYFnx0L8U/h5MVeKeMhBj20
	 Ta5wYnts4IGkSnUvuz0qHJmIJxEWO/gMtBvMRbB0Z/tpZYkVD3lxrWazSSrumROFKxP9f
	 NyReipP4wqTRDYfAyDjCyrIo/9vsskT/hEIurveI8/hMk2mjnGWzzTrTjNF9QDSfnpRW7
	 fcELuIS/X1WUPPK5Mm/hcqgu7VFhmuAqNvvsGkQ4SRDdbVmWeHTaLt0Odg8HzHSemOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HcTePqRQ;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FCA9606A31A;
	Tue,  1 Dec 2026 21:13:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FCA9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HcTePqRQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796159617; x=1827695617;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=ETGJn8P+9oUekx2koSCYNbIBPlMuc4fKiC7Frrda65Y=;
  b=HcTePqRQh0VuUR94rFBBKL1aJW6LVasB/fN824zUM9NP7B1S2LKzKxx1
   3akJ3KifG+P4qY7TaA9GRBR2KY8nlgWINfZOJ9UpgTz++yFzoZTKpHInZ
   ahMmAyGQ8mkMA9AE8cW7VPodO6SfpfrbnY/PG7gAgJQ3Pf20F3HHESH8c
   5kTn9saD5wBOG8QkiB2iEkOZslmhkMc2yDfM6Y9hteHH5PwtLsm2iUlkJ
   WuStD9TpxQIRpgztqPOpQvP5+/TbHNloKyqdPeQQLxOaQ++Hi9jMWpp64
   rAxDuGJ3TjfvXqFnTqWSJAsIlovu+dm/ZNOaMX21Qs8srDTNSLT8PIJDb
   w==;
X-CSE-ConnectionGUID: D0gkAm5BSKeRpBUZTaD44A==
X-CSE-MsgGUID: 5e5J/VmlTvGd5G5A5LK66A==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4942193"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="4942193"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 13:13:37 -0800
X-CSE-ConnectionGUID: 3SkJj5G+Rg+KNJKHZ4dAkQ==
X-CSE-MsgGUID: FdP5HgEZRxq4VsmtiM1oZg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="13325547"
Received: from carterle-desk.ger.corp.intel.com (HELO kekkonen.fi.intel.com) ([10.245.245.97])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 13:13:33 -0800
Received: from kekkonen.localdomain (localhost [IPv6:::1])
	by kekkonen.fi.intel.com (Postfix) with SMTP id 9D6DB1201B9;
	Tue, 01 Dec 2026 23:13:29 +0200 (EET)
Date: Tue, 1 Dec 2026 23:13:29 +0200
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6 krs, Bertel Jungin Aukio 5, 02600 Espoo
From: Sakari Ailus <sakari.ailus@linux.intel.com>
To: Seifelden Abdelmonem <saif.elden.hatim@gmail.com>
Cc: Mario Limonciello <superm1@kernel.org>,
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
Message-ID: <aw84eTXIVXvRtVKy@kekkonen.localdomain>
References: <20261103155313.114347-1-saif.elden.hatim@gmail.com>
 <20261103155313.114347-3-saif.elden.hatim@gmail.com>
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
In-Reply-To: <20261103155313.114347-3-saif.elden.hatim@gmail.com>

Hi Seifelden,

On Tue, Nov 03, 2026 at 06:53:12PM +0300, Seifelden Abdelmonem wrote:
> The rear camera of the ASUS ROG Flow Z13 (GZ302EA) is an OmniVision
> OV13B10 behind the AMD ISP 4.1.1, exposed in ACPI as \_SB.CAMB with
> _HID "OMNI13B1". Like the OV05C10 reference platform, its ACPI device
> has no resources and no endpoint graph, so add a platform
> configuration with the software-node graph for it:
> 
> - I2C address 0x10, where the sensor answers on the ISP's I2C bus (the
>   camera's _DSM also returns this value);
> - a 24 MHz sensor clock, the rate declared for the OV05C10 reference
>   platform;
> - four CSI-2 lanes at 560 MHz, the link of the ov13b10 driver's
>   full-resolution mode.
> 
> If the host ov13b10 driver binds to the sensor, it currently accepts
> only a 19.2 MHz external clock, so it does not probe with this
> configuration until it supports 24 MHz. The sensor's reset GPIO is
> registered by amdgpu together with the other ISP GPIOs.

Just a question about the cameras with AMD ISP4 -- the isp4 driver in
upstream doesn't use sensor drivers, which would be consumers of this
information, at all. Is there an intention to change this?

-- 
Kind regards,

Sakari Ailus
