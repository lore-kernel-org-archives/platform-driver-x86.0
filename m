Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797944530;
	b=iVIOEaw27fO483IEpMMfgI89pc+LjdTEVrW4gkgh0H6no/JpplrdQ8JjAyDXdQzaqMLe
	 f81tGdiYZIXVgKhXvrsGoQCqe7KdGRNbz7pp3APWvVR9BCbxESrRnkTK98spju/+q3Oxg
	 Rxnv8iTWUHT1mtPF1r4G7o/8CjCywaB3RfUhdAHClXVhHH7K4uwHEP0+gMeppVs3zxgNc
	 2uFvjvBwH/TxKeYAtcOwhseZ6J8xBzxqdWwwxUWMNJ28kwF4gjVnWoCGw/uKoo6a0Uyvu
	 N+yfDsHoVyUP1geJYGmxb0tc2ibPzFVSQh1Kn9KP0RmxyC9JsdWkCFqaQ4hvWCAz8HQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797944530;
	h=Received:DKIM-Signature:Received:From:To:Subject:Date:
	 X-Bugzilla-Reason:X-Bugzilla-Type:X-Bugzilla-Watch-Reason:
	 X-Bugzilla-Product:X-Bugzilla-Component:X-Bugzilla-Version:
	 X-Bugzilla-Keywords:X-Bugzilla-Severity:X-Bugzilla-Who:
	 X-Bugzilla-Status:X-Bugzilla-Resolution:X-Bugzilla-Priority:
	 X-Bugzilla-Assigned-To:X-Bugzilla-Flags:X-Bugzilla-Changed-Fields:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-Bugzilla-URL:Auto-Submitted:MIME-Version;
	bh=6qjGgLau4280m+CLsH3XDUh8q8dU8mCdDE1fEqXwy/M=;
	b=it0tZVw/L+Sf+3P1yGj/3hzVrIFkmnFTZVOLvaaAHQN5sB8mqQoFlLvL4I0zK0MPGyXB
	 H63eonxAip0blc7F4qfqyY/Q+v+M3c3DxeKZdFwrQg3kSJsg5hx58FKKM/ccMGrMu3XYH
	 v8yd5l4dc7Djn3A7t2PsQ22estfPhLkzfEPOJ8WJNYTebLyoA1wdXmZLMa8AF13ZZLRdU
	 4Vc0oIO9wJ2kN5UQHkHyFg3mqmDb5NeQ/C6NLBg5rdqprCvuEZL+ObTvMG/wvoTm0DCxO
	 sU0Kz4P+MeW0BudwzGtEN6C5AEPdBwd/uc/PVD5Ubc7wEhQ5nhixzfNZNgutc5AGQHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZjYK8QtI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31F7D606A31A
	for <platform-driver-x86@vger.kernel.org>; Tue, 22 Dec 2026 13:02:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZjYK8QtI
Received: by smtp.kernel.org (Postfix) with ESMTPS id 0E8761F000E4
	for <platform-driver-x86@vger.kernel.org>; Tue, 22 Dec 2026 13:02:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797944530;
	bh=6qjGgLau4280m+CLsH3XDUh8q8dU8mCdDE1fEqXwy/M=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=ZjYK8QtIorRtk0lQezXotO8zeFr31PK7JWj6jKrMaA8Yi4pvj7sv9FImZheAA7M+6
	 pKW/6/6N6h7D1iCAhlBXse931B6d0GVCSfvqVh3BJCciUvuMN+cKiG64R7neR4PlGl
	 mlwDAQe4heFlzKsrRGNpfOlni0M5v1IAXWNgAKdT/gVCMc3JTtXJeIPvsjkBCKaqTT
	 w9I2zn3UqHJw4Lb76Jv/05EC7yFNjv0IliHN2dnocceg2xSY+bQ2euiBt0jfcPT5qG
	 JVPih0qI/fiDCDQywt3ik0dzqkJdy83/25ekkNslGkKNT6j3CD9+6UG0uUr7m7Fkue
	 HOdcHV6eDmiVQ==
Received: by aws-us-west-2-korg-bugzilla-alma10-1.codeaurora.org (Postfix, from userid 48)
	id 0AF45240069F; Tue, 22 Dec 2026 13:02:10 +0000 (UTC)
From: bugzilla-daemon@kernel.org
To: platform-driver-x86@vger.kernel.org
Subject: [Bug 222161] platform/x86: lg-laptop: Double input of super key
Date: Tue, 22 Dec 2026 13:02:09 +0000
X-Bugzilla-Reason: None
X-Bugzilla-Type: changed
X-Bugzilla-Watch-Reason: AssignedTo drivers_platform_x86@kernel-bugs.osdl.org
X-Bugzilla-Product: Drivers
X-Bugzilla-Component: Platform_x86
X-Bugzilla-Version: 2.5
X-Bugzilla-Keywords: 
X-Bugzilla-Severity: normal
X-Bugzilla-Who: hasezoey@gmail.com
X-Bugzilla-Status: NEW
X-Bugzilla-Resolution: 
X-Bugzilla-Priority: P3
X-Bugzilla-Assigned-To: drivers_platform_x86@kernel-bugs.osdl.org
X-Bugzilla-Flags: 
X-Bugzilla-Changed-Fields: cc
Message-ID: <bug-222161-215701-sQ57ipCuHN@https.bugzilla.kernel.org/>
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

hasezoey@gmail.com changed:

           What    |Removed                     |Added
----------------------------------------------------------------------------
                 CC|                            |hasezoey@gmail.com

--- Comment #22 from hasezoey@gmail.com ---
I also encountered this issue with my `17Z90SP-G.AA78G` (Gram Pro 2024
edition).
I only noticed this issue as KDE's menu was not opening anymore which is a
single META press, but other combinations like META+E still worked.

Following this issue, i tried evtest on `AT Translated Set 2 keyboard` and =
`LG
WMI hotkeys`. atkbd was only showing the META key, while the lg module was
showing the KEY_UNKNOWN.
Running `rmmod lg_laptop` fixed the issue.

In my case i am running Manjaro. 7.2.6 (and before) was running fine, not
reporting KEY_UNKNOWN, while 7.3.4 (and 7.3.9) was having this issue.

PS: shouldnt the issue metadata updated?

--=20
You are receiving this mail because:
You are watching the assignee of the bug.=
