Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797638984;
	b=ytF3GnP51E9U8KjVohahT73TJ8pwjvCeKaydHZLDu8iTpQ1/kRFn/dvBN+IY0CLOR4W3
	 RJZ8OBKahfvXbrbaSUDkPngmkkanbbVKrhanXoxzlJSiuE3J47Wc5RDe97ash/8AZcZpr
	 k21e8YQGBbOg1eIR5LQac6B129u4R9S3NM0jG77vHVMAuloELHZUaKAbWMuIbPvuvJvOf
	 3RZgqrWcUuApQYt0NwVvrpElJuZHjSGMOqKYwQnu8qH0tFbtVVOM+/Df0xQK+5/37TNJW
	 +oSMJuqRoyois6AB6bqh2f1JZnLyyzL5112g4E2X0babT08SPa2AFIbBcjVV4kpU2Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797638984;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=9QOczdynySWoMJ9ifl6CWXZUaF8TX/D5mxNJgt+h17A=;
	b=4Og8mF+8v1s96ylNz/HFW1AgqU3fZxMThLzJ7rpGZZw0jIgjXgaqxw9RklhIus+v8jnS
	 U1jPVUekhzopSbtDWmHMbhHknOF54+OnOWQ8+YVy+g+P7vuldZuc/SUUGaY5z18EH/v6U
	 FXb2wuqtR3OOoQlLdligG8Gswde29jBtQinpbemkmhu1Su5+fEB7lUgrgYKvzTsmSHtJ2
	 dJ9OjlfKpCviEYPi2A0bcwNRf6/5B8yHAPhVdcL3D+vkOJ7y57OuL7owWvQH/PkTP/Sev
	 GZfchRuYn1zR8xhtj8tKMLzYVpdDagYLcXRSihrlIzBxHAaWY9WF/E3nOKmVSINIt9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=O4aqk6sO;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A58B606A338;
	Sat, 19 Dec 2026 00:09:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A58B606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=O4aqk6sO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797638985; x=1829174985;
  h=from:to:cc:in-reply-to:references:subject:message-id:
   date:mime-version:content-transfer-encoding;
  bh=9QOczdynySWoMJ9ifl6CWXZUaF8TX/D5mxNJgt+h17A=;
  b=O4aqk6sOBNuFtfHO6JFMyyvjn+LTzRFkZdTgV0m3O4lE0PufNAiHQKFr
   lFSYKZ5Re71X0GRIqyoiECoOsZu/IDllWQuq1LNSt55DmV+gho0r+KpeB
   uwczuHx58lRb+zqwdJojfTKxVNyfbxtWbnCsjVAxu27mr3MgmqRB2Elwq
   8d5mVxlDe/RkdNhFDZ3D+Sh36nSBN2lU1iuFDHO/gXlj75FQSxdxgQ2Qf
   oQFGEEFKJ5kJ1EsKzAd8kfMog7NpFmRTYvkqUrHVyxFklr03p3/egzx/0
   cUGp3ZaSzMr1ZbXlFhnnQ3k1oYZERUxbKZlneOVxwgy2PpB+XrysFj6Fc
   Q==;
X-CSE-ConnectionGUID: THX5z6hhSTqs1XozDTjPNw==
X-CSE-MsgGUID: FGJ4WOkLRXu+0m4xcJEFpA==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6731185"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6731185"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 16:09:44 -0800
X-CSE-ConnectionGUID: YsjUQWB+R6C+hW+IvdiyHw==
X-CSE-MsgGUID: nKw8IxpiSLKGfapnvOAbZA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="18437744"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.243])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 16:09:41 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: Hans de Goede <hansg@kernel.org>, the-catman <thecatman12@proton.me>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261125-master-v1-1-e1d881b3b9d6@proton.me>
References: <20261125-master-v1-1-e1d881b3b9d6@proton.me>
Subject: Re: [PATCH] platform/x86: hp-wmi: Add support for HP OMEN
 16-ae0xxx (8CC0)
Message-Id: <179763897638.7007.11482971915076353148.b4-ty@b4>
Date: Sat, 19 Dec 2026 02:09:36 +0200
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2

On Wed, 25 Nov 2026 10:39:00 +0200, the-catman wrote:

> The HP OMEN 16-ae0xxx (board ID 8CC0) has the same WMI interface as
> other Victus S boards, but requires quirks for correctly switching
> thermal profile (similar to HP Omen 16-wf1xxx, board ID 8C78).
> 
> Without an entry, the driver falls back to the generic HP thermal
> profile path, whose query fails on this board
> ("hp_wmi: query 0x4c returned error 0x6"), so no platform profile is
> registered and the EC can't be switched out of its default mode from
> Linux.
> 
> [...]

Thank you for your contribution, it has been applied to my local
review-ilpo-next branch. Note it will show up in the public
platform-drivers-x86/review-ilpo-next branch only once I've pushed my
local branch there, which might take a while.

FYI [if applicable to your patch], as per Linus' policy change, also
fixes are mostly routed through for-next unless the fix is for a
commit introduced in the most recent cycle or is clearly a regression
fix.

The list of commits applied:
[1/1] platform/x86: hp-wmi: Add support for HP OMEN 16-ae0xxx (8CC0)
      commit: eab8db4c8fd6cf14372469c2103d80e13bb2327b

--
 i.

