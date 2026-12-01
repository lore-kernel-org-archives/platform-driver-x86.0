Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796124388;
	b=B+q4nYnghWlUjM/MzDQZTrOBTXC7FiqV6QM8boIoqPazlVSIyegHfizkBY3TbBpKuptU
	 14FzYPMDTw78WUkZfTUYRyqgWXC87hGVlrn2OaUDUBeCw9F7Xx/QqDyID1b33HqmA/zjW
	 LbK+4OARmvH8RWLwnc8YIZBrX2LG5XEPwU47m12ZeIMwx+rEAb4zC9ebwJYITospRR823
	 RzK/7tG3iAB2SLAIfPqiro51FsKh0nu7VBmWO5HUABCqsrZ6i5vPf11yh5y8A4FovW2pm
	 TUjw5cxokk7+VrBZ2683oP08Be9u9pj87tVXeHHschrDuyzALV3MDF8p05l1duM7YIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796124388;
	h=Received:DKIM-Signature:Received:From:To:Subject:Date:
	 X-Bugzilla-Reason:X-Bugzilla-Type:X-Bugzilla-Watch-Reason:
	 X-Bugzilla-Product:X-Bugzilla-Component:X-Bugzilla-Version:
	 X-Bugzilla-Keywords:X-Bugzilla-Severity:X-Bugzilla-Who:
	 X-Bugzilla-Status:X-Bugzilla-Resolution:X-Bugzilla-Priority:
	 X-Bugzilla-Assigned-To:X-Bugzilla-Flags:X-Bugzilla-Changed-Fields:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-Bugzilla-URL:Auto-Submitted:MIME-Version;
	bh=Qv2/dzF4q8LIJ6FpazKJe6MXgUMpokDDz7K33TrHkRE=;
	b=1iggqqng4hrwhTmobJKoACtSkBswc0TPySOaLquQwdENVeGWoG3E75kz/TVzZhdi4VOJ
	 q+ZF9dw7uS06ntk1zEQyHuxdZyLDFDbyD29AONsMa3u9T0oOORQrCFk1WYZG6Ua86Qjtg
	 jjn4S3gv+hhXZ9OptGQbNVYK5K7k+sPERf8F3lPAw9myneWvwp2xlgmcFYQ+mFSB626M0
	 cR3LZl24xtCOEiWQjze4DnM6rKpIk3kf1X8WIBuLxNPI9OhRSYr03zgIkSWq/KaLm9fDN
	 wnWF8V3Gh93UPD0ZqERthSqxnaWKAbz7fdawejyYKimzR9q4G3vZ0Y5JFg4JdFl/xcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LUc2QY7h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C34B606A688
	for <platform-driver-x86@vger.kernel.org>; Tue,  1 Dec 2026 11:26:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LUc2QY7h
Received: by smtp.kernel.org (Postfix) with ESMTPS id 7032D1F00926
	for <platform-driver-x86@vger.kernel.org>; Tue,  1 Dec 2026 11:26:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796124388;
	bh=Qv2/dzF4q8LIJ6FpazKJe6MXgUMpokDDz7K33TrHkRE=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=LUc2QY7hEVMfXiB4wmKMtEqqLp/D+2fh8hOe0mb0aj658V6QY5bmB1NK8LrSiQm/c
	 uGosLdeyeE3Mzd8PswV79YmDhLOhPHuDFQ/5YeXuAN7tGAVtW9UCL3SluKuCjx/s5s
	 3xSnT3LZCHjnD3U/C3X+ft0eTbPqyJwaiMeHcXfFxZnGty0h+35Sl96+713oAyXk8t
	 LUfrTDBSgPISXqfxGASMUhCrWX6YbdMRh/6+kOGPcQoCMv1ZL3LTUSrhT+YSVnVVJD
	 A4IkyDthlujqk2TnNAsz1EfGNqbqW0LPjZIrFObSB5Px84qdOmpKO6b+/5v0EXAaX5
	 z1DUzMdos/tBQ==
Received: by aws-us-west-2-korg-bugzilla-alma10-1.codeaurora.org (Postfix, from userid 48)
	id 6CA3F240040C; Tue,  1 Dec 2026 11:26:28 +0000 (UTC)
From: bugzilla-daemon@kernel.org
To: platform-driver-x86@vger.kernel.org
Subject: [Bug 222044] hp-wmi: Mute and mic-mute LEDs not supported on HP
 Laptop 15-fc0xxx (board 8DC9)
Date: Tue, 01 Dec 2026 11:26:28 +0000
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
Message-ID: <bug-222044-215701-kP2XxFQheb@https.bugzilla.kernel.org/>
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

--- Comment #17 from Piyush (neonblade018@proton.me) ---
Correction to comment 14: I tested with the equivalent override
(options snd-hda-intel model=3Dalc236-hp-mute-led-micmute-gpio), not with
the patch itself. Without the override the speaker mute LED doesn't
work on my 7.3.6 kernel, so the LED quirk doesn't seem to be in that
build yet. Could you tell me which tree/release the patch from comment
13 went into? I'll re-test without the override once I'm on a kernel
that has it.

--=20
You are receiving this mail because:
You are watching the assignee of the bug.=
