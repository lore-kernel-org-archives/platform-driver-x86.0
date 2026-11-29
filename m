Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795977898;
	b=Db8Dsr5tzw23FzWIqsR7EkixoLEjSwTy0Ww5PWgHVBpdGAknqsXV6N6xzyWWIJQyDxdC
	 aFlw725pw4wnG9cZtxwfqAI3/sqTvu2Ba6HFD+gdRx/rfddW53ip4ASI6bM/fjZJ6MOH6
	 QKIJ69D3Tkvx8uZpxQNOKluCoVmGAUbr+z05GNTp/14Cj1VjM9HxI7pGidWYapvzkgmpO
	 1orvi6llWnHuUkM9Fgaxz0lcKACInKflbk1rfu12/V2me8zXWMo+1fKwY5tREN1OJEjmQ
	 Ipcwcji8Oe5hbsyMAcYtSszreISYbZYWrjWj3Jfe2ImoMXG8sJMTQIucrFk7SHkoDbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795977898;
	h=Received:DKIM-Signature:Received:From:To:Subject:Date:
	 X-Bugzilla-Reason:X-Bugzilla-Type:X-Bugzilla-Watch-Reason:
	 X-Bugzilla-Product:X-Bugzilla-Component:X-Bugzilla-Version:
	 X-Bugzilla-Keywords:X-Bugzilla-Severity:X-Bugzilla-Who:
	 X-Bugzilla-Status:X-Bugzilla-Resolution:X-Bugzilla-Priority:
	 X-Bugzilla-Assigned-To:X-Bugzilla-Flags:X-Bugzilla-Changed-Fields:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-Bugzilla-URL:Auto-Submitted:MIME-Version;
	bh=emy1N0qrL3EwNhuUUdpqSM4GCeEfYnKiI5E8BHF/9Ic=;
	b=4qmvCMnD55ChbSRrVkMUyrtgRxyupmxFNMiRdEdQUec/D/+ZhWmLtDA5cZeYnTlGxadC
	 7ZvLISkZjIOQyQDp4YXdNro3swbF85axeG9GHOPt0Ry4GbIkhKeZlN0jzstKsxnBUxfwt
	 /Tmz8OgP+GFIZotbxHBlLL3Mshmt3E1IUa2e2lz68PnuSMhUjzAoX7jrag2+hav7LMNNV
	 AyChTiEi662opQHo5g8aggqdHTDjQWAeSiSdqFLWmbBFy6aryoyc6+wfsiN6DgfrliURR
	 jKRFuKpPeSmHKbX1YnnLG4rmY0lFcUOeBhuWNTCvhF+yeCAiukThqq+PdehNbH1aDXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KUm8y7pf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6536F606A327
	for <platform-driver-x86@vger.kernel.org>; Sun, 29 Nov 2026 18:44:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KUm8y7pf
Received: by smtp.kernel.org (Postfix) with ESMTPS id 787081F00897
	for <platform-driver-x86@vger.kernel.org>; Sun, 29 Nov 2026 18:44:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795977897;
	bh=emy1N0qrL3EwNhuUUdpqSM4GCeEfYnKiI5E8BHF/9Ic=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=KUm8y7pfNEh4Evf/egm25ZobaqXAkc8VuziIHA934ffh55zBXJfoGrGLU+676dcOW
	 KpB3aAdXME+VssbFYttgkV4UuCxEoqDevzY435YVjyCvkfmOKEesYI3fVtKDJMpXP3
	 GUjZHXQimSy0JwpHxbg2AgQLNrRO5mZfUVfnoFS2J8JM41fQoulXFwOXRL+c4gqS2/
	 aDcmy1UObIdnmyWG5rK+YY7HUsYLYtHgTE2dNVzGOb9w7c+dTrNtlKzoLnkMDScp6O
	 oIyryD8XNVQe2Nb03N1G+Z1LUc96eAqR1W/+V4SLPlL5MbV6f7oSpLL2ptDUKJSk2t
	 7US7Xh8TFEFmA==
Received: by aws-us-west-2-korg-bugzilla-alma10-1.codeaurora.org (Postfix, from userid 48)
	id 6BAEE240040E; Sun, 29 Nov 2026 18:44:57 +0000 (UTC)
From: bugzilla-daemon@kernel.org
To: platform-driver-x86@vger.kernel.org
Subject: [Bug 222342] [BUG] platform/x86: asus-wmi: kbd backlight cannot be
 set on ZenBook UX431DA (DEVS 0x00050021 is a firmware no-op) [PATCH ATTACHED]
Date: Sun, 29 Nov 2026 18:44:57 +0000
X-Bugzilla-Reason: None
X-Bugzilla-Type: changed
X-Bugzilla-Watch-Reason: AssignedTo drivers_platform_x86@kernel-bugs.osdl.org
X-Bugzilla-Product: Drivers
X-Bugzilla-Component: Platform_x86
X-Bugzilla-Version: 2.5
X-Bugzilla-Keywords: 
X-Bugzilla-Severity: normal
X-Bugzilla-Who: icar.nin@protonmail.com
X-Bugzilla-Status: NEW
X-Bugzilla-Resolution: 
X-Bugzilla-Priority: P3
X-Bugzilla-Assigned-To: drivers_platform_x86@kernel-bugs.osdl.org
X-Bugzilla-Flags: 
X-Bugzilla-Changed-Fields: short_desc
Message-ID: <bug-222342-215701-XqkAtnmgdP@https.bugzilla.kernel.org/>
In-Reply-To: <bug-222342-215701@https.bugzilla.kernel.org/>
References: <bug-222342-215701@https.bugzilla.kernel.org/>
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

https://bugzilla.kernel.org/show_bug.cgi?id=3D222342

=C3=8Dcar Nin Solana (icar.nin@protonmail.com) changed:

           What    |Removed                     |Added
----------------------------------------------------------------------------
            Summary|[BUG] platform/x86:         |[BUG] platform/x86:
                   |asus-wmi: kbd backlight     |asus-wmi: kbd backlight
                   |cannot be set on ZenBook    |cannot be set on ZenBook
                   |UX431DA (DEVS 0x00050021 is |UX431DA (DEVS 0x00050021 is
                   |a firmware no-op)           |a firmware no-op) [PATCH
                   |                            |ATTACHED]

--=20
You are receiving this mail because:
You are watching the assignee of the bug.=
