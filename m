Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796130437;
	b=GPAFSQQ9KnHY70sr93o27a4bx6phsK2xsJGgydCRNoLUBqAkEJ+KtaH1dC3cS8wu6Er/
	 JTDxaoHb3gakm27+0EUWo8LW3vPnD/aBNPjhcJHimVWHOHe/JjJmPLT75oSYQov/Esnuz
	 lyW3RFIzCsPk3c5lG+kMh3fNd7Ab1YLIrfQ2xXQLRxp/6v0A+8eswZpScLBq114WNwvHr
	 hWK8ymPKfLCC9nzgjN2MtqkRgwTomvl5uheEvFBc7oVpKWpFsmzEpNgNt5FGt+azENAQg
	 1HxQgRPAkLChHILVAd6UHl8NNJQi6Oq60z3fCrXrc8v0Yo0S4dBRtuuoTj5xXzFPM0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796130437;
	h=Received:DKIM-Signature:Received:From:To:Subject:Date:
	 X-Bugzilla-Reason:X-Bugzilla-Type:X-Bugzilla-Watch-Reason:
	 X-Bugzilla-Product:X-Bugzilla-Component:X-Bugzilla-Version:
	 X-Bugzilla-Keywords:X-Bugzilla-Severity:X-Bugzilla-Who:
	 X-Bugzilla-Status:X-Bugzilla-Resolution:X-Bugzilla-Priority:
	 X-Bugzilla-Assigned-To:X-Bugzilla-Flags:X-Bugzilla-Changed-Fields:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-Bugzilla-URL:Auto-Submitted:MIME-Version;
	bh=thNdyvnr0WZxiAEjoI67lFj5WoI2rMm38uCO3P2IT58=;
	b=w1uI6DWB0fa/xUD6Kmo99IVN0JBzAcJT/SMgOaFJvEqJpUXpJjJeiWJJieyRDSQhbx6b
	 XmXdwhhCKsSiTi8hbTD1BRPB2/kU20KTuc/qEMrA0sU+KQiQUhvIxexaOMlpzlu3xkv0Z
	 yc9oPaWF5wlv/AwSvuJ5xfwLhVQ3f1os2bbVzfTFaBGK06SaRCsCOpGIWLjpUQ0sNRkAn
	 nHn1NUvupBOtZdXm1LD8G0doEN1lUBG9DUir206sVJI7KflXH5Iksby8POpHkBCifp1xd
	 LE633uuk3QDr3RIqpjbus8ICEYZgm6qcHdTRiNpZyjr2/YG5jUcw4YOUK88PqWHaB1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EXAS3mcD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 401FC606A327
	for <platform-driver-x86@vger.kernel.org>; Tue,  1 Dec 2026 13:07:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EXAS3mcD
Received: by smtp.kernel.org (Postfix) with ESMTPS id BCEE41F0092B
	for <platform-driver-x86@vger.kernel.org>; Tue,  1 Dec 2026 13:07:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796130436;
	bh=thNdyvnr0WZxiAEjoI67lFj5WoI2rMm38uCO3P2IT58=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=EXAS3mcDfGayfrK/k8bnUaoLHJMvVIICIyb5YQrmpQRzFYw1Gz23jRxLYlCRZtEOp
	 elCWM8DKG9vjJLtsPzxgePt80dJQOpQDYywEPgf8IIA5A+gKUTf/YrE32Sz2KJ0jZ3
	 r2AsszxYwDjlhQZQG0QHArZvyu4giaR9ksZ8ztfUg3X5d0lCI6PlKlYkxRtHkeLeiG
	 r+6cq7AcVQa3cLkS6tyfPminv2qGzs4wQfFooqGMDgvM/t41vTu+sf870xWSbBY4pm
	 4byIT9lllzv1Fg1Uk7c7Bx+ytgY89Lq+Ypw9dqMfmXdF1ERqU/7uY2JHdPbwu4jrPt
	 D9qrik4cFXz4w==
Received: by aws-us-west-2-korg-bugzilla-alma10-1.codeaurora.org (Postfix, from userid 48)
	id B9A0F240040D; Tue,  1 Dec 2026 13:07:16 +0000 (UTC)
From: bugzilla-daemon@kernel.org
To: platform-driver-x86@vger.kernel.org
Subject: [Bug 222044] hp-wmi: Mute and mic-mute LEDs not supported on HP
 Laptop 15-fc0xxx (board 8DC9)
Date: Tue, 01 Dec 2026 13:07:16 +0000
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
Message-ID: <bug-222044-215701-aPg9RUlj1Q@https.bugzilla.kernel.org/>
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

--- Comment #19 from Piyush (neonblade018@proton.me) ---
Hi Zhang,

To clarify my earlier comments: I have two HP Laptop 15-fc0xxx
machines, both ALC236 on stock 7.3.6-arch1-1, and they are different
boards. What I wrote before applies to the first one only.

1) Board 8DC9 (subsystem 103c:8dc9): with your patch, both LEDs work
   with no override. hda::mute and hda::micmute both exist, and GPIO 0
   is set up as an output.

2) Board 8B2F (subsystem 103c:8b2f): not fixed.
   - dmesg: "ALC236: picked fixup  for PCI SSID 103c:8b2f"
   - /sys/class/leds has hda::mute but no hda::micmute
   - GPIO is not configured (enable=3D0, dir=3D0 on all three pins)
   - "Mic ACP LED Capture Switch" exists, but toggling it does not
     light the LED

The mic-mute LED on 8B2F does work if I set the GPIO up by hand, the
same way as on 8DC9. With mask and direction at 0x0f, the LED lights
when GPIO 0 is driven low (data 0x0e and 0x00) and stays off when
GPIO 0 is high (0x0d, 0x0b, 0x07):

  hda-verb /dev/snd/hwC1D0 0x01 0x716 0x0f
  hda-verb /dev/snd/hwC1D0 0x01 0x717 0x0f
  hda-verb /dev/snd/hwC1D0 0x01 0x715 0x0e   (LED on)
  hda-verb /dev/snd/hwC1D0 0x01 0x715 0x0f   (LED off)

So 8B2F probably needs the same ALC236_FIXUP_HP_MUTE_LED_MICMUTE_GPIO
as 8DC9. I can test a patch and send a full codec dump if useful.

--=20
You are receiving this mail because:
You are watching the assignee of the bug.=
