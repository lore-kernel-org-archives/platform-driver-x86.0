Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796022575;
	b=nYl/mE/Cq3Wzhgr3bTcQHBTiXwZz5RqBjOSRkUk7mHDnMgG1t80maaWT0Iu4P5CZIcXo
	 OJpQF1aNmJNVKc1YW/GCmSTsg6MC3Vn6H8pdjcPPknkWpVPnZhMTHdGSDNeNG9Sw8RFFT
	 10wz05lvwYukTKcEFsUf7g2kXRbjzp3XiKkovnX8jCWCWD+JzBiBYlVdWW9Opn4wAWC1g
	 O8oqYSsg/4CWorZmMHZ4AvBrfek0nSsU7VYT/lgxRJ2YozB+GPB7wESg7c3ShVLB9hnpf
	 aq7ICerDajQ/goc5OnJza4VFXUv5hSqdDMRSPIzTOHYs40ZY2uT4UTASM6MoW+x2AFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796022575;
	h=Received:DKIM-Signature:Received:From:To:Subject:Date:
	 X-Bugzilla-Reason:X-Bugzilla-Type:X-Bugzilla-Watch-Reason:
	 X-Bugzilla-Product:X-Bugzilla-Component:X-Bugzilla-Version:
	 X-Bugzilla-Keywords:X-Bugzilla-Severity:X-Bugzilla-Who:
	 X-Bugzilla-Status:X-Bugzilla-Resolution:X-Bugzilla-Priority:
	 X-Bugzilla-Assigned-To:X-Bugzilla-Flags:X-Bugzilla-Changed-Fields:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-Bugzilla-URL:Auto-Submitted:MIME-Version;
	bh=xJx5ltRylzMmU1pl4SJ98LWpeiZnrdNOP/9ZaEyjjOU=;
	b=EjYC/AhA+1FaCoIfcPmjJtDrpWpYQ92D5JxWGpGislSG3G6p2IDXaD1FcmisrPdnPTMm
	 xrTIBcPg7XiLp/TwnPpZYgKJLwlseMyGG+lYDMzN2ZcNJGaT/+i4ZBV5y567gW9fy4w1F
	 IsShr8+JtCGjHnhGz3RiiQu5JPatit7R6/x9E2fUH+moHfN62eEZYiIDDS6VKs1CUT1+d
	 q5CpSqjNs861cxdRPVex6hjpTlejFhLck4rqFCaKzyUd+GUgAm4w+brt43kGVujcMWCzf
	 x7mOeJMOip9ukwNA+T5yxhK465mx5YphhfNik1AHl3ttTwuD0ckwmsVgu2llzOjQbRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JLiRKtP4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5511606A31C
	for <platform-driver-x86@vger.kernel.org>; Mon, 30 Nov 2026 07:09:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JLiRKtP4
Received: by smtp.kernel.org (Postfix) with ESMTPS id 124741F0092F
	for <platform-driver-x86@vger.kernel.org>; Mon, 30 Nov 2026 07:09:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796022575;
	bh=xJx5ltRylzMmU1pl4SJ98LWpeiZnrdNOP/9ZaEyjjOU=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=JLiRKtP4w0QkjiP8ni+/dwnlmZxb4yseEOX2ekQHWDy8NosB0YGi8eSNiz7hPcyoN
	 yHeJXExMH8Z1oKBDzJ193G9Uw0X93CAX/OACDwaDZ6iFhkRHB4Gtxj7Za2iLg8yAry
	 PBA45V3Isrm+69l6FPo74cR+4n1D/rteL+mT2/fiJZ308y2HsKBndPnq/UWE+70XHd
	 MC5yL00LlPE0valoOxblY+gbl9m0LFWS52mnBTKgB4pBNu656nhm3Z1RQ1YZjgVPFU
	 zZfrtx+Ef44uVhr5KJWVK5nUjKWJU7J5P18YZCP0IgHKLTBBkkwvewyRcz9sIQh248
	 bfh3T4s/F0VmQ==
Received: by aws-us-west-2-korg-bugzilla-alma10-1.codeaurora.org (Postfix, from userid 48)
	id 0FAAF240040D; Mon, 30 Nov 2026 07:09:35 +0000 (UTC)
From: bugzilla-daemon@kernel.org
To: platform-driver-x86@vger.kernel.org
Subject: [Bug 222044] hp-wmi: Mute and mic-mute LEDs not supported on HP
 Laptop 15-fc0xxx (board 8DC9)
Date: Mon, 30 Nov 2026 07:09:34 +0000
X-Bugzilla-Reason: None
X-Bugzilla-Type: changed
X-Bugzilla-Watch-Reason: AssignedTo drivers_platform_x86@kernel-bugs.osdl.org
X-Bugzilla-Product: Drivers
X-Bugzilla-Component: Platform_x86
X-Bugzilla-Version: 2.5
X-Bugzilla-Keywords: 
X-Bugzilla-Severity: normal
X-Bugzilla-Who: zhangheng@kylinos.cn
X-Bugzilla-Status: NEW
X-Bugzilla-Resolution: 
X-Bugzilla-Priority: P3
X-Bugzilla-Assigned-To: drivers_platform_x86@kernel-bugs.osdl.org
X-Bugzilla-Flags: 
X-Bugzilla-Changed-Fields: 
Message-ID: <bug-222044-215701-zLk9Xtp0fL@https.bugzilla.kernel.org/>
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

--- Comment #15 from Zhang Heng (zhangheng@kylinos.cn) ---
Hi Piyush,

Your analysis of the mic-mute LED is correct. The internal mic is the AMD
ACP6x DMIC on a separate card, so PipeWire's software mute never touches the
codec's analog Capture Switch. The audio-micmute trigger follows that codec
switch, which boots muted, so the LED stays on regardless of the real mic
state. This is not specific to 103c:8dc9.

You don't need a kernel fixup for this though - the LED sysfs interface
already does exactly what you're asking for:

  echo none > /sys/class/leds/hda::micmute/trigger
  echo 0   > /sys/class/leds/hda::micmute/brightness

After unbinding the trigger, the LED no longer follows any capture switch;
only writes to brightness change it. The GPIO callback still runs, so
hardware control is unaffected. Putting these in an early udev rule gives
you the "off at boot" default.

Alternatively, to force the mic LED off through the control-LED layer:

  echo off > /sys/class/sound/ctl-led/mic/mode

I would not change the ALSA quirk. ALC236_FIXUP_HP_MUTE_LED_MICMUTE_GPIO is
shared by several HP models, so changing its default trigger behaviour would
affect all of them, not just 103c:8dc9. A per-SSID quirk would also be the
wrong layer, since the symptom depends on the userspace sound server, not on
the board ID.

Your plan to do the sync in userspace is the right one: PipeWire (or the
desktop layer) should write /sys/class/leds/hda::micmute/brightness when it
mutes/unmutes the DMIC stream. No kernel change is needed for this SSID.

One caveat: the audio-micmute trigger aggregates all capture switches
carrying SNDRV_CTL_ELEM_ACCESS_MIC_LED, with "any unmuted turns the LED off=
".
The ASoC DMIC control doesn't carry that flag, so the HDA codec switch is t=
he
only one it sees. Fixing that properly would mean teaching the ASoC side to
expose the flag too - a much bigger cross-subsystem change, not worth it for
one board.

--=20
You are receiving this mail because:
You are watching the assignee of the bug.=
