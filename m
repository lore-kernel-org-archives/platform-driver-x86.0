Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796132403;
	b=lJEVQns9VWBDf0qjFKfmw5aOUNnb2MUa7iThfDrQHgyIeRrUhSfmOo9Ca0LCyYTvhfYJ
	 2rf8oTbnu+eBj3o5wk+U6xItL3GJv7GUFjoywOp9iWM8B2izr2qoJZRKvKzVrLOZQG4aj
	 E0+PrggESzP4L7SShMgFPyCReDO+Odq+GqpZQzMOXrGz2Na+Gc1ek2SVNdyII+KlGZSe2
	 l9omcCRCgnaG8wGqDjqmXayy/jb8he5mqXgMhZKzOB0jGB6SqRC7MmP1h/NpBPZpwISEf
	 3EMnNIO0U9YRBoLGCrjInndhk2Vd6CtLkvVXLML2rqMvv2b0GCxAAMU1u0sE6eCOwOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796132403;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:To:cc:
	 Subject:In-Reply-To:Message-ID:References:MIME-Version:Content-Type;
	bh=pE9GMLjrtGEJRUQv0U79UEmhoucGuMi9kCDcVYpKUhU=;
	b=vQ9YpXM98BW2BRNkuV3JcVj5Y0/to/R9EFi4/UDVEiRPNeoX7f5MbM3gdTgXRWvRRFZB
	 kMdUW3sYdApm1QzYf+y20E7Z2mdfhAYFYQ/auIi2YUWxElbVXFPiWFC+jUPlnPu/NY727
	 QudvOM1PZjRH8mDZ64QyqcIU2op/kAneN+PgrW1uN2t/9fl0DYY7RV1AnOf2r55qnsVBe
	 V6NaU7kf3tLu6WDebRSsAGqw6JUgoxWDsKBw6AxEqpCnlqKvySLxY3jCmBZpDDl1NEeDo
	 Vux9XuudVa3y4+S+U4ulBWg3n2GoFSh+3e9w4A/I0UaEHjH8C6tswn0EOL9jFWla0eA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WsZYzkMe;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A69ED606A320;
	Tue,  1 Dec 2026 13:40:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A69ED606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WsZYzkMe
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796132403; x=1827668403;
  h=from:date:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=pE9GMLjrtGEJRUQv0U79UEmhoucGuMi9kCDcVYpKUhU=;
  b=WsZYzkMemXL65keizw5R0dcLDaMrca+/J1W3etE5q/BcdtdJnMy4fsGI
   4iE5aDsAIQYCdKL2CYWgega6v35lzKj4kkgS5eYriLQJjRItaRWoHAL6V
   R1zr0vSmf2M02NjVFEC5YjE9RIU2vGWXEoTCyf/n3hXNHehAas4Vq+Lz7
   3qnYJTLzOy8HtvQqMYVNDCR7+3k4DEZWIDUN9BM/pJumgkXgEowraljfv
   5dcPmsTHFrC4A2eRitEwXndZgO3kONhjBu9G/LuqMGeknDXZ6P9j9lw5a
   G+fm22h/JFhSzdA/O8tfcWGdGkRlaOQPjey/RjrPyO3jyh7vOQJCoYuoz
   w==;
X-CSE-ConnectionGUID: LK5DDNFqSfKoBZO1MqKxTg==
X-CSE-MsgGUID: aTvLP0uISXCLRHg0u4azhA==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4895303"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4895303"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 05:36:49 -0800
X-CSE-ConnectionGUID: Y8fBO6SFT8OK5YfqrYhW8w==
X-CSE-MsgGUID: RFdPWXtrSTu6rIlN8YBakA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="13229138"
Received: from pgcooper-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.21])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 05:36:47 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Date: Tue, 1 Dec 2026 15:36:43 +0200 (EET)
To: Denis Benato <denis.benato@linux.dev>
cc: Ahmed Yaseen <yaseen@ghoul.dev>, Hans de Goede <hansg@kernel.org>, 
    "Luke D. Jones" <luke@ljones.dev>, 
    Corentin Chary <corentin.chary@gmail.com>, 
    platform-driver-x86@vger.kernel.org, LKML <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v2] MAINTAINERS: Add Ahmed Yaseen as co-maintainer for
 ASUS notebooks
In-Reply-To: <9d749653-e1f7-4290-a043-c7458c888c9f@linux.dev>
Message-ID: <4dcfe0bf-49c6-d4ea-f508-db6a8b02a380@linux.intel.com>
References: <20261126-asus-armoury-maintainer-v2-1-2091821519e7@ghoul.dev> <9d749653-e1f7-4290-a043-c7458c888c9f@linux.dev>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII

On Fri, 27 Nov 2026, Denis Benato wrote:

> 
> On 11/25/26 20:53, Ahmed Yaseen wrote:
> > Add myself as maintainer for "ASUS NOTEBOOKS AND EEEPC ACPI/WMI EXTRAS
> > DRIVERS" as privately discussed with Denis Benato.
> 
> Hi all,
> 
> I have no idea if Reviewed-by is appropriate here.
> 
> Anyway the gist is he's tha one that has worked on
> this driver the most (especially with fans), so: yes,
> thank you!

Acked-by would be more appropriate for these as it's not really
a technical change.

-- 
 i.

> > Signed-off-by: Ahmed Yaseen <yaseen@ghoul.dev>
> > ---
> > Changes in v2:
> > - Use "Ahmed Yaseen", matching my previous submissions
> > - Link to v1: https://patch.msgid.link/20261125-asus-armoury-maintainer-v1-1-053e67858be4@ghoul.dev
> > ---
> >  MAINTAINERS | 1 +
> >  1 file changed, 1 insertion(+)
> >
> > diff --git a/MAINTAINERS b/MAINTAINERS
> > index ba7650cb86b0..c47b29d15d15 100644
> > --- a/MAINTAINERS
> > +++ b/MAINTAINERS
> > @@ -4223,6 +4223,7 @@ ASUS NOTEBOOKS AND EEEPC ACPI/WMI EXTRAS DRIVERS
> >  M:	Corentin Chary <corentin.chary@gmail.com>
> >  M:	Luke D. Jones <luke@ljones.dev>
> >  M:	Denis Benato <denis.benato@linux.dev>
> > +M:	Ahmed Yaseen <yaseen@ghoul.dev>
> >  L:	platform-driver-x86@vger.kernel.org
> >  S:	Maintained
> >  W:	https://asus-linux.org/
> >
> > ---
> > base-commit: 61c0dac952b9308884936d05cce97565a5c89af4
> > change-id: 20261125-asus-armoury-maintainer-59689b2f2db2
> >
> > Best regards,
> > --  
> > Ahmed Yaseen <yaseen@ghoul.dev>
> >
> >
> 
