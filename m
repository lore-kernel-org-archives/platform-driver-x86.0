Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796125159;
	b=aiL/rCMcFepBeYoTdHnVGVM7ANZOc3Ksxk3ecZuXATg6++RaE1f3IFrodKBBZbRllqNo
	 +2sDt4LYxPni6mMQ3nRSgDPzHqmNO8SEQo3JrNBETqDi+flptNZLKeAhoYwm8HIY1pOiH
	 1CFDR0z4Jf6ESdCql++6gilXRuF6N6wGJx9B+Q2v18ql5UEcAHhRR/KV5zkWPFQZJN/UL
	 tp6NVsWIxgQxTo4NX61Rjev74c/KJnglZsXA+X6RbApSbv+xN3eK2f9SYEZW2Z/C5g8p6
	 tsgh4sEbGIoJHKn1WV9xfzCoxEwEjuy96NTS5vuDyB/zA3MuduDdrwQKIzuleDiKTdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796125159;
	h=Received:DKIM-Signature:Received:From:To:Subject:Date:
	 X-Bugzilla-Reason:X-Bugzilla-Type:X-Bugzilla-Watch-Reason:
	 X-Bugzilla-Product:X-Bugzilla-Component:X-Bugzilla-Version:
	 X-Bugzilla-Keywords:X-Bugzilla-Severity:X-Bugzilla-Who:
	 X-Bugzilla-Status:X-Bugzilla-Resolution:X-Bugzilla-Priority:
	 X-Bugzilla-Assigned-To:X-Bugzilla-Flags:X-Bugzilla-Changed-Fields:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-Bugzilla-URL:Auto-Submitted:MIME-Version;
	bh=SkrUZF2/nFZAm/l/7d9l40c7stTGuSi3/jngkJWu2PE=;
	b=TSUWy9TUP361FkrL2tas8BZk6ruVNhUbvIHeMG1AsFrZY6/hRfpj5EuuyJcXT19k/lZo
	 MJipOTMnsMsZR3OpwvThffIUMzji9YGziiP1E7kEoGNdHUArnprbNLSaGzkSa/Yw0Vw+A
	 9nlx/gAmg2CnCWpIdvIfYpu+54H2KbGY5DLOoqbi10D7YAvF8jHDqVSLt1H7HG2NFgAO1
	 oy5Yy+QNLyl4NTPa5mrPv7eB8ImUnOlDwpZFb3WvQJUQAMHO1pG9HT/wqPYTy7UpyFp4+
	 q3NT1A7ogyuz853vIPHeC5kkBqrsbR5O/vi24nB2ODsrCyOcKtQIECvfRnHnpeKDgmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="dAr/JX7u";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AD9B606A31A
	for <platform-driver-x86@vger.kernel.org>; Tue,  1 Dec 2026 11:39:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dAr/JX7u
Received: by smtp.kernel.org (Postfix) with ESMTPS id DD8241F0089A
	for <platform-driver-x86@vger.kernel.org>; Tue,  1 Dec 2026 11:39:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796125158;
	bh=SkrUZF2/nFZAm/l/7d9l40c7stTGuSi3/jngkJWu2PE=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=dAr/JX7uiAV3W09jJlNRwu4SZkUG1kdgfjSRAiTRmRTkOVx+V2IJXRg50xxu7lndw
	 xdZjzbSLpuE53GbHqYq15URhwPITtpZw3MaSs7IlHg9M+ipBHj3djABKeONOmq7gzg
	 ELmem2lcRpPau3FYk41Q6+8I9kxQOiAptor3BcZcc8Rwhrn4uA6XXeXsJ+WeNvJS33
	 TGRtYXpLOF/2ALze6i3iX2si7PucH1AWljtukAU7mno2k4WA7kKyJQo1hQssO89YuB
	 CvMghEbm0WFortVDH5XFkWriK4gmi9xf7JxI1W1n6RdxcH5z/+SfRglpGrJOYbwQug
	 EIFlr2FN/pxmQ==
Received: by aws-us-west-2-korg-bugzilla-alma10-1.codeaurora.org (Postfix, from userid 48)
	id DA482240040E; Tue,  1 Dec 2026 11:39:18 +0000 (UTC)
From: bugzilla-daemon@kernel.org
To: platform-driver-x86@vger.kernel.org
Subject: [Bug 222044] hp-wmi: Mute and mic-mute LEDs not supported on HP
 Laptop 15-fc0xxx (board 8DC9)
Date: Tue, 01 Dec 2026 11:39:18 +0000
X-Bugzilla-Reason: None
X-Bugzilla-Type: changed
X-Bugzilla-Watch-Reason: AssignedTo drivers_platform_x86@kernel-bugs.osdl.org
X-Bugzilla-Product: Drivers
X-Bugzilla-Component: Platform_x86
X-Bugzilla-Version: 2.5
X-Bugzilla-Keywords: 
X-Bugzilla-Severity: normal
X-Bugzilla-Who: neonblade018@proton.me
X-Bugzilla-Status: NEW
X-Bugzilla-Resolution: 
X-Bugzilla-Priority: P3
X-Bugzilla-Assigned-To: drivers_platform_x86@kernel-bugs.osdl.org
X-Bugzilla-Flags: 
X-Bugzilla-Changed-Fields: 
Message-ID: <bug-222044-215701-it0IZzoIrB@https.bugzilla.kernel.org/>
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

--- Comment #18 from Piyush (neonblade018@proton.me) ---
Hi Zhang,

I need to correct my comment 17. My test there was not clean: I still
had an override (options snd-hda-intel
model=3Dalc236-hp-mute-led-micmute-gpio) in /etc/modprobe.d, and I hadn't
regenerated the initramfs, so I wasn't really testing your patch. I also
posted the result before checking it properly. Sorry about that.

I've now redone it properly. I removed the override, regenerated the
initramfs and booted 7.3.6-arch1-1 (the patch is in linux-7.3.y since
Nov 10). With model unset, hda::mute and hda::micmute both exist and
both follow the mute state (brightness 0 unmuted, 1 muted, for the
speaker and the mic).

So the patch works on a stock kernel with no override, and no further
kernel change is needed. I also can't reproduce the mic LED staying on
at boot on a clean setup, so please disregard my earlier analysis of that.

Thanks again, and sorry for the noise.

--=20
You are receiving this mail because:
You are watching the assignee of the bug.=
