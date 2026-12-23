Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798068446;
	b=h2N//qBsQLWQENUske/s0wztG4AhHLzsmvH9+tdHrgyJaQbGhJUCKmO2kWjgmm4/Y9uJ
	 j2N6pYrSG2l/i0hORaKpXnNTjqnjS7PhQwEpqesFn+3k2q5hQktcK/LXw1j9SkeIHdpcF
	 aukjCIWywveektQ2ceONESh0woSJ7TktGMABaHsOyRSwk+lSAu8xlhfbzfW0JUd+0LjKz
	 t64iwa/KoONDLmH040ooAm0mdw81D/IHHmbg79F/hq4/+OV+z/iJRsQ/erdZ7mnaByxY4
	 8+H4M+FqmoXnjMdQiuTMOOG8k84+5m1y7vYE+rwafVD2vv3TYMbmICUzhX5CmnD3yPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798068446;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=J2GiK80ezImBr3aqCHHkRyIuH44OwYNlS4//zWvJOv0=;
	b=FEAEsqHZBTesh3aTbmvitUjxBuGN8qWptolSN8v1IPNImRepnhHsyrvo6vXbu5vbMBAE
	 k6pTWxErSWw6blvPQQyJSZH9v5OoiVd+kF3tMMSw8UqxD7aE4el640CNPqAYlUIe7Udet
	 pM8mcsqHftwCq8r+TAlfdJY0hA5rYiN6/WiDn7kynTxVJAxUk1b76KcfZhRENAOTl0QyM
	 oz1K5HOTlbF0z1JKyj4n6sxcz1Ct6CH1oiiIXY0sO16hxvpMVumOOI7RazE7W4lLTH5yg
	 8glH+S0rvhL3mCptMmTvc/e/IuyIr6zU2UsdNBS45ibjLoTBmqTrdNXXnJkvMLNhsXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E14lmD9j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6533606A31A;
	Wed, 23 Dec 2026 23:27:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E14lmD9j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D1561F000D9;
	Wed, 23 Dec 2026 23:27:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798068446;
	bh=J2GiK80ezImBr3aqCHHkRyIuH44OwYNlS4//zWvJOv0=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=E14lmD9jg/aegXWe5ZfOO9QS4ORBXbhn6hLRvHE+2j4ZAFWVTHnSBg18t5AZRyHbd
	 +53BpZ7bqvuQYPZ5o9FG3vxnG5XT5hJK5Y6ARfYu1ajFpyWmwGcMPbjocOaEO2hu0L
	 cxLSQuWuZN0hIolZnE/tXt+wXP8I8r4Fu5zAZVoBTlot9Rbhr+y+96qqh3hci/Iboa
	 BCaE+YaHqslkfTu66+MCoSxX97jSecVATJxdSHNn98rq4xxzXE3ysbtRMm4Yn4sww1
	 bEu/yWgcrE9zN1xvdYIhGX08tO4Xi5TiKSqgYq11frBObiKWi1rzk2+jmXDEEzsH8b
	 8gyg3f4DRa0Pw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 3534E3808236;
	Wed, 23 Dec 2026 23:27:26 +0000 (UTC)
Subject: Re: [GIT PULL] platform-drivers-x86 for v7.5-1
From: pr-tracker-bot@kernel.org
In-Reply-To: <pdx86-pr-20261223005341-730918882@linux.intel.com>
References: <pdx86-pr-20261223005341-730918882@linux.intel.com>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <pdx86-pr-20261223005341-730918882@linux.intel.com>
X-PR-Tracked-Remote: https://git.kernel.org/pub/scm/linux/kernel/git/pdx86/platform-drivers-x86.git tags/platform-drivers-x86-v7.5-1
X-PR-Tracked-Commit-Id: eab8db4c8fd6cf14372469c2103d80e13bb2327b
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 47c288728a64eb14e1a8f739bcb6309dcb0173e7
Message-Id: <179806844560.2030591.11452531665622109216.pr-tracker-bot@kernel.org>
Date: Wed, 23 Dec 2026 23:27:25 +0000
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

The pull request you sent on Wed, 23 Dec 2026 00:53:41 +0200:

> https://git.kernel.org/pub/scm/linux/kernel/git/pdx86/platform-drivers-x86.git tags/platform-drivers-x86-v7.5-1

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/47c288728a64eb14e1a8f739bcb6309dcb0173e7

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
