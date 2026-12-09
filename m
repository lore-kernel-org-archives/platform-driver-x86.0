Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796810416;
	b=sijighF/JwvNDYb+Z+VI/NMQDuXnErLeiLt+wflCoyv926X65UnRyxLWaCgLDAKFj3zu
	 Y0FR5cfr69ustah4eqqWIGmAehj3BmIIoEmsmOMAG+72uYZI9kDl0S4LFtnL4+xQ7TTpK
	 w6aW5fJwk1DGhYRZbgGBZT9W1AnbXwcbH4XSoGYu06jR8sf8nxNyM1rqlKxyPnf8csUQE
	 89Ro/6pKZuXvbcS7WTgwxzg3BYX414jmTq5cTs8CGl0z+Fh8XDt+Dixr6BoLhYbuv9b0L
	 n7gKfvaWPDK8U/jb49b9ySKJnl7rEDRB0EG/usj6fun+R6gk34I0FsjHwnwoOdETMcw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810416;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=YiCAfKLcTZnCCcuweOtDoBOuhUYZaSUL5SWAsHtUJIc=;
	b=taLqb7MDLk/CC+r8omgepLDQGgNSX/n4vAvHx+d2EXjnwCAzSZVw5E725VqmLeoahYJI
	 J5AEBSr6/c7R6ffOFawfFys+7swlukHwFIKnUXJ4R6gbBYCgbYcBNjxuLhdmUj/oRl0d1
	 gy7cGc6NCoX9sQOv+j0IOm5NOBSBKOlNWvMZhiBLAU0u+DXrjvx4db3dk7aZb0Pm1wrm2
	 Faxr6EsOX8eAZmbajEkyNnjRili8/2fD+5BK/w8P7Yxj5bjqq6V5d71wcYO7ky+ejR0AF
	 w6oooUubpj2haZEFBtArXtZy+yVrID47+gcYt94eYKy9OUEZOoZQKMiOgnn/IOCf8vQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="h/6Kln+d";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F143606A338;
	Wed,  9 Dec 2026 10:00:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h/6Kln+d
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796810415;
	b=PzdrjCri5x6rhES+CpKcVpKuRgJvnvoULgogZSSSWWlFjg/K/y40bxU8JTjbKBtFbRbi
	 yz8GWHvfDfTqkGUx5k3iEmlETMHrvbVrE0zk4EqaX1lE7T/4YddAeQ5rgBlphuOIB4C8e
	 mhjHymCohpOjUJ2chLumcH0p9O3RtCemeZ3dtiMOLtlwA7dybx4I6QCXiIK7/pXeovQ1E
	 1AQ2BPFiYtX5/Sbsv9ofdTCg+Lx8LsKxgrnK+2mq6qqHeVtKGmmph2OoEOeSmgUC8ctWA
	 DiB+mbFsQ0zr1GJvC7S54Tembk5RfKx7AUuASkRKBppofQfxnVzCQ7WMT2Z6MnAP48g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796810415;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=YiCAfKLcTZnCCcuweOtDoBOuhUYZaSUL5SWAsHtUJIc=;
	b=aftPFH1dT4lCwryZ0RI8RxKLcbDjt02ih/ACzdvTLWbSaBpvv1/x9JgAloACi2HU1d6j
	 mXU11o6OutzetuNRBArfisSaix3qWXSROz5LE0VveDnSSle1GGSiYpwdMW45VQPYRloyA
	 QcBBmoE3dObRCXiSkDaNsgj0jKwDt9/3y86WMY0GM/EqWXDxNTxwovFaltakHqBTip+hT
	 I5togRCjbSCKqrV7Dt0l+p3WVeOAGxV0hjxAO2ytV3A87iUT4BaeGVF22FdtbKUMEcJbK
	 OFSPWKK+QvBP5atcud2CIZefAsgTvIvpHHvlE/rgX5mH97gpN6Mzq5dhWXDtOedFmeQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1DFA81F0092B;
	Wed,  9 Dec 2026 10:00:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796810415;
	bh=YiCAfKLcTZnCCcuweOtDoBOuhUYZaSUL5SWAsHtUJIc=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=h/6Kln+d7zKtc2Hg/zkFmFkZ+MR9qu1VJ81cQiCZ1vjgIWLePnlXCFpmLGRxLg8pi
	 nIHtdKghxx92JlGYlcWa2Wwh3HusliWYPGCLL0LVpvPlW+O15Aj61G+62s+JdwSBqI
	 kVIJQD3XD9aeALabS31b0TNSGNcC9dgw2qvkgOkEhGN6isIlVmBmjdV9ozkmZYWHGx
	 us4coj5tEK4ChRX1cEC6iNC5OFoDgJ6rjoVj69fe87qGWDUAZrfySPaCi3VxtcKE/C
	 ++shpu4zSH5nUPie8PWy7Me8IfoUbTeL/tZmFt923XRC9NKxuU3CzdHFtH5fRWzs7p
	 iplCNULPJ/0YQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6C40D51813;
	Wed,  9 Dec 2026 10:00:14 +0000 (UTC)
From: Nick Dowsett via B4 Relay <devnull+nick42d.gmail.com@kernel.org>
Subject: [PATCH v2 0/4] platform/x86: clevo-laptop: add initial Rust driver
 for keyboard backlight
