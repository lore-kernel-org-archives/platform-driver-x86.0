Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253149;
	b=JaCp9qCAPv2u4rFZaVSW14FC/ZY0P+KnUgFDKFVHQ9+lnnvs09i2/0PmVcqvSfeKoXUU
	 nMGXkXTEOwZVUI3di062rIDwfWxAUDC4xqv9X4yVsILZtvf1fIh7xuqSYtV90DvDu6CD6
	 yGcoqqR9D/16pezfcxxxOJ3qBKn98ZMbXMxbSF+WovQi4SVGRhUXqUeYPKlG6718NwaSo
	 WB3M3MmlyVyAUU6pjsB3ANzmjWJYuTVWW8Plth7gL+6r35Z6PlPJkjYkIwMHzDdw/LOTW
	 pt4m1yE07KCH8ZZLU3E+9S0VXkW0TvJpWaJ94B3O9S8/+4RYAQJaw4uwOGs30/kxVAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253149;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:To:cc:
	 Subject:In-Reply-To:Message-ID:References:MIME-Version:Content-Type;
	bh=JJgfow8jq2MOvWDHZELGkeMc9nDek6tgfRY2SC/SvHQ=;
	b=PrLc9YcnsTk/8oqUQbOkRThSh3NQ83SBtgCxjco89SaEE00y2n8DeFfsLX6xEjMwfM7k
	 PCvQ7JFuXUR/EVw6CKU9hdUAiKvbMaJ8ktJ/cBQNZqBBxGVeQw6vMt3vhWohudAewJCbV
	 kRal5l9cTiW2rbBeXyMFsnWZBmI8huyVeIH2Ht3YGhAm4bfRPZIBV9Mf9gCBAcGF6jGJ+
	 V+bZLNGGdyvopqkvuXHNY34WbCViMagKqcJ54FobjwwhvM/sDwTkS9I+l39Mo56e5LmzB
	 /9lTbrvYPEByubxaizOhdz2s+cKbGE/IiPdpJDYHl9aLF48ea1uZsBM0vwdd0vi+gtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IGiREmgc;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BBEA606A31D;
	Mon, 14 Dec 2026 12:59:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BBEA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IGiREmgc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797253150; x=1828789150;
  h=from:date:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=JJgfow8jq2MOvWDHZELGkeMc9nDek6tgfRY2SC/SvHQ=;
  b=IGiREmgcMOKGVo+pXeZwGedgzSGo8nWQJpMTXExbIhU4126tkxcJdZUu
   Pj8I9vY6TEp9GKQxAQm33+O5LeK8lfYq1M4cdqXDRLNCdSrXJiyt6vy4B
   8LtNkanyz4gtf/c7eePWOVMloOSroTvLzQ3kLHLOm+DrztX4pDDRQ59NG
   ZZ7LIJ9sjJY7jcrpTJkvKowsiZ+M8ctvzTgQR30/CBLFOATTrw4FcpEPx
   BUPIjRt9fgNbNlJ1JEPCy1bkOC9dmc9iz5TmP8kQtVEQX11spox+/7x9O
   9Sj+ss2rEBVTRTAFACnMLqxzhVauVpMzVKOSpLMte2xtWIWlWAoEQD4FV
   A==;
X-CSE-ConnectionGUID: KV1A98gqRiKJ/Y1h5sZcZA==
X-CSE-MsgGUID: RNGEmdNxR0K7n/WgEvxfAw==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6172178"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6172178"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 04:59:09 -0800
X-CSE-ConnectionGUID: D6+Zx5X/Ssaj6HLKbIYq1g==
X-CSE-MsgGUID: HT9ysasiTKi84LYN5IfQoQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="16722478"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.177])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 04:59:05 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Date: Mon, 14 Dec 2026 14:59:01 +0200 (EET)
To: Hongyan Xu <getshell@seu.edu.cn>
cc: Rong Zhang <i@rong.moe>, 
    =?ISO-8859-15?Q?Ilpo_J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
    Zehao Gao <gaozehao@iie.ac.cn>, Hyunjung <hj351016@gmail.com>, 
    MyungJoo Ham <myungjoo.ham@samsung.com>, 
    Chanwoo Choi <cw00.choi@samsung.com>, 
    "Derek J. Clark" <derekjohn.clark@gmail.com>, 
    Mark Pearson <mpearson-lenovo@squebb.ca>, 
    platform-driver-x86@vger.kernel.org, LKML <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v2 0/2] extcon: synchronize all-connector removal and
 fix Lenovo fastcharger teardown
