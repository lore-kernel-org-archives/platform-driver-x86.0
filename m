Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796479302;
	b=4Svgq92h8tysmZK7u+P1f3G0B3fqr1841K1QnNpgwkeibKCplVzC+CSJO2rg7XPnBQ+d
	 N0eflpFnSQM3l7X5tOJeNlFIS01AGkfDLaUSjAgG6ui+yxZ3Mi0D/hmE5su6IZiN+9eIi
	 9K2rEH+x7l1gbkev+k2rJXoKQgXREgfIMTJuHRBWelJQxg/OaKAVW2bWZ5U3F5UYIkQuo
	 aWkBwyXokHGUbeGWAVxZsTdlLyXwyTen06PgMund65tKhK99DpQyP9rnfqEFR3GGCECjt
	 at5fucZxErR6XVtJrXbW2RrRwcrrd9HgfjsS6ZWhtwrhg1ESGW9k6qyEoCzrNeO1AxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796479302;
	h=Received:DKIM-Signature:Received:From:To:Subject:Date:
	 X-Bugzilla-Reason:X-Bugzilla-Type:X-Bugzilla-Watch-Reason:
	 X-Bugzilla-Product:X-Bugzilla-Component:X-Bugzilla-Version:
	 X-Bugzilla-Keywords:X-Bugzilla-Severity:X-Bugzilla-Who:
	 X-Bugzilla-Status:X-Bugzilla-Resolution:X-Bugzilla-Priority:
	 X-Bugzilla-Assigned-To:X-Bugzilla-Flags:X-Bugzilla-Changed-Fields:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-Bugzilla-URL:Auto-Submitted:MIME-Version;
	bh=Yodrdw/stEP4Ig7ZrK9oRdU/37nPz5t1zYerXqmfHyI=;
	b=PJrp3uVTpRfWy2xumAup8wu9Pt3qLW2UGNVXzYaI0mofyFNn7R9hEXkYCIjWHiOVKqJM
	 FEBkDm+NY4YpBZRAkOZ6lHbA4eXle8IOrpSYO+zyA2q+LXA0WrCI4Q0UGNlKjqnBKyyNi
	 C3KfkRmPkkzwp/uU7YlAqxbhIop7IjtRDW2LL6nQqQl/ZxS48SoblOUfo2T32fgIEnhcE
	 FGEbkL8zHoKH4oYJBgxzb3Wp1TOHKoC0VEVxQfdM29jabnbbr+XrxELIdVxfALvUebAVY
	 yOnx6NwL9Y3vu1JC/o/fnGqR0EhIEiJrvsjY0wIDRDJ4/fXhvXokGApgkli1ADz+7tA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NAPdvaPh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B80CC606A322
	for <platform-driver-x86@vger.kernel.org>; Sat,  5 Dec 2026 14:01:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NAPdvaPh
Received: by smtp.kernel.org (Postfix) with ESMTPS id 5287C1F00A10
	for <platform-driver-x86@vger.kernel.org>; Sat,  5 Dec 2026 14:01:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796479302;
	bh=Yodrdw/stEP4Ig7ZrK9oRdU/37nPz5t1zYerXqmfHyI=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=NAPdvaPhtTZOmSCbFTE64XTntS5EcVoxxApGD/fGQ7+vprHfyH0Shm8woqBX5ZsKZ
	 o7hgSkUDjjdsH/6t/n2zdWZ975AUkSoubUaUMGhp7Psba5wgCsTj9fzEWpLPel7+LQ
	 upQzlrEwm4GlaofaVZ1XEhmy/Yz8p+iFuRK3H8b1oBIk+EzOxCag2NBKCcQqBpcoEL
	 jyqCZ4UcIPwcEg1gKWHxlVyfRfHq04ulHkZtfwOsLqSlE57occ3kezGGzQA02GSFsV
	 BFDT073aTbqwJF8ek8rkp25eoI1qcbSHMwpFjvx+rICXd67f8Uh/j42Xq3kzIr2lqi
	 eQR+xllU7hIeg==
Received: by aws-us-west-2-korg-bugzilla-alma10-1.codeaurora.org (Postfix, from userid 48)
	id 4E5D8240041C; Sat,  5 Dec 2026 14:01:42 +0000 (UTC)
From: bugzilla-daemon@kernel.org
To: platform-driver-x86@vger.kernel.org
Subject: [Bug 222044] hp-wmi: Mute and mic-mute LEDs not supported on HP
 Laptop 15-fc0xxx (board 8DC9)
Date: Sat, 05 Dec 2026 14:01:41 +0000
X-Bugzilla-Reason: None
X-Bugzilla-Type: changed
X-Bugzilla-Watch-Reason: AssignedTo drivers_platform_x86@kernel-bugs.osdl.org
X-Bugzilla-Product: Drivers
X-Bugzilla-Component: Platform_x86
X-Bugzilla-Version: 2.5
X-Bugzilla-Keywords: 
X-Bugzilla-Severity: normal
X-Bugzilla-Who: neonblade018@proton.me
X-Bugzilla-Status: RESOLVED
X-Bugzilla-Resolution: CODE_FIX
X-Bugzilla-Priority: P3
X-Bugzilla-Assigned-To: drivers_platform_x86@kernel-bugs.osdl.org
X-Bugzilla-Flags: 
X-Bugzilla-Changed-Fields: resolution bug_status
Message-ID: <bug-222044-215701-PrCSQnldVN@https.bugzilla.kernel.org/>
In-Reply-To: <bug-222044-215701@https.bugzilla.kernel.org/>
References: <bug-222044-215701@https.bugzilla.kernel.org/>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Bugzilla-URL: https://bugzilla.kernel.org/
Auto-Submitted: auto-generated
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

https://bugzilla.kernel.org/show_bug.cgi?id=3D222044

Piyush (neonblade018@proton.me) changed:

           What    |Removed                     |Added
----------------------------------------------------------------------------
         Resolution|---                         |CODE_FIX
             Status|NEW                         |RESOLVED

--=20
You are receiving this mail because:
You are watching the assignee of the bug.=
