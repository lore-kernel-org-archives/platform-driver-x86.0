Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796265739;
	b=JDHPOWMZw1pJYg8Svav/EPTWw1YYO69qjyDqqUCvT1k5/IgGYzp9Wl7ck52QwUX6LJDE
	 XdS4f4I2jf39KXEsAuIayJ3J7JLdcRV8OgNShZ7923tAo/gpY6X84XVdzNwcDc2pn6LIt
	 N/v/G5Sef5eB8WNBp3omunuB7vICvlY/qpEm3sauF3c8tW9CK61/OZUgpSv9ejJdM3oYc
	 YnQ9xn8xawHu6dc2RFuYCj6MCon9MYbMrlZXex1J9gTovWswEoTJ16uMlmqeCzTtpx7Pj
	 B50anq/pwCDnugdD1AXiSA/H7p9+hQ+EFTv18t2mtkxkiyCaxDRaxyjwag6OKNFt7Pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796265739;
	h=Received:DKIM-Signature:Received:From:To:Subject:Date:
	 X-Bugzilla-Reason:X-Bugzilla-Type:X-Bugzilla-Watch-Reason:
	 X-Bugzilla-Product:X-Bugzilla-Component:X-Bugzilla-Version:
	 X-Bugzilla-Keywords:X-Bugzilla-Severity:X-Bugzilla-Who:
	 X-Bugzilla-Status:X-Bugzilla-Resolution:X-Bugzilla-Priority:
	 X-Bugzilla-Assigned-To:X-Bugzilla-Flags:X-Bugzilla-Changed-Fields:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-Bugzilla-URL:Auto-Submitted:MIME-Version;
	bh=uo2k4bFN7UhOAIEos8/oKnXXDUb8ZX7A0weF2fzI4lM=;
	b=3eJq5uBQTVk3NGIK6Xqo873NF5HYeYDUsMTKMpxbyTwbYDF2nD+55q0aY52/5X6TGglw
	 nOYlreju3HtK+lIOwDlwP0tpFqNDsKOsh12jYuhAgUfgNqtG+8NVlt6WHDQoUl+LJQk4s
	 Rkf47ac9SwJSxb5kx2YMbSj7uXAfhHa/9tPhAJltAeYSBKkcpCXjFazEz56m7h8IrBj5c
	 3wBoAhdvHomr9sD/NNNczhrOd0HZrGgxC53QBbyos7dAbObJiR1xaV5V6LNwg98ppm2cQ
	 29N5MzEyZFcCn8rIJS0wFKGdppx6wo3e/mTWBJxBoL0aVU/MujGOByGLcUqvfYFaV4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RFYiRmTb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 536F3606A322
	for <platform-driver-x86@vger.kernel.org>; Thu,  3 Dec 2026 02:42:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RFYiRmTb
Received: by smtp.kernel.org (Postfix) with ESMTPS id DFF5A1F00896
	for <platform-driver-x86@vger.kernel.org>; Thu,  3 Dec 2026 02:42:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796265738;
	bh=uo2k4bFN7UhOAIEos8/oKnXXDUb8ZX7A0weF2fzI4lM=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=RFYiRmTbP4jjTyVpbebNsSkMg66tMxgzILMIO6I3cI8my9RPG1ZyZwSyD0tYBmUU2
	 t2G7FVodI3vPIJ1EyGfnefyYsw6MxflFNiYbkrOUpdHRbh+Ul4b76XQw5Ch7Pk9oqN
	 3vyKCN1O2/sqtHHb1QuU2wkxu7lB/Pwc/Z1B0nMvsqXgeZgs57A1YqOuNCUdEX/DFZ
	 vdmyMCtfXOGRMAf9Ll6yvtXn0tOH+G4lYdf0Ae3metfdiskptJlB1pPO/toYb2+sT+
	 FnGflfPzZb1nlRyEx300S5Ys4r1xluik0KjQgElpUDDqH5VmWDyHu9MiSF02LFKHTd
	 R5Vcs7JzYZexw==
Received: by aws-us-west-2-korg-bugzilla-alma10-1.codeaurora.org (Postfix, from userid 48)
	id D7435240040E; Thu,  3 Dec 2026 02:42:18 +0000 (UTC)
From: bugzilla-daemon@kernel.org
To: platform-driver-x86@vger.kernel.org
Subject: [Bug 222161] platform/x86: lg-laptop: Double input of super key
Date: Thu, 03 Dec 2026 02:42:18 +0000
X-Bugzilla-Reason: None
X-Bugzilla-Type: changed
X-Bugzilla-Watch-Reason: AssignedTo drivers_platform_x86@kernel-bugs.osdl.org
X-Bugzilla-Product: Drivers
X-Bugzilla-Component: Platform_x86
X-Bugzilla-Version: 2.5
X-Bugzilla-Keywords: 
X-Bugzilla-Severity: normal
X-Bugzilla-Who: W_Armin@gmx.de
X-Bugzilla-Status: NEW
X-Bugzilla-Resolution: 
X-Bugzilla-Priority: P3
X-Bugzilla-Assigned-To: drivers_platform_x86@kernel-bugs.osdl.org
X-Bugzilla-Flags: 
X-Bugzilla-Changed-Fields: 
Message-ID: <bug-222161-215701-5VxxPT5MBt@https.bugzilla.kernel.org/>
In-Reply-To: <bug-222161-215701@https.bugzilla.kernel.org/>
References: <bug-222161-215701@https.bugzilla.kernel.org/>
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

https://bugzilla.kernel.org/show_bug.cgi?id=3D222161

--- Comment #21 from Armin Wolf (W_Armin@gmx.de) ---
Good news: the patch was accepted upstream and will land with kernel 7.5, b=
ut i
expect that the stable trees will pick up the patch as soon as the next mer=
ge
window starts.

--=20
You are receiving this mail because:
You are watching the assignee of the bug.=
