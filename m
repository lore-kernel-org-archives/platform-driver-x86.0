Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.121
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797330156;
	b=NH5xgc4Irni7SGpheBclsB0iXdcW0XaKFkJGQb/gmBUkNAuste2IYBbtbn8oR9QJ2j9/
	 5i2G8HApatGljR5RJ5CdLQjMs4nr9ZsUETP5U+Q4g4MfbKLAlKywC8npJiG0vAPkotEAa
	 FMnVutXAt63uAN7VONusqRgU5AHxApuvuiHw4M4GyfDnFAj9fDqsDEd3gE06rls01Uaq6
	 AQ1yvNXksEaSux8HeG32VHkUUbH7yTjUCBfk/DKhZUNSKJ84n6NLp5vPBCLlFTR+xj6xL
	 TYAfEzlu8G3lGRZdxsLzyZ2GEuHtnQbEYyZAFTugzDWOh0qsS6R4hvl8mDuofvpqWpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330156;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type;
	bh=xjTjfFBs5ZrOzbM7omsA7Aehbes50wFz/3ca5U0d3x8=;
	b=kQiii/EnCNpe/ky30P4AGiCwewCitWHSpYyifEn6Ag6K2b12g/9C+nIaBn1qmNY3cSIj
	 YVqYPEcBGQF/0WnxsieNt6Y/X69/2GHrSLdNTGVwCFDxCEujr6w4+j0sb518O3nuNrEdK
	 /izSs5MsCSc/07ga67IZ7clU3Nn/FCkVofxhqkZQTHdjun513EuVuJSh7NVC4H98yuwCB
	 4XtgmSX/r1PYUQRtz+42RoYDdJw+9Kc68f8qTxllvOuUNs5tteB/uvVMH7Lrlep6Rf4qk
	 xpm3nojtLn+i8YL3AxOX0wRAuNk13oLsdmAvAUM6JgV1X7zHzlwvZMlNvCzVHfJKfQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pm.me;
	spf=pass smtp.mailfrom=pm.me;
	dkim=pass header.d=pm.me header.i=@pm.me header.a=rsa-sha256 header.s=protonmail3 header.b=HyaazjSB;
	arc=none smtp.remote-ip=79.135.106.121
Received: from mail-106121.protonmail.ch (mail-106121.protonmail.ch [79.135.106.121])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43836606A31D
	for <platform-driver-x86@vger.kernel.org>; Tue, 15 Dec 2026 10:22:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43836606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pm.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pm.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pm.me header.i=@pm.me header.a=rsa-sha256 header.s=protonmail3 header.b=HyaazjSB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pm.me;
	s=protonmail3; t=1797330154; x=1797589354;
	bh=xjTjfFBs5ZrOzbM7omsA7Aehbes50wFz/3ca5U0d3x8=;
	h=Date:To:From:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=HyaazjSB99lkSChFt/GA6LuikXmxI2yBVX0zbdVXhUGeE5FbweZ7NwIYzIaOk0UvS
	 5KLlpx/kwBmpr3ZPZRvciYz8WYJAaDRcDxS1cu2xvHEiKHDzAXPRyVdBA4LmS4uzfK
	 90p8jx+Jv1x9VQyZTB1F8eBboCLpFU5aPw3CTzxPmwYQiFVfL+OnwDAF9c4CqN04jE
	 5lEErgpXw5UQyLF4018IDVrS0zu63iH8grmOPR5QWlb6e0MAvLjLedpEVoQ2lKnNFD
	 afyOztSzmtuL3TmfiuyTZk+MmuvvxcERQ/2dT6AQ0ltKp3UOo8EkzyRopNA2qw/ZnJ
	 UvWxV8qqRa60A==
Date: Tue, 15 Dec 2026 10:22:30 +0000
To: "platform-driver-x86@vger.kernel.org" <platform-driver-x86@vger.kernel.org>
From: Girl on Linux - Anousjka <girlonlinux@pm.me>
Subject: [RFC] platform/x86: msi-wmi: handle Display Off hotkey on MSI Katana GF66 11UE
Message-ID: <jmsGeOej0UGRXJpXJkFkAywguG3wSRsnHwLSza32FIF6fBrVe4BlAEp0rMbSK0qwHNEEF4qh9KrhXld8QYGicJD1Wb2Y0tYzGlYctLl_OL0=@pm.me>
Feedback-ID: 144785728:user:proton
X-Pm-Message-ID: 6c257d1ea17fc780f93a6569ab41b05a738bab70
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; protocol="application/pgp-signature"; micalg=pgp-sha512; boundary="------8ad651cec735ec3abbc9959ff481dada13150d95e91df79c14c8d9df7dd468bd"; charset=utf-8

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------8ad651cec735ec3abbc9959ff481dada13150d95e91df79c14c8d9df7dd468bd
Content-Type: multipart/mixed;boundary=---------------------c7f83102f28ae4a9ab656dcf0510ff17

-----------------------c7f83102f28ae4a9ab656dcf0510ff17
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain;charset=utf-8

Hello,

I would like to request support for the Display Off hotkey on the MSI Kata=
na GF66 11UE in the Linux msi-wmi driver.

**Hardware**
- Manufacturer: Micro-Star International (MSI)
- Model: Katana GF66 11UE
- BIOS version: E1581IMS.313

**Software**
- Distribution: CachyOS
- Kernel: 7.3.8-1-cachyos
- Driver: msi_wmi

**Expected behaviour**

The MSI GF66 Katana 11UE user manual documents Fn + Right Arrow as the Dis=
play Off hotkey. This function is intended to turn off the laptop's built-=
in display.

**Observed behaviour**

When pressing Fn + Right Arrow, the kernel reports:

`msi_wmi: Unknown key pressed - 0x4b`

This event was reproduced in an isolated test.

The scancode 0x4b does not appear to have an entry in the current msi-wmi =
keymap.

**Requested support**

Would the developers consider adding support for this firmware event to th=
e msi-wmi driver?

The appropriate Linux input keycode may be KEY_DISPLAY_OFF (245), which is=
 already defined in the Linux input-event codes.

If necessary, the mapping could be restricted to the affected model using =
a DMI-specific quirk to avoid unintended effects on other MSI laptops.

I understand that the MSI WMI driver is currently listed as orphaned in MA=
INTAINERS. I would be happy to provide further diagnostic information and =
test a proposed change on this hardware.

Thank you for your time and for maintaining Linux hardware support.

Kind regards Anousjka
-----------------------c7f83102f28ae4a9ab656dcf0510ff17--

--------8ad651cec735ec3abbc9959ff481dada13150d95e91df79c14c8d9df7dd468bd
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----

wrsEARYKAG0FgmshFMwJEHM7MwxFJhBARRQAAAAAABwAIHNhbHRAbm90YXRp
b25zLm9wZW5wZ3Bqcy5vcmf75szclBLSrOWsY/hCCUPBBlI2djpmsaIkde9T
d+VY2RYhBCryZfpsipTzz+nxgXM7MwxFJhBAAAAwiAEA8cihTJQLzjBc61hr
diFWuRU3DtkUIjlyb84wrUUGGNEBAOx76s+NUNDt4cYOyuDnioRXxLvbGaBA
SGEw6sbXyFsD
=X78f
-----END PGP SIGNATURE-----


--------8ad651cec735ec3abbc9959ff481dada13150d95e91df79c14c8d9df7dd468bd--

