Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798143824;
	b=yPTG5kYxBm8FWWoo1/+CbFVCfme9zm5YUVvbFQelOivDM1rNN9JeAD0kCPIVXhUMMg+2
	 wEW8sBy1GXqdKcakXWTin0rmOFbDwI9VR6ftvxpKqoSwxsX0RUVMl4NjAwRbsdxef5gzK
	 RuRtf73OShpdHciR7ohoinQxIw1aipWlyXYgAhDmmihLxLBjkus+mJWJ/lg2x/NvyPkCa
	 Wzh6jStAuixyjCKbPADdNU2Ci4kIDj8WVZwwLz2+1GkcnzvFdTZDhgpr+ZRDqkm+4eOj3
	 XQesaVrDyg2oQdHP5ANVDEilwrLLHRiExD8eU4LGXH8Ox/i4ZbN9yL6c/+s3Nl80ctQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798143824;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=+W0M7koMh9UciEM2tBf+tRumA78HwElUA+Xqmmi7ei8=;
	b=JOdHRBcjUT+8unq90zvj7Y5ccC4z4VHkapdookwecqfNfJW6Kbmpt6CaKQErojlVibuf
	 XC3qR747e/ZtwCDeKeC7iQ7cPdQs/RtyOy8i36pM4zRghrDtiK8C48qDHYVjjl66V+IaW
	 oKTZrkf2Z/TkFGVtiuL4gSGmSFrFZHUzuOUDYfiYRK9ro9UUmA5KgoqHmuEb7rCJPSk1n
	 t7mWIe72iYU8/8ELY+s8nOHI5IyuSYsGs+Vz23A4V3Ur925s6ryX0A92S/0P/qe1usfwI
	 wDxthAWnFaUuFIqb14d75k7+RluI6jzo8LUpZjzOukmZu/qVrlp/l4noj+T5w7oVQCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pm.me;
	spf=pass smtp.mailfrom=pm.me;
	dkim=pass header.d=pm.me header.i=@pm.me header.a=rsa-sha256 header.s=protonmail3 header.b=OdV5gct0;
	arc=none smtp.remote-ip=185.70.43.100
Received: from mail-43100.protonmail.ch (mail-43100.protonmail.ch [185.70.43.100])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF816606A68D
	for <platform-driver-x86@vger.kernel.org>; Thu, 24 Dec 2026 20:23:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF816606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pm.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pm.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pm.me header.i=@pm.me header.a=rsa-sha256 header.s=protonmail3 header.b=OdV5gct0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pm.me;
	s=protonmail3; t=1798143820; x=1798403020;
	bh=+W0M7koMh9UciEM2tBf+tRumA78HwElUA+Xqmmi7ei8=;
	h=Date:To:From:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=OdV5gct0771198aGQQ0PkFo4nMjjYpG1Ettu+MdU1RRvV5tg5w2vyw0ZCMxp7rxcL
	 6sRJdWgEcgNB8fUh58pc/Um6ZE1KjNIoosM+c0LPyRkCShoj7671EIn67PDSmG/Vzg
	 M0PEIYnf+JzCnZxd2qQxUSymjqEe+zeY1X3+c/a5njfolyOSK1UuAURNEl1kMOplyc
	 JoDC+vxcAoaFoiUCpkb5e80njKpoel0NhVx5BBn+8AD2lotSVE0zbxN05HTjTj8KPp
	 UHxg2n187QPjhP1iy+hmcR+KxN0TcvmdIx/LclAt9/maUYr8Kfj0KdO5XG7O3tJY6c
	 QYLK0w4s1tmKg==
Date: Thu, 24 Dec 2026 20:23:38 +0000
To: "platform-driver-x86@vger.kernel.org" <platform-driver-x86@vger.kernel.org>
From: Alex D <ad3442681@pm.me>
Subject: [amd_pmc] Lenovo ThinkBook 16 G8+ AHP (21VS) requires delay_suspend=1
Message-ID: <qoMtbvDLtWhLjTvu49fUly5EXBkK9ybPYfvyA6cicgutUiUjdcy1q1hwqQmMVJo0K2oyJz2JteO9H9163yerK6afFUIsWMLKmUXdSRkOC9g=@pm.me>
Feedback-ID: 50433692:user:proton
X-Pm-Message-ID: b3d987a3ca3bb415d7709b1bcfe5ff258493804e
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hello,
I would like to report another Lenovo laptop that benefits from the amd_pmc=
 delay_suspend workaround and request its inclusion in the DMI quirk table.

System information

- =C2=A0 System Vendor: LENOVO

- =C2=A0 Product Name: 21VS

- =C2=A0 Product Family: ThinkBook 16 G8+ AHP

- =C2=A0 Board Vendor: LENOVO

- =C2=A0 Board Name: LNVNB161216

- =C2=A0 CPU: AMD Ryzen 7 H 255

- =C2=A0 GPU: Radeon 780M

- =C2=A0 BIOS: TDCN29WW (2026-08-27)

- =C2=A0 Distribution: Debian Forky

- =C2=A0 Current kernel: 7.3.6+deb14-amd64

- =C2=A0 Suspend mode: s2idle


Problem

During earlier testing with kernel 7.3.5, the system experienced immediate =
wakeup approximately 0.9 seconds after suspend entry.

The kernel reported:

=C2=A0 =C2=A0 PM: Triggering wakeup from IRQ 9
=C2=A0 =C2=A0 ACPI: PM: ACPI fixed event wakeup

Hardware sleep residency was approximately 0%.

Workaround

The following module configuration resolved the immediate wakeup problem:

=C2=A0 =C2=A0 # /etc/modprobe.d/amd_pmc.conf
=C2=A0 =C2=A0 options amd_pmc delay_suspend=3D1

Results

With the workaround enabled, the current kernel has recorded 49 successful =
suspend cycles and zero suspend/resume failures.

The latest SMU statistics report:

=C2=A0 =C2=A0 Last S0i3 Status: Success
=C2=A0 =C2=A0 Time (in us) to S0i3: 2893279
=C2=A0 =C2=A0 Time (in us) in S0i3: 2526356140
=C2=A0 =C2=A0 Time (in us) to resume from S0i3: 117484

The corresponding suspend interval was approximately 2532 seconds, suggesti=
ng hardware sleep residency of approximately 99.8%.

The built-in keyboard can successfully wake the system.

As requested by the driver, here is the complete diagnostic message:

=C2=A0 =C2=A0 amd_pmc AMDI0009:00: Delaying suspend by 2.5s because delay_s=
uspend=3D1. If this solves problems on your machine, please report this who=
le line to: platform-driver-x86@vger.kernel.org so it can be automatically =
detected as affected in the future. System Vendor: "LENOVO" Product Name: "=
21VS" Product Family: "ThinkBook 16 G8+ AHP" Board Vendor: "LENOVO" Board N=
ame: "LNVNB161216"

Could this model please be considered for inclusion in the automatic delay_=
suspend quirk table?

I can provide additional diagnostic information if required.

Best regards,
Aleksej