In-Reply-To: <179483944681.43652.9539572356847924730@seu.edu.cn>
Message-ID: <4b65578d-f16a-923f-6d56-4676d1aa1406@linux.intel.com>
References: <179474326098.103840.15531040789536968458@seu.edu.cn> <179483944681.43652.9539572356847924730@seu.edu.cn>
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

On Mon, 16 Nov 2026, Hongyan Xu wrote:

> Hi Rong, Ilpo,
> 
> Thanks for the review, and sorry for the mess. Let me answer the 
> questions, and also put one thing on the record about where the extcon 
> part came from, because the timeline matters here.
> 
> v1 link: https://msgid.link/20260806060526.1189-1-getshell@seu.edu.cn
> 
> That is the patch I posted on 2026-08-06. I should have put it in the 
> cover letter - my mistake.

Ah sorry, I think I might have mixed up persons and/or names.

I ended up taking Hyunjung's patch because of confusing tags in your 
latest submission which I didn't want to sort out myself, but put you as 
Reported-by into the commit anyway.

> Why the extcon patch exists at all, and why it is in this series:
> 
> v1 only cancelled the work inside the lenovo driver 
> (devm_work_autocancel). After sending it I went back over the teardown 
> path and realized the patch itself was not correct: cancelling the work 
> is not enough, because the all-connector raw notifier in extcon can 
> still be running a callback after the consumer unregistered, and that 
> callback can publish the work again. So the root cause sits in extcon's 
> notifier handling, and that is what 1/2 fixes. That is also why 2/2 says 
> it depends on the preceding synchronization patch.
> 
> On the origin of the idea - I understand the suspicion, so here are the dates:
> 
> My v1 is from 2026-08-06 (link above). It is also the patchset referenced by the Closes: link Ilpo posted in the 1/2 thread.
> 
> sashiko reviewed that patchset back then and raised exactly this "extcon uses raw notifiers, the synchronization is insufficient" concern. I never received that report in my mailbox; I first learned about it from Ilpo's reply on 2026-11-09:
> https://lore.kernel.org/all/2ef4ad43-497f-c40f-b18a-f5b75799d95d@linux.intel.com/
> That is why 1/2 carries a Link: to that message.
> 
> Hyunjung's patch is from 2026-11-16:
> https://msgid.link/20261116122001.3096223-1-hj351016@gmail.com
> i.e. three months later.
> 
> So this did not come from Hyunjung's patch; if anything the order is the other way round. I am not trying to win an argument - I just do not want the record to say I took someone else's work.
> 
> The attribution Ilpo suggested is right, and I will use it:
> 
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/#/patchset/20260806060526.1189-1-getshell%40seu.edu.cn
> 
> On the other points - all fair, all my fault:
> 
> S-o-b order: fixed. Zehao Gao co-audited this series with me, so his Signed-off-by comes first and mine (the submitter) last:
> 
> Signed-off-by: Zehao Gao <gaozehao@iie.ac.cn>
> Signed-off-by: Hongyan Xu <getshell@seu.edu.cn>
> 
> The mangled "Jarvinen": my git-send-email setup on Windows encoded the 
> Cc display names as GBK instead of UTF-8. Fixed now 
> (i18n.commitEncoding=utf-8, sendemail encoding, UTF-8 console), and I 
> checked the headers of a test message before posting. Sorry for the 
> noise, and thanks for fixing my Cc line.
> 
> On Ilpo's point that the extcon fix is not pdx86 material - agreed. I 
> will take 1/2 out of this series; if the extcon change is still wanted, 
> I will repost it to the extcon list on its own with the attribution 

Please do post it there. I don't think I want to sneak extcon patch 
in through pdx86 tree.

> above. And since Hyunjung is already working on this, I am happy to let 
> her series go first - if her approach covers it, mine can be dropped 
> entirely.
> 
> Although I do not have the hardware, the change has been build-tested 
> and manually audited. The analysis and the patch text were produced with 
> LLM assistance, then reviewed and edited by me.


-- 
 i.

