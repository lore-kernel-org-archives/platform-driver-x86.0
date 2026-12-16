Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381965;
	b=RhcPxGHIgst4O2Qit4CckVBwa1WJf7beuTbkXU7Fg+Qud7YP3gqxPCl+8di18z08q4Hf
	 s43pEYd9s8JtXVNIX4COCqWgbeZG1RLWXAEkWI+rTe9g5MC8bCe8rZzZtmmG1z/Gaa9Gh
	 Sj4NBubx8v8pE9wDh/RQ7qG6oKRDlBCBjRYF5XmQ32YTPySQ6xe3Ua84u0DvQsSi9sCY0
	 Vbo8Q53gzP65+WvJ4ZHlMsvDCDex6cBTKEOmUOe2tI1m9ngJQ+d6ZjLX97vva70BfwsRS
	 /7EYYctjcMSriYaum3d9P++ny9ALb7cSmNY7ZyMIVS3CBMoJ6u6pDAeRfyUwjAfoqBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381965;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 Organization;
	bh=R9J9s5ufgqKatD+yeqx3BfL36yqqEzZ39uINN0alUlQ=;
	b=wfjC+bv+pcpDxUUS98FTSpBm960AxPqiMcpC+NQNxENJz2kdCNu24uipegydWyLOPOuq
	 zWUhkuPhTfjili8yiljWJQipF2Ddw2qIbTlVG3YbcPlR44cDg4vZlhdOPs7arZK7frpQh
	 AVBnO7BMdN+tS+v+QSMUgsX9lNsa720DH42l3W5TIAUXjuBN6poUEcKYdR+pONOB6UICU
	 6+APT5hUlaa+qu7S6+OTzJXoKJPl9ztSg+3UyCBoGeAwUsQLSsuLzT28dwEfU7LuK5Qf/
	 WiPEq+BmDL2w0UnXRArqCTspPDFZdBEJUdiKb8buurYG5H9aLCJDHstnolngs+PsHHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=I82i0+2S;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11225606A31D;
	Wed, 16 Dec 2026 00:46:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11225606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=I82i0+2S
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797381966; x=1828917966;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=R9J9s5ufgqKatD+yeqx3BfL36yqqEzZ39uINN0alUlQ=;
  b=I82i0+2S5kgdmCuCLv1ReLdaIJPKST9ARpeMnoANsklu7kxdBD6llKZQ
   +dV5FVtduntWk2SRuGaQ1fD+9qNe63dmu4Hf9KxA8qw20qz8ORRsEJpkx
   mCCOCxEOER3Hb9eEsMzrSFkSmqWbkOOgFySt9EInoVEgW+hPPPNAbA3HF
   vw53ih9rE9D7elHm7EhaMpRJueRf72eU692WB68R0OA/7DJANunwl5akM
   9bhKyn8bph0mSwf6AF24IewxHmQwSXMy4h1CaTQlXkCHj1vVcHpvCLk3b
   tegxfkIXjm1fc/FmztUCqwz9aul56UCv3bMxUb3gcWp2a84ZSAhMcO2tg
   A==;
X-CSE-ConnectionGUID: t7xUJzXkSFmqiuW53QMcVw==
X-CSE-MsgGUID: nZ7ES55dRXKzP8EMvCLl4w==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6373795"
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="6373795"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 16:44:42 -0800
X-CSE-ConnectionGUID: v5qpFtUVTxq53Ukm2QN7uQ==
X-CSE-MsgGUID: IdNuKqfuSb2BSqVBoenPiQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="16948937"
Received: from ettammin-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.244.129])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 16:44:39 -0800
Date: Wed, 16 Dec 2026 02:44:36 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Christoph =?iso-8859-1?Q?M=FCllner?= <christophm30@gmail.com>
Cc: Hans de Goede <hansg@kernel.org>,
	Ilpo =?iso-8859-1?Q?J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Ayman Bagabas <ayman.bagabas@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>,
	platform-driver-x86@vger.kernel.org, linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 5/5] platform/x86: huawei-wmi: Ignore EC events
 0x380-0x385 on MateBook 16s
Message-ID: <ayHe9M3vHl-CHobD@ashevche-desk.local>
References: <20261215232341.2420890-1-christophm30@gmail.com>
 <20261215232341.2420890-6-christophm30@gmail.com>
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
In-Reply-To: <20261215232341.2420890-6-christophm30@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Wed, Dec 16, 2026 at 12:23:41AM +0100, Christoph Müllner wrote:
> The EC of the Huawei MateBook 16s (CREF-XX) sends the events 0x380 to
> 0x385 (EC queries _Q50 to _Q55) without any key being pressed, sometimes
> several per minute. Their meaning is unknown, but each of them causes a
> kernel message about an unknown key, so ignore them on this model.

...

> struct quirk_entry {

>  	bool kbd_backlight;
>  	bool fans;
>  	bool platform_profile;
> +	bool ignore_ec_events;

	bool ignore_ec_events:1;

>  };

-- 
With Best Regards,
Andy Shevchenko


