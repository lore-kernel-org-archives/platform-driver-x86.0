Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796622143;
	b=apQzO2jBlokZnsNE7F56Y/dLsAx2MjG1JkltWVRCtrJWZPPACbY0TfG/fe1nYFKPJyXl
	 M7VvPdo5M9FgKBgjb3is0Q0R4y0fCi/zptbPgjFy7l35i9l0XAyD6J8FpYU5hpdtox9mr
	 hiYZ1U2TjiR722eeHjxNn3/Kfgkp8x9x+l0pIl+z0sx0xedibJxCdh/tg+OLO0sLpkTpK
	 2XHs+bCDzDPhtr+RFZ/Py2D4W2TkPxubJyy9hT+ylqllzNTRdHOVRNYHaFOvyVAbzQcLz
	 6+VjScAM7pl/Y5lnoTY0SmFrP9H/c2b0emIZEOR83pz70fREIIgAYOGfsFty7e4fp2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796622143;
	h=Received:DKIM-Signature:Received:From:To:Subject:Date:
	 X-Bugzilla-Reason:X-Bugzilla-Type:X-Bugzilla-Watch-Reason:
	 X-Bugzilla-Product:X-Bugzilla-Component:X-Bugzilla-Version:
	 X-Bugzilla-Keywords:X-Bugzilla-Severity:X-Bugzilla-Who:
	 X-Bugzilla-Status:X-Bugzilla-Resolution:X-Bugzilla-Priority:
	 X-Bugzilla-Assigned-To:X-Bugzilla-Flags:X-Bugzilla-Changed-Fields:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-Bugzilla-URL:Auto-Submitted:MIME-Version;
	bh=SatARnasLJFG9wpXsuI1PLlXdoyIBlGICGlXicGv5FM=;
	b=Jto1L/kUzol7rbegZi2HVqBgRtETZBl5NVVk+obFmb4goow1Qys3IcNKrelxlkKXXx2i
	 iB2udvUQDCOkOsFgJZNtYYR84FPfVfZuYLLi0ZOOQPl02YadeaaDrC8pXl/L4D9jYSXCq
	 rEjAL6G3umNEi2VUzdwFBhFdqTm1i/WkTb1lcotMAyf0yjZkbaPvZGwXgjCseTvI6YESr
	 Q/E580S9deqvoTj4LSlPXbh7X7hqY4+GFP961rgs7sixBKqbSfCwqqZWYpf/t/uhJjyaw
	 9K7WZjL67oxrKASjysaf4hT+HNiJgxbNgDGYPPEjw3gi/CH4zRW3DRswcDu9SnATM/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aYykBs5F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90E7D606A31D
	for <platform-driver-x86@vger.kernel.org>; Mon,  7 Dec 2026 05:42:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aYykBs5F
Received: by smtp.kernel.org (Postfix) with ESMTPS id 6F1D51F00A10
	for <platform-driver-x86@vger.kernel.org>; Mon,  7 Dec 2026 05:42:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796622143;
	bh=SatARnasLJFG9wpXsuI1PLlXdoyIBlGICGlXicGv5FM=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=aYykBs5F2aeCyX49rB08MQY10VPWa9+M6CGF7lxEos0Y+/uAfJ+KeuTjTgE5OeCnM
	 imKiPPftK9l9JxZ6ZoaKgN2fpdKF/IHfKqStOWnMo42GfzVjl0TJJjhxyxHgV9ViKf
	 tx4hnEpVp7EV6H5DJIo6kigB4IIHEXOi2ad/vLPbrUMNKIYy3deYbufwHLDcQJq8Hh
	 enxFanahaFKW+rotXBnTUb8CEOwpFYdLmuht27FisAv35HSNPNeeNxzhRczpoqXxvA
	 kjmZSEVxpt3Glh2LhtAuf2LvSHN2Ebu0MhhuKKbOcIxUnA3f5RnEePDa5/zDSJKBel
	 M3UbdqFaFjlNw==
Received: by aws-us-west-2-korg-bugzilla-alma10-1.codeaurora.org (Postfix, from userid 48)
	id 63DC0240040E; Mon,  7 Dec 2026 05:42:23 +0000 (UTC)
From: bugzilla-daemon@kernel.org
To: platform-driver-x86@vger.kernel.org
Subject: [Bug 222044] hp-wmi: Mute and mic-mute LEDs not supported on HP
 Laptop 15-fc0xxx (board 8DC9)
Date: Mon, 07 Dec 2026 05:42:23 +0000
X-Bugzilla-Reason: None
X-Bugzilla-Type: changed
X-Bugzilla-Watch-Reason: AssignedTo drivers_platform_x86@kernel-bugs.osdl.org
X-Bugzilla-Product: Drivers
X-Bugzilla-Component: Platform_x86
X-Bugzilla-Version: 2.5
X-Bugzilla-Keywords: 
X-Bugzilla-Severity: normal
X-Bugzilla-Who: neonblade018@proton.me
X-Bugzilla-Status: RESOLVED
X-Bugzilla-Resolution: CODE_FIX
X-Bugzilla-Priority: P3
X-Bugzilla-Assigned-To: drivers_platform_x86@kernel-bugs.osdl.org
X-Bugzilla-Flags: 
X-Bugzilla-Changed-Fields: 
Message-ID: <bug-222044-215701-53zopGShgB@https.bugzilla.kernel.org/>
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

--- Comment #21 from Piyush (neonblade018@proton.me) ---
Hi Zhang,

Tested attachment 311692 (222044-8b2f.patch) on board 8B2F (subsystem
103c:8b2f), kernel 7.3.8-arch1-1 with only the alc269 module rebuilt from t=
he
patched source (nothing else changed, no model=3D override, no manual hda-v=
erb).

Before the patch: hda::mute exists, no hda::micmute, mic LED stays dark.

After the patch:

-> dmesg: "ALC236: picked fixup for PCI SSID 103c:8b2f"
-> /sys/class/leds/ now has hda::micmute
-> The mic LED is not in the inverted state. Mic unmuted: hda::micmute=3D0,=
 LED
off. Mic muted: hda::micmute=3D1, LED on.
-> Reboot while unmuted: LED off at boot. Reboot while muted: LED on at boo=
t,
matching the restored mute state.

So the patch fixes the 8B2F board as expected. Thanks!

--=20
You are receiving this mail because:
You are watching the assignee of the bug.=
