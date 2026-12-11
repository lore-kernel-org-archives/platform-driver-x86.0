Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986581;
	b=oI6BnAo0cLvZkyx5vn4IKfcri5S/YZB3Zv1lHg29CFP99U+XeyOwggJrJ1PpMYRIzh3K
	 DwEWJpY2AVgFcAeKPFxLDITFcYnxnK14rsJnsyM1BsB8kE97duKPJgln3j7ciN0IxIRYS
	 9BFKC4PT7l2F9se9/kUv1fc7bBoYVnJiseLcmM1Y0uP+6lryRS2GpAu1t2DDqNmWqjOVJ
	 IXDuVUrv8caRBmrdgPDLRL5f8EW5FMzgqU9dSqqIajlPGB2M3/D8Qfd28vtz0JiM1JrHP
	 w4zVpOCRVv6M5c74drOQ7DCzTCTgU+u3cJBeN0eggA4bVMIz0rdZEpKvt9xQS16l7Xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986581;
	h=Received:DKIM-Signature:Received:From:To:Subject:Date:
	 X-Bugzilla-Reason:X-Bugzilla-Type:X-Bugzilla-Watch-Reason:
	 X-Bugzilla-Product:X-Bugzilla-Component:X-Bugzilla-Version:
	 X-Bugzilla-Keywords:X-Bugzilla-Severity:X-Bugzilla-Who:
	 X-Bugzilla-Status:X-Bugzilla-Resolution:X-Bugzilla-Priority:
	 X-Bugzilla-Assigned-To:X-Bugzilla-Flags:X-Bugzilla-Changed-Fields:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-Bugzilla-URL:Auto-Submitted:MIME-Version;
	bh=PaTCgwbdLkE9xVSftHKmKRfEvho+DlT74IsyZNKcbPM=;
	b=trPYsIq2VtCS5dnabigoXjuS1QdIgaeLR2tL0yJh0sDftTd+9XZxFu+6k+rQUjLG1h7Z
	 3/9+Vb9tjdmBODW4LDhj6q7JVHswLWBFi2xEG/qF5d8FyXPnIEhA62h3ABk5dUjxz9nZi
	 vjRKJOUEA/DQJKurYxA0mBxx6/yVRMFmsNgSjKA01ljAqb5queOdLyugxEtKqPMJmWuPG
	 1xQegbSVUICgXspVKLUwCGIQtmsWMpb+9P9MGXnLtwQYKEbpA/gJnFzAuNOyUq0kRtMP3
	 K7yaljU3kw8DPbtvWBygvsUsig52JfEMzQYA0Xejq3Y20d70P/pzlNgqfA7qJBEWj+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Djw89wgt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63ED4606A31A
	for <platform-driver-x86@vger.kernel.org>; Fri, 11 Dec 2026 10:56:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Djw89wgt
Received: by smtp.kernel.org (Postfix) with ESMTPS id 0902B1F0092B
	for <platform-driver-x86@vger.kernel.org>; Fri, 11 Dec 2026 10:56:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796986581;
	bh=PaTCgwbdLkE9xVSftHKmKRfEvho+DlT74IsyZNKcbPM=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=Djw89wgtP9W30WT6km8ryH1ifOCxp1UTDVs1DwFHUPtOnVJ1PsLBhZu18/CvOzS6A
	 y5JMQfi4mKQJ78j7wtr4eR+ANm3hbcwBAluCdVhJoukhkaTqP/1G1kFxt3ievq4B7U
	 OV9xejIohvXs3WWpPzApZbVT88/UugpFBc3S5bFN9v1A2yIo7pXvD9zsxZkvSeaFLY
	 Nago4fzdIvP+FUvJgjiD9VRovJlvXNi+sJxHQNZohT8z5Ub/19GtWsHH5Q3QcqGFAF
	 vyYJR/SDPT8FK5W+8S+CD1jsuzFjaONMZuM57WYTVmJUZ3n4KxSO0mPgO8e9rTmncY
	 Zdtnlfm0RsMNA==
Received: by aws-us-west-2-korg-bugzilla-alma10-1.codeaurora.org (Postfix, from userid 48)
	id 0113F240040C; Fri, 11 Dec 2026 10:56:20 +0000 (UTC)
From: bugzilla-daemon@kernel.org
To: platform-driver-x86@vger.kernel.org
Subject: [Bug 222398] platform/x86: hp-wmi: query 0x4c error 0x6, missing
 platform_profile, CPU capped at ~7.5W PL1 on HP 470 G7 (board 865B)
