Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796610391;
	b=Wi1Zif/DemSb1RHVW7jQVD93e2m77Th9RF9tu+HeJHTg4ObYELMkRBURgh43B1U/V3VN
	 hY93ot5u3+Mv2YEZvG3YZ49kEXOxaPh9CkKRRQY0mZx515zFxqKgmtttxI6Uh++N6p5pb
	 cetnJSaQ5jax9hbk09tWVrrXJiX2TUqDKBwGnhnSYAVVQKei4aMZ0KCX019VYRe5AZRI5
	 iVaZBwQ7wQiw/AydFTM1d9KIsuR0a1hGJxmlnGlXIalf48fDkOYW9ntNdH11IgxAHDyGO
	 GV5CqSECvXEqI6eaEihX8oe4h2Zbta07bsfqF9SgpTyN3f81OWTDqs5MRSgOxrhv9rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796610391;
	h=Received:DKIM-Signature:Received:From:To:Subject:Date:
	 X-Bugzilla-Reason:X-Bugzilla-Type:X-Bugzilla-Watch-Reason:
	 X-Bugzilla-Product:X-Bugzilla-Component:X-Bugzilla-Version:
	 X-Bugzilla-Keywords:X-Bugzilla-Severity:X-Bugzilla-Who:
	 X-Bugzilla-Status:X-Bugzilla-Resolution:X-Bugzilla-Priority:
	 X-Bugzilla-Assigned-To:X-Bugzilla-Flags:X-Bugzilla-Changed-Fields:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-Bugzilla-URL:Auto-Submitted:MIME-Version;
	bh=2KL2e1piS52DrR1M7v3nWzuFuyoEWE3PWp/WB1uxzIY=;
	b=4icAuZD6gbIjfxni5SxuwM5u+0FI1VFAlp/xxoPUgdXsSchKKc2EFWp2R/O9pargDlhO
	 tecSYkdphTZS7k7Ghp4bJDoVAGtWUuoqD7MVQlcl9s6hILeBOybL3FrYBAjMmsGdvEeHr
	 6b+/c5ZgFOm+kSuVKm6dUAxJoIfoczS7HZtRqIT1tddgnVxq4fJmyf7jBcGz84FrPyx8T
	 D1UlzjAoIDMcJkIg8kVPWw+upT924A2MKxVKLBTXJD2r3BOdiDsffhMUbfpUMh3g/5tnE
	 ZueVK4djZ5Zvo/UHjDPrxehdU+aISD8v2y6ewueva4+hDqFWKe8OfxpaRr5WQIcAvtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NUbOLxSA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04D40606A31F
	for <platform-driver-x86@vger.kernel.org>; Mon,  7 Dec 2026 02:26:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NUbOLxSA
Received: by smtp.kernel.org (Postfix) with ESMTPS id 8EFE61F00A07
	for <platform-driver-x86@vger.kernel.org>; Mon,  7 Dec 2026 02:26:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796610390;
	bh=2KL2e1piS52DrR1M7v3nWzuFuyoEWE3PWp/WB1uxzIY=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=NUbOLxSAvPxgt9x/Dg9DdQZ1vlJ4YwJI8mKNYWoe1gCnbLirsytn4vQ3YEILLyoEB
	 7nYPjsMEcRX/rn1FCxsyT1bRzJHVxW8Sz8/HG45Ad+1HnJz8eg21eDoF1Ty9JYcgB4
	 BIIWAkPtMhRQqbWncDOWjUjxXyktZAdgidPAOcMJ+9MlcfOaIplJdK+sw2hXXGlTaj
	 4/MFToEsORaSpX76sxlhfvu3Ux6+g7k0Cr1qVHNeBtlrdYkWzhKjCsM3u68XKRVCM/
	 yYGVxQnbF0jMACU0gdQKT1vsZ+z2Y4BhxlkF6Vi3PvXSadH7DWrShTUskquISRnmuM
	 8no2Vx1nfDQiA==
Received: by aws-us-west-2-korg-bugzilla-alma10-1.codeaurora.org (Postfix, from userid 48)
	id 8B348240040D; Mon,  7 Dec 2026 02:26:30 +0000 (UTC)
From: bugzilla-daemon@kernel.org
To: platform-driver-x86@vger.kernel.org
Subject: [Bug 222044] hp-wmi: Mute and mic-mute LEDs not supported on HP
 Laptop 15-fc0xxx (board 8DC9)
Date: Mon, 07 Dec 2026 02:26:30 +0000
X-Bugzilla-Reason: None
X-Bugzilla-Type: changed
X-Bugzilla-Watch-Reason: AssignedTo drivers_platform_x86@kernel-bugs.osdl.org
X-Bugzilla-Product: Drivers
X-Bugzilla-Component: Platform_x86
X-Bugzilla-Version: 2.5
X-Bugzilla-Keywords: 
X-Bugzilla-Severity: normal
X-Bugzilla-Who: zhangheng@kylinos.cn
X-Bugzilla-Status: RESOLVED
X-Bugzilla-Resolution: CODE_FIX
X-Bugzilla-Priority: P3
X-Bugzilla-Assigned-To: drivers_platform_x86@kernel-bugs.osdl.org
X-Bugzilla-Flags: 
X-Bugzilla-Changed-Fields: attachments.created
Message-ID: <bug-222044-215701-Iu6cwGoDQB@https.bugzilla.kernel.org/>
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

--- Comment #20 from Zhang Heng (zhangheng@kylinos.cn) ---
Created attachment 311692
  --> https://bugzilla.kernel.org/attachment.cgi?id=3D311692&action=3Dedit
222044-8b2f.patch

Test this patch, and test before and after applying the patch whether, on y=
our
side, the mic LED is in the inverted state where it is on by default when i=
t is
not turned on, but is off when it is turned on.

--=20
You are receiving this mail because:
You are watching the assignee of the bug.=
