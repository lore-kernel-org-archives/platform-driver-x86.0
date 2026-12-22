Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797949525;
	b=qLzQpL3CPLii17oFrEnMFYjFXyufMB9Njwo6gTAA7X/ULp/LRbglD69+C001dm5EIn4Y
	 1wx/O0Fk/dfxtPyJTR26yJ6u+qO2/F6t2sJ8m8CveIvb+VxHbWPzyuNhZbK5qO4oiOpSV
	 L+d2vLn5lJgrtXqrMnclzE8AsMUAnhnt1coOTI8mbM/j1aJ821CJnwvcGVno81OvP2iiZ
	 fA2fUV0tRUkwJSTJSRFBniliLLAtlIaBlvBzAy8dudWIpJGPQPU5ZbsqT2mkuWIp+lkAF
	 pG2V3HNnKI2HC1Aq2cZXMvA4wEuCxUqfa+yrTDBJTW/8D2QvMAycyWG/lihpiwh4kWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797949525;
	h=Received:DKIM-Signature:Received:From:To:Subject:Date:
	 X-Bugzilla-Reason:X-Bugzilla-Type:X-Bugzilla-Watch-Reason:
	 X-Bugzilla-Product:X-Bugzilla-Component:X-Bugzilla-Version:
	 X-Bugzilla-Keywords:X-Bugzilla-Severity:X-Bugzilla-Who:
	 X-Bugzilla-Status:X-Bugzilla-Resolution:X-Bugzilla-Priority:
	 X-Bugzilla-Assigned-To:X-Bugzilla-Flags:X-Bugzilla-Changed-Fields:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-Bugzilla-URL:Auto-Submitted:MIME-Version;
	bh=dx0pBP4gIAQ4GfvnQT3fO97yl3AUTtzV/fMSBjJPddg=;
	b=WmeNA+TEuV7MONge6+JIZuQ7GN2YL0NY1NSUcDHOyu1FyxHM9bubjl2pbG9tfE4O/Dea
	 TNJ8UvrJrwrd2Z5mOC+TYIw81ZjBMry2gVBOaNJEwcMLIQbrlyOWJeJPmk2dVJKn9/arQ
	 AkxVea6r/JIyrwQsCRVSLBXJ/gJHCWt3CcAlCtsdgU/bUODndDklTM3JfVtzSmX1g035x
	 xb6kcJewE8M1lLV+tjknGkJi3ZbLgQWlbkDqvY9C96MEvrrtgujcSxgKaYz/HaxSKiqvc
	 NplXJCH+Sjcdb2ZjUL9VlrXvdAXc+yNU3kZYyvp+ugibgR3FZ1I6IMo9SJmr0xJI7Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GYceKqJh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 995F2606A31A
	for <platform-driver-x86@vger.kernel.org>; Tue, 22 Dec 2026 14:25:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GYceKqJh
Received: by smtp.kernel.org (Postfix) with ESMTPS id 353F71F000DD
	for <platform-driver-x86@vger.kernel.org>; Tue, 22 Dec 2026 14:25:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797949525;
	bh=dx0pBP4gIAQ4GfvnQT3fO97yl3AUTtzV/fMSBjJPddg=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=GYceKqJha5Evtj4HSxHF0cLkGWOuVYYELpTaUiI8IMFc2KCns9RXhqP8EBuQ2RSLg
	 Jv88ToEYLrtPW3rRoKAHaXZlzAQwzWVLgo+Vq/MyGV26m+096gn02uXufjksk5mwmH
	 boT5eZrTuRbS7ECThmP9oEO80jFPs23XytTpDkNXC6s3Qd1odbKctC1Rzd8WJKGyQj
	 lSnkDwU0YhVTggnYuFDl54Xof7R0sNOYeJ/rX0cS377PI/R2/kFpzKq3867YldnOGn
	 P6NpZ9NCSpb6YdK3ilT5gAXA0kLNQo1jc4WuKiazN224UevFng8dmv20ZgbNPEsjwT
	 WpFV0VJ2jajHw==
Received: by aws-us-west-2-korg-bugzilla-alma10-1.codeaurora.org (Postfix, from userid 48)
	id 2FC7824006A3; Tue, 22 Dec 2026 14:25:25 +0000 (UTC)
From: bugzilla-daemon@kernel.org
To: platform-driver-x86@vger.kernel.org
Subject: [Bug 222161] platform/x86: lg-laptop: Double input of super key
Date: Tue, 22 Dec 2026 14:25:24 +0000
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
Message-ID: <bug-222161-215701-vuxqrcwdLQ@https.bugzilla.kernel.org/>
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

--- Comment #24 from Armin Wolf (W_Armin@gmx.de) ---
AFAIK the pull request with the fix still has not reached the mainline kern=
el,
but i thing this will happen in the comming weeks.

Until then i suggest that you either unload the driver if this works for yo=
u.

--=20
You are receiving this mail because:
You are watching the assignee of the bug.=