Date: Fri, 11 Dec 2026 10:56:20 +0000
X-Bugzilla-Reason: None
X-Bugzilla-Type: changed
X-Bugzilla-Watch-Reason: AssignedTo drivers_platform_x86@kernel-bugs.osdl.org
X-Bugzilla-Product: Drivers
X-Bugzilla-Component: Platform_x86
X-Bugzilla-Version: 2.5
X-Bugzilla-Keywords: 
X-Bugzilla-Severity: normal
X-Bugzilla-Who: tracery.crest-32@icloud.com
X-Bugzilla-Status: NEW
X-Bugzilla-Resolution: 
X-Bugzilla-Priority: P3
X-Bugzilla-Assigned-To: drivers_platform_x86@kernel-bugs.osdl.org
X-Bugzilla-Flags: 
X-Bugzilla-Changed-Fields: 
Message-ID: <bug-222398-215701-N4gIwIDp7n@https.bugzilla.kernel.org/>
In-Reply-To: <bug-222398-215701@https.bugzilla.kernel.org/>
References: <bug-222398-215701@https.bugzilla.kernel.org/>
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

https://bugzilla.kernel.org/show_bug.cgi?id=3D222398

--- Comment #2 from Dene Ellis (tracery.crest-32@icloud.com) ---
Update after disassembling the attached acpidump (DSDT, SSDT6, SSDT11): I f=
ound
the root cause of the ~7.5W PL1 cap and a working workaround via
int3400_thermal's `imok` sysfs interface. It turns out `hp-wmi` is a red
herring for the power limit.

1. Root cause (INT3400 / EC DPDS bit)
- In SSDT11, `\_SB.IETM` (`INT3400`) defines `_OSC`, `GDDV` (returning a
547-byte data vault for this board, `SNPD` / `SSID =3D=3D 0x865B103C`), `IM=
OK`, and
policy UUID packages (`DPSP`, `DASP`, `DAPP`, etc.), but has NO `IDSP` meth=
od.
- Because `IDSP` is missing, `int3400_thermal` exposes:
    /sys/bus/platform/devices/INT3400:00/uuids/available_uuids: UNKNOWN
    /sys/bus/platform/devices/INT3400:00/uuids/current_uuid: INVALID
- As a result, `_OSC` is never invoked with UUID
`b23ba85d-c8b7-3542-88de-8de2ffcfd698`, leaving `\_SB.PCI0.LPCB.DPDS` (EC f=
ield
at offset 0x59, bit 1 in DSDT) cleared to 0.
- While `DPDS =3D=3D 0`, the EC apparently assumes no DPTF driver is runnin=
g and
clamps sustained CPU package power to the ~7.5W fallback floor.

2. Workaround / confirmation via `IMOK`
- In SSDT11, `\_SB.IETM.IMOK` simply sets `\_SB.PCI0.LPCB.DPDS =3D One` wit=
hout
modifying `\_TZ.ETMD` (so EC fan control and thermal trips remain active).
- Running:
    echo 1 > /sys/bus/platform/devices/INT3400:00/imok
  immediately unlocks sustained TDP on AC power: fans spin up normally under
all-core load, and package power holds steady at ~15.0-15.6W (~2.7-2.8 GHz
all-core at ~60 C) instead of dropping to 7.5W after the initial boost.
- There does not appear to be an EC watchdog timeout clearing `DPDS` during
normal operation (re-tested >5 minutes later without another write, still h=
olds
15W). Re-writing `1` to `imok` on boot and after resume from hibernation
reliably restores full 15W operation.

3. Ruling out `hp-wmi` and `SEN1`
- `hp-wmi` (SSDT6): `\_SB.WMID` command `0x4C` (`GTPS` -> `GHWI(0x4C, 1)`)
triggers SMI (`\SSMP =3D 0xC3`) and returns `0x6` directly from SMM firmwar=
e. So
`platform_profile` via `hp-wmi` query `0x4c` is simply unsupported on board
865B and unrelated to the 7.5W cap.
- `SEN1` (SSDT11): `\_SB.PCI0.LPCB.H_EC.SEN1._STA` intentionally returns `0`
for `SSID =3D=3D 0x865B103C` (`SNPD`), only enabling `0x0F` on
`SIBU`/`SIBD`/`SIBX`/`SIBY`. The missing `SEN1` thermal zone logged by
`thermald` is therefore expected on this board.

Since the actual issue is that `int3400_thermal` / DPTF leaves `DPDS =3D 0`=
 on a
platform with `INT3400` + `GDDV` + `IMOK` but no `IDSP` method, should this=
 bug
be reassigned to `Power-Management / Thermal` (`int3400_thermal`), or shoul=
d it
be handled in userspace (`thermald`)?

Dene Ellis

--=20
You are receiving this mail because:
You are watching the assignee of the bug.=