Date: Wed, 09 Dec 2026 17:58:18 +0800
Message-Id: <20261209-clevo-laptop-v2-0-dfb810482782@gmail.com>
X-Mailing-List: platform-driver-x86@vger.kernel.org
List-Id: <platform-driver-x86.vger.kernel.org>
List-Post: <mailto:platform-driver-x86@vger.kernel.org>
List-Help: <mailto:platform-driver-x86+help@vger.kernel.org>
List-Subscribe: <mailto:platform-driver-x86+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:platform-driver-x86+unsubscribe@vger.kernel.org>
List-Owner: <mailto:platform-driver-x86+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/1WOQQ6DIBREr2L+ujRArJKueg/jQuGrv1EhoKSN8
 e5Fmy66mrzFm5kNAnrCAPdsAz00c4+MTCKQXBZCSM70iNGysXGLdUyU3BQ3pU1RKrhkMFBYrH+
 fehQpqp8o/8UoGGdKCYNtl5u85Y9+ami8ajtBvacm57Gj1/mkqr8c1vaJejneHFseIwWyc2K57
 x/KjJqmugAAAA==
X-Change-ID: 20261120-clevo-laptop-170d658cd678
To: Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Nick Dowsett <nick42d@gmail.com>, Miguel Ojeda <ojeda@kernel.org>, 
 Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
 Danilo Krummrich <dakr@kernel.org>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>
Cc: Armin Wolf <W_Armin@gmx.de>, Werner Sembach <wse@tuxedocomputers.com>, 
 linux-kernel@vger.kernel.org, platform-driver-x86@vger.kernel.org, 
 rust-for-linux@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796810413; l=2589;
 i=nick42d@gmail.com; s=20261127; h=from:subject:message-id;
 bh=wg3wtudkbLsjyuJwLVw2Q7NZPyWSDEwfI7Siln1nXh4=;
 b=PFz03rHbEfAkzyGL0oWBJgJMXP9Lt0KC56/58jIOabumfkSrBj20RY8/NCehzGveogGMHqftd
 VKpYaiAmbavAIqJw35vuMewcKPoHG6wLV00Z71DlhXU/0tUqObxH5pQ
X-Developer-Key: i=nick42d@gmail.com; a=ed25519;
 pk=rewGRrQm8GTjt8ii+wLiI2tUWP5gtTF4pntVEMNXrj8=
X-Endpoint-Received: by B4 Relay for nick42d@gmail.com/20261127 with
 auth_id=1660
X-Original-From: Nick Dowsett <nick42d@gmail.com>
Reply-To: nick42d@gmail.com

This series adds a new Rust platform driver MVP (`clevo-laptop`) for
Clevo barebones laptops (e.g Metabox, TUXEDO, Sager, XMG), starting with
5-step white keyboard backlight control on the NL57AU board.

It is intended as the first in-tree user of the Rust WMI abstractions,
and a starting point to be extended to additional Clevo models and EC
features.

What's included:
- Type-safe EC WMI query interface.
- Probe, gate on supported boards, and driver registration.
- Backlight type detection following tuxedo-drivers rules, and LED
  classdev registration.

Dependencies (not yet merged):
- Rust LED classdev abstractions (Markus Probst):
  https://lore.kernel.org/all/20261203-rust_leds-v29-0-dc8a8ccb96d7@posteo.de/
- Rust WMI abstractions (change-id: 20261119-rust-wmi-c6b0e0fe97a7):
  https://lore.kernel.org/all/20261208-rust-wmi-v3-0-d9a4439612ed@gmail.com/
- Rust DMI abstractions (change-id: 20261121-rust-dmi-c49d2041d7e2):
  https://lore.kernel.org/all/20261128-rust-dmi-v3-1-3905388166a4@gmail.com/

Tested on a Clevo/Metabox NL57AU laptop.

Changes in v2:
- Clean up some wording in Kconfig around target devices and use all-caps
  for TUXEDO (Werner Sembach).
- Simplify commit messages and remove bullet lists (Ilpo Järvinen).
- Reject invalid responses in GetBiosFeatures2 (Sashiko).
- Fix ambiguous associated type error in the kernel test robot build.
- Fix LEDS_CLASS dependency - should be Y for a Rust driver.
- Move last `pr_debug!` over to `dev_dbg!`.
- Remove exploratory EC call - shouldn't be required since we gate on
  board name prior to this.
- Add check for current keyboard backlight brightness on probe, instead
  of setting to 0 every time.
- Small refactors and tidy ups.
- Rebase onto `v7.4-rc6` and update dependencies.

---
Nick Dowsett (4):
      platform/x86: clevo-laptop: add minimal WMI driver skeleton
      platform/x86: clevo-laptop: add EC WMI query interface and BIOS feature check
      platform/x86: clevo-laptop: probe keyboard backlight type and detect 5-step white backlight
      platform/x86: clevo-laptop: register 5-step white keyboard backlight LED device

 MAINTAINERS                          |   6 +
 drivers/platform/x86/Kconfig         |  16 ++
 drivers/platform/x86/Makefile        |   3 +
 drivers/platform/x86/clevo-laptop.rs | 416 +++++++++++++++++++++++++++++++++++
 4 files changed, 441 insertions(+)
---
base-commit: 7ef596b375eef05a3491a2451fee6d91527ed6e2
change-id: 20261120-clevo-laptop-170d658cd678

Best regards,
--  
Nick Dowsett <nick42d@gmail.com>


