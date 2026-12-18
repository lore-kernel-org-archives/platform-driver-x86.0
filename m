Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797569868;
	b=bxg4NeFkQcgeIQA1gKDlpt0DpqsdXQqXttVVEwji1/NNgCMJHoM5rtvJQ3fjj633hEIT
	 eE9hdEtxBXtKJrUYVaGjQyUDJ3fmH0qz4DDl6H4RxWBlw71ZOKibIfGddA02S9qXbUsgj
	 MwE1ImNFbKPUvuRwLUcwSaSk8shJqnkeS7a/KqJAmi8zJvKGWTVo98apUrDJxRmYVO75Z
	 28PZ/8sYPff+xKCXRV85QGKP6YnoLZXBp6btk0XwHK55ZUmXwu1HNvsmhh14iNtE5EoWh
	 9yFItUVPqfYpbtzrjgwy509fTieLds0HN5fnTfvc53N3v4q6WppzvgRK2s7+UzDWzKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797569868;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=o0b1SUI7podQxiTjpxxjKe9mL3C/gP4T69ZqRIUn32w=;
	b=DhI3dYlor6qR/byojtL7x0B6Vt308AHBBvyUuuNEGz/Fe+W6D9iuas9BFzlbmLARt5XZ
	 ZAuhLeYWQhDKzDZC3kq5CRotJY2nAYbaJYRzYGGmvG+w/UcFy6OZqsoVEFwkjhqVJZx8E
	 qUrK0BkLM6KCxVI3tGLrxbrTAb7lUXP7yUhyDqAy+Gj4sWX2keLwqGP7nnyzAmILp+zPI
	 6WJ7vfLNgQ6i5PP5q2Y9GhdpikKmQIBAYaKbBGTNs+Szrt3FB5fPOvsjrNdbua6kAKdmi
	 W7RkSRxbvpab9K4Sr/pFT9VdAYcnOyDjlSk0HJZO4Qyo4TJfoWSZnuhu3EXgyAE7cBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=s+LmiPJK;
	arc=none smtp.remote-ip=109.224.244.16
Received: from mail-24416.protonmail.ch (mail-24416.protonmail.ch [109.224.244.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E912606A31D;
	Fri, 18 Dec 2026 04:57:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E912606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=s+LmiPJK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797569865; x=1797829065;
	bh=o0b1SUI7podQxiTjpxxjKe9mL3C/gP4T69ZqRIUn32w=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=s+LmiPJKjyt2lKHf0DofmGRhvUIymm4Iy1Zhmo+ujiazGBPIOJDIg1Yvx+DtDxWzs
	 eMOCrJv7QSRzg9vVs0sX64NaGhvhs7K2VcaxawKEJ9gS7Olhc7SzNAzzpL0abfODnx
	 3C9Bf4+Dlw0x5uICirQk9o0JA9hpqN/UrtH98CR11MlhXcY6DoqL8fsD/hqHM1LlWG
	 JGT0WpKUP3ZuKSGkzm7nWrErYx/ei8rQCfgbqXs3V09UYpzoo8goOz3QZ4VXLexCrP
	 0F6G1p6BseNCXxB7j0J0pjZh+Dm3V5HBuEu9KnLLOm6FAM6SHGScs6GdYqQ6Ph270I
	 WVdKa/KVoSwGA==
Date: Fri, 18 Dec 2026 04:57:40 +0000
To: Fuwei Xie <12313607@mail.sustech.edu.cn>
From: =?utf-8?Q?Eren_=C3=96zen?= <erenozen@protonmail.com>
Cc: =?utf-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, Hans de Goede <hansg@kernel.org>, Armin Wolf <W_Armin@gmx.de>, platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, Zheng Shuyang <yhshzh0@gmail.com>, =?utf-8?Q?Christoph_M=C3=BCllner?= <christophm30@gmail.com>, Denis Yakovlev <mfthesun@vivaldi.net>, Cian Ruane <cian.ruane1@gmail.com>, =?utf-8?Q?Ren=C3=A9_Fritz?= <rf@colorcube.de>
Subject: Re: [PATCH v6 0/6] platform/x86: huawei-wmi: Expose native firmware power profiles
Message-ID: <hup_4idc0EiQuw0ap23JrQvjLSry36sFraW8gnf9dOcfAKlB5jvbaK133F4g8T9JfThDckwWhpVR9UC6KntmGbnefOJQ9F6SAsxV83hzCwo=@protonmail.com>
In-Reply-To: <39A69CF5840A09EE+20261217082746.230332-1-12313607@mail.sustech.edu.cn>
References: <39A69CF5840A09EE+20261217082746.230332-1-12313607@mail.sustech.edu.cn>
Feedback-ID: 19860221:user:proton
X-Pm-Message-ID: 5a8fb598979a2b926b5aabaea71f97e600c2035d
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

Hi Fuwei,

I retested v6 on the MateBook 16 (CREM-WXX9, BIOS 2.32) with Fedora's
7.3.8, building huawei-wmi.c out of tree from review-ilpo-next
bc1e05a16227 plus v6 1-6 (W=3D1, no warnings).

- sysfs writes, the GNOME Power Mode menu (tuned-ppd) and Fn+P all
  switch the EC mode (\GTUB 0/1) and stay in sync. Five quick Fn+P
  presses end in performance with everything agreeing and no
  flip-flop.
- Rapid changes: with tuned stopped, 6 rounds of 50 back-to-back
  balanced/performance write pairs always end with platform_profile
  matching \GTUB.
- A single write gets the two identical events this EC sends per
  switch (0x2a1 for performance, 0x2a0 for balanced) and no extra
  notification from the driver. Writing balanced again doesn't reach
  \STUB.
- Suspend: s2idle on AC in performance clears Turbo on this machine.
  After resume the driver re-reads \GTUB and notifies, platform_profile
  reads balanced, and GNOME follows when tuned-ppd is running.
- On battery, writing performance returns 0 here too: \STUB doesn't
  fail, the EC sends 0x2a6 about 2 ms later and platform_profile goes
  back to balanced. So the -EBUSY path doesn't apply on the CREM.
  Choosing Performance in GNOME on battery leaves GNOME showing
  performance while platform_profile reads balanced, same as with v4.
  The driver notifies about 8 ms after  tuned-ppd's write, but tuned-ppd
  ignores platform_profile changes within 100 ms of its own write, so I
  don't think it's a driver issue.
- charge_control_thresholds and fn_lock_state read the same as with the
  stock driver, unload/reload works, and there are no unknown keys or
  driver warnings in the kernel log.
- debugfs (Secure Boot off for this one, since lockdown blocks writes
  to arg): call returns the flat 260-byte list, and GTUB, GBTT, GBCM
  and GFRS match the EC and sysfs, e.g. GBTT
  {0x00,0x00,0x00,0x00,0x00,0x28,0x46,...} for 40/70.

Tested-by: Eren =C3=96zen <erenozen@protonmail.com>

Thanks,
Eren

