Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796420755;
	b=yvwXokkFOwLvdByoarzV10sOIFB+qha4XPyBGyRioy4NywuGOoOA78SBa8gHQ9H+hvSe
	 lrcqDNIFtJhUXhdm3Y9kmGnqi04IhHJjQTT3Oef2OtUaUXoBxjE5/naFO94CKfGnKDF4q
	 3HpYtW/4WMalCW9d7xmz9tljtgTstNkLc3m/It8/ZymZNzYa9QArEc9LSTzDAcj6DDrtl
	 WQfrGu/OwElPOEoe0DAs0P0J9y0T2LdxAEjBOLSVqT872BTJSGiHE/MkkrVB59bXyA8MD
	 d9JBOklTbWVqX/yULaCE9jwFYu4H60h1cBlcsCeILM8SUyUpBDT0Wj6SgATUjnhlsqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796420755;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=GhW7PDf2QTP0p+aPXKvzR23V523Xyi/mzpWUeMEBEx4=;
	b=n9joFQbXYGKewNmG+Ck0B2lBFxiXejTXFYCoFGDKFrkpNMKDoxI0NSWFblQAjHV9Xd36
	 k1W+bzLT5OtzPcBKyNXt3z00KIK2PGw96TcJI+MqnGx5+8eTfuGnyU44KoTbLX0oo7UF7
	 gfhWCH4Ejq6vLAEtU8tz1uei73cTNtzx8kC4xvBYDr7s7kmJpCS4/tmoTMK5c1PuHOBkd
	 C6nSC7VnLhNZxAzGgF/mAJXA2V6kUmGT1rm+PwB8D2f6BN8sb8+lrJpmaxCCeM3a9WYuT
	 iGCD7cZv4PUea9liZxnEzRdAOpWad64FF+0mt5kCCZLci2GaZSjyXKMZHHXmgXiJVmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eDyiWWfP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DDF9606A335;
	Fri,  4 Dec 2026 21:45:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eDyiWWfP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A41981F0093B;
	Fri,  4 Dec 2026 21:45:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796420754;
	bh=GhW7PDf2QTP0p+aPXKvzR23V523Xyi/mzpWUeMEBEx4=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=eDyiWWfP5dqhym9145tMjsnqpBWWkQJxMbtvS6lNMv+3ProMvyELoaECDyOMTjIr7
	 GGFG9I92J+9IPlWjEXw4Tvncl0B5NcJ/Nr4ZMT2UDMw8+LmB2/hFXAI5XgU3NBBWkL
	 gsdMT2gv8UAaI0SWjwG+6N4b1KcDQBN7aKUlDRUOH49nLJTxdTB1xW8PRI0QKHoGGH
	 PCA4KWqk1rL6V1XK2aCZZZQL6HArbd4gZe/t/C7cZP8BQU8jSdf/LMd8ZbE6baTGra
	 kvbACt/u07RcXgZxiS2Pxtcf9+Lsc0Ozb45I3it62DPfLbZKLzJQrm7A2g6Kxnx9tR
	 01DMZ07P8AtLA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96DD13808236;
	Fri,  4 Dec 2026 21:45:54 +0000 (UTC)
Subject: Re: [GIT PULL] platform-drivers-x86 for v7.4-3
From: pr-tracker-bot@kernel.org
In-Reply-To: <pdx86-pr-20261204222805-774129574@linux.intel.com>
References: <pdx86-pr-20261204222805-774129574@linux.intel.com>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <pdx86-pr-20261204222805-774129574@linux.intel.com>
X-PR-Tracked-Remote: https://git.kernel.org/pub/scm/linux/kernel/git/pdx86/platform-drivers-x86.git tags/platform-drivers-x86-v7.4-3
X-PR-Tracked-Commit-Id: 561661eadfca683c1d32746dbca951c60708cf75
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: c3500c5ef648855b0063e763d3847688fe68711d
Message-Id: <179642075310.1907006.2090727365971024288.pr-tracker-bot@kernel.org>
Date: Fri, 04 Dec 2026 21:45:53 +0000
To: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, LKML <linux-kernel@vger.kernel.org>, PDx86 <platform-driver-x86@vger.kernel.org>, Hans de Goede <hansg@kernel.org>, Andy Shevchenko <andy@kernel.org>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Fri, 04 Dec 2026 22:28:05 +0200:

> https://git.kernel.org/pub/scm/linux/kernel/git/pdx86/platform-drivers-x86.git tags/platform-drivers-x86-v7.4-3

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/c3500c5ef648855b0063e763d3847688fe68711d

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
