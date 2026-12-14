Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797247346;
	b=VzH59JAE1qttK3mgZF0BHpo0ETRePuiRvxbl+PAv9sYtnEyWI4WuD3STq0VWZL7bZTiS
	 oMFQCD352+UVFWqPQd/mKCEk+6HtajJ5HVW7Z5NfvK0ENc55hU6HWk/PYxo6TVkTmS3zz
	 Y38+Y7mH+W1w7Un4CywUlqA8hUkhYHoJrjwPahK22NWijKuef+7JU6iKcu9tQSMR3F+RG
	 XIvpZc/+KzudETVd87IcD9tfHwq8B1koDDNd+X4jz0fN//h35TmIPFELAuaxIgKOEY1BR
	 nHADIzlGBNJ0ugbnQPB7fD5YQBKOG/LYPhI/Yuf+eWLwp8z4Q4qhMmB02AdNehel6gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247346;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 Organization;
	bh=Kchr4Y4Ah7y6+mTn6a6PXif42yUgb7ohrstiCNtOtXM=;
	b=2N1Zg9K51oktg8xJUBs6Ae15nJnJHWW5H/n6bPFCMIaxoW2w3bRT9IyYMktmib5dF0aX
	 09MN1HRHFFN8/BS6z3k1JPzTuSUe/NUSbGMONW5sMJbDkaYxDFLPOgnY9JhaHAszKrJ1x
	 3iKq7q5x+SrlGfZWoiVNy6u5sP634kTuJgGNbKfH2AJO2566cPcg0QX4/98Fk0ZLiBje4
	 Y/pXNWKeWyYSOdBJ4txGf1h3JgZM0Qhuc2GXxEhzKhg0iRCTYiSMCQ9MuVhItSK9iAolu
	 NXAolUcewlxIpO5YXuNGGYnd0mSwImxB2M7m4Fexo/4YJsbBUP/slA6xQwrYdAIKHsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YmWRJwJh;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 943CE606A692;
	Mon, 14 Dec 2026 11:22:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 943CE606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YmWRJwJh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797247346; x=1828783346;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=Kchr4Y4Ah7y6+mTn6a6PXif42yUgb7ohrstiCNtOtXM=;
  b=YmWRJwJhJcDfvwToso3b8qWClxeWfauKFJjuUoNcFgKxGdJb5FZQOGuD
   n/ic/WiSfym/GLPyjuVab+1AyD90KYsdodjATVjoGRAsYKcQpMY3wefHv
   wRl0u0UVVOn9LhgZAjGP1dWGBVJjlQ6kQzWrUmB86xyuXyZ1UmcQheKwQ
   uYAMzHYO5GNLksQPT2OxVC1pA4FIIF4HM85pw9EnsNLgtQj47ybwFMFf/
   8BR/nEVGo7avUN+LztM0SjJAzuYVhHlfQmMfAoz9t8q+OIJv3E1v2cPpM
   hRx8Iiz8ApApLH85xWgP/4css+09NQRKkGiCsvRO5gkxyZuyAwrnuJrqV
   w==;
X-CSE-ConnectionGUID: d8DIO1QqRr+mH8OzHAZDAA==
X-CSE-MsgGUID: mMNA5zeCQ9mxubMJDKDlYg==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6121812"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6121812"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 03:22:25 -0800
X-CSE-ConnectionGUID: 7gXtdlfnSoWWGg0azW/XBA==
X-CSE-MsgGUID: PRSPeSLnTlKRLv6e1n0CJg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="16534676"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.245.206])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 03:22:20 -0800
Date: Mon, 14 Dec 2026 13:22:18 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Ilpo =?iso-8859-1?Q?J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Lee Jones <lee@kernel.org>, Rong Zhang <i@rong.moe>,
	LKML <linux-kernel@vger.kernel.org>,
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
Message-ID: <ax_Rap_4d4wAprke@ashevche-desk.local>
References: <20261213161447.3225155-1-lee@kernel.org>
 <ad5d19e59c99d0f3d1a4abeb26535a11e9692b49.camel@rong.moe>
 <20261214104950.GE4353@kernel.org>
 <060de669-e9bd-e5be-c7f8-8841182cb511@linux.intel.com>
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
In-Reply-To: <060de669-e9bd-e5be-c7f8-8841182cb511@linux.intel.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Mon, Dec 14, 2026 at 12:51:16PM +0200, Ilpo Järvinen wrote:
> On Mon, 14 Dec 2026, Lee Jones wrote:
> > On Mon, 14 Dec 2026, Rong Zhang wrote:
> > > On Sun, 2026-12-13 at 16:13 +0000, Lee Jones wrote:

...

> > > Hmm, you didn't keep tags from v1. FWIW, my tags are still applicable.
> > 
> > Yes, looks like a missed a few tags.
> > 
> > Apologies for this.  I'll go collect them up and resend.
> 
> Okay, if that's the case, it's better you send the entire series in v3 so 
> I can replace them all.

Note, `b4` is capable of taking tags from previous rounds if nothing changes.

-- 
With Best Regards,
Andy Shevchenko


