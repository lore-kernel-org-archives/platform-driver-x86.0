Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797503322;
	b=q1tQ41VgM6KBNhraicxARqgMkwsz03QAvBxRcAVC9lYDXxqkdWCy0/2vzppqNqyZfv7e
	 juGrf0MlfZXZf6bBKnQIOGrit+qIYKpn8Yl/IuH0WAHw+hCYAUecaK/HE5o2w2NJebYmW
	 XkXWuTHqGZM/lrJZZWLLu6fiHAO+YZeSJrMBy2zDk4vXDZ6LI+C1ZDv38AAoRFs316e/N
	 2lgOV4Af70xjAg90Uc06TxpLTkS7UZKkIb8jWj/c9FYHoJxuMO1mAdqNWq7K7NQvpwAyH
	 3I7asyMcreijC79SqICW9KcDLp7b9Vj59uE4aHxZ2myFoRKVeEyYu//6tskrl/bJ2Bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797503322;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 Organization;
	bh=mvYPCculnVqNla5O4lIabhEPNrw5e1+LhQpkRCGGj18=;
	b=f115/jRFaok9kWdP4SK4XoOt3XoFPNGDMnXv9wfxM8mz8nQ9XaobYoIyXSP7DhmVQTX1
	 rPpelPTFaKUXf+YuTTq+3U5hcDLbRn0+EHVFQAG0SjgwmqW3t0vHtbgI8/WURCjwhT8Id
	 v/RrSXdcJJbMzyV+Yytar0sjx3YvCL+Rd1Nc6ftISlf/spYs+36ywCKst8qgJZI13GcHY
	 14ad3UsM1McgCyCd0II1EuCs3gpYJWZ1uHyc8MYqW7PddpKDw0+dQ7xwplDRAoKkadKqF
	 k8nMg6jLeyNLD8lDhIkwRb+Lm8epDyrpTTEVYDFQ5jTI4uRAmUKAprjt3DtHNHtf5Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HawjMP5o;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A957606A332;
	Thu, 17 Dec 2026 10:28:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A957606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HawjMP5o
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797503322; x=1829039322;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=mvYPCculnVqNla5O4lIabhEPNrw5e1+LhQpkRCGGj18=;
  b=HawjMP5oHNGNC2gnJpacGeQ3tA/1uAARfhDId+Qacubn+5IftgYYRRpA
   j8l38NiVFPg3jidbHIt3tDLi+hVtN+MtU31rPZU5c4bJ+9RMhZM38eBpu
   4bbP3dJfgwePssyCisAOgno2qzlia1ysR9zuo1UJd0eIHUrOJ9mmU2g0A
   LOJslzxylv2dk45VJLuty2zjdyplL49HCQ8JG7zu88y3GNE0yxT3n3pLK
   F0gU5W3eNq+ZWPFzhfOKwU/jN/bBIxvEVDzjE5onew1B99dZfFGqrxa81
   MbzT+HTRCGeL1UNB+M6U3Ch6K6i0IdjB7O60NNHiydXT2ZzF6kdYhLFQ/
   w==;
X-CSE-ConnectionGUID: M/nzooUBTymmMDueza4hYg==
X-CSE-MsgGUID: mSxfRThuQsyvyPWyhOUs7Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6648069"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6648069"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 02:28:41 -0800
X-CSE-ConnectionGUID: vF9ugTXqRninykeCx5sIfg==
X-CSE-MsgGUID: b8gpMTK1QyCSpcNKLXAJIA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17497861"
Received: from klitkey1-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.243])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 02:28:38 -0800
Date: Thu, 17 Dec 2026 12:28:35 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Christoph =?iso-8859-1?Q?M=FCllner?= <christophm30@gmail.com>
Cc: Hans de Goede <hansg@kernel.org>,
	Ilpo =?iso-8859-1?Q?J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Ayman Bagabas <ayman.bagabas@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>,
	platform-driver-x86@vger.kernel.org, linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/5] platform/x86: huawei-wmi: Add keyboard backlight
 support for MateBook 16s
Message-ID: <ayO5Uyq5-K5pPpoF@ashevche-desk.local>
References: <20261215232341.2420890-1-christophm30@gmail.com>
 <20261215232341.2420890-3-christophm30@gmail.com>
 <ayHczPljwCTkABL4@ashevche-desk.local>
 <CAHB2gtRpA0YaxmAO8iP8GhisYhgP2tNn3jFQj849awbC=cMtMA@mail.gmail.com>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAHB2gtRpA0YaxmAO8iP8GhisYhgP2tNn3jFQj849awbC=cMtMA@mail.gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Wed, Dec 16, 2026 at 10:52:36PM +0100, Christoph Müllner wrote:
> On Wed, Dec 16, 2026 at 1:35 AM Andy Shevchenko
> <andriy.shevchenko@linux.intel.com> wrote:
> > On Wed, Dec 16, 2026 at 12:23:38AM +0100, Christoph Müllner wrote:

...

> > > +static bool huawei_wmi_i8042_filter(unsigned char data, unsigned char str,
> > > +                                 struct serio *port, void *context)
> > > +{
> > > +     struct huawei_wmi *huawei = context;
> >
> > > +     static bool extended;
> >
> > I was almost about to comment the below conditional, but now I see it's static.
> > For better maintenance move it outside of the function and name in the global
> > namespace like huawei_wmi_i8042_extended.
> 
> Agreed that it should not be a static in the function. Would a member
> of struct huawei_wmi be fine with you as well? The filter already gets
> that struct as its context, and the flag would then be reset when the
> driver is bound again, which was the second point of the Sashiko review.

This sounds even better.

-- 
With Best Regards,
Andy Shevchenko


