Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796409834;
	b=QpAhAFQaRT+u8j8vIk5MRHUquv15XvTP6YwhgJSbIA9Nub9yyJwO/62d9oQufQFWbqUY
	 zQuLcTFfe5lW1w1Efu6Hm/2UlSXdv+W3efpCztpOmakowOYQu2hZ6W1+T5RV1ntRVxAcr
	 7Bh83VBm2yOFBq/Negqns+g16rO52vhhjVpFSKwRtnV/e1KRsZEWHR/yCrfi6aXBHiEWB
	 1xI9xQ9pUW7MbpvS8ADIQNjIF5xsembjW/2/+Ebq4EX4wLFyknaYhhbxRLOFt3uZ0w3KO
	 UHAU94aiL7EPthoO9R8Zkg1Qu7zMMNkWhkLSmpk0uQK79dJIlrupwuEK3KWcHXKVG/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796409834;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=uwsXtvrZgGYOlcpIVf3mbvT3CFnmkWcMQr7d8SnK+NM=;
	b=KlhJQ4VDYTRYgI3qX47NFgBn2JBHN+70ZDCnvVEIvL7hyzqiVyu3aiiko0XfZqJYgs6X
	 qPbKVbyKXVuZrrdMgMBym+iI/+xS1ju6mAZD4rg7nzcTmuaI37ap4xOFYt5k5DNkhY+NE
	 t0TViOPJNS7y1SA4ApmtZGye59MCoEALrqLOwBICjbx0TAKbmfl/gySJzR0W9gZM6bDtR
	 SmNfc/8ctaNH9cNaSyTXkBhe0UNVGWC2s8YyiXj+5IRk+Mo1P5+Xxg48B2ib5lG0haD0y
	 EsMTYBHXabG9d4/TRGosdDmOhlhCCXCh3HkrL0CucWKXKXoB1fjUC2gEZBWlzOr/3rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UoDQJyfZ;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3FD5606A322
	for <platform-driver-x86@vger.kernel.org>; Fri,  4 Dec 2026 18:43:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3FD5606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UoDQJyfZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796409834; x=1827945834;
  h=from:to:cc:in-reply-to:references:subject:message-id:
   date:mime-version:content-transfer-encoding;
  bh=uwsXtvrZgGYOlcpIVf3mbvT3CFnmkWcMQr7d8SnK+NM=;
  b=UoDQJyfZxdi2CP/817V0W8O77dAFK14eXLwFG+8qizF6dSDXsWdzph0J
   3oi3wunwRuRZa5OuQqW8oWVIVgReb4eAJ/+sMNLMPGaxUwDf9/MUmJWYQ
   0eVxPaZNXbiq8YWIDbi0rUZWVl79RLfmbs/rCgeSoQKAs3S6XVIWQBEnK
   wNt7pUtCJQ67uEqeRtJpHBWzyEzX01e6vF7wq3QB+f82ovZAnFHlj1YEu
   MBhuPj42iCOtNYIGVY+mWsgM/+Lsb9tWIGL/3U95c6IigHLTkfqhV76uM
   4yw+2W5MGTaznTdhhnuzBECH7zXDy7HQy5BCZKAHzmK/SLmxEJAOV7MFq
   A==;
X-CSE-ConnectionGUID: h9JaDQwRQU+jRwwdBqXwTw==
X-CSE-MsgGUID: jEn0KCNkTh2UbI8RzlEpkw==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5374933"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5374933"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 10:43:53 -0800
X-CSE-ConnectionGUID: wRaOuRPgT8GKSgHzt/jlnA==
X-CSE-MsgGUID: NK7hcd/rR6GunT8UZT/B7Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="13939525"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.47])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 10:43:51 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: Hans de Goede <hansg@kernel.org>, Seth Forshee <sforshee@kernel.org>, 
 Matthew Garrett <mjg@redhat.com>, Thorsten Blum <blum@kernel.org>
Cc: platform-driver-x86@vger.kernel.org
In-Reply-To: <20261120162940.867852-2-blum@kernel.org>
References: <20261120162940.867852-2-blum@kernel.org>
Subject: Re: [PATCH v2] platform/x86: apple-gmux: Fix max_brightness limit
 check in gmux_probe()
Message-Id: <179640982660.24655.11890615568321925165.b4-ty@b4>
Date: Fri, 04 Dec 2026 20:43:46 +0200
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

On Fri, 20 Nov 2026 17:29:41 +0100, Thorsten Blum wrote:

> gmux_read32() returns a u32, but the maximum brightness is stored in the
> signed ->max_brightness field. Large values can thus become negative and
> bypass the GMUX_MAX_BRIGHTNESS check.
> 
> Store the maximum brightness in a local u32 variable until after the
> bounds check, and then assign it to props.max_brightness. Use dev_warn()
> instead of WARN_ON() to report an out-of-range hardware value.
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
[1/1] platform/x86: apple-gmux: Fix max_brightness limit check in gmux_probe()
      commit: 8b469c35a184759a7ad1b5e248a6c2e7fb76296b

--
 i.

