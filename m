Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797601066;
	b=kOxkgL6V+3TKn20/QacntL329LaatDm4mfKsRQACZFTDzW8P/ChVoOjhu7oS9HJ4f84i
	 5ffZkugypZK2JcFBWM/FrSYpaS+2Vun04m14tGN4shqeJugrdOchyEmPdVBDPVePzA7My
	 azqgF4rCHktwxzVSivPcLgf1k0qkzuhXX8Ii+w66f1A/Yax6wfF9SXCBkSuxSyW/mmgen
	 r2N9wxdEhVtrEKMn7SBqKkrvpwm20OCvktha6jrEVl0KlxBmzO4pUoNZqamgy6CyUz5G4
	 8X8f+2ynzN/1HMckPLrAcmTtIEY/g+xg28xJZXIXrv9PR0vjHPkGhdtRUIAVQHxM4TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797601066;
	h=Received:DKIM-Signature:Received:From:To:Subject:Date:
	 X-Bugzilla-Reason:X-Bugzilla-Type:X-Bugzilla-Watch-Reason:
	 X-Bugzilla-Product:X-Bugzilla-Component:X-Bugzilla-Version:
	 X-Bugzilla-Keywords:X-Bugzilla-Severity:X-Bugzilla-Who:
	 X-Bugzilla-Status:X-Bugzilla-Resolution:X-Bugzilla-Priority:
	 X-Bugzilla-Assigned-To:X-Bugzilla-Flags:X-Bugzilla-Changed-Fields:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-Bugzilla-URL:Auto-Submitted:MIME-Version;
	bh=0xrNmvgqrj1ThXMC9fLmCxYUtDxtKf1YTc9SxS5AZRg=;
	b=r8WJksUwmGMPKYlSHswmG+CbMC2cPnEAH1GX3Js1DKo6Q+/gZvbLh4FhQ0Qe/cK0D92A
	 UFhyYcVqC/GDrVow4xVghiUUKlrtHtlfGbCKXJcGmAAP86GKD9mpR2zSXjIDQrTdCJPGa
	 bdRkUTNSyF5k0wE9Dj90coVNrsHE4Lzp4jtkCbfBCgSnwH2vGOLMqxfesCo7AUaZ6LHGJ
	 K4OWi+8sZ1IvSr9DuOwZ1y0CMOotelNh2BR0VA08Y8uaiiEfGLtBpO9zjhy3n/De9k3A/
	 XS18PRyiy3AEtzHphpC+kODt+CfVUZrUlRp4/IHtJ1p7ehn9fVGo36nYIj0NrUedlTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="M/499ZhC";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5610606A32E
	for <platform-driver-x86@vger.kernel.org>; Fri, 18 Dec 2026 13:37:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M/499ZhC
Received: by smtp.kernel.org (Postfix) with ESMTPS id 862161F000E4
	for <platform-driver-x86@vger.kernel.org>; Fri, 18 Dec 2026 13:37:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797601065;
	bh=0xrNmvgqrj1ThXMC9fLmCxYUtDxtKf1YTc9SxS5AZRg=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=M/499ZhCTpc9D9ji6MVIv6aZH5p8kP3JlCBEk9RFWeiFnX3EmFkF32nQ6QU6f5DH0
	 Vuc9zvfX9DYcaN9vEUzfyvrvhYKKU3dCghZttYMeNXSv7xgZcmxyJ3cAcUbHZ9jTSj
	 5t9IP0ItpJaq6Xhgc93GbSKKd6BK0nz5DiFsoHTTQhvxMI1eLsEdWyQlNB+rgyRaur
	 ckU1qu1JkhySRfuPS9Fsy+5l3EdH/Ygsc/26bycwnGEhGhVEv1PH8wLpIY3scAAFSm
	 xN2kQVVkr6/WXE/ZF2A4i8mlgBa2hFkFL3czFFq0MGEhznAKKiCPy7+qqECfcYIZez
	 FPhlsjQFJzDww==
Received: by aws-us-west-2-korg-bugzilla-alma10-1.codeaurora.org (Postfix, from userid 48)
	id 7968A24006A0; Fri, 18 Dec 2026 13:37:45 +0000 (UTC)
From: bugzilla-daemon@kernel.org
To: platform-driver-x86@vger.kernel.org
Subject: [Bug 221430] nvidia_wmi_ec_backlight: brightness writes silently
 dropped on HP OMEN 16 (2025)
