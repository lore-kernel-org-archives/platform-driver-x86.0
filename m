Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797638972;
	b=Ex80OAgg4Ya+X8Ba05nQGZPfYQhcjOA8MXh5nT94Vr1f05mZ1QdqZA2ZouXcAYWmPSD7
	 Yg1wk1gbia99Hnfx4X/HaiVcNSSSPikRVzy5p5n5DqNc85stdxF13xpiAUHTo/mCHNSrg
	 izpuNBLxrLAjkWahW7ZEE/DU56wfjE2uWQ68DoCQfqVH7p33Ae937cQLpzlGhSXxZ5ZL4
	 Wt7e8tqIvHsocRwJOwqCyze+8ynnD65eKBQ0JO6WcVtZFSGKZd1Svo3wAoCnwqvphvnQL
	 nvSgiO0mSVTE8wv9AMmeAxGlp38r4dY21LY2rJ6b4W8FG+BP+KLhmfBNey5v60789QQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797638972;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=50r6D37A9JA854TKv3jhCPFY8Z3c7dTzSV5HpIk63dw=;
	b=pr3WDFRwccZ9NjLMIa59jzVi6jjxW/N/nRRBXGpXj7OeIVmApwA3OLc41POjPPqyBjpM
	 Jc3+kyQRcJFlOimIPYDZoawNxVWcw5gljkSTpvbYWTC+ogspLNF5gvbm5ulkP7DkZPNNR
	 mE0WNby7ESGsFB97nUEgX0m+cjxeD4/R6zhv4xwTJeMCbczSc9710GlupkMt40GTjAwbZ
	 541OAaCwIyfWvy5wq/j55yi5GKFtsHRrs0FJmJUrQ3FFHw36K2e3WZY+Bs0nsCq+b18O4
	 aJHdWhV1YNkFnbbm3Aj1gEyT6dShmORYimA7f1/PW1bTFFPG1w9ZpL3EauNyzkSxJ9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="Sea/NioQ";
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D990606A334;
	Sat, 19 Dec 2026 00:09:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D990606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Sea/NioQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797638972; x=1829174972;
  h=from:to:cc:in-reply-to:references:subject:message-id:
   date:mime-version:content-transfer-encoding;
  bh=50r6D37A9JA854TKv3jhCPFY8Z3c7dTzSV5HpIk63dw=;
  b=Sea/NioQ92x4xrl2ujkBQYTOdg+1V8MtPX4/69JQHCW2PaNuJ8SDb2wB
   jO8pimqFgHsEbce363dpmFW5uYk5f4LxXfljRhMjVcycA7NZRzRXYylZh
   NWHCmceKshe0zh6DnTZzvUO26pqDuf7g7IL1PnWa8GYEw1PB/eGumlKNh
   SmZ/vAFzzum1126AfiF9kYH6Kw5teGDZn9WtnZazKr240dtw8V177Tt+y
   nGzVf0BeBbrtgvMLxt1WwWbkaNZAXJVubUQnYz75dcH7d0ZEDVHx51aN5
   AkZrD8rl5SFnRWHdrBeloH2NaoEu8BzXA5JWpuI+IRjJFSQO8jDY9zK3f
   Q==;
X-CSE-ConnectionGUID: K3bYO9qkSGSD51RnzVEUFQ==
X-CSE-MsgGUID: BPNR3LFvRAyt9Ue5tPIkDA==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6817767"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6817767"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 16:09:32 -0800
X-CSE-ConnectionGUID: 12GPED5xSjeg7jyt8Vy7xw==
X-CSE-MsgGUID: 7XdqYmPUSpSqNoB1tBuBHA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="18194427"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.243])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 16:09:25 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: Corentin Chary <corentin.chary@gmail.com>, 
 "Luke D . Jones" <luke@ljones.dev>, Denis Benato <denis.benato@linux.dev>, 
 Hans de Goede <hansg@kernel.org>, Nikita Ivannikov <www.nextry@gmail.com>
Cc: Chipang Kao <chipang_kao@asus.com>, platform-driver-x86@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261125215431.120307-1-www.nextry@gmail.com>
References: <20261125215431.120307-1-www.nextry@gmail.com>
Subject: Re: [PATCH 0/2] platform/asus: asus-armoury: GA403GM power limits
 and a MAINTAINERS fix
Message-Id: <179763895969.7007.6213399489015986065.b4-ty@b4>
Date: Sat, 19 Dec 2026 02:09:19 +0200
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

On Thu, 26 Nov 2026 00:54:29 +0300, Nikita Ivannikov wrote:

> This series adds power limits for the ASUS ROG Zephyrus G14 (2026)
> GA403GM and fixes a MAINTAINERS gap left by the move of the ASUS
> drivers to drivers/platform/asus/, which I noticed while preparing
> patch 1: get_maintainer.pl returned only linux-kernel@vger.kernel.org
> for a change to asus-armoury.h.
> 
> The two patches are independent. Patch 1 was tested on my GA403GM as
> described in its changelog.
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
[1/2] platform/asus: asus-armoury: add power limits quirk for GA403GM
      commit: f161cd961a464cbbf2e19b9195401d10956e9123
[2/2] MAINTAINERS: cover all files in drivers/platform/asus/
      commit: 83dceb390fb55d2d28d17dd27f0cc566c0fbe4a9

--
 i.

