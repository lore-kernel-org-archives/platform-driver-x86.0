Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796494434;
	b=fZWsuAkpI4g3pCmxVMtuIbzJy5kBNK7Ob1Jxo1TpWi/1a6Q/jnmHGg6kiQi6QCASyd/Y
	 4cjQySQHJRFoA+8WTk1UiXYCNCvPbGSxVbVwCL7y6n4+dQ+0RmpoUrs/JUUfGjTTtCtVJ
	 /rMLJinS468+mC22ycCRnxtc+ECNVhOSociN5RrsKt2gpZEEQ+dOOjXdVgfXh49GpA/GD
	 ggEe9aSYGnRmooeHWCuTWH75kon+MUMVOicHfONQZOsbtqWDH936F7hi3YsGC8IO0puvD
	 cLqimGnF1pMHC4jP/IQCcJhJL9Moxe6Kr16SYpbH0pgo4IZa2bhW3u0lpFZhmhbNIgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796494434;
	h=Received:DKIM-Signature:Received:From:To:Subject:Date:
	 X-Bugzilla-Reason:X-Bugzilla-Type:X-Bugzilla-Watch-Reason:
	 X-Bugzilla-Product:X-Bugzilla-Component:X-Bugzilla-Version:
	 X-Bugzilla-Keywords:X-Bugzilla-Severity:X-Bugzilla-Who:
	 X-Bugzilla-Status:X-Bugzilla-Resolution:X-Bugzilla-Priority:
	 X-Bugzilla-Assigned-To:X-Bugzilla-Flags:X-Bugzilla-Changed-Fields:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-Bugzilla-URL:Auto-Submitted:MIME-Version;
	bh=yPayB/7cUYYtRCBPfoCJ4Ckm51adIPaBJcGRacHmjSQ=;
	b=BReD93wsInK8lfxvVgs31KxXTMdidQRPlrEscjEYjvBbUmwFBf7jA49XWXkFo2UMF1nX
	 mkQNSvOmuCpLT2fCw2u0R2g0sBcx8Of7b2JUYThwrYAT8Qp/fORYh49InqJ+uoRXGWTw7
	 E5S4mSxqKTC6B1DDUQbtfrObdcsCec8STl6ebyGsR2egJblIv5vXUBhlkz9vJwYMSqsZr
	 MePlx0TWmw0jkd98GUE+AhyARf+16VNyQ7Aom6BIfetxKpWx6I5KINi0tDhyZ4EgFx/We
	 gMKkNXcTMjAOOzaVG2p/Nx0IvzTJzaIpkJhpNBfqkmYLYIw6omAgdKa8VGNyCKWmtdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i1sscXBk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D38E606A31F
	for <platform-driver-x86@vger.kernel.org>; Sat,  5 Dec 2026 18:13:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i1sscXBk
Received: by smtp.kernel.org (Postfix) with ESMTPS id D6C781F00A07
	for <platform-driver-x86@vger.kernel.org>; Sat,  5 Dec 2026 18:13:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796494433;
	bh=yPayB/7cUYYtRCBPfoCJ4Ckm51adIPaBJcGRacHmjSQ=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=i1sscXBks2/DsK/uR8bNga7M5ifaYHY5C6ZNW0TRl5DpyJXcz9lRlM9t2PF1vshFV
	 mAR+7fRialtWD2k7eGVb+D8wzSjrYL1dVFOO+8QrOIekz2Iwk8UhbdekOlSrrCqT7D
	 yGF4FGRX/aEKw5MLxpaz08m6HMBP7XlpUF1xWAOsN3AbUySvRgRQQvuZ1YsVLTQi0h
	 GGVfyuujxqAMcOYlxF3xu3pFnJnzb6MaSUsfkpELfCXyRVfNvSBA6VxxXDgqcZxIyg
	 VtGDqgheRXbgMKfiRUPxJAcBX3hZw/3KbwCVCbbctbRus8+RLBfdwiXTUZs20b3tI4
	 ykz986ppXFSkw==
Received: by aws-us-west-2-korg-bugzilla-alma10-1.codeaurora.org (Postfix, from userid 48)
	id D2048240040F; Sat,  5 Dec 2026 18:13:53 +0000 (UTC)
From: bugzilla-daemon@kernel.org
To: platform-driver-x86@vger.kernel.org
Subject: [Bug 222390] asus-wmi resets BIOS fan mode on ASUS NUC 14 Essential
 (NUC14MNK)
Date: Sat, 05 Dec 2026 18:13:53 +0000
X-Bugzilla-Reason: None
X-Bugzilla-Type: changed
X-Bugzilla-Watch-Reason: AssignedTo drivers_platform_x86@kernel-bugs.osdl.org
X-Bugzilla-Product: Drivers
X-Bugzilla-Component: Platform_x86
X-Bugzilla-Version: 2.5
X-Bugzilla-Keywords: 
X-Bugzilla-Severity: normal
X-Bugzilla-Who: web@alan.build
X-Bugzilla-Status: NEW
X-Bugzilla-Resolution: 
X-Bugzilla-Priority: P3
X-Bugzilla-Assigned-To: drivers_platform_x86@kernel-bugs.osdl.org
X-Bugzilla-Flags: 
X-Bugzilla-Changed-Fields: attachments.created
Message-ID: <bug-222390-215701-zVvMNYpbzS@https.bugzilla.kernel.org/>
In-Reply-To: <bug-222390-215701@https.bugzilla.kernel.org/>
References: <bug-222390-215701@https.bugzilla.kernel.org/>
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

https://bugzilla.kernel.org/show_bug.cgi?id=3D222390

--- Comment #1 from Alan (web@alan.build) ---
Created attachment 311680
  --> https://bugzilla.kernel.org/attachment.cgi?id=3D311680&action=3Dedit
kernel config, 7.3.7

--=20
You are receiving this mail because:
You are watching the assignee of the bug.=