Date: Fri, 18 Dec 2026 13:37:45 +0000
X-Bugzilla-Reason: None
X-Bugzilla-Type: changed
X-Bugzilla-Watch-Reason: AssignedTo drivers_platform_x86@kernel-bugs.osdl.org
X-Bugzilla-Product: Drivers
X-Bugzilla-Component: Platform_x86
X-Bugzilla-Version: 2.5
X-Bugzilla-Keywords: 
X-Bugzilla-Severity: normal
X-Bugzilla-Who: nellensten@gmail.com
X-Bugzilla-Status: NEW
X-Bugzilla-Resolution: 
X-Bugzilla-Priority: P3
X-Bugzilla-Assigned-To: drivers_platform_x86@kernel-bugs.osdl.org
X-Bugzilla-Flags: 
X-Bugzilla-Changed-Fields: cc attachments.created
Message-ID: <bug-221430-215701-QCAc8VoRAg@https.bugzilla.kernel.org/>
In-Reply-To: <bug-221430-215701@https.bugzilla.kernel.org/>
References: <bug-221430-215701@https.bugzilla.kernel.org/>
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

https://bugzilla.kernel.org/show_bug.cgi?id=3D221430

Sten (nellensten@gmail.com) changed:

           What    |Removed                     |Added
----------------------------------------------------------------------------
                 CC|                            |nellensten@gmail.com

--- Comment #14 from Sten (nellensten@gmail.com) ---
Created attachment 311773
  --> https://bugzilla.kernel.org/attachment.cgi?id=3D311773&action=3Dedit
Reference diff: write OpRegion CBL1 on SET (not for merge)

I'm emailing Daniel Dadap about this, as Hans suggested in comment 13, sinc=
e he
has no account here.

I have a related model with the same symptom. I can confirm the analysis in=
 the
description, add the missing piece, and report a fix that works.

Hardware: HP OMEN MAX Gaming Laptop 16-ah0xxx, board 8D41, BIOS F.23, Core
Ultra 9 275HX + RTX 5080 Laptop, hybrid mode, Fedora 44, kernel 7.3.9. With
nvidia_wmi_ec selected, writes to brightness are accepted but the panel sta=
ys
at full brightness, and reading actual_brightness fails.

The missing piece is that CBL1 is the backlight field of mailbox #2 in the
Intel graphics OpRegion, and i915 never writes it.

The firmware is the same as in the description. The WMAA method of
\_SB.PC00.AWMI (an HPQOEM SSDT), method 1 (WMI_BRIGHTNESS_METHOD_LEVEL),
decompiled:

    If ((MODF =3D=3D Zero))                       // MODE_GET
    {
        Return (\_SB.PC00.GFX0.CBL1)
    }
    ElseIf ((MODF =3D=3D One))                    // MODE_SET
    {
        Sleep (0x64)
        Local1 =3D \_SB.PC00.GFX0.CBL1
        Local3 =3D (Local1 * 0x02)
        If ((Local3 =3D=3D Zero))
        {
            Local3 +=3D 0x02
        }
        \_SB.PC00.LPCB.ECPW =3D Local3
        Return (Zero)
    }
    ElseIf ((MODF =3D=3D 0x02))                   // MODE_GET_MAX_LEVEL
    {
        Return (0x64)
    }

As noted in the description, the passed-in brightness value is never read. =
CBL1
is the dword at offset 0x208 of the IGD OpRegion (IGDM at ASLB), in mailbox=
 #2,
the OpRegion 3.x backlight mailbox. Bit 31 is the valid flag and the low bi=
ts
hold the level, 0-100. i915 only logs that mailbox #2 is present ("Mailbox =
#2
for backlight present"). On this laptop it stays at 0x80000064 whatever the
brightness:

    # od -A x -t x4 -j 0x200 -N 16
/sys/kernel/debug/dri/0000:00:02.0/i915_opregion
    000200 000000ff 000000ff 80000064 80000064

So every SET writes 100 % to the EC, and GET returns 0x80000064, which the
driver passes back as a negative int, so reading actual_brightness fails.

I tested a reference fix. Writing CBL_VALID | level to CBL1 before each SET=
 and
masking bit 31 on GET makes nvidia-wmi-ec-backlight work. The diff finds the
OpRegion through PCI config 0xfc of 00:02.0, the way i915 does it. With no
acpi_backlight=3D option, video_detect.c selects nvidia_wmi_ec on its own, =
and
nvidia_wmi_ec_backlight is the only backlight device. intel_backlight and
nvidia_0 are gone. The slider, Fn keys and resume all work, with
BL_CORE_SUSPENDRESUME added to re-apply the level after suspend.

The diff against v7.3.9 is attached. It writes CBL1 on every machine and fa=
ils
probe without an Intel GPU at 00:02.0, so it only demonstrates the mechanis=
m.
It is not a patch submission, since writing i915's OpRegion from this driver
may well be the wrong layer.

I'm happy to test patches on this laptop.

To the original reporter: the od command above is a read-only check. If your
CBL1 is also stuck at 0x80000064, it's the same firmware behaviour.

Disclosure: I did this analysis (ACPI decompile, reading the i915 and
video_detect.c source) and wrote the diff with Claude Code. I ran every
measurement and test above on the laptop myself.

--=20
You are receiving this mail because:
You are watching the assignee of the bug.=
